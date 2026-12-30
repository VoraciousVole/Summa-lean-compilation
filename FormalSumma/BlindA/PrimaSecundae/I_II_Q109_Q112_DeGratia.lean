import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
BlindA pure specification module for *Summa Theologiae* I-II, qq. 109–112 (*De Gratia*):
necessity of grace (q. 109), essence of grace (q. 110), divisions of grace (q. 111),
and cause of grace (q. 112).

All 24 articles carry bilingual provenance docstrings and pure `Prop` thesis signatures
over `SpecI_II_Q109_Q112_DeGratia U`. No proof tactics or placeholders appear in this file.
The cosmological analogy referenced in `I-II.q109.a1` is isolated behind `PhysicalCosmology`
so the core thesis remains invariant across ancient and modern physical models.
Non-bijective *Disputatio* structures for `I-II.q109.a10` and `I-II.q110.a4` are encoded explicitly.
-/

namespace FormalSumma.BlindA.I_II_Q109_Q112_DeGratia

open FormalSumma.Kernel

/-- Moral and salvific condition of created human nature in the treatise on grace. -/
inductive StatusNaturae where
  | naturaIntegra
  | naturaCorrupta
  | naturaReparata
  deriving DecidableEq, Repr

/-- Distinction of truths known by the human intellect (`I-II.q109.a1`). -/
inductive GenusVeri where
  | verumNaturale
  | verumSupernaturale
  deriving DecidableEq, Repr

/-- Respects qualifying good works, love of God, and fulfillment of the Law (`I-II.q109.a2-4`). -/
inductive RespectusOperis where
  | bonumParticulareProportionatum
  | bonumIntegrumProportionatum
  | bonumSupernaturale
  | quoadSubstantiamOperis
  | quoadModumCaritatis
  | dilectioNaturalisAuctoris
  | dilectioBeatificaCaritatis
  deriving DecidableEq, Repr

/-- Threefold defect incurred by mortal sin (`I-II.q109.a7`). -/
inductive DefectusPeccati where
  | maculaAnimae
  | corruptioBoniNaturae
  | reatusPoenaeAeternae
  deriving DecidableEq, Repr

/-- Distinction between mortal and venial sin (`I-II.q109.a8`). -/
inductive GravitasPeccati where
  | peccatumMortaleSingulum
  | peccatumMortaleOmne
  | peccatumVenialeSingulum
  | peccatumVenialeOmne
  deriving DecidableEq, Repr

/-- Threefold sense of perseverance (`I-II.q109.a10`). -/
inductive SensusPerseverantiae where
  | habitusPerseverantiae
  | firmitasPropositiInVia
  | perseverantiaFinalisUsqueAdFinem
  deriving DecidableEq, Repr

/-- Three common significations of `gratia` (`I-II.q110.a1`). -/
inductive AcceptioGratiae where
  | dilectioBenefactoris
  | donumGratisDatum
  | gratiarumActio
  deriving DecidableEq, Repr

/-- First division of grace (`I-II.q111.a1, a5`). -/
inductive SpeciesGratiae where
  | gratiaGratumFaciens
  | gratiaGratisData
  deriving DecidableEq, Repr

/-- Two aspects of sanctifying grace (`I-II.q111.a2`): habitual gift vs. divine moving help. -/
inductive AspectusGratiae where
  | donumHabituale
  | auxiliumMotusDivini
  deriving DecidableEq, Repr

/-- Operating vs. cooperating distinction (`I-II.q111.a2`). -/
inductive ModusOperationisGratiae where
  | gratiaOperans
  | gratiaCooperans
  deriving DecidableEq, Repr

/-- Five ordered effects distinguishing prevenient from subsequent grace (`I-II.q111.a3`). -/
inductive EffectusGratiae where
  | sanari
  | velleBonum
  | efficaciterOperari
  | perseverare
  | pervenireAdGloriam
  deriving DecidableEq, Repr

/-- Ordered position of each effect of sanctifying grace (`I-II.q111.a3`). -/
def ordoEffectus : EffectusGratiae → Nat
  | .sanari              => 1
  | .velleBonum          => 2
  | .efficaciterOperari  => 3
  | .perseverare         => 4
  | .pervenireAdGloriam  => 5

/-- Nine Pauline gifts of gratuitous grace (`I-II.q111.a4`, 1 Cor 12:8–10). -/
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

/-- Three functional requisites organizing the nine gifts of gratuitous grace (`I-II.q111.a4`). -/
inductive RequisitumGratisDatae where
  | plenitudoCognitionis
  | confirmatioDoctrinae
  | conveniensProlatio
  deriving DecidableEq, Repr

/-- Functional assignment of each Pauline gift to its requisite (`I-II.q111.a4`). -/
def requisitumDoni : DonumGratisDatum → RequisitumGratisDatae
  | .fides                   => .plenitudoCognitionis
  | .sermoSapientiae         => .plenitudoCognitionis
  | .sermoScientiae          => .plenitudoCognitionis
  | .operatioVirtutum        => .confirmatioDoctrinae
  | .gratiaSanitatum         => .confirmatioDoctrinae
  | .prophetia               => .confirmatioDoctrinae
  | .discretioSpirituum      => .confirmatioDoctrinae
  | .generaLinguarum         => .conveniensProlatio
  | .interpretatioSermonum   => .conveniensProlatio

/-- Causal mode in the production of grace (`I-II.q112.a1`). -/
inductive ModusCausalitatisGratiae where
  | causaPrincipalis
  | causaInstrumentalis
  deriving DecidableEq, Repr

/-- Respects qualifying equality or inequality of grace (`I-II.q112.a4`). -/
inductive RespectusAequalitatisGratiae where
  | exParteFinisUltimi
  | exParteIntensionisSubiecti
  deriving DecidableEq, Repr

/-- Three ways of knowing whether one possesses grace (`I-II.q112.a5`). -/
inductive ModusCognoscendiGratiam where
  | perRevelationem
  | perCertitudinemDemonstrativam
  | perSignaConiecturalia
  deriving DecidableEq, Repr

/-- Structural link mode inside a Scholastic *Disputatio* reply map. -/
inductive ResponsioModus where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Explicit non-bijective *Disputatio* ledger for `I-II.q109.a10`
(3 OBJ, 1 SC, 2 RES; `OBJ_2` resolved directly in the *respondeo*). -/
structure DisputatioQ109A10 where
  objCount                : Nat
  sedContraCount          : Nat
  resCount                : Nat
  res1ToObj1              : ResponsioModus
  directRespObj2          : ResponsioModus
  res2ToObj3              : ResponsioModus
  res1AnswersObj1         : Prop
  respDirectlyAnswersObj2 : Prop
  res2AnswersObj3         : Prop
  cardinalitas            : objCount = 3 ∧ sedContraCount = 1 ∧ resCount = 2
  mappaExacta             :
    res1ToObj1 = ResponsioModus.refutedPremise ∧
    directRespObj2 = ResponsioModus.directRespondeo ∧
    res2ToObj3 = ResponsioModus.refutedPremise

/-- Explicit non-bijective *Disputatio* ledger for `I-II.q110.a4`
(4 OBJ, 1 SC, 3 RES; `OBJ_2` resolved directly in the *respondeo*). -/
structure DisputatioQ110A4 where
  objCount                : Nat
  sedContraCount          : Nat
  resCount                : Nat
  res1ToObj1              : ResponsioModus
  directRespObj2          : ResponsioModus
  res2ToObj3              : ResponsioModus
  res3ToObj4              : ResponsioModus
  res1DistinguishesObj1   : Prop
  respDirectlyAnswersObj2 : Prop
  res2AnswersObj3         : Prop
  res3AnswersObj4         : Prop
  cardinalitas            : objCount = 4 ∧ sedContraCount = 1 ∧ resCount = 3
  mappaExacta             :
    res1ToObj1 = ResponsioModus.distinguishedSecundumQuid ∧
    directRespObj2 = ResponsioModus.directRespondeo ∧
    res2ToObj3 = ResponsioModus.refutedPremise ∧
    res3ToObj4 = ResponsioModus.refutedPremise

/-- Core specification interface for *ST* I-II, qq. 109–112 (*De Gratia*) over domain `U : Type`.
Integrates kernel distinctions (`QualifiedPred`, `DistinctioReEtRatione`, `CausalitasModus`),
metaphysics (`OntologiaPrima`), modality (`OrdoModalis`), action theory (`StatusViae`, `GenusActus`),
lexicon wrappers (`Esse`, `Natura`, `Essentia`, `Ratio`, `ArticulusId`, `RegestumLogicum`),
and the swappable `PhysicalCosmology` hook. -/
structure SpecI_II_Q109_Q112_DeGratia (U : Type) where
  ontologia          : OntologiaPrima U
  modalitas          : OrdoModalis
  distinctioEntis    : DistinctioReEtRatione U
  distinctioRationis : DistinctioReEtRatione Ratio
  regestum           : RegestumLogicum
  articulusId        : ArticulusId

  /-- Predicate identifying a human person (`persona`), a soul (`anima`), its essence, powers, grace, and virtue. -/
  estPersona         : U → Prop
  estAnima           : U → Prop
  estEssentiaAnimae  : U → U → Prop
  estPotentiaAnimae  : U → U → Prop
  estGratia          : U → Prop
  estVirtusInfusa    : U → Prop
  estDeus            : U → Prop
  estCreatura        : U → Prop
  statusViae         : U → StatusViae
  statusNaturae      : U → StatusNaturae
  genusActus         : U → GenusActus

  /-- Concept-locked wrappers distinguishing `esse`, `essentia`, and `natura` of grace and the soul. -/
  esseGratiae        : U → Esse U
  essentiaAnimaeRef  : U → Essentia U
  naturaAnimaeRef    : U → Natura U
  habetGratiamHab    : U → Prop
  habetAuxiliumMotus : U → Prop
  participatDivNat   : U → Prop
  inestInSubiecto    : U → U → Prop
  subiectumEstQual   : U → Prop
  ponitAliquidInAnim : U → U → Prop
  intentioRecta      : U → Prop

  /-- Cognitive and moral capability predicates for q. 109. -/
  potestCognoscereVerum      : U → GenusVeri → Bool → Bool → Prop
  potestVelleAutFacereBonum  : QualifiedPred U RespectusOperis
  potestFacereSineGratiaHab  : U → RespectusOperis → Prop
  potestFacereSineMotuDiv    : U → RespectusOperis → Prop
  potestDiligereDeumSuperOmn : U → RespectusOperis → Bool → Prop
  potestObservareLegem       : U → RespectusOperis → Bool → Prop
  potestMereriVitamAeternam  : U → Bool → Prop
  potestPraeparareSeAdGrat   : U → Bool → Bool → Prop
  potestResurgereAPeccato    : U → Bool → Prop
  reparatDefectumPeccati     : U → DefectusPeccati → Bool → Prop
  cessatActumPeccatiSingulum : QualifiedPred U DefectusPeccati
  potestVitarePeccatum       : U → GravitasPeccati → Bool → Bool → Prop
  indigetAuxilioUlteriore    : U → Prop
  potestPerseverare          : U → SensusPerseverantiae → Bool → Prop

  /-- Essence of grace predicates for q. 110. -/
  significatGratiam          : U → AcceptioGratiae → Prop
  dilectioDeiEstEffectiva    : U → U → Prop
  estSubstantia              : U → Prop
  estAccidens                : U → Prop
  estPrimaSpeciesQualitatis  : U → Prop
  estHabitusEntitativus      : U → Prop
  estHabitusOperativus       : U → Prop
  virtusFluitAGratia         : U → U → Prop

  /-- Divisions of grace predicates for q. 111. -/
  estSpeciesGratiae          : U → SpeciesGratiae → Prop
  ordinatAdFinemUltimum      : U → Prop
  ordinatAdBonumCommune      : U → Prop
  divisioGratiaeConveniens   : Prop
  operatioGratiae            : U → AspectusGratiae → ModusOperationisGratiae → Prop
  mentisMotus                : U → ModusOperationisGratiae → Prop
  effectusGratiaeHabet       : U → EffectusGratiae → Prop
  ratioPraeveniens           : U → EffectusGratiae → EffectusGratiae → Ratio
  ratioSubsequens            : U → EffectusGratiae → EffectusGratiae → Ratio
  estPraeveniensRespectu     : U → EffectusGratiae → EffectusGratiae → Prop
  estSubsequensRespectu      : U → EffectusGratiae → EffectusGratiae → Prop
  donumGratisDatumValidum    : DonumGratisDatum → Prop
  satisfacitRequisitum       : RequisitumGratisDatae → Prop
  nobiliorSimpliciter        : U → U → Prop

  /-- Cause, preparation, modality, intensity, and knowledge of grace for q. 112. -/
  causatGratiam              : U → U → ModusCausalitatisGratiae → CausalitasModus → Prop
  praeparatioRequir          : U → AspectusGratiae → Prop
  praeparatioPerLiberumArb   : U → Prop
  deusMovetAdPraeparationem  : U → Prop
  conferturGratia            : U → Prop
  aequalitasGratiae          : QualifiedPred U RespectusAequalitatisGratiae
  gradusParticipationis      : U → U → Nat
  dispensatioDivinaMensura   : U → Prop
  scitSeHabereGratiam        : U → ModusCognoscendiGratiam → Prop
  revelatioSpecialis         : U → Prop
  signaConiecturaliaHabet    : U → Prop

  /-- Cosmological analogy hook isolating ancient physics in `I-II.q109.a1`. -/
  exemplumMotusCaelestis     : PhysicalCosmology → Prop

  /-- Explicit non-bijective *Disputatio* ledgers (`I-II.q109.a10`, `I-II.q110.a4`). -/
  disputatioQ109A10          : DisputatioQ109A10
  disputatioQ110A4           : DisputatioQ110A4

  /-- Structural compatibility tying `ontologia`, `distinctioEntis`, and `regestum`. -/
  deusEstActusPurus          : ∀ g, estDeus g → ontologia.gradus g = GradusEntis.actusPurusDeus
  gratiaEstAccidensInhaerens :
    ∀ g, estGratia g → ontologia.gradus g = GradusEntis.accidensInhaerens
  causaNonAgatUltraSpeciem   :
    ∀ c g, estCreatura c → estGratia g →
      ¬ causatGratiam c g ModusCausalitatisGratiae.causaPrincipalis CausalitasModus.perSe
  regestumRectum             : regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE

/-! ## Question 109: De necessitate gratiae -/

/--
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura", "CorpusCaeleste", "Ratio", "Esse"]
@english_summary "Man can know natural truths without superadded habitual grace, though never without God's general moving help; supernatural truths require an added illumination of grace, independent of medieval celestial-body physics."
-/
def thesis_I_II_q109_a1 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (C : PhysicalCosmology) (h : U),
    S.estPersona h →
    (S.exemplumMotusCaelestis C →
      S.potestCognoscereVerum h GenusVeri.verumNaturale false true) ∧
    S.potestCognoscereVerum h GenusVeri.verumNaturale false true ∧
    ¬ S.potestCognoscereVerum h GenusVeri.verumNaturale false false ∧
    ¬ S.potestCognoscereVerum h GenusVeri.verumSupernaturale false true ∧
    S.potestCognoscereVerum h GenusVeri.verumSupernaturale true true

/--
@provenance st_id="I-II.q109.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Simpliciter", "Motus", "Habitus"]
@english_summary "In intact nature man can do proportionate natural good without habitual grace (not without divine motion) but not supernatural good; in corrupted nature he can do particular proportionate goods secundum quid but neither the whole connatural good simpliciter nor supernatural good without grace."
-/
def thesis_I_II_q109_a2 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (h : U), S.estPersona h →
    (S.statusNaturae h = StatusNaturae.naturaIntegra →
      S.potestFacereSineGratiaHab h RespectusOperis.bonumIntegrumProportionatum ∧
      ¬ S.potestFacereSineMotuDiv h RespectusOperis.bonumIntegrumProportionatum ∧
      ¬ S.potestFacereSineGratiaHab h RespectusOperis.bonumSupernaturale) ∧
    (S.statusNaturae h = StatusNaturae.naturaCorrupta →
      ¬ S.potestVelleAutFacereBonum.simpliciter h ∧
      S.potestVelleAutFacereBonum.secundumQuid RespectusOperis.bonumParticulareProportionatum h ∧
      ¬ S.potestFacereSineGratiaHab h RespectusOperis.bonumIntegrumProportionatum ∧
      ¬ S.potestFacereSineGratiaHab h RespectusOperis.bonumSupernaturale)

/--
@provenance st_id="I-II.q109.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "BonumCommune", "Simpliciter", "Virtus"]
@english_summary "In intact nature man could love God above all things naturally without habitual grace, though not in corrupted nature without healing grace; beatific love of charity requires grace in both states."
-/
def thesis_I_II_q109_a3 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (h : U), S.estPersona h →
    (S.statusNaturae h = StatusNaturae.naturaIntegra →
      S.potestDiligereDeumSuperOmn h RespectusOperis.dilectioNaturalisAuctoris false ∧
      ¬ S.potestDiligereDeumSuperOmn h RespectusOperis.dilectioBeatificaCaritatis false) ∧
    (S.statusNaturae h = StatusNaturae.naturaCorrupta →
      ¬ S.potestDiligereDeumSuperOmn h RespectusOperis.dilectioNaturalisAuctoris false ∧
      S.potestDiligereDeumSuperOmn h RespectusOperis.dilectioNaturalisAuctoris true ∧
      ¬ S.potestDiligereDeumSuperOmn h RespectusOperis.dilectioBeatificaCaritatis false)

/--
@provenance st_id="I-II.q109.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Intentio", "Virtus", "Ratio"]
@english_summary "In intact nature man could fulfill the commandments as to substance without habitual grace, but not in corrupted nature; fulfilling them as to the mode of charity requires grace in every state."
-/
def thesis_I_II_q109_a4 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (h : U), S.estPersona h →
    (S.statusNaturae h = StatusNaturae.naturaIntegra →
      S.potestObservareLegem h RespectusOperis.quoadSubstantiamOperis false ∧
      ¬ S.potestObservareLegem h RespectusOperis.quoadModumCaritatis false) ∧
    (S.statusNaturae h = StatusNaturae.naturaCorrupta →
      ¬ S.potestObservareLegem h RespectusOperis.quoadSubstantiamOperis false ∧
      ¬ S.potestObservareLegem h RespectusOperis.quoadModumCaritatis false ∧
      (S.habetGratiamHab h →
        S.intentioRecta h →
        S.potestObservareLegem h RespectusOperis.quoadModumCaritatis true))

/--
@provenance st_id="I-II.q109.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Participatio", "Virtus"]
@english_summary "Eternal life exceeds the proportion of created nature, so neither in intact nor in corrupted nature can man merit everlasting life without superadded grace."
-/
def thesis_I_II_q109_a5 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (h : U), S.estPersona h →
    ¬ S.potestMereriVitamAeternam h false ∧
    (S.habetGratiamHab h → S.potestMereriVitamAeternam h true)

/--
@provenance st_id="I-II.q109.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Habitus", "GratiaOperans"]
@english_summary "Preparing the human will for habitual grace does not require a prior habitual gift (avoiding infinite regress), yet strictly requires God's gratuitous moving help turning the soul to Him."
-/
def thesis_I_II_q109_a6 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (h : U), S.estPersona h →
    S.potestPraeparareSeAdGrat h false true ∧
    ¬ S.potestPraeparareSeAdGrat h false false

/--
@provenance st_id="I-II.q109.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PeccatumMortale", "Simpliciter", "Natura"]
@english_summary "Man cannot rise from sin simpliciter without grace restoring the soul's comeliness, corrupted natural good, and debt of eternal punishment, though secundum quid free will can cease an individual sinful act."
-/
def thesis_I_II_q109_a7 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (h : U), S.estPersona h →
    ¬ S.potestResurgereAPeccato h false ∧
    ¬ S.reparatDefectumPeccati h DefectusPeccati.maculaAnimae false ∧
    ¬ S.reparatDefectumPeccati h DefectusPeccati.corruptioBoniNaturae false ∧
    ¬ S.reparatDefectumPeccati h DefectusPeccati.reatusPoenaeAeternae false ∧
    (¬ S.cessatActumPeccatiSingulum.simpliciter h ∧
      S.cessatActumPeccatiSingulum.secundumQuid DefectusPeccati.maculaAnimae h) ∧
    S.potestResurgereAPeccato h true

/--
@provenance st_id="I-II.q109.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PeccatumMortale", "Natura", "Motus"]
@english_summary "In intact nature man could avoid all sin with divine motion; in corrupted nature prior to healing he cannot avoid all mortal sin, and after habitual grace he can avoid all mortal sin and individual venial sins but not all venial sins collectively."
-/
def thesis_I_II_q109_a8 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (h : U), S.estPersona h →
    (S.statusNaturae h = StatusNaturae.naturaIntegra →
      S.potestVitarePeccatum h GravitasPeccati.peccatumMortaleOmne false true ∧
      S.potestVitarePeccatum h GravitasPeccati.peccatumVenialeOmne false true ∧
      ¬ S.potestVitarePeccatum h GravitasPeccati.peccatumMortaleOmne false false) ∧
    (S.statusNaturae h = StatusNaturae.naturaCorrupta →
      ¬ S.potestVitarePeccatum h GravitasPeccati.peccatumMortaleOmne false true ∧
      S.potestVitarePeccatum h GravitasPeccati.peccatumMortaleSingulum false true) ∧
    (S.statusNaturae h = StatusNaturae.naturaReparata →
      S.potestVitarePeccatum h GravitasPeccati.peccatumMortaleOmne true true ∧
      S.potestVitarePeccatum h GravitasPeccati.peccatumVenialeSingulum true true ∧
      ¬ S.potestVitarePeccatum h GravitasPeccati.peccatumVenialeOmne true true)

/--
@provenance st_id="I-II.q109.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Motus", "GratiaCooperans"]
@english_summary "Even after receiving habitual grace, man in this life still requires further divine moving help (auxilium) to do good and avoid sin, both because every creature needs divine motion and because of remaining infirmity and ignorance."
-/
def thesis_I_II_q109_a9 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (h : U), S.estPersona h →
    S.statusViae h = StatusViae.inVia →
    S.habetGratiamHab h →
    S.indigetAuxilioUlteriore h ∧
    ¬ S.potestVitarePeccatum h GravitasPeccati.peccatumMortaleOmne true false

/--
@provenance st_id="I-II.q109.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Motus", "PeccatumMortale"]
@english_summary "Non-bijective article (OBJ_2 resolved directly in respondeo): distinguishing three senses of perseverance, a justified man possesses the habit and firmness of purpose yet still needs a special gratuitous divine help to attain final perseverance to the end of life."
-/
def thesis_I_II_q109_a10 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  (S.disputatioQ109A10.objCount = 3 ∧
   S.disputatioQ109A10.sedContraCount = 1 ∧
   S.disputatioQ109A10.resCount = 2) ∧
  (S.disputatioQ109A10.res1ToObj1 = ResponsioModus.refutedPremise ∧
   S.disputatioQ109A10.directRespObj2 = ResponsioModus.directRespondeo ∧
   S.disputatioQ109A10.res2ToObj3 = ResponsioModus.refutedPremise) ∧
  S.disputatioQ109A10.res1AnswersObj1 ∧
  S.disputatioQ109A10.respDirectlyAnswersObj2 ∧
  S.disputatioQ109A10.res2AnswersObj3 ∧
  ∀ (h : U), S.estPersona h →
    S.statusViae h = StatusViae.inVia →
    S.habetGratiamHab h →
    S.potestPerseverare h SensusPerseverantiae.habitusPerseverantiae true ∧
    S.potestPerseverare h SensusPerseverantiae.firmitasPropositiInVia true ∧
    ¬ S.potestPerseverare h SensusPerseverantiae.perseverantiaFinalisUsqueAdFinem false ∧
    S.potestPerseverare h SensusPerseverantiae.perseverantiaFinalisUsqueAdFinem true

/-! ## Question 110: De essentia gratiae Dei -/

/--
@provenance st_id="I-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Esse", "Ratio", "Persona"]
@english_summary "Because God's love is effective rather than presupposing goodness in the beloved, sanctifying grace really posits a supernatural reality within the soul rather than remaining merely an extrinsic divine favor."
-/
def thesis_I_II_q110_a1 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (d h g : U), S.estDeus d → S.estPersona h → S.estGratia g →
    S.significatGratiam g AcceptioGratiae.dilectioBenefactoris ∧
    S.significatGratiam g AcceptioGratiae.donumGratisDatum ∧
    S.dilectioDeiEstEffectiva d h ∧
    S.ponitAliquidInAnim g h

/--
@provenance st_id="I-II.q110.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Essentia", "Natura"]
@english_summary "Habitual grace is not a substance but an inherent accident belonging to the first species of quality (a habitual gift perfecting the soul), distinct from transient divine motion."
-/
def thesis_I_II_q110_a2 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (g : U), S.estGratia g →
    ¬ S.estSubstantia g ∧
    S.estAccidens g ∧
    S.subiectumEstQual g ∧
    S.estPrimaSpeciesQualitatis g ∧
    S.ontologia.gradus g = GradusEntis.accidensInhaerens

/--
@provenance st_id="I-II.q110.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Habitus", "Participatio", "Natura", "Esse"]
@english_summary "Grace and infused virtue are really distinct (not merely conceptually distinct): grace is an entitative habit participating in the divine nature from which operative infused virtues flow."
-/
def thesis_I_II_q110_a3 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (g v : U), S.estGratia g → S.estVirtusInfusa v →
    ¬ S.distinctioEntis.idemRe g v ∧
    S.estHabitusEntitativus g ∧
    S.estHabitusOperativus v ∧
    S.participatDivNat g ∧
    S.virtusFluitAGratia v g ∧
    S.participatDivNat (S.esseGratiae g).actus

/--
@provenance st_id="I-II.q110.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Essentia", "Virtus", "Esse", "Natura"]
@english_summary "Non-bijective article (OBJ_2 resolved directly in respondeo): because grace is prior to and really distinct from operative virtue, its subject is the essence of the soul rather than any single power of the soul."
-/
def thesis_I_II_q110_a4 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  (S.disputatioQ110A4.objCount = 4 ∧
   S.disputatioQ110A4.sedContraCount = 1 ∧
   S.disputatioQ110A4.resCount = 3) ∧
  (S.disputatioQ110A4.res1ToObj1 = ResponsioModus.distinguishedSecundumQuid ∧
   S.disputatioQ110A4.directRespObj2 = ResponsioModus.directRespondeo ∧
   S.disputatioQ110A4.res2ToObj3 = ResponsioModus.refutedPremise ∧
   S.disputatioQ110A4.res3ToObj4 = ResponsioModus.refutedPremise) ∧
  S.disputatioQ110A4.res1DistinguishesObj1 ∧
  S.disputatioQ110A4.respDirectlyAnswersObj2 ∧
  S.disputatioQ110A4.res2AnswersObj3 ∧
  S.disputatioQ110A4.res3AnswersObj4 ∧
  ∀ (a e p g : U),
    S.estAnima a → S.estEssentiaAnimae e a → S.estPotentiaAnimae p a → S.estGratia g →
    (S.essentiaAnimaeRef a).forma = e ∧
    (S.naturaAnimaeRef a).principium = e ∧
    S.inestInSubiecto g e ∧
    ¬ S.inestInSubiecto g p

/-! ## Question 111: De divisione gratiae -/

/--
@provenance st_id="I-II.q111.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "BonumCommune", "Conveniens", "Persona"]
@english_summary "Grace is fittingly divided into sanctifying grace (gratia gratum faciens), uniting the person directly to God, and gratuitous grace (gratia gratis data), enabling one person to cooperate toward the salvation of others."
-/
def thesis_I_II_q111_a1 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  S.modalitas.conveniens S.divisioGratiaeConveniens ∧
  ∀ (g : U), S.estGratia g →
    (S.estSpeciesGratiae g SpeciesGratiae.gratiaGratumFaciens ∨
     S.estSpeciesGratiae g SpeciesGratiae.gratiaGratisData) ∧
    (S.estSpeciesGratiae g SpeciesGratiae.gratiaGratumFaciens → S.ordinatAdFinemUltimum g) ∧
    (S.estSpeciesGratiae g SpeciesGratiae.gratiaGratisData → S.ordinatAdBonumCommune g)

/--
@provenance st_id="I-II.q111.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "GratiaOperans", "GratiaCooperans", "Habitus", "Motus"]
@english_summary "Both as divine motion and as habitual gift, sanctifying grace is fittingly divided into operating grace (where God alone acts or heals/justifies) and cooperating grace (where the moved will also acts toward meritorious works)."
-/
def thesis_I_II_q111_a2 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (h g : U), S.estPersona h → S.estGratia g →
    S.estSpeciesGratiae g SpeciesGratiae.gratiaGratumFaciens →
    (S.operatioGratiae g AspectusGratiae.auxiliumMotusDivini ModusOperationisGratiae.gratiaOperans ∧
     S.operatioGratiae g AspectusGratiae.auxiliumMotusDivini ModusOperationisGratiae.gratiaCooperans ∧
     S.operatioGratiae g AspectusGratiae.donumHabituale ModusOperationisGratiae.gratiaOperans ∧
     S.operatioGratiae g AspectusGratiae.donumHabituale ModusOperationisGratiae.gratiaCooperans ∧
     (S.mentisMotus h ModusOperationisGratiae.gratiaOperans →
       S.genusActus h = GenusActus.actusHumanus) ∧
     (S.mentisMotus h ModusOperationisGratiae.gratiaCooperans →
       S.genusActus h = GenusActus.actusHumanus))

/--
@provenance st_id="I-II.q111.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Ratio", "Motus", "Conveniens"]
@english_summary "Sanctifying grace divides into prevenient and subsequent grace not by distinct essences but by conceptual relation across five ordered effects: healing, willing good, effective action, perseverance, and attainment of glory."
-/
def thesis_I_II_q111_a3 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (g : U) (e1 e2 : EffectusGratiae),
    S.estGratia g →
    S.estSpeciesGratiae g SpeciesGratiae.gratiaGratumFaciens →
    S.effectusGratiaeHabet g e1 →
    S.effectusGratiaeHabet g e2 →
    ordoEffectus e1 < ordoEffectus e2 →
    S.distinctioEntis.idemRe g g ∧
    S.distinctioRationis.differensRatione
      (S.ratioPraeveniens g e1 e2) (S.ratioSubsequens g e1 e2) ∧
    S.estPraeveniensRespectu g e1 e2 ∧
    S.estSubsequensRespectu g e2 e1

/--
@provenance st_id="I-II.q111.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Conveniens", "BonumCommune", "Ratio"]
@english_summary "The Apostle's ninefold enumeration of gratuitous grace fittingly encompasses three requisites for instructing others in divine things: fullness of knowledge, confirmation of doctrine, and fitting utterance."
-/
def thesis_I_II_q111_a4 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  (∀ (d : DonumGratisDatum), S.donumGratisDatumValidum d ∧ S.satisfacitRequisitum (requisitumDoni d)) ∧
  S.satisfacitRequisitum RequisitumGratisDatae.plenitudoCognitionis ∧
  S.satisfacitRequisitum RequisitumGratisDatae.confirmatioDoctrinae ∧
  S.satisfacitRequisitum RequisitumGratisDatae.conveniensProlatio

/--
@provenance st_id="I-II.q111.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Simpliciter", "BonumCommune", "Virtus"]
@english_summary "Sanctifying grace is simply nobler than gratuitous grace because it orders man directly to the ultimate end (union with God), whereas gratuitous grace orders man to preparatory means helping others toward that end."
-/
def thesis_I_II_q111_a5 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (gf gd : U),
    S.estGratia gf → S.estGratia gd →
    S.estSpeciesGratiae gf SpeciesGratiae.gratiaGratumFaciens →
    S.estSpeciesGratiae gd SpeciesGratiae.gratiaGratisData →
    S.ordinatAdFinemUltimum gf ∧
    S.ordinatAdBonumCommune gd ∧
    S.nobiliorSimpliciter gf gd ∧
    ¬ S.nobiliorSimpliciter gd gf

/-! ## Question 112: De causa gratiae -/

/--
@provenance st_id="I-II.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Participatio", "Natura", "Essentia"]
@english_summary "Because nothing can act beyond its species and grace is a participation in the divine nature, God alone is the principal efficient cause of grace; creatures can participate at most instrumentally."
-/
def thesis_I_II_q112_a1 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (d c g : U),
    S.estDeus d → S.estCreatura c → S.estGratia g →
    S.participatDivNat g ∧
    S.causatGratiam d g ModusCausalitatisGratiae.causaPrincipalis CausalitasModus.perSe ∧
    ¬ S.causatGratiam c g ModusCausalitatisGratiae.causaPrincipalis CausalitasModus.perSe ∧
    (S.causatGratiam c g ModusCausalitatisGratiae.causaInstrumentalis CausalitasModus.perSe →
      S.ontologia.gradus d = GradusEntis.actusPurusDeus)

/--
@provenance st_id="I-II.q112.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Motus", "GratiaOperans"]
@english_summary "A disposition through free will is required on man's part for the ordinary reception of habitual grace, whereas no prior disposition is required for God's operating motion that itself produces the preparation."
-/
def thesis_I_II_q112_a2 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (h : U), S.estPersona h →
    S.praeparatioRequir h AspectusGratiae.donumHabituale ∧
    ¬ S.praeparatioRequir h AspectusGratiae.auxiliumMotusDivini

/--
@provenance st_id="I-II.q112.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Conveniens", "Natura"]
@english_summary "As proceeding from free will alone, human preparation imposes no necessity on God to grant grace; considered as moved by God Himself, grace follows with suppositional necessity (infallible divine ordination), not absolute necessity."
-/
def thesis_I_II_q112_a3 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (h : U), S.estPersona h →
    (S.praeparatioPerLiberumArb h →
      ¬ S.modalitas.necessariumAbsolute (S.conferturGratia h)) ∧
    (S.deusMovetAdPraeparationem h →
      S.modalitas.necessariumExSuppositione (S.conferturGratia h) ∧
      ¬ S.modalitas.necessariumAbsolute (S.conferturGratia h))

/--
@provenance st_id="I-II.q112.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Participatio", "Simpliciter", "Habitus"]
@english_summary "Grace is not equal in all recipients simpliciter: though equal secundum quid with respect to its end (union with God), it varies in intensity according to the recipient's participation and primarily God's free measure of dispensation."
-/
def thesis_I_II_q112_a4 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  (∀ (h : U), S.estPersona h →
    S.habetGratiamHab h →
    S.aequalitasGratiae.secundumQuid RespectusAequalitatisGratiae.exParteFinisUltimi h ∧
    ¬ S.aequalitasGratiae.simpliciter h) ∧
  (∃ (h1 h2 g1 g2 : U),
    S.estPersona h1 ∧ S.estPersona h2 ∧
    S.estGratia g1 ∧ S.estGratia g2 ∧
    S.dispensatioDivinaMensura h1 ∧
    S.dispensatioDivinaMensura h2 ∧
    S.gradusParticipationis h1 g1 ≠ S.gradusParticipationis h2 g2)

/--
@provenance st_id="I-II.q112.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Intentio", "PeccatumMortale", "Ratio", "Persona"]
@english_summary "A person cannot know with demonstrative certainty that he possesses grace by himself; he can know it with certainty only by special divine revelation, or imperfectly by conjectural signs."
-/
def thesis_I_II_q112_a5 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ (h : U), S.estPersona h →
    S.statusViae h = StatusViae.inVia →
    ¬ S.scitSeHabereGratiam h ModusCognoscendiGratiam.perCertitudinemDemonstrativam ∧
    (S.revelatioSpecialis h →
      S.scitSeHabereGratiam h ModusCognoscendiGratiam.perRevelationem) ∧
    (S.signaConiecturaliaHabet h →
      S.scitSeHabereGratiam h ModusCognoscendiGratiam.perSignaConiecturalia)

end FormalSumma.BlindA.I_II_Q109_Q112_DeGratia
