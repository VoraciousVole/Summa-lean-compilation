import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.I_Q01_Q03

/-!
@provenance st_id="I.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Subalternatio", "Habitus", "Ratio", "Esse", "Essentia", "Quidditas", "Natura", "Suppositum", "Beatitudo", "Simpliciter", "SecundumSe", "SecundumQuid", "Conveniens", "SensusLitteralis", "SensusSpiritualis", "Lex", "LexVetus", "Ens", "QuoadSe", "QuoadNos", "PerSe", "PerSeNotum", "DemonstratioQuia", "CausaEfficiens", "Motus", "Possibile", "Accidens", "PerAccidens", "Virtus", "ActusPurus", "AnalogiaEntis"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae Prima Pars, Questions 1-3 (21 articles): Sacred Doctrine, the Existence of God, and Divine Simplicity. Imports Kernel interfaces and explicit ImplicitPremisesI_Q01_Q03 (IP-101..IP-105) with zero unstated bridge hypotheses."
-/

namespace FormalSumma.Adjudicated.I_Q01_Q03

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q01_Q03

/-! ## Auxiliary Structural & Disputatio Types -/

/-- Canonical identifiers for all 21 articles in cluster `I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas`. -/
inductive ArticulusCluster where
  | I_q1_a1 | I_q1_a2 | I_q1_a3 | I_q1_a4 | I_q1_a5
  | I_q1_a6 | I_q1_a7 | I_q1_a8 | I_q1_a9 | I_q1_a10
  | I_q2_a1 | I_q2_a2 | I_q2_a3
  | I_q3_a1 | I_q3_a2 | I_q3_a3 | I_q3_a4
  | I_q3_a5 | I_q3_a6 | I_q3_a7 | I_q3_a8
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q1_a1  => ⟨"I.q1.a1"⟩
  | .I_q1_a2  => ⟨"I.q1.a2"⟩
  | .I_q1_a3  => ⟨"I.q1.a3"⟩
  | .I_q1_a4  => ⟨"I.q1.a4"⟩
  | .I_q1_a5  => ⟨"I.q1.a5"⟩
  | .I_q1_a6  => ⟨"I.q1.a6"⟩
  | .I_q1_a7  => ⟨"I.q1.a7"⟩
  | .I_q1_a8  => ⟨"I.q1.a8"⟩
  | .I_q1_a9  => ⟨"I.q1.a9"⟩
  | .I_q1_a10 => ⟨"I.q1.a10"⟩
  | .I_q2_a1  => ⟨"I.q2.a1"⟩
  | .I_q2_a2  => ⟨"I.q2.a2"⟩
  | .I_q2_a3  => ⟨"I.q2.a3"⟩
  | .I_q3_a1  => ⟨"I.q3.a1"⟩
  | .I_q3_a2  => ⟨"I.q3.a2"⟩
  | .I_q3_a3  => ⟨"I.q3.a3"⟩
  | .I_q3_a4  => ⟨"I.q3.a4"⟩
  | .I_q3_a5  => ⟨"I.q3.a5"⟩
  | .I_q3_a6  => ⟨"I.q3.a6"⟩
  | .I_q3_a7  => ⟨"I.q3.a7"⟩
  | .I_q3_a8  => ⟨"I.q3.a8"⟩

/-- Objection tags up to the maximum objection count in this cluster (5 in `I.q3.a1`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad quintum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5
  deriving DecidableEq, Repr

/-- Sed contra tags (`I.q3.a8` carries two `Sed contra` entries). -/
inductive SedContraTag where
  | sc1 | sc2
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster disputatio map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Qualifications (`respectus`) for `SacraDoctrina` across Question 1 (`I.q1.a2`, `a4`, `a5`, `a6`). -/
inductive RespectusScientiae where
  | subalternatio
  | speculativa
  | practica
  | certitudo
  | dignitasMateriae
  | ordoCausaeAltissimae
  deriving DecidableEq, Repr

/-- Authority categories deployed in sacred doctrine (`I.q1.a8`, incl. repaired `Ad secundum`). -/
inductive GenusAuctoritatis where
  | scripturaCanonica
  | doctoresEcclesiae
  | philosophiNaturales
  deriving DecidableEq, Repr

/-- Epistemic weight of authority-based arguments (`I.q1.a8`, `ad 2`). -/
inductive GradusCertitudinis where
  | proprieExNecessitate
  | proprieProbabiliter
  | extrinsecumProbabiliter
  deriving DecidableEq, Repr

/-- Four senses of Sacred Scripture (`I.q1.a10`): literal vs. threefold spiritual sense. -/
inductive SensusScripturae where
  | litteralis
  | allegoricus
  | moralis
  | anagogicus
  deriving DecidableEq, Repr

/-- Predicate separating `SensusSpiritualis` from `SensusLitteralis` (`I.q1.a10`). -/
def estSensusSpiritualis : SensusScripturae → Prop
  | .litteralis  => False
  | .allegoricus => True
  | .moralis     => True
  | .anagogicus  => True

/-- Two modes of Aristotelian demonstration distinguished in `I.q2.a2`. -/
inductive ModusDemonstrationis where
  | propterQuid
  | quia
  deriving DecidableEq, Repr

/-- The Five Ways (`Quinque Viae`) proving God's existence as `ActusPurus` (`I.q2.a3`). -/
inductive ViaQuinque where
  | primaMotus
  | secundaCausaEfficiens
  | tertiaPossibileEtNecessarium
  | quartaGradusPerfectionis
  | quintaGubernatioRerum
  deriving DecidableEq, Repr

/-- Modes of composition excluded from God across Question 3 (`I.q3.a1`–`I.q3.a8`). -/
inductive ModusCompositionis where
  | corpus
  | materiaEtForma
  | suppositumEtEssentia
  | essentiaEtEsse
  | genusEtDifferentia
  | subiectumEtAccidens
  | cumAliis
  deriving DecidableEq, Repr

/-- Three errors regarding God entering into composition with other things refuted in `I.q3.a8`. -/
inductive ErrorCompositionisCumAliis where
  | animaMundi
  | esseFormaleOmnium
  | materiaPrima
  deriving DecidableEq, Repr

/-- Pure data record describing the many-to-many disputatio structure of one article. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  directRespObjs : List ObjectionTag
  replyMappings  : List (ReplyTag × ObjectionTag × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded disputatio signature for each of the 21 articles in `I_Q01_Q03`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q1_a1 => ⟨.I_q1_a1, 2, 1, 2, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q1_a2 => ⟨.I_q1_a2, 2, 1, 2, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q1_a3 => ⟨.I_q1_a3, 2, 1, 2, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q1_a4 => ⟨.I_q1_a4, 2, 1, 0, false, [.obj1, .obj2], []⟩
  | .I_q1_a5 => ⟨.I_q1_a5, 2, 1, 2, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q1_a6 => ⟨.I_q1_a6, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q1_a7 => ⟨.I_q1_a7, 2, 1, 2, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q1_a8 => ⟨.I_q1_a8, 2, 1, 2, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q1_a9 => ⟨.I_q1_a9, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q1_a10 => ⟨.I_q1_a10, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q2_a1 => ⟨.I_q2_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q2_a2 => ⟨.I_q2_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q2_a3 => ⟨.I_q2_a3, 2, 1, 2, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .distinguishedSecundumQuid)]⟩
  | .I_q3_a1 => ⟨.I_q3_a1, 5, 1, 5, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise),
       (.res5, .obj5, .refutedPremise)]⟩
  | .I_q3_a2 => ⟨.I_q3_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q3_a3 => ⟨.I_q3_a3, 2, 1, 2, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q3_a4 => ⟨.I_q3_a4, 2, 1, 2, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .distinguishedSecundumQuid)]⟩
  | .I_q3_a5 => ⟨.I_q3_a5, 2, 1, 2, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q3_a6 => ⟨.I_q3_a6, 2, 1, 2, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q3_a7 => ⟨.I_q3_a7, 2, 1, 2, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise)]⟩
  | .I_q3_a8 => ⟨.I_q3_a8, 3, 2, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩

/-! ## Canonical Carrier State (`I_Q01_Q03State`) -/

/--
@provenance st_id="I.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Esse", "Essentia", "Quidditas", "Natura", "Suppositum", "ActusPurus"]
@english_summary "Open canonical state record for ST I, qq. 1-3 (21 articles). All substantive Thomistic claims are intentionally deferred to RespondeoBody so adversarial verifiers can instantiate Ω₀ directly and construct counterfeit-satisfiable OBJ-*/MUT-* mutants."
-/
structure I_Q01_Q03State where
  -- Explicit isolated bridge assumptions (IP-101..IP-105)
  ip                              : ImplicitPremisesI_Q01_Q03
  -- Core Kernel backbones
  U                               : Type
  ontologia                       : OntologiaPrima U
  ordoModalis                     : OrdoModalis
  Scientia                        : Type
  Auctoritas                      : Type
  VerbumScripturae                : Type
  ResSignificata                  : Type
  deus                            : U
  sacraDoctrina                   : SacraDoctrina Scientia
  philosophiaNaturalis            : Scientia
  -- Concept-locked divine terms (I.q3.a3-I.q3.a4)
  essentiaDei                     : Essentia U
  esseDei                         : Esse U
  quidditasDei                    : Quidditas U
  naturaDei                       : Natura U
  suppositumDei                   : Suppositum U
  distinctioDei                   : DistinctioReEtRatione U
  -- Many-to-many Disputatio interface
  hasObjection                    : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                    : ArticulusCluster → SedContraTag → Prop
  hasReply                        : ArticulusCluster → ReplyTag → Prop
  replyResolvesObjection          : ArticulusCluster → ReplyTag → ObjectionTag → ResolutionMode → Prop
  directRespondeoResolves         : ArticulusCluster → ObjectionTag → Prop
  -- Question 1: Sacra Doctrina (a.1-a.10)
  praeterPhilosophiamNecessaria   : Prop
  salusHumana                     : Prop
  beatitudoSupernaturalis         : Prop
  exceditRationemNaturalem        : Prop
  veritatesRationalesRevelatae    : Prop
  estScientia                     : Scientia → Prop
  habitusScientiae                : Scientia → Prop
  scientiaQualificata             : QualifiedPred Scientia RespectusScientiae
  ratioFormalis                   : Scientia → Ratio
  ratioDivinitusRevelabilis       : Ratio
  estUnaScientia                  : Prop
  estSpeculativa                  : Prop
  estPractica                     : Prop
  magisSpeculativaQuamPractica    : Prop
  nobiliorAliisScientiis          : Scientia → Prop
  aliaeScientiaeAncillae          : Scientia → Prop
  nobilitasScientiae              : Scientia → Nat
  estSapientiaSimpliciter         : Prop
  virtusIntellectualis            : Scientia → Prop
  iudicatEtOrdinatAlias           : Scientia → Prop
  subiectumScientiae              : Scientia → U
  subRationeDei                   : U → Prop
  argumentaturExPrincipiis        : Prop
  argumentaturAdPrincipia         : Prop
  genusAuctoritatis               : Auctoritas → GenusAuctoritatis
  certitudoAuctoritatis           : GenusAuctoritatis → GradusCertitudinis
  gratiaPerficitNaturam           : Prop
  adSecundumReparatum_I_q1_a8     : Prop
  utiturMetaphoris                : Prop
  propterInfirmitatemIntellectus  : Prop
  auctorScripturaeDeus            : Prop
  sensusPresent                   : SensusScripturae → VerbumScripturae → Prop
  significatioPerVerba            : VerbumScripturae → ResSignificata → Prop
  sensusSpiritFundInLitt          : SensusScripturae → VerbumScripturae → Prop
  argumentumExSoloLitterali       : Prop
  nullaConfusioExPluriSensu       : Prop
  lexVetusFiguraNovae             : Prop
  -- Question 2: An Deus Sit (a.1-a.3)
  deumEsse                        : Prop
  deumEssePerSeNotum              : PerSeNotumStatus
  essentiaDeiNotaQuoadNos         : Prop
  demonstratioDeumEsse            : ModusDemonstrationis → Prop
  demonstratioQuiaValida          : Prop
  effectusNotiorQuoadNos          : Prop
  causalitasVia                   : ViaQuinque → CausalitasModus
  viaProbat                       : ViaQuinque → Prop
  regressusInfinitusPerSe         : ViaQuinque → Prop
  viaDucitAdActumPurum            : ViaQuinque → U → Prop
  motusExigitPrimumMotorem        : Prop
  causaEfficiensPrima             : Prop
  possibileExigitNecessarium      : Prop
  gradusPerfectionisMaxime        : Prop
  gubernatioOrdinator             : Prop
  malumPermittiturPropterBonum    : Prop
  -- Question 3: De Dei Simplicitate (a.1-a.8)
  compositioIn                    : U → ModusCompositionis → Prop
  estCorpus                       : U → Prop
  habetQuantitatem                : U → Prop
  estInPotentia                   : U → Prop
  estNobilissimumEns              : U → Prop
  compositusMateriaForma          : U → Prop
  formaPerSeSubsistens            : U → Prop
  idemCumSuaEssentia              : U → Prop
  esseIdemCumEssentiaDei          : U → Prop
  estEssePerEssentiam             : U → Prop
  estEssePerParticipationem       : U → Prop
  inCreaturaEsseDiffEssentia      : U → Prop
  estInGenereProper               : U → Prop
  estInGenerePerReductionem       : U → Prop
  analogiaDeiEtCreaturae          : AnalogiaEntis
  habetAccidens                   : U → Prop
  estOmninoSimplex                : U → Prop
  partesPrioresToto               : U → Prop
  intratCompositionemAliorum      : U → Prop
  errorRefutatus                  : ErrorCompositionisCumAliis → Prop
  causaEfficiensNonMaterialis     : U → Prop
  virtusInfinitaDei               : U → Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-101`..`IP-105`) are engaged in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q01_Q03State) : Prop :=
  M.ip.IP_101_subalternatio_principiorum ∧
  M.ip.IP_102_unitas_objecti_formalis ∧
  M.ip.IP_103_quidquid_movetur_ab_alio ∧
  M.ip.IP_104_non_regressus_in_infinitum_per_se ∧
  M.ip.IP_105_esse_non_receptum_in_potentia

/-- Many-to-many *Disputatio* well-formedness matching the packet across all 21 articles. -/
def DisputatioWellFormed (M : I_Q01_Q03State) : Prop :=
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolvesObjection a r o m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a r o m, M.replyResolvesObjection a r o m → (r, o, m) ∈ (disputatioOf a).replyMappings) ∧
  (M.hasObjection .I_q1_a4 .obj1 ∧
   M.hasObjection .I_q1_a4 .obj2 ∧
   M.hasSedContra .I_q1_a4 .sc1 ∧
   (∀ r, ¬ M.hasReply .I_q1_a4 r) ∧
   M.directRespondeoResolves .I_q1_a4 .obj1 ∧
   M.directRespondeoResolves .I_q1_a4 .obj2) ∧
  (M.hasObjection .I_q1_a8 .obj1 ∧
   M.hasObjection .I_q1_a8 .obj2 ∧
   M.hasSedContra .I_q1_a8 .sc1 ∧
   M.hasReply .I_q1_a8 .res1 ∧
   M.hasReply .I_q1_a8 .res2 ∧
   M.replyResolvesObjection .I_q1_a8 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a8 .res2 .obj2 .refutedPremise) ∧
  (M.hasSedContra .I_q3_a8 .sc1 ∧ M.hasSedContra .I_q3_a8 .sc2) ∧
  (M.replyResolvesObjection .I_q1_a1 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a1 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a2 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q1_a2 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a3 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a3 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a5 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q1_a5 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a6 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a6 .res2 .obj2 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q1_a6 .res3 .obj3 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q1_a7 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a7 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a9 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a9 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a9 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a10 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q1_a10 .res2 .obj2 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q1_a10 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q2_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q2_a1 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q2_a1 .res3 .obj3 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q2_a2 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q2_a2 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q2_a2 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q2_a3 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q2_a3 .res2 .obj2 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q3_a1 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a1 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a1 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a1 .res4 .obj4 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a1 .res5 .obj5 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a2 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a2 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a2 .res3 .obj3 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q3_a3 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a3 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a4 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q3_a4 .res2 .obj2 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q3_a5 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q3_a5 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a6 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a6 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a7 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a7 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a8 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a8 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q3_a8 .res3 .obj3 .distinguishedSecundumQuid)

/-- Core Thomistic theses of Question 1: *De sacra doctrina* (`I.q1.a1`–`I.q1.a10`). -/
def CoreQ1_SacraDoctrina (M : I_Q01_Q03State) : Prop :=
  -- a.1: Necessity of sacred doctrine beyond philosophy
  M.praeterPhilosophiamNecessaria ∧
  M.salusHumana ∧
  M.beatitudoSupernaturalis ∧
  M.exceditRationemNaturalem ∧
  M.ordoModalis.necessariumExSuppositione M.veritatesRationalesRevelatae ∧
  M.ordoModalis.conveniens M.veritatesRationalesRevelatae ∧
  -- a.2: Subalternate science
  M.estScientia M.sacraDoctrina.scientiaSubalterna ∧
  M.habitusScientiae M.sacraDoctrina.scientiaSubalterna ∧
  M.sacraDoctrina.subalternatio ∧
  M.sacraDoctrina.revelatioDivina M.sacraDoctrina.scientiaSubalterna ∧
  M.scientiaQualificata.secundumQuid .subalternatio M.sacraDoctrina.scientiaSubalterna ∧
  -- a.3: Unity by formal ratio
  M.estUnaScientia ∧
  M.ratioFormalis M.sacraDoctrina.scientiaSubalterna = M.ratioDivinitusRevelabilis ∧
  M.ratioDivinitusRevelabilis.nomen ≠ "" ∧
  -- a.4: Speculative and practical, more speculative than practical
  M.estSpeculativa ∧
  M.estPractica ∧
  M.magisSpeculativaQuamPractica ∧
  M.scientiaQualificata.secundumQuid .speculativa M.sacraDoctrina.scientiaSubalterna ∧
  M.scientiaQualificata.secundumQuid .practica M.sacraDoctrina.scientiaSubalterna ∧
  -- a.5: Nobler than other sciences
  M.nobiliorAliisScientiis M.philosophiaNaturalis ∧
  M.aliaeScientiaeAncillae M.philosophiaNaturalis ∧
  M.nobilitasScientiae M.philosophiaNaturalis <
    M.nobilitasScientiae M.sacraDoctrina.scientiaSubalterna ∧
  M.scientiaQualificata.secundumQuid .certitudo M.sacraDoctrina.scientiaSubalterna ∧
  M.scientiaQualificata.secundumQuid .dignitasMateriae M.sacraDoctrina.scientiaSubalterna ∧
  -- a.6: Wisdom simpliciter
  M.estSapientiaSimpliciter ∧
  M.virtusIntellectualis M.sacraDoctrina.scientiaSubalterna ∧
  M.iudicatEtOrdinatAlias M.philosophiaNaturalis ∧
  M.scientiaQualificata.simpliciter M.sacraDoctrina.scientiaSubalterna ∧
  -- a.7: God as proper subject
  M.subiectumScientiae M.sacraDoctrina.scientiaSubalterna = M.deus ∧
  M.subRationeDei M.deus ∧
  -- a.8: Argumentative from revealed principles & repaired authority hierarchy (ad 2)
  M.argumentaturExPrincipiis ∧
  ¬ M.argumentaturAdPrincipia ∧
  M.adSecundumReparatum_I_q1_a8 ∧
  M.gratiaPerficitNaturam ∧
  M.certitudoAuctoritatis .scripturaCanonica = .proprieExNecessitate ∧
  M.certitudoAuctoritatis .doctoresEcclesiae = .proprieProbabiliter ∧
  M.certitudoAuctoritatis .philosophiNaturales = .extrinsecumProbabiliter ∧
  -- a.9: Fittingness of metaphors
  M.ordoModalis.conveniens M.utiturMetaphoris ∧
  M.utiturMetaphoris ∧
  M.propterInfirmitatemIntellectus ∧
  -- a.10: Fourfold sense of Scripture grounded in the literal sense
  M.auctorScripturaeDeus ∧
  M.argumentumExSoloLitterali ∧
  M.nullaConfusioExPluriSensu ∧
  M.lexVetusFiguraNovae ∧
  (∀ w, M.sensusPresent .litteralis w → ∃ r, M.significatioPerVerba w r) ∧
  (∀ s w, estSensusSpiritualis s → M.sensusPresent s w → M.sensusSpiritFundInLitt s w)

/-- Core Thomistic theses of Question 2: *An Deus sit* (`I.q2.a1`–`I.q2.a3`). -/
def CoreQ2_AnDeusSit (M : I_Q01_Q03State) : Prop :=
  -- a.1: Self-evident quoad se, not quoad nos
  M.deumEssePerSeNotum.quoadSe ∧
  ¬ M.deumEssePerSeNotum.quoadNos ∧
  ¬ M.essentiaDeiNotaQuoadNos ∧
  -- a.2: Demonstrable quia, not propter quid
  ¬ M.demonstratioDeumEsse .propterQuid ∧
  M.demonstratioDeumEsse .quia ∧
  M.demonstratioQuiaValida ∧
  M.effectusNotiorQuoadNos ∧
  -- a.3: Five Ways converging upon ActusPurus
  M.deumEsse ∧
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.motusExigitPrimumMotorem ∧
  M.causaEfficiensPrima ∧
  M.possibileExigitNecessarium ∧
  M.gradusPerfectionisMaxime ∧
  M.gubernatioOrdinator ∧
  M.malumPermittiturPropterBonum ∧
  (∀ v : ViaQuinque,
    M.causalitasVia v = CausalitasModus.perSe ∧
    (M.regressusInfinitusPerSe v → False) ∧
    M.viaProbat v ∧
    M.viaDucitAdActumPurum v M.deus)

/-- Core Thomistic theses of Question 3: *De Dei simplicitate* (`I.q3.a1`–`I.q3.a8`). -/
def CoreQ3_Simplicitas (M : I_Q01_Q03State) : Prop :=
  -- a.1: God is not a body
  ¬ M.estCorpus M.deus ∧
  ¬ M.habetQuantitatem M.deus ∧
  ¬ M.estInPotentia M.deus ∧
  M.estNobilissimumEns M.deus ∧
  -- a.2: No composition of matter and form
  ¬ M.compositusMateriaForma M.deus ∧
  M.formaPerSeSubsistens M.deus ∧
  -- a.3: God is identical with His essence, quiddity, and nature
  M.idemCumSuaEssentia M.deus ∧
  M.suppositumDei.subiectum = M.deus ∧
  M.essentiaDei.forma = M.deus ∧
  M.quidditasDei.definitio = M.deus ∧
  M.naturaDei.principium = M.deus ∧
  M.distinctioDei.idemRe M.deus M.essentiaDei.forma ∧
  -- a.4: Esse = Essentia in God vs. real distinction / participation in creatures
  M.esseDei.actus = M.essentiaDei.forma ∧
  M.esseIdemCumEssentiaDei M.deus ∧
  M.distinctioDei.idemRe M.essentiaDei.forma M.esseDei.actus ∧
  M.estEssePerEssentiam M.deus ∧
  ¬ M.estEssePerParticipationem M.deus ∧
  (∀ c : M.U, M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus →
    M.inCreaturaEsseDiffEssentia c ∧ M.estEssePerParticipationem c) ∧
  -- a.5: God is not contained in a genus; predication is analogical
  ¬ M.estInGenereProper M.deus ∧
  ¬ M.estInGenerePerReductionem M.deus ∧
  (M.analogiaDeiEtCreaturae = AnalogiaEntis.analogiaAttributionis ∨
   M.analogiaDeiEtCreaturae = AnalogiaEntis.analogiaProportionalitatis) ∧
  -- a.6: No accidents in God
  ¬ M.habetAccidens M.deus ∧
  -- a.7: God is altogether simple (excludes all modes of composition)
  M.estOmninoSimplex M.deus ∧
  ¬ M.partesPrioresToto M.deus ∧
  (∀ m : ModusCompositionis, ¬ M.compositioIn M.deus m) ∧
  -- a.8: God does not enter into the composition of other things
  ¬ M.intratCompositionemAliorum M.deus ∧
  M.causaEfficiensNonMaterialis M.deus ∧
  M.virtusInfinitaDei M.deus ∧
  (∀ e : ErrorCompositionisCumAliis, M.errorRefutatus e)

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas`.
Conjoins the active `ImplicitPremises` (`IP-101`..`IP-105`), full packet-faithful many-to-many
*Disputatio* structure, and all core theses of ST I, qq. 1–3.
-/
def RespondeoBody (M : I_Q01_Q03State) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ1_SacraDoctrina M ∧
  CoreQ2_AnDeusSit M ∧
  CoreQ3_Simplicitas M

/-! ## Per-Article Proved Theorems (21 Articles) -/

/--
@provenance st_id="I.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Beatitudo", "Conveniens", "SecundumSe"]
@english_summary "Besides philosophical disciplines, revealed sacred doctrine is necessary for human salvation toward a supernatural end exceeding natural reason, and even rational truths about God are fittingly revealed."
-/
theorem thm_I_q1_a1 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.praeterPhilosophiamNecessaria ∧
    M.salusHumana ∧
    M.beatitudoSupernaturalis ∧
    M.exceditRationemNaturalem ∧
    M.ordoModalis.necessariumExSuppositione M.veritatesRationalesRevelatae ∧
    M.ordoModalis.conveniens M.veritatesRationalesRevelatae ∧
    M.replyResolvesObjection .I_q1_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q1_a1 .res2 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, hQ1, _, _⟩ := hB
  exact ⟨hQ1.1, hQ1.2.1, hQ1.2.2.1, hQ1.2.2.2.1, hQ1.2.2.2.2.1, hQ1.2.2.2.2.2.1,
    hDisp.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Subalternatio", "Habitus", "SecundumQuid"]
@english_summary "Sacred doctrine is a subalternate science deriving its first principles from the higher science of God and the blessed by divine revelation, mediated explicitly by IP-101."
-/
theorem thm_I_q1_a2 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.estScientia M.sacraDoctrina.scientiaSubalterna ∧
    M.habitusScientiae M.sacraDoctrina.scientiaSubalterna ∧
    M.sacraDoctrina.revelatioDivina M.sacraDoctrina.scientiaSubalterna ∧
    M.sacraDoctrina.subalternatio ∧
    M.scientiaQualificata.secundumQuid .subalternatio M.sacraDoctrina.scientiaSubalterna ∧
    M.replyResolvesObjection .I_q1_a2 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q1_a2 .res2 .obj2 .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ1, _, _⟩ := hB
  have hSub :=
    M.ip.bridge_IP_101_subalternatio hIP.1 M.sacraDoctrina
      hQ1.2.2.2.2.2.2.2.2.2.1 hQ1.2.2.2.2.2.2.2.2.1
  exact ⟨hQ1.2.2.2.2.2.2.1, hQ1.2.2.2.2.2.2.2.1, hSub.1, hSub.2,
    hQ1.2.2.2.2.2.2.2.2.2.2.1,
    hDisp.2.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Habitus", "Ratio", "SecundumSe"]
@english_summary "Sacred doctrine is one single science, individuated by its formal ratio (all things insofar as they are divinely revealable), mediated explicitly by IP-102."
-/
theorem thm_I_q1_a3 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.estUnaScientia ∧
    M.ratioFormalis M.sacraDoctrina.scientiaSubalterna = M.ratioDivinitusRevelabilis ∧
    M.ratioDivinitusRevelabilis.nomen ≠ "" ∧
    M.replyResolvesObjection .I_q1_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q1_a3 .res2 .obj2 .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ1, _, _⟩ := hB
  have hEq :=
    M.ip.bridge_IP_102_unitas hIP.2.1 M.ratioFormalis
      M.sacraDoctrina.scientiaSubalterna M.sacraDoctrina.scientiaSubalterna rfl
  have hFormal : M.ratioFormalis M.sacraDoctrina.scientiaSubalterna = M.ratioDivinitusRevelabilis :=
    hEq.trans hQ1.2.2.2.2.2.2.2.2.2.2.2.2.1
  exact ⟨hQ1.2.2.2.2.2.2.2.2.2.2.2.1, hFormal, hQ1.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hDisp.2.2.2.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Simpliciter", "SecundumQuid", "Habitus"]
@english_summary "Sacred doctrine (non-bijective: 0 standalone replies, direct Respondeo resolving OBJ_1 and OBJ_2) is both speculative and practical, yet more speculative because directed principally to divine realities."
-/
theorem thm_I_q1_a4 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.estSpeculativa ∧
    M.estPractica ∧
    M.magisSpeculativaQuamPractica ∧
    M.scientiaQualificata.secundumQuid .speculativa M.sacraDoctrina.scientiaSubalterna ∧
    M.scientiaQualificata.secundumQuid .practica M.sacraDoctrina.scientiaSubalterna ∧
    (∀ r, ¬ M.hasReply .I_q1_a4 r) ∧
    M.directRespondeoResolves .I_q1_a4 .obj1 ∧
    M.directRespondeoResolves .I_q1_a4 .obj2 := by
  obtain ⟨_, hDisp, hQ1, _, _⟩ := hB
  rcases hDisp.2.2.1 with ⟨_, _, _, hNoReply, hDir1, hDir2⟩
  exact ⟨hQ1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hQ1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hQ1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hQ1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hQ1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hNoReply, hDir1, hDir2⟩

/--
@provenance st_id="I.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Simpliciter", "SecundumQuid", "Beatitudo"]
@english_summary "Sacred doctrine surpasses all other sciences in certainty from divine light and in dignity of subject matter and ultimate beatific end, using other sciences as handmaidens."
-/
theorem thm_I_q1_a5 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.nobiliorAliisScientiis M.philosophiaNaturalis ∧
    M.aliaeScientiaeAncillae M.philosophiaNaturalis ∧
    M.nobilitasScientiae M.philosophiaNaturalis <
      M.nobilitasScientiae M.sacraDoctrina.scientiaSubalterna ∧
    M.scientiaQualificata.secundumQuid .certitudo M.sacraDoctrina.scientiaSubalterna ∧
    M.scientiaQualificata.secundumQuid .dignitasMateriae M.sacraDoctrina.scientiaSubalterna ∧
    M.replyResolvesObjection .I_q1_a5 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q1_a5 .res2 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, hQ1, _, _⟩ := hB
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hNob, hAnc, hLt, hCert, hDig, _⟩
  exact ⟨hNob, hAnc, hLt, hCert, hDig,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Simpliciter", "Virtus", "Habitus"]
@english_summary "Sacred doctrine is wisdom simpliciter above all human wisdom, judging and ordering all other sciences by reference to the highest cause."
-/
theorem thm_I_q1_a6 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.estSapientiaSimpliciter ∧
    M.virtusIntellectualis M.sacraDoctrina.scientiaSubalterna ∧
    M.iudicatEtOrdinatAlias M.philosophiaNaturalis ∧
    M.scientiaQualificata.simpliciter M.sacraDoctrina.scientiaSubalterna ∧
    M.replyResolvesObjection .I_q1_a6 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q1_a6 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q1_a6 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, hQ1, _, _⟩ := hB
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, hSap, hVirt, hIud, hSimp, _⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hSap, hVirt, hIud, hSimp, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Ens", "Ratio", "SecundumSe"]
@english_summary "God Himself is the proper subject (subiectum) of sacred doctrine; all other things are treated under the formal ratio of God."
-/
theorem thm_I_q1_a7 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.subiectumScientiae M.sacraDoctrina.scientiaSubalterna = M.deus ∧
    M.subRationeDei M.deus ∧
    M.replyResolvesObjection .I_q1_a7 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q1_a7 .res2 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, hQ1, _, _⟩ := hB
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, hSubj, hRat, _⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, hR1, hR2, _⟩
  exact ⟨hSubj, hRat, hR1, hR2⟩

/--
@provenance st_id="I.q1.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Sacred doctrine argues from revealed principles rather than proving them, and (per repaired Ad secundum) orders canonical Scripture, Church Doctors, and philosophers in a strict authority hierarchy because grace perfects nature."
-/
theorem thm_I_q1_a8 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.argumentaturExPrincipiis ∧
    ¬ M.argumentaturAdPrincipia ∧
    M.adSecundumReparatum_I_q1_a8 ∧
    M.gratiaPerficitNaturam ∧
    M.certitudoAuctoritatis .scripturaCanonica = .proprieExNecessitate ∧
    M.certitudoAuctoritatis .doctoresEcclesiae = .proprieProbabiliter ∧
    M.certitudoAuctoritatis .philosophiNaturales = .extrinsecumProbabiliter ∧
    M.replyResolvesObjection .I_q1_a8 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q1_a8 .res2 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, hQ1, _, _⟩ := hB
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, hArgEx, hNotAd, hRep, hGrat, hScr, hDoc, hPhil, _⟩
  rcases hDisp.2.2.2.1 with ⟨_, _, _, _, _, hR1, hR2⟩
  exact ⟨hArgEx, hNotAd, hRep, hGrat, hScr, hDoc, hPhil, hR1, hR2⟩

/--
@provenance st_id="I.q1.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "SacraDoctrina", "QuoadNos"]
@english_summary "It is fitting (conveniens) for Holy Scripture to convey divine and spiritual truths through corporeal metaphors proportionate to human cognition."
-/
theorem thm_I_q1_a9 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.utiturMetaphoris ∧
    M.utiturMetaphoris ∧
    M.propterInfirmitatemIntellectus ∧
    M.replyResolvesObjection .I_q1_a9 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q1_a9 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q1_a9 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, hQ1, _, _⟩ := hB
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hConv, hMeta, hInf, _⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hConv, hMeta, hInf, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q1.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SensusLitteralis", "SensusSpiritualis", "Lex", "LexVetus"]
@english_summary "Because God is the author of Scripture, both words signify things (literal sense) and signified realities signify further truths (spiritual senses), without equivocation since all spiritual senses are grounded in the literal sense."
-/
theorem thm_I_q1_a10 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.auctorScripturaeDeus ∧
    M.argumentumExSoloLitterali ∧
    M.nullaConfusioExPluriSensu ∧
    M.lexVetusFiguraNovae ∧
    (∀ w, M.sensusPresent .litteralis w → ∃ r, M.significatioPerVerba w r) ∧
    (∀ s w, estSensusSpiritualis s → M.sensusPresent s w → M.sensusSpiritFundInLitt s w) ∧
    M.replyResolvesObjection .I_q1_a10 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q1_a10 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q1_a10 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, hQ1, _, _⟩ := hB
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hAuct, hSolo, hNoConf, hLex, hLitt, hSpir⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hAuct, hSolo, hNoConf, hLex, hLitt, hSpir, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSeNotum", "QuoadSe", "QuoadNos", "Essentia", "Esse"]
@english_summary "The proposition 'God exists' is self-evident in itself (quoad se) because predicate and subject are identical, yet not self-evident to us (quoad nos) because we do not know God's essence."
-/
theorem thm_I_q2_a1 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.deumEssePerSeNotum.quoadSe ∧
    ¬ M.deumEssePerSeNotum.quoadNos ∧
    ¬ M.essentiaDeiNotaQuoadNos ∧
    M.replyResolvesObjection .I_q2_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q2_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q2_a1 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, hQ2, _⟩ := hB
  rcases hQ2 with ⟨hQuoadSe, hNotQuoadNos, hNotEss, _⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hQuoadSe, hNotQuoadNos, hNotEss, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["DemonstratioQuia", "QuoadNos", "PerSe"]
@english_summary "Although not demonstrable propter quid (a priori), God's existence is demonstrable quia (a posteriori) from effects more known to us."
-/
theorem thm_I_q2_a2 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    ¬ M.demonstratioDeumEsse .propterQuid ∧
    M.demonstratioDeumEsse .quia ∧
    M.demonstratioQuiaValida ∧
    M.effectusNotiorQuoadNos ∧
    M.replyResolvesObjection .I_q2_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q2_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q2_a2 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ2, _⟩ := hB
  rcases hQ2 with ⟨_, _, _, hNotPQ, hQuia, hVal, hEff, _⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hNotPQ, hQuia, hVal, hEff, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Motus", "CausaEfficiens", "Possibile", "PerSe", "Ens"]
@english_summary "God's existence is proved by the Five Ways (motion, efficient cause, possibility and necessity, gradation of perfection, governance of things), forbidding per se infinite regress via IP-104 and terminating in ActusPurus."
-/
theorem thm_I_q2_a3 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.deumEsse ∧
    M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
    M.motusExigitPrimumMotorem ∧
    M.causaEfficiensPrima ∧
    M.possibileExigitNecessarium ∧
    M.gradusPerfectionisMaxime ∧
    M.gubernatioOrdinator ∧
    M.malumPermittiturPropterBonum ∧
    (∀ v : ViaQuinque,
      M.causalitasVia v = CausalitasModus.perSe ∧
      ¬ M.regressusInfinitusPerSe v ∧
      M.viaProbat v ∧
      M.viaDucitAdActumPurum v M.deus) ∧
    M.replyResolvesObjection .I_q2_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q2_a3 .res2 .obj2 .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, hQ2, _⟩ := hB
  rcases hQ2 with ⟨_, _, _, _, _, _, _, hDeum, hGrad, hMot, hCaus, hPoss, hGradP, hGub, hMal, hViae⟩
  have hNoInf : ∀ v : ViaQuinque,
      M.causalitasVia v = CausalitasModus.perSe ∧
      ¬ M.regressusInfinitusPerSe v ∧
      M.viaProbat v ∧
      M.viaDucitAdActumPurum v M.deus := fun v => by
    rcases hViae v with ⟨hPerSe, hNotInf, hProb, hAct⟩
    exact ⟨hPerSe,
      M.ip.bridge_IP_104_perSe hIP.2.2.2.1 (M.causalitasVia v) (M.regressusInfinitusPerSe v) hPerSe hNotInf,
      hProb, hAct⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, _⟩
  exact ⟨hDeum, hGrad, hMot, hCaus, hPoss, hGradP, hGub, hMal, hNoInf, hR1, hR2⟩

/--
@provenance st_id="I.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Ens", "Simpliciter"]
@english_summary "It is absolutely true that God is not a body: being pure act without passive potency (via IP-105), God has no corporeal parts, quantity, or potentiality, and is the noblest being."
-/
theorem thm_I_q3_a1 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    ¬ M.estCorpus M.deus ∧
    ¬ M.habetQuantitatem M.deus ∧
    ¬ M.compositioIn M.deus .corpus ∧
    ¬ M.estInPotentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    M.estNobilissimumEns M.deus ∧
    M.replyResolvesObjection .I_q3_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q3_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q3_a1 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q3_a1 .res4 .obj4 .refutedPremise ∧
    M.replyResolvesObjection .I_q3_a1 .res5 .obj5 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ2, hQ3⟩ := hB
  have hAP := M.ip.bridge_IP_105_actusPurus hIP.2.2.2.2 M.ontologia M.deus hQ2.2.2.2.2.2.2.2.2.1
  rcases hQ3 with ⟨hNotCorp, hNotQuant, hNotPot, hNob, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hAllComp, _⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, hR5, _⟩
  exact ⟨hNotCorp, hNotQuant, hAllComp .corpus, hNotPot, hAP.2.1, hNob, hR1, hR2, hR3, hR4, hR5⟩

/--
@provenance st_id="I.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Essentia", "Natura"]
@english_summary "It is impossible for matter to exist in God: God is devoid of prime matter (via IP-105), free of matter-form composition, and is subsistent form itself."
-/
theorem thm_I_q3_a2 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    ¬ M.compositusMateriaForma M.deus ∧
    ¬ M.compositioIn M.deus .materiaEtForma ∧
    ¬ M.ontologia.materiaPrima M.deus ∧
    M.formaPerSeSubsistens M.deus ∧
    M.replyResolvesObjection .I_q3_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q3_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q3_a2 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, hQ2, hQ3⟩ := hB
  have hAP := M.ip.bridge_IP_105_actusPurus hIP.2.2.2.2 M.ontologia M.deus hQ2.2.2.2.2.2.2.2.2.1
  rcases hQ3 with ⟨_, _, _, _, hNotMF, hForma, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hAllComp, _⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hNotMF, hAllComp .materiaEtForma, hAP.2.2, hForma, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q3.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Quidditas", "Natura", "Suppositum"]
@english_summary "God is really identical with His essence, quiddity, and nature; lacking material individuation, there is no composition of suppositum and essence in God."
-/
theorem thm_I_q3_a3 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.idemCumSuaEssentia M.deus ∧
    ¬ M.compositioIn M.deus .suppositumEtEssentia ∧
    M.suppositumDei.subiectum = M.deus ∧
    M.essentiaDei.forma = M.deus ∧
    M.quidditasDei.definitio = M.deus ∧
    M.naturaDei.principium = M.deus ∧
    M.distinctioDei.idemRe M.deus M.essentiaDei.forma ∧
    M.replyResolvesObjection .I_q3_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q3_a3 .res2 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ3⟩ := hB
  rcases hQ3 with ⟨_, _, _, _, _, _, hIdem, hSup, hEss, hQuid, hNat, hDist, _, _, _, _, _, _, _, _, _, _, _, _, hAllComp, _⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, _⟩
  exact ⟨hIdem, hAllComp .suppositumEtEssentia, hSup, hEss, hQuid, hNat, hDist, hR1, hR2⟩

/--
@provenance st_id="I.q3.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "ActusPurus", "Ens"]
@english_summary "In God alone essence and act of being (esse) are identical (Ipsum Esse Subsistens, linked to IP-105), whereas in every creature esse differs from essence and is received by participation."
-/
theorem thm_I_q3_a4 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    ¬ M.compositioIn M.deus .essentiaEtEsse ∧
    M.esseDei.actus = M.essentiaDei.forma ∧
    M.essentiaDei.forma = M.deus ∧
    M.esseIdemCumEssentiaDei M.deus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    M.distinctioDei.idemRe M.essentiaDei.forma M.esseDei.actus ∧
    M.estEssePerEssentiam M.deus ∧
    ¬ M.estEssePerParticipationem M.deus ∧
    (∀ c : M.U, M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus →
      M.inCreaturaEsseDiffEssentia c ∧ M.estEssePerParticipationem c) ∧
    M.replyResolvesObjection .I_q3_a4 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q3_a4 .res2 .obj2 .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, hQ2, hQ3⟩ := hB
  have hAP := M.ip.bridge_IP_105_actusPurus hIP.2.2.2.2 M.ontologia M.deus hQ2.2.2.2.2.2.2.2.2.1
  rcases hQ3 with ⟨_, _, _, _, _, _, _, _, hEss, _, _, _, hEq, hIdem, hDist, hPerEss, hNotPart, hCreat, _, _, _, _, _, _, hAllComp, _⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, _⟩
  exact ⟨hAllComp .essentiaEtEsse, hEq, hEss, hIdem, hAP.1, hDist, hPerEss, hNotPart, hCreat, hR1, hR2⟩

/--
@provenance st_id="I.q3.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Essentia", "AnalogiaEntis", "Simpliciter"]
@english_summary "God is neither contained in a genus properly as a species nor by reduction as a principle, excluding genus-difference composition and establishing analogical (neither univocal nor equivocal) predication."
-/
theorem thm_I_q3_a5 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    ¬ M.estInGenereProper M.deus ∧
    ¬ M.estInGenerePerReductionem M.deus ∧
    ¬ M.compositioIn M.deus .genusEtDifferentia ∧
    M.analogiaDeiEtCreaturae ≠ AnalogiaEntis.univocum ∧
    M.analogiaDeiEtCreaturae ≠ AnalogiaEntis.aequivocum ∧
    M.replyResolvesObjection .I_q3_a5 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q3_a5 .res2 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ3⟩ := hB
  rcases hQ3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotGen, hNotRed, hAna, _, _, _, hAllComp, _⟩
  have hNotUniv : M.analogiaDeiEtCreaturae ≠ AnalogiaEntis.univocum := by
    rcases hAna with h | h <;> rw [h] <;> decide
  have hNotAeq : M.analogiaDeiEtCreaturae ≠ AnalogiaEntis.aequivocum := by
    rcases hAna with h | h <;> rw [h] <;> decide
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, _⟩
  exact ⟨hNotGen, hNotRed, hAllComp .genusEtDifferentia, hNotUniv, hNotAeq, hR1, hR2⟩

/--
@provenance st_id="I.q3.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Accidens", "PerAccidens", "ActusPurus", "Esse"]
@english_summary "There can be no accidents in God: a subject stands in passive potency to an accident, whereas God is pure act without passive potency (via IP-105)."
-/
theorem thm_I_q3_a6 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    ¬ M.habetAccidens M.deus ∧
    ¬ M.compositioIn M.deus .subiectumEtAccidens ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    M.replyResolvesObjection .I_q3_a6 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q3_a6 .res2 .obj2 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ2, hQ3⟩ := hB
  have hAP := M.ip.bridge_IP_105_actusPurus hIP.2.2.2.2 M.ontologia M.deus hQ2.2.2.2.2.2.2.2.2.1
  rcases hQ3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotAcc, _, _, hAllComp, _⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, _⟩
  exact ⟨hNotAcc, hAllComp .subiectumEtAccidens, hAP.2.1, hR1, hR2⟩

/--
@provenance st_id="I.q3.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "ActusPurus", "Esse", "Essentia"]
@english_summary "God is altogether simple (omnino simplex), possessing no parts prior to a whole and excluding every mode of composition."
-/
theorem thm_I_q3_a7 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.estOmninoSimplex M.deus ∧
    ¬ M.partesPrioresToto M.deus ∧
    (∀ m : ModusCompositionis, ¬ M.compositioIn M.deus m) ∧
    M.replyResolvesObjection .I_q3_a7 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q3_a7 .res2 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ3⟩ := hB
  rcases hQ3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSimp, hNotPart, hAllComp, _⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, _⟩
  exact ⟨hSimp, hNotPart, hAllComp, hR1, hR2⟩

/--
@provenance st_id="I.q3.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CausaEfficiens", "Esse", "Virtus", "Simpliciter"]
@english_summary "God does not enter into the composition of other things (with 2 Sed contra entries): refuting the three errors (world-soul, formal being of all things, prime matter), God is the infinite non-material efficient cause of creatures."
-/
theorem thm_I_q3_a8 (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    ¬ M.intratCompositionemAliorum M.deus ∧
    ¬ M.compositioIn M.deus .cumAliis ∧
    M.causaEfficiensNonMaterialis M.deus ∧
    M.virtusInfinitaDei M.deus ∧
    M.hasSedContra .I_q3_a8 .sc1 ∧
    M.hasSedContra .I_q3_a8 .sc2 ∧
    (∀ e : ErrorCompositionisCumAliis, M.errorRefutatus e) ∧
    M.replyResolvesObjection .I_q3_a8 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q3_a8 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q3_a8 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, hQ3⟩ := hB
  rcases hQ3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hAllComp, hNotIntr, hCaus, hVirt, hErr⟩
  rcases hDisp.2.2.2.2.1 with ⟨hSC1, hSC2⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3⟩
  exact ⟨hNotIntr, hAllComp .cumAliis, hCaus, hVirt, hSC1, hSC2, hErr, hR1, hR2, hR3⟩

/-! ## Landmark Many-to-Many *Disputatio* Resolution Theorems -/

/--
@provenance st_id="I.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Simpliciter", "SecundumQuid", "Habitus"]
@english_summary "Landmark disputatio theorem for I.q1.a4: non-bijective article with 0 standalone replies where Respondeo directly resolves both OBJ_1 and OBJ_2."
-/
theorem landmark_disputatio_I_q1_a4_direct_respondeo
    (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    (disputatioOf .I_q1_a4).bijective = false ∧
    (disputatioOf .I_q1_a4).replyCount = 0 ∧
    (disputatioOf .I_q1_a4).directRespObjs = [.obj1, .obj2] ∧
    M.hasObjection .I_q1_a4 .obj1 ∧
    M.hasObjection .I_q1_a4 .obj2 ∧
    M.hasSedContra .I_q1_a4 .sc1 ∧
    (∀ r, ¬ M.hasReply .I_q1_a4 r) ∧
    M.directRespondeoResolves .I_q1_a4 .obj1 ∧
    M.directRespondeoResolves .I_q1_a4 .obj2 ∧
    M.estSpeculativa ∧ M.estPractica ∧ M.magisSpeculativaQuamPractica := by
  obtain ⟨_, hDisp, hQ1, _, _⟩ := hB
  rcases hDisp.2.2.1 with ⟨hO1, hO2, hSC1, hNoRep, hD1, hD2⟩
  exact ⟨rfl, rfl, rfl, hO1, hO2, hSC1, hNoRep, hD1, hD2,
    hQ1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hQ1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hQ1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q1.a8" locus="ad2" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Ratio", "SecundumQuid"]
@english_summary "Landmark disputatio theorem for I.q1.a8: repaired Ad secundum establishing the strictly distinct three-tier authority hierarchy (Scripture > Doctors > Philosophers) grounded in grace perfecting nature."
-/
theorem landmark_disputatio_I_q1_a8_repaired_ad_secundum
    (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.hasReply .I_q1_a8 .res2 ∧
    M.replyResolvesObjection .I_q1_a8 .res2 .obj2 .refutedPremise ∧
    M.adSecundumReparatum_I_q1_a8 ∧
    M.gratiaPerficitNaturam ∧
    M.certitudoAuctoritatis .scripturaCanonica = .proprieExNecessitate ∧
    M.certitudoAuctoritatis .doctoresEcclesiae = .proprieProbabiliter ∧
    M.certitudoAuctoritatis .philosophiNaturales = .extrinsecumProbabiliter ∧
    M.certitudoAuctoritatis .scripturaCanonica ≠ M.certitudoAuctoritatis .doctoresEcclesiae ∧
    M.certitudoAuctoritatis .doctoresEcclesiae ≠ M.certitudoAuctoritatis .philosophiNaturales ∧
    M.certitudoAuctoritatis .scripturaCanonica ≠ M.certitudoAuctoritatis .philosophiNaturales := by
  obtain ⟨_, hDisp, hQ1, _, _⟩ := hB
  rcases hDisp.2.2.2.1 with ⟨_, _, _, _, hRep2, _, hRes2⟩
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, hRepFlag, hGrat, hScr, hDoc, hPhil, _⟩
  refine ⟨hRep2, hRes2, hRepFlag, hGrat, hScr, hDoc, hPhil, ?_, ?_, ?_⟩
  · rw [hScr, hDoc]; decide
  · rw [hDoc, hPhil]; decide
  · rw [hScr, hPhil]; decide

/--
@provenance st_id="I.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSeNotum", "QuoadSe", "QuoadNos", "Essentia", "Esse"]
@english_summary "Landmark disputatio theorem for I.q2.a1: epistemic separation of quoad se and not quoad nos for Deum esse, resolving all three objections."
-/
theorem landmark_disputatio_I_q2_a1_quoadSe_not_quoadNos
    (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.deumEssePerSeNotum.quoadSe ∧
    ¬ M.deumEssePerSeNotum.quoadNos ∧
    ¬ M.essentiaDeiNotaQuoadNos ∧
    M.replyResolvesObjection .I_q2_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q2_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q2_a1 .res3 .obj3 .distinguishedSecundumQuid :=
  thm_I_q2_a1 M hB

/--
@provenance st_id="I.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Motus", "CausaEfficiens", "Possibile", "PerSe"]
@english_summary "Landmark disputatio theorem for I.q2.a3: all Five Ways are essentially ordered (per se), reject infinite regress under IP-104, and terminate in ActusPurus with simplicity derived via IP-105."
-/
theorem landmark_disputatio_I_q2_a3_five_ways_actusPurus
    (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.deumEsse ∧
    M.ip.IP_103_quidquid_movetur_ab_alio ∧
    M.ip.IP_104_non_regressus_in_infinitum_per_se ∧
    M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
    (M.ontologia.esseIdemCumEssentia M.deus ∧
     ¬ M.ontologia.habetPotentiamPass M.deus ∧
     ¬ M.ontologia.materiaPrima M.deus) ∧
    (∀ v : ViaQuinque,
      M.causalitasVia v = CausalitasModus.perSe ∧
      ¬ M.regressusInfinitusPerSe v ∧
      M.viaProbat v ∧
      M.viaDucitAdActumPurum v M.deus) := by
  have hA3 := thm_I_q2_a3 M hB
  obtain ⟨hIP, _, _, _, _⟩ := hB
  have hAP := M.ip.bridge_IP_105_actusPurus hIP.2.2.2.2 M.ontologia M.deus hA3.2.1
  exact ⟨hA3.1, hIP.2.2.1, hIP.2.2.2.1, hA3.2.1, hAP, hA3.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q3.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "ActusPurus", "IdemRe"]
@english_summary "Landmark disputatio theorem for I.q3.a4: real identity of Esse and Essentia in God (Ipsum Esse Subsistens) contrasted with real distinction and participation in every creature."
-/
theorem landmark_disputatio_I_q3_a4_esse_eq_essentia_vs_creatures
    (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.esseDei.actus = M.essentiaDei.forma ∧
    M.essentiaDei.forma = M.deus ∧
    M.esseIdemCumEssentiaDei M.deus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    M.distinctioDei.idemRe M.essentiaDei.forma M.esseDei.actus ∧
    M.estEssePerEssentiam M.deus ∧
    ¬ M.estEssePerParticipationem M.deus ∧
    (∀ c : M.U, M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus →
      M.inCreaturaEsseDiffEssentia c ∧ M.estEssePerParticipationem c) := by
  have hA4 := thm_I_q3_a4 M hB
  exact ⟨hA4.2.1, hA4.2.2.1, hA4.2.2.2.1, hA4.2.2.2.2.1,
    hA4.2.2.2.2.2.1, hA4.2.2.2.2.2.2.1, hA4.2.2.2.2.2.2.2.1, hA4.2.2.2.2.2.2.2.2.1⟩

/-- Landmark structural theorem certifying double `Sed contra` and error refutations in `I.q3.a8`. -/
theorem landmark_disputatio_I_q3_a8_double_sed_contra
    (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    (disputatioOf .I_q3_a8).sedContraCount = 2 ∧
    M.hasSedContra .I_q3_a8 .sc1 ∧
    M.hasSedContra .I_q3_a8 .sc2 ∧
    M.errorRefutatus .animaMundi ∧
    M.errorRefutatus .esseFormaleOmnium ∧
    M.errorRefutatus .materiaPrima := by
  have hA8 := thm_I_q3_a8 M hB
  exact ⟨rfl, hA8.2.2.2.2.1, hA8.2.2.2.2.2.1,
    hA8.2.2.2.2.2.2.1 .animaMundi,
    hA8.2.2.2.2.2.2.1 .esseFormaleOmnium,
    hA8.2.2.2.2.2.2.1 .materiaPrima⟩

/-- Universal disputatio coverage theorem derived from `RespondeoBody`. -/
theorem cluster_disputatio_coverage
    (M : I_Q01_Q03State) (hB : RespondeoBody M)
    (a : ArticulusCluster) (o : ObjectionTag) (hO : M.hasObjection a o) :
    (∃ r m, M.hasReply a r ∧ M.replyResolvesObjection a r o m) ∨
    M.directRespondeoResolves a o :=
  hB.2.1.1 a o hO

/-! ## Non-Vacuity, Implicit-Premise Coupling, and Consistency Certification -/

/-- `RespondeoBody` actively requires all five isolated bridge premises (`IP-101`..`IP-105`). -/
theorem respondeoBody_requires_implicitPremises (M : I_Q01_Q03State) (hB : RespondeoBody M) :
    M.ip.IP_101_subalternatio_principiorum ∧
    M.ip.IP_102_unitas_objecti_formalis ∧
    M.ip.IP_103_quidquid_movetur_ab_alio ∧
    M.ip.IP_104_non_regressus_in_infinitum_per_se ∧
    M.ip.IP_105_esse_non_receptum_in_potentia :=
  hB.1

/-- Suspending `ImplicitPremises` (`suspendedIP`) strictly refutes `RespondeoBody`, proving non-vacuity. -/
theorem suspendedIP_refutes_respondeoBody (M : I_Q01_Q03State) (hSusp : M.ip = suspendedIP) :
    ¬ RespondeoBody M := by
  intro hB
  have h101 : M.ip.IP_101_subalternatio_principiorum := hB.1.1
  rw [hSusp] at h101
  exact h101

/-- Minimal two-element domain distinguishing God (`actusPurusDeus`) from a creature. -/
private inductive TwoEntity where
  | deusW
  | creaturaW
  deriving DecidableEq, Repr

/-- Minimal constructive witness certifying that `RespondeoBody` is mutually consistent and non-vacuously satisfiable. -/
theorem respondeoBody_consistent : ∃ M : I_Q01_Q03State, RespondeoBody M := by
  let ont : OntologiaPrima TwoEntity := {
    gradus := fun
      | .deusW => .actusPurusDeus
      | .creaturaW => .substantiaCompositaRationalis
    esseIdemCumEssentia := fun
      | .deusW => True
      | .creaturaW => False
    habetPotentiamPass := fun
      | .deusW => False
      | .creaturaW => True
    materiaPrima := fun
      | .deusW => False
      | .creaturaW => True
    formaSubstantialis := fun _ => True
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := by
      intro x hx
      cases x with
      | deusW => exact ⟨trivial, id, id⟩
      | creaturaW => cases hx
    accidens_aptitudo := by
      intro x hx
      cases x <;> rcases hx with h | h <;> cases h
    inhaerens_actualis := by
      intro x hx
      cases x <;> cases hx
    species_sine_subiecto := by
      intro x hx
      cases x <;> cases hx
  }
  let ordM : OrdoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  let sd : SacraDoctrina Bool := {
    scientiaSuperna := true
    scientiaSubalterna := false
    revelatioDivina := fun _ => True
    subalternatio := True
  }
  let M : I_Q01_Q03State := {
    ip := defaultIP
    U := TwoEntity
    ontologia := ont
    ordoModalis := ordM
    Scientia := Bool
    Auctoritas := Unit
    VerbumScripturae := Unit
    ResSignificata := Unit
    deus := .deusW
    sacraDoctrina := sd
    philosophiaNaturalis := true
    essentiaDei := ⟨.deusW⟩
    esseDei := ⟨.deusW⟩
    quidditasDei := ⟨.deusW⟩
    naturaDei := ⟨.deusW⟩
    suppositumDei := ⟨.deusW⟩
    distinctioDei := ⟨fun x y => x = y, fun _ _ => False⟩
    hasObjection := fun a o =>
      match a, o with
      | .I_q1_a4, .obj1 => True
      | .I_q1_a4, .obj2 => True
      | .I_q1_a8, .obj1 => True
      | .I_q1_a8, .obj2 => True
      | _, _ => False
    hasSedContra := fun a s =>
      match a, s with
      | .I_q1_a4, .sc1 => True
      | .I_q1_a8, .sc1 => True
      | .I_q3_a8, .sc1 => True
      | .I_q3_a8, .sc2 => True
      | _, _ => False
    hasReply := fun a r =>
      match a, r with
      | .I_q1_a4, _ => False
      | _, _ => True
    replyResolvesObjection := fun a r o m => (r, o, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    praeterPhilosophiamNecessaria := True
    salusHumana := True
    beatitudoSupernaturalis := True
    exceditRationemNaturalem := True
    veritatesRationalesRevelatae := True
    estScientia := fun _ => True
    habitusScientiae := fun _ => True
    scientiaQualificata := ⟨fun _ => True, fun _ _ => True⟩
    ratioFormalis := fun _ => ⟨"divinitusRevelabile"⟩
    ratioDivinitusRevelabilis := ⟨"divinitusRevelabile"⟩
    estUnaScientia := True
    estSpeculativa := True
    estPractica := True
    magisSpeculativaQuamPractica := True
    nobiliorAliisScientiis := fun _ => True
    aliaeScientiaeAncillae := fun _ => True
    nobilitasScientiae := fun b => if b then 1 else 2
    estSapientiaSimpliciter := True
    virtusIntellectualis := fun _ => True
    iudicatEtOrdinatAlias := fun _ => True
    subiectumScientiae := fun _ => .deusW
    subRationeDei := fun _ => True
    argumentaturExPrincipiis := True
    argumentaturAdPrincipia := False
    genusAuctoritatis := fun _ => .scripturaCanonica
    certitudoAuctoritatis := fun
      | .scripturaCanonica => .proprieExNecessitate
      | .doctoresEcclesiae => .proprieProbabiliter
      | .philosophiNaturales => .extrinsecumProbabiliter
    gratiaPerficitNaturam := True
    adSecundumReparatum_I_q1_a8 := True
    utiturMetaphoris := True
    propterInfirmitatemIntellectus := True
    auctorScripturaeDeus := True
    sensusPresent := fun _ _ => True
    significatioPerVerba := fun _ _ => True
    sensusSpiritFundInLitt := fun _ _ => True
    argumentumExSoloLitterali := True
    nullaConfusioExPluriSensu := True
    lexVetusFiguraNovae := True
    deumEsse := True
    deumEssePerSeNotum := ⟨True, False⟩
    essentiaDeiNotaQuoadNos := False
    demonstratioDeumEsse := fun
      | .propterQuid => False
      | .quia => True
    demonstratioQuiaValida := True
    effectusNotiorQuoadNos := True
    causalitasVia := fun _ => .perSe
    viaProbat := fun _ => True
    regressusInfinitusPerSe := fun _ => False
    viaDucitAdActumPurum := fun _ x => x = .deusW
    motusExigitPrimumMotorem := True
    causaEfficiensPrima := True
    possibileExigitNecessarium := True
    gradusPerfectionisMaxime := True
    gubernatioOrdinator := True
    malumPermittiturPropterBonum := True
    compositioIn := fun _ _ => False
    estCorpus := fun _ => False
    habetQuantitatem := fun _ => False
    estInPotentia := fun _ => False
    estNobilissimumEns := fun x => x = .deusW
    compositusMateriaForma := fun _ => False
    formaPerSeSubsistens := fun x => x = .deusW
    idemCumSuaEssentia := fun x => x = .deusW
    esseIdemCumEssentiaDei := fun x => x = .deusW
    estEssePerEssentiam := fun x => x = .deusW
    estEssePerParticipationem := fun x => x ≠ .deusW
    inCreaturaEsseDiffEssentia := fun x => x ≠ .deusW
    estInGenereProper := fun _ => False
    estInGenerePerReductionem := fun _ => False
    analogiaDeiEtCreaturae := .analogiaProportionalitatis
    habetAccidens := fun _ => False
    estOmninoSimplex := fun x => x = .deusW
    partesPrioresToto := fun _ => False
    intratCompositionemAliorum := fun _ => False
    errorRefutatus := fun _ => True
    causaEfficiensNonMaterialis := fun x => x = .deusW
    virtusInfinitaDei := fun x => x = .deusW
  }
  refine ⟨M, defaultIP_conjunction, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [M, disputatioOf] at hO ⊢
    · intro _ _ _ _ h; exact h
    · exact ⟨trivial, trivial, trivial, fun _ h => h,
        by decide, by decide⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial,
        by decide, by decide⟩
    · exact ⟨trivial, trivial⟩
    · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide
  · -- CoreQ1_SacraDoctrina
    refine ⟨trivial, trivial, trivial, trivial, trivial, trivial,
      trivial, trivial, trivial, trivial, trivial,
      trivial, rfl, by decide,
      trivial, trivial, trivial, trivial, trivial,
      trivial, trivial, by decide, trivial, trivial,
      trivial, trivial, trivial, trivial,
      rfl, trivial,
      trivial, id, trivial, trivial, rfl, rfl, rfl,
      trivial, trivial, trivial,
      trivial, trivial, trivial, trivial,
      fun _ _ => ⟨(), trivial⟩, fun _ _ _ _ => trivial⟩
  · -- CoreQ2_AnDeusSit
    refine ⟨trivial, id, id, id, trivial, trivial, trivial,
      trivial, rfl, trivial, trivial, trivial, trivial, trivial, trivial,
      fun _ => ⟨rfl, id, trivial, rfl⟩⟩
  · -- CoreQ3_Simplicitas
    refine ⟨id, id, id, rfl, id, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      rfl, rfl, rfl, rfl, (fun h => h rfl), ?_,
      id, id, Or.inr rfl, id, rfl, id, fun _ => id,
      id, rfl, rfl, fun _ => trivial⟩
    intro c hc
    cases c with
    | deusW => exact False.elim (hc rfl)
    | creaturaW => exact ⟨by decide, by decide⟩

end FormalSumma.Adjudicated.I_Q01_Q03
