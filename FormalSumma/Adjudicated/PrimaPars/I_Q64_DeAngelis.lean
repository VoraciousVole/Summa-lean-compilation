import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q64_DeAngelis

/-!
@provenance st_id="I.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "Virtus", "Ratio", "Conveniens", "SubstantiaSeparata", "Intellectus", "Voluntas", "LiberumArbitrium", "Passio", "Simpliciter", "SecundumQuid", "CorpusCaeleste", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Adjudicated formalization of Summa Theologiae Prima Pars, Question 64 (I_Q64_DeAngelis, 4 articles: De poena daemonum): preservation of natural intellectual knowledge and loss of affective wisdom (a. 1), obstinacy of angelic will from immovable apprehension (a. 2), volitional sorrow distinct from organic sensitive passion (a. 3), and twofold penal allocation in divine providence until the Judgment Day (a. 4). Imports Kernel interfaces and explicit ImplicitPremisesI_Q64_DeAngelis (IP-0641..IP-0644) with all 4 articles bijective in Disputatio."
-/

namespace FormalSumma.Adjudicated.I_Q64_DeAngelis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q64_DeAngelis

/-! ## Auxiliary Structural & Disputatio Types -/

/-- Canonical identifiers for all 4 articles in cluster `I_Q64_DeAngelis`. -/
inductive ArticulusCluster where
  | I_q64_a1
  | I_q64_a2
  | I_q64_a3
  | I_q64_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q64_a1 => ⟨"I.q64.a1"⟩
  | .I_q64_a2 => ⟨"I.q64.a2"⟩
  | .I_q64_a3 => ⟨"I.q64.a3"⟩
  | .I_q64_a4 => ⟨"I.q64.a4"⟩

/-- Objection tags up to the maximum objection count in this cluster (5 in `I.q64.a1` and `I.q64.a2`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad quintum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5
  deriving DecidableEq, Repr

/-- Sed contra tag (`SC_1` across all 4 articles). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- Unified disputatio target node (`OBJ_*` or `SC_*`). -/
inductive DisputatioTarget where
  | obj (tag : ObjectionTag)
  | sc  (tag : SedContraTag)
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Threefold division of truth-knowledge in `ST I, q. 64, a. 1`. -/
inductive GenusCognitionisVeritatis where
  | naturalis
  | gratiaeSpeculativa
  | gratiaeAffectivaSapientiae
  deriving DecidableEq, Repr

/-- Temporal/referential modes of angelic knowledge (`ST I, q. 64, a. 1, ad 3`). -/
inductive ModusCognitionisAngelicae where
  | matutinaInVerbo
  | vespertinaAdLaudemCreatoris
  | nocturnaNonRelataAdDeum
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for sorrow (`dolor`) in `ST I, q. 64, a. 3`. -/
inductive RespectusDoloris where
  | utPassioAppetitusSensitivi
  | utSimplexActusVoluntatis
  deriving DecidableEq, Repr

/-- Twofold penal place due to demons (`ST I, q. 64, a. 4`). -/
inductive LocusPoenalisDaemonum where
  | infernusRationeCulpae
  | aerCaliginosusRationeExercitationis
  deriving DecidableEq, Repr

/-- Pure data record describing the *Disputatio* structure of one article. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  replyMappings  : List (ReplyTag × DisputatioTarget × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* signature for each of the 4 bijective articles in `I_Q64_DeAngelis`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q64_a1 => ⟨.I_q64_a1, 5, 1, 5, true,
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .distinguishedSecundumQuid)]⟩
  | .I_q64_a2 => ⟨.I_q64_a2, 5, 1, 5, true,
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .distinguishedSecundumQuid)]⟩
  | .I_q64_a3 => ⟨.I_q64_a3, 3, 1, 3, true,
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q64_a4 => ⟨.I_q64_a4, 3, 1, 3, true,
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩

/-- Every article in `I_Q64_DeAngelis` has a strictly bijective *Disputatio* map (0 non-bijective articles). -/
theorem disputatio_all_bijective :
    ∀ a : ArticulusCluster, (disputatioOf a).bijective = true := by
  intro a
  cases a <;> rfl

/-! ## Open Canonical State Record (`I_Q64_DeAngelisState`) -/

/--
@provenance st_id="I.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "Virtus", "Ratio", "Conveniens", "SubstantiaSeparata", "Intellectus", "Voluntas", "LiberumArbitrium", "Passio"]
@english_summary "Open canonical state record for ST I, q. 64 (4 articles). All substantive Thomistic claims are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual fields for counterfeit-satisfiable mutants."
-/
structure I_Q64_DeAngelisState where
  -- Explicit isolated bridge premises (`IP-0641`..`IP-0644`)
  ip                                     : ImplicitPremisesI_Q64_DeAngelis
  -- Kernel backbones
  U                                      : Type
  onto                                   : OntologiaPrima U
  modalis                                : OrdoModalis
  daemon                                 : U
  angelusBonus                           : U
  homo                                   : U
  statusAngeliBoni                       : StatusViae
  statusDaemonis                         : StatusViae
  statusHominisInVia                     : StatusViae
  -- *Disputatio* interface
  hasObjection                           : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                           : ArticulusCluster → SedContraTag → Prop
  hasReply                               : ArticulusCluster → ReplyTag → Prop
  replyResolves                          : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  -- Article 1: De obtenebratione intellectus daemonum (`I.q64.a1`)
  cognitioInDaemoneAblata                : GenusCognitionisVeritatis → Prop
  cognitioInDaemoneDiminuta              : GenusCognitionisVeritatis → Prop
  potestSubtrahiExNaturaAngeli           : Prop
  donaNaturaliaIntegraManent             : Prop
  privatiCaritate                        : Prop
  revelatioDivinaPerAngelosVelEffectus   : Prop
  revelatioPlenaInVerbo                  : U → Prop
  cognitioNaturalisEssentiaeDei          : U → Prop
  puritasNaturae                         : U → Prop
  puritasGratiae                         : U → Prop
  habetModumCognitionis                  : U → ModusCognitionisAngelicae → Prop
  cognitioPerSubtilitatemNaturae         : Prop
  cognitioPerRevelationemAngelorum       : Prop
  cognitioPerLongamExperientiam          : Prop
  -- Article 2: De obstinatione voluntatis (`I.q64.a2`)
  positioOrigenisDeFlexibilitate         : Prop
  tollitStabilitatemBeatitudinis         : Prop
  confirmataInBono                       : U → Prop
  obstinataInMalo                        : U → Prop
  obstinatioExGravitateCulpae            : Prop
  obstinatioExConditioneNaturaeEtStatus  : Prop
  appetitusProportionaturApprehensivo    : Prop
  apprehenditImmobiliter                 : U → Prop
  apprehenditMobiliterDiscurrendo        : U → Prop
  flexibileAnteElectionem                : U → Prop
  flexibilePostElectionem                : U → Prop
  adhaeretImmobiliterPostElectionem      : U → Prop
  capaxPoenitentiae                      : U → Prop
  actusDeliberatusSemperMalus            : U → Prop
  actusNaturalisBonus                    : U → Prop
  -- Article 3: De dolore daemonum (`I.q64.a3`)
  dolorQual                              : QualifiedPred U RespectusDoloris
  timorQual                              : QualifiedPred U RespectusDoloris
  gaudiumQual                            : QualifiedPred U RespectusDoloris
  appetitusSensitivusInOrganoCorporali   : Prop
  habetOrganumCorporale                  : U → Prop
  dolorUtRenisusVoluntatis               : Prop
  multaVellentNonEsseQuaeSunt            : Prop
  poenaRepugnatVoluntati                 : Prop
  privatiBeatitudineNaturaliterAppetita  : Prop
  iniquaVoluntasCohibetur                : Prop
  dolorPropterPeccatum                   : U → Prop
  dolorPropterPoenam                     : U → Prop
  testaturBonitatemVoluntatis            : Prop
  testaturBonitatemNaturae               : Prop
  -- Article 4: De loco poenali daemonum (`I.q64.a4`)
  angeliMediiInterDeumEtHomines          : Prop
  providentiaProcureturInferioraPerSup   : Prop
  procuratioBoniHumaniDirecta            : Prop
  procuratioBoniHumaniIndirecta          : Prop
  procuratioIndirectaCausalitas          : CausalitasModus
  debeturLocusPoenalis                   : LocusPoenalisDaemonum → Prop
  aerCaliginosusUsqueAdIudicium          : Prop
  omnesMaliInInfernoPostIudicium        : Prop
  omnesBoniInCaeloPostIudicium           : Prop
  locusMutatNaturamAngeli                : Prop
  locusContristatVoluntatem              : Prop
  poenaDiminutaInAere                    : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All four explicit bridge premises (`IP-0641`..`IP-0644`) are active in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q64_DeAngelisState) : Prop :=
  M.ip.ip_0641_simplicitas_substantiae_et_natura_integra ∧
  M.ip.ip_0642_proportio_appetitus_et_immobilitas_electionis ∧
  M.ip.ip_0643_passio_organica_vs_simplex_actus_voluntatis ∧
  M.ip.ip_0644_mediatio_providentiae_et_locus_non_corporalis

/-- Exact bijective *Disputatio* soundness across all 4 articles of `I_Q64_DeAngelis`. -/
def DisputatioWellFormed (M : I_Q64_DeAngelisState) : Prop :=
  (∀ a o, M.hasObjection a o →
    ∃ r m, M.hasReply a r ∧ M.replyResolves a r (.obj o) m) ∧
  (∀ a r t m, M.replyResolves a r t m → (r, t, m) ∈ (disputatioOf a).replyMappings) ∧
  (∀ a r t m, (r, t, m) ∈ (disputatioOf a).replyMappings → M.replyResolves a r t m) ∧
  -- I.q64.a1 (5 OBJ, 1 SC, 5 RES)
  (M.hasObjection .I_q64_a1 .obj1 ∧ M.hasObjection .I_q64_a1 .obj2 ∧
   M.hasObjection .I_q64_a1 .obj3 ∧ M.hasObjection .I_q64_a1 .obj4 ∧
   M.hasObjection .I_q64_a1 .obj5 ∧ M.hasSedContra .I_q64_a1 .sc1 ∧
   M.hasReply .I_q64_a1 .res1 ∧ M.hasReply .I_q64_a1 .res2 ∧
   M.hasReply .I_q64_a1 .res3 ∧ M.hasReply .I_q64_a1 .res4 ∧
   M.hasReply .I_q64_a1 .res5) ∧
  -- I.q64.a2 (5 OBJ, 1 SC, 5 RES)
  (M.hasObjection .I_q64_a2 .obj1 ∧ M.hasObjection .I_q64_a2 .obj2 ∧
   M.hasObjection .I_q64_a2 .obj3 ∧ M.hasObjection .I_q64_a2 .obj4 ∧
   M.hasObjection .I_q64_a2 .obj5 ∧ M.hasSedContra .I_q64_a2 .sc1 ∧
   M.hasReply .I_q64_a2 .res1 ∧ M.hasReply .I_q64_a2 .res2 ∧
   M.hasReply .I_q64_a2 .res3 ∧ M.hasReply .I_q64_a2 .res4 ∧
   M.hasReply .I_q64_a2 .res5) ∧
  -- I.q64.a3 (3 OBJ, 1 SC, 3 RES)
  (M.hasObjection .I_q64_a3 .obj1 ∧ M.hasObjection .I_q64_a3 .obj2 ∧
   M.hasObjection .I_q64_a3 .obj3 ∧ M.hasSedContra .I_q64_a3 .sc1 ∧
   M.hasReply .I_q64_a3 .res1 ∧ M.hasReply .I_q64_a3 .res2 ∧
   M.hasReply .I_q64_a3 .res3 ∧ ¬ M.hasReply .I_q64_a3 .res4) ∧
  -- I.q64.a4 (3 OBJ, 1 SC, 3 RES)
  (M.hasObjection .I_q64_a4 .obj1 ∧ M.hasObjection .I_q64_a4 .obj2 ∧
   M.hasObjection .I_q64_a4 .obj3 ∧ M.hasSedContra .I_q64_a4 .sc1 ∧
   M.hasReply .I_q64_a4 .res1 ∧ M.hasReply .I_q64_a4 .res2 ∧
   M.hasReply .I_q64_a4 .res3 ∧ ¬ M.hasReply .I_q64_a4 .res4)

/-- Core Thomistic theses of `I.q64.a1`: *De obtenebratione intellectus daemonum*. -/
def CoreQ64_a1 (M : I_Q64_DeAngelisState) : Prop :=
  M.onto.gradus M.daemon = GradusEntis.substantiaSeparataAngelus ∧
  M.onto.gradus M.angelusBonus = GradusEntis.substantiaSeparataAngelus ∧
  ¬ M.cognitioInDaemoneAblata .naturalis ∧
  ¬ M.cognitioInDaemoneDiminuta .naturalis ∧
  ¬ M.potestSubtrahiExNaturaAngeli ∧
  M.donaNaturaliaIntegraManent ∧
  ¬ M.cognitioInDaemoneAblata .gratiaeSpeculativa ∧
  M.cognitioInDaemoneDiminuta .gratiaeSpeculativa ∧
  M.revelatioDivinaPerAngelosVelEffectus ∧
  ¬ M.revelatioPlenaInVerbo M.daemon ∧
  M.revelatioPlenaInVerbo M.angelusBonus ∧
  M.cognitioInDaemoneAblata .gratiaeAffectivaSapientiae ∧
  M.privatiCaritate ∧
  ¬ M.cognitioNaturalisEssentiaeDei M.daemon ∧
  ¬ M.cognitioNaturalisEssentiaeDei M.angelusBonus ∧
  M.puritasNaturae M.daemon ∧
  ¬ M.puritasGratiae M.daemon ∧
  ¬ M.habetModumCognitionis M.daemon .matutinaInVerbo ∧
  ¬ M.habetModumCognitionis M.daemon .vespertinaAdLaudemCreatoris ∧
  M.habetModumCognitionis M.daemon .nocturnaNonRelataAdDeum ∧
  M.habetModumCognitionis M.angelusBonus .matutinaInVerbo ∧
  M.habetModumCognitionis M.angelusBonus .vespertinaAdLaudemCreatoris ∧
  M.cognitioPerSubtilitatemNaturae ∧
  M.cognitioPerRevelationemAngelorum ∧
  M.cognitioPerLongamExperientiam

/-- Core Thomistic theses of `I.q64.a2`: *De obstinatione voluntatis*. -/
def CoreQ64_a2 (M : I_Q64_DeAngelisState) : Prop :=
  M.statusAngeliBoni = StatusViae.comprehensorBeatus ∧
  M.statusDaemonis = StatusViae.damnatus ∧
  M.statusHominisInVia = StatusViae.inVia ∧
  ¬ M.positioOrigenisDeFlexibilitate ∧
  M.tollitStabilitatemBeatitudinis ∧
  M.confirmataInBono M.angelusBonus ∧
  M.obstinataInMalo M.daemon ∧
  ¬ M.obstinatioExGravitateCulpae ∧
  M.obstinatioExConditioneNaturaeEtStatus ∧
  M.appetitusProportionaturApprehensivo ∧
  M.apprehenditImmobiliter M.daemon ∧
  M.apprehenditImmobiliter M.angelusBonus ∧
  M.apprehenditMobiliterDiscurrendo M.homo ∧
  M.flexibileAnteElectionem M.daemon ∧
  ¬ M.flexibilePostElectionem M.daemon ∧
  M.adhaeretImmobiliterPostElectionem M.daemon ∧
  M.adhaeretImmobiliterPostElectionem M.angelusBonus ∧
  M.flexibileAnteElectionem M.homo ∧
  M.flexibilePostElectionem M.homo ∧
  ¬ M.capaxPoenitentiae M.daemon ∧
  M.actusDeliberatusSemperMalus M.daemon ∧
  M.actusNaturalisBonus M.daemon

/-- Core Thomistic theses of `I.q64.a3`: *De dolore daemonum*. -/
def CoreQ64_a3 (M : I_Q64_DeAngelisState) : Prop :=
  ¬ M.habetOrganumCorporale M.daemon ∧
  M.appetitusSensitivusInOrganoCorporali ∧
  ¬ M.dolorQual.simpliciter M.daemon ∧
  ¬ M.dolorQual.secundumQuid .utPassioAppetitusSensitivi M.daemon ∧
  M.dolorQual.secundumQuid .utSimplexActusVoluntatis M.daemon ∧
  ¬ M.timorQual.simpliciter M.daemon ∧
  ¬ M.timorQual.secundumQuid .utPassioAppetitusSensitivi M.daemon ∧
  M.timorQual.secundumQuid .utSimplexActusVoluntatis M.daemon ∧
  ¬ M.gaudiumQual.secundumQuid .utPassioAppetitusSensitivi M.daemon ∧
  M.dolorUtRenisusVoluntatis ∧
  M.multaVellentNonEsseQuaeSunt ∧
  M.poenaRepugnatVoluntati ∧
  M.privatiBeatitudineNaturaliterAppetita ∧
  M.iniquaVoluntasCohibetur ∧
  ¬ M.dolorPropterPeccatum M.daemon ∧
  M.dolorPropterPoenam M.daemon ∧
  M.testaturBonitatemVoluntatis ∧
  M.testaturBonitatemNaturae

/-- Core Thomistic theses of `I.q64.a4`: *De loco poenali daemonum*. -/
def CoreQ64_a4 (M : I_Q64_DeAngelisState) : Prop :=
  M.angeliMediiInterDeumEtHomines ∧
  M.providentiaProcureturInferioraPerSup ∧
  M.procuratioBoniHumaniDirecta ∧
  M.procuratioBoniHumaniIndirecta ∧
  M.modalis.conveniens M.procuratioBoniHumaniDirecta ∧
  M.modalis.conveniens M.procuratioBoniHumaniIndirecta ∧
  M.procuratioIndirectaCausalitas = CausalitasModus.perAccidens ∧
  M.debeturLocusPoenalis .infernusRationeCulpae ∧
  M.debeturLocusPoenalis .aerCaliginosusRationeExercitationis ∧
  M.aerCaliginosusUsqueAdIudicium ∧
  M.omnesMaliInInfernoPostIudicium ∧
  M.omnesBoniInCaeloPostIudicium ∧
  ¬ M.locusMutatNaturamAngeli ∧
  M.locusContristatVoluntatem ∧
  ¬ M.poenaDiminutaInAere

/-- Restrictive block-level *Respondeo* hypothesis conjoining explicit `IP-0641`..`IP-0644`,
bijective *Disputatio* soundness across all 4 articles, and all core doctrinal theses of `ST I, q. 64`. -/
def RespondeoBody (M : I_Q64_DeAngelisState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ64_a1 M ∧
  CoreQ64_a2 M ∧
  CoreQ64_a3 M ∧
  CoreQ64_a4 M

/-! ## Adjudicated Article Theorems (`I.q64.a1` .. `I.q64.a4`, 4 Articles) -/

/--
@provenance st_id="I.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "SubstantiaSeparata", "Intellectus", "Simpliciter", "SecundumQuid"]
@english_summary "The demons' natural knowledge of truth is neither removed nor diminished, because their separated substance is simple and their natural gifts remain entire (IP-0641); speculative grace-knowledge is diminished rather than abolished, whereas affective wisdom (charity) is utterly lost, leaving their unreferred natural knowledge nocturnal rather than evening or morning."
-/
theorem thm_I_q64_a1 (M : I_Q64_DeAngelisState) (hB : RespondeoBody M) :
    M.onto.gradus M.daemon = GradusEntis.substantiaSeparataAngelus ∧
    ¬ M.cognitioInDaemoneAblata .naturalis ∧
    ¬ M.cognitioInDaemoneDiminuta .naturalis ∧
    M.donaNaturaliaIntegraManent ∧
    ¬ M.potestSubtrahiExNaturaAngeli ∧
    ¬ M.cognitioInDaemoneAblata .gratiaeSpeculativa ∧
    M.cognitioInDaemoneDiminuta .gratiaeSpeculativa ∧
    ¬ M.revelatioPlenaInVerbo M.daemon ∧
    M.cognitioInDaemoneAblata .gratiaeAffectivaSapientiae ∧
    M.privatiCaritate ∧
    ¬ M.cognitioNaturalisEssentiaeDei M.daemon ∧
    M.puritasNaturae M.daemon ∧
    ¬ M.puritasGratiae M.daemon ∧
    ¬ M.habetModumCognitionis M.daemon .matutinaInVerbo ∧
    ¬ M.habetModumCognitionis M.daemon .vespertinaAdLaudemCreatoris ∧
    M.habetModumCognitionis M.daemon .nocturnaNonRelataAdDeum ∧
    M.cognitioPerSubtilitatemNaturae ∧
    M.cognitioPerRevelationemAngelorum ∧
    M.cognitioPerLongamExperientiam ∧
    M.ip.ip_0641_simplicitas_substantiae_et_natura_integra ∧
    M.replyResolves .I_q64_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q64_a1 .res5 (.obj .obj5) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, hA1, _, _, _⟩ := hB
  obtain ⟨hGradD, _, hNatNotAbl, hNatNotDim, hNoSub, hIntegra,
          hSpecNotAbl, hSpecDim, _, hNotVerboD, _, hAffAbl, hPrivCar,
          hNoEssD, _, hPurNat, hNoPurGrat, hNoMat, hNoVesp, hNoct, _, _,
          hSubt, hRevAng, hExp⟩ := hA1
  have hRes1 := hDisp.2.2.1 .I_q64_a1 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hRes5 := hDisp.2.2.1 .I_q64_a1 .res5 (.obj .obj5) .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hGradD, hNatNotAbl, hNatNotDim, hIntegra, hNoSub,
    hSpecNotAbl, hSpecDim, hNotVerboD, hAffAbl, hPrivCar,
    hNoEssD, hPurNat, hNoPurGrat, hNoMat, hNoVesp, hNoct,
    hSubt, hRevAng, hExp, hIP.1, hRes1, hRes5⟩

/--
@provenance st_id="I.q64.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "LiberumArbitrium", "Intellectus", "Ratio", "Natura"]
@english_summary "Refuting Origen, the will of good angels is confirmed in good and the will of demons is obstinate in evil, not from the gravity of sin but from the condition of angelic nature and state (IP-0642): because angelic intellect apprehends immovably like first principles, angelic free-will is flexible to opposites before choice but adheres immovably after choice."
-/
theorem thm_I_q64_a2 (M : I_Q64_DeAngelisState) (hB : RespondeoBody M) :
    M.statusAngeliBoni = StatusViae.comprehensorBeatus ∧
    M.statusDaemonis = StatusViae.damnatus ∧
    M.statusHominisInVia = StatusViae.inVia ∧
    ¬ M.positioOrigenisDeFlexibilitate ∧
    M.confirmataInBono M.angelusBonus ∧
    M.obstinataInMalo M.daemon ∧
    ¬ M.obstinatioExGravitateCulpae ∧
    M.obstinatioExConditioneNaturaeEtStatus ∧
    M.appetitusProportionaturApprehensivo ∧
    M.apprehenditImmobiliter M.daemon ∧
    M.apprehenditMobiliterDiscurrendo M.homo ∧
    M.flexibileAnteElectionem M.daemon ∧
    ¬ M.flexibilePostElectionem M.daemon ∧
    M.adhaeretImmobiliterPostElectionem M.daemon ∧
    M.flexibilePostElectionem M.homo ∧
    ¬ M.capaxPoenitentiae M.daemon ∧
    M.actusDeliberatusSemperMalus M.daemon ∧
    M.actusNaturalisBonus M.daemon ∧
    M.ip.ip_0642_proportio_appetitus_et_immobilitas_electionis ∧
    M.replyResolves .I_q64_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q64_a2 .res5 (.obj .obj5) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, hA2, _, _⟩ := hB
  obtain ⟨hStB, hStD, hStH, hNoOrig, _, hConf, hObst, hNoGrav, hCond,
          hProp, hImmD, _, hMobH, hFlexAnteD, hNotFlexPostD, hAdhD, _,
          _, hFlexPostH, hNoPoen, hDelibMal, hNatBon⟩ := hA2
  have hRes1 := hDisp.2.2.1 .I_q64_a2 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hRes5 := hDisp.2.2.1 .I_q64_a2 .res5 (.obj .obj5) .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hStB, hStD, hStH, hNoOrig, hConf, hObst, hNoGrav, hCond,
    hProp, hImmD, hMobH, hFlexAnteD, hNotFlexPostD, hAdhD, hFlexPostH,
    hNoPoen, hDelibMal, hNatBon, hIP.2.1, hRes1, hRes5⟩

/--
@provenance st_id="I.q64.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Passio", "Voluntas", "Simpliciter", "SecundumQuid", "Natura"]
@english_summary "Sorrow, fear, and joy cannot exist in demons as passions of the corporeal sensitive appetite (denied simpliciter), yet sorrow necessarily exists in them secundum quid as a simple act of the will resisting what is or is not (IP-0643); they grieve not for sin itself (which would witness a good will) but for punishment (witnessing to a good nature)."
-/
theorem thm_I_q64_a3 (M : I_Q64_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.habetOrganumCorporale M.daemon ∧
    ¬ M.dolorQual.simpliciter M.daemon ∧
    ¬ M.dolorQual.secundumQuid .utPassioAppetitusSensitivi M.daemon ∧
    M.dolorQual.secundumQuid .utSimplexActusVoluntatis M.daemon ∧
    ¬ M.timorQual.secundumQuid .utPassioAppetitusSensitivi M.daemon ∧
    M.timorQual.secundumQuid .utSimplexActusVoluntatis M.daemon ∧
    M.dolorUtRenisusVoluntatis ∧
    M.poenaRepugnatVoluntati ∧
    M.privatiBeatitudineNaturaliterAppetita ∧
    M.iniquaVoluntasCohibetur ∧
    ¬ M.dolorPropterPeccatum M.daemon ∧
    M.dolorPropterPoenam M.daemon ∧
    M.testaturBonitatemNaturae ∧
    M.ip.ip_0643_passio_organica_vs_simplex_actus_voluntatis ∧
    M.replyResolves .I_q64_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q64_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hA3, _⟩ := hB
  obtain ⟨hNoOrg, _, hNotSimpD, hNotPassD, hVolD, _, hNotPassT, hVolT, _,
          hRenisus, _, hPoenaRep, hPrivBeat, hCohib, hNoPecc, hPoen, _, hBonNat⟩ := hA3
  have _ := distinguo_simpliciter_secundumQuid M.dolorQual M.daemon .utSimplexActusVoluntatis hNotSimpD hVolD
  have hRes1 := hDisp.2.2.1 .I_q64_a3 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hRes3 := hDisp.2.2.1 .I_q64_a3 .res3 (.obj .obj3) .refutedPremise (by simp [disputatioOf])
  exact ⟨hNoOrg, hNotSimpD, hNotPassD, hVolD, hNotPassT, hVolT,
    hRenisus, hPoenaRep, hPrivBeat, hCohib, hNoPecc, hPoen, hBonNat,
    hIP.2.2.1, hRes1, hRes3⟩

/--
@provenance st_id="I.q64.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Ratio", "Natura", "Voluntas"]
@english_summary "Angels stand midway between God and men, and divine providence procures inferior welfare through superior orders: directly through good angels and indirectly (per accidens, IP-0644) by exercising human virtue against wicked spirits. Thus demons have a twofold penal locus—hell by guilt, and this darksome atmosphere until Judgment Day for human trial—which is penal not by altering their nature but by saddening their will."
-/
theorem thm_I_q64_a4 (M : I_Q64_DeAngelisState) (hB : RespondeoBody M) :
    M.angeliMediiInterDeumEtHomines ∧
    M.providentiaProcureturInferioraPerSup ∧
    M.procuratioBoniHumaniDirecta ∧
    M.procuratioBoniHumaniIndirecta ∧
    M.modalis.possibile M.procuratioBoniHumaniDirecta ∧
    M.modalis.possibile M.procuratioBoniHumaniIndirecta ∧
    M.procuratioIndirectaCausalitas = CausalitasModus.perAccidens ∧
    M.procuratioIndirectaCausalitas ≠ CausalitasModus.perSe ∧
    M.debeturLocusPoenalis .infernusRationeCulpae ∧
    M.debeturLocusPoenalis .aerCaliginosusRationeExercitationis ∧
    M.aerCaliginosusUsqueAdIudicium ∧
    M.omnesMaliInInfernoPostIudicium ∧
    M.omnesBoniInCaeloPostIudicium ∧
    ¬ M.locusMutatNaturamAngeli ∧
    M.locusContristatVoluntatem ∧
    ¬ M.poenaDiminutaInAere ∧
    M.ip.ip_0644_mediatio_providentiae_et_locus_non_corporalis ∧
    M.replyResolves .I_q64_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q64_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, hA4⟩ := hB
  obtain ⟨hMed, hProv, hDir, hIndir, hConvDir, hConvIndir, hPerAcc,
          hInf, hAer, hUsque, hPostMali, hPostBoni, hNoMut, hContr, hNoDim⟩ := hA4
  have hPossDir := M.modalis.conv_impl_poss M.procuratioBoniHumaniDirecta hConvDir
  have hPossIndir := M.modalis.conv_impl_poss M.procuratioBoniHumaniIndirecta hConvIndir
  have hNotPerSe : M.procuratioIndirectaCausalitas ≠ CausalitasModus.perSe := by
    intro hEq
    have hContra := hPerAcc.symm.trans hEq
    cases hContra
  have hRes1 := hDisp.2.2.1 .I_q64_a4 .res1 (.obj .obj1) .refutedPremise (by simp [disputatioOf])
  have hRes3 := hDisp.2.2.1 .I_q64_a4 .res3 (.obj .obj3) .refutedPremise (by simp [disputatioOf])
  exact ⟨hMed, hProv, hDir, hIndir, hPossDir, hPossIndir, hPerAcc, hNotPerSe,
    hInf, hAer, hUsque, hPostMali, hPostBoni, hNoMut, hContr, hNoDim,
    hIP.2.2.2, hRes1, hRes3⟩

/-- Auxiliary invariance witness confirming the core metaphysical and providential claims of `I.q64.a4`
stand whether medieval elemental/spatial cosmology (`IP-PHYS-0641`) holds or is falsified under `ModernDetachedCosmology`. -/
theorem thm_I_q64_a4_phys_invariant (M : I_Q64_DeAngelisState) (hB : RespondeoBody M) :
    (M.angeliMediiInterDeumEtHomines ∧
     M.providentiaProcureturInferioraPerSup ∧
     ¬ M.locusMutatNaturamAngeli ∧
     M.locusContristatVoluntatem) ∧
    @PhysicalCosmologyPremisesI_Q64_DeAngelis.ip_phys_0641_aer_caliginosus_et_locus_elementorum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q64_DeAngelis.ip_phys_0641_aer_caliginosus_et_locus_elementorum
      ModernDetachedCosmology detachedPhysIP := by
  obtain ⟨_, _, _, _, _, hA4⟩ := hB
  obtain ⟨hMed, hProv, _, _, _, _, _, _, _, _, _, _, hNoMut, hContr, _⟩ := hA4
  exact ⟨⟨hMed, hProv, hNoMut, hContr⟩,
    ip_phys_0641_cosmology_sensitive.1, ip_phys_0641_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.I_Q64_DeAngelis
