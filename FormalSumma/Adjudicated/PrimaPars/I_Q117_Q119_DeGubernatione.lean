import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q117_Q119_DeGubernatione

/-!
@provenance st_id="I.q117.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "AnimaSeparata", "PerSe", "Conveniens", "Virtus", "Substantia", "Ens", "Ratio", "Accidens", "Simpliciter", "SecundumQuid", "PerAccidens", "MateriaSignata", "Possibile", "CognitioMedium"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae Prima Pars, Questions 117-119 (I_Q117_Q119_DeGubernatione, 9 articles): Action of Man on Man, Angels, and Bodies (q. 117), Transmission of the Human Soul (q. 118), and Propagation of Man as to the Body (q. 119). Imports Kernel interfaces and ImplicitPremisesI_Q117_Q119_DeGubernatione (IP-1171..IP-1175), verifies bijective Disputatio coverage across all 9 articles (zero non-bijective articles), and maintains strict invariance from 13th-century PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q117_Q119_DeGubernatione

/-! ## Auxiliary Structural & Disputatio Types -/

/-- Canonical identifiers for all 9 articles in cluster `I_Q117_Q119_DeGubernatione`. -/
inductive ArticulusCluster where
  | I_q117_a1 | I_q117_a2 | I_q117_a3 | I_q117_a4
  | I_q118_a1 | I_q118_a2 | I_q118_a3
  | I_q119_a1 | I_q119_a2
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q117_a1 => ⟨"I.q117.a1"⟩
  | .I_q117_a2 => ⟨"I.q117.a2"⟩
  | .I_q117_a3 => ⟨"I.q117.a3"⟩
  | .I_q117_a4 => ⟨"I.q117.a4"⟩
  | .I_q118_a1 => ⟨"I.q118.a1"⟩
  | .I_q118_a2 => ⟨"I.q118.a2"⟩
  | .I_q118_a3 => ⟨"I.q118.a3"⟩
  | .I_q119_a1 => ⟨"I.q119.a1"⟩
  | .I_q119_a2 => ⟨"I.q119.a2"⟩

/-- Objection tags up to the maximum objection count in this cluster (5 in `I.q118.a2` and `I.q119.a1`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5
  deriving DecidableEq, Repr

/-- 1-based ordinal index of an `ObjectionTag`. -/
def ObjectionTag.toNat : ObjectionTag → Nat
  | .obj1 => 1
  | .obj2 => 2
  | .obj3 => 3
  | .obj4 => 4
  | .obj5 => 5

/-- Reply tags (`Ad primum` .. `Ad quintum`) up to the maximum reply count in this cluster (5). -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5
  deriving DecidableEq, Repr

/-- 1-based ordinal index of a `ReplyTag`. -/
def ReplyTag.toNat : ReplyTag → Nat
  | .res1 => 1
  | .res2 => 2
  | .res3 => 3
  | .res4 => 4
  | .res5 => 5

/-- Sed contra tag (all 9 articles have exactly 1 Sed Contra). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- 1-based ordinal index of a `SedContraTag`. -/
def SedContraTag.toNat : SedContraTag → Nat
  | .sc1 => 1

/-- Target of a reply node in the *Disputatio* graph (`OBJ_*` or `SC_*`). -/
inductive DisputatioTarget where
  | obj : ObjectionTag → DisputatioTarget
  | sc  : SedContraTag → DisputatioTarget
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | directRespondeo
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for self-discovery vs. magisterial teaching (`I.q117.a1 ad 4`). -/
inductive RespectusDoctrinae where
  | cognitioInCommuniPerPrincipia
  | scientiaDistinctaEtPerfectaMagistri
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for human speech vs. illumination toward angels (`I.q117.a2`). -/
inductive RespectusLocutionisAdAngelos where
  | manifestatioCogitationumCordis
  | illuminatioDeRebusDivinis
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for sensitive soul subsistence and seminal virtue (`I.q118.a1`). -/
inductive RespectusVirtutisSeminalis where
  | virtualiterUtInstrumentum
  | formaSubsistensPerSe
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for parental generation of man (`I.q118.a2`). -/
inductive RespectusGenerationisHominis where
  | perDispositionemMateriae
  | causatioAnimaeIntellectivae
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for conversion of food into human flesh (`I.q119.a1`). -/
inductive RespectusConversionisAlimenti where
  | secundumSpeciemPerConversionem
  | secundumTotamMateriamSineFluxu
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for generation from the substance of the begetter (`I.q119.a2 ad 1`). -/
inductive RespectusSeminisExSubstantia where
  | inPotentiaEtVirtuteFormae
  | decisioExMembrisInActu
  deriving DecidableEq, Repr

/-- Pure data record describing the *Disputatio* structure of one article. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  directRespObjs : List ObjectionTag
  replyMappings  : List (ReplyTag × DisputatioTarget × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* signature for each of the 9 articles in `I_Q117_Q119_DeGubernatione`
(all 9 articles are bijective; non-bijective Disputatio articles: none). -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q117_a1 => ⟨.I_q117_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q117_a2 => ⟨.I_q117_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q117_a3 => ⟨.I_q117_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q117_a4 => ⟨.I_q117_a4, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise)]⟩
  | .I_q118_a1 => ⟨.I_q118_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid), (.res4, .obj .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q118_a2 => ⟨.I_q118_a2, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise)]⟩
  | .I_q118_a3 => ⟨.I_q118_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q119_a1 => ⟨.I_q119_a1, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .distinguishedSecundumQuid)]⟩
  | .I_q119_a2 => ⟨.I_q119_a2, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .refutedPremise)]⟩

/-! ## Canonical Carrier State (`I_Q117_Q119_DeGubernationeState`) -/

/--
@provenance st_id="I.q117.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "AnimaSeparata", "PerSe", "Conveniens", "Virtus", "Substantia", "Ens", "Ratio", "Simpliciter", "SecundumQuid", "MateriaSignata", "Possibile"]
@english_summary "Open canonical state record for ST I, qq. 117-119 (9 articles). Doctrinal assertions are deferred to RespondeoBody so adversarial verifiers can instantiate Ω₀ directly and flip individual Prop fields for counterfeit-satisfiable mutants."
-/
structure I_Q117_Q119_DeGubernationeState where
  -- Explicit isolated bridge assumptions (`IP-1171`..`IP-1175`)
  ip                                                       : FormalSumma.ImplicitPremises.I_Q117_Q119_DeGubernatione.ImplicitPremisesI_Q117_Q119_DeGubernatione
  -- Core Kernel backbones
  U                                                        : Type
  ontologia                                                : OntologiaPrima U
  ordoModalis                                              : OrdoModalis
  distinctioCarnis                                         : DistinctioReEtRatione Ratio
  mediumDoctrinae                                          : CognitioMedium U Ratio
  deus                                                     : U
  angelus                                                  : U
  homoMagister                                             : U
  homoDiscipulus                                           : U
  animaSeparata                                            : U
  animalBrutum                                             : U
  scientiaPropriaDiscipuli                                 : QualifiedPred U RespectusDoctrinae
  actioHominisInAngelum                                    : QualifiedPred U RespectusLocutionisAdAngelos
  subsistentiaAnimaeSensitivae                             : QualifiedPred U RespectusVirtutisSeminalis
  generatioHominisAGenerante                               : QualifiedPred U RespectusGenerationisHominis
  permanenciaAlimentiInCorpore                             : QualifiedPred U RespectusConversionisAlimenti
  generatioExSubstantiaGenerantis                          : QualifiedPred U RespectusSeminisExSubstantia
  -- *Disputatio* interface
  hasObjection                                             : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                                             : ArticulusCluster → SedContraTag → Prop
  hasReply                                                 : ArticulusCluster → ReplyTag → Prop
  replyResolves                                            : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  directRespondeoResolves                                  : ArticulusCluster → ObjectionTag → Prop
  -- Question 117, Article 1: Utrum unus homo possit docere alium
  homoPotestDocereAliumCausandoScientiam                   : Prop
  docensAgitUtPrincipiumExteriusCoadiuvans                 : Prop
  intellectusPossibilisInPotentiaPuraAdIntelligibilia      : Prop
  intellectusDiscipuliEtMagistriMultiplicati               : Prop
  docensProponitSignaEtOrdinemPrincipiorumAdConclusiones   : Prop
  omnesIntellectusHumaniEiusdemGradusNaturalis             : Prop
  unusIntellectusPossibilisOmniumHominum                   : Prop
  addiscereEstTantumReminisci                              : Prop
  magisterCausatLumenIntellectusAutSpeciesDirecte          : Prop
  scientiaInMagistroEstQualitasActivaNaturalis             : Prop
  -- Question 117, Article 2: Utrum homo possit docere Angelum
  maximiHominesSubiciunturMinimorumAngelorumGradui         : Prop
  homoPotestManifestareAngelisCogitationesCordisPerLocutionem : Prop
  solusDeusNovitAbsconditaCordis                           : Prop
  angeliIlluminanturAbHominibusDeRebusDivinis              : Prop
  homoInViaActualiterMaiorAngelo                           : Prop
  apostoliDocueruntAngelosIlluminandoDeDivinitate          : Prop
  -- Question 117, Article 3: Utrum homo per virtutem animae possit immutare materiam corporalem
  materiaCorporalisObeditAdNutumSoliDeo                    : Prop
  agensNaturaleAdFormamCompositumExMateriaEtForma          : Prop
  animaHumanaImmutatExterioremMateriamTantumMediantibusCorporibus : Prop
  sanctiFaciuntMiraculaVirtuteGratiaeNonNaturae            : Prop
  materiaCorporalisNaturaliterObeditSubstantiaeSpirituali  : Prop
  animaPerSolamApprehensionemSineCorporeImmutatExterioremMateriam : Prop
  -- Question 117, Article 4: Utrum anima separata possit movere corpora motu locali
  animaUnitaMovetCorpusTantumUtVivificatum                 : Prop
  nullumCorpusVivificaturAbAnimaSeparata                   : Prop
  virtusAnimaeNaturaliterDeterminataAdCorpusProprium       : Prop
  animaSeparataVirtuteDivinaExceditLimitesNaturales        : Prop
  animaSeparataNaturaliVirtutePotestMovereCorpusLocaliter  : Prop
  daemonesVereSuntAnimaeMortuorumInNecromantia             : Prop
  -- Question 118, Article 1: Utrum anima sensitiva traducatur cum semine
  animaSensitivaTraduciturCumSemine                        : Prop
  animaSensitivaNonEstFormaSubsistensPerSe                 : Prop
  fieriProprieCompetitCompositisNonFormisInhaerentibus     : Prop
  virtusActivaInSemineEstInstrumentumDerivatumAbAnimaGenerantis : Prop
  animaSensitivaBrutorumCreaturImmediateADeo               : Prop
  virtusSeminalisIpsaFitAnimaSensitiva                     : Prop
  -- Question 118, Article 2: Utrum anima intellectiva traducatur cum semine
  virtusActivaInMateriaNonProducitEffectumImmaterialem     : Prop
  animaIntellectivaTranscenditMateriamOperatioSineOrgano   : Prop
  animaIntellectivaEstFormaSubsistensCuiCompetitEsseEtFieri : Prop
  animaIntellectivaProduciturSolumPerCreationemADeo        : Prop
  virtusSeminalisDisponitMateriamUtAgensInferiusSubDeo     : Prop
  animaIntellectivaTraduciturCumSemine                     : Prop
  tresAnimaeDistinctaeSimultaneaeInHomine                  : Prop
  animaVegetativaPerMutationemGradualemFitIntellectiva     : Prop
  -- Question 118, Article 3: Utrum omnes animae fuerint simul creatae
  animaeHumanaeCreanturSimulCumInfusioneInCorpora          : Prop
  unioAnimaeAdCorpusEstNaturalisEtPerSe                    : Prop
  nonEstConveniensDeumIncipereAbImperfectisEtPraeterNaturam : Prop
  quiesSeptimiDieiExcluditNovasSpeciesNonNovaIndividua     : Prop
  animaeHumanaePraecreataeSimulAbInitioMundi               : Prop
  unioAnimaeAdCorpusEstPerAccidensVelPoenalis              : Prop
  animaSolaEstHomo                                         : Prop
  -- Question 119, Article 1: Utrum aliquid de alimento convertatur in veritatem humanae naturae
  unumquodqueSeHabetAdVeritatemSicutAdEsse                 : Prop
  alimentumVereConvertiturInVeritatemHumanaeNaturae        : Prop
  naturaIndividualisIncluditMateriamSignatamEtFormamIndividuatam : Prop
  multiplicatioMateriaeFitPerConversionemAlteriusNonExNihilo : Prop
  formaHumanaRestrictaEstAdUnamMateriamPrimamIndividuam    : Prop
  nutritioEstTantumMixturaSineConversioneSubstantiali     : Prop
  -- Question 119, Article 2: Utrum semen sit de superfluo alimenti
  semenEstDeSuperfluoAlimentiAnteConversionemInMembra      : Prop
  semenEstTotumInPotentiaHabensVirtutemAdTotumCorpus      : Prop
  reductioDePotentiaAdActumFitGradatim                     : Prop
  similitudoGeneratiSequiturFormamAgentisNonMateriam       : Prop
  christusInAdamSecundumSubstantiamCorporeamNonVirtutemSeminalem : Prop
  semenEstDecisioExMembrisIamFormatis                      : Prop
  semenEstParvumAnimalInActu                               : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-1171`..`IP-1175`) are engaged in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.ip.ip_1171_doctrina_coadiuvans_et_ordo_graduum_intellectus ∧
  M.ip.ip_1172_immutatio_mediata_et_determinatio_animae_separatae ∧
  M.ip.ip_1173_fieri_sequitur_esse_et_creatio_animae_intellectivae ∧
  M.ip.ip_1174_unio_per_se_et_creatio_simul_cum_infusione ∧
  M.ip.ip_1175_veritas_naturae_fluxus_materiae_et_semen_in_potentia

/--
*Disputatio* well-formedness matching the packet across all 9 articles of `I_Q117_Q119_DeGubernatione`.
All 9 articles are strictly bijective (`RES_k -> OBJ_k` with 1 `SC`; non-bijective Disputatio articles: none).
-/
def DisputatioWellFormed (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolves a r (.obj o) m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a r t m, M.replyResolves a r t m ↔ (r, t, m) ∈ (disputatioOf a).replyMappings) ∧
  (∀ a o, M.directRespondeoResolves a o ↔ o ∈ (disputatioOf a).directRespObjs) ∧
  (∀ a o, M.hasObjection a o ↔ o.toNat ≤ (disputatioOf a).objectionCount) ∧
  (∀ a r, M.hasReply a r ↔ r.toNat ≤ (disputatioOf a).replyCount) ∧
  (∀ a s, M.hasSedContra a s ↔ s.toNat ≤ (disputatioOf a).sedContraCount) ∧
  (∀ a, (disputatioOf a).bijective = true ∧ (disputatioOf a).directRespObjs = [])

/-! ### Per-Article Core Doctrinal Theses (Questions 117–119) -/

/-- Doctrinal theses of `I.q117.a1`: One man teaches another as exterior coadjuvant minister reducing the learner from potency to act. -/
def Thesis_I_q117_a1 (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.ontologia.gradus M.homoMagister = GradusEntis.substantiaCompositaRationalis ∧
  M.ontologia.gradus M.homoDiscipulus = GradusEntis.substantiaCompositaRationalis ∧
  M.mediumDoctrinae.quodIntelligitur = M.homoDiscipulus ∧
  M.mediumDoctrinae.quoIntelligitur = ⟨"signaSensibiliaEtOrdoPrincipiorum"⟩ ∧
  M.homoPotestDocereAliumCausandoScientiam ∧
  M.docensAgitUtPrincipiumExteriusCoadiuvans ∧
  M.intellectusPossibilisInPotentiaPuraAdIntelligibilia ∧
  M.intellectusDiscipuliEtMagistriMultiplicati ∧
  M.docensProponitSignaEtOrdinemPrincipiorumAdConclusiones ∧
  M.omnesIntellectusHumaniEiusdemGradusNaturalis ∧
  ¬ M.unusIntellectusPossibilisOmniumHominum ∧
  ¬ M.addiscereEstTantumReminisci ∧
  ¬ M.magisterCausatLumenIntellectusAutSpeciesDirecte ∧
  ¬ M.scientiaInMagistroEstQualitasActivaNaturalis ∧
  ¬ M.scientiaPropriaDiscipuli.simpliciter M.homoDiscipulus ∧
  M.scientiaPropriaDiscipuli.secundumQuid .cognitioInCommuniPerPrincipia M.homoDiscipulus

/-- Doctrinal theses of `I.q117.a2`: Man cannot enlighten angels on divine truths, though he can manifest heart-thoughts by speech. -/
def Thesis_I_q117_a2 (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.ontologia.gradus M.angelus = GradusEntis.substantiaSeparataAngelus ∧
  M.maximiHominesSubiciunturMinimorumAngelorumGradui ∧
  M.homoPotestManifestareAngelisCogitationesCordisPerLocutionem ∧
  M.solusDeusNovitAbsconditaCordis ∧
  ¬ M.angeliIlluminanturAbHominibusDeRebusDivinis ∧
  ¬ M.homoInViaActualiterMaiorAngelo ∧
  ¬ M.apostoliDocueruntAngelosIlluminandoDeDivinitate ∧
  ¬ M.actioHominisInAngelum.simpliciter M.homoMagister ∧
  M.actioHominisInAngelum.secundumQuid .manifestatioCogitationumCordis M.homoMagister

/-- Doctrinal theses of `I.q117.a3`: The human soul cannot naturally transform exterior corporeal matter except via its united body. -/
def Thesis_I_q117_a3 (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.materiaCorporalisObeditAdNutumSoliDeo ∧
  M.agensNaturaleAdFormamCompositumExMateriaEtForma ∧
  M.animaHumanaImmutatExterioremMateriamTantumMediantibusCorporibus ∧
  M.sanctiFaciuntMiraculaVirtuteGratiaeNonNaturae ∧
  ¬ M.materiaCorporalisNaturaliterObeditSubstantiaeSpirituali ∧
  ¬ M.animaPerSolamApprehensionemSineCorporeImmutatExterioremMateriam

/-- Doctrinal theses of `I.q117.a4`: The separate human soul cannot by its natural power move any body locally. -/
def Thesis_I_q117_a4 (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.ontologia.gradus M.animaSeparata = GradusEntis.substantiaCompositaRationalis ∧
  M.animaUnitaMovetCorpusTantumUtVivificatum ∧
  M.nullumCorpusVivificaturAbAnimaSeparata ∧
  M.virtusAnimaeNaturaliterDeterminataAdCorpusProprium ∧
  M.animaSeparataVirtuteDivinaExceditLimitesNaturales ∧
  ¬ M.animaSeparataNaturaliVirtutePotestMovereCorpusLocaliter ∧
  ¬ M.daemonesVereSuntAnimaeMortuorumInNecromantia

/-- Doctrinal theses of `I.q118.a1`: The non-subsistent sensitive soul of brutes is transmitted with the semen (seminal instrument physics gated behind `PhysicalCosmology`). -/
def Thesis_I_q118_a1 (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.ontologia.gradus M.animalBrutum = GradusEntis.substantiaCorporeaBruta ∧
  M.animaSensitivaTraduciturCumSemine ∧
  M.animaSensitivaNonEstFormaSubsistensPerSe ∧
  M.fieriProprieCompetitCompositisNonFormisInhaerentibus ∧
  (∀ C : PhysicalCosmology, C.animatioSuccessivaEmbryonis ∧ C.elementaQuattuorLocusNat →
    M.virtusActivaInSemineEstInstrumentumDerivatumAbAnimaGenerantis) ∧
  ¬ M.animaSensitivaBrutorumCreaturImmediateADeo ∧
  ¬ M.virtusSeminalisIpsaFitAnimaSensitiva ∧
  ¬ M.subsistentiaAnimaeSensitivae.simpliciter M.animalBrutum ∧
  M.subsistentiaAnimaeSensitivae.secundumQuid .virtualiterUtInstrumentum M.animalBrutum

/-- Doctrinal theses of `I.q118.a2`: As a subsistent immaterial form, the intellectual soul cannot come from semen, but only by divine creation (seminal disposition gated behind `PhysicalCosmology`). -/
def Thesis_I_q118_a2 (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.virtusActivaInMateriaNonProducitEffectumImmaterialem ∧
  M.animaIntellectivaTranscenditMateriamOperatioSineOrgano ∧
  M.animaIntellectivaEstFormaSubsistensCuiCompetitEsseEtFieri ∧
  M.animaIntellectivaProduciturSolumPerCreationemADeo ∧
  (∀ C : PhysicalCosmology, C.animatioSuccessivaEmbryonis ∧ C.elementaQuattuorLocusNat →
    M.virtusSeminalisDisponitMateriamUtAgensInferiusSubDeo) ∧
  ¬ M.animaIntellectivaTraduciturCumSemine ∧
  ¬ M.tresAnimaeDistinctaeSimultaneaeInHomine ∧
  ¬ M.animaVegetativaPerMutationemGradualemFitIntellectiva ∧
  ¬ M.generatioHominisAGenerante.simpliciter M.homoDiscipulus ∧
  M.generatioHominisAGenerante.secundumQuid .perDispositionemMateriae M.homoDiscipulus

/-- Doctrinal theses of `I.q118.a3`: Human souls are naturally united to bodies and were not pre-created together, but are created upon infusion. -/
def Thesis_I_q118_a3 (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.ordoModalis.conveniens M.animaeHumanaeCreanturSimulCumInfusioneInCorpora ∧
  M.animaeHumanaeCreanturSimulCumInfusioneInCorpora ∧
  M.unioAnimaeAdCorpusEstNaturalisEtPerSe ∧
  M.nonEstConveniensDeumIncipereAbImperfectisEtPraeterNaturam ∧
  M.quiesSeptimiDieiExcluditNovasSpeciesNonNovaIndividua ∧
  ¬ M.animaeHumanaePraecreataeSimulAbInitioMundi ∧
  ¬ M.unioAnimaeAdCorpusEstPerAccidensVelPoenalis ∧
  ¬ M.animaSolaEstHomo

/-- Doctrinal theses of `I.q119.a1`: Food is genuinely converted into true human nature (*caro secundum speciem* vs. *secundum materiam*). -/
def Thesis_I_q119_a1 (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.distinctioCarnis.idemRe ⟨"caroSecundumSpeciem"⟩ ⟨"caroSecundumMateriam"⟩ ∧
  M.distinctioCarnis.differensRatione ⟨"caroSecundumSpeciem"⟩ ⟨"caroSecundumMateriam"⟩ ∧
  M.unumquodqueSeHabetAdVeritatemSicutAdEsse ∧
  M.alimentumVereConvertiturInVeritatemHumanaeNaturae ∧
  M.naturaIndividualisIncluditMateriamSignatamEtFormamIndividuatam ∧
  M.multiplicatioMateriaeFitPerConversionemAlteriusNonExNihilo ∧
  ¬ M.formaHumanaRestrictaEstAdUnamMateriamPrimamIndividuam ∧
  ¬ M.nutritioEstTantumMixturaSineConversioneSubstantiali ∧
  ¬ M.permanenciaAlimentiInCorpore.simpliciter M.homoDiscipulus ∧
  M.permanenciaAlimentiInCorpore.secundumQuid .secundumSpeciemPerConversionem M.homoDiscipulus

/-- Doctrinal theses of `I.q119.a2`: Semen is potentially ordered to the whole body, not excised from formed limbs (surplus-nutrition physiology gated behind `PhysicalCosmology`). -/
def Thesis_I_q119_a2 (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  (∀ C : PhysicalCosmology, C.animatioSuccessivaEmbryonis ∧ C.elementaQuattuorLocusNat →
    M.semenEstDeSuperfluoAlimentiAnteConversionemInMembra) ∧
  M.semenEstTotumInPotentiaHabensVirtutemAdTotumCorpus ∧
  M.reductioDePotentiaAdActumFitGradatim ∧
  M.similitudoGeneratiSequiturFormamAgentisNonMateriam ∧
  M.christusInAdamSecundumSubstantiamCorporeamNonVirtutemSeminalem ∧
  ¬ M.semenEstDecisioExMembrisIamFormatis ∧
  ¬ M.semenEstParvumAnimalInActu ∧
  ¬ M.generatioExSubstantiaGenerantis.simpliciter M.homoDiscipulus ∧
  M.generatioExSubstantiaGenerantis.secundumQuid .inPotentiaEtVirtuteFormae M.homoDiscipulus

/-- Core Thomistic theses of Question 117: *De his quae pertinent ad actionem hominis* (`I.q117.a1`–`I.q117.a4`). -/
def CoreQ117_DeActioneHominis (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  Thesis_I_q117_a1 M ∧
  Thesis_I_q117_a2 M ∧
  Thesis_I_q117_a3 M ∧
  Thesis_I_q117_a4 M

/-- Core Thomistic theses of Question 118: *De traductione animae humanae* (`I.q118.a1`–`I.q118.a3`). -/
def CoreQ118_DeTraductioneAnimae (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  Thesis_I_q118_a1 M ∧
  Thesis_I_q118_a2 M ∧
  Thesis_I_q118_a3 M

/-- Core Thomistic theses of Question 119: *De propagatione hominis quantum ad corpus* (`I.q119.a1`–`I.q119.a2`). -/
def CoreQ119_DePropagationeCorporis (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  Thesis_I_q119_a1 M ∧
  Thesis_I_q119_a2 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q117_Q119_DeGubernatione`.
Conjoins the active `ImplicitPremises` (`IP-1171`..`IP-1175`), full packet-faithful *Disputatio*
soundness across all 9 bijective articles, and all core doctrinal theses of ST I, qq. 117–119,
keeping 13th-century `PhysicalCosmology` modularly detached.
-/
def RespondeoBody (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ117_DeActioneHominis M ∧
  CoreQ118_DeTraductioneAnimae M ∧
  CoreQ119_DePropagationeCorporis M

/-! ## Per-Article Proved Theorems (9 Articles) -/

/--
@provenance st_id="I.q117.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Natura", "Simpliciter", "SecundumQuid", "CognitioMedium"]
@english_summary "One man teaches another as an exterior coadjuvant minister reducing the learner from pure intellectual potentiality to act by proposing sensible signs and demonstrative order (IP-1171), refuting both Averroist monopsychism and Platonic recollection while distinguishing self-discovery in general principles from perfect magisterial science."
-/
theorem thm_I_q117_a1 (M : I_Q117_Q119_DeGubernationeState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.homoMagister = GradusEntis.substantiaCompositaRationalis ∧
    M.ontologia.gradus M.homoDiscipulus = GradusEntis.substantiaCompositaRationalis ∧
    M.mediumDoctrinae.quodIntelligitur = M.homoDiscipulus ∧
    M.mediumDoctrinae.quoIntelligitur = ⟨"signaSensibiliaEtOrdoPrincipiorum"⟩ ∧
    M.homoPotestDocereAliumCausandoScientiam ∧
    M.docensAgitUtPrincipiumExteriusCoadiuvans ∧
    M.intellectusPossibilisInPotentiaPuraAdIntelligibilia ∧
    M.intellectusDiscipuliEtMagistriMultiplicati ∧
    M.docensProponitSignaEtOrdinemPrincipiorumAdConclusiones ∧
    M.omnesIntellectusHumaniEiusdemGradusNaturalis ∧
    ¬ M.unusIntellectusPossibilisOmniumHominum ∧
    ¬ M.addiscereEstTantumReminisci ∧
    ¬ M.magisterCausatLumenIntellectusAutSpeciesDirecte ∧
    ¬ M.scientiaInMagistroEstQualitasActivaNaturalis ∧
    (¬ M.scientiaPropriaDiscipuli.simpliciter M.homoDiscipulus ∧
     M.scientiaPropriaDiscipuli.secundumQuid .cognitioInCommuniPerPrincipia M.homoDiscipulus) ∧
    M.ip.ip_1171_doctrina_coadiuvans_et_ordo_graduum_intellectus ∧
    (disputatioOf .I_q117_a1).bijective = true ∧
    M.replyResolves .I_q117_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q117_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q117_a1 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q117_a1 .res4 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, hQ117, _, _⟩ := hB
  rcases hQ117.1 with ⟨hGM, hGD, hQuod, hQuo, hDoc, hCoad, hPot, hMult, hSign, hEqGr,
    hNoAv, hNoPl, hNoLum, hNoQual, hNotSimp, hSec⟩
  have hBr := M.ip.bridge_ip_1171_doctrina_et_locutio hIP.1
  have hMap := hDisp.2.1 .I_q117_a1
  exact ⟨hGM, hGD, hQuod, hQuo, hDoc, hCoad, hPot, hMult, hSign, hEqGr,
    hNoAv, hNoPl, hNoLum, hNoQual,
    hBr.1 M.scientiaPropriaDiscipuli M.homoDiscipulus .cognitioInCommuniPerPrincipia hNotSimp hSec,
    hIP.1, rfl,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide),
    (hMap .res4 (.obj .obj4) .distinguishedSecundumQuid).mpr (by decide)⟩

/--
@provenance st_id="I.q117.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "Because even the highest humans stand subordinate in natural grade to the lowest angels (IP-1171), men never enlighten angels concerning divine things (simpliciter denied), though men can manifest heart-thoughts to angels by speech (secundum quid conceded)."
-/
theorem thm_I_q117_a2 (M : I_Q117_Q119_DeGubernationeState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.angelus = GradusEntis.substantiaSeparataAngelus ∧
    M.maximiHominesSubiciunturMinimorumAngelorumGradui ∧
    M.homoPotestManifestareAngelisCogitationesCordisPerLocutionem ∧
    M.solusDeusNovitAbsconditaCordis ∧
    ¬ M.angeliIlluminanturAbHominibusDeRebusDivinis ∧
    ¬ M.homoInViaActualiterMaiorAngelo ∧
    ¬ M.apostoliDocueruntAngelosIlluminandoDeDivinitate ∧
    (¬ M.actioHominisInAngelum.simpliciter M.homoMagister ∧
     M.actioHominisInAngelum.secundumQuid .manifestatioCogitationumCordis M.homoMagister) ∧
    M.replyResolves .I_q117_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q117_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q117_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, hQ117, _, _⟩ := hB
  rcases hQ117.2.1 with ⟨hGA, hSub, hLoc, hCord, hNoIll, hNoMai, hNoAp, hNotSimp, hSec⟩
  have hBr := M.ip.bridge_ip_1171_doctrina_et_locutio hIP.1
  have hMap := hDisp.2.1 .I_q117_a2
  exact ⟨hGA, hSub, hLoc, hCord, hNoIll, hNoMai, hNoAp,
    hBr.1 M.actioHominisInAngelum M.homoMagister .manifestatioCogitationumCordis hNotSimp hSec,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .distinguishedSecundumQuid).mpr (by decide)⟩

/--
@provenance st_id="I.q117.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Esse", "ActusPurus"]
@english_summary "Corporeal matter obeys at will only God (ActusPurus, IP-1172); naturally it is changed to a form only by an agent composed of matter and form, so the human soul cannot transform exterior corporeal matter except instrumentally through its united body."
-/
theorem thm_I_q117_a3 (M : I_Q117_Q119_DeGubernationeState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    M.materiaCorporalisObeditAdNutumSoliDeo ∧
    M.agensNaturaleAdFormamCompositumExMateriaEtForma ∧
    M.animaHumanaImmutatExterioremMateriamTantumMediantibusCorporibus ∧
    M.sanctiFaciuntMiraculaVirtuteGratiaeNonNaturae ∧
    ¬ M.materiaCorporalisNaturaliterObeditSubstantiaeSpirituali ∧
    ¬ M.animaPerSolamApprehensionemSineCorporeImmutatExterioremMateriam ∧
    M.ip.ip_1172_immutatio_mediata_et_determinatio_animae_separatae ∧
    M.replyResolves .I_q117_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q117_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q117_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ117, _, _⟩ := hB
  rcases hQ117.2.2.1 with ⟨hGD, hOb, hComp, hMed, hMir, hNoOb, hNoApp⟩
  have hBr := M.ip.bridge_ip_1172_anima_separata_et_actus_purus hIP.2.1
  have hGod := hBr.2 M.ontologia M.deus hGD
  have hMap := hDisp.2.1 .I_q117_a3
  exact ⟨hGD, hGod.1, hGod.2.1, hOb, hComp, hMed, hMir, hNoOb, hNoApp, hIP.2.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q117.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Virtus", "Natura"]
@english_summary "Because the human soul moves its body only as vivified and is naturally determined to the body whose form it is (IP-1172), the separate soul cannot by its natural power locally move any body, though by divine power it can exceed its natural limits."
-/
theorem thm_I_q117_a4 (M : I_Q117_Q119_DeGubernationeState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.animaSeparata = GradusEntis.substantiaCompositaRationalis ∧
    StatusViae.inVia ≠ StatusViae.animaSeparataBeata ∧
    M.animaUnitaMovetCorpusTantumUtVivificatum ∧
    M.nullumCorpusVivificaturAbAnimaSeparata ∧
    M.virtusAnimaeNaturaliterDeterminataAdCorpusProprium ∧
    M.animaSeparataVirtuteDivinaExceditLimitesNaturales ∧
    ¬ M.animaSeparataNaturaliVirtutePotestMovereCorpusLocaliter ∧
    ¬ M.daemonesVereSuntAnimaeMortuorumInNecromantia ∧
    M.replyResolves .I_q117_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q117_a4 .res2 (.obj .obj2) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ117, _, _⟩ := hB
  rcases hQ117.2.2.2 with ⟨hGS, hViv, hNoViv, hDet, hDiv, hNoMot, hNoDaem⟩
  have hBr := M.ip.bridge_ip_1172_anima_separata_et_actus_purus hIP.2.1
  have hMap := hDisp.2.1 .I_q117_a4
  exact ⟨hGS, hBr.1, hViv, hNoViv, hDet, hDiv, hNoMot, hNoDaem,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q118.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "PerSe", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Because coming-to-be (fieri) follows subsistent esse (IP-1173), the non-subsistent sensitive soul of brutes is not created directly by God, but is educed from matter via an instrumental active virtue in the semen derived from the begetter's soul."
-/
theorem thm_I_q118_a1 (M : I_Q117_Q119_DeGubernationeState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.animalBrutum = GradusEntis.substantiaCorporeaBruta ∧
    M.animaSensitivaTraduciturCumSemine ∧
    M.animaSensitivaNonEstFormaSubsistensPerSe ∧
    M.fieriProprieCompetitCompositisNonFormisInhaerentibus ∧
    (∀ C : PhysicalCosmology, C.animatioSuccessivaEmbryonis ∧ C.elementaQuattuorLocusNat →
      M.virtusActivaInSemineEstInstrumentumDerivatumAbAnimaGenerantis) ∧
    ¬ M.animaSensitivaBrutorumCreaturImmediateADeo ∧
    ¬ M.virtusSeminalisIpsaFitAnimaSensitiva ∧
    (¬ M.subsistentiaAnimaeSensitivae.simpliciter M.animalBrutum ∧
     M.subsistentiaAnimaeSensitivae.secundumQuid .virtualiterUtInstrumentum M.animalBrutum) ∧
    M.ip.ip_1173_fieri_sequitur_esse_et_creatio_animae_intellectivae ∧
    M.replyResolves .I_q118_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q118_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q118_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q118_a1 .res4 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, hQ118, _⟩ := hB
  rcases hQ118.1 with ⟨hGB, hTrad, hNoSub, hFieri, hInst, hNoCre, hNoFit, hNotSimp, hSec⟩
  have hMap := hDisp.2.1 .I_q118_a1
  exact ⟨hGB, hTrad, hNoSub, hFieri, hInst, hNoCre, hNoFit,
    distinguo_simpliciter_secundumQuid M.subsistentiaAnimaeSensitivae M.animalBrutum
      .virtualiterUtInstrumentum hNotSimp hSec,
    hIP.2.2.1,
    (hMap .res1 (.obj .obj1) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res4 (.obj .obj4) .distinguishedSecundumQuid).mpr (by decide)⟩

/--
@provenance st_id="I.q118.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Virtus", "Substantia", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "No active power in matter can produce an immaterial effect (IP-1173). Since the intellectual soul has an operation without any corporeal organ, it is a subsistent form produced solely by immediate divine creation, while seminal virtue only disposes matter."
-/
theorem thm_I_q118_a2 (M : I_Q117_Q119_DeGubernationeState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.homoDiscipulus = GradusEntis.substantiaCompositaRationalis ∧
    M.ontologia.gradus M.homoDiscipulus ≠ GradusEntis.substantiaCorporeaBruta ∧
    M.ontologia.gradus M.homoDiscipulus ≠ GradusEntis.actusPurusDeus ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.virtusActivaInMateriaNonProducitEffectumImmaterialem ∧
    M.animaIntellectivaTranscenditMateriamOperatioSineOrgano ∧
    M.animaIntellectivaEstFormaSubsistensCuiCompetitEsseEtFieri ∧
    M.animaIntellectivaProduciturSolumPerCreationemADeo ∧
    (∀ C : PhysicalCosmology, C.animatioSuccessivaEmbryonis ∧ C.elementaQuattuorLocusNat →
      M.virtusSeminalisDisponitMateriamUtAgensInferiusSubDeo) ∧
    ¬ M.animaIntellectivaTraduciturCumSemine ∧
    ¬ M.tresAnimaeDistinctaeSimultaneaeInHomine ∧
    ¬ M.animaVegetativaPerMutationemGradualemFitIntellectiva ∧
    (¬ M.generatioHominisAGenerante.simpliciter M.homoDiscipulus ∧
     M.generatioHominisAGenerante.secundumQuid .perDispositionemMateriae M.homoDiscipulus) ∧
    M.replyResolves .I_q118_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q118_a2 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q118_a2 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q118_a2 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolves .I_q118_a2 .res5 (.obj .obj5) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ117, hQ118, _⟩ := hB
  have hGD := hQ117.1.2.1
  rcases hQ118.2.1 with ⟨hMat, hTrans, hSub, hCre, hDispMat, hNoTrad, hNoTres, hNoGrad, hNotSimp, hSec⟩
  have hBr := M.ip.bridge_ip_1173_subsistentia_et_causalitas hIP.2.2.1
  have hSep := hBr.2 M.ontologia M.homoDiscipulus hGD
  have hMap := hDisp.2.1 .I_q118_a2
  exact ⟨hGD, hSep.1, hSep.2, hBr.1, hMat, hTrans, hSub, hCre, hDispMat, hNoTrad, hNoTres, hNoGrad,
    distinguo_simpliciter_secundumQuid M.generatioHominisAGenerante M.homoDiscipulus
      .perDispositionemMateriae hNotSimp hSec,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide),
    (hMap .res4 (.obj .obj4) .refutedPremise).mpr (by decide),
    (hMap .res5 (.obj .obj5) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q118.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "PerSe", "PerAccidens", "Conveniens", "Possibile"]
@english_summary "Because human intellection turns to phantasms, union with the body is natural and per se to the soul (IP-1174); it is not fitting (conveniens) for God to begin His works with imperfect parts, so human souls are created simultaneously with their infusion into bodies."
-/
theorem thm_I_q118_a3 (M : I_Q117_Q119_DeGubernationeState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.animaeHumanaeCreanturSimulCumInfusioneInCorpora ∧
    M.ordoModalis.possibile M.animaeHumanaeCreanturSimulCumInfusioneInCorpora ∧
    M.animaeHumanaeCreanturSimulCumInfusioneInCorpora ∧
    M.unioAnimaeAdCorpusEstNaturalisEtPerSe ∧
    M.nonEstConveniensDeumIncipereAbImperfectisEtPraeterNaturam ∧
    M.quiesSeptimiDieiExcluditNovasSpeciesNonNovaIndividua ∧
    ¬ M.animaeHumanaePraecreataeSimulAbInitioMundi ∧
    ¬ M.unioAnimaeAdCorpusEstPerAccidensVelPoenalis ∧
    ¬ M.animaSolaEstHomo ∧
    M.ip.ip_1174_unio_per_se_et_creatio_simul_cum_infusione ∧
    M.replyResolves .I_q118_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q118_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q118_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ118, _⟩ := hB
  rcases hQ118.2.2 with ⟨hConv, hSim, hNat, hNoImp, hQuies, hNoPrae, hNoAcc, hNoSola⟩
  have hBr := M.ip.bridge_ip_1174_unio_per_se_et_convenientia hIP.2.2.2.1
  have hPoss := hBr.2 M.ordoModalis M.animaeHumanaeCreanturSimulCumInfusioneInCorpora hConv
  have hMap := hDisp.2.1 .I_q118_a3
  exact ⟨hConv, hPoss, hSim, hNat, hNoImp, hQuies, hNoPrae, hNoAcc, hNoSola, hIP.2.2.2.1,
    (hMap .res1 (.obj .obj1) .refutedPremise).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide)⟩

/--
@provenance st_id="I.q119.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "MateriaSignata", "Simpliciter", "SecundumQuid"]
@english_summary "Each thing stands to truth as to being (IP-1175); food is genuinely converted into true human nature by assuming the specific form of flesh and bones, preserving numerical identity across material flux (caro secundum speciem vs. secundum materiam, idem re et differens ratione)."
-/
theorem thm_I_q119_a1 (M : I_Q117_Q119_DeGubernationeState) (hB : RespondeoBody M) :
    M.distinctioCarnis.idemRe ⟨"caroSecundumSpeciem"⟩ ⟨"caroSecundumMateriam"⟩ ∧
    M.distinctioCarnis.differensRatione ⟨"caroSecundumSpeciem"⟩ ⟨"caroSecundumMateriam"⟩ ∧
    M.unumquodqueSeHabetAdVeritatemSicutAdEsse ∧
    M.alimentumVereConvertiturInVeritatemHumanaeNaturae ∧
    M.naturaIndividualisIncluditMateriamSignatamEtFormamIndividuatam ∧
    M.multiplicatioMateriaeFitPerConversionemAlteriusNonExNihilo ∧
    ¬ M.formaHumanaRestrictaEstAdUnamMateriamPrimamIndividuam ∧
    ¬ M.nutritioEstTantumMixturaSineConversioneSubstantiali ∧
    (¬ M.permanenciaAlimentiInCorpore.simpliciter M.homoDiscipulus ∧
     M.permanenciaAlimentiInCorpore.secundumQuid .secundumSpeciemPerConversionem M.homoDiscipulus) ∧
    M.ip.ip_1175_veritas_naturae_fluxus_materiae_et_semen_in_potentia ∧
    M.replyResolves .I_q119_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q119_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q119_a1 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q119_a1 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolves .I_q119_a1 .res5 (.obj .obj5) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, hQ119⟩ := hB
  rcases hQ119.1 with ⟨hIdem, hDiff, hVer, hConv, hSign, hMult, hNoRestr, hNoMix, hNotSimp, hSec⟩
  have hBr := M.ip.bridge_ip_1175_species_vs_materia_signata hIP.2.2.2.2
  have hDist := hBr.1 M.distinctioCarnis ⟨"caroSecundumSpeciem"⟩ ⟨"caroSecundumMateriam"⟩ hIdem hDiff
  have hMap := hDisp.2.1 .I_q119_a1
  exact ⟨hDist.1, hDist.2, hVer, hConv, hSign, hMult, hNoRestr, hNoMix,
    distinguo_simpliciter_secundumQuid M.permanenciaAlimentiInCorpore M.homoDiscipulus
      .secundumSpeciemPerConversionem hNotSimp hSec,
    hIP.2.2.2.2,
    (hMap .res1 (.obj .obj1) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide),
    (hMap .res4 (.obj .obj4) .refutedPremise).mpr (by decide),
    (hMap .res5 (.obj .obj5) .distinguishedSecundumQuid).mpr (by decide)⟩

/--
@provenance st_id="I.q119.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Because natural reduction from potency to act proceeds gradually and likeness follows the form of the agent rather than matter (IP-1175), semen is not excised from formed members as a miniature animal in act, but is derived from surplus food as potentially the whole body."
-/
theorem thm_I_q119_a2 (M : I_Q117_Q119_DeGubernationeState) (hB : RespondeoBody M) :
    (∀ C : PhysicalCosmology, C.animatioSuccessivaEmbryonis ∧ C.elementaQuattuorLocusNat →
      M.semenEstDeSuperfluoAlimentiAnteConversionemInMembra) ∧
    M.semenEstTotumInPotentiaHabensVirtutemAdTotumCorpus ∧
    M.reductioDePotentiaAdActumFitGradatim ∧
    M.similitudoGeneratiSequiturFormamAgentisNonMateriam ∧
    M.christusInAdamSecundumSubstantiamCorporeamNonVirtutemSeminalem ∧
    ¬ M.semenEstDecisioExMembrisIamFormatis ∧
    ¬ M.semenEstParvumAnimalInActu ∧
    (¬ M.generatioExSubstantiaGenerantis.simpliciter M.homoDiscipulus ∧
     M.generatioExSubstantiaGenerantis.secundumQuid .inPotentiaEtVirtuteFormae M.homoDiscipulus) ∧
    M.replyResolves .I_q119_a2 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q119_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q119_a2 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q119_a2 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ119⟩ := hB
  rcases hQ119.2 with ⟨hSup, hPot, hGrad, hSim, hChr, hNoDec, hNoParv, hNotSimp, hSec⟩
  have hMap := hDisp.2.1 .I_q119_a2
  exact ⟨hSup, hPot, hGrad, hSim, hChr, hNoDec, hNoParv,
    distinguo_simpliciter_secundumQuid M.generatioExSubstantiaGenerantis M.homoDiscipulus
      .inPotentiaEtVirtuteFormae hNotSimp hSec,
    (hMap .res1 (.obj .obj1) .distinguishedSecundumQuid).mpr (by decide),
    (hMap .res2 (.obj .obj2) .refutedPremise).mpr (by decide),
    (hMap .res3 (.obj .obj3) .refutedPremise).mpr (by decide),
    (hMap .res4 (.obj .obj4) .refutedPremise).mpr (by decide)⟩

/-! ## Disputatio Coverage, Non-Vacuity, Physics Invariance, & Consistency -/

/-- Universal *Disputatio* coverage theorem derived from `RespondeoBody`. -/
theorem cluster_disputatio_coverage
    (M : I_Q117_Q119_DeGubernationeState) (hB : RespondeoBody M)
    (a : ArticulusCluster) (o : ObjectionTag) (hO : M.hasObjection a o) :
    (∃ r m, M.hasReply a r ∧ M.replyResolves a r (.obj o) m) ∨
    M.directRespondeoResolves a o :=
  hB.2.1.1 a o hO

/-- Suspending `ImplicitPremises` (`suspendedIP`) strictly refutes `RespondeoBody`, proving non-vacuity. -/
theorem suspendedIP_refutes_respondeoBody (M : I_Q117_Q119_DeGubernationeState)
    (hSusp : M.ip = suspendedIP) : ¬ RespondeoBody M := by
  intro hB
  have h1171 : M.ip.ip_1171_doctrina_coadiuvans_et_ordo_graduum_intellectus := hB.1.1
  rw [hSusp] at h1171
  exact h1171

/-- Minimal six-entity domain separating God, Angel, Human Magister/Disciple, Separated Soul, and Brute Animal. -/
private inductive GubernatioDomain where
  | deusW
  | angelusW
  | magisterW
  | discipulusW
  | animaSeparataW
  | brutumW
  deriving DecidableEq, Repr

/-- Minimal constructive witness certifying that `RespondeoBody` is mutually consistent and non-vacuously satisfiable. -/
theorem respondeoBody_consistent : ∃ M : I_Q117_Q119_DeGubernationeState, RespondeoBody M := by
  let ont : OntologiaPrima GubernatioDomain := {
    gradus := fun
      | .deusW => .actusPurusDeus
      | .angelusW => .substantiaSeparataAngelus
      | .brutumW => .substantiaCorporeaBruta
      | _ => .substantiaCompositaRationalis
    esseIdemCumEssentia := fun
      | .deusW => True
      | _ => False
    habetPotentiamPass := fun
      | .deusW => False
      | _ => True
    materiaPrima := fun _ => False
    formaSubstantialis := fun _ => True
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := by
      intro x hx
      cases x with
      | deusW => exact ⟨trivial, id, id⟩
      | angelusW => cases hx
      | magisterW => cases hx
      | discipulusW => cases hx
      | animaSeparataW => cases hx
      | brutumW => cases hx
    accidens_aptitudo := by
      intro x hx
      cases x with
      | deusW => rcases hx with h | h <;> cases h
      | angelusW => rcases hx with h | h <;> cases h
      | magisterW => rcases hx with h | h <;> cases h
      | discipulusW => rcases hx with h | h <;> cases h
      | animaSeparataW => rcases hx with h | h <;> cases h
      | brutumW => rcases hx with h | h <;> cases h
    inhaerens_actualis := by
      intro x hx
      cases x with
      | deusW => cases hx
      | angelusW => cases hx
      | magisterW => cases hx
      | discipulusW => cases hx
      | animaSeparataW => cases hx
      | brutumW => cases hx
    species_sine_subiecto := by
      intro x hx
      cases x with
      | deusW => cases hx
      | angelusW => cases hx
      | magisterW => cases hx
      | discipulusW => cases hx
      | animaSeparataW => cases hx
      | brutumW => cases hx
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
  let distCarnis : DistinctioReEtRatione Ratio := {
    idemRe := fun _ _ => True
    differensRatione := fun a b => a ≠ b
  }
  let M : I_Q117_Q119_DeGubernationeState := {
    ip := defaultIP
    U := GubernatioDomain
    ontologia := ont
    ordoModalis := ord
    distinctioCarnis := distCarnis
    mediumDoctrinae := ⟨.discipulusW, ⟨"signaSensibiliaEtOrdoPrincipiorum"⟩⟩
    deus := .deusW
    angelus := .angelusW
    homoMagister := .magisterW
    homoDiscipulus := .discipulusW
    animaSeparata := .animaSeparataW
    animalBrutum := .brutumW
    scientiaPropriaDiscipuli := {
      simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .cognitioInCommuniPerPrincipia
    }
    actioHominisInAngelum := {
      simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .manifestatioCogitationumCordis
    }
    subsistentiaAnimaeSensitivae := {
      simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .virtualiterUtInstrumentum
    }
    generatioHominisAGenerante := {
      simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .perDispositionemMateriae
    }
    permanenciaAlimentiInCorpore := {
      simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .secundumSpeciemPerConversionem
    }
    generatioExSubstantiaGenerantis := {
      simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .inPotentiaEtVirtuteFormae
    }
    hasObjection := fun a o => o.toNat ≤ (disputatioOf a).objectionCount
    hasSedContra := fun a s => s.toNat ≤ (disputatioOf a).sedContraCount
    hasReply := fun a r => r.toNat ≤ (disputatioOf a).replyCount
    replyResolves := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    homoPotestDocereAliumCausandoScientiam := True
    docensAgitUtPrincipiumExteriusCoadiuvans := True
    intellectusPossibilisInPotentiaPuraAdIntelligibilia := True
    intellectusDiscipuliEtMagistriMultiplicati := True
    docensProponitSignaEtOrdinemPrincipiorumAdConclusiones := True
    omnesIntellectusHumaniEiusdemGradusNaturalis := True
    unusIntellectusPossibilisOmniumHominum := False
    addiscereEstTantumReminisci := False
    magisterCausatLumenIntellectusAutSpeciesDirecte := False
    scientiaInMagistroEstQualitasActivaNaturalis := False
    maximiHominesSubiciunturMinimorumAngelorumGradui := True
    homoPotestManifestareAngelisCogitationesCordisPerLocutionem := True
    solusDeusNovitAbsconditaCordis := True
    angeliIlluminanturAbHominibusDeRebusDivinis := False
    homoInViaActualiterMaiorAngelo := False
    apostoliDocueruntAngelosIlluminandoDeDivinitate := False
    materiaCorporalisObeditAdNutumSoliDeo := True
    agensNaturaleAdFormamCompositumExMateriaEtForma := True
    animaHumanaImmutatExterioremMateriamTantumMediantibusCorporibus := True
    sanctiFaciuntMiraculaVirtuteGratiaeNonNaturae := True
    materiaCorporalisNaturaliterObeditSubstantiaeSpirituali := False
    animaPerSolamApprehensionemSineCorporeImmutatExterioremMateriam := False
    animaUnitaMovetCorpusTantumUtVivificatum := True
    nullumCorpusVivificaturAbAnimaSeparata := True
    virtusAnimaeNaturaliterDeterminataAdCorpusProprium := True
    animaSeparataVirtuteDivinaExceditLimitesNaturales := True
    animaSeparataNaturaliVirtutePotestMovereCorpusLocaliter := False
    daemonesVereSuntAnimaeMortuorumInNecromantia := False
    animaSensitivaTraduciturCumSemine := True
    animaSensitivaNonEstFormaSubsistensPerSe := True
    fieriProprieCompetitCompositisNonFormisInhaerentibus := True
    virtusActivaInSemineEstInstrumentumDerivatumAbAnimaGenerantis := True
    animaSensitivaBrutorumCreaturImmediateADeo := False
    virtusSeminalisIpsaFitAnimaSensitiva := False
    virtusActivaInMateriaNonProducitEffectumImmaterialem := True
    animaIntellectivaTranscenditMateriamOperatioSineOrgano := True
    animaIntellectivaEstFormaSubsistensCuiCompetitEsseEtFieri := True
    animaIntellectivaProduciturSolumPerCreationemADeo := True
    virtusSeminalisDisponitMateriamUtAgensInferiusSubDeo := True
    animaIntellectivaTraduciturCumSemine := False
    tresAnimaeDistinctaeSimultaneaeInHomine := False
    animaVegetativaPerMutationemGradualemFitIntellectiva := False
    animaeHumanaeCreanturSimulCumInfusioneInCorpora := True
    unioAnimaeAdCorpusEstNaturalisEtPerSe := True
    nonEstConveniensDeumIncipereAbImperfectisEtPraeterNaturam := True
    quiesSeptimiDieiExcluditNovasSpeciesNonNovaIndividua := True
    animaeHumanaePraecreataeSimulAbInitioMundi := False
    unioAnimaeAdCorpusEstPerAccidensVelPoenalis := False
    animaSolaEstHomo := False
    unumquodqueSeHabetAdVeritatemSicutAdEsse := True
    alimentumVereConvertiturInVeritatemHumanaeNaturae := True
    naturaIndividualisIncluditMateriamSignatamEtFormamIndividuatam := True
    multiplicatioMateriaeFitPerConversionemAlteriusNonExNihilo := True
    formaHumanaRestrictaEstAdUnamMateriamPrimamIndividuam := False
    nutritioEstTantumMixturaSineConversioneSubstantiali := False
    semenEstDeSuperfluoAlimentiAnteConversionemInMembra := True
    semenEstTotumInPotentiaHabensVirtutemAdTotumCorpus := True
    reductioDePotentiaAdActumFitGradatim := True
    similitudoGeneratiSequiturFormamAgentisNonMateriam := True
    christusInAdamSecundumSubstantiamCorporeamNonVirtutemSeminalem := True
    semenEstDecisioExMembrisIamFormatis := False
    semenEstParvumAnimalInActu := False
  }
  refine ⟨M, defaultIP_all_hold, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [M, disputatioOf, ObjectionTag.toNat] at hO <;>
        first
        | exact Or.inl ⟨.res1, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res1, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res2, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res2, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res3, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res3, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res4, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res4, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res5, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res5, .distinguishedSecundumQuid, by decide, by decide⟩
    · intro _ _ _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro a; cases a <;> exact ⟨rfl, rfl⟩
  · -- CoreQ117_DeActioneHominis
    exact ⟨⟨rfl, rfl, rfl, rfl, trivial, trivial, trivial, trivial, trivial, trivial,
        id, id, id, id, id, rfl⟩,
      ⟨rfl, trivial, trivial, trivial, id, id, id, id, rfl⟩,
      ⟨rfl, trivial, trivial, trivial, trivial, id, id⟩,
      ⟨rfl, trivial, trivial, trivial, trivial, id, id⟩⟩
  · -- CoreQ118_DeTraductioneAnimae
    exact ⟨⟨rfl, trivial, trivial, trivial, fun _ _ => trivial, id, id, id, rfl⟩,
      ⟨trivial, trivial, trivial, trivial, fun _ _ => trivial, id, id, id, id, rfl⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, id, id, id⟩⟩
  · -- CoreQ119_DePropagationeCorporis
    exact ⟨⟨trivial, by decide, trivial, trivial, trivial, trivial, id, id, id, rfl⟩,
      ⟨fun _ _ => trivial, trivial, trivial, trivial, trivial, id, id, id, rfl⟩⟩

/-- Metaphysical independence: `RespondeoBody` and all core doctrinal theses remain satisfiable even when `IP-PHYS-1171` fails under `ModernDetachedCosmology`. -/
theorem respondeoBody_independent_of_phys_cosmology :
    (∃ M : I_Q117_Q119_DeGubernationeState, RespondeoBody M ∧
      M.animaIntellectivaProduciturSolumPerCreationemADeo ∧
      M.alimentumVereConvertiturInVeritatemHumanaeNaturae) ∧
    ¬ @PhysicalCosmologyPremisesI_Q117_Q119_DeGubernatione.ip_phys_1171_animatio_successiva_et_influxus_caelestis
      ModernDetachedCosmology detachedPhysIP := by
  rcases respondeoBody_consistent with ⟨M, hB⟩
  exact ⟨⟨M, hB, (thm_I_q118_a2 M hB).2.2.2.2.2.2.2.1, (thm_I_q119_a1 M hB).2.2.2.1⟩,
    core_ip_independent_of_phys_cosmology.2⟩

/-- Physics-invariance certification connecting `RespondeoBody` across `AristotelianPtolemaicCosmology`
and `ModernDetachedCosmology`: under `AristotelianPtolemaicCosmology`, the gated seminal and
nutrition physiology predicates follow from `RespondeoBody`, whereas under `ModernDetachedCosmology`,
`IP-PHYS-1171` fails while direct divine creation of the rational soul
(`animaIntellectivaProduciturSolumPerCreationemADeo`) remains unconditionally invariant. -/
theorem respondeoBody_physics_invariant (M : I_Q117_Q119_DeGubernationeState) (hB : RespondeoBody M) :
    ((@PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology ∧
      @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology) →
        M.virtusActivaInSemineEstInstrumentumDerivatumAbAnimaGenerantis ∧
        M.virtusSeminalisDisponitMateriamUtAgensInferiusSubDeo ∧
        M.semenEstDeSuperfluoAlimentiAnteConversionemInMembra ∧
        M.animaIntellectivaProduciturSolumPerCreationemADeo) ∧
    ((¬ @PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology ∧
      ¬ @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology) →
        M.animaIntellectivaProduciturSolumPerCreationemADeo ∧
        M.alimentumVereConvertiturInVeritatemHumanaeNaturae) ∧
    (M.animaIntellectivaProduciturSolumPerCreationemADeo ∧
     M.alimentumVereConvertiturInVeritatemHumanaeNaturae) ∧
    @PhysicalCosmologyPremisesI_Q117_Q119_DeGubernatione.ip_phys_1171_animatio_successiva_et_influxus_caelestis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q117_Q119_DeGubernatione.ip_phys_1171_animatio_successiva_et_influxus_caelestis
      ModernDetachedCosmology detachedPhysIP := by
  have h118_1 := thm_I_q118_a1 M hB
  have h118_2 := thm_I_q118_a2 M hB
  have h119_1 := thm_I_q119_a1 M hB
  have h119_2 := thm_I_q119_a2 M hB
  rcases h118_1 with ⟨_, _, _, _, hInst, _⟩
  rcases h118_2 with ⟨_, _, _, _, _, _, _, hCreat, hSemDisp, _⟩
  rcases h119_1 with ⟨_, _, _, hAlim, _⟩
  rcases h119_2 with ⟨hSuperfl, _⟩
  have hCore : M.animaIntellectivaProduciturSolumPerCreationemADeo ∧
      M.alimentumVereConvertiturInVeritatemHumanaeNaturae :=
    ⟨hCreat, hAlim⟩
  refine ⟨?_, fun _ => hCore, hCore,
    ip_phys_1171_cosmology_sensitive.1, ip_phys_1171_cosmology_sensitive.2⟩
  intro hPhys
  exact ⟨hInst AristotelianPtolemaicCosmology hPhys,
    hSemDisp AristotelianPtolemaicCosmology hPhys,
    hSuperfl AristotelianPtolemaicCosmology hPhys,
    hCore.1⟩

end FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione
