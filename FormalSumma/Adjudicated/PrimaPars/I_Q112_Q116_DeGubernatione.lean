import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q112_Q116_DeGubernatione

/-!
@provenance st_id="I.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Virtus", "Imperium", "Ratio", "Esse", "Essentia", "Natura", "Motus", "Viator", "Voluntarium", "Accidens", "Ens", "Simpliciter", "SecundumQuid", "QuoadSe", "QuoadNos", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "CorpusCaeleste", "SecundumSe"]
@english_summary "Adjudicated formalization of Summa Theologiae Prima Pars, Questions 112-116 (I_Q112_Q116_DeGubernatione, 27 articles): angelic missions (q. 112), angelic guardianship of human viatores (q. 113), demonic assaults and miracle limits (q. 114), corporeal agency, seminal virtues, and celestial causation (q. 115), and fate under Divine Providence (q. 116). Explicitly integrates ImplicitPremisesI_Q112_Q116_DeGubernatione (IP-1121..IP-1125) and all 9 non-bijective Disputatio structures."
-/

namespace FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q112_Q116_DeGubernatione

/-! ## Auxiliary Structural & Disputatio Types -/

/-- Canonical identifiers for all 27 articles in cluster `I_Q112_Q116_DeGubernatione`. -/
inductive ArticulusCluster where
  | I_q112_a1 | I_q112_a2 | I_q112_a3 | I_q112_a4
  | I_q113_a1 | I_q113_a2 | I_q113_a3 | I_q113_a4
  | I_q113_a5 | I_q113_a6 | I_q113_a7 | I_q113_a8
  | I_q114_a1 | I_q114_a2 | I_q114_a3 | I_q114_a4 | I_q114_a5
  | I_q115_a1 | I_q115_a2 | I_q115_a3 | I_q115_a4 | I_q115_a5 | I_q115_a6
  | I_q116_a1 | I_q116_a2 | I_q116_a3 | I_q116_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q112_a1 => ⟨"I.q112.a1"⟩
  | .I_q112_a2 => ⟨"I.q112.a2"⟩
  | .I_q112_a3 => ⟨"I.q112.a3"⟩
  | .I_q112_a4 => ⟨"I.q112.a4"⟩
  | .I_q113_a1 => ⟨"I.q113.a1"⟩
  | .I_q113_a2 => ⟨"I.q113.a2"⟩
  | .I_q113_a3 => ⟨"I.q113.a3"⟩
  | .I_q113_a4 => ⟨"I.q113.a4"⟩
  | .I_q113_a5 => ⟨"I.q113.a5"⟩
  | .I_q113_a6 => ⟨"I.q113.a6"⟩
  | .I_q113_a7 => ⟨"I.q113.a7"⟩
  | .I_q113_a8 => ⟨"I.q113.a8"⟩
  | .I_q114_a1 => ⟨"I.q114.a1"⟩
  | .I_q114_a2 => ⟨"I.q114.a2"⟩
  | .I_q114_a3 => ⟨"I.q114.a3"⟩
  | .I_q114_a4 => ⟨"I.q114.a4"⟩
  | .I_q114_a5 => ⟨"I.q114.a5"⟩
  | .I_q115_a1 => ⟨"I.q115.a1"⟩
  | .I_q115_a2 => ⟨"I.q115.a2"⟩
  | .I_q115_a3 => ⟨"I.q115.a3"⟩
  | .I_q115_a4 => ⟨"I.q115.a4"⟩
  | .I_q115_a5 => ⟨"I.q115.a5"⟩
  | .I_q115_a6 => ⟨"I.q115.a6"⟩
  | .I_q116_a1 => ⟨"I.q116.a1"⟩
  | .I_q116_a2 => ⟨"I.q116.a2"⟩
  | .I_q116_a3 => ⟨"I.q116.a3"⟩
  | .I_q116_a4 => ⟨"I.q116.a4"⟩

/-- Objection tags up to the maximum objection count in this cluster (5 in `I.q115.a1`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad quartum`) up to the maximum reply count in this cluster (4). -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4
  deriving DecidableEq, Repr

/-- `Sed contra` tag (every article in qq. 112–116 has 1 `Sed contra`). -/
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

/-- The nine angelic orders across the three Dionysian hierarchies (`I.q112.a2`–`a.4`, `I.q113.a3`). -/
inductive OrdoAngelicus where
  | seraphim
  | cherubim
  | throni
  | dominationes
  | virtutes
  | potestates
  | principatus
  | archangeli
  | angeli
  deriving DecidableEq, Repr

/-- Whether an angelic order is dispatched to external corporeal ministry (`I.q112.a2`, `I.q112.a4`). -/
def ordoEstMinisterialis : OrdoAngelicus → Bool
  | .seraphim     => false
  | .cherubim     => false
  | .throni       => false
  | .dominationes => false
  | .virtutes     => true
  | .potestates   => true
  | .principatus  => true
  | .archangeli   => true
  | .angeli       => true

/-- Fourfold ordered strata of *rationes seminales* (`I.q115.a2`). -/
inductive StratumRationisSeminalis where
  | rationesIdealesInVerbo
  | elementaPrimordialia
  | creaturaeDerivatae
  | seminaBiologica
  deriving DecidableEq, Repr

/-- Scholastic qualification respects (`secundum quid`) deployed across qq. 112–116. -/
inductive RespectusGubernationis where
  | visioEssentiaeDivinae
  | receptioImmediataSecretorum
  | ordinatioDivinaImpugnationis
  | mirabileQuoadNos
  | causaPerAccidens
  | necessitasExSuppositione
  deriving DecidableEq, Repr

/-- Pure data record describing the many-to-many *Disputatio* topology of one article. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  directRespObjs : List ObjectionTag
  replyMappings  : List (ReplyTag × ObjectionTag × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* signature for all 27 articles in `I_Q112_Q116_DeGubernatione`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q112_a1 => ⟨.I_q112_a1, 4, 1, 4, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q112_a2 => ⟨.I_q112_a2, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)]⟩
  | .I_q112_a3 => ⟨.I_q112_a3, 4, 1, 2, false, [.obj1, .obj2],
      [(.res1, .obj3, .refutedPremise), (.res2, .obj4, .refutedPremise)]⟩
  | .I_q112_a4 => ⟨.I_q112_a4, 2, 1, 2, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .distinguishedSecundumQuid)]⟩
  | .I_q113_a1 => ⟨.I_q113_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q113_a2 => ⟨.I_q113_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q113_a3 => ⟨.I_q113_a3, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q113_a4 => ⟨.I_q113_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q113_a5 => ⟨.I_q113_a5, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q113_a6 => ⟨.I_q113_a6, 3, 1, 1, false, [.obj1, .obj2],
      [(.res1, .obj3, .refutedPremise)]⟩
  | .I_q113_a7 => ⟨.I_q113_a7, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)]⟩
  | .I_q113_a8 => ⟨.I_q113_a8, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩
  | .I_q114_a1 => ⟨.I_q114_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q114_a2 => ⟨.I_q114_a2, 3, 1, 2, false, [.obj1],
      [(.res1, .obj2, .refutedPremise), (.res2, .obj3, .refutedPremise)]⟩
  | .I_q114_a3 => ⟨.I_q114_a3, 3, 1, 2, false, [.obj1],
      [(.res1, .obj2, .refutedPremise), (.res2, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q114_a4 => ⟨.I_q114_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q114_a5 => ⟨.I_q114_a5, 2, 1, 0, false, [.obj1, .obj2], []⟩
  | .I_q115_a1 => ⟨.I_q115_a1, 5, 1, 4, false, [.obj2],
      [(.res1, .obj1, .concededSecundumQuid), (.res2, .obj3, .distinguishedSecundumQuid),
       (.res3, .obj4, .distinguishedSecundumQuid), (.res4, .obj5, .refutedPremise)]⟩
  | .I_q115_a2 => ⟨.I_q115_a2, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)]⟩
  | .I_q115_a3 => ⟨.I_q115_a3, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise), (.res4, .obj4, .refutedPremise)]⟩
  | .I_q115_a4 => ⟨.I_q115_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q115_a5 => ⟨.I_q115_a5, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q115_a6 => ⟨.I_q115_a6, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q116_a1 => ⟨.I_q116_a1, 2, 1, 1, false, [.obj1],
      [(.res1, .obj2, .refutedPremise)]⟩
  | .I_q116_a2 => ⟨.I_q116_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q116_a3 => ⟨.I_q116_a3, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩
  | .I_q116_a4 => ⟨.I_q116_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise), (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩

/-! ## Canonical Carrier State (`I_Q112_Q116_DeGubernationeState`) -/

/--
@provenance st_id="I.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Virtus", "Imperium", "Viator", "Voluntarium", "Natura", "Motus", "CorpusCaeleste"]
@english_summary "Open canonical state record for ST I, qq. 112-116 (27 articles). All substantive Thomistic claims and Disputatio soundness laws are deferred to RespondeoBody so a separate Verifier can instantiate the record over Ω₀ and flip individual fields to build counterfeit-satisfiable mutants."
-/
structure I_Q112_Q116_DeGubernationeState where
  -- Explicit isolated bridge assumptions (`IP-1121`..`IP-1125`)
  ip : ImplicitPremisesI_Q112_Q116_DeGubernatione
  -- Kernel metaphysical, modal, and conceptual anchors
  U                   : Type
  ontologia           : OntologiaPrima U
  ordoModalis         : OrdoModalis
  deus                : U
  angelusCustos       : U
  angelusSupremus     : U
  angelusMinistrans   : U
  homoViator          : U
  daemon              : U
  corpusInferius      : U
  corpusCaeleste      : U
  providentiaOrd      : U
  fatumOrd            : U
  distinctioProvFatum : DistinctioReEtRatione U
  -- Many-to-many Disputatio interface
  hasObjection            : ArticulusCluster → ObjectionTag → Prop
  hasSedContra            : ArticulusCluster → SedContraTag → Prop
  hasReply                : ArticulusCluster → ReplyTag → Prop
  replyResolvesObjection  : ArticulusCluster → ReplyTag → ObjectionTag → ResolutionMode → Prop
  directRespondeoResolves : ArticulusCluster → ObjectionTag → Prop
  -- Question 112: De missione angelorum (aa. 1-4)
  aliquiAngeliMittuntur                  : Prop
  missioEstMinisteriumSubImperioDei      : Prop
  virtusAngelicaFinitaApplicaturCorpori  : Prop
  missioNonObscuratContemplationem       : Prop
  omnesAngeliMittuntur                   : Prop
  primaHierarchiaNonMittiturExterius     : Prop
  angelusAssisterePred                   : QualifiedPred U RespectusGubernationis
  omnesBeatiAssistuntSecundumQuid        : Prop
  supremiAssistuntSimpliciter            : Prop
  ordoMittitur                           : OrdoAngelicus → Prop
  ordoGratiaeNonPraetermittitur          : Prop
  -- Question 113: De custodia angelorum (aa. 1-8)
  hominesAbAngelisCustodiuntur           : Prop
  variabileRegiturPerImmutabile          : Prop
  singulisHominibusSinguliAngeliCustodes : Prop
  animaRationalisIndividueIncorruptibilis : Prop
  custodiaPertinetAdUltimumOrdinem       : Prop
  omniHominiInViaEstAngelusCustos        : Prop
  statusCustodiae                        : StatusViae
  comprehensoresNonIndigentCustodia      : Prop
  custodiaIncipitANativitate             : Prop
  inUteroCustoditurPerMatrisAngelum      : Prop
  angelusCustosNumquamTotaliterDeserit   : Prop
  angelusDoleatDePerditioneCustoditi     : Prop
  voluntasBeatiAdhaeretIustitiaeDivinae  : Prop
  interAngelosEstDiscordiaVoluntatis     : Prop
  resistentiaSignificatConsultationem    : Prop
  -- Question 114: De impugnatione daemonum (aa. 1-5)
  hominesADaemonibusImpugnantur          : Prop
  malitiaImpugnationisADaemone           : Prop
  ordinatioImpugnationisADeo             : Prop
  tentareAdMalumPropriumDiaboli          : Prop
  deusTentatAdManifestationemVirtutis    : Prop
  causalitasDiaboliInOmnePeccatum        : CausalitasModus
  omniaPeccataPerSeExDaemone             : Prop
  actusHumanusPotestPeccareSineDaemone   : GenusActus → Prop
  daemonesPossuntVeraMiraculaSimpliciter : Prop
  prodigiaDaemonumMirabiliaQuoadNos      : PerSeNotumStatus
  prodigiaDaemonumPerRationesSeminales   : Prop
  daemonSuperatusExHocArceturSemper      : Prop
  impugnatioCoerceturExClementiaDivina   : Prop
  -- Question 115: De actione creaturae corporeae (aa. 1-6)
  aliquodCorpusEstActivum                : Prop
  agereSequiturEsseInActu                : Prop
  solaMateriaPrimaPurePassiva            : Prop
  formaSubstantialisAgitPerQualitates    : Prop
  occasionalismusEtAtomismusRefutati     : Prop
  rationesSeminalesInCorporibus          : StratumRationisSeminalis → Prop
  corporaCaelestiaCausaGenerationis      : Prop
  corporaCaelestiaAguntPerMotumLocalem   : Prop
  corporaCaelestiaCausaDirectaActusHum   : Prop
  corporaCaelestiaAguntPerAccidensPass   : Prop
  intellectusEtVoluntasImmunitasACorpore : Prop
  daemonesSubdunturActioniCaelesti       : Prop
  daemonesSuntSubstantiaeIncorporeae     : Prop
  corporaCaelestiaImponuntNecessitatem   : Prop
  effectusCorporalesContingentes         : Prop
  -- Question 116: De fato (aa. 1-4)
  fatumAstrologicumNecessariumEst        : Prop
  ensPerAccidensHabetCausamPerSe         : Prop
  fatumUtOrdinatioCausarumSecundarumEst  : Prop
  fatumEstInRebusCreatis                 : Prop
  providentiaEstInIntellectuDivino       : Prop
  fatumImmobileExParteSecundarumCausarum : Prop
  fatumImmobileExSuppositioneProvidentiae : Prop
  fatumNonImponitNecessitatemAbsolutam   : Prop
  omniaSubsuntFato                       : Prop
  eaQuaeFiuntPerSecundasCausasSubsuntFato : Prop
  immediataDivinaSupraFatum              : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-1121`..`IP-1125`) are engaged in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  M.ip.ip_1121_missio_ministerialis_et_ordo_gratiae_non_praetermissus ∧
  M.ip.ip_1122_regula_immota_custodia_viatoris_et_concordia_beatorum ∧
  M.ip.ip_1123_impugnatio_causa_per_accidens_et_terminus_miraculi ∧
  M.ip.ip_1124_actio_corporis_contra_occasionalismum_et_rationes_seminales ∧
  M.ip.ip_1125_ens_per_accidens_fatum_et_necessitas_suppositionalis

/-- Packet-faithful *Disputatio* specification for a single article `a`. -/
def DisputatioArticuli (M : I_Q112_Q116_DeGubernationeState) (a : ArticulusCluster) : Prop :=
  (∀ o, M.hasObjection a o ↔
    o ∈ (disputatioOf a).directRespObjs ∨
    ∃ r m, (r, o, m) ∈ (disputatioOf a).replyMappings) ∧
  (∀ s, M.hasSedContra a s ↔ s = .sc1) ∧
  (∀ r, M.hasReply a r ↔ ∃ o m, (r, o, m) ∈ (disputatioOf a).replyMappings) ∧
  (∀ r o m, M.replyResolvesObjection a r o m ↔ (r, o, m) ∈ (disputatioOf a).replyMappings) ∧
  (∀ o, M.directRespondeoResolves a o ↔ o ∈ (disputatioOf a).directRespObjs)

/-- Many-to-many *Disputatio* soundness across all 27 articles, explicitly covering all 9 non-bijective articles. -/
def DisputatioWellFormed (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolvesObjection a r o m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a, DisputatioArticuli M a)

/-- Core Thomistic theses of Question 112: *De missione angelorum* (`I.q112.a1`–`I.q112.a4`). -/
def CoreQ112_MissioAngelorum (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  -- a.1: Angels sent in ministry under divine imperium
  M.aliquiAngeliMittuntur ∧
  M.missioEstMinisteriumSubImperioDei ∧
  M.virtusAngelicaFinitaApplicaturCorpori ∧
  M.missioNonObscuratContemplationem ∧
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.ontologia.gradus M.angelusMinistrans = GradusEntis.substantiaSeparataAngelus ∧
  -- a.2: Not all angels are sent; highest hierarchy remains in immediate divine presence
  ¬ M.omnesAngeliMittuntur ∧
  M.primaHierarchiaNonMittiturExterius ∧
  -- a.3: Simpliciter vs. secundum quid distinction on assistere vs. ministrare
  M.supremiAssistuntSimpliciter ∧
  M.omnesBeatiAssistuntSecundumQuid ∧
  M.angelusAssisterePred.simpliciter M.angelusSupremus ∧
  ¬ M.angelusAssisterePred.simpliciter M.angelusMinistrans ∧
  M.angelusAssisterePred.secundumQuid .visioEssentiaeDivinae M.angelusMinistrans ∧
  -- a.4: Five lower orders sent (Dominations command); order of grace never bypassed
  M.ordoGratiaeNonPraetermittitur ∧
  (∀ ord : OrdoAngelicus, M.ordoMittitur ord ↔ ordoEstMinisterialis ord = true)

/-- Core Thomistic theses of Question 113: *De custodia angelorum* (`I.q113.a1`–`I.q113.a8`). -/
def CoreQ113_CustodiaAngelorum (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  -- a.1-a.3: Immovable-to-movable governance; individual guardian from lowest order
  M.hominesAbAngelisCustodiuntur ∧
  M.variabileRegiturPerImmutabile ∧
  M.singulisHominibusSinguliAngeliCustodes ∧
  M.animaRationalisIndividueIncorruptibilis ∧
  M.custodiaPertinetAdUltimumOrdinem ∧
  M.ontologia.gradus M.angelusCustos = GradusEntis.substantiaSeparataAngelus ∧
  M.ontologia.gradus M.homoViator = GradusEntis.substantiaCompositaRationalis ∧
  -- a.4-a.6: Guardianship of all viatores from birth, never wholly forsaken
  M.omniHominiInViaEstAngelusCustos ∧
  M.statusCustodiae = StatusViae.inVia ∧
  M.comprehensoresNonIndigentCustodia ∧
  M.custodiaIncipitANativitate ∧
  M.inUteroCustoditurPerMatrisAngelum ∧
  M.angelusCustosNumquamTotaliterDeserit ∧
  -- a.7-a.8: No angelic grief or discord of wills
  ¬ M.angelusDoleatDePerditioneCustoditi ∧
  M.voluntasBeatiAdhaeretIustitiaeDivinae ∧
  ¬ M.interAngelosEstDiscordiaVoluntatis ∧
  M.resistentiaSignificatConsultationem

/-- Core Thomistic theses of Question 114: *De impugnatione daemonum* (`I.q114.a1`–`I.q114.a5`). -/
def CoreQ114_ImpugnatioDaemonum (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  -- a.1-a.2: Malice vs. divine ordinatio; proper sense of tentare
  M.hominesADaemonibusImpugnantur ∧
  M.malitiaImpugnationisADaemone ∧
  M.ordinatioImpugnationisADeo ∧
  M.tentareAdMalumPropriumDiaboli ∧
  M.deusTentatAdManifestationemVirtutis ∧
  -- a.3: Per accidens (Fall) vs. per se causation of sin
  M.causalitasDiaboliInOmnePeccatum = CausalitasModus.perAccidens ∧
  ¬ M.omniaPeccataPerSeExDaemone ∧
  M.actusHumanusPotestPeccareSineDaemone GenusActus.actusHumanus ∧
  -- a.4-a.5: No true miracles simpliciter; restraint by divine clemency
  ¬ M.daemonesPossuntVeraMiraculaSimpliciter ∧
  M.prodigiaDaemonumMirabiliaQuoadNos.quoadSe ∧
  ¬ M.prodigiaDaemonumMirabiliaQuoadNos.quoadNos ∧
  M.prodigiaDaemonumPerRationesSeminales ∧
  ¬ M.daemonSuperatusExHocArceturSemper ∧
  M.impugnatioCoerceturExClementiaDivina

/-- Core Thomistic theses of Question 115: *De actione creaturae corporeae* (`I.q115.a1`–`I.q115.a6`). -/
def CoreQ115_ActioCreaturaeCorporeae (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  -- a.1-a.2: Authentic corporeal agency and fourfold seminal virtues
  M.aliquodCorpusEstActivum ∧
  M.agereSequiturEsseInActu ∧
  M.solaMateriaPrimaPurePassiva ∧
  M.formaSubstantialisAgitPerQualitates ∧
  M.occasionalismusEtAtomismusRefutati ∧
  (∀ s : StratumRationisSeminalis, M.rationesSeminalesInCorporibus s) ∧
  -- a.3-a.6: Celestial causation (gated behind PhysicalCosmology), immunity of intellect/will and demons, non-necessitation
  (∀ C : PhysicalCosmology, C.motusOrbiumCaelestium ∧ C.corpusCaelesteIncorruptibile →
    M.corporaCaelestiaCausaGenerationis ∧ M.corporaCaelestiaAguntPerMotumLocalem) ∧
  ¬ M.corporaCaelestiaCausaDirectaActusHum ∧
  (∀ C : PhysicalCosmology, C.motusOrbiumCaelestium ∧ C.corpusCaelesteIncorruptibile →
    M.corporaCaelestiaAguntPerAccidensPass) ∧
  M.intellectusEtVoluntasImmunitasACorpore ∧
  ¬ M.daemonesSubdunturActioniCaelesti ∧
  M.daemonesSuntSubstantiaeIncorporeae ∧
  M.ontologia.gradus M.daemon = GradusEntis.substantiaSeparataAngelus ∧
  ¬ M.corporaCaelestiaImponuntNecessitatem ∧
  M.effectusCorporalesContingentes ∧
  ¬ M.ordoModalis.necessariumAbsolute M.effectusCorporalesContingentes ∧
  M.ontologia.gradus M.corpusInferius = GradusEntis.substantiaCorporeaBruta ∧
  M.ontologia.gradus M.corpusCaeleste = GradusEntis.substantiaCorporeaBruta

/-- Core Thomistic theses of Question 116: *De fato* (`I.q116.a1`–`I.q116.a4`). -/
def CoreQ116_DeFato (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  -- a.1: Rejection of astrological fate and ens per accidens per se cause; affirmation of ordered second causes
  ¬ M.fatumAstrologicumNecessariumEst ∧
  ¬ M.ensPerAccidensHabetCausamPerSe ∧
  M.fatumUtOrdinatioCausarumSecundarumEst ∧
  -- a.2: Providence (God) vs. Fate (created second causes) — idem re, differens ratione
  M.fatumEstInRebusCreatis ∧
  M.providentiaEstInIntellectuDivino ∧
  M.distinctioProvFatum.idemRe M.providentiaOrd M.fatumOrd ∧
  M.distinctioProvFatum.differensRatione M.providentiaOrd M.fatumOrd ∧
  -- a.3: Mutable in second causes, immobile ex suppositione (never absolute necessity)
  ¬ M.fatumImmobileExParteSecundarumCausarum ∧
  M.fatumImmobileExSuppositioneProvidentiae ∧
  M.fatumNonImponitNecessitatemAbsolutam ∧
  M.ordoModalis.necessariumExSuppositione M.fatumImmobileExSuppositioneProvidentiae ∧
  ¬ M.ordoModalis.necessariumAbsolute M.fatumImmobileExParteSecundarumCausarum ∧
  -- a.4: Mediated effects fall under fate; immediate divine acts transcend fate
  ¬ M.omniaSubsuntFato ∧
  M.eaQuaeFiuntPerSecundasCausasSubsuntFato ∧
  M.immediataDivinaSupraFatum

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q112_Q116_DeGubernatione`.
Conjoins the five explicit bridge premises (`IP-1121`..`IP-1125`), full packet-faithful
many-to-many *Disputatio* soundness (incl. all 9 non-bijective articles), and all doctrinal
theses across ST I, qq. 112–116.
-/
def RespondeoBody (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ112_MissioAngelorum M ∧
  CoreQ113_CustodiaAngelorum M ∧
  CoreQ114_ImpugnatioDaemonum M ∧
  CoreQ115_ActioCreaturaeCorporeae M ∧
  CoreQ116_DeFato M

/-! ## Per-Article Proved Theorems (27 Articles) -/

/--
@provenance st_id="I.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Imperium", "Virtus", "Motus"]
@english_summary "Angels are sent in ministry as intelligent instruments under God's command, applying finite angelic power anew to a corporeal creature without obscuring contemplation."
-/
theorem thm_I_q112_a1 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.aliquiAngeliMittuntur ∧
    M.missioEstMinisteriumSubImperioDei ∧
    M.virtusAngelicaFinitaApplicaturCorpori ∧
    M.missioNonObscuratContemplationem ∧
    M.ontologia.gradus M.angelusMinistrans = GradusEntis.substantiaSeparataAngelus ∧
    M.replyResolvesObjection .I_q112_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q112_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q112_a1 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q112_a1 .res4 .obj4 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, h112, _, _, _, _⟩ := hB
  have hD := (hDisp.2 .I_q112_a1).2.2.2.1
  refine ⟨h112.1, h112.2.1, h112.2.2.1, h112.2.2.2.1, h112.2.2.2.2.2.1, ?_, ?_, ?_, ?_⟩
  · exact (hD .res1 .obj1 .distinguishedSecundumQuid).mpr (by decide)
  · exact (hD .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hD .res3 .obj3 .refutedPremise).mpr (by decide)
  · exact (hD .res4 .obj4 .distinguishedSecundumQuid).mpr (by decide)

/--
@provenance st_id="I.q112.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Imperium", "Virtus"]
@english_summary "Not all angels are sent in external ministry; the highest angelic hierarchy remains in immediate divine presence rather than executing exterior corporeal missions."
-/
theorem thm_I_q112_a2 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.omnesAngeliMittuntur ∧
    M.primaHierarchiaNonMittiturExterius ∧
    ¬ M.ordoMittitur .seraphim ∧
    ¬ M.ordoMittitur .cherubim ∧
    ¬ M.ordoMittitur .throni ∧
    M.replyResolvesObjection .I_q112_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q112_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q112_a2 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q112_a2 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, h112, _, _, _, _⟩ := hB
  rcases h112 with ⟨_, _, _, _, _, _, hNotAll, hPrima, _, _, _, _, _, _, hOrd⟩
  have hD := (hDisp.2 .I_q112_a2).2.2.2.1
  refine ⟨hNotAll, hPrima, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h; have := (hOrd .seraphim).mp h; cases this
  · intro h; have := (hOrd .cherubim).mp h; cases this
  · intro h; have := (hOrd .throni).mp h; cases this
  · exact (hD .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hD .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hD .res3 .obj3 .refutedPremise).mpr (by decide)
  · exact (hD .res4 .obj4 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q112.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "SubstantiaSeparataAngelus"]
@english_summary "Non-bijective Disputatio (4 OBJ, 2 RES, DirectResp OBJ_1, OBJ_2): via IP-1121 distinguo, administered angels do not assist simpliciter in receiving divine secrets directly, yet every beatified angel assists secundum quid by seeing God's essence."
-/
theorem thm_I_q112_a3 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.supremiAssistuntSimpliciter ∧
    M.omnesBeatiAssistuntSecundumQuid ∧
    ¬ M.angelusAssisterePred.simpliciter M.angelusMinistrans ∧
    M.angelusAssisterePred.secundumQuid .visioEssentiaeDivinae M.angelusMinistrans ∧
    M.directRespondeoResolves .I_q112_a3 .obj1 ∧
    M.directRespondeoResolves .I_q112_a3 .obj2 ∧
    M.replyResolvesObjection .I_q112_a3 .res1 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q112_a3 .res2 .obj4 .refutedPremise := by
  obtain ⟨hIP, hDisp, h112, _, _, _, _⟩ := hB
  rcases h112 with ⟨_, _, _, _, _, _, _, _, hSup, hSecAll, _, hNotSimp, hSec, _⟩
  have hDist := M.ip.bridge_ip_1121_assistere_vs_ministrare hIP.1
    M.angelusAssisterePred M.angelusMinistrans .visioEssentiaeDivinae hNotSimp hSec
  have hDir := (hDisp.2 .I_q112_a3).2.2.2.2
  have hRep := (hDisp.2 .I_q112_a3).2.2.2.1
  refine ⟨hSup, hSecAll, hDist.1, hDist.2, ?_, ?_, ?_, ?_⟩
  · exact (hDir .obj1).mpr (by decide)
  · exact (hDir .obj2).mpr (by decide)
  · exact (hRep .res1 .obj3 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj4 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q112.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Imperium", "SubstantiaSeparataAngelus"]
@english_summary "Among the second hierarchy, Dominations command rather than being sent, while the five lower orders execute missions; because the angelic hierarchy rests on grace, superior orders are never bypassed."
-/
theorem thm_I_q112_a4 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.ordoGratiaeNonPraetermittitur ∧
    ¬ M.ordoMittitur .dominationes ∧
    M.ordoMittitur .virtutes ∧
    M.ordoMittitur .potestates ∧
    M.ordoMittitur .principatus ∧
    M.ordoMittitur .archangeli ∧
    M.ordoMittitur .angeli ∧
    M.replyResolvesObjection .I_q112_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q112_a4 .res2 .obj2 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, h112, _, _, _, _⟩ := hB
  rcases h112 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hGratia, hOrd⟩
  have hRep := (hDisp.2 .I_q112_a4).2.2.2.1
  refine ⟨hGratia, ?_, (hOrd .virtutes).mpr rfl, (hOrd .potestates).mpr rfl,
    (hOrd .principatus).mpr rfl, (hOrd .archangeli).mpr rfl, (hOrd .angeli).mpr rfl, ?_, ?_⟩
  · intro h; have := (hOrd .dominationes).mp h; cases this
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .distinguishedSecundumQuid).mpr (by decide)

/--
@provenance st_id="I.q113.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Viator", "Motus", "Ratio"]
@english_summary "Human beings are guarded by angels because in Divine Providence variable and mutable creatures are governed through immovable spiritual substances."
-/
theorem thm_I_q113_a1 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.hominesAbAngelisCustodiuntur ∧
    M.variabileRegiturPerImmutabile ∧
    M.ontologia.gradus M.angelusCustos ≠ GradusEntis.actusPurusDeus ∧
    M.replyResolvesObjection .I_q113_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q113_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q113_a1 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, h113, _, _, _⟩ := hB
  rcases h113 with ⟨hCust, hVar, _, _, _, hAngGrad, _⟩
  have hSep := (M.ip.bridge_ip_1122_custodia_status_viae hIP.2.1).2.2
    M.ontologia M.angelusCustos hAngGrad
  have hRep := (hDisp.2 .I_q113_a1).2.2.2.1
  refine ⟨hCust, hVar, hSep.1, ?_, ?_, ?_⟩
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q113.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Essentia", "Natura"]
@english_summary "Each individual human being has a single guardian angel appointed, because each human rational soul is individually incorruptible rather than preserved merely in species."
-/
theorem thm_I_q113_a2 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.singulisHominibusSinguliAngeliCustodes ∧
    M.animaRationalisIndividueIncorruptibilis ∧
    M.ontologia.gradus M.angelusCustos ≠ M.ontologia.gradus M.homoViator ∧
    M.replyResolvesObjection .I_q113_a2 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q113_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q113_a2 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, h113, _, _, _⟩ := hB
  rcases h113 with ⟨_, _, hSing, hAnima, _, hAngGrad, hHomGrad, _⟩
  have hSep := (M.ip.bridge_ip_1122_custodia_status_viae hIP.2.1).2.2
    M.ontologia M.angelusCustos hAngGrad
  have hRep := (hDisp.2 .I_q113_a2).2.2.2.1
  refine ⟨hSing, hAnima, ?_, ?_, ?_, ?_⟩
  · rw [hHomGrad]; exact hSep.2
  · exact (hRep .res1 .obj1 .distinguishedSecundumQuid).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q113.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Virtus"]
@english_summary "Individual human guardianship is executed by the lowest order of angels (Angeli), while higher orders cooperate universally by illumination and command."
-/
theorem thm_I_q113_a3 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.custodiaPertinetAdUltimumOrdinem ∧
    M.ordoMittitur .angeli ∧
    M.replyResolvesObjection .I_q113_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q113_a3 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q113_a3 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, h112, h113, _, _, _⟩ := hB
  rcases h112 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hOrd⟩
  rcases h113 with ⟨_, _, _, _, hUlt, _⟩
  have hRep := (hDisp.2 .I_q113_a3).2.2.2.1
  refine ⟨hUlt, (hOrd .angeli).mpr rfl, ?_, ?_, ?_⟩
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q113.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Viator", "Ratio"]
@english_summary "Every human being in the pilgrim state (StatusViae.inVia) is assigned a guardian angel, distinguished via IP-1122 from the final states of beatitude and damnation."
-/
theorem thm_I_q113_a4 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.omniHominiInViaEstAngelusCustos ∧
    M.statusCustodiae = StatusViae.inVia ∧
    M.statusCustodiae ≠ StatusViae.comprehensorBeatus ∧
    M.statusCustodiae ≠ StatusViae.damnatus ∧
    M.comprehensoresNonIndigentCustodia ∧
    M.replyResolvesObjection .I_q113_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q113_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q113_a4 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, h113, _, _, _⟩ := hB
  rcases h113 with ⟨_, _, _, _, _, _, _, hOmni, hStat, hComp, _⟩
  have hViae := M.ip.bridge_ip_1122_custodia_status_viae hIP.2.1
  have hRep := (hDisp.2 .I_q113_a4).2.2.2.1
  refine ⟨hOmni, hStat, ?_, ?_, hComp, ?_, ?_, ?_⟩
  · rw [hStat]; exact hViae.1
  · rw [hStat]; exact hViae.2.1
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q113.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Viator"]
@english_summary "A guardian angel is appointed to a human being from birth as a distinct individual, whereas in the womb the child is guarded through the mother's angel."
-/
theorem thm_I_q113_a5 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.custodiaIncipitANativitate ∧
    M.inUteroCustoditurPerMatrisAngelum ∧
    M.replyResolvesObjection .I_q113_a5 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q113_a5 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q113_a5 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, h113, _, _, _⟩ := hB
  rcases h113 with ⟨_, _, _, _, _, _, _, _, _, _, hNat, hUtero, _⟩
  have hRep := (hDisp.2 .I_q113_a5).2.2.2.1
  refine ⟨hNat, hUtero, ?_, ?_, ?_⟩
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q113.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Viator", "SubstantiaSeparataAngelus"]
@english_summary "Non-bijective Disputatio (3 OBJ, 1 RES, DirectResp OBJ_1, OBJ_2): the guardian angel never wholly forsakes a pilgrim (inVia), even when permitting tribulation in accord with divine justice."
-/
theorem thm_I_q113_a6 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.angelusCustosNumquamTotaliterDeserit ∧
    M.directRespondeoResolves .I_q113_a6 .obj1 ∧
    M.directRespondeoResolves .I_q113_a6 .obj2 ∧
    M.replyResolvesObjection .I_q113_a6 .res1 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, h113, _, _, _⟩ := hB
  rcases h113 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hNumq, _⟩
  have hDir := (hDisp.2 .I_q113_a6).2.2.2.2
  have hRep := (hDisp.2 .I_q113_a6).2.2.2.1
  refine ⟨hNumq, ?_, ?_, ?_⟩
  · exact (hDir .obj1).mpr (by decide)
  · exact (hDir .obj2).mpr (by decide)
  · exact (hRep .res1 .obj3 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q113.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid"]
@english_summary "Guardian angels do not grieve over the sins or perdition of those they guard, because their blessed wills cleave simpliciter to the order of divine justice."
-/
theorem thm_I_q113_a7 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.angelusDoleatDePerditioneCustoditi ∧
    M.voluntasBeatiAdhaeretIustitiaeDivinae ∧
    M.replyResolvesObjection .I_q113_a7 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q113_a7 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q113_a7 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q113_a7 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, h113, _, _, _⟩ := hB
  rcases h113 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hNoDol, hVol, _⟩
  have hRep := (hDisp.2 .I_q113_a7).2.2.2.1
  refine ⟨hNoDol, hVol, ?_, ?_, ?_, ?_⟩
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)
  · exact (hRep .res4 .obj4 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q113.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntarium", "SubstantiaSeparataAngelus", "Ratio"]
@english_summary "Non-bijective Disputatio (3 OBJ, 0 RES, DirectResp OBJ_1, OBJ_2, OBJ_3): there is no discord of will among good angels; apparent angelic resistance signifies consulting divine wisdom over conflicting human merits."
-/
theorem thm_I_q113_a8 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.interAngelosEstDiscordiaVoluntatis ∧
    M.resistentiaSignificatConsultationem ∧
    (∀ r, ¬ M.hasReply .I_q113_a8 r) ∧
    M.directRespondeoResolves .I_q113_a8 .obj1 ∧
    M.directRespondeoResolves .I_q113_a8 .obj2 ∧
    M.directRespondeoResolves .I_q113_a8 .obj3 := by
  obtain ⟨_, hDisp, _, h113, _, _, _⟩ := hB
  rcases h113 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNoDisc, hRes⟩
  have hHasRep := (hDisp.2 .I_q113_a8).2.2.1
  have hDir := (hDisp.2 .I_q113_a8).2.2.2.2
  refine ⟨hNoDisc, hRes, ?_, ?_, ?_, ?_⟩
  · intro r hr
    rcases (hHasRep r).mp hr with ⟨_, _, hMem⟩
    cases hMem
  · exact (hDir .obj1).mpr (by decide)
  · exact (hDir .obj2).mpr (by decide)
  · exact (hDir .obj3).mpr (by decide)

/--
@provenance st_id="I.q114.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntarium", "Ratio"]
@english_summary "Men are assailed by demons: the malice of temptation proceeds from the demon's envy, whereas its ordinatio to man's testing and exercise in virtue proceeds from God."
-/
theorem thm_I_q114_a1 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.hominesADaemonibusImpugnantur ∧
    M.malitiaImpugnationisADaemone ∧
    M.ordinatioImpugnationisADeo ∧
    M.replyResolvesObjection .I_q114_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q114_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q114_a1 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, h114, _, _⟩ := hB
  have hRep := (hDisp.2 .I_q114_a1).2.2.2.1
  refine ⟨h114.1, h114.2.1, h114.2.2.1, ?_, ?_, ?_⟩
  · exact (hRep .res1 .obj1 .distinguishedSecundumQuid).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q114.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Voluntarium"]
@english_summary "Non-bijective Disputatio (3 OBJ, 2 RES, DirectResp OBJ_1): while God tries man to manifest virtue, tempting with intent to deceive and lead into sin is proper to the devil."
-/
theorem thm_I_q114_a2 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.tentareAdMalumPropriumDiaboli ∧
    M.deusTentatAdManifestationemVirtutis ∧
    M.directRespondeoResolves .I_q114_a2 .obj1 ∧
    M.replyResolvesObjection .I_q114_a2 .res1 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q114_a2 .res2 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, h114, _, _⟩ := hB
  rcases h114 with ⟨_, _, _, hTent, hDeus, _⟩
  have hDir := (hDisp.2 .I_q114_a2).2.2.2.2
  have hRep := (hDisp.2 .I_q114_a2).2.2.2.1
  refine ⟨hTent, hDeus, ?_, ?_, ?_⟩
  · exact (hDir .obj1).mpr (by decide)
  · exact (hRep .res1 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj3 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q114.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "Voluntarium"]
@english_summary "Non-bijective Disputatio (3 OBJ, 2 RES, DirectResp OBJ_1): via IP-1123, the devil is indirectly (per accidens) the cause of all sins through the Fall, yet not directly (per se), since deliberate actusHumanus can sin without demonic instigation."
-/
theorem thm_I_q114_a3 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.causalitasDiaboliInOmnePeccatum = CausalitasModus.perAccidens ∧
    M.causalitasDiaboliInOmnePeccatum ≠ CausalitasModus.perSe ∧
    ¬ M.omniaPeccataPerSeExDaemone ∧
    M.actusHumanusPotestPeccareSineDaemone GenusActus.actusHumanus ∧
    M.directRespondeoResolves .I_q114_a3 .obj1 ∧
    M.replyResolvesObjection .I_q114_a3 .res1 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q114_a3 .res2 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, h114, _, _⟩ := hB
  rcases h114 with ⟨_, _, _, _, _, hCaus, hNotPerSe, hAct, _⟩
  have hMod := (M.ip.bridge_ip_1123_temptatio_et_miraculum hIP.2.2.1).2.1
  have hDir := (hDisp.2 .I_q114_a3).2.2.2.2
  have hRep := (hDisp.2 .I_q114_a3).2.2.2.1
  refine ⟨hCaus, ?_, hNotPerSe, hAct, ?_, ?_, ?_⟩
  · rw [hCaus]; exact hMod.symm
  · exact (hDir .obj1).mpr (by decide)
  · exact (hRep .res1 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj3 .distinguishedSecundumQuid).mpr (by decide)

/--
@provenance st_id="I.q114.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "QuoadSe", "QuoadNos", "Simpliciter"]
@english_summary "Demons cannot work true miracles simpliciter (beyond the order of all created nature), producing only prodigies marvelous quoad nos by applying natural seminal virtues."
-/
theorem thm_I_q114_a4 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.daemonesPossuntVeraMiraculaSimpliciter ∧
    M.prodigiaDaemonumMirabiliaQuoadNos.quoadSe ∧
    ¬ M.prodigiaDaemonumMirabiliaQuoadNos.quoadNos ∧
    M.prodigiaDaemonumPerRationesSeminales ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    M.replyResolvesObjection .I_q114_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q114_a4 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q114_a4 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, h114, _, _⟩ := hB
  rcases h114 with ⟨_, _, _, _, _, _, _, _, hNoMir, hQSe, hNoQNos, hSem, _⟩
  have hEp := (M.ip.bridge_ip_1123_temptatio_et_miraculum hIP.2.2.1).1
  have hRep := (hDisp.2 .I_q114_a4).2.2.2.1
  refine ⟨hNoMir, hQSe, hNoQNos, hSem, hEp, ?_, ?_, ?_⟩
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .distinguishedSecundumQuid).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q114.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Imperium"]
@english_summary "Non-bijective Disputatio (2 OBJ, 0 RES, DirectResp OBJ_1, OBJ_2): a demon overcome by a man is not thereby permanently barred by its own defeat, but restrained according to divine clemency and wisdom."
-/
theorem thm_I_q114_a5 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.daemonSuperatusExHocArceturSemper ∧
    M.impugnatioCoerceturExClementiaDivina ∧
    (∀ r, ¬ M.hasReply .I_q114_a5 r) ∧
    M.directRespondeoResolves .I_q114_a5 .obj1 ∧
    M.directRespondeoResolves .I_q114_a5 .obj2 := by
  obtain ⟨_, hDisp, _, _, h114, _, _⟩ := hB
  rcases h114 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hNoArc, hClem⟩
  have hHasRep := (hDisp.2 .I_q114_a5).2.2.1
  have hDir := (hDisp.2 .I_q114_a5).2.2.2.2
  refine ⟨hNoArc, hClem, ?_, ?_, ?_⟩
  · intro r hr
    rcases (hHasRep r).mp hr with ⟨_, _, hMem⟩
    cases hMem
  · exact (hDir .obj1).mpr (by decide)
  · exact (hDir .obj2).mpr (by decide)

/--
@provenance st_id="I.q115.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "ActusPurus", "Natura", "Virtus", "Accidens"]
@english_summary "Non-bijective Disputatio (5 OBJ, 4 RES, DirectResp OBJ_2): bodies truly act because agere sequitur esse in actu, with substantial form acting through active qualities against occasionalism and atomism, grounded via IP-1124."
-/
theorem thm_I_q115_a1 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.aliquodCorpusEstActivum ∧
    M.agereSequiturEsseInActu ∧
    M.solaMateriaPrimaPurePassiva ∧
    M.formaSubstantialisAgitPerQualitates ∧
    M.occasionalismusEtAtomismusRefutati ∧
    (M.ontologia.esseIdemCumEssentia M.deus ∧ ¬ M.ontologia.habetPotentiamPass M.deus ∧ ¬ M.ontologia.materiaPrima M.deus) ∧
    M.directRespondeoResolves .I_q115_a1 .obj2 ∧
    M.replyResolvesObjection .I_q115_a1 .res1 .obj1 .concededSecundumQuid ∧
    M.replyResolvesObjection .I_q115_a1 .res2 .obj3 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q115_a1 .res3 .obj4 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q115_a1 .res4 .obj5 .refutedPremise := by
  obtain ⟨hIP, hDisp, h112, _, _, h115, _⟩ := hB
  rcases h112 with ⟨_, _, _, _, hDeusGrad, _⟩
  rcases h115 with ⟨hAct, hAg, hMat, hForm, hRef, _⟩
  have hPure := (M.ip.bridge_ip_1124_forma_actu_et_materia_prima hIP.2.2.2.1).1
    M.ontologia M.deus hDeusGrad
  have hDir := (hDisp.2 .I_q115_a1).2.2.2.2
  have hRep := (hDisp.2 .I_q115_a1).2.2.2.1
  refine ⟨hAct, hAg, hMat, hForm, hRef, hPure, ?_, ?_, ?_, ?_, ?_⟩
  · exact (hDir .obj2).mpr (by decide)
  · exact (hRep .res1 .obj1 .concededSecundumQuid).mpr (by decide)
  · exact (hRep .res2 .obj3 .distinguishedSecundumQuid).mpr (by decide)
  · exact (hRep .res3 .obj4 .distinguishedSecundumQuid).mpr (by decide)
  · exact (hRep .res4 .obj5 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q115.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Ratio"]
@english_summary "Active and passive principles of corporeal production and generation are seminal virtues (rationes seminales) present across four ordered strata from divine exemplars to biological seeds."
-/
theorem thm_I_q115_a2 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    (∀ s : StratumRationisSeminalis, M.rationesSeminalesInCorporibus s) ∧
    M.replyResolvesObjection .I_q115_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q115_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q115_a2 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q115_a2 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, h115, _⟩ := hB
  rcases h115 with ⟨_, _, _, _, _, hSem, _⟩
  have hRep := (hDisp.2 .I_q115_a2).2.2.2.1
  refine ⟨hSem, ?_, ?_, ?_, ?_⟩
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)
  · exact (hRep .res4 .obj4 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q115.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CorpusCaeleste", "Motus", "Natura", "Virtus"]
@english_summary "In Aquinas's physical synthesis (flagged for PhysicalCosmology isolation), heavenly bodies through local motion serve as universal physical causes of sublunary corporeal generation and alteration."
-/
theorem thm_I_q115_a3 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    (∀ C : PhysicalCosmology, C.motusOrbiumCaelestium ∧ C.corpusCaelesteIncorruptibile →
      M.corporaCaelestiaCausaGenerationis ∧ M.corporaCaelestiaAguntPerMotumLocalem) ∧
    M.replyResolvesObjection .I_q115_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q115_a3 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q115_a3 .res3 .obj3 .refutedPremise ∧
    M.replyResolvesObjection .I_q115_a3 .res4 .obj4 .refutedPremise ∧
    M.ontologia.gradus M.corpusInferius = GradusEntis.substantiaCorporeaBruta ∧
    M.ontologia.gradus M.corpusCaeleste = GradusEntis.substantiaCorporeaBruta := by
  obtain ⟨_, hDisp, _, _, _, h115, _⟩ := hB
  rcases h115 with ⟨_, _, _, _, _, _, hCael, _, _, _, _, _, _, _, _, _, hInf, hSup⟩
  have hRep := (hDisp.2 .I_q115_a3).2.2.2.1
  refine ⟨hCael, ?_, ?_, ?_, ?_, hInf, hSup⟩
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)
  · exact (hRep .res4 .obj4 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q115.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CorpusCaeleste", "PerSe", "PerAccidens", "Voluntarium"]
@english_summary "Heavenly bodies cannot directly (per se) cause human intellectual or voluntary acts, acting only indirectly (per accidens) on sensitive passions through bodily organs (gated behind PhysicalCosmology) while intellect and will remain unconditionally immune."
-/
theorem thm_I_q115_a4 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.corporaCaelestiaCausaDirectaActusHum ∧
    (∀ C : PhysicalCosmology, C.motusOrbiumCaelestium ∧ C.corpusCaelesteIncorruptibile →
      M.corporaCaelestiaAguntPerAccidensPass) ∧
    M.intellectusEtVoluntasImmunitasACorpore ∧
    M.replyResolvesObjection .I_q115_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q115_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q115_a4 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, h115, _⟩ := hB
  rcases h115 with ⟨_, _, _, _, _, _, _, hNoDir, hPerAcc, hImm, _⟩
  have hRep := (hDisp.2 .I_q115_a4).2.2.2.1
  refine ⟨hNoDir, hPerAcc, hImm, ?_, ?_, ?_⟩
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q115.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CorpusCaeleste", "SubstantiaSeparataAngelus", "Natura"]
@english_summary "Heavenly bodies cannot act upon demons either per se or per accidens, because demons are purely incorporeal separated substances."
-/
theorem thm_I_q115_a5 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.daemonesSubdunturActioniCaelesti ∧
    M.daemonesSuntSubstantiaeIncorporeae ∧
    M.ontologia.gradus M.daemon = GradusEntis.substantiaSeparataAngelus ∧
    M.replyResolvesObjection .I_q115_a5 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q115_a5 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q115_a5 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, h115, _⟩ := hB
  rcases h115 with ⟨_, _, _, _, _, _, _, _, _, _, hNoSub, hInc, hGrad, _⟩
  have hRep := (hDisp.2 .I_q115_a5).2.2.2.1
  refine ⟨hNoSub, hInc, hGrad, ?_, ?_, ?_⟩
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q115.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CorpusCaeleste", "PerAccidens", "Voluntarium", "Natura"]
@english_summary "Heavenly bodies do not impose absolute necessity on things subject to their action, due to human freedom, material disposition, and per accidens impediments in corporeal effects."
-/
theorem thm_I_q115_a6 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.corporaCaelestiaImponuntNecessitatem ∧
    M.effectusCorporalesContingentes ∧
    ¬ M.ordoModalis.necessariumAbsolute M.effectusCorporalesContingentes ∧
    M.replyResolvesObjection .I_q115_a6 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q115_a6 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q115_a6 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, h115, _⟩ := hB
  rcases h115 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hNoNec, hCont, hNotAbs, _, _⟩
  have hRep := (hDisp.2 .I_q115_a6).2.2.2.1
  refine ⟨hNoNec, hCont, hNotAbs, ?_, ?_, ?_⟩
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .distinguishedSecundumQuid).mpr (by decide)

/--
@provenance st_id="I.q116.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "PerAccidens", "PerSe", "CorpusCaeleste"]
@english_summary "Non-bijective Disputatio (2 OBJ, 1 RES, DirectResp OBJ_1): astrological fate is rejected and an ens per accidens has no per se created natural cause, yet fate exists as the ordering of second causes under Divine Providence."
-/
theorem thm_I_q116_a1 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.fatumAstrologicumNecessariumEst ∧
    ¬ M.ensPerAccidensHabetCausamPerSe ∧
    M.fatumUtOrdinatioCausarumSecundarumEst ∧
    M.directRespondeoResolves .I_q116_a1 .obj1 ∧
    M.replyResolvesObjection .I_q116_a1 .res1 .obj2 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, h116⟩ := hB
  have hDir := (hDisp.2 .I_q116_a1).2.2.2.2
  have hRep := (hDisp.2 .I_q116_a1).2.2.2.1
  refine ⟨h116.1, h116.2.1, h116.2.2.1, ?_, ?_⟩
  · exact (hDir .obj1).mpr (by decide)
  · exact (hRep .res1 .obj2 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q116.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IdemRe", "DifferensRatione", "Ratio"]
@english_summary "Via IP-1125, Providence and fate are conceptually distinct (idemRe in the order of effects, differensRatione in subject): Providence resides in God's intellect, whereas fate inheres in created second causes."
-/
theorem thm_I_q116_a2 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    M.fatumEstInRebusCreatis ∧
    M.providentiaEstInIntellectuDivino ∧
    M.distinctioProvFatum.idemRe M.providentiaOrd M.fatumOrd ∧
    M.distinctioProvFatum.differensRatione M.providentiaOrd M.fatumOrd ∧
    M.replyResolvesObjection .I_q116_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q116_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q116_a2 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, _, h116⟩ := hB
  rcases h116 with ⟨_, _, _, hFat, hProv, hId, hDiff, _⟩
  have hDist := (M.ip.bridge_ip_1125_fatum_et_modalitas hIP.2.2.2.2).2.2
    M.distinctioProvFatum M.providentiaOrd M.fatumOrd hId hDiff
  have hRep := (hDisp.2 .I_q116_a2).2.2.2.1
  refine ⟨hFat, hProv, hDist.1, hDist.2, ?_, ?_, ?_⟩
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)

/--
@provenance st_id="I.q116.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SecundumSe", "Simpliciter", "Ratio"]
@english_summary "Non-bijective Disputatio (3 OBJ, 0 RES, DirectResp OBJ_1, OBJ_2, OBJ_3): via IP-1125, fate is mutable in created second causes yet unchangeable under Providence by suppositional necessity without collapsing into absolute necessity."
-/
theorem thm_I_q116_a3 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.fatumImmobileExParteSecundarumCausarum ∧
    M.fatumImmobileExSuppositioneProvidentiae ∧
    M.fatumNonImponitNecessitatemAbsolutam ∧
    M.ordoModalis.possibile M.fatumImmobileExSuppositioneProvidentiae ∧
    ¬ M.ordoModalis.necessariumAbsolute M.fatumImmobileExParteSecundarumCausarum ∧
    (∀ r, ¬ M.hasReply .I_q116_a3 r) ∧
    M.directRespondeoResolves .I_q116_a3 .obj1 ∧
    M.directRespondeoResolves .I_q116_a3 .obj2 ∧
    M.directRespondeoResolves .I_q116_a3 .obj3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, h116⟩ := hB
  rcases h116 with ⟨_, _, _, _, _, _, _, hMut, hSuppImm, hNoAbs, hSupp, hNotAbs, _⟩
  have hPoss := (M.ip.bridge_ip_1125_fatum_et_modalitas hIP.2.2.2.2).2.1
    M.ordoModalis M.fatumImmobileExSuppositioneProvidentiae hSupp
  have hHasRep := (hDisp.2 .I_q116_a3).2.2.1
  have hDir := (hDisp.2 .I_q116_a3).2.2.2.2
  refine ⟨hMut, hSuppImm, hNoAbs, hPoss, hNotAbs, ?_, ?_, ?_, ?_⟩
  · intro r hr
    rcases (hHasRep r).mp hr with ⟨_, _, hMem⟩
    cases hMem
  · exact (hDir .obj1).mpr (by decide)
  · exact (hDir .obj2).mpr (by decide)
  · exact (hDir .obj3).mpr (by decide)

/--
@provenance st_id="I.q116.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "SecundumSe"]
@english_summary "Not all things are subject to fate: whatever is produced through created second causes falls under fate, whereas immediate divine works such as creation and glorification are above fate under Divine Providence alone."
-/
theorem thm_I_q116_a4 (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.omniaSubsuntFato ∧
    M.eaQuaeFiuntPerSecundasCausasSubsuntFato ∧
    M.immediataDivinaSupraFatum ∧
    M.replyResolvesObjection .I_q116_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q116_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q116_a4 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, h116⟩ := hB
  rcases h116 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hNotAll, hMed, hImm⟩
  have hRep := (hDisp.2 .I_q116_a4).2.2.2.1
  refine ⟨hNotAll, hMed, hImm, ?_, ?_, ?_⟩
  · exact (hRep .res1 .obj1 .refutedPremise).mpr (by decide)
  · exact (hRep .res2 .obj2 .refutedPremise).mpr (by decide)
  · exact (hRep .res3 .obj3 .refutedPremise).mpr (by decide)

/-! ## Non-Bijective Disputatio Coverage, Non-Vacuity & Consistency Certification -/

/-- Universal *Disputatio* coverage theorem derived from `RespondeoBody`. -/
theorem cluster_disputatio_coverage
    (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M)
    (a : ArticulusCluster) (o : ObjectionTag) (hO : M.hasObjection a o) :
    (∃ r m, M.hasReply a r ∧ M.replyResolvesObjection a r o m) ∨
    M.directRespondeoResolves a o :=
  hB.2.1.1 a o hO

/-- Suspending `ImplicitPremises` (`suspendedIP`) strictly refutes `RespondeoBody`, proving non-vacuity. -/
theorem suspendedIP_refutes_respondeoBody (M : I_Q112_Q116_DeGubernationeState)
    (hSusp : M.ip = suspendedIP) :
    ¬ RespondeoBody M := by
  intro hB
  have h1121 : M.ip.ip_1121_missio_ministerialis_et_ordo_gratiae_non_praetermissus := hB.1.1
  rw [hSusp] at h1121
  exact h1121

/-- Physics-invariance witness: core `IP-1121`..`IP-1125` hold independently when `IP-PHYS-1121` fails under `ModernDetachedCosmology`. -/
theorem respondeo_core_ip_physics_invariant :
    (defaultIP.ip_1121_missio_ministerialis_et_ordo_gratiae_non_praetermissus ∧
     defaultIP.ip_1125_ens_per_accidens_fatum_et_necessitas_suppositionalis) ∧
    ¬ @PhysicalCosmologyPremisesI_Q112_Q116_DeGubernatione.ip_phys_1121_corpora_caelestia_et_fatum_astrologicum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨core_ip_independent_of_phys_cosmology.1.1, core_ip_independent_of_phys_cosmology.1.2.2.2.2⟩,
   core_ip_independent_of_phys_cosmology.2⟩

/-- Minimal finite universe witnessing that `RespondeoBody` is mutually consistent and non-vacuously satisfiable. -/
private inductive EntitasTest where
  | deusW
  | angelusSupremusW
  | angelusW
  | homoW
  | corpusW
  deriving DecidableEq, Repr

/-- Minimal constructive witness certifying that `RespondeoBody` is mutually consistent. -/
theorem respondeoBody_consistent : ∃ M : I_Q112_Q116_DeGubernationeState, RespondeoBody M := by
  let ont : OntologiaPrima EntitasTest := {
    gradus := fun
      | .deusW            => .actusPurusDeus
      | .angelusSupremusW => .substantiaSeparataAngelus
      | .angelusW         => .substantiaSeparataAngelus
      | .homoW            => .substantiaCompositaRationalis
      | .corpusW          => .substantiaCorporeaBruta
    esseIdemCumEssentia := fun
      | .deusW => True
      | _      => False
    habetPotentiamPass := fun
      | .deusW => False
      | _      => True
    materiaPrima := fun
      | .homoW | .corpusW => True
      | _ => False
    formaSubstantialis := fun _ => True
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := by
      intro x hx
      cases x with
      | deusW => exact ⟨trivial, id, id⟩
      | angelusSupremusW | angelusW | homoW | corpusW => cases hx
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
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens                := fun p => p
    possibile                 := fun p => p
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  let M : I_Q112_Q116_DeGubernationeState := {
    ip := defaultIP
    U := EntitasTest
    ontologia := ont
    ordoModalis := ordM
    deus := .deusW
    angelusCustos := .angelusW
    angelusSupremus := .angelusSupremusW
    angelusMinistrans := .angelusW
    homoViator := .homoW
    daemon := .angelusW
    corpusInferius := .corpusW
    corpusCaeleste := .corpusW
    providentiaOrd := .deusW
    fatumOrd := .corpusW
    distinctioProvFatum := {
      idemRe           := fun _ _ => True
      differensRatione := fun x y => x ≠ y
    }
    hasObjection := fun a o =>
      o ∈ (disputatioOf a).directRespObjs ∨
      ∃ r m, (r, o, m) ∈ (disputatioOf a).replyMappings
    hasSedContra := fun _ s => s = .sc1
    hasReply := fun a r => ∃ o m, (r, o, m) ∈ (disputatioOf a).replyMappings
    replyResolvesObjection := fun a r o m => (r, o, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    -- q. 112
    aliquiAngeliMittuntur := True
    missioEstMinisteriumSubImperioDei := True
    virtusAngelicaFinitaApplicaturCorpori := True
    missioNonObscuratContemplationem := True
    omnesAngeliMittuntur := False
    primaHierarchiaNonMittiturExterius := True
    angelusAssisterePred := ⟨fun x => x = .angelusSupremusW, fun _ _ => True⟩
    omnesBeatiAssistuntSecundumQuid := True
    supremiAssistuntSimpliciter := True
    ordoMittitur := fun ord => ordoEstMinisterialis ord = true
    ordoGratiaeNonPraetermittitur := True
    -- q. 113
    hominesAbAngelisCustodiuntur := True
    variabileRegiturPerImmutabile := True
    singulisHominibusSinguliAngeliCustodes := True
    animaRationalisIndividueIncorruptibilis := True
    custodiaPertinetAdUltimumOrdinem := True
    omniHominiInViaEstAngelusCustos := True
    statusCustodiae := .inVia
    comprehensoresNonIndigentCustodia := True
    custodiaIncipitANativitate := True
    inUteroCustoditurPerMatrisAngelum := True
    angelusCustosNumquamTotaliterDeserit := True
    angelusDoleatDePerditioneCustoditi := False
    voluntasBeatiAdhaeretIustitiaeDivinae := True
    interAngelosEstDiscordiaVoluntatis := False
    resistentiaSignificatConsultationem := True
    -- q. 114
    hominesADaemonibusImpugnantur := True
    malitiaImpugnationisADaemone := True
    ordinatioImpugnationisADeo := True
    tentareAdMalumPropriumDiaboli := True
    deusTentatAdManifestationemVirtutis := True
    causalitasDiaboliInOmnePeccatum := .perAccidens
    omniaPeccataPerSeExDaemone := False
    actusHumanusPotestPeccareSineDaemone := fun _ => True
    daemonesPossuntVeraMiraculaSimpliciter := False
    prodigiaDaemonumMirabiliaQuoadNos := ⟨True, False⟩
    prodigiaDaemonumPerRationesSeminales := True
    daemonSuperatusExHocArceturSemper := False
    impugnatioCoerceturExClementiaDivina := True
    -- q. 115
    aliquodCorpusEstActivum := True
    agereSequiturEsseInActu := True
    solaMateriaPrimaPurePassiva := True
    formaSubstantialisAgitPerQualitates := True
    occasionalismusEtAtomismusRefutati := True
    rationesSeminalesInCorporibus := fun _ => True
    corporaCaelestiaCausaGenerationis := True
    corporaCaelestiaAguntPerMotumLocalem := True
    corporaCaelestiaCausaDirectaActusHum := False
    corporaCaelestiaAguntPerAccidensPass := True
    intellectusEtVoluntasImmunitasACorpore := True
    daemonesSubdunturActioniCaelesti := False
    daemonesSuntSubstantiaeIncorporeae := True
    corporaCaelestiaImponuntNecessitatem := False
    effectusCorporalesContingentes := True
    -- q. 116
    fatumAstrologicumNecessariumEst := False
    ensPerAccidensHabetCausamPerSe := False
    fatumUtOrdinatioCausarumSecundarumEst := True
    fatumEstInRebusCreatis := True
    providentiaEstInIntellectuDivino := True
    fatumImmobileExParteSecundarumCausarum := False
    fatumImmobileExSuppositioneProvidentiae := True
    fatumNonImponitNecessitatemAbsolutam := True
    omniaSubsuntFato := False
    eaQuaeFiuntPerSecundasCausasSubsuntFato := True
    immediataDivinaSupraFatum := True
  }
  refine ⟨M, defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, fun _ => ⟨fun _ => Iff.rfl, fun _ => Iff.rfl, fun _ => Iff.rfl,
      fun _ _ _ => Iff.rfl, fun _ => Iff.rfl⟩⟩
    intro a o hO
    cases a <;> cases o <;> simp [M, disputatioOf] at hO ⊢
  · -- CoreQ112_MissioAngelorum
    exact ⟨trivial, trivial, trivial, trivial, rfl, rfl, id, trivial, trivial, trivial,
      rfl, by decide, trivial, trivial, fun _ => Iff.rfl⟩
  · -- CoreQ113_CustodiaAngelorum
    exact ⟨trivial, trivial, trivial, trivial, trivial, rfl, rfl,
      trivial, rfl, trivial, trivial, trivial, trivial, id, trivial, id, trivial⟩
  · -- CoreQ114_ImpugnatioDaemonum
    exact ⟨trivial, trivial, trivial, trivial, trivial, rfl, id, trivial,
      id, trivial, id, trivial, id, trivial⟩
  · -- CoreQ115_ActioCreaturaeCorporeae
    exact ⟨trivial, trivial, trivial, trivial, trivial, fun _ => trivial,
      fun _ _ => ⟨trivial, trivial⟩, id, fun _ _ => trivial, trivial, id, trivial, rfl, id, trivial, id, rfl, rfl⟩
  · -- CoreQ116_DeFato
    exact ⟨id, id, trivial, trivial, trivial, trivial, by decide,
      id, trivial, trivial, trivial, id, id, trivial, trivial⟩

/-- Physics-invariance theorem connecting `RespondeoBody` across `AristotelianPtolemaicCosmology`
and `ModernDetachedCosmology`:
- Under `AristotelianPtolemaicCosmology`, `RespondeoBody M` yields both the gated celestial-physics
  theses and the unconditional theological core;
- Under `ModernDetachedCosmology`, the medieval celestial hypotheses fail (`IP-PHYS-1121` is false),
  while `RespondeoBody M` and its unconditional theological core (`¬ corporaCaelestiaCausaDirectaActusHum`,
  `¬ corporaCaelestiaImponuntNecessitatem`, `fatumUtOrdinatioCausarumSecundarumEst`) remain intact. -/
theorem respondeoBody_physics_invariant (M : I_Q112_Q116_DeGubernationeState) (hB : RespondeoBody M) :
    ((@PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
      @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology) →
        M.corporaCaelestiaCausaGenerationis ∧
        M.corporaCaelestiaAguntPerMotumLocalem ∧
        M.corporaCaelestiaAguntPerAccidensPass ∧
        ¬ M.corporaCaelestiaCausaDirectaActusHum ∧
        ¬ M.corporaCaelestiaImponuntNecessitatem ∧
        M.fatumUtOrdinatioCausarumSecundarumEst) ∧
    (¬ @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology →
        ¬ M.corporaCaelestiaCausaDirectaActusHum ∧
        ¬ M.corporaCaelestiaImponuntNecessitatem ∧
        M.fatumUtOrdinatioCausarumSecundarumEst) ∧
    (∃ M₀ : I_Q112_Q116_DeGubernationeState, RespondeoBody M₀) ∧
    @PhysicalCosmologyPremisesI_Q112_Q116_DeGubernatione.ip_phys_1121_corpora_caelestia_et_fatum_astrologicum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q112_Q116_DeGubernatione.ip_phys_1121_corpora_caelestia_et_fatum_astrologicum
      ModernDetachedCosmology detachedPhysIP := by
  have h115_3 := (thm_I_q115_a3 M hB).1 AristotelianPtolemaicCosmology
  have h115_4 := thm_I_q115_a4 M hB
  have h115_6 := thm_I_q115_a6 M hB
  have h116_1 := thm_I_q116_a1 M hB
  refine ⟨?_, ?_, respondeoBody_consistent, ip_phys_1121_mutabilis.1, ip_phys_1121_mutabilis.2⟩
  · intro hPhys
    have hGenMot := h115_3 hPhys
    have hPass := h115_4.2.1 AristotelianPtolemaicCosmology hPhys
    exact ⟨hGenMot.1, hGenMot.2, hPass, h115_4.1, h115_6.1, h116_1.2.2.1⟩
  · intro _
    exact ⟨h115_4.1, h115_6.1, h116_1.2.2.1⟩

end FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione
