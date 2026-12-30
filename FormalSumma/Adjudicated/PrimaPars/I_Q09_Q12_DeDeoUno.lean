import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q09_Q12_DeDeoUno

/-!
@provenance st_id="I.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Essentia", "ActusPurus", "Motus", "Accidens", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "PerAccidens", "Natura", "Substantia", "IpsumEsseSubsistens", "EssentiaDivina", "Virtus", "Gratia", "Beatitudo", "QuoadSe", "QuoadNos", "IdemRe", "DifferensRatione", "QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Adjudicated formalization of Summa Theologiae Prima Pars, Questions 9-12 (25 articles): Divine Immutability (q. 9), Divine Eternity vs. Aeviternity and Time (q. 10), Divine Unity and Transcendental Oneness (q. 11), and How God Is Known by Us (q. 12). Imports Kernel interfaces and ImplicitPremisesI_Q09_Q12_DeDeoUno (IP-0091..IP-0095) with explicit non-bijective Disputatio soundness for I.q12.a6 and zero dependence on 13th-century PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.I_Q09_Q12_DeDeoUno

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q09_Q12_DeDeoUno

/-! ## Auxiliary Structural & *Disputatio* Types -/

/-- Canonical identifiers for all 25 articles in cluster `I_Q09_Q12_DeDeoUno`. -/
inductive ArticulusCluster where
  | I_q9_a1  | I_q9_a2
  | I_q10_a1 | I_q10_a2 | I_q10_a3 | I_q10_a4 | I_q10_a5 | I_q10_a6
  | I_q11_a1 | I_q11_a2 | I_q11_a3 | I_q11_a4
  | I_q12_a1 | I_q12_a2 | I_q12_a3 | I_q12_a4 | I_q12_a5 | I_q12_a6 | I_q12_a7
  | I_q12_a8 | I_q12_a9 | I_q12_a10 | I_q12_a11 | I_q12_a12 | I_q12_a13
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q9_a1   => ⟨"I.q9.a1"⟩
  | .I_q9_a2   => ⟨"I.q9.a2"⟩
  | .I_q10_a1  => ⟨"I.q10.a1"⟩
  | .I_q10_a2  => ⟨"I.q10.a2"⟩
  | .I_q10_a3  => ⟨"I.q10.a3"⟩
  | .I_q10_a4  => ⟨"I.q10.a4"⟩
  | .I_q10_a5  => ⟨"I.q10.a5"⟩
  | .I_q10_a6  => ⟨"I.q10.a6"⟩
  | .I_q11_a1  => ⟨"I.q11.a1"⟩
  | .I_q11_a2  => ⟨"I.q11.a2"⟩
  | .I_q11_a3  => ⟨"I.q11.a3"⟩
  | .I_q11_a4  => ⟨"I.q11.a4"⟩
  | .I_q12_a1  => ⟨"I.q12.a1"⟩
  | .I_q12_a2  => ⟨"I.q12.a2"⟩
  | .I_q12_a3  => ⟨"I.q12.a3"⟩
  | .I_q12_a4  => ⟨"I.q12.a4"⟩
  | .I_q12_a5  => ⟨"I.q12.a5"⟩
  | .I_q12_a6  => ⟨"I.q12.a6"⟩
  | .I_q12_a7  => ⟨"I.q12.a7"⟩
  | .I_q12_a8  => ⟨"I.q12.a8"⟩
  | .I_q12_a9  => ⟨"I.q12.a9"⟩
  | .I_q12_a10 => ⟨"I.q12.a10"⟩
  | .I_q12_a11 => ⟨"I.q12.a11"⟩
  | .I_q12_a12 => ⟨"I.q12.a12"⟩
  | .I_q12_a13 => ⟨"I.q12.a13"⟩

/-- Objection tags up to the maximum objection count in this cluster (6 in `I.q10.a1`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad sextum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5 | res6
  deriving DecidableEq, Repr

/-- Sed contra tag (`I.q10.a1` carries 0 `Sed contra` entries; all others carry 1). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Modes of mutability distinguished in `I.q9.a2`. -/
inductive ModusMutabilitatis where
  | secundumPotentiamPropriamSubstantialem
  | secundumPotentiamPropriamLocalem
  | secundumPotentiamAdFinemEtLocum
  | secundumPotentiamAlterius
  deriving DecidableEq, Repr

/-- Three Thomistic durational measures (`I.q10.a1`–`a6`). -/
inductive MensuraDurationis where
  | aeternitas
  | aevum
  | tempus
  deriving DecidableEq, Repr

/-- Respects (`secundum quid`) of eternal predication (`I.q10.a3`). -/
inductive RespectusAeternitatis where
  | proprieEtSimpliciter
  | perParticipationemEsse
  | perParticipationemVisionis
  | secundumDiuturnitatem
  deriving DecidableEq, Repr

/-- Essential vs. accidental difference between eternity, aeviternity, and time (`I.q10.a4`–`a5`). -/
inductive ModusDifferendiDurationis where
  | perSeTotaSimul
  | perAccidensPrincipiumEtFinis
  deriving DecidableEq, Repr

/-- Two ways in which *unum* and *multa* are opposed (`I.q11.a2`). -/
inductive OppositioUniEtMultorum where
  | utMensuraMensurato
  | perModumPrivationis
  deriving DecidableEq, Repr

/-- Three demonstrative sources proving that God is one (`I.q11.a3`). -/
inductive ViaProbandiUnitatemDei where
  | exSimplicitate
  | exInfinitatePerfectionis
  | exUnitateMundi
  deriving DecidableEq, Repr

/-- Respects distinguishing equal truth of the vision from unequal perfection of seeing (`I.q12.a6`). -/
inductive RespectusVisionisDei where
  | quoadModumReiVisae
  | quoadModumVidentis
  | quoadStatumViatoris
  deriving DecidableEq, Repr

/-- Pure data record describing the many-to-many *Disputatio* signature of one article. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  replyMappings  : List (ReplyTag × ObjectionTag × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* signature for each of the 25 articles in `I_Q09_Q12_DeDeoUno`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q9_a1 => ⟨.I_q9_a1, 3, 1, 3, true,
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q9_a2 => ⟨.I_q9_a2, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q10_a1 => ⟨.I_q10_a1, 6, 0, 6, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise),
       (.res5, .obj5, .refutedPremise),
       (.res6, .obj6, .refutedPremise)]⟩
  | .I_q10_a2 => ⟨.I_q10_a2, 4, 1, 4, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise)]⟩
  | .I_q10_a3 => ⟨.I_q10_a3, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q10_a4 => ⟨.I_q10_a4, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q10_a5 => ⟨.I_q10_a5, 4, 1, 4, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid),
       (.res4, .obj4, .refutedPremise)]⟩
  | .I_q10_a6 => ⟨.I_q10_a6, 4, 1, 4, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise)]⟩
  | .I_q11_a1 => ⟨.I_q11_a1, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q11_a2 => ⟨.I_q11_a2, 4, 1, 4, true,
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .distinguishedSecundumQuid),
       (.res4, .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q11_a3 => ⟨.I_q11_a3, 2, 1, 2, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise)]⟩
  | .I_q11_a4 => ⟨.I_q11_a4, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q12_a1 => ⟨.I_q12_a1, 4, 1, 4, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q12_a2 => ⟨.I_q12_a2, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q12_a3 => ⟨.I_q12_a3, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q12_a4 => ⟨.I_q12_a4, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q12_a5 => ⟨.I_q12_a5, 3, 1, 3, true,
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q12_a6 => ⟨.I_q12_a6, 3, 1, 2, false,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res2, .obj3, .refutedPremise)]⟩
  | .I_q12_a7 => ⟨.I_q12_a7, 3, 1, 3, true,
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q12_a8 => ⟨.I_q12_a8, 4, 1, 4, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise)]⟩
  | .I_q12_a9 => ⟨.I_q12_a9, 2, 1, 2, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise)]⟩
  | .I_q12_a10 => ⟨.I_q12_a10, 2, 1, 2, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise)]⟩
  | .I_q12_a11 => ⟨.I_q12_a11, 4, 1, 4, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise)]⟩
  | .I_q12_a12 => ⟨.I_q12_a12, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q12_a13 => ⟨.I_q12_a13, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩

/-! ## Canonical Carrier State (`I_Q09_Q12_DeDeoUnoState`) -/

/--
@provenance st_id="I.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Immutabilitas", "Aeternitas", "Aevum", "Tempus", "Unum", "Ens", "EssentiaDivina", "LumenGloria"]
@english_summary "Open canonical state record for ST I, qq. 9-12 (25 articles). All doctrinal laws and Disputatio soundness constraints are deferred to RespondeoBody so adversarial verifiers can instantiate Ω₀ directly and flip individual Prop fields to construct counterfeit-satisfiable mutants."
-/
structure I_Q09_Q12_DeDeoUnoState where
  -- Explicit isolated bridge assumptions (IP-0091..IP-0095)
  ip : ImplicitPremisesI_Q09_Q12_DeDeoUno
  -- Core Kernel backbones
  U                       : Type
  ontologia               : OntologiaPrima U
  deus                    : U
  creaturaExemplum        : U
  essentiaDei             : Essentia U
  esseDei                 : Esse U
  naturaDei               : Natura U
  aeternitasDei           : U
  distinctioEntisEtUni    : DistinctioReEtRatione Ratio
  ensRatio                : Ratio
  unumRatio               : Ratio
  aeternumQualificatum    : QualifiedPred U RespectusAeternitatis
  mediumVisionis          : CognitioMedium U U
  visioneQualificata      : QualifiedPred U RespectusVisionisDei
  cognitioNaturalisStatus : PerSeNotumStatus
  -- Many-to-many Disputatio interface
  hasObjection            : ArticulusCluster → ObjectionTag → Prop
  hasSedContra            : ArticulusCluster → SedContraTag → Prop
  hasReply                : ArticulusCluster → ReplyTag → Prop
  replyResolvesObjection  : ArticulusCluster → ReplyTag → ObjectionTag → ResolutionMode → Prop
  -- Question 9: De Dei immutabilitate (aa. 1-2)
  estOmninoImmutabilis                   : U → Prop
  moveturAliquoModo                      : U → Prop
  infinitaPlenitudoPerfectionis          : U → Prop
  solusDeusOmninoImmutabilis             : Prop
  mutabilisSecundumModum                 : U → ModusMutabilitatis → Prop
  mutabilisExPotentiaAlterius            : U → Prop
  conservatioDivinaUtContinuataActio     : Prop
  -- Question 10: De aeternitate Dei (aa. 1-6)
  definitioAeternitatisBoethiiValida     : Prop
  interminabilisCarensPrincipioEtFine    : Prop
  aeternitasTotaSimulSineSuccessione     : Prop
  perfectaPossessioVitaeImmutabilis      : Prop
  tempusNumerusMotusPriusEtPosterius     : Prop
  estAeternus                            : U → Prop
  aeternitasConsequiturImmutabilitatem   : Prop
  deusEstSuaAeternitas                   : Prop
  creaturaEstSuaDuratio                  : U → Prop
  aeternitasProprieInSoloDeo             : Prop
  aeternitasDiffertATempore              : Prop
  differtEssentialiter                   : MensuraDurationis → MensuraDurationis → ModusDifferendiDurationis → Prop
  mensuraEssendiPermanens                : MensuraDurationis → Prop
  mensuraMotusSuccessiva                 : MensuraDurationis → Prop
  aevumMediumInterAeternitatemEtTempus   : Prop
  aevumMensuratEsseIntransmutabileAdiunctum : Prop
  habetPriusEtPosteriusInSe              : MensuraDurationis → Prop
  compatiturPriusEtPosteriusAdiunctum    : MensuraDurationis → Prop
  estUnumAevumTantum                     : Prop
  estUnumTempusTantum                    : Prop
  mensuratioPerSimplicissimumGeneris     : Prop
  -- Question 11: De unitate Dei (aa. 1-4)
  unumAdditRemSupraEns                   : Prop
  unumSignificatEnsIndivisum             : Prop
  unumConvertiturCumEnte                 : Prop
  esseCuiuslibetConsistitInIndivisione   : Prop
  unumOpponiturMultis                    : OppositioUniEtMultorum → Prop
  unumPriusMultitudineSecundumRationem   : Prop
  deusEstUnus                            : Prop
  pluresDiiPossibiles                    : Prop
  probaturUnitasDeiVia                   : ViaProbandiUnitatemDei → Prop
  deusEstMaximeUnus                      : Prop
  deusEstMaximeEns                       : Prop
  deusEstMaximeIndivisus                 : Prop
  -- Question 12: Quomodo Deus a nobis cognoscatur (aa. 1-13)
  intellectusCreatusPotestVidereEssentiamDei     : Prop
  deusMaximeCognoscibilisInSe                    : Prop
  visioDeiNecessariaAdUltimamBeatitudinem        : Prop
  desideriumNaturaleCausaePrimaeNonInane         : Prop
  essentiaDeiVideturPerSpeciemCreatam            : Prop
  essentiaDeiIpsaFitFormaIntelligibilis          : Prop
  requiriturLumenGloriaExPartePotentiae          : Prop
  essentiaDeiVideturOculoCorporeo                : Prop
  deusVideturSensuAutImaginatione                : Prop
  deusVideturSoloIntellectu                      : Prop
  intellectusCreatusNaturaliterVidetDeum         : Prop
  cognitumInCognoscenteSecundumModumCognoscentis : Prop
  cognoscereIpsumEsseSubsistensConnaturalSoliDeo : Prop
  intellectusCreatusIndigetLumineGloria          : Prop
  lumenGloriaEstDispositioSupernaturalisCreata   : Prop
  beatiEfficiunturDeiformes                      : Prop
  unusAlioPerfectiusVidetDeum                    : Prop
  diversitasVisionisExLumineGloriaEtCaritate     : Prop
  intellectusCreatusComprehenditDeum             : Prop
  comprehendereEstCognoscereQuantumCognoscibilis : Prop
  deusInfiniteCognoscibilisEst                   : Prop
  lumenGloriaInfinitumInCreatura                 : Prop
  vidensDeumCognoscitOmniaQuaeDeusFacitAutPotest : Prop
  tantoPluraInDeoCognoscunturQuantoPerfectiusVidetur : Prop
  eaQuaeInDeoVidenturCognoscunturPerAliasSimilitudines : Prop
  eaQuaeInDeoVidenturPerSolamEssentiamDivinamVidentur  : Prop
  omniaQuaeInDeoVidenturSimulVidentur            : Prop
  omniaQuaeInDeoVidenturSuccessiveVidentur      : Prop
  homoInHacVitaMortaliPotestVidereEssentiamDei   : Prop
  cognitioNaturalisIncipitASensu                 : Prop
  ratioNaturalisCognoscitDeumAnEst               : Prop
  ratioNaturalisCognoscitDeiEssentiamQuidEst     : Prop
  cognitioPerGratiamPerfectiorQuamNaturalis      : Prop
  gratiaConfortatLumenNaturaleEtSignaFormat      : Prop
  cognitioPerGratiamInViaEstVisioEssentiae       : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-0091`..`IP-0095`) are engaged in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  M.ip.IP_0091_immutabilitas_actus_et_conservatio ∧
  M.ip.IP_0092_mensura_durationis_aeternitas_aevum_tempus ∧
  M.ip.IP_0093_convertibilitas_entis_et_uni ∧
  M.ip.IP_0094_proportionalitas_et_lumen_gloriae ∧
  M.ip.IP_0095_incomprehensibilitas_et_cognitio_sensibilis

/-- Many-to-many *Disputatio* soundness across all 25 articles, including `I.q12.a6` (non-bijective) and `I.q10.a1` (0 Sed contra). -/
def DisputatioWellFormed (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  (∀ a o, M.hasObjection a o →
    ∃ r m, M.hasReply a r ∧ M.replyResolvesObjection a r o m) ∧
  (∀ a r o m, M.replyResolvesObjection a r o m → (r, o, m) ∈ (disputatioOf a).replyMappings) ∧
  -- I.q10.a1: 0 Sed contra entries
  (∀ s, ¬ M.hasSedContra .I_q10_a1 s) ∧
  -- I.q12.a6: non-bijective (3 OBJ, 1 SC, 2 RES: RES_1->OBJ_1, RES_2->OBJ_1,OBJ_2,OBJ_3)
  (M.hasObjection .I_q12_a6 .obj1 ∧
   M.hasObjection .I_q12_a6 .obj2 ∧
   M.hasObjection .I_q12_a6 .obj3 ∧
   M.hasSedContra .I_q12_a6 .sc1 ∧
   M.hasReply .I_q12_a6 .res1 ∧
   M.hasReply .I_q12_a6 .res2 ∧
   (∀ r, M.hasReply .I_q12_a6 r → r = .res1 ∨ r = .res2) ∧
   ¬ M.hasReply .I_q12_a6 .res3) ∧
  -- Exact packet resolution edges for all 25 articles
  (∀ a r o m, (r, o, m) ∈ (disputatioOf a).replyMappings → M.replyResolvesObjection a r o m)

/-- Core Thomistic theses of Question 9: *De Dei immutabilitate* (`I.q9.a1`–`I.q9.a2`). -/
def CoreQ9_Immutabilitas (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  -- I.q9.a1
  (M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
   M.estOmninoImmutabilis M.deus ∧
   ¬ M.moveturAliquoModo M.deus ∧
   M.infinitaPlenitudoPerfectionis M.deus) ∧
  -- I.q9.a2
  (M.solusDeusOmninoImmutabilis ∧
   M.conservatioDivinaUtContinuataActio ∧
   (∀ m : ModusMutabilitatis, ¬ M.mutabilisSecundumModum M.deus m) ∧
   ¬ M.mutabilisExPotentiaAlterius M.deus ∧
   M.ontologia.gradus M.creaturaExemplum ≠ GradusEntis.actusPurusDeus ∧
   (∀ c : M.U, M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus →
     M.mutabilisExPotentiaAlterius c ∧
     M.mutabilisSecundumModum c .secundumPotentiamAlterius))

/-- Core Thomistic theses of Question 10: *De aeternitate Dei* (`I.q10.a1`–`I.q10.a6`). -/
def CoreQ10_Aeternitas (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  -- I.q10.a1
  (M.definitioAeternitatisBoethiiValida ∧
   M.interminabilisCarensPrincipioEtFine ∧
   M.aeternitasTotaSimulSineSuccessione ∧
   M.perfectaPossessioVitaeImmutabilis ∧
   M.tempusNumerusMotusPriusEtPosterius) ∧
  -- I.q10.a2
  (M.estAeternus M.deus ∧
   M.aeternitasConsequiturImmutabilitatem ∧
   M.deusEstSuaAeternitas ∧
   M.aeternitasDei = M.deus ∧
   (∀ c : M.U, M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus → ¬ M.creaturaEstSuaDuratio c)) ∧
  -- I.q10.a3
  (M.aeternitasProprieInSoloDeo ∧
   M.aeternumQualificatum.simpliciter M.deus ∧
   M.aeternumQualificatum.secundumQuid .proprieEtSimpliciter M.deus ∧
   ¬ M.aeternumQualificatum.simpliciter M.creaturaExemplum ∧
   M.aeternumQualificatum.secundumQuid .perParticipationemEsse M.creaturaExemplum) ∧
  -- I.q10.a4
  (M.aeternitasDiffertATempore ∧
   M.differtEssentialiter .aeternitas .tempus .perSeTotaSimul ∧
   M.mensuraEssendiPermanens .aeternitas ∧
   M.mensuraMotusSuccessiva .tempus) ∧
  -- I.q10.a5
  (M.aevumMediumInterAeternitatemEtTempus ∧
   M.aevumMensuratEsseIntransmutabileAdiunctum ∧
   M.habetPriusEtPosteriusInSe .tempus ∧
   ¬ M.habetPriusEtPosteriusInSe .aevum ∧
   M.compatiturPriusEtPosteriusAdiunctum .aevum ∧
   ¬ M.habetPriusEtPosteriusInSe .aeternitas ∧
   ¬ M.compatiturPriusEtPosteriusAdiunctum .aeternitas) ∧
  -- I.q10.a6
  (M.estUnumAevumTantum ∧
   M.estUnumTempusTantum ∧
   M.mensuratioPerSimplicissimumGeneris)

/-- Core Thomistic theses of Question 11: *De unitate Dei* (`I.q11.a1`–`I.q11.a4`). -/
def CoreQ11_Unitas (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  -- I.q11.a1
  (¬ M.unumAdditRemSupraEns ∧
   M.unumSignificatEnsIndivisum ∧
   M.unumConvertiturCumEnte ∧
   M.esseCuiuslibetConsistitInIndivisione ∧
   M.distinctioEntisEtUni.idemRe M.ensRatio M.unumRatio ∧
   M.distinctioEntisEtUni.differensRatione M.ensRatio M.unumRatio) ∧
  -- I.q11.a2
  (M.unumOpponiturMultis .utMensuraMensurato ∧
   M.unumOpponiturMultis .perModumPrivationis ∧
   M.unumPriusMultitudineSecundumRationem) ∧
  -- I.q11.a3
  (M.deusEstUnus ∧
   ¬ M.pluresDiiPossibiles ∧
   (∀ v : ViaProbandiUnitatemDei, M.probaturUnitasDeiVia v)) ∧
  -- I.q11.a4
  (M.deusEstMaximeUnus ∧
   M.deusEstMaximeEns ∧
   M.deusEstMaximeIndivisus ∧
   M.esseDei.actus = M.deus ∧
   M.essentiaDei.forma = M.deus ∧
   M.naturaDei.principium = M.deus)

/-- Core Thomistic theses of Question 12: *Quomodo Deus a nobis cognoscatur* (`I.q12.a1`–`I.q12.a13`). -/
def CoreQ12_CognitioDei (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  -- I.q12.a1
  (M.intellectusCreatusPotestVidereEssentiamDei ∧
   M.deusMaximeCognoscibilisInSe ∧
   M.visioDeiNecessariaAdUltimamBeatitudinem ∧
   M.desideriumNaturaleCausaePrimaeNonInane) ∧
  -- I.q12.a2
  (¬ M.essentiaDeiVideturPerSpeciemCreatam ∧
   M.essentiaDeiIpsaFitFormaIntelligibilis ∧
   M.requiriturLumenGloriaExPartePotentiae ∧
   M.mediumVisionis.quodIntelligitur = M.deus) ∧
  -- I.q12.a3
  (¬ M.essentiaDeiVideturOculoCorporeo ∧
   ¬ M.deusVideturSensuAutImaginatione ∧
   M.deusVideturSoloIntellectu) ∧
  -- I.q12.a4
  (¬ M.intellectusCreatusNaturaliterVidetDeum ∧
   M.cognitumInCognoscenteSecundumModumCognoscentis ∧
   M.cognoscereIpsumEsseSubsistensConnaturalSoliDeo) ∧
  -- I.q12.a5
  (M.intellectusCreatusIndigetLumineGloria ∧
   M.lumenGloriaEstDispositioSupernaturalisCreata ∧
   M.beatiEfficiunturDeiformes) ∧
  -- I.q12.a6
  (M.unusAlioPerfectiusVidetDeum ∧
   M.diversitasVisionisExLumineGloriaEtCaritate ∧
   M.visioneQualificata.secundumQuid .quoadModumReiVisae M.deus ∧
   ¬ M.visioneQualificata.simpliciter M.deus) ∧
  -- I.q12.a7
  (¬ M.intellectusCreatusComprehenditDeum ∧
   M.comprehendereEstCognoscereQuantumCognoscibilis ∧
   M.deusInfiniteCognoscibilisEst ∧
   ¬ M.lumenGloriaInfinitumInCreatura) ∧
  -- I.q12.a8
  (¬ M.vidensDeumCognoscitOmniaQuaeDeusFacitAutPotest ∧
   M.tantoPluraInDeoCognoscunturQuantoPerfectiusVidetur) ∧
  -- I.q12.a9
  (¬ M.eaQuaeInDeoVidenturCognoscunturPerAliasSimilitudines ∧
   M.eaQuaeInDeoVidenturPerSolamEssentiamDivinamVidentur) ∧
  -- I.q12.a10
  (M.omniaQuaeInDeoVidenturSimulVidentur ∧
   ¬ M.omniaQuaeInDeoVidenturSuccessiveVidentur) ∧
  -- I.q12.a11
  (¬ M.homoInHacVitaMortaliPotestVidereEssentiamDei ∧
   ¬ M.visioneQualificata.secundumQuid .quoadStatumViatoris M.deus) ∧
  -- I.q12.a12
  (M.cognitioNaturalisIncipitASensu ∧
   M.ratioNaturalisCognoscitDeumAnEst ∧
   ¬ M.ratioNaturalisCognoscitDeiEssentiamQuidEst ∧
   M.cognitioNaturalisStatus.quoadSe ∧
   ¬ M.cognitioNaturalisStatus.quoadNos) ∧
  -- I.q12.a13
  (M.cognitioPerGratiamPerfectiorQuamNaturalis ∧
   M.gratiaConfortatLumenNaturaleEtSignaFormat ∧
   ¬ M.cognitioPerGratiamInViaEstVisioEssentiae)

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q09_Q12_DeDeoUno`.
Conjoins the five active `ImplicitPremises` (`IP-0091`..`IP-0095`), full packet-faithful
many-to-many *Disputatio* soundness (including non-bijective `I.q12.a6` and zero-SC `I.q10.a1`),
and all core Thomistic theses of ST I, qq. 9–12.
-/
def RespondeoBody (M : I_Q09_Q12_DeDeoUnoState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ9_Immutabilitas M ∧
  CoreQ10_Aeternitas M ∧
  CoreQ11_Unitas M ∧
  CoreQ12_CognitioDei M

/-! ## Per-Article Proved Theorems (25 Articles) -/

/--
@provenance st_id="I.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Simpliciter", "Motus", "Ens"]
@english_summary "God is altogether immutable because He is pure act without passive potency (mediated by IP-0091), altogether simple without composition, and infinite comprehending the entire plenitude of being."
-/
theorem thm_I_q9_a1 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.estOmninoImmutabilis M.deus ∧
    ¬ M.moveturAliquoModo M.deus ∧
    M.infinitaPlenitudoPerfectionis M.deus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    ¬ M.ontologia.materiaPrima M.deus ∧
    M.replyResolvesObjection .I_q9_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q9_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q9_a1 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ9, _, _, _⟩ := hB
  rcases hQ9.1 with ⟨hGrad, hImm, hNotMov, hInf⟩
  have hAP := M.ip.bridge_IP_0091_actusPurus hIP.1 M.ontologia M.deus hGrad
  exact ⟨hImm, hNotMov, hInf, hAP.1, hAP.2.1, hAP.2.2,
    hDisp.2.2.2.2 .I_q9_a1 .res1 .obj1 .distinguishedSecundumQuid (by decide),
    hDisp.2.2.2.2 .I_q9_a1 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q9_a1 .res3 .obj3 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q9.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Motus", "PotentiaPassiva", "Simpliciter"]
@english_summary "To be altogether immutable belongs to God alone; every creature depends continuously on divine conservation (mutable by God's power) and retains intrinsic potentiality in substance, place, or order to its end."
-/
theorem thm_I_q9_a2 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.solusDeusOmninoImmutabilis ∧
    M.conservatioDivinaUtContinuataActio ∧
    (∀ m : ModusMutabilitatis, ¬ M.mutabilisSecundumModum M.deus m) ∧
    ¬ M.mutabilisExPotentiaAlterius M.deus ∧
    (∀ c : M.U, M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus →
      M.mutabilisExPotentiaAlterius c ∧
      M.mutabilisSecundumModum c .secundumPotentiamAlterius) ∧
    M.replyResolvesObjection .I_q9_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q9_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q9_a2 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, hQ9, _, _, _⟩ := hB
  rcases hQ9.2 with ⟨hSol, hCons, hNoMod, hNoAlt, _, hCreat⟩
  exact ⟨hSol, hCons, hNoMod, hNoAlt, hCreat,
    hDisp.2.2.2.2 .I_q9_a2 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q9_a2 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q9_a2 .res3 .obj3 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Simpliciter", "SecundumSe", "Ratio"]
@english_summary "Boethius's definition of eternity ('the simultaneously-whole and perfect possession of interminable life') is valid: known negatively from time, eternity lacks beginning/end and succession (0 Sed contra entries)."
-/
theorem thm_I_q10_a1 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.definitioAeternitatisBoethiiValida ∧
    M.interminabilisCarensPrincipioEtFine ∧
    M.aeternitasTotaSimulSineSuccessione ∧
    M.perfectaPossessioVitaeImmutabilis ∧
    M.tempusNumerusMotusPriusEtPosterius ∧
    (∀ s, ¬ M.hasSedContra .I_q10_a1 s) ∧
    M.replyResolvesObjection .I_q10_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a1 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a1 .res4 .obj4 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a1 .res5 .obj5 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a1 .res6 .obj6 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ10, _, _⟩ := hB
  rcases hQ10.1 with ⟨hDef, hInt, hTota, hPerf, hTemp⟩
  exact ⟨hDef, hInt, hTota, hPerf, hTemp, hDisp.2.2.1,
    hDisp.2.2.2.2 .I_q10_a1 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a1 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a1 .res3 .obj3 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a1 .res4 .obj4 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a1 .res5 .obj5 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a1 .res6 .obj6 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q10.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "ActusPurus", "Ratio"]
@english_summary "Because eternity follows immutability as time follows motion, God is supremely eternal and is His own eternity, whereas no creature is its own duration."
-/
theorem thm_I_q10_a2 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.estAeternus M.deus ∧
    M.aeternitasConsequiturImmutabilitatem ∧
    M.deusEstSuaAeternitas ∧
    M.aeternitasDei = M.deus ∧
    (∀ c : M.U, M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus → ¬ M.creaturaEstSuaDuratio c) ∧
    M.replyResolvesObjection .I_q10_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a2 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a2 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ10, _, _⟩ := hB
  rcases hQ10.2.1 with ⟨hAet, hCons, hSua, hEq, hCreat⟩
  exact ⟨hAet, hCons, hSua, hEq, hCreat,
    hDisp.2.2.2.2 .I_q10_a2 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a2 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a2 .res3 .obj3 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a2 .res4 .obj4 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q10.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Participatio", "Beatitudo"]
@english_summary "Eternity truly and properly belongs to God alone (simpliciter), whereas creatures are called eternal only secundum quid by participated immutability of existence or beatific vision (via IP-0092)."
-/
theorem thm_I_q10_a3 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.aeternitasProprieInSoloDeo ∧
    M.aeternumQualificatum.simpliciter M.deus ∧
    M.aeternumQualificatum.secundumQuid .proprieEtSimpliciter M.deus ∧
    ¬ M.aeternumQualificatum.simpliciter M.creaturaExemplum ∧
    M.aeternumQualificatum.secundumQuid .perParticipationemEsse M.creaturaExemplum ∧
    M.replyResolvesObjection .I_q10_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a3 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a3 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ10, _, _⟩ := hB
  rcases hQ10.2.2.1 with ⟨hSolo, hSimp, hProp, hNonSimp, hPart⟩
  have hDist := M.ip.bridge_IP_0092_distinguo_aeternitatis hIP.2.1
    M.aeternumQualificatum M.creaturaExemplum .perParticipationemEsse hNonSimp hPart
  exact ⟨hSolo, hSimp, hProp, hDist.1, hDist.2,
    hDisp.2.2.2.2 .I_q10_a3 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a3 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a3 .res3 .obj3 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q10.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "Motus", "Esse"]
@english_summary "Eternity differs essentially (per se) from time because eternity is the simultaneously-whole measure of permanent being whereas time measures successive motion, even apart from beginning and end."
-/
theorem thm_I_q10_a4 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.aeternitasDiffertATempore ∧
    M.differtEssentialiter .aeternitas .tempus .perSeTotaSimul ∧
    M.mensuraEssendiPermanens .aeternitas ∧
    M.mensuraMotusSuccessiva .tempus ∧
    M.replyResolvesObjection .I_q10_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a4 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, hQ10, _, _⟩ := hB
  rcases hQ10.2.2.2.1 with ⟨hDiff, hEss, hPerm, hSucc⟩
  exact ⟨hDiff, hEss, hPerm, hSucc,
    hDisp.2.2.2.2 .I_q10_a4 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a4 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a4 .res3 .obj3 .distinguishedSecundumQuid (by decide)⟩

/--
@provenance st_id="I.q10.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Motus", "SecundumQuid", "Simpliciter"]
@english_summary "Aeviternity is the mean between eternity and time, measuring immutable substantial being that has change annexed in operation or place; in itself it has no before and after, though they can be conjoined to it."
-/
theorem thm_I_q10_a5 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.aevumMediumInterAeternitatemEtTempus ∧
    M.aevumMensuratEsseIntransmutabileAdiunctum ∧
    M.habetPriusEtPosteriusInSe .tempus ∧
    ¬ M.habetPriusEtPosteriusInSe .aevum ∧
    M.compatiturPriusEtPosteriusAdiunctum .aevum ∧
    ¬ M.habetPriusEtPosteriusInSe .aeternitas ∧
    ¬ M.compatiturPriusEtPosteriusAdiunctum .aeternitas ∧
    M.replyResolvesObjection .I_q10_a5 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a5 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a5 .res3 .obj3 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q10_a5 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ10, _, _⟩ := hB
  rcases hQ10.2.2.2.2.1 with ⟨hMed, hMens, hTP, hNonAP, hCompA, hNonE1, hNonE2⟩
  exact ⟨hMed, hMens, hTP, hNonAP, hCompA, hNonE1, hNonE2,
    hDisp.2.2.2.2 .I_q10_a5 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a5 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a5 .res3 .obj3 .distinguishedSecundumQuid (by decide),
    hDisp.2.2.2.2 .I_q10_a5 .res4 .obj4 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q10.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Ratio", "Simpliciter"]
@english_summary "There is only one aeviternity because everything is measured by the simplest element of its genus, and spiritual substances proceed in hierarchical degree so all are measured by the first and simplest aeviternal being."
-/
theorem thm_I_q10_a6 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.estUnumAevumTantum ∧
    M.estUnumTempusTantum ∧
    M.mensuratioPerSimplicissimumGeneris ∧
    M.replyResolvesObjection .I_q10_a6 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a6 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a6 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q10_a6 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ10, _, _⟩ := hB
  rcases hQ10.2.2.2.2.2 with ⟨hAev, hTem, hSimp⟩
  exact ⟨hAev, hTem, hSimp,
    hDisp.2.2.2.2 .I_q10_a6 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a6 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a6 .res3 .obj3 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q10_a6 .res4 .obj4 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q11.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "IdemRe", "DifferensRatione"]
@english_summary "'One' adds no real entity to 'being' but only negation of division (ens indivisum); hence 'one' and 'being' are convertible, really identical yet conceptually distinct (mediated by IP-0093)."
-/
theorem thm_I_q11_a1 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.unumAdditRemSupraEns ∧
    M.unumSignificatEnsIndivisum ∧
    M.unumConvertiturCumEnte ∧
    M.esseCuiuslibetConsistitInIndivisione ∧
    M.distinctioEntisEtUni.idemRe M.ensRatio M.unumRatio ∧
    M.distinctioEntisEtUni.differensRatione M.ensRatio M.unumRatio ∧
    M.replyResolvesObjection .I_q11_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q11_a1 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q11_a1 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ11, _⟩ := hB
  rcases hQ11.1 with ⟨hNoAdd, hIndiv, hConv, hCons, hIdem, hDiff⟩
  have hDist := M.ip.bridge_IP_0093_ens_et_unum hIP.2.2.1 M.distinctioEntisEtUni M.ensRatio M.unumRatio hIdem hDiff
  exact ⟨hNoAdd, hIndiv, hConv, hCons, hDist.1, hDist.2,
    hDisp.2.2.2.2 .I_q11_a1 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q11_a1 .res2 .obj2 .distinguishedSecundumQuid (by decide),
    hDisp.2.2.2.2 .I_q11_a1 .res3 .obj3 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q11.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "SecundumQuid", "Ratio"]
@english_summary "'One' is opposed to 'many' in two ways: numerical 'one' as measure to measured, and transcendental 'one' (convertible with being) to multitude by way of privation as undivided to divided."
-/
theorem thm_I_q11_a2 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.unumOpponiturMultis .utMensuraMensurato ∧
    M.unumOpponiturMultis .perModumPrivationis ∧
    M.unumPriusMultitudineSecundumRationem ∧
    M.replyResolvesObjection .I_q11_a2 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q11_a2 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q11_a2 .res3 .obj3 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q11_a2 .res4 .obj4 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, hQ11, _⟩ := hB
  rcases hQ11.2.1 with ⟨hMeas, hPriv, hPrius⟩
  exact ⟨hMeas, hPriv, hPrius,
    hDisp.2.2.2.2 .I_q11_a2 .res1 .obj1 .distinguishedSecundumQuid (by decide),
    hDisp.2.2.2.2 .I_q11_a2 .res2 .obj2 .distinguishedSecundumQuid (by decide),
    hDisp.2.2.2.2 .I_q11_a2 .res3 .obj3 .distinguishedSecundumQuid (by decide),
    hDisp.2.2.2.2 .I_q11_a2 .res4 .obj4 .distinguishedSecundumQuid (by decide)⟩

/--
@provenance st_id="I.q11.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SimplicitasDivina", "Natura", "PerSe", "PerAccidens"]
@english_summary "God is one, proved from three sources: His simplicity (God = His own nature, hence incommunicable), the infinity of His perfection, and the unity of the world requiring one per se ordainer."
-/
theorem thm_I_q11_a3 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.deusEstUnus ∧
    ¬ M.pluresDiiPossibiles ∧
    (∀ v : ViaProbandiUnitatemDei, M.probaturUnitasDeiVia v) ∧
    M.replyResolvesObjection .I_q11_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q11_a3 .res2 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ11, _⟩ := hB
  rcases hQ11.2.2.1 with ⟨hUnus, hNonPlures, hViae⟩
  exact ⟨hUnus, hNonPlures, hViae,
    hDisp.2.2.2.2 .I_q11_a3 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q11_a3 .res2 .obj2 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q11.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IpsumEsseSubsistens", "SimplicitasDivina", "Ens", "Esse"]
@english_summary "God is supremely one because He is both supremely being (undetermined ipsum esse subsistens) and supremely undivided (altogether simple, divided neither actually nor potentially)."
-/
theorem thm_I_q11_a4 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.deusEstMaximeUnus ∧
    M.deusEstMaximeEns ∧
    M.deusEstMaximeIndivisus ∧
    M.esseDei.actus = M.deus ∧
    M.essentiaDei.forma = M.deus ∧
    M.naturaDei.principium = M.deus ∧
    M.replyResolvesObjection .I_q11_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q11_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q11_a4 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ11, _⟩ := hB
  rcases hQ11.2.2.2 with ⟨hMaxUnus, hMaxEns, hMaxInd, hEsse, hEss, hNat⟩
  exact ⟨hMaxUnus, hMaxEns, hMaxInd, hEsse, hEss, hNat,
    hDisp.2.2.2.2 .I_q11_a4 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q11_a4 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q11_a4 .res3 .obj3 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q12.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "VisioBeatifica", "ActusPurus", "EssentiaDivina"]
@english_summary "A created intellect can see the essence of God: God as pure act is supremely knowable in Himself, and denying the beatific vision would contradict both ultimate beatitude and natural desire."
-/
theorem thm_I_q12_a1 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.intellectusCreatusPotestVidereEssentiamDei ∧
    M.deusMaximeCognoscibilisInSe ∧
    M.visioDeiNecessariaAdUltimamBeatitudinem ∧
    M.desideriumNaturaleCausaePrimaeNonInane ∧
    M.replyResolvesObjection .I_q12_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a1 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a1 .res4 .obj4 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.1 with ⟨hPot, hMaxC, hBeat, hDes⟩
  exact ⟨hPot, hMaxC, hBeat, hDes,
    hDisp.2.2.2.2 .I_q12_a1 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a1 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a1 .res3 .obj3 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a1 .res4 .obj4 .distinguishedSecundumQuid (by decide)⟩

/--
@provenance st_id="I.q12.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["EssentiaDivina", "QuodIntelligitur", "QuoIntelligitur", "Gratia"]
@english_summary "The divine essence cannot be seen through any created species representing it; rather, the divine essence itself becomes the intelligible form of the intellect (via IP-0094), aided on the power's side by the light of glory."
-/
theorem thm_I_q12_a2 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.essentiaDeiVideturPerSpeciemCreatam ∧
    M.essentiaDeiIpsaFitFormaIntelligibilis ∧
    M.requiriturLumenGloriaExPartePotentiae ∧
    M.mediumVisionis.quodIntelligitur = M.deus ∧
    M.replyResolvesObjection .I_q12_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a2 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.2.1 with ⟨hNonSpec, hIpsa, hLum, hQuod⟩
  have hMed := M.ip.bridge_IP_0094_medium_visionis hIP.2.2.2.1 M.mediumVisionis (fun x => x = M.deus) hQuod
  exact ⟨hNonSpec, hIpsa, hLum, hMed,
    hDisp.2.2.2.2 .I_q12_a2 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a2 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a2 .res3 .obj3 .distinguishedSecundumQuid (by decide)⟩

/--
@provenance st_id="I.q12.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["EssentiaDivina", "SecundumSe"]
@english_summary "The divine essence cannot be seen with the bodily eye or any sensitive or imaginative power, since corporeal organs cannot extend beyond corporeal objects; God is seen by the intellect alone."
-/
theorem thm_I_q12_a3 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.essentiaDeiVideturOculoCorporeo ∧
    ¬ M.deusVideturSensuAutImaginatione ∧
    M.deusVideturSoloIntellectu ∧
    M.replyResolvesObjection .I_q12_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a3 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q12_a3 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.2.2.1 with ⟨hNonOc, hNonSens, hInt⟩
  exact ⟨hNonOc, hNonSens, hInt,
    hDisp.2.2.2.2 .I_q12_a3 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a3 .res2 .obj2 .distinguishedSecundumQuid (by decide),
    hDisp.2.2.2.2 .I_q12_a3 .res3 .obj3 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q12.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IpsumEsseSubsistens", "Participatio", "Gratia", "Natura"]
@english_summary "No created intellect can see the divine essence by its natural power alone: knowledge conforms to the knower's nature, and knowing subsistent being is connatural solely to God unless grace elevates the creature."
-/
theorem thm_I_q12_a4 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.intellectusCreatusNaturaliterVidetDeum ∧
    M.cognitumInCognoscenteSecundumModumCognoscentis ∧
    M.cognoscereIpsumEsseSubsistensConnaturalSoliDeo ∧
    M.replyResolvesObjection .I_q12_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a4 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.2.2.2.1 with ⟨hNonNat, hMod, hConn⟩
  exact ⟨hNonNat, hMod, hConn,
    hDisp.2.2.2.2 .I_q12_a4 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a4 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a4 .res3 .obj3 .distinguishedSecundumQuid (by decide)⟩

/--
@provenance st_id="I.q12.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "EssentiaDivina", "VisioBeatifica"]
@english_summary "To see the essence of God, the created intellect needs a supernatural created disposition—the light of glory (lumen gloriae)—elevating its power above nature and rendering the blessed deiform."
-/
theorem thm_I_q12_a5 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.intellectusCreatusIndigetLumineGloria ∧
    M.lumenGloriaEstDispositioSupernaturalisCreata ∧
    M.beatiEfficiunturDeiformes ∧
    M.replyResolvesObjection .I_q12_a5 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q12_a5 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a5 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.2.2.2.2.1 with ⟨hInd, hDispSup, hDeif⟩
  exact ⟨hInd, hDispSup, hDeif,
    hDisp.2.2.2.2 .I_q12_a5 .res1 .obj1 .distinguishedSecundumQuid (by decide),
    hDisp.2.2.2.2 .I_q12_a5 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a5 .res3 .obj3 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q12.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["VisioBeatifica", "Beatitudo", "SecundumQuid", "Simpliciter"]
@english_summary "Of those who see God's essence, one sees more perfectly than another—not through a better created similitude, but through greater participation in the light of glory proportional to charity (non-bijective Disputatio: 3 OBJ, 2 RES)."
-/
theorem thm_I_q12_a6 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.unusAlioPerfectiusVidetDeum ∧
    M.diversitasVisionisExLumineGloriaEtCaritate ∧
    M.visioneQualificata.secundumQuid .quoadModumReiVisae M.deus ∧
    ¬ M.visioneQualificata.simpliciter M.deus ∧
    (disputatioOf .I_q12_a6).bijective = false ∧
    (disputatioOf .I_q12_a6).replyCount = 2 ∧
    ¬ M.hasReply .I_q12_a6 .res3 ∧
    M.replyResolvesObjection .I_q12_a6 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a6 .res2 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a6 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a6 .res2 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.2.2.2.2.2.1 with ⟨hPerf, hDiv, hSec, hNonSimp⟩
  exact ⟨hPerf, hDiv, hSec, hNonSimp, rfl, rfl, hDisp.2.2.2.1.2.2.2.2.2.2.2,
    hDisp.2.2.2.2 .I_q12_a6 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a6 .res2 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a6 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a6 .res2 .obj3 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q12.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["EssentiaDivina", "Esse", "SecundumQuid"]
@english_summary "No created intellect can comprehend God: comprehension means knowing a thing as fully as it is knowable, whereas God's infinite being is infinitely knowable and no created light of glory can be infinite."
-/
theorem thm_I_q12_a7 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.intellectusCreatusComprehenditDeum ∧
    M.comprehendereEstCognoscereQuantumCognoscibilis ∧
    M.deusInfiniteCognoscibilisEst ∧
    ¬ M.lumenGloriaInfinitumInCreatura ∧
    M.replyResolvesObjection .I_q12_a7 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q12_a7 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a7 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.2.2.2.2.2.2.1 with ⟨hNonComp, hDef, hInf, hNonInfLum⟩
  exact ⟨hNonComp, hDef, hInf, hNonInfLum,
    hDisp.2.2.2.2 .I_q12_a7 .res1 .obj1 .distinguishedSecundumQuid (by decide),
    hDisp.2.2.2.2 .I_q12_a7 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a7 .res3 .obj3 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q12.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["EssentiaDivina", "Virtus", "CausaEfficiens"]
@english_summary "No created intellect seeing God's essence knows all that God does or can do (since that would require comprehending His infinite power), though the more perfectly one sees God, the more effects one knows in Him."
-/
theorem thm_I_q12_a8 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.vidensDeumCognoscitOmniaQuaeDeusFacitAutPotest ∧
    M.tantoPluraInDeoCognoscunturQuantoPerfectiusVidetur ∧
    M.replyResolvesObjection .I_q12_a8 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a8 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a8 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a8 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.2.2.2.2.2.2.2.1 with ⟨hNonOmn, hTanto⟩
  exact ⟨hNonOmn, hTanto,
    hDisp.2.2.2.2 .I_q12_a8 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a8 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a8 .res3 .obj3 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a8 .res4 .obj4 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q12.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["EssentiaDivina", "QuoIntelligitur", "SecundumSe"]
@english_summary "Those who see God's essence see what they see in God not by any other created likenesses, but by the divine essence alone united to their intellect."
-/
theorem thm_I_q12_a9 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.eaQuaeInDeoVidenturCognoscunturPerAliasSimilitudines ∧
    M.eaQuaeInDeoVidenturPerSolamEssentiamDivinamVidentur ∧
    M.replyResolvesObjection .I_q12_a9 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a9 .res2 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.2.2.2.2.2.2.2.2.1 with ⟨hNonSim, hSola⟩
  exact ⟨hNonSim, hSola,
    hDisp.2.2.2.2 .I_q12_a9 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a9 .res2 .obj2 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q12.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["EssentiaDivina", "QuoIntelligitur", "Ratio"]
@english_summary "Those who see God's essence see all they see in it simultaneously and not successively, because all are known through the single divine essence rather than multiple diverse species."
-/
theorem thm_I_q12_a10 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.omniaQuaeInDeoVidenturSimulVidentur ∧
    ¬ M.omniaQuaeInDeoVidenturSuccessiveVidentur ∧
    M.replyResolvesObjection .I_q12_a10 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a10 .res2 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.2.2.2.2.2.2.2.2.2.1 with ⟨hSimul, hNonSucc⟩
  exact ⟨hSimul, hNonSucc,
    hDisp.2.2.2.2 .I_q12_a10 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a10 .res2 .obj2 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q12.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["EssentiaDivina", "Natura", "SecundumQuid"]
@english_summary "No mere human being living in this mortal life can see the essence of God, because the soul united to corporeal matter naturally knows only what has a form in matter or is abstracted from it."
-/
theorem thm_I_q12_a11 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.homoInHacVitaMortaliPotestVidereEssentiamDei ∧
    ¬ M.visioneQualificata.secundumQuid .quoadStatumViatoris M.deus ∧
    M.replyResolvesObjection .I_q12_a11 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a11 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a11 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a11 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNonVita, hNonViator⟩
  exact ⟨hNonVita, hNonViator,
    hDisp.2.2.2.2 .I_q12_a11 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a11 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a11 .res3 .obj3 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a11 .res4 .obj4 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q12.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuoadSe", "QuoadNos", "CausaEfficiens", "DemonstratioQuia"]
@english_summary "Natural reason in this life begins from sense and can know God's existence (an est), causality, and eminence from His effects, yet cannot know His essence (quid est), mediated by IP-0095."
-/
theorem thm_I_q12_a12 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.cognitioNaturalisIncipitASensu ∧
    M.ratioNaturalisCognoscitDeumAnEst ∧
    ¬ M.ratioNaturalisCognoscitDeiEssentiamQuidEst ∧
    M.cognitioNaturalisStatus.quoadSe ∧
    ¬ M.cognitioNaturalisStatus.quoadNos ∧
    M.replyResolvesObjection .I_q12_a12 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a12 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a12 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hSens, hAnEst, hNonQuid, hSe, hNonNos⟩
  have hStat := M.ip.bridge_IP_0095_quoadSe_quoadNos hIP.2.2.2.2 M.cognitioNaturalisStatus hSe hNonNos
  exact ⟨hSens, hAnEst, hNonQuid, hStat.1, hStat.2,
    hDisp.2.2.2.2 .I_q12_a12 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a12 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a12 .res3 .obj3 .refutedPremise (by decide)⟩

/--
@provenance st_id="I.q12.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Ratio", "EssentiaDivina"]
@english_summary "By grace a higher knowledge of God is obtained in this life than by natural reason—because grace strengthens the natural intellectual light and divinely forms superior signs—without yet seeing His essence."
-/
theorem thm_I_q12_a13 (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.cognitioPerGratiamPerfectiorQuamNaturalis ∧
    M.gratiaConfortatLumenNaturaleEtSignaFormat ∧
    ¬ M.cognitioPerGratiamInViaEstVisioEssentiae ∧
    M.replyResolvesObjection .I_q12_a13 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a13 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a13 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ12⟩ := hB
  rcases hQ12.2.2.2.2.2.2.2.2.2.2.2.2 with ⟨hPerf, hConf, hNonVis⟩
  exact ⟨hPerf, hConf, hNonVis,
    hDisp.2.2.2.2 .I_q12_a13 .res1 .obj1 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a13 .res2 .obj2 .refutedPremise (by decide),
    hDisp.2.2.2.2 .I_q12_a13 .res3 .obj3 .refutedPremise (by decide)⟩

/-! ## Landmark *Disputatio*, Non-Vacuity, Physics-Invariance & Consistency Theorems -/

/--
@provenance st_id="I.q12.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["VisioBeatifica", "Beatitudo", "SecundumQuid"]
@english_summary "Landmark non-bijective Disputatio theorem for I.q12.a6: 3 objections, 1 Sed contra, and 2 replies where RES_2 simultaneously resolves OBJ_1, OBJ_2, and OBJ_3."
-/
theorem landmark_disputatio_I_q12_a6_non_bijective
    (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    (disputatioOf .I_q12_a6).objectionCount = 3 ∧
    (disputatioOf .I_q12_a6).sedContraCount = 1 ∧
    (disputatioOf .I_q12_a6).replyCount = 2 ∧
    (disputatioOf .I_q12_a6).bijective = false ∧
    M.hasObjection .I_q12_a6 .obj1 ∧
    M.hasObjection .I_q12_a6 .obj2 ∧
    M.hasObjection .I_q12_a6 .obj3 ∧
    M.hasSedContra .I_q12_a6 .sc1 ∧
    M.hasReply .I_q12_a6 .res1 ∧
    M.hasReply .I_q12_a6 .res2 ∧
    ¬ M.hasReply .I_q12_a6 .res3 ∧
    M.replyResolvesObjection .I_q12_a6 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a6 .res2 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a6 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q12_a6 .res2 .obj3 .refutedPremise := by
  have hA6 := thm_I_q12_a6 M hB
  rcases hB.2.1.2.2.2.1 with ⟨hO1, hO2, hO3, hSC, hR1, hR2, _, hNoR3⟩
  exact ⟨rfl, rfl, rfl, rfl, hO1, hO2, hO3, hSC, hR1, hR2, hNoR3,
    hA6.2.2.2.2.2.2.2.1, hA6.2.2.2.2.2.2.2.2.1, hA6.2.2.2.2.2.2.2.2.2.1, hA6.2.2.2.2.2.2.2.2.2.2⟩

/-- Universal *Disputatio* coverage theorem derived from `RespondeoBody`. -/
theorem cluster_disputatio_coverage
    (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M)
    (a : ArticulusCluster) (o : ObjectionTag) (hO : M.hasObjection a o) :
    ∃ r m, M.hasReply a r ∧ M.replyResolvesObjection a r o m :=
  hB.2.1.1 a o hO

/-- `RespondeoBody` actively requires all five isolated bridge premises (`IP-0091`..`IP-0095`). -/
theorem respondeoBody_requires_implicitPremises (M : I_Q09_Q12_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ip.IP_0091_immutabilitas_actus_et_conservatio ∧
    M.ip.IP_0092_mensura_durationis_aeternitas_aevum_tempus ∧
    M.ip.IP_0093_convertibilitas_entis_et_uni ∧
    M.ip.IP_0094_proportionalitas_et_lumen_gloriae ∧
    M.ip.IP_0095_incomprehensibilitas_et_cognitio_sensibilis :=
  hB.1

/-- Suspending `ImplicitPremises` (`suspendedIP`) strictly refutes `RespondeoBody`, proving non-vacuity. -/
theorem suspendedIP_refutes_respondeoBody (M : I_Q09_Q12_DeDeoUnoState) (hSusp : M.ip = suspendedIP) :
    ¬ RespondeoBody M := by
  intro hB
  have h0091 : M.ip.IP_0091_immutabilitas_actus_et_conservatio := hB.1.1
  rw [hSusp] at h0091
  exact h0091

/-- Minimal two-entity witness domain distinguishing `actusPurusDeus` from a creature. -/
private inductive TwoEntity where
  | deusW
  | creaturaW
  deriving DecidableEq, Repr

/-- Minimal constructive witness certifying that `RespondeoBody` is mutually consistent and non-vacuously satisfiable. -/
theorem respondeoBody_consistent : ∃ M : I_Q09_Q12_DeDeoUnoState, RespondeoBody M := by
  let ont : OntologiaPrima TwoEntity := {
    gradus := fun
      | .deusW     => .actusPurusDeus
      | .creaturaW => .substantiaSeparataAngelus
    esseIdemCumEssentia := fun
      | .deusW     => True
      | .creaturaW => False
    habetPotentiamPass := fun
      | .deusW     => False
      | .creaturaW => True
    materiaPrima := fun _ => False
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
      rcases hx with h | h <;> cases x <;> cases h
    inhaerens_actualis := by
      intro x hx
      cases x <;> cases hx
    species_sine_subiecto := by
      intro x hx
      cases x <;> cases hx
  }
  let M : I_Q09_Q12_DeDeoUnoState := {
    ip := defaultIP
    U := TwoEntity
    ontologia := ont
    deus := .deusW
    creaturaExemplum := .creaturaW
    essentiaDei := ⟨.deusW⟩
    esseDei := ⟨.deusW⟩
    naturaDei := ⟨.deusW⟩
    aeternitasDei := .deusW
    distinctioEntisEtUni := ⟨fun _ _ => True, fun r1 r2 => r1 ≠ r2⟩
    ensRatio := ⟨"ens"⟩
    unumRatio := ⟨"unum"⟩
    aeternumQualificatum := ⟨fun x => x = .deusW, fun r x =>
      match r, x with
      | .proprieEtSimpliciter, .deusW => True
      | .perParticipationemEsse, .creaturaW => True
      | _, _ => False⟩
    mediumVisionis := ⟨.deusW, .deusW⟩
    visioneQualificata := ⟨fun _ => False, fun r x =>
      match r, x with
      | .quoadModumReiVisae, .deusW => True
      | _, _ => False⟩
    cognitioNaturalisStatus := ⟨True, False⟩
    hasObjection := fun a o => ∃ r m, (r, o, m) ∈ (disputatioOf a).replyMappings
    hasSedContra := fun a s =>
      match a, s with
      | .I_q10_a1, _ => False
      | _, .sc1 => True
    hasReply := fun a r => ∃ o m, (r, o, m) ∈ (disputatioOf a).replyMappings
    replyResolvesObjection := fun a r o m => (r, o, m) ∈ (disputatioOf a).replyMappings
    estOmninoImmutabilis := fun x => x = .deusW
    moveturAliquoModo := fun x => x ≠ .deusW
    infinitaPlenitudoPerfectionis := fun x => x = .deusW
    solusDeusOmninoImmutabilis := True
    mutabilisSecundumModum := fun x _ => x ≠ .deusW
    mutabilisExPotentiaAlterius := fun x => x ≠ .deusW
    conservatioDivinaUtContinuataActio := True
    definitioAeternitatisBoethiiValida := True
    interminabilisCarensPrincipioEtFine := True
    aeternitasTotaSimulSineSuccessione := True
    perfectaPossessioVitaeImmutabilis := True
    tempusNumerusMotusPriusEtPosterius := True
    estAeternus := fun x => x = .deusW
    aeternitasConsequiturImmutabilitatem := True
    deusEstSuaAeternitas := True
    creaturaEstSuaDuratio := fun x => x = .deusW
    aeternitasProprieInSoloDeo := True
    aeternitasDiffertATempore := True
    differtEssentialiter := fun m1 m2 mode =>
      m1 = .aeternitas ∧ m2 = .tempus ∧ mode = .perSeTotaSimul
    mensuraEssendiPermanens := fun m => m = .aeternitas
    mensuraMotusSuccessiva := fun m => m = .tempus
    aevumMediumInterAeternitatemEtTempus := True
    aevumMensuratEsseIntransmutabileAdiunctum := True
    habetPriusEtPosteriusInSe := fun m => m = .tempus
    compatiturPriusEtPosteriusAdiunctum := fun m => m = .aevum
    estUnumAevumTantum := True
    estUnumTempusTantum := True
    mensuratioPerSimplicissimumGeneris := True
    unumAdditRemSupraEns := False
    unumSignificatEnsIndivisum := True
    unumConvertiturCumEnte := True
    esseCuiuslibetConsistitInIndivisione := True
    unumOpponiturMultis := fun _ => True
    unumPriusMultitudineSecundumRationem := True
    deusEstUnus := True
    pluresDiiPossibiles := False
    probaturUnitasDeiVia := fun _ => True
    deusEstMaximeUnus := True
    deusEstMaximeEns := True
    deusEstMaximeIndivisus := True
    intellectusCreatusPotestVidereEssentiamDei := True
    deusMaximeCognoscibilisInSe := True
    visioDeiNecessariaAdUltimamBeatitudinem := True
    desideriumNaturaleCausaePrimaeNonInane := True
    essentiaDeiVideturPerSpeciemCreatam := False
    essentiaDeiIpsaFitFormaIntelligibilis := True
    requiriturLumenGloriaExPartePotentiae := True
    essentiaDeiVideturOculoCorporeo := False
    deusVideturSensuAutImaginatione := False
    deusVideturSoloIntellectu := True
    intellectusCreatusNaturaliterVidetDeum := False
    cognitumInCognoscenteSecundumModumCognoscentis := True
    cognoscereIpsumEsseSubsistensConnaturalSoliDeo := True
    intellectusCreatusIndigetLumineGloria := True
    lumenGloriaEstDispositioSupernaturalisCreata := True
    beatiEfficiunturDeiformes := True
    unusAlioPerfectiusVidetDeum := True
    diversitasVisionisExLumineGloriaEtCaritate := True
    intellectusCreatusComprehenditDeum := False
    comprehendereEstCognoscereQuantumCognoscibilis := True
    deusInfiniteCognoscibilisEst := True
    lumenGloriaInfinitumInCreatura := False
    vidensDeumCognoscitOmniaQuaeDeusFacitAutPotest := False
    tantoPluraInDeoCognoscunturQuantoPerfectiusVidetur := True
    eaQuaeInDeoVidenturCognoscunturPerAliasSimilitudines := False
    eaQuaeInDeoVidenturPerSolamEssentiamDivinamVidentur := True
    omniaQuaeInDeoVidenturSimulVidentur := True
    omniaQuaeInDeoVidenturSuccessiveVidentur := False
    homoInHacVitaMortaliPotestVidereEssentiamDei := False
    cognitioNaturalisIncipitASensu := True
    ratioNaturalisCognoscitDeumAnEst := True
    ratioNaturalisCognoscitDeiEssentiamQuidEst := False
    cognitioPerGratiamPerfectiorQuamNaturalis := True
    gratiaConfortatLumenNaturaleEtSignaFormat := True
    cognitioPerGratiamInViaEstVisioEssentiae := False
  }
  refine ⟨M, defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      rcases hO with ⟨r, m, hm⟩
      exact ⟨r, m, ⟨o, m, hm⟩, hm⟩
    · intro _ _ _ _ h; exact h
    · intro s h; exact h
    · refine ⟨⟨.res1, .refutedPremise, by decide⟩,
        ⟨.res2, .refutedPremise, by decide⟩,
        ⟨.res2, .refutedPremise, by decide⟩,
        trivial,
        ⟨.obj1, .refutedPremise, by decide⟩,
        ⟨.obj2, .refutedPremise, by decide⟩,
        ?_, ?_⟩
      · intro r hr
        rcases hr with ⟨o, m, hm⟩
        cases r <;> cases o <;> cases m <;> simp [disputatioOf] at hm <;>
          first | exact Or.inl rfl | exact Or.inr rfl
      · intro hr
        rcases hr with ⟨o, m, hm⟩
        cases o <;> cases m <;> simp [disputatioOf] at hm
    · intro _ _ _ _ h; exact h
  · -- CoreQ9_Immutabilitas
    refine ⟨⟨rfl, rfl, by decide, rfl⟩, ⟨trivial, trivial, ?_, by decide, by decide, ?_⟩⟩
    · intro _ h; exact h rfl
    · intro c hc
      cases c with
      | deusW => exact False.elim (hc rfl)
      | creaturaW => exact ⟨by decide, by decide⟩
  · -- CoreQ10_Aeternitas
    refine ⟨⟨trivial, trivial, trivial, trivial, trivial⟩,
      ⟨rfl, trivial, trivial, rfl, ?_⟩,
      ⟨trivial, rfl, trivial, by decide, trivial⟩,
      ⟨trivial, ⟨rfl, rfl, rfl⟩, rfl, rfl⟩,
      ⟨trivial, trivial, rfl, by decide, rfl, by decide, by decide⟩,
      ⟨trivial, trivial, trivial⟩⟩
    intro c hc
    cases c with
    | deusW => exact False.elim (hc rfl)
    | creaturaW => decide
  · -- CoreQ11_Unitas
    refine ⟨⟨id, trivial, trivial, trivial, trivial, by decide⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨trivial, id, fun _ => trivial⟩,
      ⟨trivial, trivial, trivial, rfl, rfl, rfl⟩⟩
  · -- CoreQ12_CognitioDei
    exact ⟨⟨trivial, trivial, trivial, trivial⟩,
      ⟨id, trivial, trivial, rfl⟩,
      ⟨id, id, trivial⟩,
      ⟨id, trivial, trivial⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, id⟩,
      ⟨id, trivial, trivial, id⟩,
      ⟨id, trivial⟩,
      ⟨id, trivial⟩,
      ⟨trivial, id⟩,
      ⟨id, id⟩,
      ⟨trivial, trivial, id, trivial, id⟩,
      ⟨trivial, trivial, id⟩⟩

/--
Physics-invariance certification: `RespondeoBody` remains satisfiable even when 13th-century
`PhysicalCosmology` hypotheses (`IP-PHYS-0091`) fail under `ModernDetachedCosmology`.
-/
theorem respondeoBody_physics_invariant :
    (∃ M : I_Q09_Q12_DeDeoUnoState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesI_Q09_Q12_DeDeoUno.IP_PHYS_0091_motus_caelestis_et_elementa
      ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_consistent, ip_phys_0091_mutabilis.2⟩

end FormalSumma.Adjudicated.I_Q09_Q12_DeDeoUno
