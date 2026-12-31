import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q50_Q54_DeAngelis

/-!
@provenance st_id="I.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Esse", "ActusPurus", "Virtus", "QuodIntelligitur", "Motus", "Natura", "Simpliciter", "SecundumQuid", "Ratio", "Possibile"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae, Prima Pars, qq. 50-54 (De Angelis, 19 articles): angelic incorporeality, immateriality, multitude, specific distinctness, and incorruptibility (q. 50); non-natural union with bodies, assumed bodies, and non-vital acts therein (q. 51); definitive equivocal location, spatial unicity, and exclusion of co-location (q. 52); local motion by successive virtual contacts, discontinuous transit without passing through intermediate space, and angelic time (q. 53); and real distinction of angelic substance, esse, power, and intellection, exclusion of active/passive intellect, and purely intellectual-volitional powers (q. 54). Imports Kernel interfaces and ImplicitPremisesI_Q50_Q54_DeAngelis (IP-0501..IP-0505), encodes all 4 non-bijective Disputatio articles (I.q52.a1, I.q52.a2, I.q53.a2, I.q54.a5), and preserves strict invariance against PhysicalCosmology (IP-PHYS-0501)."
-/

namespace FormalSumma.Adjudicated.I_Q50_Q54_DeAngelis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q50_Q54_DeAngelis

/-! ## Auxiliary Structural & Many-to-Many Disputatio Types -/

/-- Canonical identifiers for all 19 articles in cluster `I_Q50_Q54_DeAngelis`. -/
inductive ArticulusCluster where
  | I_q50_a1 | I_q50_a2 | I_q50_a3 | I_q50_a4 | I_q50_a5
  | I_q51_a1 | I_q51_a2 | I_q51_a3
  | I_q52_a1 | I_q52_a2 | I_q52_a3
  | I_q53_a1 | I_q53_a2 | I_q53_a3
  | I_q54_a1 | I_q54_a2 | I_q54_a3 | I_q54_a4 | I_q54_a5
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance tag. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q50_a1 => ⟨"I.q50.a1"⟩
  | .I_q50_a2 => ⟨"I.q50.a2"⟩
  | .I_q50_a3 => ⟨"I.q50.a3"⟩
  | .I_q50_a4 => ⟨"I.q50.a4"⟩
  | .I_q50_a5 => ⟨"I.q50.a5"⟩
  | .I_q51_a1 => ⟨"I.q51.a1"⟩
  | .I_q51_a2 => ⟨"I.q51.a2"⟩
  | .I_q51_a3 => ⟨"I.q51.a3"⟩
  | .I_q52_a1 => ⟨"I.q52.a1"⟩
  | .I_q52_a2 => ⟨"I.q52.a2"⟩
  | .I_q52_a3 => ⟨"I.q52.a3"⟩
  | .I_q53_a1 => ⟨"I.q53.a1"⟩
  | .I_q53_a2 => ⟨"I.q53.a2"⟩
  | .I_q53_a3 => ⟨"I.q53.a3"⟩
  | .I_q54_a1 => ⟨"I.q54.a1"⟩
  | .I_q54_a2 => ⟨"I.q54.a2"⟩
  | .I_q54_a3 => ⟨"I.q54.a3"⟩
  | .I_q54_a4 => ⟨"I.q54.a4"⟩
  | .I_q54_a5 => ⟨"I.q54.a5"⟩

/-- Objection tags up to the maximum objection count in this cluster (6 in `I.q51.a3`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad sextum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5 | res6
  deriving DecidableEq, Repr

/-- Sed contra tags (each article in `I_Q50_Q54_DeAngelis` carries 1 `Sed contra`). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- Unified disputatio target node accommodating objections and qualified `Sed contra` (`I.q53.a2`). -/
inductive DisputatioTarget where
  | obj (tag : ObjectionTag)
  | sc  (tag : SedContraTag)
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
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
  replyMappings  : List (ReplyTag × DisputatioTarget × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* signature for all 19 articles in `I_Q50_Q54_DeAngelis`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q50_a1 => ⟨.I_q50_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q50_a2 => ⟨.I_q50_a2, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid),
       (.res4, .obj .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q50_a3 => ⟨.I_q50_a3, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q50_a4 => ⟨.I_q50_a4, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q50_a5 => ⟨.I_q50_a5, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q51_a1 => ⟨.I_q51_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q51_a2 => ⟨.I_q51_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q51_a3 => ⟨.I_q51_a3, 6, 1, 6, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise),
       (.res6, .obj .obj6, .distinguishedSecundumQuid)]⟩
  -- Non-bijective: 3 OBJ, 1 SC, 0 RES; all 3 objections answered directly in Respondeo
  | .I_q52_a1 => ⟨.I_q52_a1, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩
  -- Non-bijective: 3 OBJ, 1 SC, 0 RES; all 3 objections answered directly in Respondeo
  | .I_q52_a2 => ⟨.I_q52_a2, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩
  | .I_q52_a3 => ⟨.I_q52_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q53_a1 => ⟨.I_q53_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  -- Non-bijective: 2 OBJ, 1 SC, 3 RES; RES_3 qualifies SC_1
  | .I_q53_a2 => ⟨.I_q53_a2, 2, 1, 3, false, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .sc .sc1, .qualifiedSedContra)]⟩
  | .I_q53_a3 => ⟨.I_q53_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q54_a1 => ⟨.I_q54_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q54_a2 => ⟨.I_q54_a2, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise)]⟩
  | .I_q54_a3 => ⟨.I_q54_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q54_a4 => ⟨.I_q54_a4, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid)]⟩
  -- Non-bijective: 3 OBJ, 1 SC, 0 RES; all 3 objections answered directly in Respondeo
  | .I_q54_a5 => ⟨.I_q54_a5, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩

/-- Exact list of the four non-bijective *Disputatio* articles in `I_Q50_Q54_DeAngelis`. -/
def nonBijectiveArticles : List ArticulusCluster :=
  [.I_q52_a1, .I_q52_a2, .I_q53_a2, .I_q54_a5]

/-! ## Domain-Specific Classifications (QQ. 50–54) -/

/-- Respects distinguishing bodily union *simpliciter* from *secundum quid* human soul imperfection (`I.q51.a1`). -/
inductive RespectusUnionisCorporis where
  | naturaIntellectualisPerSe
  | imperfectioIntellectusHumani
  deriving DecidableEq, Repr

/-- Modes of spatial presence (`I.q52.a1–2`): circumscriptive (bodies), definitive (angels), repletive (God). -/
inductive ModusPraesentiaeLoci where
  | circumscriptive
  | definitive
  | repletive
  deriving DecidableEq, Repr

/-- Modes of angelic local motion (`I.q53.a1–3`): continuous vs. non-continuous succession of virtual contacts. -/
inductive ModusMotusLocalis where
  | continuus
  | nonContinuus
  deriving DecidableEq, Repr

/-- Twofold genus of action (`I.q54.a2`, *Metaph.* IX): transitive vs. immanent. -/
inductive GenusActionis where
  | transiensInExterius
  | manensInAgente
  deriving DecidableEq, Repr

/-- Qualification respects for `intellectus agens/possibilis` in angels (`I.q54.a4`). -/
inductive RespectusIntellectusAngelici where
  | proprieSecundumNos
  | aequivoceTantum
  deriving DecidableEq, Repr

/-- Cognitive and appetitive powers examined across `I.q54.a4–5`. -/
inductive PotentiaAnimica where
  | intellectus
  | voluntas
  | sensus
  | memoriaSensitiva
  | imaginatio
  | intellectusAgens
  | intellectusPossibilis
  deriving DecidableEq, Repr

/-- Respects distinguishing metaphorical patristic attributions of sense/experience/memory (`I.q54.a5`). -/
inductive RespectusCognoscendiAngelorum where
  | secundumSimilitudinemVelMentem
  | secundumOrganumCorporeum
  deriving DecidableEq, Repr

/-! ## Canonical Carrier State (`I_Q50_Q54_DeAngelisState`) -/

/--
@provenance st_id="I.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Esse", "ActusPurus", "Virtus", "QuodIntelligitur", "Motus", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Open canonical state record for ST I, qq. 50-54 (19 articles, De Angelis). All substantive Thomistic claims are deferred to RespondeoBody so adversarial verifiers can instantiate Ω₀ cleanly and flip individual Prop fields to build counterfeit-satisfiable mutants."
-/
structure I_Q50_Q54_DeAngelisState where
  -- Explicit isolated bridge assumptions (IP-0501..IP-0505)
  ip                                 : ImplicitPremisesI_Q50_Q54_DeAngelis
  -- Core Kernel backbones
  U                                  : Type
  ontologia                          : OntologiaPrima U
  ordoModalis                        : OrdoModalis
  deus                               : U
  Locus                              : Type
  Species                            : Type
  Tempus                             : Type
  CorpusAssumptum                    : Type
  Actio                              : Type
  -- Many-to-many Disputatio interface
  hasObjection                       : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                       : ArticulusCluster → SedContraTag → Prop
  hasReply                           : ArticulusCluster → ReplyTag → Prop
  replyResolvesTarget                : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  directRespondeoResolves            : ArticulusCluster → ObjectionTag → Prop
  -- Question 50: Substance of Angels Absolutely (aa. 1-5)
  perfectioUniversi                  : Prop
  assimilatioEffectusAdCausam        : Prop
  intelligereActusCorporis           : Prop
  omneCorpusDeterminatumAdHicEtNunc  : Prop
  angelus                            : U → Prop
  corpus                             : U → Prop
  incorporea                         : U → Prop
  creaturaIntellectualis             : U → Prop
  eademMateriaUniversaliter          : Prop
  materiaDividiturSubQuantitate      : Prop
  compositaExMateriaEtForma          : U → Prop
  formaSubsistens                    : U → Prop
  distinctioIntellectualisImplRealis : Prop
  multitudoAngelorumMaxima           : Prop
  exceditMultitudinemMaterialem      : Prop
  speciesOf                          : U → Species
  individuatioPerMateriam            : Prop
  corruptioPerSeparationemFormae     : Prop
  essePerSeConvenitFormae            : Prop
  incorruptibilisSecundumNaturam     : U → Prop
  obiectumIntelligibileSupraTempus   : Prop
  -- Question 51: Comparison of Angels to Bodies (aa. 1-3)
  unioCorporisNaturalis              : QualifiedPred U RespectusUnionisCorporis
  animaHumanaImperfectaInGenereInt   : U → Prop
  angelusPerfectusInNaturaInt        : U → Prop
  habetCorpusNaturaliterUnitum       : U → Prop
  visioImaginariaTantum              : Prop
  visioCorporeaCommunisOmnibus       : Prop
  interdumAssumitCorpus              : U → CorpusAssumptum → Prop
  exercetOperaCommuniaInAssumpto     : U → CorpusAssumptum → Prop
  exercetOperaPropriaVitaeInAssumpto : U → CorpusAssumptum → Prop
  potentiaEtActusSuntEiusdem         : Prop
  -- Question 52: Comparison of Angels to Place (aa. 1-3)
  inLocoQual                         : ModusPraesentiaeLoci → U → Locus → Prop
  analogiaLociCorpusEtAngelus        : AnalogiaEntis
  quantitasDimensiva                 : U → Prop
  quantitasVirtualis                 : U → Prop
  applicatioVirtutis                 : U → Locus → Prop
  commensuraturLoco                  : U → Locus → Prop
  contineturALoco                    : U → Locus → Prop
  continetLocumVirtualiter           : U → Locus → Prop
  virtusEtEssentiaFinita             : U → Prop
  inUnoLocoTantum                    : U → Prop
  ubique                             : U → Prop
  locusPunctalisTantum               : U → Prop
  duaeCausaeCompletaeImmediatae      : Prop
  -- Question 53: Local Motion of Angels (aa. 1-3)
  angelusBeatus                      : U → Prop
  potestMoveriLocaliter              : ModusMotusLocalis → U → Prop
  analogiaMotusCorpusEtAngelus       : AnalogiaEntis
  successioContactuumVirtutis        : U → Prop
  transitPerMedium                   : ModusMotusLocalis → U → Prop
  infinitaMediaInPotentia            : Locus → Locus → Prop
  numeratioActuInfinitorum           : Prop
  motusInInstanti                    : U → Prop
  motusInTempore                     : ModusMotusLocalis → U → Tempus → Prop
  motusTerminusAlteriusMotus         : U → Prop
  tempusCaeleste                     : Tempus
  tempusAngelicum                    : Tempus
  -- Question 54: Knowledge of Angels (aa. 1-5)
  actioActusVirtutis                 : Prop
  intelligereIdemCumSubstantia       : U → Prop
  intelligereSubsistensUnicum        : Prop
  gradusInIntelligendo               : Prop
  genusActionis                      : Actio → GenusActionis
  actioTransiensImmutatExterius      : Prop
  intelligereActio                   : Actio
  velleActio                         : Actio
  sentireActio                       : Actio
  actionisInfinitasQual              : QualifiedPred Actio Ratio
  ratioVerum                         : Ratio
  ratioBonum                         : Ratio
  ratioSensibile                     : Ratio
  esseDeterminatumAdGenusEtSpeciem   : U → Prop
  esseInfinitumSimpliciter           : U → Prop
  intelligereIdemCumEsse             : U → Prop
  virtusIntellectivaIdemCumEssentia  : U → Prop
  potentiaOrdinaturAdActum           : Prop
  intellectusAgensPossQual           : QualifiedPred U RespectusIntellectusAngelici
  intelligibiliaInPotentia           : U → Prop
  intelligibiliaInActuPrimo          : U → Prop
  habetPotentiam                     : PotentiaAnimica → U → Prop
  potentiaPerOrganumCorporeum        : PotentiaAnimica → Prop
  cognitioSensitivaAngelicaQual      : QualifiedPred U RespectusCognoscendiAngelorum

/-! ## Explicit Bridge, Disputatio, and Doctrinal Clauses -/

/-- Activates all five isolated bridge assumptions (`IP-0501`..`IP-0505`). -/
def ImplicitPremisesActive (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.ip.ip_0501_immaterialitas_species_et_incorruptibilitas ∧
  M.ip.ip_0502_excessus_perfectionis_et_corpus_assumptum ∧
  M.ip.ip_0503_locus_definitivus_et_unicitas_causae_proximae ∧
  M.ip.ip_0504_motus_virtualis_continuum_et_tempus_angelicum ∧
  M.ip.ip_0505_distinctio_essentiae_virtutis_et_intellectus_puri

/-- Packet-faithful soundness of the 4 non-bijective *Disputatio* topologies in `I_Q50_Q54_DeAngelis`. -/
def NonBijectiveDisputatioWellFormed (M : I_Q50_Q54_DeAngelisState) : Prop :=
  -- I.q52.a1: 3 OBJ, 1 SC, 0 RES; DirectResp: OBJ_1, OBJ_2, OBJ_3
  (M.hasObjection .I_q52_a1 .obj1 ∧ M.hasObjection .I_q52_a1 .obj2 ∧ M.hasObjection .I_q52_a1 .obj3 ∧
   M.hasSedContra .I_q52_a1 .sc1 ∧
   (∀ r, ¬ M.hasReply .I_q52_a1 r) ∧
   M.directRespondeoResolves .I_q52_a1 .obj1 ∧
   M.directRespondeoResolves .I_q52_a1 .obj2 ∧
   M.directRespondeoResolves .I_q52_a1 .obj3 ∧
   (disputatioOf .I_q52_a1).bijective = false) ∧
  -- I.q52.a2: 3 OBJ, 1 SC, 0 RES; DirectResp: OBJ_1, OBJ_2, OBJ_3
  (M.hasObjection .I_q52_a2 .obj1 ∧ M.hasObjection .I_q52_a2 .obj2 ∧ M.hasObjection .I_q52_a2 .obj3 ∧
   M.hasSedContra .I_q52_a2 .sc1 ∧
   (∀ r, ¬ M.hasReply .I_q52_a2 r) ∧
   M.directRespondeoResolves .I_q52_a2 .obj1 ∧
   M.directRespondeoResolves .I_q52_a2 .obj2 ∧
   M.directRespondeoResolves .I_q52_a2 .obj3 ∧
   (disputatioOf .I_q52_a2).bijective = false) ∧
  -- I.q53.a2: 2 OBJ, 1 SC, 3 RES; RES_3 qualifies SC_1
  (M.hasObjection .I_q53_a2 .obj1 ∧ M.hasObjection .I_q53_a2 .obj2 ∧ ¬ M.hasObjection .I_q53_a2 .obj3 ∧
   M.hasSedContra .I_q53_a2 .sc1 ∧
   M.hasReply .I_q53_a2 .res1 ∧ M.hasReply .I_q53_a2 .res2 ∧ M.hasReply .I_q53_a2 .res3 ∧
   M.replyResolvesTarget .I_q53_a2 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q53_a2 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q53_a2 .res3 (.sc .sc1) .qualifiedSedContra ∧
   (disputatioOf .I_q53_a2).bijective = false) ∧
  -- I.q54.a5: 3 OBJ, 1 SC, 0 RES; DirectResp: OBJ_1, OBJ_2, OBJ_3
  (M.hasObjection .I_q54_a5 .obj1 ∧ M.hasObjection .I_q54_a5 .obj2 ∧ M.hasObjection .I_q54_a5 .obj3 ∧
   M.hasSedContra .I_q54_a5 .sc1 ∧
   (∀ r, ¬ M.hasReply .I_q54_a5 r) ∧
   M.directRespondeoResolves .I_q54_a5 .obj1 ∧
   M.directRespondeoResolves .I_q54_a5 .obj2 ∧
   M.directRespondeoResolves .I_q54_a5 .obj3 ∧
   (disputatioOf .I_q54_a5).bijective = false)

/-- Full packet-faithful *Disputatio* soundness across all 19 articles (4 non-bijective + 15 bijective). -/
def DisputatioWellFormed (M : I_Q50_Q54_DeAngelisState) : Prop :=
  NonBijectiveDisputatioWellFormed M ∧
  (∀ a r t m, (r, t, m) ∈ (disputatioOf a).replyMappings →
    M.replyResolvesTarget a r t m) ∧
  (∀ a o, o ∈ (disputatioOf a).directRespObjs →
    M.directRespondeoResolves a o) ∧
  (∀ a, a ∈ nonBijectiveArticles ↔ (disputatioOf a).bijective = false)

/-- `I.q50.a1`: Existence of altogether incorporeal intellectual creatures (angels). -/
def Prop_I_q50_a1 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.perfectioUniversi ∧
  M.assimilatioEffectusAdCausam ∧
  M.omneCorpusDeterminatumAdHicEtNunc ∧
  ¬ M.intelligereActusCorporis ∧
  (∃ a : M.U, M.angelus a) ∧
  (∀ a : M.U, M.angelus a →
    M.ontologia.gradus a = GradusEntis.substantiaSeparataAngelus ∧
    M.incorporea a ∧
    M.creaturaIntellectualis a ∧
    ¬ M.corpus a)

/-- `I.q50.a2`: Angels are not composed of matter and form, refuting Avicebron's universal hylomorphism. -/
def Prop_I_q50_a2 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.materiaDividiturSubQuantitate ∧
  ¬ M.eademMateriaUniversaliter ∧
  ¬ M.distinctioIntellectualisImplRealis ∧
  (∀ a : M.U, M.angelus a →
    ¬ M.ontologia.materiaPrima a ∧
    ¬ M.compositaExMateriaEtForma a ∧
    M.formaSubsistens a ∧
    M.ontologia.formaSubstantialis a)

/-- `I.q50.a3`: Angels exist in an exceedingly great multitude exceeding all material multitude (physics-invariant). -/
def Prop_I_q50_a3 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.perfectioUniversi ∧
  M.multitudoAngelorumMaxima ∧
  M.exceditMultitudinemMaterialem

/-- `I.q50.a4`: Every two distinct angels differ in species because they lack prime matter. -/
def Prop_I_q50_a4 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.individuatioPerMateriam ∧
  (∃ a₁ a₂ : M.U, M.angelus a₁ ∧ M.angelus a₂ ∧ a₁ ≠ a₂) ∧
  (∀ a₁ a₂ : M.U, M.angelus a₁ → M.angelus a₂ → a₁ ≠ a₂ →
    M.speciesOf a₁ ≠ M.speciesOf a₂)

/-- `I.q50.a5`: Angels are naturally incorruptible because they are subsisting immaterial forms. -/
def Prop_I_q50_a5 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.corruptioPerSeparationemFormae ∧
  M.essePerSeConvenitFormae ∧
  M.obiectumIntelligibileSupraTempus ∧
  (∀ a : M.U, M.angelus a →
    M.formaSubsistens a ∧ M.incorruptibilisSecundumNaturam a)

/-- `I.q51.a1`: Angels do not have bodies naturally united to them. -/
def Prop_I_q51_a1 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  (∀ a : M.U, M.angelus a →
    M.angelusPerfectusInNaturaInt a ∧
    ¬ M.unioCorporisNaturalis.simpliciter a ∧
    ¬ M.habetCorpusNaturaliterUnitum a) ∧
  (∃ h : M.U, M.animaHumanaImperfectaInGenereInt h ∧
    ¬ M.unioCorporisNaturalis.simpliciter h ∧
    M.unioCorporisNaturalis.secundumQuid .imperfectioIntellectusHumani h)

/-- `I.q51.a2`: Angels sometimes assume real external bodies (not merely imaginary prophetic visions). -/
def Prop_I_q51_a2 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  ¬ M.visioImaginariaTantum ∧
  M.visioCorporeaCommunisOmnibus ∧
  (∀ a : M.U, M.angelus a →
    ¬ M.corpus a ∧ ¬ M.habetCorpusNaturaliterUnitum a ∧
    ∃ ca : M.CorpusAssumptum, M.interdumAssumitCorpus a ca)

/-- `I.q51.a3`: In assumed bodies angels perform common physical operations, never intrinsic vital acts. -/
def Prop_I_q51_a3 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.potentiaEtActusSuntEiusdem ∧
  (∀ (a : M.U) (ca : M.CorpusAssumptum),
    M.angelus a → M.interdumAssumitCorpus a ca →
      M.exercetOperaCommuniaInAssumpto a ca ∧
      ¬ M.exercetOperaPropriaVitaeInAssumpto a ca)

/-- `I.q52.a1`: An angel is in a place equivocally by virtual application, containing rather than contained. -/
def Prop_I_q52_a1 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.analogiaLociCorpusEtAngelus = AnalogiaEntis.aequivocum ∧
  (∀ (c : M.U) (l : M.Locus), M.corpus c →
    M.quantitasDimensiva c ∧ M.inLocoQual .circumscriptive c l ∧
    M.commensuraturLoco c l ∧ M.contineturALoco c l) ∧
  (∀ (a : M.U) (l : M.Locus), M.angelus a →
    M.quantitasVirtualis a ∧
    (M.applicatioVirtutis a l →
      M.inLocoQual .definitive a l ∧
      ¬ M.inLocoQual .circumscriptive a l ∧
      ¬ M.commensuraturLoco a l ∧
      ¬ M.contineturALoco a l ∧
      M.continetLocumVirtualiter a l)) ∧
  (∀ a : M.U, M.angelus a → ∃ l : M.Locus, M.applicatioVirtutis a l)

/-- `I.q52.a2`: An angel cannot be in several places at once, being finite and definitively in one place. -/
def Prop_I_q52_a2 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  ¬ M.virtusEtEssentiaFinita M.deus ∧
  M.ubique M.deus ∧
  (∀ l : M.Locus, M.inLocoQual .repletive M.deus l ∧
    ¬ M.inLocoQual .circumscriptive M.deus l ∧
    ¬ M.inLocoQual .definitive M.deus l) ∧
  (∀ a : M.U, M.angelus a →
    M.virtusEtEssentiaFinita a ∧
    M.inUnoLocoTantum a ∧
    ¬ M.ubique a ∧
    ¬ M.locusPunctalisTantum a ∧
    (∀ l₁ l₂ : M.Locus,
      M.inLocoQual .definitive a l₁ → M.inLocoQual .definitive a l₂ → l₁ = l₂))

/-- `I.q52.a3`: Two distinct angels cannot be simultaneously in the same place. -/
def Prop_I_q52_a3 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  ¬ M.duaeCausaeCompletaeImmediatae ∧
  (∀ (a₁ a₂ : M.U) (l : M.Locus),
    M.angelus a₁ → M.angelus a₂ → a₁ ≠ a₂ →
      M.inLocoQual .definitive a₁ l → ¬ M.inLocoQual .definitive a₂ l)

/-- `I.q53.a1`: A beatified angel can be moved locally (equivocally), either continuously or discontinuously. -/
def Prop_I_q53_a1 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.analogiaMotusCorpusEtAngelus = AnalogiaEntis.aequivocum ∧
  (∀ a : M.U, M.angelus a → M.angelusBeatus a →
    M.successioContactuumVirtutis a ∧
    M.potestMoveriLocaliter .continuus a ∧
    M.potestMoveriLocaliter .nonContinuus a)

/-- `I.q53.a2`: Continuous angelic motion traverses intermediate space; non-continuous motion need not. -/
def Prop_I_q53_a2 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  (∀ l₁ l₂ : M.Locus, l₁ ≠ l₂ → M.infinitaMediaInPotentia l₁ l₂) ∧
  ¬ M.ordoModalis.possibile M.numeratioActuInfinitorum ∧
  (∀ a : M.U, M.angelus a →
    M.transitPerMedium .continuus a ∧
    M.ordoModalis.possibile (¬ M.transitPerMedium .nonContinuus a))

/-- `I.q53.a3`: Angelic local motion is not instantaneous, but occurs in angelic (continuous or discrete) time. -/
def Prop_I_q53_a3 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.tempusAngelicum ≠ M.tempusCaeleste ∧
  (∀ a : M.U, M.angelus a →
    ¬ M.motusTerminusAlteriusMotus a ∧
    ¬ M.motusInInstanti a ∧
    M.motusInTempore .continuus a M.tempusAngelicum ∧
    M.motusInTempore .nonContinuus a M.tempusAngelicum)

/-- `I.q54.a1`: An angel's act of understanding is not its substance (which holds solely in `ActusPurus`). -/
def Prop_I_q54_a1 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.actioActusVirtutis ∧
  M.intelligereSubsistensUnicum ∧
  M.gradusInIntelligendo ∧
  M.intelligereIdemCumSubstantia M.deus ∧
  (∀ a : M.U, M.angelus a → ¬ M.intelligereIdemCumSubstantia a)

/-- `I.q54.a2`: In an angel (and every creature) to understand is not to exist (`intelligere ≠ esse`). -/
def Prop_I_q54_a2 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.genusActionis M.intelligereActio = .manensInAgente ∧
  M.genusActionis M.velleActio = .manensInAgente ∧
  M.genusActionis M.sentireActio = .manensInAgente ∧
  M.actioTransiensImmutatExterius ∧
  M.actionisInfinitasQual.simpliciter M.intelligereActio ∧
  M.actionisInfinitasQual.simpliciter M.velleActio ∧
  ¬ M.actionisInfinitasQual.simpliciter M.sentireActio ∧
  M.actionisInfinitasQual.secundumQuid M.ratioSensibile M.sentireActio ∧
  M.esseInfinitumSimpliciter M.deus ∧
  M.intelligereIdemCumEsse M.deus ∧
  (∀ a : M.U, M.angelus a →
    M.esseDeterminatumAdGenusEtSpeciem a ∧
    ¬ M.esseInfinitumSimpliciter a ∧
    ¬ M.intelligereIdemCumEsse a)

/-- `I.q54.a3`: An angel's intellectual power is not its essence. -/
def Prop_I_q54_a3 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.potentiaOrdinaturAdActum ∧
  M.virtusIntellectivaIdemCumEssentia M.deus ∧
  (∀ a : M.U, M.angelus a →
    ¬ M.ontologia.esseIdemCumEssentia a ∧
    ¬ M.virtusIntellectivaIdemCumEssentia a)

/-- `I.q54.a4`: Angels have neither active nor passive intellect properly, except equivocally. -/
def Prop_I_q54_a4 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  ∀ a : M.U, M.angelus a →
    ¬ M.intelligibiliaInPotentia a ∧
    M.intelligibiliaInActuPrimo a ∧
    ¬ M.intellectusAgensPossQual.simpliciter a ∧
    ¬ M.habetPotentiam .intellectusAgens a ∧
    ¬ M.habetPotentiam .intellectusPossibilis a ∧
    M.intellectusAgensPossQual.secundumQuid .aequivoceTantum a

/-- `I.q54.a5`: Angels possess solely immaterial intellectual and volitional powers (no sensitive faculties). -/
def Prop_I_q54_a5 (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.potentiaPerOrganumCorporeum .sensus ∧
  M.potentiaPerOrganumCorporeum .memoriaSensitiva ∧
  M.potentiaPerOrganumCorporeum .imaginatio ∧
  ¬ M.potentiaPerOrganumCorporeum .intellectus ∧
  ¬ M.potentiaPerOrganumCorporeum .voluntas ∧
  (∀ a : M.U, M.angelus a →
    M.habetPotentiam .intellectus a ∧
    M.habetPotentiam .voluntas a ∧
    ¬ M.habetPotentiam .sensus a ∧
    ¬ M.habetPotentiam .memoriaSensitiva a ∧
    ¬ M.habetPotentiam .imaginatio a ∧
    ¬ M.cognitioSensitivaAngelicaQual.simpliciter a ∧
    M.cognitioSensitivaAngelicaQual.secundumQuid .secundumSimilitudinemVelMentem a)

/-- Core Thomistic theses of Question 50 (*De substantia angelorum absolute*, `I.q50.a1`–`I.q50.a5`). -/
def CoreQ50_DeSubstantiaAngelorum (M : I_Q50_Q54_DeAngelisState) : Prop :=
  Prop_I_q50_a1 M ∧ Prop_I_q50_a2 M ∧ Prop_I_q50_a3 M ∧ Prop_I_q50_a4 M ∧ Prop_I_q50_a5 M

/-- Core Thomistic theses of Question 51 (*De comparatione angelorum ad corpora*, `I.q51.a1`–`I.q51.a3`). -/
def CoreQ51_DeComparationeAdCorpora (M : I_Q50_Q54_DeAngelisState) : Prop :=
  Prop_I_q51_a1 M ∧ Prop_I_q51_a2 M ∧ Prop_I_q51_a3 M

/-- Core Thomistic theses of Question 52 (*De comparatione angelorum ad loca*, `I.q52.a1`–`I.q52.a3`). -/
def CoreQ52_DeComparationeAdLoca (M : I_Q50_Q54_DeAngelisState) : Prop :=
  Prop_I_q52_a1 M ∧ Prop_I_q52_a2 M ∧ Prop_I_q52_a3 M

/-- Core Thomistic theses of Question 53 (*De motu locali angelorum*, `I.q53.a1`–`I.q53.a3`). -/
def CoreQ53_DeMotuLocali (M : I_Q50_Q54_DeAngelisState) : Prop :=
  Prop_I_q53_a1 M ∧ Prop_I_q53_a2 M ∧ Prop_I_q53_a3 M

/-- Core Thomistic theses of Question 54 (*De cognitione angelorum*, `I.q54.a1`–`I.q54.a5`). -/
def CoreQ54_DeCognitioneAngelorum (M : I_Q50_Q54_DeAngelisState) : Prop :=
  Prop_I_q54_a1 M ∧ Prop_I_q54_a2 M ∧ Prop_I_q54_a3 M ∧ Prop_I_q54_a4 M ∧ Prop_I_q54_a5 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q50_Q54_DeAngelis`.
Conjoins all five explicit `ImplicitPremises` (`IP-0501`..`IP-0505`), full packet-faithful
*Disputatio* soundness (including all 4 non-bijective articles), and all 19 core doctrinal
propositions of ST I, qq. 50–54, without presupposing 13th-century `PhysicalCosmology`.
-/
def RespondeoBody (M : I_Q50_Q54_DeAngelisState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ50_DeSubstantiaAngelorum M ∧
  CoreQ51_DeComparationeAdCorpora M ∧
  CoreQ52_DeComparationeAdLoca M ∧
  CoreQ53_DeMotuLocali M ∧
  CoreQ54_DeCognitioneAngelorum M

/-! ## Per-Article Proved Theorems (19 Articles) -/

/--
@provenance st_id="I.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Virtus", "QuodIntelligitur", "Simpliciter"]
@english_summary "Because God creates by intellect and will and intellection cannot belong to a body limited to hic et nunc, the perfection of the universe requires incorporeal intellectual creatures (angels) distinct from both ActusPurus and corporeal substances (IP-0501)."
-/
theorem thm_I_q50_a1 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    M.perfectioUniversi ∧
    M.assimilatioEffectusAdCausam ∧
    M.omneCorpusDeterminatumAdHicEtNunc ∧
    ¬ M.intelligereActusCorporis ∧
    (∃ a : M.U, M.angelus a ∧ M.incorporea a ∧ M.creaturaIntellectualis a ∧ ¬ M.corpus a ∧
      M.ontologia.gradus a ≠ GradusEntis.actusPurusDeus ∧
      M.ontologia.gradus a ≠ GradusEntis.substantiaCorporeaBruta) ∧
    M.replyResolvesTarget .I_q50_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q50_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q50_a1 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, ⟨hA1, _, _, _, _⟩, _, _, _, _⟩ := hB
  obtain ⟨_, hPerf, hAssim, hHic, hNoIntCorp, ⟨a, ha⟩, hAll⟩ := hA1
  obtain ⟨hGrad, hInc, hInt, hNoCorp⟩ := hAll a ha
  have hSep := M.ip.bridge_ip_0501_substantia_separata hIP.1 M.ontologia a hGrad
  have hR1 := hDisp.2.1 .I_q50_a1 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hR2 := hDisp.2.1 .I_q50_a1 .res2 (.obj .obj2) .refutedPremise (by simp [disputatioOf])
  have hR3 := hDisp.2.1 .I_q50_a1 .res3 (.obj .obj3) .refutedPremise (by simp [disputatioOf])
  exact ⟨hPerf, hAssim, hHic, hNoIntCorp, ⟨a, ha, hInc, hInt, hNoCorp, hSep.1, hSep.2⟩,
    hR1, hR2, hR3⟩

/--
@provenance st_id="I.q50.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "SecundumQuid"]
@english_summary "Angels are altogether immaterial subsisting forms without prime matter, refuting Avicebron's universal hylomorphism (since matter divides only under quantity and intellectual distinctions need not entail real composition)."
-/
theorem thm_I_q50_a2 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    M.materiaDividiturSubQuantitate ∧
    ¬ M.eademMateriaUniversaliter ∧
    ¬ M.distinctioIntellectualisImplRealis ∧
    (∀ a : M.U, M.angelus a →
      ¬ M.ontologia.materiaPrima a ∧
      ¬ M.compositaExMateriaEtForma a ∧
      M.formaSubsistens a ∧
      M.ontologia.formaSubstantialis a) ∧
    M.replyResolvesTarget .I_q50_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q50_a2 .res4 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, ⟨_, hA2, _, _, _⟩, _, _, _, _⟩ := hB
  obtain ⟨hDiv, hNoUniv, hNoReal, hAng⟩ := hA2
  have hR3 := hDisp.2.1 .I_q50_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid
    (by simp [disputatioOf])
  have hR4 := hDisp.2.1 .I_q50_a2 .res4 (.obj .obj4) .distinguishedSecundumQuid
    (by simp [disputatioOf])
  exact ⟨hDiv, hNoUniv, hNoReal, hAng, hR3, hR4⟩

/--
@provenance st_id="I.q50.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Natura", "SecundumQuid"]
@english_summary "Angels exist in an exceedingly great multitude surpassing all material multitude because God chiefly intends the perfection of the universe; this core metaphysical thesis remains completely invariant across any PhysicalCosmology (IP-PHYS-0501)."
-/
theorem thm_I_q50_a3 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    M.perfectioUniversi ∧
    M.multitudoAngelorumMaxima ∧
    M.exceditMultitudinemMaterialem ∧
    (∀ (PC : PhysicalCosmology),
      (@PhysicalCosmology.motusOrbiumCaelestium PC ∨ ¬ @PhysicalCosmology.motusOrbiumCaelestium PC) →
      M.multitudoAngelorumMaxima ∧ M.exceditMultitudinemMaterialem) ∧
    M.replyResolvesTarget .I_q50_a3 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, ⟨_, _, hA3, _, _⟩, _, _, _, _⟩ := hB
  obtain ⟨hPerf, hMax, hExc⟩ := hA3
  have hR3 := hDisp.2.1 .I_q50_a3 .res3 (.obj .obj3) .distinguishedSecundumQuid
    (by simp [disputatioOf])
  exact ⟨hPerf, hMax, hExc, fun _ _ => ⟨hMax, hExc⟩, hR3⟩

/-- Auxiliary physics-invariance theorem confirming `I.q50.a3` holds whether `IP-PHYS-0501` holds (`AristotelianPtolemaicCosmology`) or fails (`ModernDetachedCosmology`). -/
theorem thm_I_q50_a3_phys_invariant (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    (M.multitudoAngelorumMaxima ∧ M.exceditMultitudinemMaterialem) ∧
    @PhysicalCosmologyPremisesI_Q50_Q54_DeAngelis.ip_phys_0501_corpora_caelestia_et_motus_orbium
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q50_Q54_DeAngelis.ip_phys_0501_corpora_caelestia_et_motus_orbium
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨(thm_I_q50_a3 M hB).2.1, (thm_I_q50_a3 M hB).2.2.1⟩,
    ip_phys_0501_mutabilis.1, ip_phys_0501_mutabilis.2⟩

/--
@provenance st_id="I.q50.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Natura", "Esse"]
@english_summary "Because numerical plurality within one species requires material individuation and angels are immaterial subsisting forms, no two distinct angels can belong to the same species."
-/
theorem thm_I_q50_a4 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    M.individuatioPerMateriam ∧
    (∃ a₁ a₂ : M.U, M.angelus a₁ ∧ M.angelus a₂ ∧ a₁ ≠ a₂ ∧ M.speciesOf a₁ ≠ M.speciesOf a₂) ∧
    (∀ a₁ a₂ : M.U, M.angelus a₁ → M.angelus a₂ → a₁ ≠ a₂ →
      M.speciesOf a₁ ≠ M.speciesOf a₂) := by
  obtain ⟨_, _, ⟨_, _, _, hA4, _⟩, _, _, _, _⟩ := hB
  obtain ⟨hInd, ⟨a₁, a₂, ha₁, ha₂, hNe⟩, hDiff⟩ := hA4
  exact ⟨hInd, ⟨a₁, a₂, ha₁, ha₂, hNe, hDiff a₁ a₂ ha₁ ha₂ hNe⟩, hDiff⟩

/--
@provenance st_id="I.q50.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "SecundumSe", "Substantia"]
@english_summary "Because corruption occurs only by separating form from matter and esse belongs per se to form, every angel as a subsisting immaterial form is naturally incorruptible."
-/
theorem thm_I_q50_a5 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    M.corruptioPerSeparationemFormae ∧
    M.essePerSeConvenitFormae ∧
    M.obiectumIntelligibileSupraTempus ∧
    (∀ a : M.U, M.angelus a →
      M.formaSubsistens a ∧ M.incorruptibilisSecundumNaturam a ∧ ¬ M.ontologia.materiaPrima a) := by
  obtain ⟨_, _, ⟨_, hA2, _, _, hA5⟩, _, _, _, _⟩ := hB
  obtain ⟨hCorr, hEsseF, hSupra, hAng⟩ := hA5
  refine ⟨hCorr, hEsseF, hSupra, ?_⟩
  intro a ha
  have h1 := hAng a ha
  have h2 := hA2.2.2.2 a ha
  exact ⟨h1.1, h1.2, h2.1⟩

/--
@provenance st_id="I.q51.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Simpliciter", "SecundumQuid", "Substantia"]
@english_summary "Having a body naturally united does not belong to intellectual nature simpliciter (only secundum quid to the imperfect human soul, via IP-0502), so angels as perfect intellectual substances have no naturally united bodies."
-/
theorem thm_I_q51_a1 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    (∀ a : M.U, M.angelus a →
      M.angelusPerfectusInNaturaInt a ∧
      ¬ M.unioCorporisNaturalis.simpliciter a ∧
      ¬ M.habetCorpusNaturaliterUnitum a) ∧
    (∃ h : M.U, M.animaHumanaImperfectaInGenereInt h ∧
      ¬ M.unioCorporisNaturalis.simpliciter h ∧
      M.unioCorporisNaturalis.secundumQuid .imperfectioIntellectusHumani h) ∧
    M.replyResolvesTarget .I_q51_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, ⟨hA1, _, _⟩, _, _, _⟩ := hB
  obtain ⟨hAng, ⟨h, hImp, hNotSimp, hSec⟩⟩ := hA1
  have hDist := M.ip.bridge_ip_0502_unio_secundum_quid hIP.2.1
    M.unioCorporisNaturalis h .imperfectioIntellectusHumani hNotSimp hSec
  have hR3 := hDisp.2.1 .I_q51_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid
    (by simp [disputatioOf])
  exact ⟨hAng, ⟨h, hImp, hDist.1, hDist.2⟩, hR3⟩

/--
@provenance st_id="I.q51.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Natura"]
@english_summary "Scriptural apparitions commonly beheld by all cannot be merely imaginary visions; since angels neither are bodies nor have bodies naturally united to them, they sometimes assume real external bodies."
-/
theorem thm_I_q51_a2 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.visioImaginariaTantum ∧
    M.visioCorporeaCommunisOmnibus ∧
    (∀ a : M.U, M.angelus a →
      ¬ M.corpus a ∧ ¬ M.habetCorpusNaturaliterUnitum a ∧
      ∃ ca : M.CorpusAssumptum, M.interdumAssumitCorpus a ca) := by
  obtain ⟨_, _, _, ⟨_, hA2, _⟩, _, _, _⟩ := hB
  exact hA2

/--
@provenance st_id="I.q51.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Motus", "SecundumQuid"]
@english_summary "Because operation follows the living principle (cuius est potentia, eius est actio), angels exercise in assumed bodies only common physical operations (sound, local motion), never intrinsic vital functions."
-/
theorem thm_I_q51_a3 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    M.potentiaEtActusSuntEiusdem ∧
    (∀ (a : M.U) (ca : M.CorpusAssumptum),
      M.angelus a → M.interdumAssumitCorpus a ca →
        M.exercetOperaCommuniaInAssumpto a ca ∧
        ¬ M.exercetOperaPropriaVitaeInAssumpto a ca) ∧
    M.replyResolvesTarget .I_q51_a3 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q51_a3 .res6 (.obj .obj6) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, ⟨_, _, hA3⟩, _, _, _⟩ := hB
  have hR3 := hDisp.2.1 .I_q51_a3 .res3 (.obj .obj3) .distinguishedSecundumQuid
    (by simp [disputatioOf])
  have hR6 := hDisp.2.1 .I_q51_a3 .res6 (.obj .obj6) .distinguishedSecundumQuid
    (by simp [disputatioOf])
  exact ⟨hA3.1, hA3.2, hR3, hR6⟩

/--
@provenance st_id="I.q52.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Substantia"]
@english_summary "An angel is in a place equivocally (non-univocally, via IP-0503) by immediate application of virtual power, not commensurate or contained like a body, but virtually containing the place. Non-bijective Disputatio: 3 OBJ, 0 RES, OBJ_1..OBJ_3 answered directly in Respondeo."
-/
theorem thm_I_q52_a1 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    M.analogiaLociCorpusEtAngelus = AnalogiaEntis.aequivocum ∧
    M.analogiaLociCorpusEtAngelus ≠ AnalogiaEntis.univocum ∧
    (∀ (a : M.U) (l : M.Locus), M.angelus a → M.applicatioVirtutis a l →
      M.quantitasVirtualis a ∧
      M.inLocoQual .definitive a l ∧
      ¬ M.inLocoQual .circumscriptive a l ∧
      ¬ M.commensuraturLoco a l ∧
      ¬ M.contineturALoco a l ∧
      M.continetLocumVirtualiter a l) ∧
    (∀ r, ¬ M.hasReply .I_q52_a1 r) ∧
    M.directRespondeoResolves .I_q52_a1 .obj1 ∧
    M.directRespondeoResolves .I_q52_a1 .obj2 ∧
    M.directRespondeoResolves .I_q52_a1 .obj3 := by
  obtain ⟨hIP, hDisp, _, _, ⟨hA1, _, _⟩, _, _⟩ := hB
  obtain ⟨hEq, _, hAng, _⟩ := hA1
  have hNonUniv : M.analogiaLociCorpusEtAngelus ≠ AnalogiaEntis.univocum := by
    rw [hEq]
    exact M.ip.bridge_ip_0503_locus_non_univocus hIP.2.2.1
  have hD := hDisp.1.1
  refine ⟨hEq, hNonUniv, ?_, hD.2.2.2.2.1, hD.2.2.2.2.2.1, hD.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.1⟩
  intro a l ha hApp
  obtain ⟨hQV, hImpl⟩ := hAng a l ha
  obtain ⟨hDef, hNoCirc, hNoComm, hNoCont, hContVirt⟩ := hImpl hApp
  exact ⟨hQV, hDef, hNoCirc, hNoComm, hNoCont, hContVirt⟩

/--
@provenance st_id="I.q52.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Essentia"]
@english_summary "Because an angel's essence and power are finite (unlike infinite divine ubiquity), an angel is definitively in one determined place at a time and neither everywhere nor restricted to a point. Non-bijective Disputatio: 3 OBJ, 0 RES, OBJ_1..OBJ_3 answered directly in Respondeo."
-/
theorem thm_I_q52_a2 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.virtusEtEssentiaFinita M.deus ∧
    M.ubique M.deus ∧
    (∀ a : M.U, M.angelus a →
      M.virtusEtEssentiaFinita a ∧
      M.inUnoLocoTantum a ∧
      ¬ M.ubique a ∧
      ¬ M.locusPunctalisTantum a ∧
      (∀ l₁ l₂ : M.Locus,
        M.inLocoQual .definitive a l₁ → M.inLocoQual .definitive a l₂ → l₁ = l₂)) ∧
    (∀ r, ¬ M.hasReply .I_q52_a2 r) ∧
    M.directRespondeoResolves .I_q52_a2 .obj1 ∧
    M.directRespondeoResolves .I_q52_a2 .obj2 ∧
    M.directRespondeoResolves .I_q52_a2 .obj3 := by
  obtain ⟨_, hDisp, _, _, ⟨_, hA2, _⟩, _, _⟩ := hB
  obtain ⟨hNotFinD, hUbD, _, hAng⟩ := hA2
  have hD := hDisp.1.2.1
  exact ⟨hNotFinD, hUbD, hAng,
    hD.2.2.2.2.1, hD.2.2.2.2.2.1, hD.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q52.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Substantia"]
@english_summary "Because two complete proximate causes cannot simultaneously produce the same immediate effect, two distinct angels cannot occupy the same place at the same time."
-/
theorem thm_I_q52_a3 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.duaeCausaeCompletaeImmediatae ∧
    (∀ (a₁ a₂ : M.U) (l : M.Locus),
      M.angelus a₁ → M.angelus a₂ → a₁ ≠ a₂ →
        M.inLocoQual .definitive a₁ l → ¬ M.inLocoQual .definitive a₂ l) := by
  obtain ⟨_, _, _, _, ⟨_, _, hA3⟩, _, _⟩ := hB
  exact hA3

/--
@provenance st_id="I.q53.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Virtus", "SecundumQuid"]
@english_summary "A beatified angel can move locally (equivocally compared to bodily motion) via a succession of virtual contacts with places, either continuously or discontinuously."
-/
theorem thm_I_q53_a1 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    M.analogiaMotusCorpusEtAngelus = AnalogiaEntis.aequivocum ∧
    (∀ a : M.U, M.angelus a → M.angelusBeatus a →
      M.successioContactuumVirtutis a ∧
      M.potestMoveriLocaliter .continuus a ∧
      M.potestMoveriLocaliter .nonContinuus a) ∧
    M.replyResolvesTarget .I_q53_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q53_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q53_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, ⟨hA1, _, _⟩, _⟩ := hB
  have hR1 := hDisp.2.1 .I_q53_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid
    (by simp [disputatioOf])
  have hR2 := hDisp.2.1 .I_q53_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid
    (by simp [disputatioOf])
  have hR3 := hDisp.2.1 .I_q53_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid
    (by simp [disputatioOf])
  exact ⟨hA1.1, hA1.2, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q53.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Possibile"]
@english_summary "Continuous angelic motion traverses all intermediate places, whereas discontinuous angelic motion need not pass through intermediate space (mediated by IP-0504). Non-bijective Disputatio: 2 OBJ, 1 SC, 3 RES with RES_3 qualifying SC_1."
-/
theorem thm_I_q53_a2 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    (∀ l₁ l₂ : M.Locus, l₁ ≠ l₂ → M.infinitaMediaInPotentia l₁ l₂) ∧
    ¬ M.ordoModalis.possibile M.numeratioActuInfinitorum ∧
    (∀ a : M.U, M.angelus a →
      M.transitPerMedium .continuus a ∧
      M.ordoModalis.possibile (¬ M.transitPerMedium .nonContinuus a)) ∧
    M.replyResolvesTarget .I_q53_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q53_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q53_a2 .res3 (.sc .sc1) .qualifiedSedContra := by
  obtain ⟨_, hDisp, _, _, _, ⟨_, hA2, _⟩, _⟩ := hB
  obtain ⟨hInf, hNoNum, hAng⟩ := hA2
  have hD := hDisp.1.2.2.1
  exact ⟨hInf, hNoNum, hAng,
    hD.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I.q53.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Possibile"]
@english_summary "Because angelic local motion is not the terminus of another continuous physical motion, it does not occur in an instant, but in continuous or discrete angelic time distinct from celestial physical time."
-/
theorem thm_I_q53_a3 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    M.tempusAngelicum ≠ M.tempusCaeleste ∧
    (∀ a : M.U, M.angelus a →
      ¬ M.motusTerminusAlteriusMotus a ∧
      ¬ M.motusInInstanti a ∧
      M.motusInTempore .continuus a M.tempusAngelicum ∧
      M.motusInTempore .nonContinuus a M.tempusAngelicum) := by
  obtain ⟨_, _, _, _, _, ⟨_, _, hA3⟩, _⟩ := hB
  exact hA3

/--
@provenance st_id="I.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "ActusPurus", "Virtus", "Esse"]
@english_summary "Only in ActusPurus is action identical with substance and esse (IP-0505); in every angel, intelligere is the actuality of an operative power and cannot be its substance."
-/
theorem thm_I_q54_a1 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    M.actioActusVirtutis ∧
    M.intelligereSubsistensUnicum ∧
    M.gradusInIntelligendo ∧
    M.intelligereIdemCumSubstantia M.deus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    (∀ a : M.U, M.angelus a → ¬ M.intelligereIdemCumSubstantia a) ∧
    M.replyResolvesTarget .I_q54_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, ⟨hQ50A1, _, _, _, _⟩, _, _, _, ⟨hA1, _, _, _, _⟩⟩ := hB
  obtain ⟨hActV, hUni, hGradInt, hDeusInt, hAng⟩ := hA1
  have hPure := M.ip.bridge_ip_0505_actusPurus_vs_creatura hIP.2.2.2.2 M.ontologia M.deus hQ50A1.1
  have hR1 := hDisp.2.1 .I_q54_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid
    (by simp [disputatioOf])
  exact ⟨hActV, hUni, hGradInt, hDeusInt, hPure.1, hPure.2.1, hAng, hR1⟩

/--
@provenance st_id="I.q54.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Ratio", "Simpliciter", "SecundumQuid", "Ens"]
@english_summary "Immanent intellection and volition have a simply infinite object (true/good convertible with being), whereas every creature's esse is restricted to genus and species; hence only in God is intelligere identical with esse."
-/
theorem thm_I_q54_a2 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    M.genusActionis M.intelligereActio = .manensInAgente ∧
    M.actionisInfinitasQual.simpliciter M.intelligereActio ∧
    ¬ M.actionisInfinitasQual.simpliciter M.sentireActio ∧
    M.actionisInfinitasQual.secundumQuid M.ratioSensibile M.sentireActio ∧
    M.esseInfinitumSimpliciter M.deus ∧
    M.intelligereIdemCumEsse M.deus ∧
    (∀ a : M.U, M.angelus a →
      M.esseDeterminatumAdGenusEtSpeciem a ∧
      ¬ M.esseInfinitumSimpliciter a ∧
      ¬ M.intelligereIdemCumEsse a) := by
  obtain ⟨_, _, _, _, _, _, ⟨_, hA2, _, _, _⟩⟩ := hB
  obtain ⟨hGenInt, _, _, _, hSimpInt, _, hNotSimpSent, hSecSent, hInfD, hIdD, hAng⟩ := hA2
  exact ⟨hGenInt, hSimpInt, hNotSimpSent, hSecSent, hInfD, hIdD, hAng⟩

/--
@provenance st_id="I.q54.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Esse", "Virtus"]
@english_summary "Because operative powers are diversified according to their proper acts and in every creature essence differs from esse and operation differs from esse, an angel's intellective power is not its essence."
-/
theorem thm_I_q54_a3 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    M.potentiaOrdinaturAdActum ∧
    M.virtusIntellectivaIdemCumEssentia M.deus ∧
    (∀ a : M.U, M.angelus a →
      ¬ M.ontologia.esseIdemCumEssentia a ∧
      ¬ M.virtusIntellectivaIdemCumEssentia a ∧
      ¬ M.intelligereIdemCumEsse a) := by
  obtain ⟨_, _, _, _, _, _, ⟨_, hA2, hA3, _, _⟩⟩ := hB
  obtain ⟨hPot, hDeus, hAng⟩ := hA3
  refine ⟨hPot, hDeus, ?_⟩
  intro a ha
  exact ⟨(hAng a ha).1, (hAng a ha).2, (hA2.2.2.2.2.2.2.2.2.2.2 a ha).2.2⟩

/--
@provenance st_id="I.q54.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "QuodIntelligitur", "SecundumQuid"]
@english_summary "Angels neither understand merely in potency with respect to natural intelligibles nor draw them from potentially intelligible material objects; hence active and passive intellect exist in angels only equivocally."
-/
theorem thm_I_q54_a4 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    (∀ a : M.U, M.angelus a →
      ¬ M.intelligibiliaInPotentia a ∧
      M.intelligibiliaInActuPrimo a ∧
      ¬ M.intellectusAgensPossQual.simpliciter a ∧
      ¬ M.habetPotentiam .intellectusAgens a ∧
      ¬ M.habetPotentiam .intellectusPossibilis a ∧
      M.intellectusAgensPossQual.secundumQuid .aequivoceTantum a) ∧
    M.replyResolvesTarget .I_q54_a4 .res2 (.obj .obj2) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, _, ⟨_, _, _, hA4, _⟩⟩ := hB
  have hR2 := hDisp.2.1 .I_q54_a4 .res2 (.obj .obj2) .distinguishedSecundumQuid
    (by simp [disputatioOf])
  exact ⟨hA4, hR2⟩

/--
@provenance st_id="I.q54.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Lacking bodily organs, angels possess solely immaterial intellect and will (excluding sensitive, memorative, and imaginative faculties except by similitude). Non-bijective Disputatio: 3 OBJ, 0 RES, OBJ_1..OBJ_3 answered directly in Respondeo."
-/
theorem thm_I_q54_a5 (M : I_Q50_Q54_DeAngelisState) (hB : RespondeoBody M) :
    (∀ a : M.U, M.angelus a →
      M.habetPotentiam .intellectus a ∧
      M.habetPotentiam .voluntas a ∧
      ¬ M.habetPotentiam .sensus a ∧
      ¬ M.habetPotentiam .memoriaSensitiva a ∧
      ¬ M.habetPotentiam .imaginatio a ∧
      ¬ M.cognitioSensitivaAngelicaQual.simpliciter a ∧
      M.cognitioSensitivaAngelicaQual.secundumQuid .secundumSimilitudinemVelMentem a) ∧
    (∀ r, ¬ M.hasReply .I_q54_a5 r) ∧
    M.directRespondeoResolves .I_q54_a5 .obj1 ∧
    M.directRespondeoResolves .I_q54_a5 .obj2 ∧
    M.directRespondeoResolves .I_q54_a5 .obj3 := by
  obtain ⟨_, hDisp, _, _, _, _, ⟨_, _, _, _, hA5⟩⟩ := hB
  have hD := hDisp.1.2.2.2
  exact ⟨hA5.2.2.2.2.2,
    hD.2.2.2.2.1, hD.2.2.2.2.2.1, hD.2.2.2.2.2.2.1, hD.2.2.2.2.2.2.2.1⟩

/-! ## Non-Vacuity / Consistency Witness -/

/-- Minimal four-entity carrier verifying consistency and non-vacuity of `RespondeoBody`. -/
inductive WitnessEntitas where
  | deusW
  | angelus1W
  | angelus2W
  | homoW
  | corpusW
  deriving DecidableEq, Repr

/-- `RespondeoBody` is constructively satisfiable over a multi-grade carrier with `defaultIP`. -/
theorem respondeoBody_satisfiable :
    ∃ M : I_Q50_Q54_DeAngelisState, RespondeoBody M := by
  let ont : OntologiaPrima WitnessEntitas := {
    gradus := fun
      | .deusW => .actusPurusDeus
      | .angelus1W => .substantiaSeparataAngelus
      | .angelus2W => .substantiaSeparataAngelus
      | .homoW => .substantiaCompositaRationalis
      | .corpusW => .substantiaCorporeaBruta
    esseIdemCumEssentia := fun x => x = .deusW
    habetPotentiamPass := fun x => x ≠ .deusW
    materiaPrima := fun x => x = .homoW ∨ x = .corpusW
    formaSubstantialis := fun _ => True
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := fun x hx => by
      cases x with
      | deusW => exact ⟨rfl, (fun h => h rfl), (fun h => by cases h <;> contradiction)⟩
      | angelus1W => cases hx
      | angelus2W => cases hx
      | homoW => cases hx
      | corpusW => cases hx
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
  let M : I_Q50_Q54_DeAngelisState := {
    ip := defaultIP
    U := WitnessEntitas
    ontologia := ont
    ordoModalis := ord
    deus := .deusW
    Locus := WitnessEntitas
    Species := WitnessEntitas
    Tempus := Bool
    CorpusAssumptum := Unit
    Actio := PotentiaAnimica
    hasObjection := fun a o =>
      match a, o with
      | .I_q52_a1, .obj1 => True | .I_q52_a1, .obj2 => True | .I_q52_a1, .obj3 => True
      | .I_q52_a2, .obj1 => True | .I_q52_a2, .obj2 => True | .I_q52_a2, .obj3 => True
      | .I_q53_a2, .obj1 => True | .I_q53_a2, .obj2 => True | .I_q53_a2, _ => False
      | .I_q54_a5, .obj1 => True | .I_q54_a5, .obj2 => True | .I_q54_a5, .obj3 => True
      | _, _ => False
    hasSedContra := fun _ _ => True
    hasReply := fun a r =>
      match a, r with
      | .I_q52_a1, _ => False
      | .I_q52_a2, _ => False
      | .I_q53_a2, .res1 => True | .I_q53_a2, .res2 => True | .I_q53_a2, .res3 => True
      | .I_q53_a2, _ => False
      | .I_q54_a5, _ => False
      | _, _ => True
    replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    perfectioUniversi := True
    assimilatioEffectusAdCausam := True
    intelligereActusCorporis := False
    omneCorpusDeterminatumAdHicEtNunc := True
    angelus := fun x => x = .angelus1W ∨ x = .angelus2W
    corpus := fun x => x = .corpusW
    incorporea := fun x => x ≠ .corpusW ∧ x ≠ .homoW
    creaturaIntellectualis := fun x => x = .angelus1W ∨ x = .angelus2W ∨ x = .homoW
    eademMateriaUniversaliter := False
    materiaDividiturSubQuantitate := True
    compositaExMateriaEtForma := fun x => x = .homoW ∨ x = .corpusW
    formaSubsistens := fun x => x = .angelus1W ∨ x = .angelus2W
    distinctioIntellectualisImplRealis := False
    multitudoAngelorumMaxima := True
    exceditMultitudinemMaterialem := True
    speciesOf := fun x => x
    individuatioPerMateriam := True
    corruptioPerSeparationemFormae := True
    essePerSeConvenitFormae := True
    incorruptibilisSecundumNaturam := fun x => x = .angelus1W ∨ x = .angelus2W
    obiectumIntelligibileSupraTempus := True
    unioCorporisNaturalis := ⟨fun x => x = .homoW ∧ False,
      fun r x => r = .imperfectioIntellectusHumani ∧ x = .homoW⟩
    animaHumanaImperfectaInGenereInt := fun x => x = .homoW
    angelusPerfectusInNaturaInt := fun x => x = .angelus1W ∨ x = .angelus2W
    habetCorpusNaturaliterUnitum := fun x => x = .homoW
    visioImaginariaTantum := False
    visioCorporeaCommunisOmnibus := True
    interdumAssumitCorpus := fun x _ => x = .angelus1W ∨ x = .angelus2W
    exercetOperaCommuniaInAssumpto := fun x _ => x = .angelus1W ∨ x = .angelus2W
    exercetOperaPropriaVitaeInAssumpto := fun _ _ => False
    potentiaEtActusSuntEiusdem := True
    inLocoQual := fun m x l =>
      (m = .circumscriptive ∧ x = .corpusW) ∨
      (m = .definitive ∧ (x = .angelus1W ∨ x = .angelus2W) ∧ l = x) ∨
      (m = .repletive ∧ x = .deusW)
    analogiaLociCorpusEtAngelus := .aequivocum
    quantitasDimensiva := fun x => x = .corpusW
    quantitasVirtualis := fun x => x = .angelus1W ∨ x = .angelus2W
    applicatioVirtutis := fun x l => (x = .angelus1W ∨ x = .angelus2W) ∧ l = x
    commensuraturLoco := fun x _ => x = .corpusW
    contineturALoco := fun x _ => x = .corpusW
    continetLocumVirtualiter := fun x l => (x = .angelus1W ∨ x = .angelus2W) ∧ l = x
    virtusEtEssentiaFinita := fun x => x ≠ .deusW
    inUnoLocoTantum := fun x => x = .angelus1W ∨ x = .angelus2W
    ubique := fun x => x = .deusW
    locusPunctalisTantum := fun _ => False
    duaeCausaeCompletaeImmediatae := False
    angelusBeatus := fun x => x = .angelus1W ∨ x = .angelus2W
    potestMoveriLocaliter := fun _ x => x = .angelus1W ∨ x = .angelus2W
    analogiaMotusCorpusEtAngelus := .aequivocum
    successioContactuumVirtutis := fun x => x = .angelus1W ∨ x = .angelus2W
    transitPerMedium := fun m _ => m = .continuus
    infinitaMediaInPotentia := fun _ _ => True
    numeratioActuInfinitorum := False
    motusInInstanti := fun _ => False
    motusInTempore := fun _ x t => (x = .angelus1W ∨ x = .angelus2W) ∧ t = true
    motusTerminusAlteriusMotus := fun _ => False
    tempusCaeleste := false
    tempusAngelicum := true
    actioActusVirtutis := True
    intelligereIdemCumSubstantia := fun x => x = .deusW
    intelligereSubsistensUnicum := True
    gradusInIntelligendo := True
    genusActionis := fun _ => .manensInAgente
    actioTransiensImmutatExterius := True
    intelligereActio := .intellectus
    velleActio := .voluntas
    sentireActio := .sensus
    actionisInfinitasQual := ⟨fun a => a = .intellectus ∨ a = .voluntas,
      fun r a => r = ⟨"sensibile"⟩ ∧ a = .sensus⟩
    ratioVerum := ⟨"verum"⟩
    ratioBonum := ⟨"bonum"⟩
    ratioSensibile := ⟨"sensibile"⟩
    esseDeterminatumAdGenusEtSpeciem := fun x => x ≠ .deusW
    esseInfinitumSimpliciter := fun x => x = .deusW
    intelligereIdemCumEsse := fun x => x = .deusW
    virtusIntellectivaIdemCumEssentia := fun x => x = .deusW
    potentiaOrdinaturAdActum := True
    intellectusAgensPossQual := ⟨fun _ => False,
      fun r x => r = .aequivoceTantum ∧ (x = .angelus1W ∨ x = .angelus2W)⟩
    intelligibiliaInPotentia := fun x => x = .homoW
    intelligibiliaInActuPrimo := fun x => x = .angelus1W ∨ x = .angelus2W
    habetPotentiam := fun p x =>
      (x = .angelus1W ∨ x = .angelus2W) ∧ (p = .intellectus ∨ p = .voluntas)
    potentiaPerOrganumCorporeum := fun p =>
      p = .sensus ∨ p = .memoriaSensitiva ∨ p = .imaginatio
    cognitioSensitivaAngelicaQual := ⟨fun _ => False,
      fun r x => r = .secundumSimilitudinemVelMentem ∧ (x = .angelus1W ∨ x = .angelus2W)⟩
  }
  refine ⟨M, defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨⟨?_, ?_, ?_, ?_⟩, fun _ _ _ _ h => h, fun _ _ h => h, ?_⟩
    · exact ⟨trivial, trivial, trivial, trivial, fun _ h => h,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, fun _ h => h,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, id, trivial, trivial, trivial, trivial,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, fun _ h => h,
        by decide, by decide, by decide, rfl⟩
    · intro a
      cases a <;> decide
  · -- CoreQ50_DeSubstantiaAngelorum
    refine ⟨⟨rfl, trivial, trivial, trivial, id, ⟨.angelus1W, Or.inl rfl⟩, ?_⟩,
            ⟨trivial, id, id, ?_⟩,
            ⟨trivial, trivial, trivial⟩,
            ⟨trivial, ⟨.angelus1W, .angelus2W, Or.inl rfl, Or.inr rfl, by decide⟩,
             fun _ _ _ _ h => h⟩,
            ⟨trivial, trivial, trivial, ?_⟩⟩
    · intro a ha
      rcases ha with rfl | rfl <;>
        exact ⟨rfl, by decide, by decide, by decide⟩
    · intro a ha
      rcases ha with rfl | rfl <;>
        exact ⟨(fun h => by cases h <;> contradiction),
               (fun h => by cases h <;> contradiction), by decide, trivial⟩
    · intro a ha
      exact ⟨ha, ha⟩
  · -- CoreQ51_DeComparationeAdCorpora
    refine ⟨⟨?_, ⟨.homoW, rfl, (fun h => by cases h.2), ⟨rfl, rfl⟩⟩⟩,
            ⟨id, trivial, ?_⟩,
            ⟨trivial, ?_⟩⟩
    · intro a ha
      exact ⟨ha, (fun h => by cases h.2), (fun h => by rcases ha with rfl | rfl <;> cases h)⟩
    · intro a ha
      exact ⟨(fun h => by rcases ha with rfl | rfl <;> cases h),
             (fun h => by rcases ha with rfl | rfl <;> cases h),
             ⟨(), ha⟩⟩
    · intro a _ ha _
      exact ⟨ha, id⟩
  · -- CoreQ52_DeComparationeAdLoca
    refine ⟨⟨rfl, ?_, ?_, ?_⟩,
            ⟨(fun h => h rfl), rfl, ?_, ?_⟩,
            ⟨id, ?_⟩⟩
    · intro c _ hc
      subst hc
      exact ⟨rfl, Or.inl ⟨rfl, rfl⟩, rfl, rfl⟩
    · intro a l ha
      refine ⟨ha, fun ⟨_, hEq⟩ => ⟨Or.inr (Or.inl ⟨rfl, ha, hEq⟩), ?_, ?_, ?_, ⟨ha, hEq⟩⟩⟩
      · intro h
        rcases h with ⟨_, h⟩ | ⟨h, _⟩ | ⟨h, _⟩ <;>
          (rcases ha with rfl | rfl <;> cases h)
      · intro h; rcases ha with rfl | rfl <;> cases h
      · intro h; rcases ha with rfl | rfl <;> cases h
    · intro a ha
      exact ⟨a, ha, rfl⟩
    · intro _
      exact ⟨Or.inr (Or.inr ⟨rfl, rfl⟩),
             (fun h => by
               rcases h with ⟨_, h⟩ | ⟨_, h, _⟩ | ⟨h, _⟩
               · cases h
               · rcases h with h | h <;> cases h
               · cases h),
             (fun h => by
               rcases h with ⟨_, h⟩ | ⟨_, h, _⟩ | ⟨h, _⟩
               · cases h
               · rcases h with h | h <;> cases h
               · cases h)⟩
    · intro a ha
      refine ⟨(fun h => by rcases ha with rfl | rfl <;> cases h),
              ha,
              (fun h => by rcases ha with rfl | rfl <;> cases h),
              id, ?_⟩
      intro l₁ l₂ h₁ h₂
      rcases h₁ with ⟨h, _⟩ | ⟨_, _, h1⟩ | ⟨h, _⟩ <;>
        (try (rcases ha with rfl | rfl <;> cases h))
      rcases h₂ with ⟨h, _⟩ | ⟨_, _, h2⟩ | ⟨h, _⟩ <;>
        (try (rcases ha with rfl | rfl <;> cases h))
      exact h1.trans h2.symm
    · intro a₁ a₂ l ha₁ ha₂ hNe h1 h2
      rcases h1 with ⟨h, _⟩ | ⟨_, _, h1⟩ | ⟨h, _⟩ <;>
        (try (rcases ha₁ with rfl | rfl <;> cases h))
      rcases h2 with ⟨h, _⟩ | ⟨_, _, h2⟩ | ⟨h, _⟩ <;>
        (try (rcases ha₂ with rfl | rfl <;> cases h))
      exact hNe (h1.symm.trans h2)
  · -- CoreQ53_DeMotuLocali
    refine ⟨⟨rfl, ?_⟩,
            ⟨fun _ _ _ => trivial, id, ?_⟩,
            ⟨by decide, ?_⟩⟩
    · intro a ha _
      exact ⟨ha, ha, ha⟩
    · intro a _
      exact ⟨rfl, (fun h => by cases h)⟩
    · intro a ha
      exact ⟨id, id, ⟨ha, rfl⟩, ⟨ha, rfl⟩⟩
  · -- CoreQ54_DeCognitioneAngelorum
    refine ⟨⟨trivial, trivial, trivial, rfl, ?_⟩,
            ⟨rfl, rfl, rfl, trivial, Or.inl rfl, Or.inr rfl, ?_, ⟨rfl, rfl⟩, rfl, rfl, ?_⟩,
            ⟨trivial, rfl, ?_⟩,
            ?_,
            ⟨Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl), ?_, ?_, ?_⟩⟩
    · intro a ha hEq
      rcases ha with rfl | rfl <;> cases hEq
    · intro h
      rcases h with h | h <;> cases h
    · intro a ha
      rcases ha with rfl | rfl <;>
        exact ⟨by decide, (fun h => by cases h), (fun h => by cases h)⟩
    · intro a ha
      rcases ha with rfl | rfl <;>
        exact ⟨(fun h => by cases h), (fun h => by cases h)⟩
    · intro a ha
      exact ⟨(fun h => by rcases ha with rfl | rfl <;> cases h),
             ha, id,
             (fun h => by rcases h.2 with h1 | h1 <;> cases h1),
             (fun h => by rcases h.2 with h1 | h1 <;> cases h1),
             ⟨rfl, ha⟩⟩
    · intro h
      rcases h with h | h | h <;> cases h
    · intro h
      rcases h with h | h | h <;> cases h
    · intro a ha
      exact ⟨⟨ha, Or.inl rfl⟩, ⟨ha, Or.inr rfl⟩,
             (fun h => by rcases h.2 with h1 | h1 <;> cases h1),
             (fun h => by rcases h.2 with h1 | h1 <;> cases h1),
             (fun h => by rcases h.2 with h1 | h1 <;> cases h1),
             id, ⟨rfl, ha⟩⟩

end FormalSumma.Adjudicated.I_Q50_Q54_DeAngelis
