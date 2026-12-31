import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.I_Q04_Q08_DeDeoUno

/-!
@provenance st_id="I.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Ratio", "Simpliciter", "PerSe", "Univocum", "Aequivocum", "IpsumEsseSubsistens", "Ens", "Virtus", "Determinatio", "SecundumQuid", "Motus", "Essentia", "UltimusFinis", "Natura", "Accidens", "PerAccidens", "Possibile", "Persona", "Substantia", "SecundumSe"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae, Prima Pars, qq. 4-8 (21 articles): divine perfection and likeness, transcendental goodness, divine goodness, divine infinity, and the existence of God in things. Imports Kernel interfaces and explicit ImplicitPremisesI_Q04_Q08_DeDeoUno (IP-0041..IP-0045), and encodes all 6 non-bijective Disputatio structures."
-/

namespace FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q04_Q08_DeDeoUno

/-! ## Auxiliary Structural & Disputatio Types -/

/-- Canonical identifiers for all 21 articles in cluster `I_Q04_Q08_DeDeoUno`. -/
inductive ArticulusCluster where
  | I_q4_a1 | I_q4_a2 | I_q4_a3
  | I_q5_a1 | I_q5_a2 | I_q5_a3 | I_q5_a4 | I_q5_a5 | I_q5_a6
  | I_q6_a1 | I_q6_a2 | I_q6_a3 | I_q6_a4
  | I_q7_a1 | I_q7_a2 | I_q7_a3 | I_q7_a4
  | I_q8_a1 | I_q8_a2 | I_q8_a3 | I_q8_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance tag. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q4_a1 => ⟨"I.q4.a1"⟩
  | .I_q4_a2 => ⟨"I.q4.a2"⟩
  | .I_q4_a3 => ⟨"I.q4.a3"⟩
  | .I_q5_a1 => ⟨"I.q5.a1"⟩
  | .I_q5_a2 => ⟨"I.q5.a2"⟩
  | .I_q5_a3 => ⟨"I.q5.a3"⟩
  | .I_q5_a4 => ⟨"I.q5.a4"⟩
  | .I_q5_a5 => ⟨"I.q5.a5"⟩
  | .I_q5_a6 => ⟨"I.q5.a6"⟩
  | .I_q6_a1 => ⟨"I.q6.a1"⟩
  | .I_q6_a2 => ⟨"I.q6.a2"⟩
  | .I_q6_a3 => ⟨"I.q6.a3"⟩
  | .I_q6_a4 => ⟨"I.q6.a4"⟩
  | .I_q7_a1 => ⟨"I.q7.a1"⟩
  | .I_q7_a2 => ⟨"I.q7.a2"⟩
  | .I_q7_a3 => ⟨"I.q7.a3"⟩
  | .I_q7_a4 => ⟨"I.q7.a4"⟩
  | .I_q8_a1 => ⟨"I.q8.a1"⟩
  | .I_q8_a2 => ⟨"I.q8.a2"⟩
  | .I_q8_a3 => ⟨"I.q8.a3"⟩
  | .I_q8_a4 => ⟨"I.q8.a4"⟩

/-- Objection tags up to the maximum objection count in this cluster (6 in `I.q8.a4`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad sextum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5 | res6
  deriving DecidableEq, Repr

/-- Sed contra tags (each article in `I_Q04_Q08_DeDeoUno` carries 1 `Sed contra`). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Pure data record describing the many-to-many *Disputatio* structure of one article. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  directRespObjs : List ObjectionTag
  replyMappings  : List (ReplyTag × ObjectionTag × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* signature for all 21 articles in `I_Q04_Q08_DeDeoUno`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  -- Non-bijective: RES_3 answers OBJ_1, OBJ_2, and OBJ_3 (5 edges, 3 OBJ, 3 RES)
  | .I_q4_a1 => ⟨.I_q4_a1, 3, 1, 3, false, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj1, .refutedPremise),
       (.res3, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  -- Non-bijective: OBJ_2 answered directly in Respondeo (3 OBJ, 2 RES)
  | .I_q4_a2 => ⟨.I_q4_a2, 3, 1, 2, false, [.obj2],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj3, .refutedPremise)]⟩
  -- Non-bijective: RES_4 concedes OBJ_4 secundum quid
  | .I_q4_a3 => ⟨.I_q4_a3, 4, 1, 4, false, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .concededSecundumQuid)]⟩
  | .I_q5_a1 => ⟨.I_q5_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q5_a2 => ⟨.I_q5_a2, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .distinguishedSecundumQuid),
       (.res4, .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q5_a3 => ⟨.I_q5_a3, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid),
       (.res4, .obj4, .refutedPremise)]⟩
  | .I_q5_a4 => ⟨.I_q5_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q5_a5 => ⟨.I_q5_a5, 5, 1, 5, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise),
       (.res5, .obj5, .distinguishedSecundumQuid)]⟩
  | .I_q5_a6 => ⟨.I_q5_a6, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q6_a1 => ⟨.I_q6_a1, 2, 1, 2, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise)]⟩
  | .I_q6_a2 => ⟨.I_q6_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q6_a3 => ⟨.I_q6_a3, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  -- Non-bijective: 0 RES; both OBJ_1 and OBJ_2 answered directly in Respondeo
  | .I_q6_a4 => ⟨.I_q6_a4, 2, 1, 0, false, [.obj1, .obj2], []⟩
  -- Non-bijective: OBJ_1 answered directly in Respondeo (3 OBJ, 2 RES)
  | .I_q7_a1 => ⟨.I_q7_a1, 3, 1, 2, false, [.obj1],
      [(.res1, .obj2, .refutedPremise),
       (.res2, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q7_a2 => ⟨.I_q7_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q7_a3 => ⟨.I_q7_a3, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q7_a4 => ⟨.I_q7_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  -- Non-bijective: RES_4 concedes OBJ_4 secundum quid
  | .I_q8_a1 => ⟨.I_q8_a1, 4, 1, 4, false, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .concededSecundumQuid)]⟩
  | .I_q8_a2 => ⟨.I_q8_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q8_a3 => ⟨.I_q8_a3, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise)]⟩
  | .I_q8_a4 => ⟨.I_q8_a4, 6, 1, 6, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .distinguishedSecundumQuid),
       (.res4, .obj4, .refutedPremise),
       (.res5, .obj5, .distinguishedSecundumQuid),
       (.res6, .obj6, .distinguishedSecundumQuid)]⟩

/-- Exact list of the six non-bijective *Disputatio* articles in `I_Q04_Q08_DeDeoUno`. -/
def nonBijectiveArticles : List ArticulusCluster :=
  [.I_q4_a1, .I_q4_a2, .I_q4_a3, .I_q6_a4, .I_q7_a1, .I_q8_a1]

/-- Qualification respect separating substantial *esse* from ultimate perfection (`ST I, q. 5, a. 1, ad 1`). -/
inductive RespectusBoniEntis where
  | secundumEsseSubstantiale
  | secundumUltimamPerfectionem
  deriving DecidableEq, Repr

/-- Aristotelian-Thomistic classification of causes (`ST I, q. 5, a. 4` & `q. 6, a. 4`). -/
inductive OrdoCausarum where
  | finalis
  | efficiens
  | formalis
  | materialis
  | exemplaris
  deriving DecidableEq, Repr

/-- Threefold division of goodness according to appetite (`ST I, q. 5, a. 6`). -/
inductive DivisioBoni where
  | honestum
  | utile
  | delectabile
  deriving DecidableEq, Repr

/-- Kinds of likeness between agent/exemplar and effect (`ST I, q. 4, a. 3`). -/
inductive ModusSimilitudinis where
  | secundumSpeciem
  | secundumGenus
  | secundumAnalogiam
  deriving DecidableEq, Repr

/-- Kinds of infinity distinguishing formal perfection from material indeterminacy (`ST I, q. 7, aa. 1-2`). -/
inductive ModusInfinitatis where
  | secundumFormam
  | secundumMateriam
  | secundumQuantitatem
  deriving DecidableEq, Repr

/-- Modes of presence in place (`ST I, q. 8, a. 2`). -/
inductive ModusPraesentiaeLoci where
  | circumscriptive
  | definitive
  | repletive
  deriving DecidableEq, Repr

/-- Modes in which God exists in creatures (`ST I, q. 8, a. 3`). -/
inductive ModusInessendiDei where
  | perEssentiam
  | perPraesentiam
  | perPotentiam
  | perGratiam
  deriving DecidableEq, Repr

/-! ## Canonical Carrier State (`I_Q04_Q08_DeDeoUnoState`) -/

/--
@provenance st_id="I.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Perfectio", "ActusPurus", "IpsumEsseSubsistens", "Similitudo", "AnalogiaEntis", "Bonum", "Ens", "Infinitus", "Ubique", "PerEssentiam", "PerPraesentiam", "PerPotentiam"]
@english_summary "Open canonical state record for ST I, qq. 4-8 (21 articles). All substantive Thomistic claims are deferred to RespondeoBody so adversarial verifiers can instantiate Ω₀ directly and flip individual Prop fields to build counterfeit-satisfiable mutants."
-/
structure I_Q04_Q08_DeDeoUnoState where
  -- Explicit isolated bridge assumptions (IP-0041..IP-0045)
  ip                          : ImplicitPremisesI_Q04_Q08_DeDeoUno
  -- Core Kernel backbones
  U                           : Type
  ontologia                   : OntologiaPrima U
  ordoModalis                 : OrdoModalis
  deus                        : U
  Magnitudo                   : Type
  Multitudo                   : Type
  Locus                       : Type
  -- Many-to-many Disputatio interface
  hasObjection                : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                : ArticulusCluster → SedContraTag → Prop
  hasReply                    : ArticulusCluster → ReplyTag → Prop
  replyResolvesObjection      : ArticulusCluster → ReplyTag → ObjectionTag → ResolutionMode → Prop
  directRespondeoResolves     : ArticulusCluster → ObjectionTag → Prop
  -- Question 4: Divine Perfection & Likeness (aa. 1-3)
  primumPrincipiumEffectivum  : U → Prop
  inActu                      : U → Prop
  maximeInActu                : U → Prop
  perfectus                   : U → Prop
  maximePerfectus             : U → Prop
  ipsumEsseSubsistens         : U → Prop
  universaliterPerfectus      : U → Prop
  estPerfectioCreaturae       : Ratio → Prop
  continetPerfectionem        : U → Ratio → Prop
  continetEminenter           : U → Ratio → Prop
  causaEfficiens              : U → U → Prop
  similis                     : ModusSimilitudinis → U → U → Prop
  analogiaInter               : U → U → AnalogiaEntis
  similisProprie              : U → U → Prop
  -- Question 5: Goodness in General (aa. 1-6)
  ens                         : QualifiedPred U RespectusBoniEntis
  bonum                       : QualifiedPred U RespectusBoniEntis
  distinctioEnsBonum          : DistinctioReEtRatione Ratio
  ratioEns                    : Ratio
  ratioBonum                  : Ratio
  priorRatione                : Ratio → Ratio → Prop
  appetibile                  : U → Prop
  habetRationemCausae         : OrdoCausarum → Ratio → Prop
  primaInIntentione           : OrdoCausarum → Prop
  ultimaInExecutione          : OrdoCausarum → Prop
  primaInOrdineCausationis    : OrdoCausarum → Prop
  ratioBoni                   : U → Prop
  habetModum                  : U → Prop
  habetSpeciem                : U → Prop
  habetOrdinem                : U → Prop
  bonumHumanum                : U → Prop
  bonumSubDivisione           : DivisioBoni → U → Prop
  -- Question 6: Goodness of God (aa. 1-4)
  bonumPraecipue              : U → Prop
  summumBonum                 : QualifiedPred U Ratio
  bonusPerEssentiam           : U → Prop
  bonumPerParticipationem     : U → Prop
  perfectioTriplexIdenticaEss : U → Prop
  bonitasDivinaPrincipium     : U → Prop
  causaDeiModus               : U → OrdoCausarum → Prop
  bonitasInhaerensCreaturae   : U → Prop
  denominaturBonumExtrinsece  : U → Prop
  denominaturBonumIntrinsece  : U → Prop
  -- Question 7: Infinity of God (aa. 1-4)
  infinitus                   : ModusInfinitatis → U → Prop
  infinitusSimpliciterEss     : U → Prop
  infinitusSecundumQuid       : Ratio → U → Prop
  esseReceptumInEssentia      : U → Prop
  esseParticipatum            : U → Prop
  magnitudoInfinitaInActu     : Magnitudo → Prop
  magnitudoInfinitaInPotentia : Magnitudo → Prop
  multitudoInfinitaInActu     : CausalitasModus → Multitudo → Prop
  multitudoInfinitaInPotentia : Multitudo → Prop
  -- Question 8: Existence of God in Things (aa. 1-4)
  inRe                        : U → U → Prop
  inReUtAgens                 : U → U → Prop
  inReIntime                  : U → U → Prop
  estParsEssentiae            : U → U → Prop
  estAccidensIn               : U → U → Prop
  conservatInEsse             : U → U → Prop
  causaEssendi                : U → U → Prop
  inLoco                      : ModusPraesentiaeLoci → U → Locus → Prop
  ubiqueMode                  : ModusPraesentiaeLoci → U → Prop
  ubiqueQual                  : QualifiedPred U Ratio
  inReModo                    : ModusInessendiDei → U → U → Prop
  subiectumPotestati          : U → U → Prop
  apertumCognitioni           : U → U → Prop
  ubiquePrimoEtPerSe          : U → Prop

/-! ## Explicit Bridge, Disputatio, and Doctrinal Clauses -/

/-- Activates all five isolated bridge assumptions (`IP-0041`..`IP-0045`). -/
def ImplicitPremisesActive (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.ip.IP_0041_perfectio_sequitur_actualitatem ∧
  M.ip.IP_0042_omne_agens_agit_sibi_simile ∧
  M.ip.IP_0043_convertibilitas_boni_et_primatus_finis ∧
  M.ip.IP_0044_actus_non_limitatur_nisi_per_potentiam ∧
  M.ip.IP_0045_finitudo_creata_et_agens_simul_cum_passo

/-- Packet-faithful soundness of the 6 non-bijective *Disputatio* topologies in `I_Q04_Q08_DeDeoUno`. -/
def NonBijectiveDisputatioWellFormed (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  -- I.q4.a1: 3 OBJ, 1 SC, 3 RES; RES_3 answers OBJ_1, OBJ_2, and OBJ_3 (5 edges)
  (M.hasObjection .I_q4_a1 .obj1 ∧ M.hasObjection .I_q4_a1 .obj2 ∧ M.hasObjection .I_q4_a1 .obj3 ∧
   M.hasSedContra .I_q4_a1 .sc1 ∧
   M.hasReply .I_q4_a1 .res1 ∧ M.hasReply .I_q4_a1 .res2 ∧ M.hasReply .I_q4_a1 .res3 ∧
   M.replyResolvesObjection .I_q4_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q4_a1 .res2 .obj2 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q4_a1 .res3 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q4_a1 .res3 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q4_a1 .res3 .obj3 .refutedPremise ∧
   (disputatioOf .I_q4_a1).bijective = false) ∧
  -- I.q4.a2: 3 OBJ, 1 SC, 2 RES; OBJ_2 answered directly in Respondeo
  (M.hasObjection .I_q4_a2 .obj1 ∧ M.hasObjection .I_q4_a2 .obj2 ∧ M.hasObjection .I_q4_a2 .obj3 ∧
   M.hasSedContra .I_q4_a2 .sc1 ∧
   M.hasReply .I_q4_a2 .res1 ∧ M.hasReply .I_q4_a2 .res2 ∧ ¬ M.hasReply .I_q4_a2 .res3 ∧
   M.replyResolvesObjection .I_q4_a2 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q4_a2 .res2 .obj3 .refutedPremise ∧
   M.directRespondeoResolves .I_q4_a2 .obj2 ∧
   (disputatioOf .I_q4_a2).bijective = false) ∧
  -- I.q4.a3: 4 OBJ, 1 SC, 4 RES; RES_4 concedes OBJ_4 secundum quid
  (M.hasObjection .I_q4_a3 .obj1 ∧ M.hasObjection .I_q4_a3 .obj2 ∧
   M.hasObjection .I_q4_a3 .obj3 ∧ M.hasObjection .I_q4_a3 .obj4 ∧
   M.hasSedContra .I_q4_a3 .sc1 ∧
   M.replyResolvesObjection .I_q4_a3 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q4_a3 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q4_a3 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q4_a3 .res4 .obj4 .concededSecundumQuid ∧
   (disputatioOf .I_q4_a3).bijective = false) ∧
  -- I.q6.a4: 2 OBJ, 1 SC, 0 RES; both OBJ_1 and OBJ_2 answered directly in Respondeo
  (M.hasObjection .I_q6_a4 .obj1 ∧ M.hasObjection .I_q6_a4 .obj2 ∧
   M.hasSedContra .I_q6_a4 .sc1 ∧
   (∀ r, ¬ M.hasReply .I_q6_a4 r) ∧
   M.directRespondeoResolves .I_q6_a4 .obj1 ∧
   M.directRespondeoResolves .I_q6_a4 .obj2 ∧
   (disputatioOf .I_q6_a4).bijective = false) ∧
  -- I.q7.a1: 3 OBJ, 1 SC, 2 RES; OBJ_1 answered directly in Respondeo
  (M.hasObjection .I_q7_a1 .obj1 ∧ M.hasObjection .I_q7_a1 .obj2 ∧ M.hasObjection .I_q7_a1 .obj3 ∧
   M.hasSedContra .I_q7_a1 .sc1 ∧
   M.hasReply .I_q7_a1 .res1 ∧ M.hasReply .I_q7_a1 .res2 ∧ ¬ M.hasReply .I_q7_a1 .res3 ∧
   M.directRespondeoResolves .I_q7_a1 .obj1 ∧
   M.replyResolvesObjection .I_q7_a1 .res1 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q7_a1 .res2 .obj3 .distinguishedSecundumQuid ∧
   (disputatioOf .I_q7_a1).bijective = false) ∧
  -- I.q8.a1: 4 OBJ, 1 SC, 4 RES; RES_4 concedes OBJ_4 secundum quid
  (M.hasObjection .I_q8_a1 .obj1 ∧ M.hasObjection .I_q8_a1 .obj2 ∧
   M.hasObjection .I_q8_a1 .obj3 ∧ M.hasObjection .I_q8_a1 .obj4 ∧
   M.hasSedContra .I_q8_a1 .sc1 ∧
   M.replyResolvesObjection .I_q8_a1 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q8_a1 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q8_a1 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q8_a1 .res4 .obj4 .concededSecundumQuid ∧
   (disputatioOf .I_q8_a1).bijective = false)

/-- Full packet-faithful *Disputatio* soundness for all 21 articles (6 non-bijective + 15 bijective). -/
def DisputatioWellFormed (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  NonBijectiveDisputatioWellFormed M ∧
  (∀ a r o m, (r, o, m) ∈ (disputatioOf a).replyMappings →
    M.replyResolvesObjection a r o m) ∧
  (∀ a o, o ∈ (disputatioOf a).directRespObjs →
    M.directRespondeoResolves a o) ∧
  (∀ a, a ∈ nonBijectiveArticles ↔ (disputatioOf a).bijective = false)

/-- `I.q4.a1`: God is maximally perfect because as first effective principle He is pure act. -/
def Prop_I_q4_a1 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.primumPrincipiumEffectivum M.deus ∧
  M.inActu M.deus ∧
  M.maximeInActu M.deus ∧
  (∀ x, M.maximeInActu x → M.maximePerfectus x ∧ M.perfectus x) ∧
  M.maximePerfectus M.deus ∧
  M.perfectus M.deus

/-- `I.q4.a2`: All created perfections pre-exist eminently in God (`ipsum esse subsistens`). -/
def Prop_I_q4_a2 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.ipsumEsseSubsistens M.deus ∧
  M.ontologia.esseIdemCumEssentia M.deus ∧
  (∀ p : Ratio, M.estPerfectioCreaturae p →
    M.continetPerfectionem M.deus p ∧ M.continetEminenter M.deus p) ∧
  M.universaliterPerfectus M.deus

/-- `I.q4.a3`: Non-univocal, non-equivocal analogical likeness from creature to God (non-reciprocal). -/
def Prop_I_q4_a3 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  ∀ c : M.U, M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus →
    ¬ M.similis .secundumSpeciem c M.deus ∧
    ¬ M.similis .secundumGenus c M.deus ∧
    (M.causaEfficiens M.deus c →
      M.similis .secundumAnalogiam c M.deus ∧
      ¬ M.similis .secundumAnalogiam M.deus c ∧
      (M.analogiaInter c M.deus = AnalogiaEntis.analogiaAttributionis ∨
       M.analogiaInter c M.deus = AnalogiaEntis.analogiaProportionalitatis) ∧
      M.similisProprie c M.deus ∧
      ¬ M.similisProprie M.deus c)

/-- `I.q5.a1`: Goodness and being are really the same and differ only *ratione*, inverting *simpliciter*/*secundum quid*. -/
def Prop_I_q5_a1 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.distinctioEnsBonum.idemRe M.ratioEns M.ratioBonum ∧
  M.distinctioEnsBonum.differensRatione M.ratioEns M.ratioBonum ∧
  (∀ x, M.bonum.simpliciter x →
    M.ens.simpliciter x ∨ M.ens.secundumQuid .secundumUltimamPerfectionem x) ∧
  (∀ x, M.ens.simpliciter x →
    M.bonum.secundumQuid .secundumEsseSubstantiale x) ∧
  (∀ x, M.bonum.simpliciter x ↔
    M.appetibile x ∧ M.bonum.secundumQuid .secundumUltimamPerfectionem x)

/-- `I.q5.a2`: Being (`ens`) is strictly prior *secundum rationem* to goodness (`bonum`). -/
def Prop_I_q5_a2 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.priorRatione M.ratioEns M.ratioBonum ∧
  ¬ M.priorRatione M.ratioBonum M.ratioEns ∧
  M.distinctioEnsBonum.idemRe M.ratioEns M.ratioBonum

/-- `I.q5.a3`: Every being, insofar as it is a being, is in act, appetible, and good (*secundum esse substantiale*). -/
def Prop_I_q5_a3 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  ∀ x, M.ens.simpliciter x →
    M.inActu x ∧ M.bonum.secundumQuid .secundumEsseSubstantiale x ∧ M.appetibile x

/-- `I.q5.a4`: Goodness has primarily the *ratio* of a final cause, first in intention and last in execution. -/
def Prop_I_q5_a4 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.habetRationemCausae .finalis M.ratioBonum ∧
  M.primaInIntentione .finalis ∧
  M.ultimaInExecutione .finalis ∧
  M.primaInOrdineCausationis .finalis ∧
  (∀ c : OrdoCausarum, c ≠ .finalis → ¬ M.primaInOrdineCausationis c)

/-- `I.q5.a5`: The *ratio* of goodness consists in mode, species, and order. -/
def Prop_I_q5_a5 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  ∀ x, M.ratioBoni x ↔ (M.habetModum x ∧ M.habetSpeciem x ∧ M.habetOrdinem x)

/-- `I.q5.a6`: Exhaustive division of goodness into *honestum*, *utile*, and *delectabile*. -/
def Prop_I_q5_a6 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  ∀ x, (M.bonum.simpliciter x ∨ M.bonumHumanum x) →
    (M.bonumSubDivisione .honestum x ∨
     M.bonumSubDivisione .utile x ∨
     M.bonumSubDivisione .delectabile x)

/-- `I.q6.a1`: Being good belongs pre-eminently to God as first effective and desirable cause. -/
def Prop_I_q6_a1 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.bonumPraecipue M.deus ∧
  M.bonum.simpliciter M.deus ∧
  M.appetibile M.deus ∧
  M.perfectus M.deus ∧
  M.causaDeiModus M.deus .efficiens

/-- `I.q6.a2`: God alone is the supreme good *simpliciter*, not merely within a particular genus. -/
def Prop_I_q6_a2 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.summumBonum.simpliciter M.deus ∧
  (∀ r : Ratio, ¬ (M.summumBonum.secundumQuid r M.deus ∧ ¬ M.summumBonum.simpliciter M.deus)) ∧
  (∀ x, M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus → ¬ M.summumBonum.simpliciter x)

/-- `I.q6.a3`: God alone is essentially good; creatures are good only by participation. -/
def Prop_I_q6_a3 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  (∀ x,
    (M.bonusPerEssentiam x ↔ M.ontologia.gradus x = GradusEntis.actusPurusDeus) ∧
    (M.bonusPerEssentiam x →
      M.ontologia.esseIdemCumEssentia x ∧
      M.perfectioTriplexIdenticaEss x ∧
      ¬ M.bonumPerParticipationem x)) ∧
  (∀ x, M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    ¬ M.bonusPerEssentiam x ∧
    (M.bonum.secundumQuid .secundumEsseSubstantiale x → M.bonumPerParticipationem x))

/-- `I.q6.a4`: All things are good extrinsically by divine goodness and intrinsically by participated goodness. -/
def Prop_I_q6_a4 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.bonitasDivinaPrincipium M.deus ∧
  M.causaDeiModus M.deus .exemplaris ∧
  M.causaDeiModus M.deus .efficiens ∧
  M.causaDeiModus M.deus .finalis ∧
  (∀ x, M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    M.bonum.secundumQuid .secundumEsseSubstantiale x →
      M.denominaturBonumExtrinsece x ∧
      M.denominaturBonumIntrinsece x ∧
      M.bonitasInhaerensCreaturae x ∧
      M.bonumPerParticipationem x)

/-- `I.q7.a1`: God is formally and essentially infinite (not materially infinite) and maximally perfect. -/
def Prop_I_q7_a1 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.ipsumEsseSubsistens M.deus ∧
  ¬ M.esseReceptumInEssentia M.deus ∧
  M.infinitus .secundumFormam M.deus ∧
  M.infinitusSimpliciterEss M.deus ∧
  ¬ M.infinitus .secundumMateriam M.deus ∧
  M.maximePerfectus M.deus

/-- `I.q7.a2`: Only God is essentially infinite; creatures have received *esse* and may be infinite only *secundum quid*. -/
def Prop_I_q7_a2 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  (∀ x, M.infinitusSimpliciterEss x ↔ M.ontologia.gradus x = GradusEntis.actusPurusDeus) ∧
  (∀ x, M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    M.esseReceptumInEssentia x ∧
    M.esseParticipatum x ∧
    ¬ M.infinitusSimpliciterEss x) ∧
  (∀ (r : Ratio) (x : M.U), M.infinitusSecundumQuid r x →
    M.ordoModalis.possibile (M.infinitusSecundumQuid r x))

/-- `I.q7.a3`: An actually infinite magnitude is impossible; potential infinity excludes actual infinity. -/
def Prop_I_q7_a3 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  ¬ M.ordoModalis.possibile (∃ m : M.Magnitudo, M.magnitudoInfinitaInActu m) ∧
  (∀ m : M.Magnitudo, M.magnitudoInfinitaInPotentia m → ¬ M.magnitudoInfinitaInActu m)

/-- `I.q7.a4`: An actually infinite multitude is impossible both *per se* and *per accidens*, unlike potential infinity. -/
def Prop_I_q7_a4 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  (∀ cm : CausalitasModus,
    ¬ M.ordoModalis.possibile (∃ k : M.Multitudo, M.multitudoInfinitaInActu cm k)) ∧
  (∀ k : M.Multitudo, M.multitudoInfinitaInPotentia k →
    ¬ M.multitudoInfinitaInActu .perSe k ∧ ¬ M.multitudoInfinitaInActu .perAccidens k) ∧
  M.ordoModalis.possibile (∃ k : M.Multitudo, M.multitudoInfinitaInPotentia k)

/-- `I.q8.a1`: God is intimately in all things as conserving agent of *esse*, not as essence-part or accident. -/
def Prop_I_q8_a1 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  ∀ x, M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    M.conservatInEsse M.deus x ∧
    M.causaEssendi M.deus x ∧
    M.inRe M.deus x ∧
    M.inReUtAgens M.deus x ∧
    M.inReIntime M.deus x ∧
    ¬ M.estParsEssentiae M.deus x ∧
    ¬ M.estAccidensIn M.deus x

/-- `I.q8.a2`: God is everywhere repletively (neither circumscriptively nor definitively). -/
def Prop_I_q8_a2 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.ubiqueQual.simpliciter M.deus ∧
  M.ubiqueMode .repletive M.deus ∧
  ¬ M.ubiqueMode .circumscriptive M.deus ∧
  ¬ M.ubiqueMode .definitive M.deus ∧
  (∀ l : M.Locus,
    M.inLoco .repletive M.deus l ∧
    ¬ M.inLoco .circumscriptive M.deus l ∧
    ¬ M.inLoco .definitive M.deus l)

/-- `I.q8.a3`: God is in all things by power, presence, and essence (distinct from grace). -/
def Prop_I_q8_a3 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  ∀ x, M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
    (M.inReModo .perPotentiam M.deus x ∧ M.subiectumPotestati x M.deus) ∧
    (M.inReModo .perPraesentiam M.deus x ∧ M.apertumCognitioni x M.deus) ∧
    (M.inReModo .perEssentiam M.deus x ∧ M.causaEssendi M.deus x)

/-- `I.q8.a4`: To be everywhere primarily and *per se* belongs to God alone. -/
def Prop_I_q8_a4 (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  (∀ x, M.ubiquePrimoEtPerSe x ↔ M.ontologia.gradus x = GradusEntis.actusPurusDeus) ∧
  M.ubiqueQual.simpliciter M.deus ∧
  M.ubiquePrimoEtPerSe M.deus

/-- Core Thomistic theses of Question 4 (*De perfectione Dei*, `I.q4.a1`–`I.q4.a3`). -/
def CoreQ4_PerfectioEtSimilitudo (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  Prop_I_q4_a1 M ∧ Prop_I_q4_a2 M ∧ Prop_I_q4_a3 M

/-- Core Thomistic theses of Question 5 (*De bono in communi*, `I.q5.a1`–`I.q5.a6`). -/
def CoreQ5_BonumInCommuni (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  Prop_I_q5_a1 M ∧ Prop_I_q5_a2 M ∧ Prop_I_q5_a3 M ∧
  Prop_I_q5_a4 M ∧ Prop_I_q5_a5 M ∧ Prop_I_q5_a6 M

/-- Core Thomistic theses of Question 6 (*De bonitate Dei*, `I.q6.a1`–`I.q6.a4`). -/
def CoreQ6_BonitasDei (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  Prop_I_q6_a1 M ∧ Prop_I_q6_a2 M ∧ Prop_I_q6_a3 M ∧ Prop_I_q6_a4 M

/-- Core Thomistic theses of Question 7 (*De infinitate Dei*, `I.q7.a1`–`I.q7.a4`). -/
def CoreQ7_InfinitasDei (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  Prop_I_q7_a1 M ∧ Prop_I_q7_a2 M ∧ Prop_I_q7_a3 M ∧ Prop_I_q7_a4 M

/-- Core Thomistic theses of Question 8 (*De existentia Dei in rebus*, `I.q8.a1`–`I.q8.a4`). -/
def CoreQ8_ExistentiaDeiInRebus (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  Prop_I_q8_a1 M ∧ Prop_I_q8_a2 M ∧ Prop_I_q8_a3 M ∧ Prop_I_q8_a4 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q04_Q08_DeDeoUno`.
Conjoins all five explicit `ImplicitPremises` (`IP-0041`..`IP-0045`), full packet-faithful
*Disputatio* soundness (including all 6 non-bijective articles), and all 21 core doctrinal
propositions of ST I, qq. 4–8.
-/
def RespondeoBody (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ4_PerfectioEtSimilitudo M ∧
  CoreQ5_BonumInCommuni M ∧
  CoreQ6_BonitasDei M ∧
  CoreQ7_InfinitasDei M ∧
  CoreQ8_ExistentiaDeiInRebus M

/-! ## Per-Article Proved Theorems (21 Articles) -/

/--
@provenance st_id="I.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Perfectio", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "God is maximally perfect because as first effective principle He is pure act without passive potency or prime matter (mediated by IP-0041). Non-bijective Disputatio: RES_3 refutes OBJ_1, OBJ_2, and OBJ_3."
-/
theorem thm_I_q4_a1 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    M.primumPrincipiumEffectivum M.deus ∧
    M.inActu M.deus ∧
    M.maximeInActu M.deus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    ¬ M.ontologia.materiaPrima M.deus ∧
    M.maximePerfectus M.deus ∧
    M.perfectus M.deus ∧
    M.replyResolvesObjection .I_q4_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q4_a1 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q4_a1 .res3 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q4_a1 .res3 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q4_a1 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, ⟨hA1, _, _⟩, _, _, _, _⟩ := hB
  obtain ⟨hGrad, hPrim, hAct, hMaxAct, hImpl, _, _⟩ := hA1
  have hSimp := M.ip.bridge_IP_0041_actusPurus hIP.1 M.ontologia M.deus hGrad
  have hPerf := hImpl M.deus hMaxAct
  have hD := hDisp.1.1
  exact ⟨hPrim, hAct, hMaxAct, hSimp.1, hSimp.2.1, hSimp.2.2, hPerf.1, hPerf.2,
    hD.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q4.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IpsumEsseSubsistens", "Esse", "Essentia", "Perfectio", "Simpliciter"]
@english_summary "All created perfections pre-exist eminently in God, since He is ipsum esse subsistens with essence identical to esse and is universally perfect. Non-bijective Disputatio: 3 OBJ, 2 RES, OBJ_2 answered directly in Respondeo."
-/
theorem thm_I_q4_a2 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ipsumEsseSubsistens M.deus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    (∀ p : Ratio, M.estPerfectioCreaturae p →
      M.continetPerfectionem M.deus p ∧ M.continetEminenter M.deus p) ∧
    M.universaliterPerfectus M.deus ∧
    M.directRespondeoResolves .I_q4_a2 .obj2 ∧
    M.replyResolvesObjection .I_q4_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q4_a2 .res2 .obj3 .refutedPremise ∧
    ¬ M.hasReply .I_q4_a2 .res3 := by
  obtain ⟨_, hDisp, ⟨_, hA2, _⟩, _, _, _, _⟩ := hB
  obtain ⟨hIpsum, hEsseEss, hAll, hUniv⟩ := hA2
  have hD := hDisp.1.2.1
  exact ⟨hIpsum, hEsseEss, hAll, hUniv,
    hD.2.2.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q4.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Similitudo", "Univocum", "Aequivocum", "AnalogiaEntis", "SecundumQuid"]
@english_summary "Creatures are neither specifically nor generically like God, but bear a non-univocal, non-equivocal analogical likeness (mediated by IP-0042) predicated non-reciprocally from creature to God. Non-bijective Disputatio: RES_4 concedes OBJ_4 secundum quid."
-/
theorem thm_I_q4_a3 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ c : M.U, M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus →
      ¬ M.similis .secundumSpeciem c M.deus ∧
      ¬ M.similis .secundumGenus c M.deus ∧
      (M.causaEfficiens M.deus c →
        M.similis .secundumAnalogiam c M.deus ∧
        ¬ M.similis .secundumAnalogiam M.deus c ∧
        M.analogiaInter c M.deus ≠ AnalogiaEntis.univocum ∧
        M.analogiaInter c M.deus ≠ AnalogiaEntis.aequivocum ∧
        M.similisProprie c M.deus ∧
        ¬ M.similisProprie M.deus c)) ∧
    M.replyResolvesObjection .I_q4_a3 .res4 .obj4 .concededSecundumQuid := by
  obtain ⟨hIP, hDisp, ⟨_, _, hA3⟩, _, _, _, _⟩ := hB
  refine ⟨?_, hDisp.1.2.2.1.2.2.2.2.2.2.2.2.1⟩
  intro c hc
  obtain ⟨hNoSp, hNoGen, hEff⟩ := hA3 c hc
  refine ⟨hNoSp, hNoGen, ?_⟩
  intro hCausa
  obtain ⟨hAnSim, hNoRevAn, hAnKind, hProp, hNoRevProp⟩ := hEff hCausa
  have hNonUE := M.ip.bridge_IP_0042_analogia hIP.2.1 (M.analogiaInter c M.deus) hAnKind
  exact ⟨hAnSim, hNoRevAn, hNonUE.1, hNonUE.2, hProp, hNoRevProp⟩

/--
@provenance st_id="I.q5.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Bonum", "Ratio", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Goodness and being are really identical and differ only ratione (mediated by IP-0043), while inverting simpliciter and secundum quid between substantial esse and ultimate perfection."
-/
theorem thm_I_q5_a1 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    M.distinctioEnsBonum.idemRe M.ratioEns M.ratioBonum ∧
    M.distinctioEnsBonum.differensRatione M.ratioEns M.ratioBonum ∧
    (∀ x, M.bonum.simpliciter x →
      M.ens.simpliciter x ∨ M.ens.secundumQuid .secundumUltimamPerfectionem x) ∧
    (∀ x, M.ens.simpliciter x →
      M.bonum.secundumQuid .secundumEsseSubstantiale x) ∧
    (∀ x, M.bonum.simpliciter x ↔
      M.appetibile x ∧ M.bonum.secundumQuid .secundumUltimamPerfectionem x) := by
  obtain ⟨hIP, _, _, ⟨hA1, _, _, _, _, _⟩, _, _, _⟩ := hB
  obtain ⟨hId, hDiff, hInv1, hInv2, hApp⟩ := hA1
  have hTrans :=
    M.ip.bridge_IP_0043_transcendentalia hIP.2.2.1 M.distinctioEnsBonum M.ratioEns M.ratioBonum
      hId hDiff
  exact ⟨hTrans.1, hTrans.2, hInv1, hInv2, hApp⟩

/--
@provenance st_id="I.q5.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Bonum", "Ratio", "IdemRe"]
@english_summary "In idea (secundum rationem), being is strictly prior to goodness, because ens is first conceived by the intellect and bonum presupposes ens while remaining really identical with it."
-/
theorem thm_I_q5_a2 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    M.priorRatione M.ratioEns M.ratioBonum ∧
    ¬ M.priorRatione M.ratioBonum M.ratioEns ∧
    M.distinctioEnsBonum.idemRe M.ratioEns M.ratioBonum := by
  obtain ⟨_, _, _, ⟨_, hA2, _, _, _, _⟩, _, _, _⟩ := hB
  exact hA2

/--
@provenance st_id="I.q5.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Bonum", "SecundumQuid", "Esse"]
@english_summary "Every being, insofar as it is a being, has actuality and is therefore appetible and good at least secundum quid by its substantial esse."
-/
theorem thm_I_q5_a3 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    ∀ x, M.ens.simpliciter x →
      M.inActu x ∧ M.bonum.secundumQuid .secundumEsseSubstantiale x ∧ M.appetibile x := by
  obtain ⟨_, _, _, ⟨_, _, hA3, _, _, _⟩, _, _, _⟩ := hB
  exact hA3

/--
@provenance st_id="I.q5.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "Ratio", "UltimusFinis", "PerSe"]
@english_summary "Because goodness is what all things desire, it primarily bears the ratio of a final cause, which is first in intention, last in execution, and uniquely first in the order of causality."
-/
theorem thm_I_q5_a4 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    M.habetRationemCausae .finalis M.ratioBonum ∧
    M.primaInIntentione .finalis ∧
    M.ultimaInExecutione .finalis ∧
    M.primaInOrdineCausationis .finalis ∧
    (∀ c : OrdoCausarum, c ≠ .finalis → ¬ M.primaInOrdineCausationis c) := by
  obtain ⟨_, _, _, ⟨_, _, _, hA4, _, _⟩, _, _, _⟩ := hB
  exact hA4

/--
@provenance st_id="I.q5.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "Ratio", "Determinatio"]
@english_summary "The ratio of goodness consists jointly in mode (commensuration of principles), species (specifying form), and order (ordination to the end)."
-/
theorem thm_I_q5_a5 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    ∀ x, M.ratioBoni x ↔ (M.habetModum x ∧ M.habetSpeciem x ∧ M.habetOrdinem x) := by
  obtain ⟨_, _, _, ⟨_, _, _, _, hA5, _⟩, _, _, _⟩ := hB
  exact hA5

/--
@provenance st_id="I.q5.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "UltimusFinis", "Simpliciter"]
@english_summary "Goodness is exhaustively divided according to appetitive movement into the virtuous (honestum), the useful (utile), and the pleasant (delectabile)."
-/
theorem thm_I_q5_a6 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    ∀ x, (M.bonum.simpliciter x ∨ M.bonumHumanum x) →
      (M.bonumSubDivisione .honestum x ∨
       M.bonumSubDivisione .utile x ∨
       M.bonumSubDivisione .delectabile x) := by
  obtain ⟨_, _, _, ⟨_, _, _, _, _, hA6⟩, _, _, _⟩ := hB
  exact hA6

/--
@provenance st_id="I.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "Simpliciter", "Ratio"]
@english_summary "To be good belongs pre-eminently and simpliciter to God, as the first efficient and desirable cause in whom all created perfection pre-exists."
-/
theorem thm_I_q6_a1 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    M.bonumPraecipue M.deus ∧
    M.bonum.simpliciter M.deus ∧
    M.appetibile M.deus ∧
    M.perfectus M.deus ∧
    M.causaDeiModus M.deus .efficiens := by
  obtain ⟨_, _, _, _, ⟨hA1, _, _, _⟩, _, _⟩ := hB
  exact hA1

/--
@provenance st_id="I.q6.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Bonum"]
@english_summary "God alone is the supreme good simpliciter, not merely within some genus or order of beings."
-/
theorem thm_I_q6_a2 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    M.summumBonum.simpliciter M.deus ∧
    (∀ r : Ratio, ¬ (M.summumBonum.secundumQuid r M.deus ∧ ¬ M.summumBonum.simpliciter M.deus)) ∧
    (∀ x, M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus → ¬ M.summumBonum.simpliciter x) := by
  obtain ⟨_, _, _, _, ⟨_, hA2, _, _⟩, _, _⟩ := hB
  exact hA2

/--
@provenance st_id="I.q6.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Esse", "Accidens", "UltimusFinis", "ActusPurus"]
@english_summary "God alone is essentially good, with His triple perfection identical to His essence; every creature is good only by participation and not essentially."
-/
theorem thm_I_q6_a3 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    M.bonusPerEssentiam M.deus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    M.perfectioTriplexIdenticaEss M.deus ∧
    ¬ M.bonumPerParticipationem M.deus ∧
    (∀ x, M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
      ¬ M.bonusPerEssentiam x ∧
      (M.bonum.secundumQuid .secundumEsseSubstantiale x → M.bonumPerParticipationem x)) := by
  obtain ⟨_, _, ⟨hQ4A1, _, _⟩, _, ⟨_, _, hA3, _⟩, _, _⟩ := hB
  have hDeusEss : M.bonusPerEssentiam M.deus := (hA3.1 M.deus).1.mpr hQ4A1.1
  have hDeusProps := (hA3.1 M.deus).2 hDeusEss
  exact ⟨hDeusEss, hDeusProps.1, hDeusProps.2.1, hDeusProps.2.2, hA3.2⟩

/--
@provenance st_id="I.q6.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Bonum", "Similitudo", "UltimusFinis"]
@english_summary "All things are called good extrinsically by divine goodness (exemplar, efficient, and final cause) and intrinsically by participated inherent goodness. Non-bijective Disputatio: 2 OBJ, 0 RES, both OBJ_1 and OBJ_2 answered directly in Respondeo."
-/
theorem thm_I_q6_a4 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    M.bonitasDivinaPrincipium M.deus ∧
    M.causaDeiModus M.deus .exemplaris ∧
    M.causaDeiModus M.deus .efficiens ∧
    M.causaDeiModus M.deus .finalis ∧
    (∀ x, M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
      M.bonum.secundumQuid .secundumEsseSubstantiale x →
        M.denominaturBonumExtrinsece x ∧
        M.denominaturBonumIntrinsece x ∧
        M.bonitasInhaerensCreaturae x ∧
        M.bonumPerParticipationem x) ∧
    (∀ r, ¬ M.hasReply .I_q6_a4 r) ∧
    M.directRespondeoResolves .I_q6_a4 .obj1 ∧
    M.directRespondeoResolves .I_q6_a4 .obj2 := by
  obtain ⟨_, hDisp, _, _, ⟨_, _, _, hA4⟩, _, _⟩ := hB
  obtain ⟨hPrin, hEx, hEff, hFin, hCreat⟩ := hA4
  have hD := hDisp.1.2.2.2.1
  exact ⟨hPrin, hEx, hEff, hFin, hCreat,
    hD.2.2.2.1, hD.2.2.2.2.1, hD.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q7.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IpsumEsseSubsistens", "Essentia", "Esse", "Determinatio", "SecundumQuid"]
@english_summary "God is formally and essentially infinite (not materially infinite) and maximally perfect because His subsistent esse is unreceived by any limiting essence. Non-bijective Disputatio: 3 OBJ, 2 RES, OBJ_1 answered directly in Respondeo."
-/
theorem thm_I_q7_a1 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ipsumEsseSubsistens M.deus ∧
    ¬ M.esseReceptumInEssentia M.deus ∧
    M.infinitus .secundumFormam M.deus ∧
    M.infinitusSimpliciterEss M.deus ∧
    ¬ M.infinitus .secundumMateriam M.deus ∧
    M.maximePerfectus M.deus ∧
    M.directRespondeoResolves .I_q7_a1 .obj1 ∧
    M.replyResolvesObjection .I_q7_a1 .res1 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q7_a1 .res2 .obj3 .distinguishedSecundumQuid ∧
    ¬ M.hasReply .I_q7_a1 .res3 := by
  obtain ⟨_, hDisp, _, _, _, ⟨hA1, _, _, _⟩, _⟩ := hB
  obtain ⟨hIpsum, hUnrec, hForm, hSimp, hNoMat, hMax⟩ := hA1
  have hD := hDisp.1.2.2.2.2.1
  exact ⟨hIpsum, hUnrec, hForm, hSimp, hNoMat, hMax,
    hD.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.2.1,
    hD.2.2.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q7.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Essentia", "Esse", "Possibile"]
@english_summary "Only God is essentially and absolutely infinite; creatures have received, participated esse and cannot be essentially infinite, though they may be infinite secundum quid (mediated by IP-0044)."
-/
theorem thm_I_q7_a2 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ x, M.infinitusSimpliciterEss x ↔ M.ontologia.gradus x = GradusEntis.actusPurusDeus) ∧
    (∀ x, M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
      M.esseReceptumInEssentia x ∧ M.esseParticipatum x ∧ ¬ M.infinitusSimpliciterEss x) ∧
    (∀ (r : Ratio) (x : M.U), M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
      M.infinitusSecundumQuid r x →
      ¬ M.infinitusSimpliciterEss x ∧ M.infinitusSecundumQuid r x) := by
  obtain ⟨hIP, _, _, _, _, ⟨_, hA2, _, _⟩, _⟩ := hB
  refine ⟨hA2.1, hA2.2.1, ?_⟩
  intro r x hx hSec
  have hNotSimp : ¬ M.infinitusSimpliciterEss x := (hA2.2.1 x hx).2.2
  let P : QualifiedPred M.U Ratio := ⟨M.infinitusSimpliciterEss, M.infinitusSecundumQuid⟩
  exact M.ip.bridge_IP_0044_participatio hIP.2.2.2.1 P x r hNotSimp hSec

/--
@provenance st_id="I.q7.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Possibile", "Determinatio", "Essentia"]
@english_summary "No actually infinite magnitude can exist in reality; potential infinity by division or addition excludes actual infinity."
-/
theorem thm_I_q7_a3 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.ordoModalis.possibile (∃ m : M.Magnitudo, M.magnitudoInfinitaInActu m) ∧
    (∀ m : M.Magnitudo, M.magnitudoInfinitaInPotentia m → ¬ M.magnitudoInfinitaInActu m) := by
  obtain ⟨_, _, _, _, _, ⟨_, _, hA3, _⟩, _⟩ := hB
  exact hA3

/--
@provenance st_id="I.q7.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "Possibile"]
@english_summary "An actually infinite multitude is modally impossible both per se and per accidens (mediated by IP-0045), whereas a potentially infinite multitude remains possible."
-/
theorem thm_I_q7_a4 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.ordoModalis.possibile (∃ k : M.Multitudo, M.multitudoInfinitaInActu .perSe k) ∧
    ¬ M.ordoModalis.possibile (∃ k : M.Multitudo, M.multitudoInfinitaInActu .perAccidens k) ∧
    (∀ k : M.Multitudo, M.multitudoInfinitaInPotentia k →
      ¬ M.multitudoInfinitaInActu .perSe k ∧ ¬ M.multitudoInfinitaInActu .perAccidens k) ∧
    M.ordoModalis.possibile (∃ k : M.Multitudo, M.multitudoInfinitaInPotentia k) := by
  obtain ⟨hIP, _, _, _, _, ⟨_, _, _, hA4⟩, _⟩ := hB
  have hMod :=
    M.ip.bridge_IP_0045_finitudo_modalis hIP.2.2.2.2 M.ordoModalis
      (fun cm => ∃ k : M.Multitudo, M.multitudoInfinitaInActu cm k) hA4.1
  exact ⟨hMod.1, hMod.2, hA4.2.1, hA4.2.2⟩

/--
@provenance st_id="I.q8.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "Accidens", "SecundumQuid"]
@english_summary "God is intimately in all things neither as part of their essence nor as an accident, but as the agent continuously causing and conserving their esse. Non-bijective Disputatio: RES_4 concedes OBJ_4 secundum quid."
-/
theorem thm_I_q8_a1 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ x, M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
      M.conservatInEsse M.deus x ∧
      M.causaEssendi M.deus x ∧
      M.inRe M.deus x ∧
      M.inReUtAgens M.deus x ∧
      M.inReIntime M.deus x ∧
      ¬ M.estParsEssentiae M.deus x ∧
      ¬ M.estAccidensIn M.deus x) ∧
    M.replyResolvesObjection .I_q8_a1 .res4 .obj4 .concededSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, _, ⟨hA1, _, _, _⟩⟩ := hB
  exact ⟨hA1, hDisp.1.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q8.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "Esse", "Substantia"]
@english_summary "God is everywhere repletively (giving esse, power, and operation to everything in every place), and neither circumscriptively nor definitively."
-/
theorem thm_I_q8_a2 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ubiqueQual.simpliciter M.deus ∧
    M.ubiqueMode .repletive M.deus ∧
    ¬ M.ubiqueMode .circumscriptive M.deus ∧
    ¬ M.ubiqueMode .definitive M.deus ∧
    (∀ l : M.Locus,
      M.inLoco .repletive M.deus l ∧
      ¬ M.inLoco .circumscriptive M.deus l ∧
      ¬ M.inLoco .definitive M.deus l) := by
  obtain ⟨_, _, _, _, _, _, ⟨_, hA2, _, _⟩⟩ := hB
  exact hA2

/--
@provenance st_id="I.q8.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "Virtus"]
@english_summary "God is in all things by power (subjection to His power), by presence (openness to His knowledge), and by essence (as cause of their esse)."
-/
theorem thm_I_q8_a3 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    ∀ x, M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus →
      (M.inReModo .perPotentiam M.deus x ∧ M.subiectumPotestati x M.deus) ∧
      (M.inReModo .perPraesentiam M.deus x ∧ M.apertumCognitioni x M.deus) ∧
      (M.inReModo .perEssentiam M.deus x ∧ M.causaEssendi M.deus x) := by
  obtain ⟨_, _, _, _, _, _, ⟨_, _, hA3, _⟩⟩ := hB
  exact hA3

/--
@provenance st_id="I.q8.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "Simpliciter", "ActusPurus"]
@english_summary "To be everywhere primarily and per se (and not merely by parts or per accidens) belongs to God alone."
-/
theorem thm_I_q8_a4 (M : I_Q04_Q08_DeDeoUnoState) (hB : RespondeoBody M) :
    (∀ x, M.ubiquePrimoEtPerSe x ↔ M.ontologia.gradus x = GradusEntis.actusPurusDeus) ∧
    M.ubiqueQual.simpliciter M.deus ∧
    M.ubiquePrimoEtPerSe M.deus := by
  obtain ⟨_, _, _, _, _, _, ⟨_, _, _, hA4⟩⟩ := hB
  exact hA4

/-! ## Non-Vacuity / Consistency Witness -/

/-- Minimal two-entity carrier verifying consistency and non-vacuity of `RespondeoBody`. -/
inductive WitnessEntitas where
  | deusW
  | creaturaW
  deriving DecidableEq, Repr

/-- `RespondeoBody` is satisfiable over a non-trivial carrier (`deusW ≠ creaturaW`) with `defaultIP`. -/
theorem respondeoBody_satisfiable :
    ∃ M : I_Q04_Q08_DeDeoUnoState, RespondeoBody M := by
  let ont : OntologiaPrima WitnessEntitas := {
    gradus := fun
      | .deusW => .actusPurusDeus
      | .creaturaW => .substantiaCompositaRationalis
    esseIdemCumEssentia := fun x => x = .deusW
    habetPotentiamPass := fun x => x = .creaturaW
    materiaPrima := fun x => x = .creaturaW
    formaSubstantialis := fun _ => True
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := fun x hx => by
      cases x with
      | deusW => exact ⟨rfl, by decide, by decide⟩
      | creaturaW => cases hx
    accidens_aptitudo := fun x hx => by
      cases x <;> cases hx <;> contradiction
    inhaerens_actualis := fun x hx => by
      cases x <;> cases hx
    species_sine_subiecto := fun x hx => by
      cases x <;> cases hx
  }
  let ord : OrdoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  let M : I_Q04_Q08_DeDeoUnoState := {
    ip := defaultIP
    U := WitnessEntitas
    ontologia := ont
    ordoModalis := ord
    deus := .deusW
    Magnitudo := Unit
    Multitudo := Unit
    Locus := Unit
    hasObjection := fun a o =>
      match a, o with
      | .I_q4_a1, .obj1 => True | .I_q4_a1, .obj2 => True | .I_q4_a1, .obj3 => True
      | .I_q4_a2, .obj1 => True | .I_q4_a2, .obj2 => True | .I_q4_a2, .obj3 => True
      | .I_q4_a3, .obj1 => True | .I_q4_a3, .obj2 => True
      | .I_q4_a3, .obj3 => True | .I_q4_a3, .obj4 => True
      | .I_q6_a4, .obj1 => True | .I_q6_a4, .obj2 => True
      | .I_q7_a1, .obj1 => True | .I_q7_a1, .obj2 => True | .I_q7_a1, .obj3 => True
      | .I_q8_a1, .obj1 => True | .I_q8_a1, .obj2 => True
      | .I_q8_a1, .obj3 => True | .I_q8_a1, .obj4 => True
      | _, _ => False
    hasSedContra := fun _ _ => True
    hasReply := fun a r =>
      match a, r with
      | .I_q4_a2, .res1 => True | .I_q4_a2, .res2 => True | .I_q4_a2, _ => False
      | .I_q6_a4, _ => False
      | .I_q7_a1, .res1 => True | .I_q7_a1, .res2 => True | .I_q7_a1, _ => False
      | _, _ => True
    replyResolvesObjection := fun a r o m => (r, o, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    primumPrincipiumEffectivum := fun x => x = .deusW
    inActu := fun _ => True
    maximeInActu := fun x => x = .deusW
    perfectus := fun x => x = .deusW
    maximePerfectus := fun x => x = .deusW
    ipsumEsseSubsistens := fun x => x = .deusW
    universaliterPerfectus := fun x => x = .deusW
    estPerfectioCreaturae := fun _ => True
    continetPerfectionem := fun x _ => x = .deusW
    continetEminenter := fun x _ => x = .deusW
    causaEfficiens := fun a b => a = .deusW ∧ b = .creaturaW
    similis := fun m a b => m = .secundumAnalogiam ∧ a = .creaturaW ∧ b = .deusW
    analogiaInter := fun _ _ => .analogiaProportionalitatis
    similisProprie := fun a b => a = .creaturaW ∧ b = .deusW
    ens := ⟨fun _ => True, fun _ _ => True⟩
    bonum := ⟨fun x => x = .deusW,
      fun r x =>
        match r with
        | .secundumEsseSubstantiale => True
        | .secundumUltimamPerfectionem => x = .deusW⟩
    distinctioEnsBonum := ⟨fun _ _ => True, fun x y => x ≠ y⟩
    ratioEns := ⟨"ens"⟩
    ratioBonum := ⟨"bonum"⟩
    priorRatione := fun r1 r2 => r1 = ⟨"ens"⟩ ∧ r2 = ⟨"bonum"⟩
    appetibile := fun _ => True
    habetRationemCausae := fun c r => c = .finalis ∧ r = ⟨"bonum"⟩
    primaInIntentione := fun c => c = .finalis
    ultimaInExecutione := fun c => c = .finalis
    primaInOrdineCausationis := fun c => c = .finalis
    ratioBoni := fun _ => True
    habetModum := fun _ => True
    habetSpeciem := fun _ => True
    habetOrdinem := fun _ => True
    bonumHumanum := fun x => x = .creaturaW
    bonumSubDivisione := fun d _ => d = .honestum
    bonumPraecipue := fun x => x = .deusW
    summumBonum := ⟨fun x => x = .deusW, fun _ x => x = .deusW⟩
    bonusPerEssentiam := fun x => x = .deusW
    bonumPerParticipationem := fun x => x = .creaturaW
    perfectioTriplexIdenticaEss := fun x => x = .deusW
    bonitasDivinaPrincipium := fun x => x = .deusW
    causaDeiModus := fun x _ => x = .deusW
    bonitasInhaerensCreaturae := fun x => x = .creaturaW
    denominaturBonumExtrinsece := fun x => x = .creaturaW
    denominaturBonumIntrinsece := fun x => x = .creaturaW
    infinitus := fun m x => m = .secundumFormam ∧ x = .deusW
    infinitusSimpliciterEss := fun x => x = .deusW
    infinitusSecundumQuid := fun _ x => x = .creaturaW
    esseReceptumInEssentia := fun x => x = .creaturaW
    esseParticipatum := fun x => x = .creaturaW
    magnitudoInfinitaInActu := fun _ => False
    magnitudoInfinitaInPotentia := fun _ => True
    multitudoInfinitaInActu := fun _ _ => False
    multitudoInfinitaInPotentia := fun _ => True
    inRe := fun a b => a = .deusW ∧ b = .creaturaW
    inReUtAgens := fun a b => a = .deusW ∧ b = .creaturaW
    inReIntime := fun a b => a = .deusW ∧ b = .creaturaW
    estParsEssentiae := fun _ _ => False
    estAccidensIn := fun _ _ => False
    conservatInEsse := fun a b => a = .deusW ∧ b = .creaturaW
    causaEssendi := fun a b => a = .deusW ∧ b = .creaturaW
    inLoco := fun m x _ => m = .repletive ∧ x = .deusW
    ubiqueMode := fun m x => m = .repletive ∧ x = .deusW
    ubiqueQual := ⟨fun x => x = .deusW, fun _ x => x = .deusW⟩
    inReModo := fun m a b =>
      (m = .perPotentiam ∨ m = .perPraesentiam ∨ m = .perEssentiam) ∧
      a = .deusW ∧ b = .creaturaW
    subiectumPotestati := fun a b => a = .creaturaW ∧ b = .deusW
    apertumCognitioni := fun a b => a = .creaturaW ∧ b = .deusW
    ubiquePrimoEtPerSe := fun x => x = .deusW
  }
  refine ⟨M, defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, fun _ _ _ _ h => h, fun _ _ h => h, ?_⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial,
        by decide, by decide, by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, id,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial,
        by decide, by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, fun _ h => h,
        by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, id,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial,
        by decide, by decide, by decide, by decide, rfl⟩
    · intro a
      cases a <;> decide
  · -- CoreQ4_PerfectioEtSimilitudo
    refine ⟨⟨rfl, rfl, trivial, rfl, ?_, rfl, rfl⟩,
            ⟨rfl, rfl, fun _ _ => ⟨rfl, rfl⟩, rfl⟩, ?_⟩
    · intro x hx; exact ⟨hx, hx⟩
    · intro c hc
      cases c with
      | deusW => exact False.elim (hc rfl)
      | creaturaW =>
        refine ⟨by decide, by decide, fun _ =>
          ⟨⟨rfl, rfl, rfl⟩, by decide, Or.inr rfl, ⟨rfl, rfl⟩, by decide⟩⟩
  · -- CoreQ5_BonumInCommuni
    refine ⟨⟨trivial, by decide, fun _ _ => Or.inl trivial, fun _ _ => trivial,
             fun _ => ⟨fun h => ⟨trivial, h⟩, fun ⟨_, h⟩ => h⟩⟩,
            ⟨⟨rfl, rfl⟩, by decide, trivial⟩,
            fun _ _ => ⟨trivial, trivial, trivial⟩,
            ⟨⟨rfl, rfl⟩, rfl, rfl, rfl, fun c hc h => hc h⟩,
            fun _ => ⟨fun _ => ⟨trivial, trivial, trivial⟩, fun _ => trivial⟩,
            fun _ _ => Or.inl rfl⟩
  · -- CoreQ6_BonitasDei
    refine ⟨⟨rfl, rfl, trivial, rfl, rfl⟩,
            ⟨rfl, fun _ h => h.2 rfl, ?_⟩,
            ⟨?_, ?_⟩,
            ⟨rfl, rfl, rfl, rfl, ?_⟩⟩
    · intro x hx hS
      cases x with
      | deusW => exact False.elim (hx rfl)
      | creaturaW => cases hS
    · intro x
      cases x with
      | deusW => exact ⟨⟨fun _ => rfl, fun _ => rfl⟩, fun _ => ⟨rfl, rfl, by decide⟩⟩
      | creaturaW => exact ⟨⟨(fun h => by cases h), (fun h => by cases h)⟩, (fun h => by cases h)⟩
    · intro x hx
      cases x with
      | deusW => exact False.elim (hx rfl)
      | creaturaW => exact ⟨by decide, fun _ => rfl⟩
    · intro x hx _
      cases x with
      | deusW => exact False.elim (hx rfl)
      | creaturaW => exact ⟨rfl, rfl, rfl, rfl⟩
  · -- CoreQ7_InfinitasDei
    refine ⟨⟨rfl, by decide, ⟨rfl, rfl⟩, rfl, by decide, rfl⟩,
            ⟨?_, ?_, fun _ _ h => h⟩,
            ⟨fun ⟨_, h⟩ => h, fun _ _ h => h⟩,
            ⟨fun _ ⟨_, h⟩ => h, fun _ _ => ⟨id, id⟩, ⟨(), trivial⟩⟩⟩
    · intro x
      cases x with
      | deusW => exact ⟨fun _ => rfl, fun _ => rfl⟩
      | creaturaW => exact ⟨(fun h => by cases h), (fun h => by cases h)⟩
    · intro x hx
      cases x with
      | deusW => exact False.elim (hx rfl)
      | creaturaW => exact ⟨rfl, rfl, by decide⟩
  · -- CoreQ8_ExistentiaDeiInRebus
    refine ⟨?_,
            ⟨rfl, ⟨rfl, rfl⟩, (fun h => by cases h.1), (fun h => by cases h.1),
             fun _ => ⟨⟨rfl, rfl⟩, (fun h => by cases h.1), (fun h => by cases h.1)⟩⟩,
            ?_,
            ⟨?_, rfl, rfl⟩⟩
    · intro x hx
      cases x with
      | deusW => exact False.elim (hx rfl)
      | creaturaW => exact ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, id, id⟩
    · intro x hx
      cases x with
      | deusW => exact False.elim (hx rfl)
      | creaturaW =>
        exact ⟨⟨⟨Or.inl rfl, rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
               ⟨⟨Or.inr (Or.inl rfl), rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
               ⟨⟨Or.inr (Or.inr rfl), rfl, rfl⟩, ⟨rfl, rfl⟩⟩⟩
    · intro x
      cases x with
      | deusW => exact ⟨fun _ => rfl, fun _ => rfl⟩
      | creaturaW => exact ⟨(fun h => by cases h), (fun h => by cases h)⟩

end FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno
