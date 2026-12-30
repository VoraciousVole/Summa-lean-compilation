import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="I.q1.a1" locus="cluster_header" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Esse", "Essentia", "Natura", "Quidditas", "Suppositum", "Habitus", "Beatitudo", "Simpliciter", "SecundumSe", "Conveniens", "SensusLitteralis", "SensusSpiritualis", "Lex", "LexVetus", "Ens", "QuoadNos", "PerSe", "PerSeNotum", "DemonstratioQuia", "CausaEfficiens", "Motus", "Possibile", "Accidens", "PerAccidens", "Virtus", "ActusPurus"]
@english_summary "BlindA independent specification-only formalization of Summa Theologiae Prima Pars, Questions 1-3 (21 articles): Sacred Doctrine, the Existence of God, and Divine Simplicity. Pure Prop and structure signatures with zero tactic proofs."
-/

namespace FormalSumma.BlindA.I_Q01_Q03

open FormalSumma.Kernel

/-! ### Auxiliary Structural & Dialectical Types -/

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

/-- Objection tags indexed up to the maximum objection count in this cluster (5 in `I.q3.a1`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad quintum`) indexed up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5
  deriving DecidableEq, Repr

/-- Sed contra tags (noting `I.q3.a8` carries two `Sed contra` entries). -/
inductive SedContraTag where
  | sc1 | sc2
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster disputatio map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Qualifications (`respectus`) used across `I.q1.a2`, `I.q1.a4`, `I.q1.a5`, `I.q1.a6`. -/
inductive RespectusScientiae where
  | speculativa
  | practica
  | certitudo
  | dignitasMateriae
  | ordoCausaeAltissimae
  | modusArgumentandi
  | subalternatio
  deriving DecidableEq, Repr

/-- Classification of authorities deployed in sacred doctrine (`I.q1.a8`, incl. repaired `Ad secundum`). -/
inductive GenusAuctoritatis where
  | scripturaCanonica
  | doctoresEcclesiae
  | philosophiNaturales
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

/-- Two modes of demonstration distinguished in `I.q2.a2`. -/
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

/-- Three errors on God entering into composition with creatures refuted in `I.q3.a8`. -/
inductive ErrorCompositionisCumAliis where
  | animaMundi
  | esseFormaleOmnium
  | materiaPrima
  deriving DecidableEq, Repr

/-- Pure data record describing the many-to-many disputatio structure of one article. -/
structure DisputatioSignature where
  articulus       : ArticulusCluster
  objectionCount  : Nat
  sedContraCount  : Nat
  replyCount      : Nat
  bijective       : Bool
  directRespObjs  : List ObjectionTag
  replyMappings   : List (ReplyTag × ObjectionTag × ResolutionMode)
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

/-! ### Top-Level Specification Record -/

/--
Top-level specification record for `I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas`.
Integrates kernel ontology (`OntologiaPrima`), modality (`OrdoModalis`), epistemic distinctions
(`PerSeNotumStatus`, `QualifiedPred`, `DistinctioReEtRatione`, `AnalogiaEntis`, `CausalitasModus`),
concept-locked wrappers (`Essentia`, `Esse`, `Quidditas`, `Natura`, `Suppositum`, `SacraDoctrina`),
and many-to-many objection/resolution predicates for all 21 articles.
-/
structure SpecI_Q01_Q03 (U : Type) where
  -- Core Kernel Backbones
  ontologia                  : OntologiaPrima U
  ordoModalis                : OrdoModalis
  Scientia                   : Type
  Auctoritas                 : Type
  VerbumScripturae           : Type
  ResSignificata             : Type
  deus                       : U
  sacraDoctrina              : SacraDoctrina Scientia
  habitusScientiae           : Scientia → Prop
  virtusIntellectualis       : Scientia → Prop
  beatitudoFinis             : Prop
  salusHumana                : Prop
  -- Concept-Locked Divine Terms (I.q3.a3–I.q3.a4)
  essentiaDei                : Essentia U
  esseDei                    : Esse U
  quidditasDei               : Quidditas U
  naturaDei                  : Natura U
  suppositumDei              : Suppositum U
  distinctioDei              : DistinctioReEtRatione U
  -- Many-to-Many Disputatio Interface
  hasObjection               : ArticulusCluster → ObjectionTag → Prop
  hasSedContra               : ArticulusCluster → SedContraTag → Prop
  hasReply                   : ArticulusCluster → ReplyTag → Prop
  replyResolvesObjection     : ArticulusCluster → ReplyTag → ObjectionTag → ResolutionMode → Prop
  directRespondeoResolves    : ArticulusCluster → ObjectionTag → Prop
  -- Disputatio Well-Formedness & Landmarks
  disputatioCoverage :
    ∀ a o, hasObjection a o →
      (∃ r m, hasReply a r ∧ replyResolvesObjection a r o m) ∨ directRespondeoResolves a o
  disputatioRespectsPacket :
    ∀ a r o m, replyResolvesObjection a r o m → (r, o, m) ∈ (disputatioOf a).replyMappings
  disputatioNonBij_I_q1_a4 :
    hasObjection .I_q1_a4 .obj1 ∧
    hasObjection .I_q1_a4 .obj2 ∧
    hasSedContra .I_q1_a4 .sc1 ∧
    (∀ r, ¬ hasReply .I_q1_a4 r) ∧
    directRespondeoResolves .I_q1_a4 .obj1 ∧
    directRespondeoResolves .I_q1_a4 .obj2
  disputatioRepaired_I_q1_a8 :
    hasObjection .I_q1_a8 .obj1 ∧
    hasObjection .I_q1_a8 .obj2 ∧
    hasSedContra .I_q1_a8 .sc1 ∧
    hasReply .I_q1_a8 .res1 ∧
    hasReply .I_q1_a8 .res2 ∧
    replyResolvesObjection .I_q1_a8 .res1 .obj1 .refutedPremise ∧
    replyResolvesObjection .I_q1_a8 .res2 .obj2 .refutedPremise
  disputatioDoubleSC_I_q3_a8 :
    hasSedContra .I_q3_a8 .sc1 ∧ hasSedContra .I_q3_a8 .sc2
  -- Question 1: Sacra Doctrina (a.1–a.10)
  philosophiaNaturalis       : Scientia
  praeterPhilosophiamNec     : Prop
  exceditRationemNaturalem   : Prop
  veritatesRationalesRevel   : Prop
  estScientia                : Scientia → Prop
  scientiaQualificata        : QualifiedPred Scientia RespectusScientiae
  ratioFormalis              : Scientia → Ratio
  ratioDivinitusRevelabilis  : Ratio
  estUnaScientia             : Prop
  estSpeculativa             : Prop
  estPractica                : Prop
  magisSpeculativaQuamPract  : Prop
  nobiliorAliisScientiis     : Scientia → Prop
  aliaeScientiaeAncillae     : Scientia → Prop
  estSapientiaSimpliciter    : Prop
  iudicatEtOrdinatAlias      : Scientia → Prop
  subiectumScientiae         : Scientia → U
  subRationeDei              : U → Prop
  argumentaturExPrincipiis   : Prop
  argumentaturAdPrincipia    : Prop
  genusAuctoritatis          : Auctoritas → GenusAuctoritatis
  argPropriumNecessarium     : Auctoritas → Prop
  argPropriumProbabile       : Auctoritas → Prop
  argExtrinsecumProbabile    : Auctoritas → Prop
  gratiaPerficitNaturam      : Prop
  adSecundumReparatum_a8     : Prop
  utiturMetaphoris           : Prop
  propterInfirmitatemIntel   : Prop
  auctorScripturaeDeus       : Prop
  sensusPresent              : SensusScripturae → VerbumScripturae → Prop
  significatioPerVerba       : VerbumScripturae → ResSignificata → Prop
  significatioPerRes         : ResSignificata → ResSignificata → Prop
  sensusSpiritFundInLitt     : SensusScripturae → VerbumScripturae → Prop
  argumentumExSoloLitterali  : Prop
  lexVetusFiguraNovae        : Prop
  -- Question 2: An Deus Sit (a.1–a.3)
  deumEsse                   : Prop
  deumEssePerSeNotum         : PerSeNotumStatus
  essentiaDeiNotaQuoadNos    : Prop
  demonstratioDeumEsse       : ModusDemonstrationis → Prop
  demonstratioQuiaValida     : Prop
  effectusNotiorQuoadNos     : Prop
  causalitasVia              : ViaQuinque → CausalitasModus
  viaProbat                  : ViaQuinque → Prop
  regressusInfinitusPerSe    : ViaQuinque → Prop
  viaDucitAdActumPurum       : ViaQuinque → U → Prop
  motusExigitPrimumMotorem   : Prop
  causaEfficiensPrima        : Prop
  possibileExigitNecessarium : Prop
  gradusPerfectionisMaxime   : Prop
  gubernatioOrdinator        : Prop
  -- Question 3: De Dei Simplicitate (a.1–a.8)
  compositioIn               : U → ModusCompositionis → Prop
  estCorpus                  : U → Prop
  estInPotentia              : U → Prop
  estNobilissimumEns         : U → Prop
  compositusMateriaForma     : U → Prop
  formaPerSeSubsistens       : U → Prop
  idemCumSuaEssentia         : U → Prop
  esseIdemCumEssentiaDei     : U → Prop
  estEssePerEssentiam        : U → Prop
  estEssePerParticipationem  : U → Prop
  inCreaturaEsseDiffEssentia : U → Prop
  estInGenereProper          : U → Prop
  estInGenerePerReductionem  : U → Prop
  analogiaDeiEtCreaturae     : AnalogiaEntis
  habetAccidens              : U → Prop
  estOmninoSimplex           : U → Prop
  partesPrioresToto          : U → Prop
  intratCompositionemAliorum : U → Prop
  errorRefutatus             : ErrorCompositionisCumAliis → Prop
  causaEfficiensNonMaterialis : U → Prop
  virtusInfinitaDei          : U → Prop
  -- Coupling Principles linking Kernel and Cluster Domain
  kernelEsseEqEssentia :
    ∀ x, ontologia.gradus x = GradusEntis.actusPurusDeus →
      esseIdemCumEssentiaDei x ∧ ontologia.esseIdemCumEssentia x
  via_perSe_non_infinita :
    ∀ v, causalitasVia v = CausalitasModus.perSe → ¬ regressusInfinitusPerSe v
  sacraDoctrina_ratio_subiecti :
    sacraDoctrina.revelatioDivina sacraDoctrina.scientiaSubalterna ∧
    sacraDoctrina.subalternatio ∧
    subiectumScientiae sacraDoctrina.scientiaSubalterna = deus
  auctoritas_gradus_I_q1_a8 :
    ∀ a,
      (genusAuctoritatis a = GenusAuctoritatis.scripturaCanonica → argPropriumNecessarium a) ∧
      (genusAuctoritatis a = GenusAuctoritatis.doctoresEcclesiae → argPropriumProbabile a) ∧
      (genusAuctoritatis a = GenusAuctoritatis.philosophiNaturales → argExtrinsecumProbabile a)
  sensus_spiritualis_fundamentum :
    ∀ s w, estSensusSpiritualis s → sensusPresent s w → sensusSpiritFundInLitt s w

/-! ### Dialectical Landmark Signatures -/

/-- Dialectical landmark `I.q1.a4`: non-bijective article with 0 replies and direct Respondeo resolution of `OBJ_1` and `OBJ_2`. -/
def landmark_I_q1_a4_direct_respondeo {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  (disputatioOf .I_q1_a4).bijective = false ∧
  (disputatioOf .I_q1_a4).replyCount = 0 ∧
  (disputatioOf .I_q1_a4).directRespObjs = [.obj1, .obj2] ∧
  (∀ r, ¬ S.hasReply .I_q1_a4 r) ∧
  S.directRespondeoResolves .I_q1_a4 .obj1 ∧
  S.directRespondeoResolves .I_q1_a4 .obj2 ∧
  S.estSpeculativa ∧ S.estPractica ∧ S.magisSpeculativaQuamPract

/-- Dialectical landmark `I.q1.a8`: repaired `Ad secundum` distinguishing proper Scripture authority from extrinsic philosophical argument. -/
def landmark_I_q1_a8_repaired_ad_secundum {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.hasReply .I_q1_a8 .res2 ∧
  S.replyResolvesObjection .I_q1_a8 .res2 .obj2 .refutedPremise ∧
  S.adSecundumReparatum_a8 ∧
  S.gratiaPerficitNaturam ∧
  (∀ a, S.genusAuctoritatis a = GenusAuctoritatis.scripturaCanonica →
    S.argPropriumNecessarium a) ∧
  (∀ a, S.genusAuctoritatis a = GenusAuctoritatis.philosophiNaturales →
    S.argExtrinsecumProbabile a)

/-- Dialectical landmark `I.q2.a1`: epistemic separation of `quoadSe` vs. `quoadNos` for `Deum esse`. -/
def landmark_I_q2_a1_quoadSe_vs_quoadNos {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.deumEssePerSeNotum.quoadSe ∧
  ¬ S.deumEssePerSeNotum.quoadNos ∧
  ¬ S.essentiaDeiNotaQuoadNos

/-- Dialectical landmark `I.q2.a3`: the Five Ways (`Quinque Viae`) terminate in `ActusPurus`. -/
def landmark_I_q2_a3_five_ways_to_actusPurus {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.ontologia.gradus S.deus = GradusEntis.actusPurusDeus ∧
  S.motusExigitPrimumMotorem ∧
  S.causaEfficiensPrima ∧
  S.possibileExigitNecessarium ∧
  S.gradusPerfectionisMaxime ∧
  S.gubernatioOrdinator ∧
  (∀ v : ViaQuinque, S.causalitasVia v = CausalitasModus.perSe ∧
    S.viaProbat v ∧ S.viaDucitAdActumPurum v S.deus)

/-- Dialectical landmark `I.q3.a4`: real identity of `Esse` and `Essentia` in God, contrasting with creatures. -/
def landmark_I_q3_a4_esse_equals_essentia {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.esseDei.actus = S.essentiaDei.forma ∧
  S.essentiaDei.forma = S.deus ∧
  S.esseIdemCumEssentiaDei S.deus ∧
  S.ontologia.esseIdemCumEssentia S.deus ∧
  S.estEssePerEssentiam S.deus ∧
  ¬ S.estEssePerParticipationem S.deus ∧
  (∀ c, S.ontologia.gradus c ≠ GradusEntis.actusPurusDeus →
    S.inCreaturaEsseDiffEssentia c)

/-! ### Per-Article Bilingual Specifications (21 Articles) -/

/--
@provenance st_id="I.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Beatitudo", "Conveniens", "SecundumSe"]
@english_summary "Whether, besides philosophy, any further doctrine is required: revealed sacred doctrine is necessary for human salvation toward a supernatural end exceeding natural reason."
-/
def thesis_I_q1_a1 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.praeterPhilosophiamNec ∧
  S.salusHumana ∧
  S.beatitudoFinis ∧
  S.exceditRationemNaturalem ∧
  S.ordoModalis.necessariumExSuppositione S.veritatesRationalesRevel ∧
  S.ordoModalis.conveniens S.veritatesRationalesRevel ∧
  S.replyResolvesObjection .I_q1_a1 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q1_a1 .res2 .obj2 .refutedPremise

/--
@provenance st_id="I.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Habitus", "SecundumSe", "Simpliciter"]
@english_summary "Whether sacred doctrine is a science: it is a subalternate science deriving its principles from the higher science of God and the blessed by divine revelation."
-/
def thesis_I_q1_a2 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.estScientia S.sacraDoctrina.scientiaSubalterna ∧
  S.habitusScientiae S.sacraDoctrina.scientiaSubalterna ∧
  S.sacraDoctrina.subalternatio ∧
  S.sacraDoctrina.revelatioDivina S.sacraDoctrina.scientiaSubalterna ∧
  S.scientiaQualificata.secundumQuid .subalternatio S.sacraDoctrina.scientiaSubalterna ∧
  S.replyResolvesObjection .I_q1_a2 .res1 .obj1 .distinguishedSecundumQuid ∧
  S.replyResolvesObjection .I_q1_a2 .res2 .obj2 .refutedPremise

/--
@provenance st_id="I.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Habitus", "SecundumSe"]
@english_summary "Whether sacred doctrine is one science: the unity of a habit is determined by its formal object, namely all things insofar as they are divinely revealable."
-/
def thesis_I_q1_a3 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.estUnaScientia ∧
  S.ratioFormalis S.sacraDoctrina.scientiaSubalterna = S.ratioDivinitusRevelabilis ∧
  S.replyResolvesObjection .I_q1_a3 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q1_a3 .res2 .obj2 .refutedPremise

/--
@provenance st_id="I.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Simpliciter", "Habitus"]
@english_summary "Whether sacred doctrine is a practical science (non-bijective: 0 replies, direct Respondeo resolving OBJ_1 and OBJ_2): being one, it is both speculative and practical, yet more speculative because directed principally to divine things."
-/
def thesis_I_q1_a4 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  landmark_I_q1_a4_direct_respondeo S ∧
  S.scientiaQualificata.secundumQuid .speculativa S.sacraDoctrina.scientiaSubalterna ∧
  S.scientiaQualificata.secundumQuid .practica S.sacraDoctrina.scientiaSubalterna

/--
@provenance st_id="I.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Simpliciter", "SecundumSe", "Beatitudo"]
@english_summary "Whether sacred doctrine is nobler than other sciences: partly speculative and partly practical, it transcends all other sciences in certainty from divine light, dignity of subject, and highest beatific end."
-/
def thesis_I_q1_a5 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.nobiliorAliisScientiis S.philosophiaNaturalis ∧
  S.aliaeScientiaeAncillae S.philosophiaNaturalis ∧
  S.scientiaQualificata.secundumQuid .certitudo S.sacraDoctrina.scientiaSubalterna ∧
  S.scientiaQualificata.secundumQuid .dignitasMateriae S.sacraDoctrina.scientiaSubalterna ∧
  S.replyResolvesObjection .I_q1_a5 .res1 .obj1 .distinguishedSecundumQuid ∧
  S.replyResolvesObjection .I_q1_a5 .res2 .obj2 .refutedPremise

/--
@provenance st_id="I.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Simpliciter", "Virtus", "Habitus"]
@english_summary "Whether sacred doctrine is the same as wisdom: it is wisdom simpliciter above all human wisdom, judging and ordering all other sciences through the highest cause."
-/
def thesis_I_q1_a6 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.estSapientiaSimpliciter ∧
  S.virtusIntellectualis S.sacraDoctrina.scientiaSubalterna ∧
  S.iudicatEtOrdinatAlias S.philosophiaNaturalis ∧
  S.scientiaQualificata.simpliciter S.sacraDoctrina.scientiaSubalterna ∧
  S.replyResolvesObjection .I_q1_a6 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q1_a6 .res2 .obj2 .distinguishedSecundumQuid ∧
  S.replyResolvesObjection .I_q1_a6 .res3 .obj3 .distinguishedSecundumQuid

/--
@provenance st_id="I.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Ens", "SecundumSe"]
@english_summary "Whether God is the object (subiectum) of this science: God Himself is the proper subject of sacred doctrine, and all other things are treated under the formal ratio of God."
-/
def thesis_I_q1_a7 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.subiectumScientiae S.sacraDoctrina.scientiaSubalterna = S.deus ∧
  S.subRationeDei S.deus ∧
  S.replyResolvesObjection .I_q1_a7 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q1_a7 .res2 .obj2 .refutedPremise

/--
@provenance st_id="I.q1.a8" locus="respondeo_et_ad2" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Simpliciter", "SecundumSe"]
@english_summary "Whether sacred doctrine is a matter of argument (with repaired Ad secundum): it does not argue to prove its first principles, but argues from revealed principles, using canonical Scripture properly and necessarily, doctors properly and probably, and philosophers extrinsically and probably because grace perfects nature."
-/
def thesis_I_q1_a8 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.argumentaturExPrincipiis ∧
  ¬ S.argumentaturAdPrincipia ∧
  landmark_I_q1_a8_repaired_ad_secundum S ∧
  S.replyResolvesObjection .I_q1_a8 .res1 .obj1 .refutedPremise

/--
@provenance st_id="I.q1.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "SacraDoctrina", "QuoadNos"]
@english_summary "Whether Holy Scripture should use metaphors: it is fitting (conveniens) for Holy Writ to present divine and spiritual truths under corporeal likenesses proportionate to human cognition."
-/
def thesis_I_q1_a9 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.ordoModalis.conveniens S.utiturMetaphoris ∧
  S.utiturMetaphoris ∧
  S.propterInfirmitatemIntel ∧
  S.replyResolvesObjection .I_q1_a9 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q1_a9 .res2 .obj2 .refutedPremise ∧
  S.replyResolvesObjection .I_q1_a9 .res3 .obj3 .refutedPremise

/--
@provenance st_id="I.q1.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SensusLitteralis", "SensusSpiritualis", "Lex", "LexVetus"]
@english_summary "Whether in Holy Scripture a word may have several senses: because God is its author, both words signify things (literal sense) and the things signified themselves signify further realities (allegorical, moral, and anagogical spiritual senses), grounded in the literal sense."
-/
def thesis_I_q1_a10 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.auctorScripturaeDeus ∧
  S.argumentumExSoloLitterali ∧
  S.lexVetusFiguraNovae ∧
  (∀ w, S.sensusPresent .litteralis w →
    (∃ r, S.significatioPerVerba w r)) ∧
  (∀ s w, estSensusSpiritualis s → S.sensusPresent s w →
    S.sensusSpiritFundInLitt s w) ∧
  S.replyResolvesObjection .I_q1_a10 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q1_a10 .res2 .obj2 .distinguishedSecundumQuid ∧
  S.replyResolvesObjection .I_q1_a10 .res3 .obj3 .refutedPremise

/--
@provenance st_id="I.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSeNotum", "QuoadNos", "SecundumSe", "Essentia", "Esse"]
@english_summary "Whether the existence of God is self-evident: Deum esse is self-evident in itself (quoad se) because predicate and subject are identical, yet not self-evident to us (quoad nos) because we do not know God's essence."
-/
def thesis_I_q2_a1 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  landmark_I_q2_a1_quoadSe_vs_quoadNos S ∧
  S.replyResolvesObjection .I_q2_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
  S.replyResolvesObjection .I_q2_a1 .res2 .obj2 .refutedPremise ∧
  S.replyResolvesObjection .I_q2_a1 .res3 .obj3 .distinguishedSecundumQuid

/--
@provenance st_id="I.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["DemonstratioQuia", "QuoadNos", "PerSe"]
@english_summary "Whether it can be demonstrated that God exists: though not demonstrable propter quid (a priori) from cause to effect, God's existence is demonstrable quia (a posteriori) from effects more known to us."
-/
def thesis_I_q2_a2 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.demonstratioDeumEsse .propterQuid ∧
  S.demonstratioDeumEsse .quia ∧
  S.demonstratioQuiaValida ∧
  S.effectusNotiorQuoadNos ∧
  S.replyResolvesObjection .I_q2_a2 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q2_a2 .res2 .obj2 .refutedPremise ∧
  S.replyResolvesObjection .I_q2_a2 .res3 .obj3 .refutedPremise

/--
@provenance st_id="I.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Motus", "CausaEfficiens", "Possibile", "PerSe", "Ens"]
@english_summary "Whether God exists: demonstrated in five ways (motion, efficient cause, possibility and necessity, gradation of perfection, governance of things), each terminating in ActusPurus."
-/
def thesis_I_q2_a3 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.deumEsse ∧
  landmark_I_q2_a3_five_ways_to_actusPurus S ∧
  S.replyResolvesObjection .I_q2_a3 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q2_a3 .res2 .obj2 .distinguishedSecundumQuid

/--
@provenance st_id="I.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Ens", "Simpliciter"]
@english_summary "Whether God is a body: it is absolutely true that God is not a body, since God is the unmoved pure act, possesses no potentiality, and is the noblest of beings."
-/
def thesis_I_q3_a1 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.estCorpus S.deus ∧
  ¬ S.compositioIn S.deus .corpus ∧
  ¬ S.estInPotentia S.deus ∧
  ¬ S.ontologia.habetPotentiamPass S.deus ∧
  S.estNobilissimumEns S.deus ∧
  S.replyResolvesObjection .I_q3_a1 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q3_a1 .res2 .obj2 .refutedPremise ∧
  S.replyResolvesObjection .I_q3_a1 .res3 .obj3 .refutedPremise ∧
  S.replyResolvesObjection .I_q3_a1 .res4 .obj4 .refutedPremise ∧
  S.replyResolvesObjection .I_q3_a1 .res5 .obj5 .refutedPremise

/--
@provenance st_id="I.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Essentia", "Natura"]
@english_summary "Whether God is composed of matter and form: it is impossible for matter to exist in God, who is pure act and subsistent form itself."
-/
def thesis_I_q3_a2 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.compositusMateriaForma S.deus ∧
  ¬ S.compositioIn S.deus .materiaEtForma ∧
  ¬ S.ontologia.materiaPrima S.deus ∧
  S.formaPerSeSubsistens S.deus ∧
  S.replyResolvesObjection .I_q3_a2 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q3_a2 .res2 .obj2 .refutedPremise ∧
  S.replyResolvesObjection .I_q3_a2 .res3 .obj3 .distinguishedSecundumQuid

/--
@provenance st_id="I.q3.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Quidditas", "Natura", "Suppositum"]
@english_summary "Whether God is the same as His essence or nature: lacking material individuation, the divine suppositum is really identical with His essence, quiddity, and nature."
-/
def thesis_I_q3_a3 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.idemCumSuaEssentia S.deus ∧
  ¬ S.compositioIn S.deus .suppositumEtEssentia ∧
  S.suppositumDei.subiectum = S.deus ∧
  S.essentiaDei.forma = S.deus ∧
  S.quidditasDei.definitio = S.deus ∧
  S.naturaDei.principium = S.deus ∧
  S.distinctioDei.idemRe S.deus S.essentiaDei.forma ∧
  S.replyResolvesObjection .I_q3_a3 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q3_a3 .res2 .obj2 .refutedPremise

/--
@provenance st_id="I.q3.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "ActusPurus", "Ens"]
@english_summary "Whether essence and existence are the same in God: God is not only His own essence but His own act of being (Ipsum Esse Subsistens), whereas in every creature esse differs from essentia."
-/
def thesis_I_q3_a4 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.compositioIn S.deus .essentiaEtEsse ∧
  landmark_I_q3_a4_esse_equals_essentia S ∧
  S.replyResolvesObjection .I_q3_a4 .res1 .obj1 .distinguishedSecundumQuid ∧
  S.replyResolvesObjection .I_q3_a4 .res2 .obj2 .distinguishedSecundumQuid

/--
@provenance st_id="I.q3.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Esse", "Ens", "Simpliciter"]
@english_summary "Whether God is contained in a genus: God is neither in a genus properly as a species nor by reduction as a principle, so predication between God and creatures is analogical."
-/
def thesis_I_q3_a5 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.estInGenereProper S.deus ∧
  ¬ S.estInGenerePerReductionem S.deus ∧
  ¬ S.compositioIn S.deus .genusEtDifferentia ∧
  (S.analogiaDeiEtCreaturae = AnalogiaEntis.analogiaAttributionis ∨
   S.analogiaDeiEtCreaturae = AnalogiaEntis.analogiaProportionalitatis) ∧
  S.replyResolvesObjection .I_q3_a5 .res1 .obj1 .distinguishedSecundumQuid ∧
  S.replyResolvesObjection .I_q3_a5 .res2 .obj2 .refutedPremise

/--
@provenance st_id="I.q3.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Accidens", "PerAccidens", "ActusPurus", "Esse"]
@english_summary "Whether in God there are any accidents: there can be no accident in God, because a subject stands in potentiality to an accident and God is pure act without potentiality."
-/
def thesis_I_q3_a6 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.habetAccidens S.deus ∧
  ¬ S.compositioIn S.deus .subiectumEtAccidens ∧
  ¬ S.ontologia.habetPotentiamPass S.deus ∧
  S.replyResolvesObjection .I_q3_a6 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q3_a6 .res2 .obj2 .refutedPremise

/--
@provenance st_id="I.q3.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "ActusPurus", "Esse", "Essentia"]
@english_summary "Whether God is altogether simple: excluding every mode of composition, parts prior to a whole, and composition of potency and act, God is omnino simplex."
-/
def thesis_I_q3_a7 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  S.estOmninoSimplex S.deus ∧
  ¬ S.partesPrioresToto S.deus ∧
  (∀ m : ModusCompositionis, ¬ S.compositioIn S.deus m) ∧
  S.replyResolvesObjection .I_q3_a7 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q3_a7 .res2 .obj2 .refutedPremise

/--
@provenance st_id="I.q3.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CausaEfficiens", "Esse", "Virtus", "Simpliciter"]
@english_summary "Whether God enters into the composition of other things (2 Sed Contra): refuting three errors (world-soul, formal being of all things, prime matter), God is the first efficient cause, not the material or formal component of creatures."
-/
def thesis_I_q3_a8 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  ¬ S.intratCompositionemAliorum S.deus ∧
  ¬ S.compositioIn S.deus .cumAliis ∧
  S.causaEfficiensNonMaterialis S.deus ∧
  S.virtusInfinitaDei S.deus ∧
  S.hasSedContra .I_q3_a8 .sc1 ∧
  S.hasSedContra .I_q3_a8 .sc2 ∧
  (∀ e : ErrorCompositionisCumAliis, S.errorRefutatus e) ∧
  S.replyResolvesObjection .I_q3_a8 .res1 .obj1 .refutedPremise ∧
  S.replyResolvesObjection .I_q3_a8 .res2 .obj2 .refutedPremise ∧
  S.replyResolvesObjection .I_q3_a8 .res3 .obj3 .distinguishedSecundumQuid

/-! ### Conjoined Cluster Specification -/

/-- Complete specification proposition conjoining all 21 article theses of `I_Q01_Q03`. -/
def specCluster_I_Q01_Q03 {U : Type} (S : SpecI_Q01_Q03 U) : Prop :=
  thesis_I_q1_a1 S ∧ thesis_I_q1_a2 S ∧ thesis_I_q1_a3 S ∧ thesis_I_q1_a4 S ∧
  thesis_I_q1_a5 S ∧ thesis_I_q1_a6 S ∧ thesis_I_q1_a7 S ∧ thesis_I_q1_a8 S ∧
  thesis_I_q1_a9 S ∧ thesis_I_q1_a10 S ∧
  thesis_I_q2_a1 S ∧ thesis_I_q2_a2 S ∧ thesis_I_q2_a3 S ∧
  thesis_I_q3_a1 S ∧ thesis_I_q3_a2 S ∧ thesis_I_q3_a3 S ∧ thesis_I_q3_a4 S ∧
  thesis_I_q3_a5 S ∧ thesis_I_q3_a6 S ∧ thesis_I_q3_a7 S ∧ thesis_I_q3_a8 S

end FormalSumma.BlindA.I_Q01_Q03
