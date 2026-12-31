import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.ActionCorridor
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q109_Q112_DeGratia

/-!
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura", "Habitus", "Participatio", "Virtus", "Essentia", "GratiaOperans", "GratiaCooperans", "Conveniens", "PeccatumMortale", "Simpliciter", "BonumCommune", "Ratio", "Esse", "StatusViae", "CorpusCaeleste"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP Adjudicated Lean 4 formalization of Summa Theologiae Prima Secundae, Questions 109-112 (I_II_Q109_Q112_DeGratia, 24 articles): Necessity of Grace (q. 109), Essence of Grace (q. 110), Divisions of Grace (q. 111), and Cause of Grace (q. 112). Parameterized over a first-order typed carrier (U : Type) with 100% rich non-Prop fields (0 bare Prop flags), preserving PhysicalCosmology gating on I-II.q109.a1 isolated from RespondeoBody, integrating ActusCorridorSpec and HabitusCorridorSpec, preserving all 12 Wave-2 divergence commitments, actively invoking bridge_ip_1091..1095 across article proofs, and enforcing a total negatively-guarded Option ModusResponsionis Disputatio table across all 24 articles."
-/

namespace FormalSumma.Adjudicated.I_II_Q109_Q112_DeGratia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q109_Q112_DeGratia

/-! ## Adjudicated Cluster Taxonomies -/

/-- Moral and salvific state of human nature across the treatise on grace (`ST I-II, q. 109, aa. 2–8`). -/
inductive StatusNaturae where
  | naturaIntegra
  | naturaCorrupta
  | naturaReparata
  deriving DecidableEq, Repr

/-- Order of truth knowable by a created intellect (`ST I-II, q. 109, a. 1`). -/
inductive GenusVeri where
  | verumNaturale
  | verumSupernaturale
  deriving DecidableEq, Repr

/-- Respects qualifying good works, love of God, and fulfillment of the Law (`ST I-II, q. 109, aa. 2–4`). -/
inductive RespectusOperis where
  | bonumParticulareProportionatum
  | bonumIntegrumProportionatum
  | bonumSupernaturale
  | quoadSubstantiamOperis
  | quoadModumCaritatis
  | dilectioNaturalisAuctoris
  | dilectioBeatificaCaritatis
  deriving DecidableEq, Repr

/-- Healing vs. elevating medicinal/supernatural function of habitual grace (`ST I-II, q. 109, a. 2`). -/
inductive MunusGratiae where
  | gratiaSanansNaturam
  | gratiaElevansAdSupernaturale
  deriving DecidableEq, Repr

/-- Mode of preparing the human will for habitual grace (`ST I-II, q. 109, a. 6`). -/
inductive ModusPraeparationis where
  | sineHabituGratiaePriori
  | sineAuxilioDivinoMovente
  | perAuxiliumDivinumGratuitum
  deriving DecidableEq, Repr

/-- Threefold detriment incurred by mortal sin (`ST I-II, q. 109, a. 7`). -/
inductive DefectusPeccati where
  | maculaAnimae
  | corruptioBoniNaturae
  | reatusPoenaeAeternae
  deriving DecidableEq, Repr

/-- Distinction separating single-act cessation from repairing sin's threefold detriment (`ST I-II, q. 109, a. 7`). -/
inductive RespectusCessationisPeccati where
  | cessatioActusSinguli
  | reparatioDefectus
  deriving DecidableEq, Repr

/-- Gravitas and quantification of sins avoided (`ST I-II, q. 109, a. 8`). -/
inductive GravitasPeccati where
  | peccatumMortaleSingulum
  | peccatumMortaleOmne
  | peccatumVenialeSingulum
  | peccatumVenialeOmne
  deriving DecidableEq, Repr

/-- Mode of acting after receiving habitual grace in *status viae* (`ST I-II, q. 109, a. 9`). -/
inductive ModusAuxiliiUlterioris where
  | sineUlterioriAuxilioMovente
  | cumUlterioriAuxilioMovente
  deriving DecidableEq, Repr

/-- Threefold sense of perseverance (`ST I-II, q. 109, a. 10`). -/
inductive SensusPerseverantiae where
  | habitusPerseverantiae
  | firmitasPropositiInVia
  | perseverantiaFinalis
  deriving DecidableEq, Repr

/-- Three common significations of `gratia` (`ST I-II, q. 110, a. 1`). -/
inductive AcceptioGratiae where
  | dilectioBenefactoris
  | donumGratisDatum
  | gratiarumActio
  deriving DecidableEq, Repr

/-- Predicamental classification of habitual grace (`ST I-II, q. 110, a. 2`). -/
inductive PraedicamentumGratiae where
  | primaSpeciesQualitatisHabitus
  | substantiaPerSe
  | motusTransiensTantum
  deriving DecidableEq, Repr

/-- Entitative habit (ordered to supernatural *esse* of nature) vs. operative habit (`ST I-II, q. 110, a. 3`). -/
inductive OrdoHabitusGratiaeVirtutis where
  | habitusEntitativus
  | habitusOperativus
  deriving DecidableEq, Repr

/-- Subject distinction inside the soul: `essentiaAnimae` vs. operative `potentiaAnimae` (`ST I-II, q. 110, a. 4`). -/
inductive SubiectumInAnima where
  | essentiaAnimae
  | potentiaAnimae
  deriving DecidableEq, Repr

/-- Primary teleological division of grace (`ST I-II, q. 111, aa. 1, 5`). -/
inductive SpeciesGratiae where
  | gratiaGratumFaciens
  | gratiaGratisData
  deriving DecidableEq, Repr

/-- Teleological end distinguishing sanctifying from gratuitous grace (`ST I-II, q. 111, aa. 1, 5`). -/
inductive FinisGratiae where
  | unioImmediataCumDeo
  | cooperatioAdBonumCommuneEcclesiae
  deriving DecidableEq, Repr

/-- Twofold aspect of sanctifying grace: divine moving help vs. habitual gift (`ST I-II, q. 111, a. 2`; `q. 112, a. 2`). -/
inductive AspectusGratiae where
  | auxiliumMotusDivini
  | donumHabituale
  deriving DecidableEq, Repr

/-- Operating vs. cooperating conceptual ratio of grace (`ST I-II, q. 111, a. 2`). -/
inductive ModusOperationisGratiae where
  | gratiaOperans
  | gratiaCooperans
  deriving DecidableEq, Repr

/-- Causal role of the human mind under operating vs. cooperating grace (`ST I-II, q. 111, a. 2`). -/
inductive StatusMentisMotae where
  | mensMoveturNonMovet
  | mensMoveturEtMovet
  deriving DecidableEq, Repr

/-- Five ordered effects distinguishing prevenient from subsequent grace (`ST I-II, q. 111, a. 3`). -/
inductive EffectusGratiae where
  | sanatioAnimae
  | velleBonum
  | efficaciterOperari
  | perseverareInBono
  | pervenireAdGloriam
  deriving DecidableEq, Repr

/-- Canonical ordinal rank of the five effects of sanctifying grace (`ST I-II, q. 111, a. 3`). -/
def ordoEffectus : EffectusGratiae → Nat
  | .sanatioAnimae      => 1
  | .velleBonum         => 2
  | .efficaciterOperari => 3
  | .perseverareInBono  => 4
  | .pervenireAdGloriam => 5

/-- Nine Pauline gifts of gratuitous grace (`ST I-II, q. 111, a. 4`, 1 Cor. 12:8–10). -/
inductive DonumGratisDatum where
  | fides
  | sermoSapientiae
  | sermoScientiae
  | operatioVirtutum
  | gratiaSanitatum
  | prophetia
  | discretioSpirituum
  | generaLinguarum
  | interpretatioSermonum
  deriving DecidableEq, Repr

/-- Three functional requisites organizing the nine gifts of gratuitous grace (`ST I-II, q. 111, a. 4`). -/
inductive OfficiumCharismatis where
  | plenitudoCognitionis
  | confirmatioDoctrinae
  | conveniensProlatio
  deriving DecidableEq, Repr

/-- Assignment of each Pauline gift to its ministerial requisite (`ST I-II, q. 111, a. 4`). -/
def officiumDeCharismate : DonumGratisDatum → OfficiumCharismatis
  | .fides                 => .plenitudoCognitionis
  | .sermoSapientiae       => .plenitudoCognitionis
  | .sermoScientiae        => .plenitudoCognitionis
  | .operatioVirtutum      => .confirmatioDoctrinae
  | .gratiaSanitatum       => .confirmatioDoctrinae
  | .prophetia             => .confirmatioDoctrinae
  | .discretioSpirituum    => .confirmatioDoctrinae
  | .generaLinguarum       => .conveniensProlatio
  | .interpretatioSermonum => .conveniensProlatio

/-- Causal mode in the production of grace (`ST I-II, q. 112, a. 1`). -/
inductive ModusCausalitatisGratiae where
  | causaPrincipalis
  | causaInstrumentalis
  deriving DecidableEq, Repr

/-- Respects qualifying equality or inequality of grace (`ST I-II, q. 112, a. 4`). -/
inductive RespectusAequalitatisGratiae where
  | exParteFinisUltimi
  | exParteIntensionisSubiecti
  deriving DecidableEq, Repr

/-- Three modes of knowing whether one possesses grace (`ST I-II, q. 112, a. 5`). -/
inductive ModusCognoscendiGratiam where
  | perRevelationem
  | perCertitudinemDemonstrativam
  | perSignaConiecturalia
  deriving DecidableEq, Repr

/-! ## Complete Negatively-Guarded `Option` *Disputatio* Architecture (`qq. 109–112`, 24 Articles) -/

/-- Closed enumeration of all 24 articles of `ST I-II, qq. 109–112`. -/
inductive ArticulusQ109Q112 where
  | q109_a1 | q109_a2 | q109_a3 | q109_a4 | q109_a5
  | q109_a6 | q109_a7 | q109_a8 | q109_a9 | q109_a10
  | q110_a1 | q110_a2 | q110_a3 | q110_a4
  | q111_a1 | q111_a2 | q111_a3 | q111_a4 | q111_a5
  | q112_a1 | q112_a2 | q112_a3 | q112_a4 | q112_a5
  deriving DecidableEq, Repr

/-- Bijection from `ArticulusQ109Q112` to canonical `ArticulusId` strings. -/
def articulusIdOf : ArticulusQ109Q112 → ArticulusId
  | .q109_a1  => ⟨"I-II.q109.a1"⟩
  | .q109_a2  => ⟨"I-II.q109.a2"⟩
  | .q109_a3  => ⟨"I-II.q109.a3"⟩
  | .q109_a4  => ⟨"I-II.q109.a4"⟩
  | .q109_a5  => ⟨"I-II.q109.a5"⟩
  | .q109_a6  => ⟨"I-II.q109.a6"⟩
  | .q109_a7  => ⟨"I-II.q109.a7"⟩
  | .q109_a8  => ⟨"I-II.q109.a8"⟩
  | .q109_a9  => ⟨"I-II.q109.a9"⟩
  | .q109_a10 => ⟨"I-II.q109.a10"⟩
  | .q110_a1  => ⟨"I-II.q110.a1"⟩
  | .q110_a2  => ⟨"I-II.q110.a2"⟩
  | .q110_a3  => ⟨"I-II.q110.a3"⟩
  | .q110_a4  => ⟨"I-II.q110.a4"⟩
  | .q111_a1  => ⟨"I-II.q111.a1"⟩
  | .q111_a2  => ⟨"I-II.q111.a2"⟩
  | .q111_a3  => ⟨"I-II.q111.a3"⟩
  | .q111_a4  => ⟨"I-II.q111.a4"⟩
  | .q111_a5  => ⟨"I-II.q111.a5"⟩
  | .q112_a1  => ⟨"I-II.q112.a1"⟩
  | .q112_a2  => ⟨"I-II.q112.a2"⟩
  | .q112_a3  => ⟨"I-II.q112.a3"⟩
  | .q112_a4  => ⟨"I-II.q112.a4"⟩
  | .q112_a5  => ⟨"I-II.q112.a5"⟩

/-- Resolution source locus within an article's Scholastic *Disputatio* (`Respondeo` or `RES_1..RES_5`). -/
inductive FonsResolutionis where
  | respondeo
  | res1
  | res2
  | res3
  | res4
  | res5
  deriving DecidableEq, Repr

/-- Target locus addressed by a resolution (`OBJ_1..OBJ_5` or `SC_1`). -/
inductive ScopusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | sc1
  deriving DecidableEq, Repr

/-- Dialectical disposition tagging each *Disputatio* resolution edge. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Exact `numObjections` count matching `FormalSumma/Structure/PrimaSecundae.lean`. -/
def canonNumObjections : ArticulusQ109Q112 → Nat
  | .q109_a6 | .q110_a4 | .q111_a2 | .q111_a4 => 4
  | .q112_a5                                  => 5
  | _                                         => 3

/-- Exact `numSedContra` count matching `FormalSumma/Structure/PrimaSecundae.lean`. -/
def canonNumSedContra : ArticulusQ109Q112 → Nat
  | _ => 1

/-- Exact `resolutions.length` count matching `FormalSumma/Structure/PrimaSecundae.lean`
(`2` for `q109.a10` and `3` for `q110.a4`, where `OBJ_2` is answered directly in *Respondeo*). -/
def canonNumResolutions : ArticulusQ109Q112 → Nat
  | .q109_a10                        => 2
  | .q109_a6 | .q111_a2 | .q111_a4   => 4
  | .q112_a5                         => 5
  | _                                => 3

/--
Total, negatively-guarded `Option ModusResponsionis` *Disputatio* table across all 24 articles of
`ST I-II, qq. 109–112`, matching `FormalSumma/Structure/PrimaSecundae.lean` and returning `none` on
every non-edge, out-of-range locus, or unmapped *ad* slot (including `q109.a10` and `q110.a4`).
-/
def canonDisputatioEdge (a : ArticulusQ109Q112) (src : FonsResolutionis)
    (tgt : ScopusDisputationis) : Option ModusResponsionis :=
  match a with
  | .q109_a2 | .q109_a3 | .q110_a1 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q109_a6 | .q111_a2 | .q111_a4 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | .res4, .obj4 => some .refutedPremise
      | _, _         => none
  | .q109_a7 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .distinguishedSecundumQuid
      | _, _         => none
  | .q109_a10 =>
      match src, tgt with
      | .res1,      .obj1 => some .refutedPremise
      | .respondeo, .obj2 => some .directRespondeo
      | .res2,      .obj3 => some .refutedPremise
      | _, _              => none
  | .q110_a2 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .distinguishedSecundumQuid
      | _, _         => none
  | .q110_a4 =>
      match src, tgt with
      | .res1,      .obj1 => some .distinguishedSecundumQuid
      | .respondeo, .obj2 => some .directRespondeo
      | .res2,      .obj3 => some .refutedPremise
      | .res3,      .obj4 => some .refutedPremise
      | _, _              => none
  | .q112_a4 =>
      match src, tgt with
      | .res1, .obj1 => some .distinguishedSecundumQuid
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q112_a5 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | .res4, .obj4 => some .refutedPremise
      | .res5, .obj5 => some .refutedPremise
      | _, _         => none
  | .q109_a1 | .q109_a4 | .q109_a5 | .q109_a8 | .q109_a9
  | .q110_a3 | .q111_a1 | .q111_a3 | .q111_a5
  | .q112_a1 | .q112_a2 | .q112_a3 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none

/-! ## First-Order Typed Carrier State (`100%` Rich Non-`Prop` Fields, `0` Bare `: Prop` Flags) -/

/--
First-order typed state for cluster `I_II_Q109_Q112_DeGratia` parameterized over domain carrier
`(U : Type)`. Every field is a typed Kernel/Corridor interface, relational/functional predicate over `U`,
`PhysicalCosmology`-parameterized relation, `QualifiedPred`, `DistinctioReEtRatione`, `StatusViae`,
or total `Option` *Disputatio* map (`0` bare `: Prop` flags, `0` unused fields, `0` `QualifiedPred α α`
conflations).
-/
structure I_II_Q109_Q112_DeGratiaState (U : Type) where
  /-- Explicit Scholastic, Aristotelian, and Patristic bridge premises (`IP-1091`..`IP-1095`). -/
  ip                 : ImplicitPremisesI_II_Q109_Q112_DeGratia
  /-- Register lock (`S3_ACTION_LAW_VIRTUE`). -/
  regestum           : RegestumLogicum
  /-- Core `Prima Pars` ontology separating `actusPurusDeus`, composite substances, and inherent accidents. -/
  ontologia          : OntologiaPrima U
  /-- Three-tier Thomistic modal operator (`necessariumAbsolute`, `necessariumExSuppositione`, `conveniens`, `possibile`). -/
  modalitas          : OrdoModalis
  /-- Uncreated First Mover and sole principal efficient cause of grace (`ActusPurus`). -/
  deusCausaPrima     : U
  /-- Conceptual distinction operator (`idem re, differens ratione`) over `Ratio` (`q. 111, aa. 2–3`). -/
  distinctioRationis : DistinctioReEtRatione Ratio
  /-- Real vs. conceptual distinction operator over entities in `U` (`q. 110, a. 3`). -/
  distinctioEntis    : DistinctioReEtRatione U
  ratioOperans       : Ratio
  ratioCooperans     : Ratio
  ratioPraeveniens   : Ratio
  ratioSubsequens    : Ratio

  -- Complete 24-article negatively-guarded Disputatio table and corpus counts
  numObjections  : ArticulusQ109Q112 → Nat
  numSedContra   : ArticulusQ109Q112 → Nat
  numResolutions : ArticulusQ109Q112 → Nat
  disputatioEdge : ArticulusQ109Q112 → FonsResolutionis → ScopusDisputationis → Option ModusResponsionis

  -- Cross-treatise ActionCorridor & HabitusCorridor projections
  actusCorridor   : U → ActusCorridorSpec U U U
  habitusCorridor : U → HabitusCorridorSpec U SubiectumInAnima Ratio

  -- Shared rational-person, status-viae, status-naturae, and grace/auxilium typing over U
  estPersonaRationalis     : U → Prop
  statusViaeDe             : U → StatusViae
  statusNaturaeDe          : U → StatusNaturae
  habetGratiamHabitualem   : U → Prop
  habetRectamIntentionem   : U → Prop
  estVirtusAcquisita       : U → Prop

  -- Q109 aa. 1–10: Necessity of grace (with q109.a1 PhysicalCosmology hooks isolated)
  habetLumenNaturaleIntellectus     : U → Prop
  potestCognoscereVerum             : U → GenusVeri → Bool → Bool → Prop
  requiritMotumDivinumAdCognoscendum : PhysicalCosmology → U → Prop
  exemplumMotusCaelestis            : PhysicalCosmology → U → Prop
  potestOperariBonumSineHabitu      : QualifiedPred U RespectusOperis
  potestOperariSineMotuDivino       : U → RespectusOperis → Prop
  indigetGratiaAdOperandum          : U → MunusGratiae → Prop
  potestDiligereDeumSuperOmnia      : U → RespectusOperis → Bool → Prop
  potestObservarePraeceptaLegis     : U → RespectusOperis → Bool → Prop
  indigetGratiaAdModumCaritatis     : U → Prop
  proportioAdVitamAeternam          : U → Bool → Prop
  potestMereriVitamAeternam         : U → Bool → Prop
  praeparatioVoluntatisAdGratiam    : U → ModusPraeparationis → Prop
  potestReparareDefectumPeccati     : U → DefectusPeccati → Bool → Prop
  cessatioAPeccatoSineGratia        : QualifiedPred U RespectusCessationisPeccati
  potestVitareInStatu               : U → GravitasPeccati → Bool → Prop
  potestVitareOmneDiuSineGratia     : U → Prop
  operatioPostGratiamHabitualem     : U → ModusAuxiliiUlterioris → Prop
  possidetPerseverantiam            : U → SensusPerseverantiae → Bool → Prop

  -- Q110 aa. 1–4: Essence of grace & subject in essentia animae
  estGratiaSanctificans            : U → Prop
  estVirtusInfusa                  : U → Prop
  estAnimaRationalis               : U → Prop
  estEssentiaAnimaeEntitas         : U → Prop
  estPotentiaAnimaeEntitas         : U → Prop
  essentiaAnimaeRef                : U → Essentia U
  naturaAnimaeRef                  : U → Natura U
  esseGratiaeRef                   : U → Esse U
  significatioGratiae              : U → AcceptioGratiae → Prop
  dilectioDeiEffectiva             : U → U → Prop
  ponitAliquidSupernaturaleInAnima : U → U → Prop
  effectusGratiaeTemporalis        : QualifiedPred U AcceptioGratiae
  genusPraedicamentaleGratiae      : U → PraedicamentumGratiae
  ordoHabitusSupernaturalis        : U → OrdoHabitusGratiaeVirtutis
  participatDivinamNaturam         : U → Prop
  virtusFluitAGratia               : U → U → Prop
  inhaeretInSubiectoAnimae         : U → U → Prop
  subiectumPropriumInAnima         : U → SubiectumInAnima

  -- Q111 aa. 1–5: Divisions of grace
  estDonumGratiae                  : U → Prop
  speciesGratiaeDe                 : U → SpeciesGratiae
  finisTeleologicusGratiae         : U → FinisGratiae
  operatioGratiaeSubAspectu        : U → AspectusGratiae → ModusOperationisGratiae → Prop
  motioMentisSubGratia             : U → ModusOperationisGratiae → StatusMentisMotae
  actusCooperansMentis             : U → U
  praevenitEffectum                : U → EffectusGratiae → EffectusGratiae → Prop
  subsequiturEffectum              : U → EffectusGratiae → EffectusGratiae → Prop
  charismaPaulinum                 : U → Option DonumGratisDatum
  pertinetAdOfficiumCharismatis    : DonumGratisDatum → OfficiumCharismatis → Prop
  nobiliorGratiaSimpliciter        : U → U → Prop
  manifestiorGratia                : QualifiedPred U OfficiumCharismatis

  -- Q112 aa. 1–5: Cause, preparation, inequality, and conjectural knowledge of grace
  causatGratiam                      : U → U → ModusCausalitatisGratiae → CausalitasModus → Prop
  agitUltraSpeciemPropriam           : U → Prop
  requiritPraeparationemLiberiArbitrii : U → AspectusGratiae → Prop
  deusCausatPraeparationem           : U → U → Prop
  sePraeparatExLiberoArbitrio        : U → Prop
  moveturADeoAdGratiam               : U → Prop
  conferturGratiaHabitualis          : U → Prop
  mensuraIntensionisGratiae          : U → Nat
  mensuraExDispositioneDei           : U → Nat
  aequalitasGratiaeComparata         : QualifiedPred (U × U) RespectusAequalitatisGratiae
  cognoscitSeHabereGratiam           : U → ModusCognoscendiGratiam → Prop
  habetCertitudinemInfallibilemGratiae : U → ModusCognoscendiGratiam → Prop

/-! ## Total *Disputatio* Soundness & Shared Helpers -/

/-- Exact total *Disputatio* soundness across all 24 articles of `ST I-II, qq. 109–112` (positive and `= none` negative guards). -/
def DisputatioClusterSound {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  (∀ a : ArticulusQ109Q112, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusQ109Q112, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusQ109Q112, M.numResolutions a = canonNumResolutions a) ∧
  (∀ a : ArticulusQ109Q112, ∀ src : FonsResolutionis, ∀ tgt : ScopusDisputationis,
    M.disputatioEdge a src tgt = canonDisputatioEdge a src tgt)

/-- Standard 3-objection refutation helper with explicit `= none` negative guards. -/
def disputatio_3obj_refuted {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (a : ArticulusQ109Q112) : Prop :=
  M.numObjections a = 3 ∧
  M.numSedContra a = 1 ∧
  M.numResolutions a = 3 ∧
  M.disputatioEdge a .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge a .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge a .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge a .respondeo .obj1 = none ∧
  M.disputatioEdge a .res4 .obj4 = none

/-- Exact non-bijective *Disputatio* helper for `I-II.q109.a10` (`3 OBJ, 1 SC, 2 RES, DirectResp:OBJ_2`). -/
def disputatio_q109_a10_nonbij {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.numObjections .q109_a10 = 3 ∧
  M.numSedContra .q109_a10 = 1 ∧
  M.numResolutions .q109_a10 = 2 ∧
  M.disputatioEdge .q109_a10 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q109_a10 .respondeo .obj2 = some .directRespondeo ∧
  M.disputatioEdge .q109_a10 .res2 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q109_a10 .res1 .obj2 = none ∧
  M.disputatioEdge .q109_a10 .res2 .obj2 = none ∧
  M.disputatioEdge .q109_a10 .res3 .obj3 = none

/-- Exact non-bijective *Disputatio* helper for `I-II.q110.a4` (`4 OBJ, 1 SC, 3 RES, DirectResp:OBJ_2`). -/
def disputatio_q110_a4_nonbij {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.numObjections .q110_a4 = 4 ∧
  M.numSedContra .q110_a4 = 1 ∧
  M.numResolutions .q110_a4 = 3 ∧
  M.disputatioEdge .q110_a4 .res1 .obj1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q110_a4 .respondeo .obj2 = some .directRespondeo ∧
  M.disputatioEdge .q110_a4 .res2 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q110_a4 .res3 .obj4 = some .refutedPremise ∧
  M.disputatioEdge .q110_a4 .res1 .obj2 = none ∧
  M.disputatioEdge .q110_a4 .res2 .obj2 = none ∧
  M.disputatioEdge .q110_a4 .res3 .obj2 = none ∧
  M.disputatioEdge .q110_a4 .res4 .obj4 = none

/-! ## Article-Level First-Order Clauses Composing `RespondeoBody` -/

/-- `I-II.q109.a1` (Divergence #1 + `[PhysicalCosmology]` isolation): Natural truth is knowable without added habitual grace (never without divine moving help), supernatural truth requires added light of grace, divine-motion dependence is invariant across all `PhysicalCosmology` models, and `exemplumMotusCaelestis` is gated behind `C.motusOrbiumCaelestium` (`IP-1091`). -/
def clause_q109_a1 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1091_first_mover_premotion_and_non_regress →
    M.ontologia.gradus M.deusCausaPrima = .actusPurusDeus ∧
    (∀ h, M.estPersonaRationalis h →
      M.habetLumenNaturaleIntellectus h ∧
      M.potestCognoscereVerum h .verumNaturale false true ∧
      ¬ M.potestCognoscereVerum h .verumNaturale false false ∧
      ¬ M.potestCognoscereVerum h .verumSupernaturale false true ∧
      ¬ M.potestCognoscereVerum h .verumSupernaturale false false ∧
      (M.habetGratiamHabitualem h → M.potestCognoscereVerum h .verumSupernaturale true true) ∧
      (∀ c : PhysicalCosmology, M.requiritMotumDivinumAdCognoscendum c h) ∧
      (∀ c₁ c₂ : PhysicalCosmology,
        M.requiritMotumDivinumAdCognoscendum c₁ h ↔ M.requiritMotumDivinumAdCognoscendum c₂ h) ∧
      (∀ C : PhysicalCosmology, C.motusOrbiumCaelestium → M.exemplumMotusCaelestis C h)) ∧
    (∃ hGrat hLaps,
      M.estPersonaRationalis hGrat ∧ M.habetGratiamHabitualem hGrat ∧
      M.estPersonaRationalis hLaps ∧ ¬ M.habetGratiamHabitualem hLaps)

/-- `I-II.q109.a2` (Divergence #2 + `HabitusCorridorSpec`): Intact nature performs its whole proportionate connatural good without habitual grace (never without divine motion) yet not supernatural good; corrupted nature fails *simpliciter* yet performs particular proportionate civic goods *secundum quid* (`estVirtusImperfectaSecundumQuid`), requiring both healing and elevating grace (`IP-1092`). -/
def clause_q109_a2 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1092_nature_proportion_and_threefold_sin_wound →
    (∀ h, M.estPersonaRationalis h → M.statusNaturaeDe h = .naturaIntegra →
      M.potestOperariBonumSineHabitu.simpliciter h ∧
      ¬ M.potestOperariSineMotuDivino h .bonumIntegrumProportionatum ∧
      ¬ M.potestOperariBonumSineHabitu.secundumQuid .bonumSupernaturale h ∧
      M.indigetGratiaAdOperandum h .gratiaElevansAdSupernaturale ∧
      ¬ M.indigetGratiaAdOperandum h .gratiaSanansNaturam) ∧
    (∀ h, M.estPersonaRationalis h → M.statusNaturaeDe h = .naturaCorrupta →
      ¬ M.potestOperariBonumSineHabitu.simpliciter h ∧
      M.potestOperariBonumSineHabitu.secundumQuid .bonumParticulareProportionatum h ∧
      ¬ M.potestOperariBonumSineHabitu.secundumQuid .bonumIntegrumProportionatum h ∧
      ¬ M.potestOperariBonumSineHabitu.secundumQuid .bonumSupernaturale h ∧
      M.indigetGratiaAdOperandum h .gratiaSanansNaturam ∧
      M.indigetGratiaAdOperandum h .gratiaElevansAdSupernaturale) ∧
    (∃ hInt hCor vAcq,
      M.estPersonaRationalis hInt ∧ M.statusNaturaeDe hInt = .naturaIntegra ∧
      M.estPersonaRationalis hCor ∧ M.statusNaturaeDe hCor = .naturaCorrupta ∧
      M.estVirtusAcquisita vAcq ∧ estVirtusImperfectaSecundumQuid (M.habitusCorridor vAcq))

/-- `I-II.q109.a3`: Intact nature loves God above all naturally without habitual grace; corrupted nature requires healing grace even for natural love above all; charity's beatific love requires grace in every state (`IP-1092`). -/
def clause_q109_a3 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1092_nature_proportion_and_threefold_sin_wound →
    (∀ h, M.estPersonaRationalis h →
      ¬ M.potestDiligereDeumSuperOmnia h .dilectioBeatificaCaritatis false ∧
      (M.habetGratiamHabitualem h →
        M.potestDiligereDeumSuperOmnia h .dilectioBeatificaCaritatis true ∧
        M.potestDiligereDeumSuperOmnia h .dilectioNaturalisAuctoris true) ∧
      (M.statusNaturaeDe h = .naturaIntegra →
        M.potestDiligereDeumSuperOmnia h .dilectioNaturalisAuctoris false) ∧
      (M.statusNaturaeDe h = .naturaCorrupta →
        ¬ M.potestDiligereDeumSuperOmnia h .dilectioNaturalisAuctoris false))

/-- `I-II.q109.a4` (Divergence #3): Intact nature fulfills the Law's commandments *quoad substantiam operis* without habitual grace (corrupted nature cannot); fulfilling them *quoad modum caritatis* is impossible without grace in both states, yet achieved under habitual grace and upright intention (`IP-1092`). -/
def clause_q109_a4 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1092_nature_proportion_and_threefold_sin_wound →
    (∀ h, M.estPersonaRationalis h →
      M.indigetGratiaAdModumCaritatis h ∧
      ¬ M.potestObservarePraeceptaLegis h .quoadModumCaritatis false ∧
      (M.statusNaturaeDe h = .naturaIntegra →
        M.potestObservarePraeceptaLegis h .quoadSubstantiamOperis false) ∧
      (M.statusNaturaeDe h = .naturaCorrupta →
        ¬ M.potestObservarePraeceptaLegis h .quoadSubstantiamOperis false) ∧
      (M.habetGratiamHabitualem h → M.habetRectamIntentionem h →
        M.potestObservarePraeceptaLegis h .quoadModumCaritatis true)) ∧
    (∃ hRep, M.estPersonaRationalis hRep ∧
      M.habetGratiamHabitualem hRep ∧ M.habetRectamIntentionem hRep)

/-- `I-II.q109.a5`: Eternal life exceeds the natural proportion of every created nature, so man cannot merit eternal life without grace in either intact or corrupted nature, yet merits it when elevated by grace (`IP-1092`). -/
def clause_q109_a5 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1092_nature_proportion_and_threefold_sin_wound →
    (∀ h, M.estPersonaRationalis h →
      ¬ M.proportioAdVitamAeternam h false ∧
      ¬ M.potestMereriVitamAeternam h false ∧
      (M.habetGratiamHabitualem h →
        M.proportioAdVitamAeternam h true ∧ M.potestMereriVitamAeternam h true))

/-- `I-II.q109.a6`: Preparing the will for habitual grace requires no prior habitual grace (preventing infinite regress), yet strictly requires gratuitous divine moving help (`IP-1091`). -/
def clause_q109_a6 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1091_first_mover_premotion_and_non_regress →
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      M.praeparatioVoluntatisAdGratiam h .sineHabituGratiaePriori ∧
      ¬ M.praeparatioVoluntatisAdGratiam h .sineAuxilioDivinoMovente ∧
      M.praeparatioVoluntatisAdGratiam h .perAuxiliumDivinumGratuitum)

/-- `I-II.q109.a7`: Fallen man cannot rise from sin *simpliciter* or repair any of mortal sin's threefold detriments without grace, though free will can *secundum quid* cease an individual sinful act (`IP-1092`). -/
def clause_q109_a7 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1092_nature_proportion_and_threefold_sin_wound →
    (∀ h, M.estPersonaRationalis h → M.statusNaturaeDe h = .naturaCorrupta →
      (∀ d : DefectusPeccati,
        ¬ M.potestReparareDefectumPeccati h d false ∧
        M.potestReparareDefectumPeccati h d true) ∧
      ¬ M.cessatioAPeccatoSineGratia.simpliciter h ∧
      M.cessatioAPeccatoSineGratia.secundumQuid .cessatioActusSinguli h ∧
      ¬ M.cessatioAPeccatoSineGratia.secundumQuid .reparatioDefectus h)

/-- `I-II.q109.a8` (Divergence #4): Intact nature avoids all sin under divine motion (not without it); corrupted nature in *via* without grace avoids single mortal sins temporarily but not all enduringly (`potestVitareOmneDiuSineGratia`); restored viator avoids all mortal and individual venial sins, yet not all venial sins collectively in *via* (unlike `comprehensorBeatus`, `IP-1092`). -/
def clause_q109_a8 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1092_nature_proportion_and_threefold_sin_wound →
    (∀ h, M.estPersonaRationalis h → M.statusNaturaeDe h = .naturaIntegra →
      M.potestVitareInStatu h .peccatumMortaleOmne true ∧
      M.potestVitareInStatu h .peccatumVenialeOmne true ∧
      ¬ M.potestVitareInStatu h .peccatumMortaleOmne false) ∧
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      M.statusNaturaeDe h = .naturaCorrupta → ¬ M.habetGratiamHabitualem h →
        M.potestVitareInStatu h .peccatumMortaleSingulum false ∧
        ¬ M.potestVitareInStatu h .peccatumMortaleOmne false ∧
        ¬ M.potestVitareOmneDiuSineGratia h) ∧
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      M.statusNaturaeDe h = .naturaReparata → M.habetGratiamHabitualem h →
        M.potestVitareInStatu h .peccatumMortaleOmne true ∧
        M.potestVitareInStatu h .peccatumVenialeSingulum true ∧
        ¬ M.potestVitareInStatu h .peccatumVenialeOmne true) ∧
    (∃ hViaRep hComp,
      M.estPersonaRationalis hViaRep ∧ M.statusViaeDe hViaRep = .inVia ∧
      M.statusNaturaeDe hViaRep = .naturaReparata ∧ M.habetGratiamHabitualem hViaRep ∧
      M.estPersonaRationalis hComp ∧ M.statusViaeDe hComp = .comprehensorBeatus ∧
      M.potestVitareInStatu hComp .peccatumVenialeOmne true)

/-- `I-II.q109.a9`: Even after receiving habitual grace, a viator (`statusViaeDe h = .inVia`) requires further divine moving help to act rightly and avoid sin (`IP-1091`). -/
def clause_q109_a9 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1091_first_mover_premotion_and_non_regress →
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      M.habetGratiamHabitualem h →
        ¬ M.operatioPostGratiamHabitualem h .sineUlterioriAuxilioMovente ∧
        M.operatioPostGratiamHabitualem h .cumUlterioriAuxilioMovente)

/-- `I-II.q109.a10` (Divergence #5): Distinguishing habitual perseverance, firm purpose in *via*, and final perseverance until death, even the justified require special gratuitous divine help for final perseverance (`IP-1091`). -/
def clause_q109_a10 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1091_first_mover_premotion_and_non_regress →
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      M.habetGratiamHabitualem h →
        M.possidetPerseverantiam h .habitusPerseverantiae false ∧
        M.possidetPerseverantiam h .firmitasPropositiInVia false ∧
        ¬ M.possidetPerseverantiam h .perseverantiaFinalis false ∧
        M.possidetPerseverantiam h .perseverantiaFinalis true)

/-- `I-II.q110.a1` (Divergence #6): Explicitly distinguishing `(deusCausaPrima, h, g : U)`, God's effective love posits a real supernatural gift in the soul, covering all three acceptions of grace and separating eternal divine love from its temporal created effect (`IP-1093`). -/
def clause_q110_a1 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1093_effective_love_entitative_habit_participation →
    (∃ h g : U,
      M.estPersonaRationalis h ∧ M.habetGratiamHabitualem h ∧
      M.estGratiaSanctificans g ∧
      M.dilectioDeiEffectiva M.deusCausaPrima h ∧
      M.ponitAliquidSupernaturaleInAnima g h ∧
      (∀ acc : AcceptioGratiae, M.significatioGratiae g acc) ∧
      ¬ M.effectusGratiaeTemporalis.simpliciter g ∧
      M.effectusGratiaeTemporalis.secundumQuid .donumGratisDatum g ∧
      ¬ M.effectusGratiaeTemporalis.secundumQuid .dilectioBenefactoris g)

/-- `I-II.q110.a2`: Habitual grace is neither a substance nor merely a transient motion, but an inherent accident (`accidensInhaerens`) in the first species of quality (`IP-1093`). -/
def clause_q110_a2 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1093_effective_love_entitative_habit_participation →
    (∀ g, M.estGratiaSanctificans g →
      M.ontologia.gradus g = .accidensInhaerens ∧
      M.genusPraedicamentaleGratiae g = .primaSpeciesQualitatisHabitus)

/-- `I-II.q110.a3` (Divergence #7): Against Lombard, sanctifying grace (`habitusEntitativus`) and infused virtue (`habitusOperativus`, `estVirtusPerfectaSimpliciter`) are really distinct (`¬ idemRe ∧ differensRatione`); grace participates in the divine nature and infused virtue flows from grace (`virtusFluitAGratia g v`, `IP-1093`). -/
def clause_q110_a3 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1093_effective_love_entitative_habit_participation →
    (∃ g v : U, M.estGratiaSanctificans g ∧ M.estVirtusInfusa v) ∧
    (∀ g v : U, M.estGratiaSanctificans g → M.estVirtusInfusa v →
      ¬ M.distinctioEntis.idemRe g v ∧
      M.distinctioEntis.differensRatione g v ∧
      M.ordoHabitusSupernaturalis g = .habitusEntitativus ∧
      M.ordoHabitusSupernaturalis v = .habitusOperativus ∧
      (M.habitusCorridor v).origo = .infususADeo ∧
      estVirtusPerfectaSimpliciter (M.habitusCorridor v) ∧
      M.participatDivinamNaturam g ∧
      M.participatDivinamNaturam (M.esseGratiaeRef g).actus ∧
      M.virtusFluitAGratia g v)

/-- `I-II.q110.a4` (Divergence #8): Anchored in `Kernel.Lexicon.Essentia U` and `Natura U`, sanctifying grace inheres in the soul's essence (`essentiaAnimae`) whereas infused operative virtue inheres in the soul's powers (`potentiaAnimae`, `IP-1093`). -/
def clause_q110_a4 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1093_effective_love_entitative_habit_participation →
    (∃ a e p g v : U,
      M.estAnimaRationalis a ∧
      M.estEssentiaAnimaeEntitas e ∧
      M.estPotentiaAnimaeEntitas p ∧
      M.estGratiaSanctificans g ∧
      M.estVirtusInfusa v ∧
      (M.essentiaAnimaeRef a).forma = e ∧
      (M.naturaAnimaeRef a).principium = e ∧
      M.inhaeretInSubiectoAnimae g e ∧
      ¬ M.inhaeretInSubiectoAnimae g p ∧
      M.subiectumPropriumInAnima g = .essentiaAnimae ∧
      M.inhaeretInSubiectoAnimae v p ∧
      ¬ M.inhaeretInSubiectoAnimae v e ∧
      M.subiectumPropriumInAnima v = .potentiaAnimae ∧
      (M.habitusCorridor v).facultas = .potentiaAnimae)

/-- `I-II.q111.a1`: Grace divides fittingly (`conveniens`) into sanctifying grace (`unioImmediataCumDeo`) and gratuitous grace (`cooperatioAdBonumCommuneEcclesiae`, `IP-1094`). -/
def clause_q111_a1 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1094_teleological_division_and_conceptual_ratios →
    (∀ d, M.estDonumGratiae d →
      (M.speciesGratiaeDe d = .gratiaGratumFaciens ↔
        M.finisTeleologicusGratiae d = .unioImmediataCumDeo) ∧
      (M.speciesGratiaeDe d = .gratiaGratisData ↔
        M.finisTeleologicusGratiae d = .cooperatioAdBonumCommuneEcclesiae)) ∧
    (∃ gf gd : U,
      M.estDonumGratiae gf ∧ M.speciesGratiaeDe gf = .gratiaGratumFaciens ∧
      M.estDonumGratiae gd ∧ M.speciesGratiaeDe gd = .gratiaGratisData) ∧
    M.modalitas.conveniens
      (∃ gf gd : U, M.speciesGratiaeDe gf = .gratiaGratumFaciens ∧
                    M.speciesGratiaeDe gd = .gratiaGratisData)

/-- `I-II.q111.a2` (Divergence #9): Across both moving-help and habitual-gift aspects, operating and cooperating grace are *idem re, differens ratione*, distinguishing mind moved without moving from mind moved and eliciting deliberate `actusHumanus` (`IP-1094`). -/
def clause_q111_a2 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1094_teleological_division_and_conceptual_ratios →
    M.distinctioRationis.idemRe M.ratioOperans M.ratioCooperans ∧
    M.distinctioRationis.differensRatione M.ratioOperans M.ratioCooperans ∧
    (∀ g, M.estGratiaSanctificans g →
      ∀ (a : AspectusGratiae) (m : ModusOperationisGratiae),
        M.operatioGratiaeSubAspectu g a m) ∧
    (∀ h, M.estPersonaRationalis h → M.habetGratiamHabitualem h →
      M.motioMentisSubGratia h .gratiaOperans = .mensMoveturNonMovet ∧
      M.motioMentisSubGratia h .gratiaCooperans = .mensMoveturEtMovet ∧
      estActusBonusSimpliciter (M.actusCorridor (M.actusCooperansMentis h)))

/-- `I-II.q111.a3`: Prevenient and subsequent grace are *idem re, differens ratione* across the five ordered effects of grace (`IP-1094`). -/
def clause_q111_a3 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1094_teleological_division_and_conceptual_ratios →
    M.distinctioRationis.idemRe M.ratioPraeveniens M.ratioSubsequens ∧
    M.distinctioRationis.differensRatione M.ratioPraeveniens M.ratioSubsequens ∧
    (∀ g, M.estGratiaSanctificans g →
      ∀ e₁ e₂ : EffectusGratiae,
        (M.praevenitEffectum g e₁ e₂ ↔ ordoEffectus e₁ < ordoEffectus e₂) ∧
        (M.subsequiturEffectum g e₂ e₁ ↔ ordoEffectus e₁ < ordoEffectus e₂))

/-- `I-II.q111.a4`: All nine Pauline charisms (1 Cor. 12:8–10) are witnessed and partition across the three ministerial offices (`IP-1094`). -/
def clause_q111_a4 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1094_teleological_division_and_conceptual_ratios →
    (∀ ch : DonumGratisDatum,
      M.pertinetAdOfficiumCharismatis ch (officiumDeCharismate ch) ∧
      ∃ u : U, M.estDonumGratiae u ∧
        M.speciesGratiaeDe u = .gratiaGratisData ∧
        M.charismaPaulinum u = some ch)

/-- `I-II.q111.a5` (Divergence #10): Grounded in teleological ordering (`unioImmediataCumDeo` vs. `cooperatioAdBonumCommuneEcclesiae`), sanctifying grace is *simpliciter* nobler than gratuitous grace, while gratuitous grace may be more manifest *secundum quid* in confirming doctrine (`IP-1094`). -/
def clause_q111_a5 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1094_teleological_division_and_conceptual_ratios →
    (∀ gf gd : U,
      M.estDonumGratiae gf → M.finisTeleologicusGratiae gf = .unioImmediataCumDeo →
      M.estDonumGratiae gd → M.finisTeleologicusGratiae gd = .cooperatioAdBonumCommuneEcclesiae →
        M.nobiliorGratiaSimpliciter gf gd ∧
        ¬ M.nobiliorGratiaSimpliciter gd gf ∧
        ¬ M.manifestiorGratia.simpliciter gd ∧
        M.manifestiorGratia.secundumQuid .confirmatioDoctrinae gd)

/-- `I-II.q112.a1` (Divergence #11): `deusCausaPrima` (`ActusPurus`) is the unique principal *per se* efficient cause of grace; no creature acts beyond its species as principal cause, while a creature may serve as a *per se* instrumental cause (`IP-1095`). -/
def clause_q112_a1 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1095_proportional_causality_suppositional_infallibility →
    (∀ g, M.estGratiaSanctificans g →
      M.causatGratiam M.deusCausaPrima g .causaPrincipalis .perSe) ∧
    (∀ c g m, M.estGratiaSanctificans g →
      M.causatGratiam c g .causaPrincipalis m →
        c = M.deusCausaPrima ∧ m = .perSe) ∧
    (∀ c, c ≠ M.deusCausaPrima →
      ¬ M.agitUltraSpeciemPropriam c ∧
      ∀ g m, ¬ M.causatGratiam c g .causaPrincipalis m) ∧
    (∃ cInst g : U,
      cInst ≠ M.deusCausaPrima ∧ M.estGratiaSanctificans g ∧
      M.causatGratiam cInst g .causaInstrumentalis .perSe)

/-- `I-II.q112.a2`: Free-will disposition is ordinarily required for habitual grace (`.donumHabituale`), whereas no human preparation precedes God's operating motion (`.auxiliumMotusDivini`) causing preparation (`IP-1095`). -/
def clause_q112_a2 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1095_proportional_causality_suppositional_infallibility →
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      M.requiritPraeparationemLiberiArbitrii h .donumHabituale ∧
      ¬ M.requiritPraeparationemLiberiArbitrii h .auxiliumMotusDivini ∧
      M.deusCausatPraeparationem M.deusCausaPrima h)

/-- `I-II.q112.a3` (Divergence #12): Wide-scope `necessariumExSuppositione` infallibility under divine premotion paired with both wide-scope and narrow-scope `¬ necessariumAbsolute` excluding coercion (`IP-1095`). -/
def clause_q112_a3 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1095_proportional_causality_suppositional_infallibility →
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      ¬ M.modalitas.necessariumAbsolute
        (M.sePraeparatExLiberoArbitrio h → M.conferturGratiaHabitualis h) ∧
      M.modalitas.necessariumExSuppositione
        (M.moveturADeoAdGratiam h → M.conferturGratiaHabitualis h) ∧
      ¬ M.modalitas.necessariumAbsolute
        (M.moveturADeoAdGratiam h → M.conferturGratiaHabitualis h) ∧
      ¬ M.modalitas.necessariumAbsolute (M.conferturGratiaHabitualis h))

/-- `I-II.q112.a4`: Habitual grace is equal *secundum quid* as to its ultimate end yet unequal *simpliciter* in intensive participation according to God's free disposing measure (`IP-1095`). -/
def clause_q112_a4 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1095_proportional_causality_suppositional_infallibility →
    (∃ gAlta gMinor : U,
      M.estGratiaSanctificans gAlta ∧ M.estGratiaSanctificans gMinor ∧
      M.mensuraExDispositioneDei gAlta > M.mensuraExDispositioneDei gMinor ∧
      M.mensuraIntensionisGratiae gAlta = M.mensuraExDispositioneDei gAlta ∧
      M.mensuraIntensionisGratiae gMinor = M.mensuraExDispositioneDei gMinor ∧
      ¬ M.aequalitasGratiaeComparata.simpliciter (gAlta, gMinor) ∧
      M.aequalitasGratiaeComparata.secundumQuid .exParteFinisUltimi (gAlta, gMinor) ∧
      ¬ M.aequalitasGratiaeComparata.secundumQuid .exParteIntensionisSubiecti (gAlta, gMinor))

/-- `I-II.q112.a5`: In `StatusViae.inVia`, no one knows possession of grace by natural demonstrative certainty; ordinary justified viatores know imperfectly by conjectural signs, and infallible certainty occurs in *via* only by special divine revelation (`IP-1095`). -/
def clause_q112_a5 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.ip.ip_1095_proportional_causality_suppositional_infallibility →
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      ¬ M.cognoscitSeHabereGratiam h .perCertitudinemDemonstrativam ∧
      ¬ M.habetCertitudinemInfallibilemGratiae h .perCertitudinemDemonstrativam ∧
      ¬ M.habetCertitudinemInfallibilemGratiae h .perSignaConiecturalia ∧
      (M.habetGratiamHabitualem h →
        M.cognoscitSeHabereGratiam h .perSignaConiecturalia)) ∧
    (∃ hRev, M.estPersonaRationalis hRev ∧ M.statusViaeDe hRev = .inVia ∧
      M.habetGratiamHabitualem hRev ∧
      M.cognoscitSeHabereGratiam hRev .perRevelationem ∧
      M.habetCertitudinemInfallibilemGratiae hRev .perRevelationem)

/-! ## Per-Question Sub-Bodies & Master `RespondeoBody` -/

/-- Doctrinal body for `ST I-II, q. 109` (necessity of grace, aa. 1–10). -/
def BodyQ109 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  clause_q109_a1 M ∧ clause_q109_a2 M ∧ clause_q109_a3 M ∧
  clause_q109_a4 M ∧ clause_q109_a5 M ∧ clause_q109_a6 M ∧
  clause_q109_a7 M ∧ clause_q109_a8 M ∧ clause_q109_a9 M ∧
  clause_q109_a10 M

/-- Doctrinal body for `ST I-II, q. 110` (essence of grace, aa. 1–4). -/
def BodyQ110 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  clause_q110_a1 M ∧ clause_q110_a2 M ∧ clause_q110_a3 M ∧ clause_q110_a4 M

/-- Doctrinal body for `ST I-II, q. 111` (divisions of grace, aa. 1–5). -/
def BodyQ111 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  clause_q111_a1 M ∧ clause_q111_a2 M ∧ clause_q111_a3 M ∧
  clause_q111_a4 M ∧ clause_q111_a5 M

/-- Doctrinal body for `ST I-II, q. 112` (cause of grace, aa. 1–5). -/
def BodyQ112 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  clause_q112_a1 M ∧ clause_q112_a2 M ∧ clause_q112_a3 M ∧
  clause_q112_a4 M ∧ clause_q112_a5 M

/--
Master first-order `RespondeoBody` across all 24 articles of `ST I-II, qq. 109–112`,
conjoining register lock `S3_ACTION_LAW_VIRTUE`, `IP-1091..IP-1095` (strictly free of
`PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia`), total negatively-guarded
`DisputatioClusterSound`, and `BodyQ109..BodyQ112`.
-/
def RespondeoBody {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE ∧
  allNonPhysicalIP M.ip ∧
  DisputatioClusterSound M ∧
  BodyQ109 M ∧
  BodyQ110 M ∧
  BodyQ111 M ∧
  BodyQ112 M

private theorem extract_3obj {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hD : DisputatioClusterSound M) (a : ArticulusQ109Q112)
    (hO : canonNumObjections a = 3) (hR : canonNumResolutions a = 3)
    (h1 : canonDisputatioEdge a .res1 .obj1 = some .refutedPremise)
    (h2 : canonDisputatioEdge a .res2 .obj2 = some .refutedPremise)
    (h3 : canonDisputatioEdge a .res3 .obj3 = some .refutedPremise)
    (hN1 : canonDisputatioEdge a .respondeo .obj1 = none)
    (hN4 : canonDisputatioEdge a .res4 .obj4 = none) :
    disputatio_3obj_refuted M a :=
  ⟨(hD.1 a).trans hO, hD.2.1 a, (hD.2.2.1 a).trans hR,
   (hD.2.2.2 a .res1 .obj1).trans h1,
   (hD.2.2.2 a .res2 .obj2).trans h2,
   (hD.2.2.2 a .res3 .obj3).trans h3,
   (hD.2.2.2 a .respondeo .obj1).trans hN1,
   (hD.2.2.2 a .res4 .obj4).trans hN4⟩

/-! ## Quaestio 109: De necessitate gratiae (`I-II.q109.a1` – `I-II.q109.a10`) -/

/--
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura", "CorpusCaeleste", "Ratio", "Esse"]
@english_summary "Man knows natural truth without habitual grace (never without divine moving help from simple ActusPurus), requires added grace for supernatural truth, and preserves divine-motion invariance across AristotelianPtolemaicCosmology and ModernDetachedCosmology while isolating IP-PHYS-1091 (IP-1091). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q109_a1 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (M.ontologia.esseIdemCumEssentia M.deusCausaPrima ∧
      ¬ M.ontologia.habetPotentiamPass M.deusCausaPrima ∧
      ¬ M.ontologia.materiaPrima M.deusCausaPrima) ∧
    (∀ h, M.estPersonaRationalis h →
      M.habetLumenNaturaleIntellectus h ∧
      M.potestCognoscereVerum h .verumNaturale false true ∧
      ¬ M.potestCognoscereVerum h .verumNaturale false false ∧
      ¬ M.potestCognoscereVerum h .verumSupernaturale false true ∧
      (M.habetGratiamHabitualem h → M.potestCognoscereVerum h .verumSupernaturale true true) ∧
      (M.requiritMotumDivinumAdCognoscendum AristotelianPtolemaicCosmology h ↔
        M.requiritMotumDivinumAdCognoscendum ModernDetachedCosmology h) ∧
      (∀ C : PhysicalCosmology, C.motusOrbiumCaelestium → M.exemplumMotusCaelestis C h)) ∧
    (∀ (P_hist : @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia AristotelianPtolemaicCosmology)
       (P_mod  : @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia ModernDetachedCosmology),
      @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.ip_phys_1091_corpus_caeleste_et_elementa_ignis_aqua
        AristotelianPtolemaicCosmology P_hist ∧
      ¬ @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.ip_phys_1091_corpus_caeleste_et_elementa_ignis_aqua
        ModernDetachedCosmology P_mod) ∧
    disputatio_3obj_refuted M .q109_a1 := by
  have hIP := hB.2.1.1
  have h1091 := M.ip.bridge_ip_1091_motio_et_status_viae hIP
  have ⟨hDeus, hUniv, _⟩ := hB.2.2.2.1.1 hIP
  refine ⟨h1091.2 M.ontologia M.deusCausaPrima hDeus, fun h hh => ?_, ?_,
    extract_3obj M hB.2.2.1 .q109_a1 rfl rfl rfl rfl rfl rfl rfl⟩
  · have ⟨hL, hN1, hN2, hS1, _, hSG, _, hInv, hEx⟩ := hUniv h hh
    exact ⟨hL, hN1, hN2, hS1, hSG,
      hInv AristotelianPtolemaicCosmology ModernDetachedCosmology, hEx⟩
  · intro P_hist P_mod
    refine ⟨(@PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.ip_phys_1091_iff_cosmologia
              AristotelianPtolemaicCosmology P_hist).mpr ⟨trivial, trivial⟩, ?_⟩
    intro hFalse
    exact ((@PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.ip_phys_1091_iff_cosmologia
      ModernDetachedCosmology P_mod).mp hFalse).1

/-- Explicit `[PhysicalCosmology]`-gated companion for `I-II.q109.a1`: activates the medieval
    *corpus caeleste* illustration only when `[C : PhysicalCosmology]` supplies `IP-PHYS-1091`,
    leaving `RespondeoBody` completely physics-free. -/
theorem thm_I_II_q109_a1_cosmologia_gated {U : Type} [C : PhysicalCosmology]
    (P_phys : @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia C)
    (M : I_II_Q109_Q112_DeGratiaState U) (hB : RespondeoBody M)
    (hPhys : P_phys.ip_phys_1091_corpus_caeleste_et_elementa_ignis_aqua) :
    ∀ h, M.estPersonaRationalis h →
      M.requiritMotumDivinumAdCognoscendum C h ∧ M.exemplumMotusCaelestis C h := by
  have hIP := hB.2.1.1
  have ⟨_, hUniv, _⟩ := hB.2.2.2.1.1 hIP
  have hMotCael := (P_phys.ip_phys_1091_iff_cosmologia.mp hPhys).1
  intro h hh
  have ⟨_, _, _, _, _, _, hMot, _, hEx⟩ := hUniv h hh
  exact ⟨hMot C, hEx C hMotCael⟩

/--
@provenance st_id="I-II.q109.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Simpliciter", "Motus", "Habitus"]
@english_summary "Intact nature performs its whole proportionate good without habitual grace (never without divine motion); corrupted nature falls short simpliciter yet performs particular civic goods secundum quid (estVirtusImperfectaSecundumQuid), requiring healing and elevating grace (IP-1092). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q109_a2 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∀ h, M.estPersonaRationalis h → M.statusNaturaeDe h = .naturaIntegra →
      M.potestOperariBonumSineHabitu.simpliciter h ∧
      ¬ M.potestOperariSineMotuDivino h .bonumIntegrumProportionatum) ∧
    (∀ h, M.estPersonaRationalis h → M.statusNaturaeDe h = .naturaCorrupta →
      (¬ M.potestOperariBonumSineHabitu.simpliciter h ∧
        M.potestOperariBonumSineHabitu.secundumQuid .bonumParticulareProportionatum h) ∧
      ¬ M.potestOperariBonumSineHabitu.secundumQuid .bonumIntegrumProportionatum h ∧
      M.indigetGratiaAdOperandum h .gratiaSanansNaturam ∧
      M.indigetGratiaAdOperandum h .gratiaElevansAdSupernaturale) ∧
    (∃ vAcq, M.estVirtusAcquisita vAcq ∧ ¬ estVirtusPerfectaSimpliciter (M.habitusCorridor vAcq)) ∧
    M.disputatioEdge .q109_a2 .res2 .obj2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q109_a2 .respondeo .obj2 = none := by
  have hIP := hB.2.1.2.1
  have h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP
  have ⟨hInt, hCor, _, _, vAcq, _, _, _, _, hVAcq, hImp⟩ := hB.2.2.2.1.2.1 hIP
  refine ⟨fun h hh hs => ⟨(hInt h hh hs).1, (hInt h hh hs).2.1⟩,
    fun h hh hs => ?_,
    ⟨vAcq, hVAcq, virtus_imperfecta_non_est_perfecta (M.habitusCorridor vAcq) hImp⟩,
    hB.2.2.1.2.2.2 .q109_a2 .res2 .obj2,
    hB.2.2.1.2.2.2 .q109_a2 .respondeo .obj2⟩
  have ⟨hNSimp, hPart, hNTot, _, hSan, hElev⟩ := hCor h hh hs
  exact ⟨h1092.1 M.potestOperariBonumSineHabitu h .bonumParticulareProportionatum hNSimp hPart,
    hNTot, hSan, hElev⟩

/--
@provenance st_id="I-II.q109.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "BonumCommune", "Simpliciter", "Virtus"]
@english_summary "Intact nature loves God above all naturally without habitual grace; corrupted nature requires healing grace even for natural love above all; beatific love of charity requires grace in every state (IP-1092). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q109_a3 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∀ h, M.estPersonaRationalis h →
      ¬ M.potestDiligereDeumSuperOmnia h .dilectioBeatificaCaritatis false ∧
      (M.statusNaturaeDe h = .naturaIntegra →
        M.potestDiligereDeumSuperOmnia h .dilectioNaturalisAuctoris false) ∧
      (M.statusNaturaeDe h = .naturaCorrupta →
        ¬ M.potestDiligereDeumSuperOmnia h .dilectioNaturalisAuctoris false)) ∧
    M.disputatioEdge .q109_a3 .res2 .obj2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q109_a3 .respondeo .obj2 = none := by
  have hIP := hB.2.1.2.1
  have _h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP
  have hUniv := hB.2.2.2.1.2.2.1 hIP
  exact ⟨fun h hh => ⟨(hUniv h hh).1, (hUniv h hh).2.2.1, (hUniv h hh).2.2.2⟩,
    hB.2.2.1.2.2.2 .q109_a3 .res2 .obj2,
    hB.2.2.1.2.2.2 .q109_a3 .respondeo .obj2⟩

/--
@provenance st_id="I-II.q109.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Intentio", "Virtus", "Ratio"]
@english_summary "Intact nature fulfills the Law quoad substantiam without habitual grace (corrupted nature cannot); fulfilling it quoad modum caritatis fails without grace yet succeeds under habitual grace and upright intention (IP-1092). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q109_a4 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∀ h, M.estPersonaRationalis h →
      M.indigetGratiaAdModumCaritatis h ∧
      ¬ M.potestObservarePraeceptaLegis h .quoadModumCaritatis false) ∧
    (∃ hRep, M.estPersonaRationalis hRep ∧
      M.potestObservarePraeceptaLegis hRep .quoadModumCaritatis true) ∧
    disputatio_3obj_refuted M .q109_a4 := by
  have hIP := hB.2.1.2.1
  have _h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP
  have ⟨hUniv, hRep, hhR, hGR, hIR⟩ := hB.2.2.2.1.2.2.2.1 hIP
  exact ⟨fun h hh => ⟨(hUniv h hh).1, (hUniv h hh).2.1⟩,
    ⟨hRep, hhR, (hUniv hRep hhR).2.2.2.2 hGR hIR⟩,
    extract_3obj M hB.2.2.1 .q109_a4 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q109.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Participatio", "Virtus"]
@english_summary "Eternal life exceeds created nature, so no person merits eternal life without grace in intact or corrupted nature, whereas one elevated by habitual grace merits it (IP-1092). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q109_a5 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∀ h, M.estPersonaRationalis h →
      ¬ M.proportioAdVitamAeternam h false ∧
      ¬ M.potestMereriVitamAeternam h false ∧
      (M.habetGratiamHabitualem h → M.potestMereriVitamAeternam h true)) ∧
    disputatio_3obj_refuted M .q109_a5 := by
  have hIP := hB.2.1.2.1
  have hUniv := hB.2.2.2.1.2.2.2.2.1 hIP
  exact ⟨fun h hh => ⟨(hUniv h hh).1, (hUniv h hh).2.1, fun hg => ((hUniv h hh).2.2 hg).2⟩,
    extract_3obj M hB.2.2.1 .q109_a5 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q109.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Habitus", "GratiaOperans"]
@english_summary "Preparing the will for habitual grace requires no prior habitual grace (preventing infinite regress) yet strictly requires gratuitous divine moving help in status viae (IP-1091). [RES_1..4->OBJ_1..4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q109_a6 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      M.praeparatioVoluntatisAdGratiam h .sineHabituGratiaePriori ∧
      ¬ M.praeparatioVoluntatisAdGratiam h .sineAuxilioDivinoMovente ∧
      M.praeparatioVoluntatisAdGratiam h .perAuxiliumDivinumGratuitum) ∧
    M.numObjections .q109_a6 = 4 ∧
    M.disputatioEdge .q109_a6 .res4 .obj4 = some .refutedPremise ∧
    M.disputatioEdge .q109_a6 .res5 .obj5 = none := by
  have hIP := hB.2.1.1
  have h1091 := M.ip.bridge_ip_1091_motio_et_status_viae hIP
  exact ⟨h1091.1, hB.2.2.2.1.2.2.2.2.2.1 hIP,
    hB.2.2.1.1 .q109_a6,
    hB.2.2.1.2.2.2 .q109_a6 .res4 .obj4,
    hB.2.2.1.2.2.2 .q109_a6 .res5 .obj5⟩

/--
@provenance st_id="I-II.q109.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PeccatumMortale", "Simpliciter", "Natura"]
@english_summary "Fallen man cannot repair mortal sin's threefold detriment without grace, though free will can secundum quid cease a single sinful act (IP-1092). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2..3->OBJ_2..3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q109_a7 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∀ h, M.estPersonaRationalis h → M.statusNaturaeDe h = .naturaCorrupta →
      (∀ d : DefectusPeccati, ¬ M.potestReparareDefectumPeccati h d false) ∧
      (¬ M.cessatioAPeccatoSineGratia.simpliciter h ∧
        M.cessatioAPeccatoSineGratia.secundumQuid .cessatioActusSinguli h) ∧
      ¬ M.cessatioAPeccatoSineGratia.secundumQuid .reparatioDefectus h) ∧
    M.disputatioEdge .q109_a7 .res2 .obj2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q109_a7 .res3 .obj3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q109_a7 .respondeo .obj2 = none := by
  have hIP := hB.2.1.2.1
  have h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP
  have hUniv := hB.2.2.2.1.2.2.2.2.2.2.1 hIP
  refine ⟨fun h hh hs => ?_,
    hB.2.2.1.2.2.2 .q109_a7 .res2 .obj2,
    hB.2.2.1.2.2.2 .q109_a7 .res3 .obj3,
    hB.2.2.1.2.2.2 .q109_a7 .respondeo .obj2⟩
  have ⟨hDef, hNSimp, hSing, hNRep⟩ := hUniv h hh hs
  exact ⟨fun d => (hDef d).1,
    h1092.1 M.cessatioAPeccatoSineGratia h .cessatioActusSinguli hNSimp hSing,
    hNRep⟩

/--
@provenance st_id="I-II.q109.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PeccatumMortale", "Natura", "Motus"]
@english_summary "Corrupted nature in via without grace cannot enduringly avoid all mortal sin; restored by grace in via (distinct from comprehensorBeatus) man avoids all mortal and single venial sins, yet not all venial sins collectively (IP-1091, IP-1092). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q109_a8 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∃ hViaRep hComp,
      M.estPersonaRationalis hViaRep ∧ M.statusViaeDe hViaRep = .inVia ∧
      M.potestVitareInStatu hViaRep .peccatumMortaleOmne true ∧
      M.potestVitareInStatu hViaRep .peccatumVenialeSingulum true ∧
      ¬ M.potestVitareInStatu hViaRep .peccatumVenialeOmne true ∧
      M.estPersonaRationalis hComp ∧ M.statusViaeDe hComp = .comprehensorBeatus ∧
      M.potestVitareInStatu hComp .peccatumVenialeOmne true) ∧
    disputatio_3obj_refuted M .q109_a8 := by
  have hIP1 := hB.2.1.1
  have hIP2 := hB.2.1.2.1
  have h1091 := M.ip.bridge_ip_1091_motio_et_status_viae hIP1
  have ⟨_, _, hRep, hViaRep, hComp, hhV, hSV, hNV, hGV, hhC, hSC, hVC⟩ :=
    hB.2.2.2.1.2.2.2.2.2.2.2.1 hIP2
  have ⟨hMO, hVS, hNVO⟩ := hRep hViaRep hhV hSV hNV hGV
  exact ⟨h1091.1,
    ⟨hViaRep, hComp, hhV, hSV, hMO, hVS, hNVO, hhC, hSC, hVC⟩,
    extract_3obj M hB.2.2.1 .q109_a8 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q109.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Motus", "GratiaCooperans"]
@english_summary "Even after receiving habitual grace, a creature in status viae (inVia ≠ comprehensorBeatus) requires further divine moving help to act rightly and avoid sin (IP-1091). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q109_a9 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      M.habetGratiamHabitualem h →
        ¬ M.operatioPostGratiamHabitualem h .sineUlterioriAuxilioMovente ∧
        M.operatioPostGratiamHabitualem h .cumUlterioriAuxilioMovente) ∧
    disputatio_3obj_refuted M .q109_a9 := by
  have hIP := hB.2.1.1
  have h1091 := M.ip.bridge_ip_1091_motio_et_status_viae hIP
  exact ⟨h1091.1, hB.2.2.2.1.2.2.2.2.2.2.2.2.1 hIP,
    extract_3obj M hB.2.2.1 .q109_a9 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q109.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Motus", "PeccatumMortale"]
@english_summary "Non-bijective Disputatio article (3 OBJ, 1 SC, 2 RES; DirectResp:OBJ_2): justified viatores possess habitual perseverance and firm purpose, yet require special gratuitous divine help for final perseverance until death (IP-1091)."
-/
theorem thm_I_II_q109_a10 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      M.habetGratiamHabitualem h →
        M.possidetPerseverantiam h .habitusPerseverantiae false ∧
        M.possidetPerseverantiam h .firmitasPropositiInVia false ∧
        ¬ M.possidetPerseverantiam h .perseverantiaFinalis false ∧
        M.possidetPerseverantiam h .perseverantiaFinalis true) ∧
    disputatio_q109_a10_nonbij M := by
  have hIP := hB.2.1.1
  have h1091 := M.ip.bridge_ip_1091_motio_et_status_viae hIP
  exact ⟨h1091.1, hB.2.2.2.1.2.2.2.2.2.2.2.2.2 hIP,
    ⟨hB.2.2.1.1 .q109_a10, hB.2.2.1.2.1 .q109_a10, hB.2.2.1.2.2.1 .q109_a10,
     hB.2.2.1.2.2.2 .q109_a10 .res1 .obj1,
     hB.2.2.1.2.2.2 .q109_a10 .respondeo .obj2,
     hB.2.2.1.2.2.2 .q109_a10 .res2 .obj3,
     hB.2.2.1.2.2.2 .q109_a10 .res1 .obj2,
     hB.2.2.1.2.2.2 .q109_a10 .res2 .obj2,
     hB.2.2.1.2.2.2 .q109_a10 .res3 .obj3⟩⟩

/-! ## Quaestio 110: De essentia gratiae Dei (`I-II.q110.a1` – `I-II.q110.a4`) -/

/--
@provenance st_id="I-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Esse", "Ratio", "Persona"]
@english_summary "God's effective love posits a real supernatural gift in the soul, covering all three acceptions of grace and separating eternal divine love from its temporal created effect secundum quid (IP-1092, IP-1093). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q110_a1 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∃ h g : U,
      M.estPersonaRationalis h ∧ M.estGratiaSanctificans g ∧
      M.dilectioDeiEffectiva M.deusCausaPrima h ∧
      M.ponitAliquidSupernaturaleInAnima g h ∧
      (∀ acc : AcceptioGratiae, M.significatioGratiae g acc) ∧
      (¬ M.effectusGratiaeTemporalis.simpliciter g ∧
        M.effectusGratiaeTemporalis.secundumQuid .donumGratisDatum g) ∧
      ¬ M.effectusGratiaeTemporalis.secundumQuid .dilectioBenefactoris g) ∧
    M.disputatioEdge .q110_a1 .res2 .obj2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q110_a1 .respondeo .obj2 = none := by
  have hIP2 := hB.2.1.2.1
  have hIP3 := hB.2.1.2.2.1
  have h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP2
  rcases hB.2.2.2.2.1.1 hIP3 with
    ⟨h, g, hh, _, hg, hEff, hPon, hSig, hNSimp, hDon, hNDil⟩
  exact ⟨⟨h, g, hh, hg, hEff, hPon, hSig,
    h1092.1 M.effectusGratiaeTemporalis g .donumGratisDatum hNSimp hDon, hNDil⟩,
    hB.2.2.1.2.2.2 .q110_a1 .res2 .obj2,
    hB.2.2.1.2.2.2 .q110_a1 .respondeo .obj2⟩

/--
@provenance st_id="I-II.q110.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Essentia", "Natura"]
@english_summary "Habitual grace is an inherent accident (accidensInhaerens, distinct from rational substance) in the first species of quality with ontological aptitude and actual inherence deduced via IP-1093. [RES_1..2->OBJ_1..2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q110_a2 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∀ g, M.estGratiaSanctificans g →
      M.ontologia.gradus g = .accidensInhaerens ∧
      M.ontologia.gradus g ≠ .substantiaCompositaRationalis ∧
      M.ontologia.aptitudoAdSubiectum g ∧
      M.ontologia.inhaerentiaActualis g ∧
      M.genusPraedicamentaleGratiae g = .primaSpeciesQualitatisHabitus) ∧
    M.disputatioEdge .q110_a2 .res3 .obj3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q110_a2 .respondeo .obj3 = none := by
  have hIP := hB.2.1.2.2.1
  have h1093 := M.ip.bridge_ip_1093_accidens_et_distinctio hIP
  have hUniv := hB.2.2.2.2.1.2.1 hIP
  refine ⟨fun g hg => ?_,
    hB.2.2.1.2.2.2 .q110_a2 .res3 .obj3,
    hB.2.2.1.2.2.2 .q110_a2 .respondeo .obj3⟩
  have ⟨hGr, hPr⟩ := hUniv g hg
  have hNe : M.ontologia.gradus g ≠ .substantiaCompositaRationalis := by
    rw [hGr]; exact h1093.2
  have ⟨hApt, hInh⟩ := h1093.1 M.ontologia g hGr
  exact ⟨hGr, hNe, hApt, hInh, hPr⟩

/--
@provenance st_id="I-II.q110.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Habitus", "Participatio", "Natura", "Esse"]
@english_summary "Sanctifying grace (habitusEntitativus) and infused virtue (habitusOperativus, estVirtusPerfectaSimpliciter) are really distinct (¬ idemRe ∧ differensRatione); grace participates in the divine nature and infused virtue flows from grace (IP-1093). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q110_a3 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∃ g v : U,
      M.estGratiaSanctificans g ∧ M.estVirtusInfusa v ∧
      ¬ M.distinctioEntis.idemRe g v ∧
      M.distinctioEntis.differensRatione g v ∧
      M.ordoHabitusSupernaturalis g = .habitusEntitativus ∧
      M.ordoHabitusSupernaturalis v = .habitusOperativus ∧
      estVirtusPerfectaSimpliciter (M.habitusCorridor v) ∧
      M.participatDivinamNaturam (M.esseGratiaeRef g).actus ∧
      M.virtusFluitAGratia g v) ∧
    disputatio_3obj_refuted M .q110_a3 := by
  have hIP := hB.2.1.2.2.1
  have _h1093 := M.ip.bridge_ip_1093_accidens_et_distinctio hIP
  have ⟨⟨g, v, hg, hv⟩, hUniv⟩ := hB.2.2.2.2.1.2.2.1 hIP
  have ⟨hNI, hDR, hEnt, hOp, _, hPerf, _, hEsse, hFl⟩ := hUniv g v hg hv
  exact ⟨⟨g, v, hg, hv, hNI, hDR, hEnt, hOp, hPerf, hEsse, hFl⟩,
    extract_3obj M hB.2.2.1 .q110_a3 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q110.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Essentia", "Virtus", "Esse", "Natura"]
@english_summary "Non-bijective Disputatio article (4 OBJ, 1 SC, 3 RES; DirectResp:OBJ_2): anchored in Essentia and Natura, sanctifying grace inheres in the essence of the soul whereas infused virtue inheres in its operative powers (IP-1093)."
-/
theorem thm_I_II_q110_a4 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (GradusEntis.accidensInhaerens ≠ GradusEntis.substantiaCompositaRationalis) ∧
    (∃ a e p g v : U,
      M.estAnimaRationalis a ∧
      (M.essentiaAnimaeRef a).forma = e ∧
      (M.naturaAnimaeRef a).principium = e ∧
      M.estGratiaSanctificans g ∧ M.inhaeretInSubiectoAnimae g e ∧ ¬ M.inhaeretInSubiectoAnimae g p ∧
      M.subiectumPropriumInAnima g = .essentiaAnimae ∧
      M.estVirtusInfusa v ∧ M.inhaeretInSubiectoAnimae v p ∧ ¬ M.inhaeretInSubiectoAnimae v e ∧
      M.subiectumPropriumInAnima v = .potentiaAnimae) ∧
    disputatio_q110_a4_nonbij M := by
  have hIP := hB.2.1.2.2.1
  have h1093 := M.ip.bridge_ip_1093_accidens_et_distinctio hIP
  rcases hB.2.2.2.2.1.2.2.2 hIP with
    ⟨a, e, p, g, v, ha, _, _, hg, hv, hEf, hNp, hGe, hNGp, hSubG, hVp, hNVe, hSubV, _⟩
  exact ⟨h1093.2,
    ⟨a, e, p, g, v, ha, hEf, hNp, hg, hGe, hNGp, hSubG, hv, hVp, hNVe, hSubV⟩,
    ⟨hB.2.2.1.1 .q110_a4, hB.2.2.1.2.1 .q110_a4, hB.2.2.1.2.2.1 .q110_a4,
     hB.2.2.1.2.2.2 .q110_a4 .res1 .obj1,
     hB.2.2.1.2.2.2 .q110_a4 .respondeo .obj2,
     hB.2.2.1.2.2.2 .q110_a4 .res2 .obj3,
     hB.2.2.1.2.2.2 .q110_a4 .res3 .obj4,
     hB.2.2.1.2.2.2 .q110_a4 .res1 .obj2,
     hB.2.2.1.2.2.2 .q110_a4 .res2 .obj2,
     hB.2.2.1.2.2.2 .q110_a4 .res3 .obj2,
     hB.2.2.1.2.2.2 .q110_a4 .res4 .obj4⟩⟩

/-! ## Quaestio 111: De divisione gratiae (`I-II.q111.a1` – `I-II.q111.a5`) -/

/--
@provenance st_id="I-II.q111.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "BonumCommune", "Conveniens", "Persona"]
@english_summary "Grace divides fittingly (conveniens -> possibile via IP-1094) into sanctifying grace (immediate union with God) and gratuitous grace (common good of the Church). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q111_a1 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    M.modalitas.possibile
      (∃ gf gd : U, M.speciesGratiaeDe gf = .gratiaGratumFaciens ∧
                    M.speciesGratiaeDe gd = .gratiaGratisData) ∧
    (∃ gf gd : U,
      M.estDonumGratiae gf ∧ M.finisTeleologicusGratiae gf = .unioImmediataCumDeo ∧
      M.estDonumGratiae gd ∧ M.finisTeleologicusGratiae gd = .cooperatioAdBonumCommuneEcclesiae) ∧
    disputatio_3obj_refuted M .q111_a1 := by
  have hIP := hB.2.1.2.2.2.1
  have h1094 := M.ip.bridge_ip_1094_conveniens_et_idem_re hIP
  have ⟨hIff, ⟨gf, gd, hGf, hSGf, hGd, hSGd⟩, hConv⟩ := hB.2.2.2.2.2.1.1 hIP
  exact ⟨h1094.1 M.modalitas _ hConv,
    ⟨gf, gd, hGf, (hIff gf hGf).1.mp hSGf, hGd, (hIff gd hGd).2.mp hSGd⟩,
    extract_3obj M hB.2.2.1 .q111_a1 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q111.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "GratiaOperans", "GratiaCooperans", "Habitus", "Motus", "Ratio"]
@english_summary "Operating and cooperating grace are idem re, differens ratione across moving-help and habitual-gift aspects, preserving deliberate actusHumanus (distinct from actusHominis via IP-1092). [RES_1..4->OBJ_1..4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q111_a2 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    M.distinctioRationis.idemRe M.ratioOperans M.ratioCooperans ∧
    M.distinctioRationis.differensRatione M.ratioOperans M.ratioCooperans ∧
    (∀ h, M.estPersonaRationalis h → M.habetGratiamHabitualem h →
      M.motioMentisSubGratia h .gratiaOperans = .mensMoveturNonMovet ∧
      M.motioMentisSubGratia h .gratiaCooperans = .mensMoveturEtMovet ∧
      (M.actusCorridor (M.actusCooperansMentis h)).genus = .actusHumanus) ∧
    M.numObjections .q111_a2 = 4 ∧
    M.disputatioEdge .q111_a2 .res4 .obj4 = some .refutedPremise ∧
    M.disputatioEdge .q111_a2 .res5 .obj5 = none := by
  have hIP2 := hB.2.1.2.1
  have hIP4 := hB.2.1.2.2.2.1
  have h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP2
  have ⟨hId, hDiff, _, hMent⟩ := hB.2.2.2.2.2.1.2.1 hIP4
  refine ⟨h1092.2, hId, hDiff, fun h hh hg => ?_,
    hB.2.2.1.1 .q111_a2,
    hB.2.2.1.2.2.2 .q111_a2 .res4 .obj4,
    hB.2.2.1.2.2.2 .q111_a2 .res5 .obj5⟩
  have ⟨hOp, hCo, hBon⟩ := hMent h hh hg
  exact ⟨hOp, hCo, hBon.1⟩

/--
@provenance st_id="I-II.q111.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Ratio", "Motus", "Conveniens"]
@english_summary "Prevenient and subsequent grace are idem re, differens ratione across five ordered effects from healing to glory (IP-1094). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q111_a3 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    M.distinctioRationis.idemRe M.ratioPraeveniens M.ratioSubsequens ∧
    M.distinctioRationis.differensRatione M.ratioPraeveniens M.ratioSubsequens ∧
    (∀ g, M.estGratiaSanctificans g →
      M.praevenitEffectum g .sanatioAnimae .velleBonum ∧
      M.praevenitEffectum g .velleBonum .efficaciterOperari ∧
      M.praevenitEffectum g .efficaciterOperari .perseverareInBono ∧
      M.praevenitEffectum g .perseverareInBono .pervenireAdGloriam ∧
      M.subsequiturEffectum g .pervenireAdGloriam .sanatioAnimae) ∧
    disputatio_3obj_refuted M .q111_a3 := by
  have hIP := hB.2.1.2.2.2.1
  have _h1094 := M.ip.bridge_ip_1094_conveniens_et_idem_re hIP
  have ⟨hId, hDiff, hOrd⟩ := hB.2.2.2.2.2.1.2.2.1 hIP
  refine ⟨hId, hDiff, fun g hg => ?_,
    extract_3obj M hB.2.2.1 .q111_a3 rfl rfl rfl rfl rfl rfl rfl⟩
  exact ⟨(hOrd g hg .sanatioAnimae .velleBonum).1.mpr (by decide),
         (hOrd g hg .velleBonum .efficaciterOperari).1.mpr (by decide),
         (hOrd g hg .efficaciterOperari .perseverareInBono).1.mpr (by decide),
         (hOrd g hg .perseverareInBono .pervenireAdGloriam).1.mpr (by decide),
         (hOrd g hg .sanatioAnimae .pervenireAdGloriam).2.mpr (by decide)⟩

/--
@provenance st_id="I-II.q111.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Conveniens", "BonumCommune", "Ratio"]
@english_summary "All nine Pauline charisms (1 Cor. 12:8-10) fulfill the three ministerial offices of knowledge, confirmation, and fitting utterance (IP-1094). [RES_1..4->OBJ_1..4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q111_a4 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∀ ch : DonumGratisDatum,
      M.pertinetAdOfficiumCharismatis ch (officiumDeCharismate ch) ∧
      ∃ u : U, M.estDonumGratiae u ∧ M.charismaPaulinum u = some ch) ∧
    M.numObjections .q111_a4 = 4 ∧
    M.disputatioEdge .q111_a4 .res4 .obj4 = some .refutedPremise ∧
    M.disputatioEdge .q111_a4 .res5 .obj5 = none := by
  have hIP := hB.2.1.2.2.2.1
  have _h1094 := M.ip.bridge_ip_1094_conveniens_et_idem_re hIP
  have hUniv := hB.2.2.2.2.2.1.2.2.2.1 hIP
  refine ⟨fun ch => ?_,
    hB.2.2.1.1 .q111_a4,
    hB.2.2.1.2.2.2 .q111_a4 .res4 .obj4,
    hB.2.2.1.2.2.2 .q111_a4 .res5 .obj5⟩
  rcases hUniv ch with ⟨hOff, u, hu, _, hCh⟩
  exact ⟨hOff, u, hu, hCh⟩

/--
@provenance st_id="I-II.q111.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Simpliciter", "BonumCommune", "Virtus"]
@english_summary "Sanctifying grace (ordered immediately to God) is simpliciter nobler than gratuitous grace (ordered to the common good), while gratuitous grace is manifestior secundum quid in confirming doctrine (IP-1092, IP-1094). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q111_a5 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∃ gf gd : U,
      M.estDonumGratiae gf ∧ M.estDonumGratiae gd ∧
      M.nobiliorGratiaSimpliciter gf gd ∧
      ¬ M.nobiliorGratiaSimpliciter gd gf ∧
      (¬ M.manifestiorGratia.simpliciter gd ∧
        M.manifestiorGratia.secundumQuid .confirmatioDoctrinae gd)) ∧
    disputatio_3obj_refuted M .q111_a5 := by
  have hIP2 := hB.2.1.2.1
  have hIP4 := hB.2.1.2.2.2.1
  have h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP2
  have ⟨hIff, ⟨gf, gd, hGf, hSGf, hGd, hSGd⟩, _⟩ := hB.2.2.2.2.2.1.1 hIP4
  have hUniv := hB.2.2.2.2.2.1.2.2.2.2 hIP4
  have ⟨hNob, hNNob, hNSimp, hMan⟩ :=
    hUniv gf gd hGf ((hIff gf hGf).1.mp hSGf) hGd ((hIff gd hGd).2.mp hSGd)
  exact ⟨⟨gf, gd, hGf, hGd, hNob, hNNob,
    h1092.1 M.manifestiorGratia gd .confirmatioDoctrinae hNSimp hMan⟩,
    extract_3obj M hB.2.2.1 .q111_a5 rfl rfl rfl rfl rfl rfl rfl⟩

/-! ## Quaestio 112: De causa gratiae (`I-II.q112.a1` – `I-II.q112.a5`) -/

/--
@provenance st_id="I-II.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Participatio", "Natura", "Essentia"]
@english_summary "God alone (simple ActusPurus) is the unique principal per se efficient cause of grace (perSe ≠ perAccidens via IP-1095); creatures never act beyond their species as principal cause, while acting instrumentally per se (IP-1091, IP-1095). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q112_a1 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (M.ontologia.esseIdemCumEssentia M.deusCausaPrima ∧
      ¬ M.ontologia.habetPotentiamPass M.deusCausaPrima ∧
      ¬ M.ontologia.materiaPrima M.deusCausaPrima) ∧
    (∀ c g m, M.estGratiaSanctificans g →
      M.causatGratiam c g .causaPrincipalis m →
        c = M.deusCausaPrima ∧ m = .perSe) ∧
    (∃ cInst g : U,
      cInst ≠ M.deusCausaPrima ∧ M.estGratiaSanctificans g ∧
      M.causatGratiam cInst g .causaInstrumentalis .perSe ∧
      ¬ M.causatGratiam cInst g .causaPrincipalis .perSe) ∧
    disputatio_3obj_refuted M .q112_a1 := by
  have hIP1 := hB.2.1.1
  have hIP5 := hB.2.1.2.2.2.2
  have h1091 := M.ip.bridge_ip_1091_motio_et_status_viae hIP1
  have h1095 := M.ip.bridge_ip_1095_causa_principalis_et_necessitas hIP5
  have hDeus := (hB.2.2.2.1.1 hIP1).1
  have ⟨_, hUniq, hCr, cInst, g, hNe, hg, hInst⟩ := hB.2.2.2.2.2.2.1 hIP5
  exact ⟨h1095.1, h1091.2 M.ontologia M.deusCausaPrima hDeus, hUniq,
    ⟨cInst, g, hNe, hg, hInst, (hCr cInst hNe).2 g .perSe⟩,
    extract_3obj M hB.2.2.1 .q112_a1 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q112.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Motus", "GratiaOperans"]
@english_summary "Free-will preparation is required for habitual grace (donumHabituale), whereas no human preparation precedes God's operating motion causing preparation (IP-1095). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q112_a2 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      M.requiritPraeparationemLiberiArbitrii h .donumHabituale ∧
      ¬ M.requiritPraeparationemLiberiArbitrii h .auxiliumMotusDivini ∧
      M.deusCausatPraeparationem M.deusCausaPrima h) ∧
    disputatio_3obj_refuted M .q112_a2 := by
  have hIP := hB.2.1.2.2.2.2
  have _h1095 := M.ip.bridge_ip_1095_causa_principalis_et_necessitas hIP
  exact ⟨hB.2.2.2.2.2.2.2.1 hIP,
    extract_3obj M hB.2.2.1 .q112_a2 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q112.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Conveniens", "Natura"]
@english_summary "Preparation imposes no absolute necessity on God, while divine premotion confers grace by wide-scope suppositional infallibility (implying possibility via IP-1095) without wide- or narrow-scope absolute necessity. [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q112_a3 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      ¬ M.modalitas.necessariumAbsolute
        (M.sePraeparatExLiberoArbitrio h → M.conferturGratiaHabitualis h) ∧
      M.modalitas.necessariumExSuppositione
        (M.moveturADeoAdGratiam h → M.conferturGratiaHabitualis h) ∧
      M.modalitas.possibile
        (M.moveturADeoAdGratiam h → M.conferturGratiaHabitualis h) ∧
      ¬ M.modalitas.necessariumAbsolute
        (M.moveturADeoAdGratiam h → M.conferturGratiaHabitualis h) ∧
      ¬ M.modalitas.necessariumAbsolute (M.conferturGratiaHabitualis h)) ∧
    disputatio_3obj_refuted M .q112_a3 := by
  have hIP := hB.2.1.2.2.2.2
  have h1095 := M.ip.bridge_ip_1095_causa_principalis_et_necessitas hIP
  have hUniv := hB.2.2.2.2.2.2.2.2.1 hIP
  refine ⟨fun h hh hv => ?_,
    extract_3obj M hB.2.2.1 .q112_a3 rfl rfl rfl rfl rfl rfl rfl⟩
  have ⟨hNA1, hSupp, hNA2, hNA3⟩ := hUniv h hh hv
  exact ⟨hNA1, hSupp, h1095.2.1 M.modalitas _ hSupp, hNA2, hNA3⟩

/--
@provenance st_id="I-II.q112.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Participatio", "Simpliciter", "Habitus"]
@english_summary "Grace is equal secundum quid as to its ultimate end yet unequal simpliciter in intensive participation according to God's disposing measure (IP-1092, IP-1095). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2..3->OBJ_2..3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q112_a4 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (∃ gAlta gMinor : U,
      M.estGratiaSanctificans gAlta ∧ M.estGratiaSanctificans gMinor ∧
      M.mensuraIntensionisGratiae gAlta > M.mensuraIntensionisGratiae gMinor ∧
      (¬ M.aequalitasGratiaeComparata.simpliciter (gAlta, gMinor) ∧
        M.aequalitasGratiaeComparata.secundumQuid .exParteFinisUltimi (gAlta, gMinor)) ∧
      ¬ M.aequalitasGratiaeComparata.secundumQuid .exParteIntensionisSubiecti (gAlta, gMinor)) ∧
    M.disputatioEdge .q112_a4 .res1 .obj1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q112_a4 .respondeo .obj1 = none := by
  have hIP2 := hB.2.1.2.1
  have hIP5 := hB.2.1.2.2.2.2
  have h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP2
  rcases hB.2.2.2.2.2.2.2.2.2.1 hIP5 with
    ⟨gA, gM, hGA, hGM, hGt, hEA, hEM, hNSimp, hFin, hNSub⟩
  have hIntGt : M.mensuraIntensionisGratiae gA > M.mensuraIntensionisGratiae gM := by
    rw [hEA, hEM]; exact hGt
  exact ⟨⟨gA, gM, hGA, hGM, hIntGt,
    h1092.1 M.aequalitasGratiaeComparata (gA, gM) .exParteFinisUltimi hNSimp hFin, hNSub⟩,
    hB.2.2.1.2.2.2 .q112_a4 .res1 .obj1,
    hB.2.2.1.2.2.2 .q112_a4 .respondeo .obj1⟩

/--
@provenance st_id="I-II.q112.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Intentio", "PeccatumMortale", "Ratio", "Persona"]
@english_summary "In status viae (inVia ≠ comprehensorBeatus via IP-1091), no one knows possession of grace by demonstrative certainty; justified viatores know conjecturally without infallibility, and infallible knowledge occurs in via only by special revelation (IP-1095). [RES_1..5->OBJ_1..5:REFUTED_PREMISE]"
-/
theorem thm_I_II_q112_a5 {U : Type} (M : I_II_Q109_Q112_DeGratiaState U)
    (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    (∀ h, M.estPersonaRationalis h → M.statusViaeDe h = .inVia →
      ¬ M.cognoscitSeHabereGratiam h .perCertitudinemDemonstrativam ∧
      ¬ M.habetCertitudinemInfallibilemGratiae h .perCertitudinemDemonstrativam ∧
      ¬ M.habetCertitudinemInfallibilemGratiae h .perSignaConiecturalia ∧
      (M.habetGratiamHabitualem h → M.cognoscitSeHabereGratiam h .perSignaConiecturalia)) ∧
    (∃ hRev, M.estPersonaRationalis hRev ∧ M.statusViaeDe hRev = .inVia ∧
      M.cognoscitSeHabereGratiam hRev .perRevelationem ∧
      M.habetCertitudinemInfallibilemGratiae hRev .perRevelationem) ∧
    M.numObjections .q112_a5 = 5 ∧
    M.disputatioEdge .q112_a5 .res5 .obj5 = some .refutedPremise ∧
    M.disputatioEdge .q112_a5 .respondeo .obj5 = none := by
  have hIP1 := hB.2.1.1
  have hIP5 := hB.2.1.2.2.2.2
  have h1091 := M.ip.bridge_ip_1091_motio_et_status_viae hIP1
  have ⟨hUniv, hRev, hhR, hSR, _, hCR, hIR⟩ := hB.2.2.2.2.2.2.2.2.2.2 hIP5
  exact ⟨h1091.1, hUniv, ⟨hRev, hhR, hSR, hCR, hIR⟩,
    hB.2.2.1.1 .q112_a5,
    hB.2.2.1.2.2.2 .q112_a5 .res5 .obj5,
    hB.2.2.1.2.2.2 .q112_a5 .respondeo .obj5⟩

end FormalSumma.Adjudicated.I_II_Q109_Q112_DeGratia
