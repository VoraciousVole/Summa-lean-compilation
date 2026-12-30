import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.I_II_Q01_Q03_DeBeatitudine

/-!
@provenance st_id="I-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Ratio", "CausaFinalis", "Determinatio", "Motus", "ActusHumanus", "Accidens", "PerSe", "PerAccidens", "Possibile", "UltimusFinis", "Intentio", "Consilium", "Simpliciter", "SecundumSe", "Beatitudo", "Essentia", "Participatio", "Conveniens", "Virtus", "Habitus", "Fruitio", "ActusSecundus"]
@english_summary "Adjudicated formalization of ST I-II qq. 1-3 (I_II_Q01_Q03_DeBeatitudine, 24 articles on the ultimate end of human life and the essence of beatitude), reconciling BlindA and BlindB over an open state record integrating IP-0011..IP-0015 and explicit non-bijective Disputatio structures for I-II.q1.a8 and I-II.q3.a2."
-/

namespace FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q01_Q03_DeBeatitudine

/-! ### Reconciled Domain Taxonomies (`ST I-II, qq. 1-3`) -/

/-- Twofold sense of an end (`finis`): the thing itself desired (`finisCuius`) vs. its attainment or use (`finisQuo`). -/
inductive ModusFinis where
  | finisCuius
  | finisQuo
  deriving DecidableEq, Repr

/-- Mode in which creatures concur in the ultimate end (`I-II.q1.a8`). -/
inductive ModusAssimilatio where
  | cognoscendoEtAmando
  | participandoSimilitudinem
  deriving DecidableEq, Repr

/-- Twofold aspect under which one speaks of the ultimate end (`I-II.q1.a7`). -/
inductive AspectusUltimiFinis where
  | ratioUltimiFinis
  | idInQuoInvenitur
  deriving DecidableEq, Repr

/-- Candidate goods examined across `I-II.q2.a1`-`a8`. -/
inductive GenusBoni where
  | divitiaeNaturales
  | divitiaeArtificiales
  | honor
  | famaGloria
  | potestas
  | bonumCorporis
  | voluptasDelectatio
  | bonumAnimae
  | aliudBonumCreatum
  | bonumIncreatumDeus
  deriving DecidableEq, Repr

/-- Faculties of the soul distinguished across `I-II.q3.a3`-`a5`. -/
inductive PotentiaAnimae where
  | vegetativa
  | sensitiva
  | intellectusSpeculativus
  | intellectusPracticus
  | voluntas
  deriving DecidableEq, Repr

/-- Mode in which a faculty's operation pertains to beatitude (`I-II.q3.a3`-`a5`). -/
inductive ModusPertinentiaeAdBeatitudinem where
  | essentialiter
  | antecedenter
  | consequenter
  deriving DecidableEq, Repr

/-- Immanent operation (`operatioImmanens`) vs. transitive action (`actioTransiens`) (`I-II.q3.a2`). -/
inductive GenusOperationis where
  | operatioImmanens
  | actioTransiens
  deriving DecidableEq, Repr

/-- Twofold degree of human happiness (`I-II.q3.a2 ad 4; aa. 6-8`). -/
inductive GradusBeatitudinis where
  | beatitudoPerfecta
  | beatitudoImperfecta
  deriving DecidableEq, Repr

/-- Cognitive modes examined for perfect beatitude (`I-II.q3.a6`-`a8`). -/
inductive ModusCognoscendiDeum where
  | scientiaSpeculativa
  | cognitioSubstantiaeSeparatae
  | visioEssentiaeDivinae
  deriving DecidableEq, Repr

/-! ### Explicit Non-Bijective Disputatio Structures (`I-II.q1.a8`, `I-II.q3.a2`) -/

/-- Disputatio reply taxonomy matching corpus mapping tags. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Non-bijective objection-to-reply link (`resIdx = none` indicates direct resolution inside the *respondeo*). -/
structure NexusDisputationis where
  objIdx : Nat
  resIdx : Option Nat
  modus  : ModusResponsionis
  deriving DecidableEq, Repr

/-- Objections of non-bijective article `I-II.q1.a8` (3 OBJ, 1 SC, 0 separate RES; DirectResp: OBJ_1, OBJ_2, OBJ_3). -/
inductive ObiectioQ1A8 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Objections of non-bijective article `I-II.q3.a2` (6 OBJ, 1 SC, 4 separate RES; DirectResp: OBJ_5, OBJ_6). -/
inductive ObiectioQ3A2 where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | obj6
  deriving DecidableEq, Repr

/-- Explicit replies (`RES_1`..`RES_4`) of non-bijective article `I-II.q3.a2`. -/
inductive ResponsioAdQ3A2 where
  | res1
  | res2
  | res3
  | res4
  deriving DecidableEq, Repr

/-- Canonical non-bijective Disputatio map for `I-II.q1.a8`: 3 OBJ, 0 RES, all resolved directly in *respondeo*. -/
def disputatioMap_I_II_q1_a8 : List NexusDisputationis :=
  [ ⟨1, none, ModusResponsionis.directRespondeo⟩
  , ⟨2, none, ModusResponsionis.directRespondeo⟩
  , ⟨3, none, ModusResponsionis.directRespondeo⟩
  ]

/-- Canonical non-bijective Disputatio map for `I-II.q3.a2`: 6 OBJ, 4 RES (`RES_1..RES_4 -> OBJ_1..OBJ_4`), `OBJ_5..OBJ_6` direct. -/
def disputatioMap_I_II_q3_a2 : List NexusDisputationis :=
  [ ⟨1, some 1, ModusResponsionis.distinguishedSecundumQuid⟩
  , ⟨2, some 2, ModusResponsionis.refutedPremise⟩
  , ⟨3, some 3, ModusResponsionis.distinguishedSecundumQuid⟩
  , ⟨4, some 4, ModusResponsionis.refutedPremise⟩
  , ⟨5, none, ModusResponsionis.directRespondeo⟩
  , ⟨6, none, ModusResponsionis.directRespondeo⟩
  ]

/-- Canonical reply-to-objection mapping for `I-II.q3.a2`. -/
def mappa_q3_a2 : ResponsioAdQ3A2 → ObiectioQ3A2 × ModusResponsionis
  | .res1 => (.obj1, .distinguishedSecundumQuid)
  | .res2 => (.obj2, .refutedPremise)
  | .res3 => (.obj3, .distinguishedSecundumQuid)
  | .res4 => (.obj4, .refutedPremise)

/-- Predicate identifying the objections of `I-II.q3.a2` resolved directly in the *respondeo* (`OBJ_5`, `OBJ_6`). -/
def directaInCorpore_q3_a2 : ObiectioQ3A2 → Bool
  | .obj5 => true
  | .obj6 => true
  | _     => false

/-- Explicit non-bijective Disputatio record for `I-II.q1.a8`. -/
structure DisputatioQ1A8 where
  obicitur                     : ObiectioQ1A8 → Prop
  sedContra                    : Prop
  respondeo                    : Prop
  directaInRespondeo           : ObiectioQ1A8 → Prop
  numerusObiectionum           : Nat
  numerusSedContra             : Nat
  numerusResponsionumSeparatum : Nat
  mappa                        : List NexusDisputationis

/-- Explicit non-bijective Disputatio record for `I-II.q3.a2`. -/
structure DisputatioQ3A2 where
  obicitur                     : ObiectioQ3A2 → Prop
  sedContra                    : Prop
  respondeo                    : Prop
  solvitPerResponsionem        : ResponsioAdQ3A2 → ObiectioQ3A2 → ModusResponsionis → Prop
  directaInRespondeo           : ObiectioQ3A2 → Prop
  numerusObiectionum           : Nat
  numerusSedContra             : Nat
  numerusResponsionumSeparatum : Nat
  mappa                        : List NexusDisputationis

/-- Soundness predicate for the non-bijective Disputatio structure of `I-II.q1.a8`. -/
def disputatioQ1A8_sound (d : DisputatioQ1A8) : Prop :=
  d.numerusObiectionum = 3 ∧
  d.numerusSedContra = 1 ∧
  d.numerusResponsionumSeparatum = 0 ∧
  d.sedContra ∧
  d.respondeo ∧
  (∀ o : ObiectioQ1A8, d.obicitur o ∧ d.directaInRespondeo o) ∧
  d.mappa = disputatioMap_I_II_q1_a8

/-- Soundness predicate for the non-bijective Disputatio structure of `I-II.q3.a2`. -/
def disputatioQ3A2_sound (d : DisputatioQ3A2) : Prop :=
  d.numerusObiectionum = 6 ∧
  d.numerusSedContra = 1 ∧
  d.numerusResponsionumSeparatum = 4 ∧
  d.sedContra ∧
  d.respondeo ∧
  (∀ o : ObiectioQ3A2, d.obicitur o) ∧
  (∀ r : ResponsioAdQ3A2,
    d.solvitPerResponsionem r (mappa_q3_a2 r).1 (mappa_q3_a2 r).2) ∧
  (∀ o : ObiectioQ3A2,
    d.directaInRespondeo o ↔ directaInCorpore_q3_a2 o = true) ∧
  d.mappa = disputatioMap_I_II_q3_a2

/-! ### Open Adjudicated State Record (`ST I-II, qq. 1-3`) -/

/--
Open, clean propositional state record for `I_II_Q01_Q03_DeBeatitudine` (`ST I-II, qq. 1-3`).
Every key Thomistic thesis and exclusion is exposed as an independent `Prop` field alongside
the explicit `ImplicitPremises` container (`IP-0011`..`IP-0015`), the Kernel modal order
(`OrdoModalis`), and the two non-bijective Disputatio records (`I-II.q1.a8` and `I-II.q3.a2`),
enabling instantiation over `Ω₀` and single-field flips for counterfeit-satisfiable mutants.
-/
structure I_II_Q01_Q03_DeBeatitudineState where
  -- Explicit Scholastic/Aristotelian/Patristic bridge premises (IP-0011..IP-0015)
  ip                                               : FormalSumma.ImplicitPremises.I_II_Q01_Q03_DeBeatitudine.ImplicitPremisesI_II_Q01_Q03_DeBeatitudine
  -- Kernel modal order (suppositional necessity vs. fittingness vs. absolute necessity)
  modalis                                          : OrdoModalis

  -- Question 1: De ultimo fine humanae vitae (aa. 1-8)
  -- I-II.q1.a1
  actusHumanusExVoluntateDeliberata                : Prop
  omnisActusHumanusPropterFinem                    : Prop
  actusHominisHabetDominium                        : Prop
  -- I-II.q1.a2
  omneAgensAgitPropterFinem                        : Prop
  rationalisMovetSeAdFinem                         : Prop
  irrationalisDirigiturAbAlio                      : Prop
  rationalisTantumAgitPropterFinem                 : Prop
  -- I-II.q1.a3
  actusDatSpeciemInOrdineMorali                    : Prop
  finisPerSeDatSpeciemMoralem                      : Prop
  finisPerAccidensDatSpeciem                       : Prop
  ratioFinisDeterminatSpeciemMoralem               : Prop
  -- I-II.q1.a4
  proceditInInfinitumIntentionePerSe               : Prop
  proceditInInfinitumExecutionePerSe               : Prop
  daturUltimusFinisVitaeHumanae                    : Prop
  -- I-II.q1.a5
  uniusHominisUnicusUltimusFinis                   : Prop
  ultimusFinisQuietatTotaliterAppetitum            : Prop
  pluresUltimiFinesReDistincti                     : Prop
  -- I-II.q1.a6
  omneVolitumSubRationeBoni                        : Prop
  omniaVolitaOrdinanturInUltimumFinem              : Prop
  ultimusFinisMovetAppetitumPrimum                 : Prop
  -- I-II.q1.a7
  conveniuntOmnesSecundumRationemFinis             : Prop
  conveniuntOmnesSimpliciterInObjectoFinis         : Prop
  diversitasInIdInQuoInvenitur                     : Prop
  recteDispositiInBonoIncreato                     : Prop
  -- I-II.q1.a8 (non-bijective Disputatio: 3 OBJ, 0 RES)
  omnesCreaturaeConveniuntFinisCuius               : Prop
  rationalesAttinguntCognoscendoEtAmando           : Prop
  irrationalesAttinguntPerSimilitudinem            : Prop
  irrationalesConveniuntInFinisQuoRationali        : Prop

  -- Question 2: In quibus beatitudo hominis consistat (aa. 1-8)
  -- I-II.q2.a1
  divitiaeNaturalesOrdinanturAdNaturam             : Prop
  divitiaeArtificialesOrdinanturAdNaturales        : Prop
  inDivitiisNaturalibus                            : Prop
  inDivitiisArtificialibus                         : Prop
  -- I-II.q2.a2
  honorEstSignumExcellentiae                       : Prop
  honorEstIpsaExcellentia                          : Prop
  inHonoribus                                      : Prop
  -- I-II.q2.a3
  famaEstNotitiaHumanaMutabilis                    : Prop
  famaCausatBonumRei                               : Prop
  notitiaDivinaCausatBonum                         : Prop
  inFamaGloria                                     : Prop
  -- I-II.q2.a4
  potestasHabetRationemPrincipii                   : Prop
  potestasIndifferensAdBonumEtMalum                : Prop
  inPotestate                                      : Prop
  -- I-II.q2.a5
  homoEstSummumBonum                               : Prop
  bonumCorporisSubordinaturAnimae                  : Prop
  inBonoCorporis                                   : Prop
  -- I-II.q2.a6
  delectatioEstPerSeAccidensBeatitudinis           : Prop
  delectatioEstQuiesInBonoHabito                   : Prop
  inVoluptateUtEssentia                            : Prop
  -- I-II.q2.a7
  animaEstInPotentiaAdPerfectionem                 : Prop
  inBonoAnimaeUtFinisCuius                         : Prop
  beatitudoUtFinisQuoPertinetAdAnimam              : Prop
  -- I-II.q2.a8
  omneBonumCreatumEstParticipatum                  : Prop
  inAliquoBonoCreato                               : Prop
  solumBonumIncreatumQuietatVoluntatem             : Prop
  inBonoIncreatoUtFinisCuius                       : Prop

  -- Question 3: Quid sit beatitudo (aa. 1-8)
  -- I-II.q3.a1
  beatitudoUtFinisCuiusEstIncreata                 : Prop
  beatitudoUtFinisQuoEstCreata                     : Prop
  beatitudoUtFinisQuoEstIncreata                   : Prop
  -- I-II.q3.a2 (non-bijective Disputatio: 6 OBJ, 4 RES, DirectResp OBJ_5, OBJ_6)
  beatitudoCreataEstOperatioImmanens               : Prop
  beatitudoCreataEstActusPrimusTantum              : Prop
  beatitudoPerfectaEstOperatioContinua             : Prop
  beatitudoImperfectaEstContinua                   : Prop
  -- I-II.q3.a3
  intellectivaPertinetEssentialiter                : Prop
  sensitivaPertinetEssentialiter                   : Prop
  vegetativaPertinetEssentialiter                  : Prop
  sensitivaPertinetAntecedenterInVia               : Prop
  sensitivaPertinetConsequenterInPatria            : Prop
  -- I-II.q3.a4
  intellectusRedditFinemPraesentem                 : Prop
  intellectusPertinetEssentialiter                 : Prop
  voluntasPertinetEssentialiter                    : Prop
  voluntasPertinetConsequenterFruitio              : Prop
  -- I-II.q3.a5
  intellectusSpeculativusEssentialiter             : Prop
  intellectusPracticusEssentialiter                : Prop
  contemplatioDivinaPropterSe                      : Prop
  obiectumDivinumOperabileAbHomine                 : Prop
  -- I-II.q3.a6
  scientiaeSpeculativaeExSensibilibus              : Prop
  scientiaeSpeculativaeAttinguntEssentiamDei       : Prop
  beatitudoPerfectaInScientiisSpeculativis         : Prop
  beatitudoImperfectaParticipatScientias           : Prop
  -- I-II.q3.a7
  substantiaeSeparataeHabentVeritatemParticipatam  : Prop
  cognitioAngelorumAttingitEssentiamDei            : Prop
  beatitudoPerfectaInCognitioneAngelorum           : Prop
  beatitudoImperfectaParticipatCognitionemAngelorum : Prop
  -- I-II.q3.a8
  desideriumNaturaleIntellectusNonInane            : Prop
  cognitioTantumQuiaEstQuietatIntellectum          : Prop
  visioEssentiaeDivinaeQuietatIntellectum          : Prop
  solaVisioEssentiaeDivinaeEstBeatitudoPerfecta    : Prop
  visioBeatificaConvenienterElevata                : Prop

  -- Explicit non-bijective Disputatio structures
  disputatio_q1_a8                                 : DisputatioQ1A8
  disputatio_q3_a2                                 : DisputatioQ3A2

/-! ### Derived Classifiers Over `I_II_Q01_Q03_DeBeatitudineState` -/

/-- Whether objective beatitude (`finis cuius`) consists in a given `GenusBoni`. -/
def consistitBeatitudoUtFinisCuius (M : I_II_Q01_Q03_DeBeatitudineState) : GenusBoni → Prop
  | .divitiaeNaturales    => M.inDivitiisNaturalibus
  | .divitiaeArtificiales => M.inDivitiisArtificialibus
  | .honor                => M.inHonoribus
  | .famaGloria           => M.inFamaGloria
  | .potestas             => M.inPotestate
  | .bonumCorporis        => M.inBonoCorporis
  | .voluptasDelectatio   => M.inVoluptateUtEssentia
  | .bonumAnimae          => M.inBonoAnimaeUtFinisCuius
  | .aliudBonumCreatum    => M.inAliquoBonoCreato
  | .bonumIncreatumDeus   => M.inBonoIncreatoUtFinisCuius

/-- Whether a faculty pertains essentially to beatitude in state `M`. -/
def pertinetEssentialiter (M : I_II_Q01_Q03_DeBeatitudineState) : PotentiaAnimae → Prop
  | .vegetativa            => M.vegetativaPertinetEssentialiter
  | .sensitiva             => M.sensitivaPertinetEssentialiter
  | .intellectusSpeculativus => M.intellectusSpeculativusEssentialiter
  | .intellectusPracticus  => M.intellectusPracticusEssentialiter
  | .voluntas              => M.voluntasPertinetEssentialiter

/-- Whether perfect beatitude consists in a given cognitive mode in state `M`. -/
def consistitBeatitudoPerfectaModus (M : I_II_Q01_Q03_DeBeatitudineState) : ModusCognoscendiDeum → Prop
  | .scientiaSpeculativa          => M.beatitudoPerfectaInScientiisSpeculativis
  | .cognitioSubstantiaeSeparatae => M.beatitudoPerfectaInCognitioneAngelorum
  | .visioEssentiaeDivinae        => M.solaVisioEssentiaeDivinaeEstBeatitudoPerfecta

/-- Qualified agreement of all men in the ultimate end (`I-II.q1.a7`). -/
def convenientiaUltimiFinis (M : I_II_Q01_Q03_DeBeatitudineState) :
    QualifiedPred Unit AspectusUltimiFinis where
  simpliciter  := fun _ => M.conveniuntOmnesSimpliciterInObjectoFinis
  secundumQuid := fun a _ =>
    match a with
    | .ratioUltimiFinis => M.conveniuntOmnesSecundumRationemFinis
    | .idInQuoInvenitur => M.conveniuntOmnesSimpliciterInObjectoFinis

/-! ### Restrictive `RespondeoBody` Conjunction -/

/-- Doctrinal body for Question 1 (`I-II.q1.a1`-`a8`). -/
def RespondeoQ1 (M : I_II_Q01_Q03_DeBeatitudineState) : Prop :=
  M.actusHumanusExVoluntateDeliberata ∧
  M.omnisActusHumanusPropterFinem ∧
  ¬ M.actusHominisHabetDominium ∧
  M.omneAgensAgitPropterFinem ∧
  M.modalis.necessariumExSuppositione M.omneAgensAgitPropterFinem ∧
  M.rationalisMovetSeAdFinem ∧
  M.irrationalisDirigiturAbAlio ∧
  ¬ M.rationalisTantumAgitPropterFinem ∧
  M.actusDatSpeciemInOrdineMorali ∧
  M.finisPerSeDatSpeciemMoralem ∧
  ¬ M.finisPerAccidensDatSpeciem ∧
  M.ratioFinisDeterminatSpeciemMoralem ∧
  ¬ M.proceditInInfinitumIntentionePerSe ∧
  ¬ M.proceditInInfinitumExecutionePerSe ∧
  M.daturUltimusFinisVitaeHumanae ∧
  M.uniusHominisUnicusUltimusFinis ∧
  M.ultimusFinisQuietatTotaliterAppetitum ∧
  ¬ M.pluresUltimiFinesReDistincti ∧
  M.omneVolitumSubRationeBoni ∧
  M.omniaVolitaOrdinanturInUltimumFinem ∧
  M.ultimusFinisMovetAppetitumPrimum ∧
  M.conveniuntOmnesSecundumRationemFinis ∧
  ¬ M.conveniuntOmnesSimpliciterInObjectoFinis ∧
  M.diversitasInIdInQuoInvenitur ∧
  M.recteDispositiInBonoIncreato ∧
  M.omnesCreaturaeConveniuntFinisCuius ∧
  M.rationalesAttinguntCognoscendoEtAmando ∧
  M.irrationalesAttinguntPerSimilitudinem ∧
  ¬ M.irrationalesConveniuntInFinisQuoRationali

/-- Doctrinal body for Question 2 (`I-II.q2.a1`-`a8`). -/
def RespondeoQ2 (M : I_II_Q01_Q03_DeBeatitudineState) : Prop :=
  M.divitiaeNaturalesOrdinanturAdNaturam ∧
  M.divitiaeArtificialesOrdinanturAdNaturales ∧
  ¬ M.inDivitiisNaturalibus ∧
  ¬ M.inDivitiisArtificialibus ∧
  M.honorEstSignumExcellentiae ∧
  ¬ M.honorEstIpsaExcellentia ∧
  ¬ M.inHonoribus ∧
  M.famaEstNotitiaHumanaMutabilis ∧
  ¬ M.famaCausatBonumRei ∧
  M.notitiaDivinaCausatBonum ∧
  ¬ M.inFamaGloria ∧
  M.potestasHabetRationemPrincipii ∧
  M.potestasIndifferensAdBonumEtMalum ∧
  ¬ M.inPotestate ∧
  ¬ M.homoEstSummumBonum ∧
  M.bonumCorporisSubordinaturAnimae ∧
  ¬ M.inBonoCorporis ∧
  M.delectatioEstPerSeAccidensBeatitudinis ∧
  M.delectatioEstQuiesInBonoHabito ∧
  ¬ M.inVoluptateUtEssentia ∧
  M.animaEstInPotentiaAdPerfectionem ∧
  ¬ M.inBonoAnimaeUtFinisCuius ∧
  M.beatitudoUtFinisQuoPertinetAdAnimam ∧
  M.omneBonumCreatumEstParticipatum ∧
  ¬ M.inAliquoBonoCreato ∧
  M.solumBonumIncreatumQuietatVoluntatem ∧
  M.inBonoIncreatoUtFinisCuius

/-- Doctrinal body for Question 3 (`I-II.q3.a1`-`a8`). -/
def RespondeoQ3 (M : I_II_Q01_Q03_DeBeatitudineState) : Prop :=
  M.beatitudoUtFinisCuiusEstIncreata ∧
  M.beatitudoUtFinisQuoEstCreata ∧
  ¬ M.beatitudoUtFinisQuoEstIncreata ∧
  M.beatitudoCreataEstOperatioImmanens ∧
  ¬ M.beatitudoCreataEstActusPrimusTantum ∧
  M.beatitudoPerfectaEstOperatioContinua ∧
  ¬ M.beatitudoImperfectaEstContinua ∧
  M.intellectivaPertinetEssentialiter ∧
  ¬ M.sensitivaPertinetEssentialiter ∧
  ¬ M.vegetativaPertinetEssentialiter ∧
  M.sensitivaPertinetAntecedenterInVia ∧
  M.sensitivaPertinetConsequenterInPatria ∧
  M.intellectusRedditFinemPraesentem ∧
  M.intellectusPertinetEssentialiter ∧
  ¬ M.voluntasPertinetEssentialiter ∧
  M.voluntasPertinetConsequenterFruitio ∧
  M.intellectusSpeculativusEssentialiter ∧
  ¬ M.intellectusPracticusEssentialiter ∧
  M.contemplatioDivinaPropterSe ∧
  ¬ M.obiectumDivinumOperabileAbHomine ∧
  M.scientiaeSpeculativaeExSensibilibus ∧
  ¬ M.scientiaeSpeculativaeAttinguntEssentiamDei ∧
  ¬ M.beatitudoPerfectaInScientiisSpeculativis ∧
  M.beatitudoImperfectaParticipatScientias ∧
  M.substantiaeSeparataeHabentVeritatemParticipatam ∧
  ¬ M.cognitioAngelorumAttingitEssentiamDei ∧
  ¬ M.beatitudoPerfectaInCognitioneAngelorum ∧
  M.beatitudoImperfectaParticipatCognitionemAngelorum ∧
  M.desideriumNaturaleIntellectusNonInane ∧
  ¬ M.cognitioTantumQuiaEstQuietatIntellectum ∧
  M.visioEssentiaeDivinaeQuietatIntellectum ∧
  M.solaVisioEssentiaeDivinaeEstBeatitudoPerfecta ∧
  M.visioBeatificaConvenienterElevata ∧
  M.modalis.conveniens M.visioBeatificaConvenienterElevata

/-- Restrictive `RespondeoBody` conjoining `IP-0011`..`IP-0015`, all doctrinal propositions of `qq. 1-3`,
and explicit soundness of the non-bijective Disputatio records for `I-II.q1.a8` and `I-II.q3.a2`. -/
def RespondeoBody (M : I_II_Q01_Q03_DeBeatitudineState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoQ1 M ∧
  RespondeoQ2 M ∧
  RespondeoQ3 M ∧
  disputatioQ1A8_sound M.disputatio_q1_a8 ∧
  disputatioQ3A2_sound M.disputatio_q3_a2

/-! ### Non-Bijective Disputatio Structural Lemmas -/

/-- Structural non-bijectivity certificate for `I-II.q1.a8` (3 OBJ, 1 SC, 0 separate RES; all direct in *respondeo*). -/
theorem disputatioQ1A8_non_bijective (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.disputatio_q1_a8.numerusObiectionum = 3 ∧
    M.disputatio_q1_a8.numerusSedContra = 1 ∧
    M.disputatio_q1_a8.numerusResponsionumSeparatum = 0 ∧
    M.disputatio_q1_a8.numerusObiectionum ≠ M.disputatio_q1_a8.numerusResponsionumSeparatum ∧
    M.disputatio_q1_a8.mappa.length = 3 ∧
    (∀ n ∈ M.disputatio_q1_a8.mappa, n.resIdx = none ∧ n.modus = ModusResponsionis.directRespondeo) := by
  rcases hB with ⟨_, _, _, _, hD, _⟩
  rcases hD with ⟨hObj, hSC, hRes, _, _, _, hMap⟩
  refine ⟨hObj, hSC, hRes, ?_, ?_, ?_⟩
  · rw [hObj, hRes]
    decide
  · rw [hMap]
    rfl
  · rw [hMap]
    intro n hn
    simp only [disputatioMap_I_II_q1_a8, List.mem_cons, List.not_mem_nil, or_false] at hn
    rcases hn with rfl | rfl | rfl <;> exact ⟨rfl, rfl⟩

/-- Structural non-bijectivity certificate for `I-II.q3.a2` (6 OBJ, 1 SC, 4 RES, DirectResp OBJ_5 and OBJ_6). -/
theorem disputatioQ3A2_non_bijective (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.disputatio_q3_a2.numerusObiectionum = 6 ∧
    M.disputatio_q3_a2.numerusSedContra = 1 ∧
    M.disputatio_q3_a2.numerusResponsionumSeparatum = 4 ∧
    M.disputatio_q3_a2.numerusObiectionum ≠ M.disputatio_q3_a2.numerusResponsionumSeparatum ∧
    M.disputatio_q3_a2.mappa.length = 6 ∧
    (∀ n ∈ M.disputatio_q3_a2.mappa,
      (n.objIdx = 5 ∨ n.objIdx = 6) →
        n.resIdx = none ∧ n.modus = ModusResponsionis.directRespondeo) := by
  rcases hB with ⟨_, _, _, _, _, hD⟩
  rcases hD with ⟨hObj, hSC, hRes, _, _, _, _, _, hMap⟩
  refine ⟨hObj, hSC, hRes, ?_, ?_, ?_⟩
  · rw [hObj, hRes]
    decide
  · rw [hMap]
    rfl
  · rw [hMap]
    intro n hn h56
    simp only [disputatioMap_I_II_q3_a2, List.mem_cons, List.not_mem_nil, or_false] at hn
    rcases hn with rfl | rfl | rfl | rfl | rfl | rfl
    · rcases h56 with h | h <;> cases h
    · rcases h56 with h | h <;> cases h
    · rcases h56 with h | h <;> cases h
    · rcases h56 with h | h <;> cases h
    · exact ⟨rfl, rfl⟩
    · exact ⟨rfl, rfl⟩

/-! ### Adjudicated Theorems: Question 1 (`I-II.q1.a1` .. `I-II.q1.a8`) -/

/--
@provenance st_id="I-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "UltimusFinis", "Intentio", "Consilium", "Ratio"]
@english_summary "Only actions proceeding from deliberate will are properly human acts (actus humanus) possessing dominion and ordered to an end, distinct from non-deliberate actus hominis."
-/
theorem thm_I_II_q1_a1 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.actusHumanusExVoluntateDeliberata ∧
    M.omnisActusHumanusPropterFinem ∧
    ¬ M.actusHominisHabetDominium ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.ip.ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem := by
  rcases hB with ⟨hIP, hQ1, _, _, _, _⟩
  exact ⟨hQ1.1, hQ1.2.1, hQ1.2.2.1, fun h => GenusActus.noConfusion h, hIP.1⟩

/--
@provenance st_id="I-II.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CausaFinalis", "Natura", "Determinatio", "Motus", "Possibile", "Simpliciter"]
@english_summary "Every agent acts for an end by suppositional necessity (hence acting for an end simpliciter is not exclusive to rational nature); rational creatures move themselves to the end while irrational creatures are directed by another."
-/
theorem thm_I_II_q1_a2 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.omneAgensAgitPropterFinem ∧
    M.modalis.necessariumExSuppositione M.omneAgensAgitPropterFinem ∧
    M.modalis.possibile M.omneAgensAgitPropterFinem ∧
    M.rationalisMovetSeAdFinem ∧
    M.irrationalisDirigiturAbAlio ∧
    ¬ M.rationalisTantumAgitPropterFinem := by
  rcases hB with ⟨hIP, hQ1, _, _, _, _⟩
  have hAgens : M.omneAgensAgitPropterFinem := hQ1.2.2.2.1
  have hSupp : M.modalis.necessariumExSuppositione M.omneAgensAgitPropterFinem := hQ1.2.2.2.2.1
  have hBridge := bridge_ip_0011_suppositional_teleology M.ip M.modalis M.omneAgensAgitPropterFinem
    hIP.1 (fun _ => hSupp)
  exact ⟨hAgens, hBridge.1, hBridge.2, hQ1.2.2.2.2.2.1, hQ1.2.2.2.2.2.2.1,
    hQ1.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="I-II.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "CausaFinalis", "PerSe", "PerAccidens", "Ratio"]
@english_summary "Human acts receive their moral species from act—specifically from their per se end and its formal ratio—never from a merely per accidens end."
-/
theorem thm_I_II_q1_a3 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.actusDatSpeciemInOrdineMorali ∧
    M.finisPerSeDatSpeciemMoralem ∧
    ¬ M.finisPerAccidensDatSpeciem ∧
    M.ratioFinisDeterminatSpeciemMoralem ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.ip.ip_0011_teleologia_omnium_agentium_et_actus_dat_speciem := by
  rcases hB with ⟨hIP, hQ1, _, _, _, _⟩
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, hAct, hPerSe, hNotPerAcc, hRatio, _⟩
  exact ⟨hAct, hPerSe, hNotPerAcc, hRatio, fun h => CausalitasModus.noConfusion h, hIP.1⟩

/--
@provenance st_id="I-II.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "PerSe", "Intentio", "Motus", "Simpliciter", "Possibile"]
@english_summary "An infinite regress in per se subordinated ends is impossible in both the order of intention and the order of execution; therefore human life has an ultimate end."
-/
theorem thm_I_II_q1_a4 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    ¬ M.proceditInInfinitumIntentionePerSe ∧
    ¬ M.proceditInInfinitumExecutionePerSe ∧
    M.daturUltimusFinisVitaeHumanae ∧
    M.ip.ip_0012_non_procedit_in_infinitum_et_unitas_finis := by
  rcases hB with ⟨hIP, hQ1, _, _, _, _⟩
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hInt, hExec, hUlt, _⟩
  exact ⟨hInt, hExec, hUlt, hIP.2.1⟩

/--
@provenance st_id="I-II.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Simpliciter", "SecundumSe", "Ratio", "Beatitudo"]
@english_summary "One man's will cannot be directed simultaneously to multiple really distinct ultimate ends, for the ultimate end is unique and wholly quietens the appetite."
-/
theorem thm_I_II_q1_a5 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.uniusHominisUnicusUltimusFinis ∧
    M.ultimusFinisQuietatTotaliterAppetitum ∧
    ¬ M.pluresUltimiFinesReDistincti ∧
    M.ip.ip_0012_non_procedit_in_infinitum_et_unitas_finis := by
  rcases hB with ⟨hIP, hQ1, _, _, _, _⟩
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hUniq, hQui, hNoPlur, _⟩
  exact ⟨hUniq, hQui, hNoPlur, hIP.2.1⟩

/--
@provenance st_id="I-II.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Intentio", "CausaFinalis", "Motus", "Ratio"]
@english_summary "Everything a man wills is willed under the ratio of the good and ordered to the ultimate end, which moves the appetite as first mover in all secondary volitions."
-/
theorem thm_I_II_q1_a6 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.omneVolitumSubRationeBoni ∧
    M.omniaVolitaOrdinanturInUltimumFinem ∧
    M.ultimusFinisMovetAppetitumPrimum ∧
    M.uniusHominisUnicusUltimusFinis := by
  rcases hB with ⟨_, hQ1, _, _, _, _⟩
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hUniq, _, _, hSub, hOrd, hMov, _⟩
  exact ⟨hSub, hOrd, hMov, hUniq⟩

/--
@provenance st_id="I-II.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Ratio", "Simpliciter", "SecundumSe", "Conveniens"]
@english_summary "All men concur secundum quid in the formal ratio of the ultimate end, yet do not concur simpliciter in the concrete object in which they place it; the rightly disposed find it in the uncreated good."
-/
theorem thm_I_II_q1_a7 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    ¬ (convenientiaUltimiFinis M).simpliciter () ∧
    (convenientiaUltimiFinis M).secundumQuid AspectusUltimiFinis.ratioUltimiFinis () ∧
    M.diversitasInIdInQuoInvenitur ∧
    M.recteDispositiInBonoIncreato ∧
    M.ip.ip_0012_non_procedit_in_infinitum_et_unitas_finis := by
  rcases hB with ⟨hIP, hQ1, _, _, _, _⟩
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSec, hNonSimp, hDiv, hRect, _⟩
  have hDist := distinguo_simpliciter_secundumQuid (convenientiaUltimiFinis M) ()
    AspectusUltimiFinis.ratioUltimiFinis hNonSimp hSec
  exact ⟨hDist.1, hDist.2, hDiv, hRect, hIP.2.1⟩

/--
@provenance st_id="I-II.q1.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Participatio", "Ratio", "Natura", "Simpliciter"]
@english_summary "Non-bijective Disputatio (3 OBJ, 1 SC, 0 separate RES; DirectResp OBJ_1, OBJ_2, OBJ_3): all creatures concur in God as finis cuius, while rational creatures attain God by knowledge and love (finis quo) and irrational creatures participate by likeness."
-/
theorem thm_I_II_q1_a8 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.omnesCreaturaeConveniuntFinisCuius ∧
    M.rationalesAttinguntCognoscendoEtAmando ∧
    M.irrationalesAttinguntPerSimilitudinem ∧
    ¬ M.irrationalesConveniuntInFinisQuoRationali ∧
    ModusFinis.finisCuius ≠ ModusFinis.finisQuo ∧
    ModusAssimilatio.cognoscendoEtAmando ≠ ModusAssimilatio.participandoSimilitudinem ∧
    M.disputatio_q1_a8.numerusObiectionum = 3 ∧
    M.disputatio_q1_a8.numerusResponsionumSeparatum = 0 ∧
    (∀ o : ObiectioQ1A8, M.disputatio_q1_a8.obicitur o ∧ M.disputatio_q1_a8.directaInRespondeo o) := by
  have hNonBij := disputatioQ1A8_non_bijective M hB
  rcases hB with ⟨_, hQ1, _, _, hD, _⟩
  rcases hQ1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hCuius, hRat, hIrr, hNotQuo⟩
  rcases hD with ⟨_, _, _, _, _, hAllObj, _⟩
  exact ⟨hCuius, hRat, hIrr, hNotQuo,
    fun h => ModusFinis.noConfusion h,
    fun h => ModusAssimilatio.noConfusion h,
    hNonBij.1, hNonBij.2.2.1, hAllObj⟩

/-! ### Adjudicated Theorems: Question 2 (`I-II.q2.a1` .. `I-II.q2.a8`) -/

/--
@provenance st_id="I-II.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "CausaFinalis", "Natura"]
@english_summary "Man's happiness cannot consist in either natural wealth (ordered to sustaining nature) or artificial wealth (ordered to natural wealth)."
-/
theorem thm_I_II_q2_a1 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.divitiaeNaturalesOrdinanturAdNaturam ∧
    M.divitiaeArtificialesOrdinanturAdNaturales ∧
    ¬ consistitBeatitudoUtFinisCuius M GenusBoni.divitiaeNaturales ∧
    ¬ consistitBeatitudoUtFinisCuius M GenusBoni.divitiaeArtificiales := by
  rcases hB with ⟨_, _, hQ2, _, _, _⟩
  rcases hQ2 with ⟨hNat, hArt, hNotNat, hNotArt, _⟩
  exact ⟨hNat, hArt, hNotNat, hNotArt⟩

/--
@provenance st_id="I-II.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Virtus", "Essentia", "Ratio"]
@english_summary "Man's happiness cannot consist in honors, since honor is a sign and testimony of excellence rather than excellence or happiness itself."
-/
theorem thm_I_II_q2_a2 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.honorEstSignumExcellentiae ∧
    ¬ M.honorEstIpsaExcellentia ∧
    ¬ consistitBeatitudoUtFinisCuius M GenusBoni.honor := by
  rcases hB with ⟨_, _, hQ2, _, _, _⟩
  rcases hQ2 with ⟨_, _, _, _, hSig, hNotExc, hNotHon, _⟩
  exact ⟨hSig, hNotExc, hNotHon⟩

/--
@provenance st_id="I-II.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Ratio", "Simpliciter", "SecundumSe"]
@english_summary "Man's happiness cannot consist in human fame or glory, which is mutable human knowledge unable to cause goodness in things, unlike divine knowledge."
-/
theorem thm_I_II_q2_a3 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.famaEstNotitiaHumanaMutabilis ∧
    ¬ M.famaCausatBonumRei ∧
    M.notitiaDivinaCausatBonum ∧
    ¬ consistitBeatitudoUtFinisCuius M GenusBoni.famaGloria := by
  rcases hB with ⟨_, _, hQ2, _, _, _⟩
  rcases hQ2 with ⟨_, _, _, _, _, _, _, hFam, hNotCaus, hDiv, hNotFam, _⟩
  exact ⟨hFam, hNotCaus, hDiv, hNotFam⟩

/--
@provenance st_id="I-II.q2.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "Virtus", "Possibile"]
@english_summary "Man's happiness cannot consist in power, because power has the ratio of a principle rather than an ultimate end and is indifferent to good and evil."
-/
theorem thm_I_II_q2_a4 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.potestasHabetRationemPrincipii ∧
    M.potestasIndifferensAdBonumEtMalum ∧
    ¬ consistitBeatitudoUtFinisCuius M GenusBoni.potestas := by
  rcases hB with ⟨_, _, hQ2, _, _, _⟩
  rcases hQ2 with ⟨_, _, _, _, _, _, _, _, _, _, _, hPrin, hInd, hNotPot, _⟩
  exact ⟨hPrin, hInd, hNotPot⟩

/--
@provenance st_id="I-II.q2.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Natura", "UltimusFinis", "Essentia"]
@english_summary "Man's happiness cannot consist in any bodily good, because man is not the supreme good and the body is subordinate to the soul."
-/
theorem thm_I_II_q2_a5 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    ¬ M.homoEstSummumBonum ∧
    M.bonumCorporisSubordinaturAnimae ∧
    ¬ consistitBeatitudoUtFinisCuius M GenusBoni.bonumCorporis := by
  rcases hB with ⟨_, _, hQ2, _, _, _⟩
  rcases hQ2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotSum, hSub, hNotCorp, _⟩
  exact ⟨hNotSum, hSub, hNotCorp⟩

/--
@provenance st_id="I-II.q2.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Fruitio", "Accidens", "PerSe", "Conveniens", "Essentia"]
@english_summary "Man's happiness does not consist essentially in pleasure (delectatio), which is repose in an attained fitting good and a per se attendant accident following upon beatitude."
-/
theorem thm_I_II_q2_a6 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.delectatioEstPerSeAccidensBeatitudinis ∧
    M.delectatioEstQuiesInBonoHabito ∧
    ¬ consistitBeatitudoUtFinisCuius M GenusBoni.voluptasDelectatio := by
  rcases hB with ⟨_, _, hQ2, _, _, _⟩
  rcases hQ2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hAcc, hQui, hNotVol, _⟩
  exact ⟨hAcc, hQui, hNotVol⟩

/--
@provenance st_id="I-II.q2.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "Essentia", "Fruitio", "Natura"]
@english_summary "Because the soul is in potency to perfection, no good of the soul constitutes beatitude as finis cuius; yet as finis quo (attainment or enjoyment), beatitude pertains to an act of the soul."
-/
theorem thm_I_II_q2_a7 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.animaEstInPotentiaAdPerfectionem ∧
    ¬ consistitBeatitudoUtFinisCuius M GenusBoni.bonumAnimae ∧
    M.beatitudoUtFinisQuoPertinetAdAnimam ∧
    M.ip.ip_0013_finis_cuius_quo_et_bonum_participatum := by
  rcases hB with ⟨hIP, _, hQ2, _, _, _⟩
  rcases hQ2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hPot, hNotCuius, hQuo, _⟩
  exact ⟨hPot, hNotCuius, hQuo, hIP.2.2.1⟩

/--
@provenance st_id="I-II.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "Essentia", "UltimusFinis", "Esse"]
@english_summary "No created good can constitute objective beatitude because every created good is participated; objective beatitude (finis cuius) consists exclusively in the uncreated good (God), which alone wholly quietens the will."
-/
theorem thm_I_II_q2_a8 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.omneBonumCreatumEstParticipatum ∧
    M.solumBonumIncreatumQuietatVoluntatem ∧
    (∀ g : GenusBoni, consistitBeatitudoUtFinisCuius M g ↔ g = GenusBoni.bonumIncreatumDeus) ∧
    M.ip.ip_0013_finis_cuius_quo_et_bonum_participatum := by
  rcases hB with ⟨hIP, _, hQ2, _, _, _⟩
  rcases hQ2 with ⟨_, _, hNotDivN, hNotDivA, _, _, hNotHon, _, _, _, hNotFam, _, _, hNotPot, _, _,
    hNotCorp, _, _, hNotVol, _, hNotAn, _, hPart, hNotCr, hSol, hInGod⟩
  refine ⟨hPart, hSol, ?_, hIP.2.2.1⟩
  intro g
  cases g with
  | divitiaeNaturales    => exact ⟨fun h => False.elim (hNotDivN h), fun h => by cases h⟩
  | divitiaeArtificiales => exact ⟨fun h => False.elim (hNotDivA h), fun h => by cases h⟩
  | honor                => exact ⟨fun h => False.elim (hNotHon h), fun h => by cases h⟩
  | famaGloria           => exact ⟨fun h => False.elim (hNotFam h), fun h => by cases h⟩
  | potestas             => exact ⟨fun h => False.elim (hNotPot h), fun h => by cases h⟩
  | bonumCorporis        => exact ⟨fun h => False.elim (hNotCorp h), fun h => by cases h⟩
  | voluptasDelectatio   => exact ⟨fun h => False.elim (hNotVol h), fun h => by cases h⟩
  | bonumAnimae          => exact ⟨fun h => False.elim (hNotAn h), fun h => by cases h⟩
  | aliudBonumCreatum    => exact ⟨fun h => False.elim (hNotCr h), fun h => by cases h⟩
  | bonumIncreatumDeus   => exact ⟨fun _ => rfl, fun _ => hInGod⟩

/-! ### Adjudicated Theorems: Question 3 (`I-II.q3.a1` .. `I-II.q3.a8`) -/

/--
@provenance st_id="I-II.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "Fruitio", "Essentia", "Esse"]
@english_summary "As finis cuius (the object itself), beatitude is something uncreated (God); as finis quo (its attainment or enjoyment existing in the soul), beatitude is something created and not uncreated."
-/
theorem thm_I_II_q3_a1 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.beatitudoUtFinisCuiusEstIncreata ∧
    M.beatitudoUtFinisQuoEstCreata ∧
    ¬ M.beatitudoUtFinisQuoEstIncreata ∧
    M.inBonoIncreatoUtFinisCuius ∧
    M.beatitudoUtFinisQuoPertinetAdAnimam := by
  rcases hB with ⟨_, _, hQ2, hQ3, _, _⟩
  rcases hQ2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hAnQuo, _, _, _, hInGod⟩
  rcases hQ3 with ⟨hInc, hCr, hNotInc, _⟩
  exact ⟨hInc, hCr, hNotInc, hInGod, hAnQuo⟩

/--
@provenance st_id="I-II.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "ActusSecundus", "Habitus", "Virtus", "Esse", "Simpliciter"]
@english_summary "Non-bijective Disputatio (6 OBJ, 1 SC, 4 RES -> OBJ_1..OBJ_4, DirectResp OBJ_5 and OBJ_6): created beatitude is an immanent operation (actus secundus), not merely first act (habitus or potency), continuous only in patria (comprehensorBeatus) and not in via."
-/
theorem thm_I_II_q3_a2 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.beatitudoCreataEstOperatioImmanens ∧
    ¬ M.beatitudoCreataEstActusPrimusTantum ∧
    M.beatitudoPerfectaEstOperatioContinua ∧
    ¬ M.beatitudoImperfectaEstContinua ∧
    GenusOperationis.operatioImmanens ≠ GenusOperationis.actioTransiens ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    M.disputatio_q3_a2.numerusObiectionum = 6 ∧
    M.disputatio_q3_a2.numerusResponsionumSeparatum = 4 ∧
    (∀ r : ResponsioAdQ3A2,
      M.disputatio_q3_a2.solvitPerResponsionem r (mappa_q3_a2 r).1 (mappa_q3_a2 r).2) ∧
    (∀ o : ObiectioQ3A2,
      M.disputatio_q3_a2.directaInRespondeo o ↔ directaInCorpore_q3_a2 o = true) ∧
    M.ip.ip_0014_actus_secundus_et_prioritas_intellectus := by
  have hNonBij := disputatioQ3A2_non_bijective M hB
  rcases hB with ⟨hIP, _, _, hQ3, _, hD⟩
  rcases hQ3 with ⟨_, _, _, hOp, hNotPrim, hPerf, hNotImp, _⟩
  rcases hD with ⟨_, _, _, _, _, _, hSolv, hDir, _⟩
  exact ⟨hOp, hNotPrim, hPerf, hNotImp,
    fun h => GenusOperationis.noConfusion h,
    fun h => StatusViae.noConfusion h,
    hNonBij.1, hNonBij.2.2.1, hSolv, hDir, hIP.2.2.2.1⟩

/--
@provenance st_id="I-II.q3.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Essentia", "Natura", "ActusSecundus"]
@english_summary "Beatitude belongs essentially to the intellective part alone, never essentially to the sensitive or vegetative parts; sensitive operations pertain antecedently in via and consequently in patria."
-/
theorem thm_I_II_q3_a3 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.intellectivaPertinetEssentialiter ∧
    ¬ pertinetEssentialiter M PotentiaAnimae.sensitiva ∧
    ¬ pertinetEssentialiter M PotentiaAnimae.vegetativa ∧
    M.sensitivaPertinetAntecedenterInVia ∧
    M.sensitivaPertinetConsequenterInPatria ∧
    ModusPertinentiaeAdBeatitudinem.antecedenter ≠ ModusPertinentiaeAdBeatitudinem.essentialiter ∧
    ModusPertinentiaeAdBeatitudinem.consequenter ≠ ModusPertinentiaeAdBeatitudinem.essentialiter := by
  rcases hB with ⟨_, _, _, hQ3, _, _⟩
  rcases hQ3 with ⟨_, _, _, _, _, _, _, hInt, hNotSens, hNotVeg, hAnt, hCons, _⟩
  exact ⟨hInt, hNotSens, hNotVeg, hAnt, hCons,
    fun h => ModusPertinentiaeAdBeatitudinem.noConfusion h,
    fun h => ModusPertinentiaeAdBeatitudinem.noConfusion h⟩

/--
@provenance st_id="I-II.q3.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Fruitio", "Essentia", "ActusSecundus", "Intentio"]
@english_summary "Essentially, beatitude consists in an act of the intellect (which renders the intelligible end present), not in an act of the will; volitional enjoyment (fruitio) pertains consequently."
-/
theorem thm_I_II_q3_a4 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.intellectusRedditFinemPraesentem ∧
    M.intellectusPertinetEssentialiter ∧
    ¬ pertinetEssentialiter M PotentiaAnimae.voluntas ∧
    M.voluntasPertinetConsequenterFruitio ∧
    M.ip.ip_0014_actus_secundus_et_prioritas_intellectus := by
  rcases hB with ⟨hIP, _, _, hQ3, _, _⟩
  rcases hQ3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hPres, hIntEss, hNotVol, hVolCons, _⟩
  exact ⟨hPres, hIntEss, hNotVol, hVolCons, hIP.2.2.2.1⟩

/--
@provenance st_id="I-II.q3.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Ratio", "Essentia", "ActusSecundus", "SecundumSe"]
@english_summary "Perfect beatitude consists essentially in the speculative intellect alone—not the practical intellect, will, sensitive, or vegetative power—since contemplation of God is sought for its own sake and God is not makeable by human action."
-/
theorem thm_I_II_q3_a5 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.contemplatioDivinaPropterSe ∧
    ¬ M.obiectumDivinumOperabileAbHomine ∧
    (∀ p : PotentiaAnimae, pertinetEssentialiter M p ↔ p = PotentiaAnimae.intellectusSpeculativus) := by
  rcases hB with ⟨_, _, _, hQ3, _, _⟩
  rcases hQ3 with ⟨_, _, _, _, _, _, _, _, hNotSens, hNotVeg, _, _, _, _, hNotVol, _, hSpec, hNotPrac, hCont, hNotOp, _⟩
  refine ⟨hCont, hNotOp, ?_⟩
  intro p
  cases p with
  | vegetativa            => exact ⟨fun h => False.elim (hNotVeg h), fun h => by cases h⟩
  | sensitiva             => exact ⟨fun h => False.elim (hNotSens h), fun h => by cases h⟩
  | intellectusSpeculativus => exact ⟨fun _ => rfl, fun _ => hSpec⟩
  | intellectusPracticus  => exact ⟨fun h => False.elim (hNotPrac h), fun h => by cases h⟩
  | voluntas              => exact ⟨fun h => False.elim (hNotVol h), fun h => by cases h⟩

/--
@provenance st_id="I-II.q3.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "Ratio", "Essentia", "SecundumSe"]
@english_summary "Perfect beatitude cannot consist in the consideration of speculative sciences (derived from sensible principles and unable to reach the divine essence), though imperfect happiness participates in them."
-/
theorem thm_I_II_q3_a6 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.scientiaeSpeculativaeExSensibilibus ∧
    ¬ M.scientiaeSpeculativaeAttinguntEssentiamDei ∧
    ¬ consistitBeatitudoPerfectaModus M ModusCognoscendiDeum.scientiaSpeculativa ∧
    M.beatitudoImperfectaParticipatScientias ∧
    GradusBeatitudinis.beatitudoPerfecta ≠ GradusBeatitudinis.beatitudoImperfecta := by
  rcases hB with ⟨_, _, _, hQ3, _, _⟩
  rcases hQ3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSens, hNotAtt, hNotPerf, hImp, _⟩
  exact ⟨hSens, hNotAtt, hNotPerf, hImp, fun h => GradusBeatitudinis.noConfusion h⟩

/--
@provenance st_id="I-II.q3.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "Essentia", "Ratio"]
@english_summary "Perfect beatitude cannot consist in the knowledge of separate substances (angels), which possess truth by participation and remain distinct from ActusPurus; only imperfect happiness participates therein."
-/
theorem thm_I_II_q3_a7 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.substantiaeSeparataeHabentVeritatemParticipatam ∧
    ¬ M.cognitioAngelorumAttingitEssentiamDei ∧
    ¬ consistitBeatitudoPerfectaModus M ModusCognoscendiDeum.cognitioSubstantiaeSeparatae ∧
    M.beatitudoImperfectaParticipatCognitionemAngelorum ∧
    GradusEntis.substantiaSeparataAngelus ≠ GradusEntis.actusPurusDeus ∧
    M.ip.ip_0015_desiderium_naturae_non_inane_et_quid_est := by
  rcases hB with ⟨hIP, _, _, hQ3, _, _⟩
  rcases hQ3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hPart, hNotAtt, hNotPerf, hImp, _⟩
  exact ⟨hPart, hNotAtt, hNotPerf, hImp,
    fun h => GradusEntis.noConfusion h, hIP.2.2.2.2⟩

/--
@provenance st_id="I-II.q3.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Essentia", "UltimusFinis", "Esse", "Conveniens", "Possibile", "ActusSecundus"]
@english_summary "Final and perfect human beatitude consists exclusively in the vision of the divine essence, which alone quiets the non-futile natural desire of the intellect to know quid est (not merely quia est), elevated ex convenientia."
-/
theorem thm_I_II_q3_a8 (M : I_II_Q01_Q03_DeBeatitudineState) (hB : RespondeoBody M) :
    M.desideriumNaturaleIntellectusNonInane ∧
    ¬ M.cognitioTantumQuiaEstQuietatIntellectum ∧
    M.visioEssentiaeDivinaeQuietatIntellectum ∧
    M.modalis.conveniens M.visioBeatificaConvenienterElevata ∧
    M.modalis.possibile M.visioBeatificaConvenienterElevata ∧
    (∀ m : ModusCognoscendiDeum,
      consistitBeatitudoPerfectaModus M m ↔ m = ModusCognoscendiDeum.visioEssentiaeDivinae) ∧
    M.ip.ip_0015_desiderium_naturae_non_inane_et_quid_est := by
  rcases hB with ⟨hIP, _, _, hQ3, _, _⟩
  rcases hQ3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotSci, _, _, _,
    hNotAng, _, hNonInane, hNotQuia, hQui, hSola, _, hConv⟩
  have hBridge := bridge_ip_0015_beatific_vision_convenientia M.ip M.modalis
    M.visioBeatificaConvenienterElevata hIP.2.2.2.2 (fun _ => hConv)
  refine ⟨hNonInane, hNotQuia, hQui, hBridge.1, hBridge.2, ?_, hIP.2.2.2.2⟩
  intro m
  cases m with
  | scientiaSpeculativa          => exact ⟨fun h => False.elim (hNotSci h), fun h => by cases h⟩
  | cognitioSubstantiaeSeparatae => exact ⟨fun h => False.elim (hNotAng h), fun h => by cases h⟩
  | visioEssentiaeDivinae        => exact ⟨fun _ => rfl, fun _ => hSola⟩

end FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine
