import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.I_Q15_Q18_DeDeoUno

/-!
@provenance st_id="I.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Idea", "Exemplar", "Ratio", "Verum", "Ens", "Esse", "Essentia", "Quidditas", "Natura", "Suppositum", "Adaequatio", "Intellectus", "QuodIntelligitur", "QuoIntelligitur", "AnalogiaEntis", "IdemRe", "DifferensRatione", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "SecundumSe", "Virtus", "Motus", "Imperium", "UltimusFinis", "Accidens", "ActusPurus"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae Prima Pars, Questions 15-18 (19 articles): Divine Ideas (q. 15), Truth (q. 16), Falsity (q. 17), and Divine Life (q. 18). Explicitly represents non-bijective Disputatio structures in I.q16.a2, I.q17.a1, and I.q18.a2, imports Kernel backbones and ImplicitPremisesI_Q15_Q18_DeDeoUno (IP-0151..IP-0155) without hidden bridge hypotheses or PhysicalCosmology leakage."
-/

namespace FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q15_Q18_DeDeoUno

/-! ## Auxiliary Structural & Disputatio Types -/

/-- Canonical identifiers for all 19 articles in cluster `I_Q15_Q18_DeDeoUno`. -/
inductive ArticulusCluster where
  | I_q15_a1 | I_q15_a2 | I_q15_a3
  | I_q16_a1 | I_q16_a2 | I_q16_a3 | I_q16_a4
  | I_q16_a5 | I_q16_a6 | I_q16_a7 | I_q16_a8
  | I_q17_a1 | I_q17_a2 | I_q17_a3 | I_q17_a4
  | I_q18_a1 | I_q18_a2 | I_q18_a3 | I_q18_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q15_a1 => ⟨"I.q15.a1"⟩
  | .I_q15_a2 => ⟨"I.q15.a2"⟩
  | .I_q15_a3 => ⟨"I.q15.a3"⟩
  | .I_q16_a1 => ⟨"I.q16.a1"⟩
  | .I_q16_a2 => ⟨"I.q16.a2"⟩
  | .I_q16_a3 => ⟨"I.q16.a3"⟩
  | .I_q16_a4 => ⟨"I.q16.a4"⟩
  | .I_q16_a5 => ⟨"I.q16.a5"⟩
  | .I_q16_a6 => ⟨"I.q16.a6"⟩
  | .I_q16_a7 => ⟨"I.q16.a7"⟩
  | .I_q16_a8 => ⟨"I.q16.a8"⟩
  | .I_q17_a1 => ⟨"I.q17.a1"⟩
  | .I_q17_a2 => ⟨"I.q17.a2"⟩
  | .I_q17_a3 => ⟨"I.q17.a3"⟩
  | .I_q17_a4 => ⟨"I.q17.a4"⟩
  | .I_q18_a1 => ⟨"I.q18.a1"⟩
  | .I_q18_a2 => ⟨"I.q18.a2"⟩
  | .I_q18_a3 => ⟨"I.q18.a3"⟩
  | .I_q18_a4 => ⟨"I.q18.a4"⟩

/-- Objection tags up to the maximum objection count in this cluster (4 in `I.q15.a2`, `a3`, `I.q16.a7`, `a8`, `I.q18.a4`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad quartum`) up to the maximum reply count in this cluster (4). -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4
  deriving DecidableEq, Repr

/-- Sed contra tag (each of the 19 articles carries one `Sed contra`). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster disputatio map (including `qualifiedSedContra` in `I.q17.a1`). -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Twofold office of a divine idea (`I.q15.a3`): practical exemplar vs. speculative ratio. -/
inductive OfficiumIdeae where
  | exemplarPracticum
  | ratioSpeculativa
  deriving DecidableEq, Repr

/-- Qualifications (`respectus`) for truth and falsity across Questions 16 and 17. -/
inductive RespectusVeriEtFalsi where
  | adIntellectumDivinumPerSe
  | adIntellectumHumanumPerAccidens
  | inIntellectuUtCognitum
  | inReSecundario
  | inSensuVelSimpliciApprehensione
  | inArteVelPeccato
  deriving DecidableEq, Repr

/-- Cognitive operations compared in `I.q16.a2` and `I.q17.a2`–`a3`. -/
inductive OperatioCognitiva where
  | compositioEtDivisio
  | simplexApprehensioQuidditatis
  | sensusPropriiSensibilis
  | sensusCommunisVelPerAccidens
  deriving DecidableEq, Repr

/-- Fourfold hierarchy of life distinguished in `I.q18.a3` (`vegetativa`, `sensitiva`, `rationalis`, `divina`). -/
inductive GradusVitae where
  | vegetativa
  | sensitiva
  | rationalis
  | divina
  deriving DecidableEq, Repr

/-- Pure data record describing the many-to-many disputatio structure of one article. -/
structure DisputatioSignature where
  articulus        : ArticulusCluster
  objectionCount   : Nat
  sedContraCount   : Nat
  replyCount       : Nat
  bijective        : Bool
  directRespObjs   : List ObjectionTag
  replyMappings    : List (ReplyTag × ObjectionTag × ResolutionMode)
  sedContraReplies : List (ReplyTag × SedContraTag × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded disputatio signature for each of the 19 articles in `I_Q15_Q18_DeDeoUno`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q15_a1 => ⟨.I_q15_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)], []⟩
  | .I_q15_a2 => ⟨.I_q15_a2, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)], []⟩
  | .I_q15_a3 => ⟨.I_q15_a3, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)], []⟩
  | .I_q16_a1 => ⟨.I_q16_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)], []⟩
  | .I_q16_a2 => ⟨.I_q16_a2, 2, 1, 0, false, [.obj1, .obj2], [], []⟩
  | .I_q16_a3 => ⟨.I_q16_a3, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)], []⟩
  | .I_q16_a4 => ⟨.I_q16_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)], []⟩
  | .I_q16_a5 => ⟨.I_q16_a5, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)], []⟩
  | .I_q16_a6 => ⟨.I_q16_a6, 2, 1, 2, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise)], []⟩
  | .I_q16_a7 => ⟨.I_q16_a7, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)], []⟩
  | .I_q16_a8 => ⟨.I_q16_a8, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)], []⟩
  | .I_q17_a1 => ⟨.I_q17_a1, 3, 1, 4, false, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .distinguishedSecundumQuid)],
      [(.res4, .sc1, .qualifiedSedContra)]⟩
  | .I_q17_a2 => ⟨.I_q17_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)], []⟩
  | .I_q17_a3 => ⟨.I_q17_a3, 2, 1, 2, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .distinguishedSecundumQuid)], []⟩
  | .I_q17_a4 => ⟨.I_q17_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)], []⟩
  | .I_q18_a1 => ⟨.I_q18_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)], []⟩
  | .I_q18_a2 => ⟨.I_q18_a2, 3, 1, 2, false, [.obj3],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise)], []⟩
  | .I_q18_a3 => ⟨.I_q18_a3, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)], []⟩
  | .I_q18_a4 => ⟨.I_q18_a4, 4, 1, 4, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid), (.res4, .obj4, .refutedPremise)], []⟩

/-! ## Canonical Carrier State (`I_Q15_Q18_DeDeoUnoState`) -/

/--
@provenance st_id="I.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Idea", "Verum", "Ens", "Esse", "Ratio", "QuodIntelligitur", "ActusPurus"]
@english_summary "Open canonical state record for ST I, qq. 15-18 (19 articles). All substantive doctrinal laws and non-bijective Disputatio invariants are intentionally deferred to RespondeoBody so adversarial verifiers can instantiate Ω₀ directly and flip individual fields for counterfeit-satisfiable mutants."
-/
structure I_Q15_Q18_DeDeoUnoState where
  -- Explicit isolated bridge assumptions (IP-0151..IP-0155)
  ip                                          : ImplicitPremisesI_Q15_Q18_DeDeoUno
  -- Core Kernel backbones
  U                                           : Type
  ontologia                                   : OntologiaPrima U
  ordoModalis                                 : OrdoModalis
  deus                                        : U
  creatura                                    : U
  essentiaDei                                 : Essentia U
  esseDei                                     : Esse U
  naturaDei                                   : Natura U
  quidditasRei                                : Quidditas U
  suppositumEntis                             : Suppositum U
  distinctioIdearum                           : DistinctioReEtRatione Ratio
  distinctioTranscendentalium                 : DistinctioReEtRatione Ratio
  ratioIdeaePrimus                            : Ratio
  ratioIdeaeSecundus                          : Ratio
  ratioEntis                                  : Ratio
  ratioVeri                                   : Ratio
  ratioBoni                                   : Ratio
  cognitioIdeaDivina                          : CognitioMedium U Ratio
  cognitioVitaDivina                          : CognitioMedium U Ratio
  -- Many-to-many Disputatio interface
  hasObjection                                : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                                : ArticulusCluster → SedContraTag → Prop
  hasReply                                    : ArticulusCluster → ReplyTag → Prop
  replyResolvesObjection                      : ArticulusCluster → ReplyTag → ObjectionTag → ResolutionMode → Prop
  replyQualifiesSedContra                     : ArticulusCluster → ReplyTag → SedContraTag → ResolutionMode → Prop
  directRespondeoResolves                     : ArticulusCluster → ObjectionTag → Prop
  -- Question 15: De Ideis (aa. 1-3)
  ideaeInMenteDivina                          : Prop
  mundusNonACasuFactus                        : Prop
  ideaEstFormaExemplaris                      : Prop
  ideaNonExtraDeumSubsistens                  : Prop
  essentiaDeiPrincipiumOperativumAdAlia       : Prop
  ideaInDeoIdemReCumEssentia                  : Prop
  pluresIdeaeInDeo                            : Prop
  ordoUniversiPerSeIntentus                   : Prop
  ideaUtQuodIntelligiturNonQuo                : Prop
  respectusIdearumTantumRatione               : Prop
  officiumIdeae                               : OfficiumIdeae → Prop
  ideaExemplarOmniumFactorum                  : Prop
  ideaRatioOmniumCognitorum                   : Prop
  malumNonHabetIdeamPropriam                  : Prop
  materiaEtGenusNonHabentIdeamSeparatam       : Prop
  providentiaExtenditurAdSingularia           : Prop
  -- Question 16: De Veritate (aa. 1-8)
  veritasPrimoInIntellectu                    : Prop
  veritasQualificata                          : QualifiedPred U RespectusVeriEtFalsi
  adaequatioIntellectusEtRei                  : Prop
  dependentiaReiAbIntellectuDivino            : CausalitasModus
  dependentiaReiAbIntellectuHumano            : CausalitasModus
  esseReiCausatVeritatemIntellectus           : Prop
  veritasUtCognitaInComponendoEtDividendo     : Prop
  operatioVeritatis                           : QualifiedPred OperatioCognitiva RespectusVeriEtFalsi
  sensusEtSimplexNonCognoscuntVeritatem       : Prop
  verumEtEnsConvertunturSupposito             : Prop
  verumAdditRelationemAdIntellectum           : Prop
  nonEnsCognosciturUtEnsRationis              : Prop
  verumPriusBonoRationeSimpliciter            : Prop
  bonumPriusInOrdineAppetibilium              : Prop
  ordoConceptuumEnsVerumBonum                 : Prop
  deusEstIpsaVeritas                          : Prop
  esseDeiEstIpseActusIntelligendi             : Prop
  intellectusDivinusSineCompositioneIudicat   : Prop
  analogiaVeritatis                           : AnalogiaEntis
  veritasInIntellectibusCreatisMultiplex      : Prop
  veritasInRebusUnaPrimaVeritate              : Prop
  solaVeritasIntellectusDiviniAeterna         : Prop
  veritasIntellectusCreatiNonAeterna          : Prop
  universaliaNonAeternaNisiInIntellectu       : Prop
  veritasDivinaOmninoImmutabilis              : Prop
  veritasIntellectusNostriMutabilis           : Prop
  veritasEnuntiationisMutaturMutataRe         : Prop
  -- Question 17: De Falsitate (aa. 1-4)
  falsitasQualificata                         : QualifiedPred U RespectusVeriEtFalsi
  resNaturalisFalsaSimpliciter                : Prop
  resNaturalisDependentiaPerSe                : CausalitasModus
  falsitasInRebusSecundumQuidAdNos            : Prop
  falsitasInSensuCircaPropriumPerSe           : Prop
  falsitasInSensuPerAccidens                  : Prop
  falsitasInSensuNonUtCognita                 : Prop
  intellectusCircaQuidditatemPerSeInfallibilis : Prop
  falsitasIntellectusInCompositione           : Prop
  verumEtFalsumOpponunturUtContraria          : Prop
  falsitasAliquidPonitEtSubiectumDeterminat   : Prop
  omneFalsumFundaturInAliquoVero              : Prop
  -- Question 18: De Vita Dei (aa. 1-4)
  vivereEstSeipsumMovereAdOperationem         : Prop
  motusLargoModoIncludeImmanentem             : Prop
  corporaInanimataNonVivuntProprie            : Prop
  vivereViventibusEstEsse                     : Prop
  viverePraedicatumSubstantialeNonAccidentale : Prop
  vitaImproprieProOperationeVitali            : Prop
  vitaMaximeProprieInDeo                      : Prop
  gradusVitaeActus                            : GradusVitae → Prop
  intelligereDeiEstActusPerfecti              : Prop
  vitaDeiAeternaEtSinePrincipio               : Prop
  inDeoIdemIntelligereIntellectusEtIntellectum : Prop
  omniaInDeoUtIntellectaSuntVitaDivina        : Prop
  malaNonSuntVitaInDeo                        : Prop
  resMaterialesVeriusEsseSimpliciterInDeo     : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-0151`..`IP-0155`) are active in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.ip.ip_0151_exemplarismus_et_pluralitas_idearum ∧
  M.ip.ip_0152_adaequatio_et_iudicium_compositivum ∧
  M.ip.ip_0153_convertibilitas_veri_et_analogia_primae_veritatis ∧
  M.ip.ip_0154_contrarietas_falsi_et_infallibilitas_per_se ∧
  M.ip.ip_0155_gradus_vitae_et_vivere_intelligere

/-- Many-to-many *Disputatio* well-formedness matching the packet across all 19 articles,
including explicit non-bijective representations for `I.q16.a2`, `I.q17.a1`, and `I.q18.a2`. -/
def DisputatioWellFormed (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  -- Universal coverage of every objection and sed contra reply against packet mappings
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolvesObjection a r o m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a r o m, M.replyResolvesObjection a r o m → (r, o, m) ∈ (disputatioOf a).replyMappings) ∧
  (∀ a r s m, M.replyQualifiesSedContra a r s m → (r, s, m) ∈ (disputatioOf a).sedContraReplies) ∧
  (∀ a, M.hasSedContra a .sc1) ∧
  -- Non-bijective I.q16.a2: 2 OBJ, 1 SC, 0 RES; DirectResp resolves OBJ_1 and OBJ_2
  (M.hasObjection .I_q16_a2 .obj1 ∧
   M.hasObjection .I_q16_a2 .obj2 ∧
   (∀ r, ¬ M.hasReply .I_q16_a2 r) ∧
   M.directRespondeoResolves .I_q16_a2 .obj1 ∧
   M.directRespondeoResolves .I_q16_a2 .obj2) ∧
  -- Non-bijective I.q17.a1: 3 OBJ, 1 SC, 4 RES; RES_1..RES_3 -> OBJ_1..OBJ_3, RES_4 -> SC_1 (QUALIFIED_SED_CONTRA)
  (M.hasObjection .I_q17_a1 .obj1 ∧
   M.hasObjection .I_q17_a1 .obj2 ∧
   M.hasObjection .I_q17_a1 .obj3 ∧
   M.hasReply .I_q17_a1 .res1 ∧
   M.hasReply .I_q17_a1 .res2 ∧
   M.hasReply .I_q17_a1 .res3 ∧
   M.hasReply .I_q17_a1 .res4 ∧
   M.replyResolvesObjection .I_q17_a1 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q17_a1 .res2 .obj2 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q17_a1 .res3 .obj3 .distinguishedSecundumQuid ∧
   M.replyQualifiesSedContra .I_q17_a1 .res4 .sc1 .qualifiedSedContra) ∧
  -- Non-bijective I.q18.a2: 3 OBJ, 1 SC, 2 RES; RES_1..RES_2 -> OBJ_1..OBJ_2, DirectResp resolves OBJ_3
  (M.hasObjection .I_q18_a2 .obj1 ∧
   M.hasObjection .I_q18_a2 .obj2 ∧
   M.hasObjection .I_q18_a2 .obj3 ∧
   M.hasReply .I_q18_a2 .res1 ∧
   M.hasReply .I_q18_a2 .res2 ∧
   ¬ M.hasReply .I_q18_a2 .res3 ∧
   ¬ M.hasReply .I_q18_a2 .res4 ∧
   M.replyResolvesObjection .I_q18_a2 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q18_a2 .res2 .obj2 .refutedPremise ∧
   M.directRespondeoResolves .I_q18_a2 .obj3) ∧
  -- Bijective reply mappings for the remaining 16 articles
  (M.replyResolvesObjection .I_q15_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q15_a1 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q15_a1 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q15_a2 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q15_a2 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q15_a2 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q15_a2 .res4 .obj4 .refutedPremise ∧
   M.replyResolvesObjection .I_q15_a3 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q15_a3 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q15_a3 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q15_a3 .res4 .obj4 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q16_a1 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a1 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a3 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a3 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a3 .res3 .obj3 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q16_a4 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q16_a4 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a4 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a5 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a5 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a5 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a6 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q16_a6 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a7 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a7 .res2 .obj2 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q16_a7 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a7 .res4 .obj4 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a8 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a8 .res2 .obj2 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q16_a8 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q16_a8 .res4 .obj4 .refutedPremise ∧
   M.replyResolvesObjection .I_q17_a2 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q17_a2 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q17_a2 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q17_a3 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q17_a3 .res2 .obj2 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q17_a4 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q17_a4 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q17_a4 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q18_a1 .res1 .obj1 .refutedPremise ∧
   M.replyResolvesObjection .I_q18_a1 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q18_a1 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q18_a3 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q18_a3 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q18_a3 .res3 .obj3 .refutedPremise ∧
   M.replyResolvesObjection .I_q18_a4 .res1 .obj1 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q18_a4 .res2 .obj2 .refutedPremise ∧
   M.replyResolvesObjection .I_q18_a4 .res3 .obj3 .distinguishedSecundumQuid ∧
   M.replyResolvesObjection .I_q18_a4 .res4 .obj4 .refutedPremise)

/-! ### Per-Question Core Doctrinal Specifications -/

/-- Question 15, Article 1 (`I.q15.a1`): Existence of divine ideas in the divine mind. -/
def Thesis_I_q15_a1 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.ideaeInMenteDivina ∧
  M.mundusNonACasuFactus ∧
  M.ideaEstFormaExemplaris ∧
  M.ideaNonExtraDeumSubsistens ∧
  M.essentiaDeiPrincipiumOperativumAdAlia ∧
  M.ideaInDeoIdemReCumEssentia ∧
  M.essentiaDei.forma = M.deus

/-- Question 15, Article 2 (`I.q15.a2`): Plurality of divine ideas compatible with simplicity. -/
def Thesis_I_q15_a2 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.pluresIdeaeInDeo ∧
  M.ordoUniversiPerSeIntentus ∧
  M.ideaUtQuodIntelligiturNonQuo ∧
  M.respectusIdearumTantumRatione ∧
  M.cognitioIdeaDivina.quodIntelligitur = M.deus ∧
  M.ratioIdeaePrimus ≠ M.ratioIdeaeSecundus ∧
  M.distinctioIdearum.idemRe M.ratioIdeaePrimus M.ratioIdeaeSecundus ∧
  M.distinctioIdearum.differensRatione M.ratioIdeaePrimus M.ratioIdeaeSecundus

/-- Question 15, Article 3 (`I.q15.a3`): Scope of ideas as practical *exemplar* and speculative *ratio*. -/
def Thesis_I_q15_a3 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.officiumIdeae .exemplarPracticum ∧
  M.officiumIdeae .ratioSpeculativa ∧
  M.ideaExemplarOmniumFactorum ∧
  M.ideaRatioOmniumCognitorum ∧
  M.malumNonHabetIdeamPropriam ∧
  M.materiaEtGenusNonHabentIdeamSeparatam ∧
  M.providentiaExtenditurAdSingularia

/-- Core Thomistic theses of Question 15: *De Ideis* (`I.q15.a1`–`I.q15.a3`). -/
def CoreQ15_DeIdeis (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  Thesis_I_q15_a1 M ∧
  Thesis_I_q15_a2 M ∧
  Thesis_I_q15_a3 M

/-- Question 16, Article 1 (`I.q16.a1`): Truth resides primarily in the intellect and secondarily in things. -/
def Thesis_I_q16_a1 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.veritasPrimoInIntellectu ∧
  M.adaequatioIntellectusEtRei ∧
  M.dependentiaReiAbIntellectuDivino = CausalitasModus.perSe ∧
  M.dependentiaReiAbIntellectuHumano = CausalitasModus.perAccidens ∧
  M.esseReiCausatVeritatemIntellectus ∧
  ¬ M.veritasQualificata.simpliciter M.creatura ∧
  M.veritasQualificata.secundumQuid .adIntellectumDivinumPerSe M.creatura ∧
  M.veritasQualificata.secundumQuid .inReSecundario M.creatura

/-- Question 16, Article 2 (`I.q16.a2`): Truth as known resides properly in the intellect composing and dividing. -/
def Thesis_I_q16_a2 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.veritasUtCognitaInComponendoEtDividendo ∧
  M.sensusEtSimplexNonCognoscuntVeritatem ∧
  M.operatioVeritatis.simpliciter .compositioEtDivisio ∧
  ¬ M.operatioVeritatis.simpliciter .simplexApprehensioQuidditatis ∧
  ¬ M.operatioVeritatis.simpliciter .sensusPropriiSensibilis ∧
  M.operatioVeritatis.secundumQuid .inSensuVelSimpliciApprehensione .simplexApprehensioQuidditatis ∧
  M.operatioVeritatis.secundumQuid .inSensuVelSimpliciApprehensione .sensusPropriiSensibilis

/-- Question 16, Article 3 (`I.q16.a3`): Convertibility of *verum* and *ens* as to suppositum. -/
def Thesis_I_q16_a3 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.verumEtEnsConvertunturSupposito ∧
  M.verumAdditRelationemAdIntellectum ∧
  M.nonEnsCognosciturUtEnsRationis ∧
  M.ratioEntis ≠ M.ratioVeri ∧
  M.distinctioTranscendentalium.idemRe M.ratioEntis M.ratioVeri ∧
  M.distinctioTranscendentalium.differensRatione M.ratioEntis M.ratioVeri

/-- Question 16, Article 4 (`I.q16.a4`): Logical priority of *verum* over *bonum* *simpliciter*. -/
def Thesis_I_q16_a4 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.verumPriusBonoRationeSimpliciter ∧
  M.bonumPriusInOrdineAppetibilium ∧
  M.ordoConceptuumEnsVerumBonum ∧
  M.ratioVeri ≠ M.ratioBoni ∧
  M.distinctioTranscendentalium.idemRe M.ratioVeri M.ratioBoni ∧
  M.distinctioTranscendentalium.differensRatione M.ratioVeri M.ratioBoni

/-- Question 16, Article 5 (`I.q16.a5`): God is Truth itself and Sovereign First Truth. -/
def Thesis_I_q16_a5 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.deusEstIpsaVeritas ∧
  M.esseDeiEstIpseActusIntelligendi ∧
  M.intellectusDivinusSineCompositioneIudicat ∧
  M.esseDei.actus = M.deus ∧
  M.veritasQualificata.simpliciter M.deus

/-- Question 16, Article 6 (`I.q16.a6`): Analogical unity of First Truth vs. multiplicity of created truths. -/
def Thesis_I_q16_a6 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.analogiaVeritatis = AnalogiaEntis.analogiaAttributionis ∧
  M.veritasInIntellectibusCreatisMultiplex ∧
  M.veritasInRebusUnaPrimaVeritate

/-- Question 16, Article 7 (`I.q16.a7`): Eternity of divine truth vs. temporality of created truth. -/
def Thesis_I_q16_a7 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.solaVeritasIntellectusDiviniAeterna ∧
  M.veritasIntellectusCreatiNonAeterna ∧
  M.universaliaNonAeternaNisiInIntellectu

/-- Question 16, Article 8 (`I.q16.a8`): Immutability of divine truth vs. mutability of human truth. -/
def Thesis_I_q16_a8 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.veritasDivinaOmninoImmutabilis ∧
  M.veritasIntellectusNostriMutabilis ∧
  M.veritasEnuntiationisMutaturMutataRe

/-- Core Thomistic theses of Question 16: *De Veritate* (`I.q16.a1`–`I.q16.a8`). -/
def CoreQ16_DeVeritate (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  Thesis_I_q16_a1 M ∧
  Thesis_I_q16_a2 M ∧
  Thesis_I_q16_a3 M ∧
  Thesis_I_q16_a4 M ∧
  Thesis_I_q16_a5 M ∧
  Thesis_I_q16_a6 M ∧
  Thesis_I_q16_a7 M ∧
  Thesis_I_q16_a8 M

/-- Question 17, Article 1 (`I.q17.a1`): Falsity in things (*secundum quid* vs. *simpliciter*). -/
def Thesis_I_q17_a1 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.resNaturalisDependentiaPerSe = CausalitasModus.perSe ∧
  ¬ M.resNaturalisFalsaSimpliciter ∧
  ¬ M.falsitasQualificata.simpliciter M.creatura ∧
  M.falsitasInRebusSecundumQuidAdNos ∧
  M.falsitasQualificata.secundumQuid .adIntellectumHumanumPerAccidens M.creatura ∧
  M.falsitasQualificata.secundumQuid .inArteVelPeccato M.creatura

/-- Question 17, Article 2 (`I.q17.a2`): Falsity in the senses (*per accidens* only, never as known). -/
def Thesis_I_q17_a2 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  ¬ M.falsitasInSensuCircaPropriumPerSe ∧
  M.falsitasInSensuPerAccidens ∧
  M.falsitasInSensuNonUtCognita

/-- Question 17, Article 3 (`I.q17.a3`): Falsity in the intellect (infallibility *per se* about *quod quid est*). -/
def Thesis_I_q17_a3 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.intellectusCircaQuidditatemPerSeInfallibilis ∧
  M.falsitasIntellectusInCompositione ∧
  M.quidditasRei.definitio = M.creatura

/-- Question 17, Article 4 (`I.q17.a4`): True and false are opposed as contraries. -/
def Thesis_I_q17_a4 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.verumEtFalsumOpponunturUtContraria ∧
  M.falsitasAliquidPonitEtSubiectumDeterminat ∧
  M.omneFalsumFundaturInAliquoVero

/-- Core Thomistic theses of Question 17: *De Falsitate* (`I.q17.a1`–`I.q17.a4`). -/
def CoreQ17_DeFalsitate (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  Thesis_I_q17_a1 M ∧
  Thesis_I_q17_a2 M ∧
  Thesis_I_q17_a3 M ∧
  Thesis_I_q17_a4 M

/-- Question 18, Article 1 (`I.q18.a1`): Self-movement defines life, excluding inanimate natural bodies. -/
def Thesis_I_q18_a1 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.vivereEstSeipsumMovereAdOperationem ∧
  M.motusLargoModoIncludeImmanentem ∧
  M.corporaInanimataNonVivuntProprie

/-- Question 18, Article 2 (`I.q18.a2`): Life is primarily substantial being (*vivere viventibus est esse*). -/
def Thesis_I_q18_a2 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.vivereViventibusEstEsse ∧
  M.viverePraedicatumSubstantialeNonAccidentale ∧
  M.vitaImproprieProOperationeVitali ∧
  M.suppositumEntis.subiectum = M.creatura

/-- Question 18, Article 3 (`I.q18.a3`): Life belongs in the highest degree properly to God. -/
def Thesis_I_q18_a3 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.vitaMaximeProprieInDeo ∧
  M.intelligereDeiEstActusPerfecti ∧
  M.vitaDeiAeternaEtSinePrincipio ∧
  M.naturaDei.principium = M.deus ∧
  (∀ g : GradusVitae, M.gradusVitaeActus g)

/-- Question 18, Article 4 (`I.q18.a4`): All things understood by God are the divine life itself. -/
def Thesis_I_q18_a4 (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  M.inDeoIdemIntelligereIntellectusEtIntellectum ∧
  M.omniaInDeoUtIntellectaSuntVitaDivina ∧
  M.malaNonSuntVitaInDeo ∧
  M.resMaterialesVeriusEsseSimpliciterInDeo ∧
  M.cognitioVitaDivina.quodIntelligitur = M.deus

/-- Core Thomistic theses of Question 18: *De Vita Dei* (`I.q18.a1`–`I.q18.a4`). -/
def CoreQ18_DeVitaDei (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  Thesis_I_q18_a1 M ∧
  Thesis_I_q18_a2 M ∧
  Thesis_I_q18_a3 M ∧
  Thesis_I_q18_a4 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q15_Q18_DeDeoUno`.
Conjoins active `ImplicitPremises` (`IP-0151`..`IP-0155`), packet-faithful many-to-many
*Disputatio* soundness (including non-bijective `I.q16.a2`, `I.q17.a1`, `I.q18.a2`), and
all core Thomistic theses of ST I, qq. 15–18.
-/
def RespondeoBody (M : I_Q15_Q18_DeDeoUnoState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ15_DeIdeis M ∧
  CoreQ16_DeVeritate M ∧
  CoreQ17_DeFalsitate M ∧
  CoreQ18_DeVitaDei M

/-! ## Per-Article Proved Theorems (19 Articles) -/

/--
@provenance st_id="I.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Idea", "Exemplar", "Ratio", "Essentia", "ActusPurus", "PerSe"]
@english_summary "Ideas exist in the divine mind because the world is produced not by chance but by God acting through His intellect; an idea in God is identical in reality with His essence as operative principle of creatures, not subsisting outside God."
-/
theorem thm_I_q15_a1 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ideaeInMenteDivina ∧
    M.mundusNonACasuFactus ∧
    M.ideaEstFormaExemplaris ∧
    M.ideaNonExtraDeumSubsistens ∧
    M.essentiaDeiPrincipiumOperativumAdAlia ∧
    M.ideaInDeoIdemReCumEssentia ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    M.replyResolvesObjection .I_q15_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q15_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q15_a1 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, hQ15, _, _, _⟩ := hB
  rcases hQ15.1 with ⟨hGradus, hIdeae, hNonCasu, hForma, hNonExtra, hPrinc, hIdemRe, _⟩
  have hSimp := actusPurus_excludit_compositionem M.ontologia M.deus hGradus
  rcases hDisp.2.2.2.2.2.2.2 with ⟨hR1, hR2, hR3, _⟩
  exact ⟨hIdeae, hNonCasu, hForma, hNonExtra, hPrinc, hIdemRe, hSimp.1, hSimp.2.1, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q15.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Idea", "Ratio", "QuodIntelligitur", "QuoIntelligitur", "IdemRe", "DifferensRatione", "ActusPurus"]
@english_summary "Divine ideas are many because God directly intends the order of the universe; plurality of ideas as quodIntelligitur (distinct rationes understood by God) preserves ActusPurus simplicity without real multiplicity, mediated by IP-0151."
-/
theorem thm_I_q15_a2 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.pluresIdeaeInDeo ∧
    M.ordoUniversiPerSeIntentus ∧
    M.ideaUtQuodIntelligiturNonQuo ∧
    M.respectusIdearumTantumRatione ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    M.distinctioIdearum.idemRe M.ratioIdeaePrimus M.ratioIdeaeSecundus ∧
    M.distinctioIdearum.differensRatione M.ratioIdeaePrimus M.ratioIdeaeSecundus ∧
    M.replyResolvesObjection .I_q15_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q15_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q15_a2 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q15_a2 .res4 .obj4 .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ15, _, _, _⟩ := hB
  rcases hQ15.1 with ⟨hGradus, _⟩
  rcases hQ15.2.1 with ⟨hPlures, hOrdo, hQuod, hResp, _, _, hIdem, hDiff⟩
  have hBridge :=
    M.ip.bridge_IP_0151_distinctio_idearum hIP.1 M.distinctioIdearum M.ontologia
      M.deus M.ratioIdeaePrimus M.ratioIdeaeSecundus hGradus hIdem hDiff
  rcases hDisp.2.2.2.2.2.2.2 with ⟨_, _, _, hR1, hR2, hR3, hR4, _⟩
  exact ⟨hPlures, hOrdo, hQuod, hResp, hBridge.1, hBridge.2.1, hBridge.2.2, hDiff,
    hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q15.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Idea", "Exemplar", "Ratio", "Essentia"]
@english_summary "Divine ideas have a twofold office: as practical exemplar they extend to all created things (including singulars under providence, excluding separate ideas for prime matter or genus), and as speculative ratio they extend to all things known by God, while evil is known only through the ratio of good."
-/
theorem thm_I_q15_a3 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.officiumIdeae .exemplarPracticum ∧
    M.officiumIdeae .ratioSpeculativa ∧
    M.ideaExemplarOmniumFactorum ∧
    M.ideaRatioOmniumCognitorum ∧
    M.malumNonHabetIdeamPropriam ∧
    M.materiaEtGenusNonHabentIdeamSeparatam ∧
    M.providentiaExtenditurAdSingularia ∧
    M.replyResolvesObjection .I_q15_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q15_a3 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q15_a3 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q15_a3 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, hQ15, _, _, _⟩ := hB
  rcases hQ15.2.2 with ⟨hEx, hRat, hFact, hCogn, hMal, hMat, hProv⟩
  rcases hDisp.2.2.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, hR1, hR2, hR3, hR4, _⟩
  exact ⟨hEx, hRat, hFact, hCogn, hMal, hMat, hProv, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Verum", "Intellectus", "Adaequatio", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "Truth (adaequatio intellectus et rei) resides primarily in the intellect and secondarily in things insofar as they depend per se on the divine intellect (only per accidens on the human intellect), mediated by IP-0152."
-/
theorem thm_I_q16_a1 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.veritasPrimoInIntellectu ∧
    M.adaequatioIntellectusEtRei ∧
    M.dependentiaReiAbIntellectuDivino = CausalitasModus.perSe ∧
    M.dependentiaReiAbIntellectuHumano = CausalitasModus.perAccidens ∧
    M.esseReiCausatVeritatemIntellectus ∧
    ¬ M.veritasQualificata.simpliciter M.creatura ∧
    M.veritasQualificata.secundumQuid .inReSecundario M.creatura ∧
    M.replyResolvesObjection .I_q16_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q16_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q16_a1 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ16, _, _⟩ := hB
  rcases hQ16.1 with ⟨hPrimo, hAdaeq, hDiv, hHum, hEsse, hNonSimp, hSecDiv, hSecRe⟩
  let cm : CognitioMedium M.U Ratio := ⟨M.creatura, M.ratioVeri⟩
  have hDist :=
    M.ip.bridge_IP_0152_veritas_in_intellectu hIP.2.1 M.veritasQualificata cm
      .inReSecundario hNonSimp hSecRe
  rcases hDisp.2.2.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hPrimo, hAdaeq, hDiv, hHum, hEsse, hDist.1, hDist.2, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q16.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Verum", "Intellectus", "Simpliciter", "SecundumQuid", "Quidditas"]
@english_summary "Truth as known resides properly in the intellect composing and dividing (non-bijective Disputatio: 0 standalone replies, Respondeo directly resolving OBJ_1 and OBJ_2), not in the senses or simple apprehension of quiddity."
-/
theorem thm_I_q16_a2 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.veritasUtCognitaInComponendoEtDividendo ∧
    M.sensusEtSimplexNonCognoscuntVeritatem ∧
    M.operatioVeritatis.simpliciter .compositioEtDivisio ∧
    ¬ M.operatioVeritatis.simpliciter .simplexApprehensioQuidditatis ∧
    ¬ M.operatioVeritatis.simpliciter .sensusPropriiSensibilis ∧
    M.operatioVeritatis.secundumQuid .inSensuVelSimpliciApprehensione .sensusPropriiSensibilis ∧
    (∀ r, ¬ M.hasReply .I_q16_a2 r) ∧
    M.directRespondeoResolves .I_q16_a2 .obj1 ∧
    M.directRespondeoResolves .I_q16_a2 .obj2 := by
  obtain ⟨_, hDisp, _, hQ16, _, _⟩ := hB
  rcases hQ16.2.1 with ⟨hComp, hNonCog, hSimpComp, hNotQuid, hNotSens, _, hSecSens⟩
  rcases hDisp.2.2.2.2.1 with ⟨_, _, hNoRep, hD1, hD2⟩
  exact ⟨hComp, hNonCog, hSimpComp, hNotQuid, hNotSens, hSecSens, hNoRep, hD1, hD2⟩

/--
@provenance st_id="I.q16.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Verum", "Ens", "IdemRe", "DifferensRatione", "Ratio"]
@english_summary "The true and being are convertible as to suppositum because everything is knowable insofar as it has esse, while differing conceptually (differensRatione) because true adds relation to intellect; not-being is true only as ens rationis."
-/
theorem thm_I_q16_a3 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.verumEtEnsConvertunturSupposito ∧
    M.verumAdditRelationemAdIntellectum ∧
    M.nonEnsCognosciturUtEnsRationis ∧
    M.distinctioTranscendentalium.idemRe M.ratioEntis M.ratioVeri ∧
    M.distinctioTranscendentalium.differensRatione M.ratioEntis M.ratioVeri ∧
    M.replyResolvesObjection .I_q16_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q16_a3 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q16_a3 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, hQ16, _, _⟩ := hB
  rcases hQ16.2.2.1 with ⟨hConv, hAdd, hNonEns, _, hIdem, hDiff⟩
  rcases hDisp.2.2.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hConv, hAdd, hNonEns, hIdem, hDiff, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q16.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Verum", "Ens", "Simpliciter", "SecundumQuid", "Ratio", "IdemRe", "DifferensRatione"]
@english_summary "Speaking simpliciter, the true is logically prior to the good because it regards being immediately and knowledge precedes appetite (ens, verum, bonum), even though the good is prior in the order of desirable things."
-/
theorem thm_I_q16_a4 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.verumPriusBonoRationeSimpliciter ∧
    M.bonumPriusInOrdineAppetibilium ∧
    M.ordoConceptuumEnsVerumBonum ∧
    M.distinctioTranscendentalium.idemRe M.ratioVeri M.ratioBoni ∧
    M.distinctioTranscendentalium.differensRatione M.ratioVeri M.ratioBoni ∧
    M.replyResolvesObjection .I_q16_a4 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q16_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q16_a4 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ16, _, _⟩ := hB
  rcases hQ16.2.2.2.1 with ⟨hPrius, hBon, hOrdo, _, hIdem, hDiff⟩
  rcases hDisp.2.2.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hPrius, hBon, hOrdo, hIdem, hDiff, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q16.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Verum", "Esse", "Intellectus", "ActusPurus", "AnalogiaEntis"]
@english_summary "God is not only true but is Truth itself (the sovereign first truth), because His esse is His very act of understanding without composition, measuring and causing all other being and intellect, mediated by IP-0153."
-/
theorem thm_I_q16_a5 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.deusEstIpsaVeritas ∧
    M.esseDeiEstIpseActusIntelligendi ∧
    M.intellectusDivinusSineCompositioneIudicat ∧
    M.esseDei.actus = M.deus ∧
    M.veritasQualificata.simpliciter M.deus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    M.replyResolvesObjection .I_q16_a5 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q16_a5 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q16_a5 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ15, hQ16, _, _⟩ := hB
  rcases hQ16.2.2.2.2.1 with ⟨hIpsa, hActus, hSine, hEsse, hSimpVer⟩
  have hAnal := hQ16.2.2.2.2.2.1.1
  have hPrim :=
    M.ip.bridge_IP_0153_prima_veritas hIP.2.2.1 M.ontologia M.deus M.analogiaVeritatis
      hQ15.1.1 hAnal
  rcases hDisp.2.2.2.2.2.2.2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hIpsa, hActus, hSine, hEsse, hSimpVer, hPrim.1, hPrim.2.1, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q16.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Verum", "AnalogiaEntis", "Intellectus", "Simpliciter", "SecundumQuid"]
@english_summary "Truth is predicated analogically (analogiaAttributionis): as in created intellects there are many created truths, whereas as in things conformed to the divine intellect all things are true by the one First Truth."
-/
theorem thm_I_q16_a6 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.analogiaVeritatis = AnalogiaEntis.analogiaAttributionis ∧
    M.veritasInIntellectibusCreatisMultiplex ∧
    M.veritasInRebusUnaPrimaVeritate ∧
    M.replyResolvesObjection .I_q16_a6 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q16_a6 .res2 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ16, _, _⟩ := hB
  rcases hQ16.2.2.2.2.2.1 with ⟨hAnal, hMult, hUna⟩
  rcases hDisp.2.2.2.2.2.2.2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, _⟩
  exact ⟨hAnal, hMult, hUna, hR1, hR2⟩

/--
@provenance st_id="I.q16.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Verum", "Intellectus", "Essentia", "ActusPurus"]
@english_summary "Only the truth of the divine intellect is eternal, because only God's intellect is eternal; created truths, human enunciations, and universals abstracting from here and now are not eternal in themselves."
-/
theorem thm_I_q16_a7 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.solaVeritasIntellectusDiviniAeterna ∧
    M.veritasIntellectusCreatiNonAeterna ∧
    M.universaliaNonAeternaNisiInIntellectu ∧
    M.replyResolvesObjection .I_q16_a7 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q16_a7 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q16_a7 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q16_a7 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ16, _, _⟩ := hB
  rcases hQ16.2.2.2.2.2.2.1 with ⟨hSola, hCreat, hUniv⟩
  rcases hDisp.2.2.2.2.2.2.2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, _⟩
  exact ⟨hSola, hCreat, hUniv, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q16.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Verum", "Intellectus", "PerSe", "PerAccidens"]
@english_summary "Divine truth is altogether immutable because nothing escapes God's intellect and no alternation of opinion can occur in it; human truth and propositional signification are mutable as either intellect or thing changes."
-/
theorem thm_I_q16_a8 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.veritasDivinaOmninoImmutabilis ∧
    M.veritasIntellectusNostriMutabilis ∧
    M.veritasEnuntiationisMutaturMutataRe ∧
    M.replyResolvesObjection .I_q16_a8 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q16_a8 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q16_a8 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q16_a8 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ16, _, _⟩ := hB
  rcases hQ16.2.2.2.2.2.2.2 with ⟨hImm, hMut, hEnunt⟩
  rcases hDisp.2.2.2.2.2.2.2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, _⟩
  exact ⟨hImm, hMut, hEnunt, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Intellectus"]
@english_summary "Falsity does not exist simpliciter in natural things with respect to the divine intellect on which they depend per se (IP-0154), though things are called false secundum quid toward our intellect; non-bijective Disputatio includes RES_4 qualifying SC_1."
-/
theorem thm_I_q17_a1 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.resNaturalisFalsaSimpliciter ∧
    ¬ M.falsitasQualificata.simpliciter M.creatura ∧
    M.falsitasInRebusSecundumQuidAdNos ∧
    M.falsitasQualificata.secundumQuid .adIntellectumHumanumPerAccidens M.creatura ∧
    M.falsitasQualificata.secundumQuid .inArteVelPeccato M.creatura ∧
    M.replyResolvesObjection .I_q17_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q17_a1 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q17_a1 .res3 .obj3 .distinguishedSecundumQuid ∧
    M.replyQualifiesSedContra .I_q17_a1 .res4 .sc1 .qualifiedSedContra := by
  obtain ⟨hIP, hDisp, _, _, hQ17, _⟩ := hB
  rcases hQ17.1 with ⟨hMode, hNotSimp, hNotQualSimp, hSecNos, hQualHum, hQualArt⟩
  have hNonFals :=
    M.ip.bridge_IP_0154_perSe_dependentia hIP.2.2.2.1 M.resNaturalisDependentiaPerSe
      M.resNaturalisFalsaSimpliciter hMode hNotSimp
  rcases hDisp.2.2.2.2.2.1 with ⟨_, _, _, _, _, _, _, hR1, hR2, hR3, hR4⟩
  exact ⟨hNonFals, hNotQualSimp, hSecNos, hQualHum, hQualArt, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q17.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Sense is per se infallible regarding its proper sensible object (failing only per accidens from organ indisposition), may err per accidens on common or accidental sensibles, and never contains falsity as known."
-/
theorem thm_I_q17_a2 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.falsitasInSensuCircaPropriumPerSe ∧
    M.falsitasInSensuPerAccidens ∧
    M.falsitasInSensuNonUtCognita ∧
    M.replyResolvesObjection .I_q17_a2 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q17_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q17_a2 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ17, _⟩ := hB
  rcases hQ17.2.1 with ⟨hProp, hAcc, hNonCog⟩
  rcases hDisp.2.2.2.2.2.2.2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hProp, hAcc, hNonCog, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q17.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "Quidditas", "PerSe", "PerAccidens"]
@english_summary "The intellect is per se infallible regarding simple quiddities and first principles; falsity enters the intellect properly in composition and division (and accidentally in definition only when composition is mixed in)."
-/
theorem thm_I_q17_a3 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.intellectusCircaQuidditatemPerSeInfallibilis ∧
    M.falsitasIntellectusInCompositione ∧
    M.quidditasRei.definitio = M.creatura ∧
    M.replyResolvesObjection .I_q17_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q17_a3 .res2 .obj2 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, hQ17, _⟩ := hB
  rcases hQ17.2.2.1 with ⟨hInf, hComp, hQuid⟩
  rcases hDisp.2.2.2.2.2.2.2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, _⟩
  exact ⟨hInf, hComp, hQuid, hR1, hR2⟩

/--
@provenance st_id="I.q17.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Verum", "Ens", "Intellectus"]
@english_summary "True and false are opposed as contraries rather than bare negation or privation, because falsity positively asserts what is not and determines its subject, while remaining grounded in some true being."
-/
theorem thm_I_q17_a4 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.verumEtFalsumOpponunturUtContraria ∧
    M.falsitasAliquidPonitEtSubiectumDeterminat ∧
    M.omneFalsumFundaturInAliquoVero ∧
    M.replyResolvesObjection .I_q17_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q17_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q17_a4 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ17, _⟩ := hB
  rcases hQ17.2.2.2 with ⟨hContr, hPonit, hFund⟩
  rcases hDisp.2.2.2.2.2.2.2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hContr, hPonit, hFund, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q18.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Natura", "Virtus", "PerSe"]
@english_summary "To live belongs properly only to things that move or determine themselves to movement or immanent operation; inanimate natural bodies moved extrinsically do not live properly, only by similitude."
-/
theorem thm_I_q18_a1 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.vivereEstSeipsumMovereAdOperationem ∧
    M.motusLargoModoIncludeImmanentem ∧
    M.corporaInanimataNonVivuntProprie ∧
    M.replyResolvesObjection .I_q18_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q18_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q18_a1 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ18⟩ := hB
  rcases hQ18.1 with ⟨hMov, hLargo, hInan⟩
  rcases hDisp.2.2.2.2.2.2.2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hMov, hLargo, hInan, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q18.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Suppositum", "Motus", "Accidens"]
@english_summary "Life is not primarily an operation or accident, but the substantial being of a living nature (vivere viventibus est esse), with non-bijective Disputatio (2 standalone replies resolving OBJ_1 and OBJ_2, and direct Respondeo resolution of OBJ_3)."
-/
theorem thm_I_q18_a2 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.vivereViventibusEstEsse ∧
    M.viverePraedicatumSubstantialeNonAccidentale ∧
    M.vitaImproprieProOperationeVitali ∧
    M.suppositumEntis.subiectum = M.creatura ∧
    M.replyResolvesObjection .I_q18_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q18_a2 .res2 .obj2 .refutedPremise ∧
    ¬ M.hasReply .I_q18_a2 .res3 ∧
    M.directRespondeoResolves .I_q18_a2 .obj3 := by
  obtain ⟨_, hDisp, _, _, _, hQ18⟩ := hB
  rcases hQ18.2.1 with ⟨hEsse, hSubst, hImpr, hSupp⟩
  rcases hDisp.2.2.2.2.2.2.1 with ⟨_, _, _, _, _, hNoR3, _, hR1, hR2, hD3⟩
  exact ⟨hEsse, hSubst, hImpr, hSupp, hR1, hR2, hNoR3, hD3⟩

/--
@provenance st_id="I.q18.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Intellectus", "UltimusFinis", "Motus", "Esse", "ActusPurus"]
@english_summary "Life belongs most properly to God across the fourfold gradation of self-operation (vegetative, sensitive, rational, divine), since God's act of understanding is His very nature, actus perfecti, and eternal life without extrinsic determination."
-/
theorem thm_I_q18_a3 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.vitaMaximeProprieInDeo ∧
    M.intelligereDeiEstActusPerfecti ∧
    M.vitaDeiAeternaEtSinePrincipio ∧
    M.naturaDei.principium = M.deus ∧
    (∀ g : GradusVitae, M.gradusVitaeActus g) ∧
    M.replyResolvesObjection .I_q18_a3 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q18_a3 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q18_a3 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ18⟩ := hB
  rcases hQ18.2.2.1 with ⟨hMax, hActPerf, hAet, hNat, hGrad⟩
  rcases hDisp.2.2.2.2.2.2.2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hMax, hActPerf, hAet, hNat, hGrad, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q18.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "QuodIntelligitur", "Essentia", "Esse", "ActusPurus"]
@english_summary "All things made by God are the divine life itself insofar as they exist in God as quodIntelligitur (identical with His ActusPurus essence and understanding, mediated by IP-0155), excluding evil which has no proper idea in God."
-/
theorem thm_I_q18_a4 (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.inDeoIdemIntelligereIntellectusEtIntellectum ∧
    M.omniaInDeoUtIntellectaSuntVitaDivina ∧
    M.malaNonSuntVitaInDeo ∧
    M.resMaterialesVeriusEsseSimpliciterInDeo ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    M.replyResolvesObjection .I_q18_a4 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q18_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q18_a4 .res3 .obj3 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q18_a4 .res4 .obj4 .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ15, _, _, hQ18⟩ := hB
  rcases hQ18.2.2.2 with ⟨hIdem, hOmnia, hMala, hVerius, hQuod⟩
  have hVita :=
    M.ip.bridge_IP_0155_vita_divina hIP.2.2.2.2 M.ontologia M.deus M.cognitioVitaDivina
      hQ15.1.1 hQuod
  rcases hDisp.2.2.2.2.2.2.2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4⟩
  exact ⟨hIdem, hOmnia, hMala, hVerius, hVita.1, hVita.2.1, hR1, hR2, hR3, hR4⟩

/-- Universal disputatio coverage theorem derived from `RespondeoBody`. -/
theorem cluster_disputatio_coverage
    (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M)
    (a : ArticulusCluster) (o : ObjectionTag) (hO : M.hasObjection a o) :
    (∃ r m, M.hasReply a r ∧ M.replyResolvesObjection a r o m) ∨
    M.directRespondeoResolves a o :=
  hB.2.1.1 a o hO

/-! ## Non-Vacuity, Implicit-Premise Coupling, and Consistency Certification -/

/-- `RespondeoBody` actively requires all five isolated bridge premises (`IP-0151`..`IP-0155`). -/
theorem respondeoBody_requires_implicitPremises (M : I_Q15_Q18_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ip.ip_0151_exemplarismus_et_pluralitas_idearum ∧
    M.ip.ip_0152_adaequatio_et_iudicium_compositivum ∧
    M.ip.ip_0153_convertibilitas_veri_et_analogia_primae_veritatis ∧
    M.ip.ip_0154_contrarietas_falsi_et_infallibilitas_per_se ∧
    M.ip.ip_0155_gradus_vitae_et_vivere_intelligere :=
  hB.1

/-- Suspending `ImplicitPremises` (`suspendedIP`) strictly refutes `RespondeoBody`, proving non-vacuity. -/
theorem suspendedIP_refutes_respondeoBody (M : I_Q15_Q18_DeDeoUnoState) (hSusp : M.ip = suspendedIP) :
    ¬ RespondeoBody M := by
  intro hB
  have h151 : M.ip.ip_0151_exemplarismus_et_pluralitas_idearum := hB.1.1
  rw [hSusp] at h151
  exact h151

/-- Minimal two-entity domain distinguishing God (`actusPurusDeus`) from a creature. -/
private inductive TwoEntity where
  | deusW
  | creaturaW
  deriving DecidableEq, Repr

/-- Minimal constructive witness certifying that `RespondeoBody` is mutually consistent and non-vacuously satisfiable. -/
theorem respondeoBody_consistent : ∃ M : I_Q15_Q18_DeDeoUnoState, RespondeoBody M := by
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
    necessariumAbsolute := fun p => p
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  let M : I_Q15_Q18_DeDeoUnoState := {
    ip := defaultIP
    U := TwoEntity
    ontologia := ont
    ordoModalis := ordM
    deus := .deusW
    creatura := .creaturaW
    essentiaDei := ⟨.deusW⟩
    esseDei := ⟨.deusW⟩
    naturaDei := ⟨.deusW⟩
    quidditasRei := ⟨.creaturaW⟩
    suppositumEntis := ⟨.creaturaW⟩
    distinctioIdearum := ⟨fun _ _ => True, fun r1 r2 => r1 ≠ r2⟩
    distinctioTranscendentalium := ⟨fun _ _ => True, fun r1 r2 => r1 ≠ r2⟩
    ratioIdeaePrimus := ⟨"idea_creaturae_1"⟩
    ratioIdeaeSecundus := ⟨"idea_creaturae_2"⟩
    ratioEntis := ⟨"ens"⟩
    ratioVeri := ⟨"verum"⟩
    ratioBoni := ⟨"bonum"⟩
    cognitioIdeaDivina := ⟨.deusW, ⟨"essentia_divina"⟩⟩
    cognitioVitaDivina := ⟨.deusW, ⟨"essentia_divina"⟩⟩
    hasObjection := fun a o =>
      match a, o with
      | .I_q16_a2, .obj1 => True
      | .I_q16_a2, .obj2 => True
      | .I_q17_a1, .obj1 => True
      | .I_q17_a1, .obj2 => True
      | .I_q17_a1, .obj3 => True
      | .I_q18_a2, .obj1 => True
      | .I_q18_a2, .obj2 => True
      | .I_q18_a2, .obj3 => True
      | _, _ => False
    hasSedContra := fun _ _ => True
    hasReply := fun a r =>
      match a, r with
      | .I_q16_a2, _ => False
      | .I_q18_a2, .res3 => False
      | .I_q18_a2, .res4 => False
      | _, _ => True
    replyResolvesObjection := fun a r o m => (r, o, m) ∈ (disputatioOf a).replyMappings
    replyQualifiesSedContra := fun a r s m => (r, s, m) ∈ (disputatioOf a).sedContraReplies
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    ideaeInMenteDivina := True
    mundusNonACasuFactus := True
    ideaEstFormaExemplaris := True
    ideaNonExtraDeumSubsistens := True
    essentiaDeiPrincipiumOperativumAdAlia := True
    ideaInDeoIdemReCumEssentia := True
    pluresIdeaeInDeo := True
    ordoUniversiPerSeIntentus := True
    ideaUtQuodIntelligiturNonQuo := True
    respectusIdearumTantumRatione := True
    officiumIdeae := fun _ => True
    ideaExemplarOmniumFactorum := True
    ideaRatioOmniumCognitorum := True
    malumNonHabetIdeamPropriam := True
    materiaEtGenusNonHabentIdeamSeparatam := True
    providentiaExtenditurAdSingularia := True
    veritasPrimoInIntellectu := True
    veritasQualificata := ⟨fun x => x = .deusW, fun _ _ => True⟩
    adaequatioIntellectusEtRei := True
    dependentiaReiAbIntellectuDivino := .perSe
    dependentiaReiAbIntellectuHumano := .perAccidens
    esseReiCausatVeritatemIntellectus := True
    veritasUtCognitaInComponendoEtDividendo := True
    operatioVeritatis := ⟨fun
      | .compositioEtDivisio => True
      | _ => False,
      fun _ _ => True⟩
    sensusEtSimplexNonCognoscuntVeritatem := True
    verumEtEnsConvertunturSupposito := True
    verumAdditRelationemAdIntellectum := True
    nonEnsCognosciturUtEnsRationis := True
    verumPriusBonoRationeSimpliciter := True
    bonumPriusInOrdineAppetibilium := True
    ordoConceptuumEnsVerumBonum := True
    deusEstIpsaVeritas := True
    esseDeiEstIpseActusIntelligendi := True
    intellectusDivinusSineCompositioneIudicat := True
    analogiaVeritatis := .analogiaAttributionis
    veritasInIntellectibusCreatisMultiplex := True
    veritasInRebusUnaPrimaVeritate := True
    solaVeritasIntellectusDiviniAeterna := True
    veritasIntellectusCreatiNonAeterna := True
    universaliaNonAeternaNisiInIntellectu := True
    veritasDivinaOmninoImmutabilis := True
    veritasIntellectusNostriMutabilis := True
    veritasEnuntiationisMutaturMutataRe := True
    falsitasQualificata := ⟨fun _ => False, fun _ _ => True⟩
    resNaturalisFalsaSimpliciter := False
    resNaturalisDependentiaPerSe := .perSe
    falsitasInRebusSecundumQuidAdNos := True
    falsitasInSensuCircaPropriumPerSe := False
    falsitasInSensuPerAccidens := True
    falsitasInSensuNonUtCognita := True
    intellectusCircaQuidditatemPerSeInfallibilis := True
    falsitasIntellectusInCompositione := True
    verumEtFalsumOpponunturUtContraria := True
    falsitasAliquidPonitEtSubiectumDeterminat := True
    omneFalsumFundaturInAliquoVero := True
    vivereEstSeipsumMovereAdOperationem := True
    motusLargoModoIncludeImmanentem := True
    corporaInanimataNonVivuntProprie := True
    vivereViventibusEstEsse := True
    viverePraedicatumSubstantialeNonAccidentale := True
    vitaImproprieProOperationeVitali := True
    vitaMaximeProprieInDeo := True
    gradusVitaeActus := fun _ => True
    intelligereDeiEstActusPerfecti := True
    vitaDeiAeternaEtSinePrincipio := True
    inDeoIdemIntelligereIntellectusEtIntellectum := True
    omniaInDeoUtIntellectaSuntVitaDivina := True
    malaNonSuntVitaInDeo := True
    resMaterialesVeriusEsseSimpliciterInDeo := True
  }
  refine ⟨M, defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [M, disputatioOf] at hO ⊢
    · intro _ _ _ _ h; exact h
    · intro _ _ _ _ h; exact h
    · intro _; exact trivial
    · exact ⟨trivial, trivial, fun _ h => h, by decide, by decide⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial,
        by decide, by decide, by decide, by decide⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial, id, id,
        by decide, by decide, by decide⟩
    · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_⟩ <;> decide
  · -- CoreQ15_DeIdeis
    exact ⟨⟨rfl, trivial, trivial, trivial, trivial, trivial, trivial, rfl⟩,
      ⟨trivial, trivial, trivial, trivial, rfl, by decide, trivial, by decide⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩⟩
  · -- CoreQ16_DeVeritate
    refine ⟨⟨trivial, trivial, rfl, rfl, trivial, by decide, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, id, id, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, by decide, trivial, by decide⟩,
      ⟨trivial, trivial, trivial, by decide, trivial, by decide⟩,
      ⟨trivial, trivial, trivial, rfl, rfl⟩,
      ⟨rfl, trivial, trivial⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial⟩⟩
  · -- CoreQ17_DeFalsitate
    exact ⟨⟨rfl, id, id, trivial, trivial, trivial⟩,
      ⟨id, trivial, trivial⟩,
      ⟨trivial, trivial, rfl⟩,
      ⟨trivial, trivial, trivial⟩⟩
  · -- CoreQ18_DeVitaDei
    exact ⟨⟨trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, rfl⟩,
      ⟨trivial, trivial, trivial, rfl, fun _ => trivial⟩,
      ⟨trivial, trivial, trivial, trivial, rfl⟩⟩

end FormalSumma.Adjudicated.I_Q15_Q18_DeDeoUno
