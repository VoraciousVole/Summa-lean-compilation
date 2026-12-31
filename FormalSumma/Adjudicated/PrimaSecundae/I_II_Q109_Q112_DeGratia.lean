import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q109_Q112_DeGratia

/-!
Adjudicated formalization of *Summa Theologiae* I-II, qq. 109–112 (*De Gratia*):
  - q. 109 (aa. 1–10): Necessity of grace (`q. 109, a. 1` cosmology-isolated; `q. 109, a. 10` non-bijective Disputatio)
  - q. 110 (aa. 1–4):  Essence of grace (`q. 110, a. 4` non-bijective Disputatio)
  - q. 111 (aa. 1–5):  Divisions of grace
  - q. 112 (aa. 1–5):  Cause of grace

Reconciles `BlindA` and `BlindB` over an open, mutant-friendly state record
`I_II_Q109_Q112_DeGratiaState` carrying `ImplicitPremisesI_II_Q109_Q112_DeGratia` (`IP-1091`..`IP-1095`),
without importing `BlindA`, `BlindB`, `Models`, or `Mutants`.

Register: `S3_ACTION_LAW_VIRTUE` | Authorship: `AUTHENTIC_ST` | Articles: 24.
-/

namespace FormalSumma.Adjudicated.I_II_Q109_Q112_DeGratia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q109_Q112_DeGratia

/-! ### Reconciled Domain Types & Non-Bijective *Disputatio* Maps -/

/-- Moral and salvific state of human nature across the treatise on grace. -/
inductive StatusNaturae where
  | naturaIntegra
  | naturaCorrupta
  | naturaReparata
  deriving DecidableEq, Repr

/-- Order of truth knowable by a created intellect (`I-II.q109.a1`). -/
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

/-- Threefold detriment incurred by mortal sin (`I-II.q109.a7`). -/
inductive DefectusPeccati where
  | maculaAnimae
  | corruptioBoniNaturae
  | reatusPoenaeAeternae
  deriving DecidableEq, Repr

/-- Distinction separating single-act cessation from repairing sin's threefold detriment (`I-II.q109.a7`). -/
inductive RespectusCessationisPeccati where
  | cessatioActusSinguli
  | reparatioDefectus
  deriving DecidableEq, Repr

/-- Gravitas and quantification of sins avoided (`I-II.q109.a8`). -/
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
  | perseverantiaFinalis
  deriving DecidableEq, Repr

/-- Three common significations of `gratia` (`I-II.q110.a1`). -/
inductive AcceptioGratiae where
  | dilectioBenefactoris
  | donumGratisDatum
  | gratiarumActio
  deriving DecidableEq, Repr

/-- Subject distinction inside the soul: `essentiaAnimae` vs. operative `potentiaAnimae` (`I-II.q110.a4`). -/
inductive SubiectumInAnima where
  | essentiaAnimae
  | potentiaAnimae
  deriving DecidableEq, Repr

/-- Primary teleological division of grace (`I-II.q111.a1`, `I-II.q111.a5`). -/
inductive SpeciesGratiae where
  | gratiaGratumFaciens
  | gratiaGratisData
  deriving DecidableEq, Repr

/-- Twofold aspect of sanctifying grace: divine moving help vs. habitual gift (`I-II.q111.a2`, `I-II.q112.a2`). -/
inductive AspectusGratiae where
  | auxiliumMotusDivini
  | donumHabituale
  deriving DecidableEq, Repr

/-- Operating vs. cooperating conceptual ratio of grace (`I-II.q111.a2`). -/
inductive ModusOperationisGratiae where
  | gratiaOperans
  | gratiaCooperans
  deriving DecidableEq, Repr

/-- Five ordered effects distinguishing prevenient from subsequent grace (`I-II.q111.a3`). -/
inductive EffectusGratiae where
  | sanatioAnimae
  | velleBonum
  | efficaciterOperari
  | perseverareInBono
  | pervenireAdGloriam
  deriving DecidableEq, Repr

/-- Canonical ordinal rank of the five effects of sanctifying grace (`I-II.q111.a3`). -/
def ordoEffectus : EffectusGratiae → Nat
  | .sanatioAnimae      => 1
  | .velleBonum         => 2
  | .efficaciterOperari => 3
  | .perseverareInBono  => 4
  | .pervenireAdGloriam => 5

/-- Nine Pauline gifts of gratuitous grace (`I-II.q111.a4`, 1 Cor. 12:8–10). -/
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
inductive OfficiumCharismatis where
  | plenitudoCognitionis
  | confirmatioDoctrinae
  | conveniensProlatio
  deriving DecidableEq, Repr

/-- Assignment of each Pauline gift to its ministerial requisite (`I-II.q111.a4`). -/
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

/-- Three modes of knowing whether one possesses grace (`I-II.q112.a5`). -/
inductive ModusCognoscendiGratiam where
  | perRevelationem
  | perCertitudinemDemonstrativam
  | perSignaConiecturalia
  deriving DecidableEq, Repr

/-- Classification of *Disputatio* reply links (`refutedPremise`, `distinguishedSecundumQuid`, `directRespondeo`). -/
inductive ResponsioModus where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Objections of `I-II.q109.a10` (3 OBJ). -/
inductive Obj_q109_a10 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Explicit replies (*ad*) of `I-II.q109.a10` (2 RES). -/
inductive Res_q109_a10 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Open data record for the non-bijective *Disputatio* of `I-II.q109.a10`
(3 OBJ, 1 SC, 2 RES; `OBJ_2` answered directly in *respondeo*). -/
structure DisputatioQ109A10 where
  numObj                  : Nat
  numSc                   : Nat
  numRes                  : Nat
  targetOf                : Res_q109_a10 → Obj_q109_a10
  modeOfObj               : Obj_q109_a10 → ResponsioModus
  res1AnswersObj1         : Prop
  respDirectlyAnswersObj2 : Prop
  res2AnswersObj3         : Prop

/-- Soundness predicate for `I-II.q109.a10` non-bijective *Disputatio* structure. -/
def DisputatioQ109A10Sound (D : DisputatioQ109A10) : Prop :=
  D.numObj = 3 ∧
  D.numSc = 1 ∧
  D.numRes = 2 ∧
  D.targetOf .res1 = .obj1 ∧
  D.modeOfObj .obj1 = .refutedPremise ∧
  D.targetOf .res2 = .obj3 ∧
  D.modeOfObj .obj3 = .refutedPremise ∧
  D.modeOfObj .obj2 = .directRespondeo ∧
  (∀ r : Res_q109_a10, D.targetOf r ≠ .obj2) ∧
  D.res1AnswersObj1 ∧
  D.respDirectlyAnswersObj2 ∧
  D.res2AnswersObj3

/-- Objections of `I-II.q110.a4` (4 OBJ). -/
inductive Obj_q110_a4 where
  | obj1 | obj2 | obj3 | obj4
  deriving DecidableEq, Repr

/-- Explicit replies (*ad*) of `I-II.q110.a4` (3 RES). -/
inductive Res_q110_a4 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Open data record for the non-bijective *Disputatio* of `I-II.q110.a4`
(4 OBJ, 1 SC, 3 RES; `OBJ_2` answered directly in *respondeo*). -/
structure DisputatioQ110A4 where
  numObj                  : Nat
  numSc                   : Nat
  numRes                  : Nat
  targetOf                : Res_q110_a4 → Obj_q110_a4
  modeOfObj               : Obj_q110_a4 → ResponsioModus
  res1DistinguishesObj1   : Prop
  respDirectlyAnswersObj2 : Prop
  res2AnswersObj3         : Prop
  res3AnswersObj4         : Prop

/-- Soundness predicate for `I-II.q110.a4` non-bijective *Disputatio* structure. -/
def DisputatioQ110A4Sound (D : DisputatioQ110A4) : Prop :=
  D.numObj = 4 ∧
  D.numSc = 1 ∧
  D.numRes = 3 ∧
  D.targetOf .res1 = .obj1 ∧
  D.modeOfObj .obj1 = .distinguishedSecundumQuid ∧
  D.targetOf .res2 = .obj3 ∧
  D.modeOfObj .obj3 = .refutedPremise ∧
  D.targetOf .res3 = .obj4 ∧
  D.modeOfObj .obj4 = .refutedPremise ∧
  D.modeOfObj .obj2 = .directRespondeo ∧
  (∀ r : Res_q110_a4, D.targetOf r ≠ .obj2) ∧
  D.res1DistinguishesObj1 ∧
  D.respDirectlyAnswersObj2 ∧
  D.res2AnswersObj3 ∧
  D.res3AnswersObj4

/-! ### Open Adjudicated State Record & Restrictive `RespondeoBody` -/

/-- Open, proof-free record capturing every key Aquinas thesis across *ST* I-II, qq. 109–112
together with `ip : ImplicitPremisesI_II_Q109_Q112_DeGratia`, swappable `PhysicalCosmology` hooks,
kernel modal/distinction carriers, and explicit non-bijective *Disputatio* ledgers (`I-II.q109.a10`,
`I-II.q110.a4`). Individual fields may be mutated independently for counterfeit-satisfiability tests. -/
structure I_II_Q109_Q112_DeGratiaState where
  ip                 : ImplicitPremisesI_II_Q109_Q112_DeGratia
  regestum           : RegestumLogicum
  modalitas          : OrdoModalis
  distinctioRationis : DistinctioReEtRatione Ratio
  ratioOperans       : Ratio
  ratioCooperans     : Ratio
  ratioPraeveniens   : Ratio
  ratioSubsequens    : Ratio

  -- I-II.q109.a1 [PHYS]: knowledge of truth & physics-invariant divine motion
  q109a1_lumenNaturaleIntellectus          : Prop
  q109a1_cognoscitVerumNaturaleSineHabitu  : Prop
  q109a1_cognoscitVerumNaturaleSineMotu    : Prop
  q109a1_cognoscitVerumSupernatSineGratia  : Prop
  q109a1_cognoscitVerumSupernatCumGratia   : Prop
  q109a1_requiritMotumDivinum              : PhysicalCosmology → Prop
  q109a1_exemplumMotusCaelestis            : PhysicalCosmology → Prop

  -- I-II.q109.a2: willing or doing any good without grace
  q109a2_integra_bonumTotaleSineHabitu     : Prop
  q109a2_integra_bonumTotaleSineMotu       : Prop
  q109a2_integra_bonumSupernatSineGratia   : Prop
  q109a2_bonumSineHabitu                   : QualifiedPred StatusNaturae RespectusOperis
  q109a2_corrupta_requiritGratiamSanantem  : Prop
  q109a2_corrupta_requiritGratiamElev      : Prop

  -- I-II.q109.a3: loving God above all things
  q109a3_integra_dilectioNaturalisSineG    : Prop
  q109a3_integra_dilectioCaritatisSineG    : Prop
  q109a3_corrupta_dilectioNaturalisSineG   : Prop
  q109a3_corrupta_dilectioNaturalisCumG    : Prop
  q109a3_corrupta_dilectioCaritatisSineG   : Prop
  q109a3_requiritGratiamProCaritate        : Prop

  -- I-II.q109.a4: fulfilling the commandments of the Law
  q109a4_integra_substantiaSineGratia      : Prop
  q109a4_integra_modusCaritatisSineGratia  : Prop
  q109a4_corrupta_substantiaSineGratia     : Prop
  q109a4_corrupta_modusCaritatisSineGratia : Prop
  q109a4_cumGratiaEtRectaIntentioneModus   : Prop
  q109a4_implereExCaritateRequiritGratiam  : Prop

  -- I-II.q109.a5: meriting everlasting life
  q109a5_vitaAeternaExceditNaturam         : Prop
  q109a5_integra_mereturSineGratia         : Prop
  q109a5_corrupta_mereturSineGratia        : Prop
  q109a5_cumGratia_mereturVitamAeternam    : Prop

  -- I-II.q109.a6: preparing oneself for grace without infinite regress
  q109a6_praeparatioSineHabituPriori       : Prop
  q109a6_praeparatioSineAuxilioMovente     : Prop
  q109a6_auxiliumMovensNecessarium         : Prop
  q109a6_vitaturRegressusAdInfinitum       : Prop

  -- I-II.q109.a7: rising from sin (threefold detriment vs. single-act cessation)
  q109a7_resurgitSineGratia                : Prop
  q109a7_resurgitCumGratia                 : Prop
  q109a7_reparatSineGratia                 : DefectusPeccati → Prop
  q109a7_requiritGratiamAdReparandum       : DefectusPeccati → Prop
  q109a7_cessatioActusSineGratia           : QualifiedPred StatusNaturae RespectusCessationisPeccati

  -- I-II.q109.a8: avoiding mortal and venial sin
  q109a8_integra_vitatOmneMortaleCumMotu   : Prop
  q109a8_integra_vitatOmneVenialeCumMotu   : Prop
  q109a8_integra_vitatOmneMortaleSineMotu  : Prop
  q109a8_corrupta_vitatOmneMortaleSineG    : Prop
  q109a8_corrupta_vitatSingulumMortaleSinG : Prop
  q109a8_reparata_vitatOmneMortaleCumG     : Prop
  q109a8_reparata_vitatSingulumVenialeCumG : Prop
  q109a8_reparata_vitatOmneVenialeCollVia  : Prop

  -- I-II.q109.a9: need of further divine help after receiving habitual grace
  q109a9_bonumPostGratiamSineAuxilio       : Prop
  q109a9_vitatPeccatumPostGratiamSineAux   : Prop
  q109a9_requiritUlteriusAuxiliumInVia     : Prop

  -- I-II.q109.a10 [NON-BIJ]: perseverance in good
  q109a10_habetHabitualemPerseverantiam    : Prop
  q109a10_habetFirmitatemPropositiInVia    : Prop
  q109a10_perseverantiaFinalisSineAuxSpec  : Prop
  q109a10_perseverantiaFinalisCumAuxSpec   : Prop
  q109a10_perseverantiaFinalisEstDonum     : Prop
  disputatioQ109A10                        : DisputatioQ109A10

  -- I-II.q110.a1: grace posits something real in the soul
  q110a1_significatGratiam                 : AcceptioGratiae → Prop
  q110a1_dilectioDeiEstEffectiva           : Prop
  q110a1_ponitAliquidInAnima               : Prop
  q110a1_effectusTemporalis                : QualifiedPred Unit AcceptioGratiae

  -- I-II.q110.a2: grace is a quality (inherent accident, first species)
  q110a2_estSubstantia                     : Prop
  q110a2_estMotusTransiensTantum           : Prop
  q110a2_estAccidensInhaerens              : Prop
  q110a2_estPrimaSpeciesQualitatis         : Prop
  q110a2_gradusGratiae                     : GradusEntis

  -- I-II.q110.a3: grace is really distinct from infused virtue
  q110a3_gratiaIdemReCumVirtute            : Prop
  q110a3_gratiaDifferensRationeAVirtute    : Prop
  q110a3_gratiaEstHabitusEntitativus       : Prop
  q110a3_virtusEstHabitusOperativus        : Prop
  q110a3_participatioDivinaeNaturae        : Prop
  q110a3_virtusFluitAGratia                : Prop

  -- I-II.q110.a4 [NON-BIJ]: subject of grace is essence of the soul
  q110a4_subiectumGratiae                  : SubiectumInAnima → Prop
  q110a4_subiectumVirtutis                 : SubiectumInAnima → Prop
  disputatioQ110A4                         : DisputatioQ110A4

  -- I-II.q111.a1: sanctifying vs. gratuitous grace
  q111a1_divisioGratiaeConveniens          : Prop
  q111a1_exhaustivaDivisio                 : SpeciesGratiae → Prop
  q111a1_ordinatImmediateAdDeum            : SpeciesGratiae → Prop
  q111a1_ordinatAdBonumCommune             : SpeciesGratiae → Prop

  -- I-II.q111.a2: operating vs. cooperating grace
  q111a2_operatioValida                    : AspectusGratiae → ModusOperationisGratiae → Prop
  q111a2_mensMoveturNonMovet               : ModusOperationisGratiae → Prop
  q111a2_mensMoveturEtMovet                : ModusOperationisGratiae → Prop
  q111a2_preservatActumHumanum             : Prop

  -- I-II.q111.a3: prevenient vs. subsequent grace across five ordered effects
  q111a3_praevenitEffectus                 : EffectusGratiae → EffectusGratiae → Prop
  q111a3_subsequiturEffectus               : EffectusGratiae → EffectusGratiae → Prop

  -- I-II.q111.a4: nine Pauline gifts of gratuitous grace across three requisites
  q111a4_donumValidum                      : DonumGratisDatum → Prop
  q111a4_pertinetAdOfficium                : DonumGratisDatum → OfficiumCharismatis → Prop
  q111a4_satisfacitOfficium                : OfficiumCharismatis → Prop

  -- I-II.q111.a5: sanctifying grace is simpliciter nobler than gratuitous grace
  q111a5_nobiliorSimpliciter               : SpeciesGratiae → SpeciesGratiae → Prop
  q111a5_manifestior                       : QualifiedPred SpeciesGratiae OfficiumCharismatis

  -- I-II.q112.a1: God alone is principal efficient cause of grace
  q112a1_gratiaExceditNaturamCreatam       : Prop
  q112a1_deusEstCausaPrincipalisPerSe      : Prop
  q112a1_creaturaEstCausaPrincipalisPerSe  : Prop
  q112a1_creaturaPotestEsseInstrumentalis  : Prop
  q112a1_modusCausalitatisPrincipali       : CausalitasModus
  q112a1_gradusDei                         : GradusEntis

  -- I-II.q112.a2: disposition required for habitual grace, not operating motion
  q112a2_requiritPraeparationem            : AspectusGratiae → Prop
  q112a2_motioDivinaCausatPraeparationem   : Prop

  -- I-II.q112.a3: no absolute necessity ex parte liberi arbitrii; suppositional infallibility
  q112a3_praeparatioExSe                   : Prop
  q112a3_praeparatioADeoMovente            : Prop
  q112a3_conferturGratia                   : Prop

  -- I-II.q112.a4: inequality of grace in recipients
  q112a4_aequalitasGratiae                 : QualifiedPred Unit RespectusAequalitatisGratiae
  q112a4_maiorExMensuraDeiDisponentis      : Prop
  q112a4_gradusPrimus                      : Nat
  q112a4_gradusSecundus                    : Nat

  -- I-II.q112.a5: knowledge of possessing grace in status viae
  q112a5_scitGratiamInVia                  : ModusCognoscendiGratiam → Prop
  q112a5_certitudoInfallibilis             : ModusCognoscendiGratiam → Prop

/-- Doctrinal body for *ST* I-II, q. 109 (necessity of grace, aa. 1–10). -/
def BodyQ109 (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  -- a.1
  M.q109a1_lumenNaturaleIntellectus ∧
  M.q109a1_cognoscitVerumNaturaleSineHabitu ∧
  ¬ M.q109a1_cognoscitVerumNaturaleSineMotu ∧
  ¬ M.q109a1_cognoscitVerumSupernatSineGratia ∧
  M.q109a1_cognoscitVerumSupernatCumGratia ∧
  (∀ c : PhysicalCosmology, M.q109a1_requiritMotumDivinum c) ∧
  (∀ c₁ c₂ : PhysicalCosmology,
    M.q109a1_requiritMotumDivinum c₁ ↔ M.q109a1_requiritMotumDivinum c₂) ∧
  (∀ C : PhysicalCosmology,
    C.motusOrbiumCaelestium → M.q109a1_exemplumMotusCaelestis C) ∧
  -- a.2
  M.q109a2_integra_bonumTotaleSineHabitu ∧
  ¬ M.q109a2_integra_bonumTotaleSineMotu ∧
  ¬ M.q109a2_integra_bonumSupernatSineGratia ∧
  M.q109a2_bonumSineHabitu.simpliciter .naturaIntegra ∧
  ¬ M.q109a2_bonumSineHabitu.simpliciter .naturaCorrupta ∧
  M.q109a2_bonumSineHabitu.secundumQuid .bonumParticulareProportionatum .naturaCorrupta ∧
  ¬ M.q109a2_bonumSineHabitu.secundumQuid .bonumIntegrumProportionatum .naturaCorrupta ∧
  ¬ M.q109a2_bonumSineHabitu.secundumQuid .bonumSupernaturale .naturaCorrupta ∧
  M.q109a2_corrupta_requiritGratiamSanantem ∧
  M.q109a2_corrupta_requiritGratiamElev ∧
  -- a.3
  M.q109a3_integra_dilectioNaturalisSineG ∧
  ¬ M.q109a3_integra_dilectioCaritatisSineG ∧
  ¬ M.q109a3_corrupta_dilectioNaturalisSineG ∧
  M.q109a3_corrupta_dilectioNaturalisCumG ∧
  ¬ M.q109a3_corrupta_dilectioCaritatisSineG ∧
  M.q109a3_requiritGratiamProCaritate ∧
  -- a.4
  M.q109a4_integra_substantiaSineGratia ∧
  ¬ M.q109a4_integra_modusCaritatisSineGratia ∧
  ¬ M.q109a4_corrupta_substantiaSineGratia ∧
  ¬ M.q109a4_corrupta_modusCaritatisSineGratia ∧
  M.q109a4_cumGratiaEtRectaIntentioneModus ∧
  M.q109a4_implereExCaritateRequiritGratiam ∧
  -- a.5
  M.q109a5_vitaAeternaExceditNaturam ∧
  ¬ M.q109a5_integra_mereturSineGratia ∧
  ¬ M.q109a5_corrupta_mereturSineGratia ∧
  M.q109a5_cumGratia_mereturVitamAeternam ∧
  -- a.6
  M.q109a6_praeparatioSineHabituPriori ∧
  ¬ M.q109a6_praeparatioSineAuxilioMovente ∧
  M.q109a6_auxiliumMovensNecessarium ∧
  M.q109a6_vitaturRegressusAdInfinitum ∧
  -- a.7
  ¬ M.q109a7_resurgitSineGratia ∧
  M.q109a7_resurgitCumGratia ∧
  (∀ d : DefectusPeccati,
    ¬ M.q109a7_reparatSineGratia d ∧ M.q109a7_requiritGratiamAdReparandum d) ∧
  ¬ M.q109a7_cessatioActusSineGratia.simpliciter .naturaCorrupta ∧
  M.q109a7_cessatioActusSineGratia.secundumQuid .cessatioActusSinguli .naturaCorrupta ∧
  ¬ M.q109a7_cessatioActusSineGratia.secundumQuid .reparatioDefectus .naturaCorrupta ∧
  -- a.8
  M.q109a8_integra_vitatOmneMortaleCumMotu ∧
  M.q109a8_integra_vitatOmneVenialeCumMotu ∧
  ¬ M.q109a8_integra_vitatOmneMortaleSineMotu ∧
  ¬ M.q109a8_corrupta_vitatOmneMortaleSineG ∧
  M.q109a8_corrupta_vitatSingulumMortaleSinG ∧
  M.q109a8_reparata_vitatOmneMortaleCumG ∧
  M.q109a8_reparata_vitatSingulumVenialeCumG ∧
  ¬ M.q109a8_reparata_vitatOmneVenialeCollVia ∧
  -- a.9
  ¬ M.q109a9_bonumPostGratiamSineAuxilio ∧
  ¬ M.q109a9_vitatPeccatumPostGratiamSineAux ∧
  M.q109a9_requiritUlteriusAuxiliumInVia ∧
  -- a.10
  M.q109a10_habetHabitualemPerseverantiam ∧
  M.q109a10_habetFirmitatemPropositiInVia ∧
  ¬ M.q109a10_perseverantiaFinalisSineAuxSpec ∧
  M.q109a10_perseverantiaFinalisCumAuxSpec ∧
  M.q109a10_perseverantiaFinalisEstDonum

/-- Doctrinal body for *ST* I-II, q. 110 (essence of grace, aa. 1–4). -/
def BodyQ110 (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  -- a.1
  (∀ a : AcceptioGratiae, M.q110a1_significatGratiam a) ∧
  M.q110a1_dilectioDeiEstEffectiva ∧
  M.q110a1_ponitAliquidInAnima ∧
  ¬ M.q110a1_effectusTemporalis.simpliciter () ∧
  M.q110a1_effectusTemporalis.secundumQuid .donumGratisDatum () ∧
  -- a.2
  ¬ M.q110a2_estSubstantia ∧
  ¬ M.q110a2_estMotusTransiensTantum ∧
  M.q110a2_estAccidensInhaerens ∧
  M.q110a2_estPrimaSpeciesQualitatis ∧
  M.q110a2_gradusGratiae = GradusEntis.accidensInhaerens ∧
  -- a.3
  ¬ M.q110a3_gratiaIdemReCumVirtute ∧
  M.q110a3_gratiaDifferensRationeAVirtute ∧
  M.q110a3_gratiaEstHabitusEntitativus ∧
  M.q110a3_virtusEstHabitusOperativus ∧
  M.q110a3_participatioDivinaeNaturae ∧
  M.q110a3_virtusFluitAGratia ∧
  -- a.4
  M.q110a4_subiectumGratiae .essentiaAnimae ∧
  ¬ M.q110a4_subiectumGratiae .potentiaAnimae ∧
  M.q110a4_subiectumVirtutis .potentiaAnimae ∧
  ¬ M.q110a4_subiectumVirtutis .essentiaAnimae

/-- Doctrinal body for *ST* I-II, q. 111 (divisions of grace, aa. 1–5). -/
def BodyQ111 (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  -- a.1
  M.modalitas.conveniens M.q111a1_divisioGratiaeConveniens ∧
  (∀ s : SpeciesGratiae, M.q111a1_exhaustivaDivisio s) ∧
  M.q111a1_ordinatImmediateAdDeum .gratiaGratumFaciens ∧
  ¬ M.q111a1_ordinatImmediateAdDeum .gratiaGratisData ∧
  M.q111a1_ordinatAdBonumCommune .gratiaGratisData ∧
  ¬ M.q111a1_ordinatAdBonumCommune .gratiaGratumFaciens ∧
  -- a.2
  M.distinctioRationis.idemRe M.ratioOperans M.ratioCooperans ∧
  M.distinctioRationis.differensRatione M.ratioOperans M.ratioCooperans ∧
  (∀ (a : AspectusGratiae) (m : ModusOperationisGratiae), M.q111a2_operatioValida a m) ∧
  M.q111a2_mensMoveturNonMovet .gratiaOperans ∧
  ¬ M.q111a2_mensMoveturEtMovet .gratiaOperans ∧
  M.q111a2_mensMoveturEtMovet .gratiaCooperans ∧
  ¬ M.q111a2_mensMoveturNonMovet .gratiaCooperans ∧
  M.q111a2_preservatActumHumanum ∧
  -- a.3
  M.distinctioRationis.idemRe M.ratioPraeveniens M.ratioSubsequens ∧
  M.distinctioRationis.differensRatione M.ratioPraeveniens M.ratioSubsequens ∧
  (∀ e₁ e₂ : EffectusGratiae,
    (M.q111a3_praevenitEffectus e₁ e₂ ↔ ordoEffectus e₁ < ordoEffectus e₂) ∧
    (M.q111a3_subsequiturEffectus e₂ e₁ ↔ ordoEffectus e₁ < ordoEffectus e₂)) ∧
  -- a.4
  (∀ d : DonumGratisDatum,
    M.q111a4_donumValidum d ∧ M.q111a4_pertinetAdOfficium d (officiumDeCharismate d)) ∧
  (∀ o : OfficiumCharismatis, M.q111a4_satisfacitOfficium o) ∧
  -- a.5
  M.q111a5_nobiliorSimpliciter .gratiaGratumFaciens .gratiaGratisData ∧
  ¬ M.q111a5_nobiliorSimpliciter .gratiaGratisData .gratiaGratumFaciens ∧
  ¬ M.q111a5_manifestior.simpliciter .gratiaGratisData ∧
  M.q111a5_manifestior.secundumQuid .confirmatioDoctrinae .gratiaGratisData

/-- Doctrinal body for *ST* I-II, q. 112 (cause of grace, aa. 1–5). -/
def BodyQ112 (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  -- a.1
  M.q112a1_gratiaExceditNaturamCreatam ∧
  M.q112a1_deusEstCausaPrincipalisPerSe ∧
  ¬ M.q112a1_creaturaEstCausaPrincipalisPerSe ∧
  M.q112a1_creaturaPotestEsseInstrumentalis ∧
  M.q112a1_modusCausalitatisPrincipali = CausalitasModus.perSe ∧
  M.q112a1_gradusDei = GradusEntis.actusPurusDeus ∧
  -- a.2
  M.q112a2_requiritPraeparationem .donumHabituale ∧
  ¬ M.q112a2_requiritPraeparationem .auxiliumMotusDivini ∧
  M.q112a2_motioDivinaCausatPraeparationem ∧
  -- a.3
  ¬ M.modalitas.necessariumAbsolute (M.q112a3_praeparatioExSe → M.q112a3_conferturGratia) ∧
  M.modalitas.necessariumExSuppositione (M.q112a3_praeparatioADeoMovente → M.q112a3_conferturGratia) ∧
  ¬ M.modalitas.necessariumAbsolute (M.q112a3_praeparatioADeoMovente → M.q112a3_conferturGratia) ∧
  -- a.4
  M.q112a4_aequalitasGratiae.secundumQuid .exParteFinisUltimi () ∧
  ¬ M.q112a4_aequalitasGratiae.simpliciter () ∧
  M.q112a4_maiorExMensuraDeiDisponentis ∧
  M.q112a4_gradusPrimus ≠ M.q112a4_gradusSecundus ∧
  -- a.5
  M.q112a5_scitGratiamInVia .perRevelationem ∧
  M.q112a5_certitudoInfallibilis .perRevelationem ∧
  ¬ M.q112a5_scitGratiamInVia .perCertitudinemDemonstrativam ∧
  ¬ M.q112a5_certitudoInfallibilis .perCertitudinemDemonstrativam ∧
  M.q112a5_scitGratiamInVia .perSignaConiecturalia ∧
  ¬ M.q112a5_certitudoInfallibilis .perSignaConiecturalia

/-- Restrictive `RespondeoBody` conjoining all key Aquinas theses across qq. 109–112,
both non-bijective *Disputatio* soundness conditions, register lock, and `IP-1091`..`IP-1095`. -/
def RespondeoBody (M : I_II_Q109_Q112_DeGratiaState) : Prop :=
  M.regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE ∧
  allNonPhysicalIP M.ip ∧
  BodyQ109 M ∧
  BodyQ110 M ∧
  BodyQ111 M ∧
  BodyQ112 M ∧
  DisputatioQ109A10Sound M.disputatioQ109A10 ∧
  DisputatioQ110A4Sound M.disputatioQ110A4

/-! ### Question 109: De necessitate gratiae (aa. 1–10) -/

/--
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura", "CorpusCaeleste", "Ratio", "Esse"]
@english_summary "Man can know natural truths by natural intellect without habitual grace, though never without God's moving help; supernatural truths require added illumination of grace, and divine motion dependence remains invariant across ancient and modern PhysicalCosmology models."
-/
theorem thm_I_II_q109_a1 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.q109a1_lumenNaturaleIntellectus ∧
    M.q109a1_cognoscitVerumNaturaleSineHabitu ∧
    ¬ M.q109a1_cognoscitVerumNaturaleSineMotu ∧
    ¬ M.q109a1_cognoscitVerumSupernatSineGratia ∧
    M.q109a1_cognoscitVerumSupernatCumGratia ∧
    (∀ c : PhysicalCosmology, M.q109a1_requiritMotumDivinum c) ∧
    (M.q109a1_requiritMotumDivinum AristotelianPtolemaicCosmology ↔
      M.q109a1_requiritMotumDivinum ModernDetachedCosmology) ∧
    (∀ C : PhysicalCosmology,
      C.motusOrbiumCaelestium → M.q109a1_exemplumMotusCaelestis C) ∧
    (∀ (P_hist : @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia AristotelianPtolemaicCosmology)
       (P_mod  : @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia ModernDetachedCosmology),
      @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.ip_phys_1091_corpus_caeleste_et_elementa_ignis_aqua
        AristotelianPtolemaicCosmology P_hist ∧
      ¬ @PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.ip_phys_1091_corpus_caeleste_et_elementa_ignis_aqua
        ModernDetachedCosmology P_mod ∧
      M.q109a1_requiritMotumDivinum AristotelianPtolemaicCosmology ∧
      M.q109a1_requiritMotumDivinum ModernDetachedCosmology) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) := by
  rcases hB with ⟨_, hIP, hQ109, _, _, _, _, _⟩
  have h1091 := M.ip.bridge_ip_1091_motio_et_status_viae hIP.1
  rcases hQ109 with ⟨hLum, hNat, hNoMot, hNoSup, hSup, hMotAll, hInv, hExemp, _⟩
  refine ⟨hLum, hNat, hNoMot, hNoSup, hSup, hMotAll,
    hInv AristotelianPtolemaicCosmology ModernDetachedCosmology, hExemp, ?_, h1091.2⟩
  intro P_hist P_mod
  refine ⟨(@PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.ip_phys_1091_iff_cosmologia
            AristotelianPtolemaicCosmology P_hist).mpr ⟨trivial, trivial⟩, ?_,
    hMotAll AristotelianPtolemaicCosmology, hMotAll ModernDetachedCosmology⟩
  intro hFalse
  exact ((@PhysicalCosmologyPremisesI_II_Q109_Q112_DeGratia.ip_phys_1091_iff_cosmologia
    ModernDetachedCosmology P_mod).mp hFalse).1

/--
@provenance st_id="I-II.q109.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Simpliciter", "Motus", "Habitus"]
@english_summary "In intact nature man can do total proportionate natural good without habitual grace (not without divine motion) but not supernatural good; in corrupted nature he falls short simpliciter yet performs particular proportionate goods secundum quid."
-/
theorem thm_I_II_q109_a2 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.q109a2_integra_bonumTotaleSineHabitu ∧
    ¬ M.q109a2_integra_bonumTotaleSineMotu ∧
    ¬ M.q109a2_integra_bonumSupernatSineGratia ∧
    (¬ M.q109a2_bonumSineHabitu.simpliciter .naturaCorrupta ∧
      M.q109a2_bonumSineHabitu.secundumQuid .bonumParticulareProportionatum .naturaCorrupta) ∧
    ¬ M.q109a2_bonumSineHabitu.secundumQuid .bonumIntegrumProportionatum .naturaCorrupta ∧
    ¬ M.q109a2_bonumSineHabitu.secundumQuid .bonumSupernaturale .naturaCorrupta ∧
    M.q109a2_corrupta_requiritGratiamSanantem ∧
    M.q109a2_corrupta_requiritGratiamElev := by
  rcases hB with ⟨_, hIP, hQ109, _, _, _, _, _⟩
  have h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP.2.1
  rcases hQ109 with ⟨_, _, _, _, _, _, _, _, hIntTot, hIntNoMot, hIntNoSup,
    _, hCorNoSimp, hCorPart, hCorNoTot, hCorNoSup, hSan, hElev, _⟩
  exact ⟨hIntTot, hIntNoMot, hIntNoSup,
    h1092.1 M.q109a2_bonumSineHabitu .naturaCorrupta .bonumParticulareProportionatum
      hCorNoSimp hCorPart,
    hCorNoTot, hCorNoSup, hSan, hElev⟩

/--
@provenance st_id="I-II.q109.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "BonumCommune", "Simpliciter", "Virtus"]
@english_summary "In intact nature man could love God above all naturally without habitual grace; in corrupted nature even natural love above all requires healing grace; beatific love of charity requires grace in both states."
-/
theorem thm_I_II_q109_a3 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.q109a3_integra_dilectioNaturalisSineG ∧
    ¬ M.q109a3_integra_dilectioCaritatisSineG ∧
    ¬ M.q109a3_corrupta_dilectioNaturalisSineG ∧
    M.q109a3_corrupta_dilectioNaturalisCumG ∧
    ¬ M.q109a3_corrupta_dilectioCaritatisSineG ∧
    M.q109a3_requiritGratiamProCaritate := by
  rcases hB with ⟨_, _, hQ109, _, _, _, _, _⟩
  rcases hQ109 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hIntNat, hIntNoCar, hCorNoNat, hCorNatG, hCorNoCar, hReqCar, _⟩
  exact ⟨hIntNat, hIntNoCar, hCorNoNat, hCorNatG, hCorNoCar, hReqCar⟩

/--
@provenance st_id="I-II.q109.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Intentio", "Virtus", "Ratio"]
@english_summary "In intact nature man could fulfill the commandments as to substance without habitual grace, but not in corrupted nature; fulfilling them in the mode of charity requires grace and right intention in every state."
-/
theorem thm_I_II_q109_a4 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.q109a4_integra_substantiaSineGratia ∧
    ¬ M.q109a4_integra_modusCaritatisSineGratia ∧
    ¬ M.q109a4_corrupta_substantiaSineGratia ∧
    ¬ M.q109a4_corrupta_modusCaritatisSineGratia ∧
    M.q109a4_cumGratiaEtRectaIntentioneModus ∧
    M.q109a4_implereExCaritateRequiritGratiam := by
  rcases hB with ⟨_, _, hQ109, _, _, _, _, _⟩
  rcases hQ109 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, hIntSub, hIntNoMod, hCorNoSub, hCorNoMod, hCumG, hReqG, _⟩
  exact ⟨hIntSub, hIntNoMod, hCorNoSub, hCorNoMod, hCumG, hReqG⟩

/--
@provenance st_id="I-II.q109.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Participatio", "Virtus"]
@english_summary "Eternal life exceeds the proportion of created nature, so man cannot merit everlasting life without grace in either intact or corrupted nature, yet can merit it when elevated by habitual grace."
-/
theorem thm_I_II_q109_a5 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.q109a5_vitaAeternaExceditNaturam ∧
    ¬ M.q109a5_integra_mereturSineGratia ∧
    ¬ M.q109a5_corrupta_mereturSineGratia ∧
    M.q109a5_cumGratia_mereturVitamAeternam := by
  rcases hB with ⟨_, _, hQ109, _, _, _, _, _⟩
  rcases hQ109 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, hExc, hNoInt, hNoCor, hCumG, _⟩
  exact ⟨hExc, hNoInt, hNoCor, hCumG⟩

/--
@provenance st_id="I-II.q109.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Habitus", "GratiaOperans"]
@english_summary "Preparing the will for habitual grace requires no prior habitual gift (avoiding infinite regress), yet strictly requires God's gratuitous moving help (auxilium movens) turning the soul to Himself."
-/
theorem thm_I_II_q109_a6 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.q109a6_praeparatioSineHabituPriori ∧
    ¬ M.q109a6_praeparatioSineAuxilioMovente ∧
    M.q109a6_auxiliumMovensNecessarium ∧
    M.q109a6_vitaturRegressusAdInfinitum ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) := by
  rcases hB with ⟨_, hIP, hQ109, _, _, _, _, _⟩
  have h1091 := M.ip.bridge_ip_1091_motio_et_status_viae hIP.1
  rcases hQ109 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNoHab, hNoAux, hAuxNec, hNoReg, _⟩
  exact ⟨hNoHab, hNoAux, hAuxNec, hNoReg, h1091.1⟩

/--
@provenance st_id="I-II.q109.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PeccatumMortale", "Simpliciter", "Natura"]
@english_summary "Man cannot rise from sin simpliciter or repair any of mortal sin's threefold detriments (stain, corruption of natural good, debt of eternal punishment) without grace, though secundum quid free will can cease an individual sinful act."
-/
theorem thm_I_II_q109_a7 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    ¬ M.q109a7_resurgitSineGratia ∧
    M.q109a7_resurgitCumGratia ∧
    (¬ M.q109a7_reparatSineGratia .maculaAnimae ∧
      ¬ M.q109a7_reparatSineGratia .corruptioBoniNaturae ∧
      ¬ M.q109a7_reparatSineGratia .reatusPoenaeAeternae) ∧
    (∀ d : DefectusPeccati, M.q109a7_requiritGratiamAdReparandum d) ∧
    (¬ M.q109a7_cessatioActusSineGratia.simpliciter .naturaCorrupta ∧
      M.q109a7_cessatioActusSineGratia.secundumQuid .cessatioActusSinguli .naturaCorrupta) ∧
    ¬ M.q109a7_cessatioActusSineGratia.secundumQuid .reparatioDefectus .naturaCorrupta := by
  rcases hB with ⟨_, hIP, hQ109, _, _, _, _, _⟩
  have h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP.2.1
  rcases hQ109 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hNoRes, hResG, hDef, hNoCessSimp, hCessSec, hNoRepDef, _⟩
  exact ⟨hNoRes, hResG,
    ⟨(hDef .maculaAnimae).1, (hDef .corruptioBoniNaturae).1, (hDef .reatusPoenaeAeternae).1⟩,
    fun d => (hDef d).2,
    h1092.1 M.q109a7_cessatioActusSineGratia .naturaCorrupta .cessatioActusSinguli
      hNoCessSimp hCessSec,
    hNoRepDef⟩

/--
@provenance st_id="I-II.q109.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PeccatumMortale", "Natura", "Motus"]
@english_summary "In intact nature man could avoid all sin with divine motion; in corrupted nature without grace he can avoid single mortal sins temporarily but not all enduringly; restored by grace in via he avoids all mortal and individual venial sins, yet not all venial sins collectively."
-/
theorem thm_I_II_q109_a8 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    (M.q109a8_integra_vitatOmneMortaleCumMotu ∧
      M.q109a8_integra_vitatOmneVenialeCumMotu ∧
      ¬ M.q109a8_integra_vitatOmneMortaleSineMotu) ∧
    (¬ M.q109a8_corrupta_vitatOmneMortaleSineG ∧
      M.q109a8_corrupta_vitatSingulumMortaleSinG) ∧
    (M.q109a8_reparata_vitatOmneMortaleCumG ∧
      M.q109a8_reparata_vitatSingulumVenialeCumG ∧
      ¬ M.q109a8_reparata_vitatOmneVenialeCollVia) := by
  rcases hB with ⟨_, _, hQ109, _, _, _, _, _⟩
  rcases hQ109 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, hIntM, hIntV, hIntNoMot, hCorNoOmne, hCorSing, hRepOmne, hRepSingV, hRepNoAllV, _⟩
  exact ⟨⟨hIntM, hIntV, hIntNoMot⟩, ⟨hCorNoOmne, hCorSing⟩, ⟨hRepOmne, hRepSingV, hRepNoAllV⟩⟩

/--
@provenance st_id="I-II.q109.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Motus", "GratiaCooperans"]
@english_summary "Even after receiving habitual grace, a creature in status viae requires further divine moving help to do good and avoid sin, distinct from the state of beatific comprehension."
-/
theorem thm_I_II_q109_a9 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    ¬ M.q109a9_bonumPostGratiamSineAuxilio ∧
    ¬ M.q109a9_vitatPeccatumPostGratiamSineAux ∧
    M.q109a9_requiritUlteriusAuxiliumInVia ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) := by
  rcases hB with ⟨_, hIP, hQ109, _, _, _, _, _⟩
  have h1091 := M.ip.bridge_ip_1091_motio_et_status_viae hIP.1
  rcases hQ109 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNoBon, hNoVit, hReqAux, _⟩
  exact ⟨hNoBon, hNoVit, hReqAux, h1091.1⟩

/--
@provenance st_id="I-II.q109.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Motus", "PeccatumMortale"]
@english_summary "Non-bijective Disputatio article (3 OBJ, 1 SC, 2 RES; OBJ_2 resolved directly in respondeo): distinguishing habit, purpose, and final perseverance, even the justified need special gratuitous divine help to persevere until death."
-/
theorem thm_I_II_q109_a10 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.q109a10_habetHabitualemPerseverantiam ∧
    M.q109a10_habetFirmitatemPropositiInVia ∧
    ¬ M.q109a10_perseverantiaFinalisSineAuxSpec ∧
    M.q109a10_perseverantiaFinalisCumAuxSpec ∧
    M.q109a10_perseverantiaFinalisEstDonum ∧
    DisputatioQ109A10Sound M.disputatioQ109A10 ∧
    (∀ r : Res_q109_a10, M.disputatioQ109A10.targetOf r ≠ .obj2) := by
  rcases hB with ⟨_, _, hQ109, _, _, _, hDisp109, _⟩
  rcases hQ109 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hHab, hFirm, hNoFin, hFin, hDon⟩
  exact ⟨hHab, hFirm, hNoFin, hFin, hDon, hDisp109, hDisp109.2.2.2.2.2.2.2.2.1⟩

/-! ### Question 110: De essentia gratiae Dei (aa. 1–4) -/

/--
@provenance st_id="I-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Esse", "Ratio", "Persona"]
@english_summary "Grace bears three common significations; because God's love is effective and causes goodness in the creature, sanctifying grace really posits a supernatural reality in the soul, temporal secundum quid in its created effect rather than simpliciter."
-/
theorem thm_I_II_q110_a1 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    (M.q110a1_significatGratiam .dilectioBenefactoris ∧
      M.q110a1_significatGratiam .donumGratisDatum ∧
      M.q110a1_significatGratiam .gratiarumActio) ∧
    M.q110a1_dilectioDeiEstEffectiva ∧
    M.q110a1_ponitAliquidInAnima ∧
    (¬ M.q110a1_effectusTemporalis.simpliciter () ∧
      M.q110a1_effectusTemporalis.secundumQuid .donumGratisDatum ()) := by
  rcases hB with ⟨_, hIP, _, hQ110, _, _, _, _⟩
  have h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP.2.1
  rcases hQ110 with ⟨hSig, hEff, hPon, hNoTemp, hTempSec, _⟩
  exact ⟨⟨hSig .dilectioBenefactoris, hSig .donumGratisDatum, hSig .gratiarumActio⟩,
    hEff, hPon,
    h1092.1 M.q110a1_effectusTemporalis () .donumGratisDatum hNoTemp hTempSec⟩

/--
@provenance st_id="I-II.q110.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Essentia", "Natura"]
@english_summary "Habitual grace is neither a substance nor merely a transient motion, but an inherent accident belonging to the first species of quality with ontological aptitude and actual inherence in the soul."
-/
theorem thm_I_II_q110_a2 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    ¬ M.q110a2_estSubstantia ∧
    ¬ M.q110a2_estMotusTransiensTantum ∧
    M.q110a2_estAccidensInhaerens ∧
    M.q110a2_estPrimaSpeciesQualitatis ∧
    M.q110a2_gradusGratiae = GradusEntis.accidensInhaerens ∧
    M.q110a2_gradusGratiae ≠ GradusEntis.substantiaCompositaRationalis ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = M.q110a2_gradusGratiae →
      O.aptitudoAdSubiectum g ∧ O.inhaerentiaActualis g) := by
  rcases hB with ⟨_, hIP, _, hQ110, _, _, _, _⟩
  have h1093 := M.ip.bridge_ip_1093_accidens_et_distinctio hIP.2.2.1
  rcases hQ110 with ⟨_, _, _, _, _, hNoSub, hNoMot, hAcc, hQual, hGrad, _⟩
  refine ⟨hNoSub, hNoMot, hAcc, hQual, hGrad, ?_, ?_⟩
  · rw [hGrad]; exact h1093.2
  · intro U O g hg
    rw [hGrad] at hg
    exact h1093.1 O g hg

/--
@provenance st_id="I-II.q110.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Habitus", "Participatio", "Natura", "Esse"]
@english_summary "Grace is really distinct from infused virtue (not merely conceptually distinct): grace is an entitative habit participating in the divine nature from which operative infused virtues flow."
-/
theorem thm_I_II_q110_a3 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    ¬ M.q110a3_gratiaIdemReCumVirtute ∧
    M.q110a3_gratiaDifferensRationeAVirtute ∧
    M.q110a3_gratiaEstHabitusEntitativus ∧
    M.q110a3_virtusEstHabitusOperativus ∧
    M.q110a3_participatioDivinaeNaturae ∧
    M.q110a3_virtusFluitAGratia := by
  rcases hB with ⟨_, _, _, hQ110, _, _, _, _⟩
  rcases hQ110 with ⟨_, _, _, _, _, _, _, _, _, _,
    hNotIdem, hDiffRat, hEnt, hOp, hPart, hFluit, _⟩
  exact ⟨hNotIdem, hDiffRat, hEnt, hOp, hPart, hFluit⟩

/--
@provenance st_id="I-II.q110.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Essentia", "Virtus", "Esse", "Natura"]
@english_summary "Non-bijective Disputatio article (4 OBJ, 1 SC, 3 RES; OBJ_2 resolved directly in respondeo): because grace precedes operative infused virtue as an entitative perfection, its subject is the essence of the soul rather than any operative power."
-/
theorem thm_I_II_q110_a4 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.q110a4_subiectumGratiae .essentiaAnimae ∧
    ¬ M.q110a4_subiectumGratiae .potentiaAnimae ∧
    M.q110a4_subiectumVirtutis .potentiaAnimae ∧
    ¬ M.q110a4_subiectumVirtutis .essentiaAnimae ∧
    DisputatioQ110A4Sound M.disputatioQ110A4 ∧
    (∀ r : Res_q110_a4, M.disputatioQ110A4.targetOf r ≠ .obj2) := by
  rcases hB with ⟨_, _, _, hQ110, _, _, _, hDisp110⟩
  rcases hQ110 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hGEss, hGNotPot, hVPot, hVNotEss⟩
  exact ⟨hGEss, hGNotPot, hVPot, hVNotEss, hDisp110, hDisp110.2.2.2.2.2.2.2.2.2.2.1⟩

/-! ### Question 111: De divisione gratiae (aa. 1–5) -/

/--
@provenance st_id="I-II.q111.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "BonumCommune", "Conveniens", "Persona"]
@english_summary "Grace is fittingly (conveniens, hence possible) divided into sanctifying grace (gratia gratum faciens), ordering man immediately to God, and gratuitous grace (gratia gratis data), ordered to the common good for the salvation of others."
-/
theorem thm_I_II_q111_a1 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.modalitas.conveniens M.q111a1_divisioGratiaeConveniens ∧
    M.modalitas.possibile M.q111a1_divisioGratiaeConveniens ∧
    (∀ s : SpeciesGratiae, M.q111a1_exhaustivaDivisio s) ∧
    (M.q111a1_ordinatImmediateAdDeum .gratiaGratumFaciens ∧
      ¬ M.q111a1_ordinatImmediateAdDeum .gratiaGratisData) ∧
    (M.q111a1_ordinatAdBonumCommune .gratiaGratisData ∧
      ¬ M.q111a1_ordinatAdBonumCommune .gratiaGratumFaciens) := by
  rcases hB with ⟨_, hIP, _, _, hQ111, _, _, _⟩
  have h1094 := M.ip.bridge_ip_1094_conveniens_et_idem_re hIP.2.2.2.1
  rcases hQ111 with ⟨hConv, hExh, hGFDeo, hGDNotDeo, hGDBC, hGFNotBC, _⟩
  exact ⟨hConv, h1094.1 M.modalitas M.q111a1_divisioGratiaeConveniens hConv,
    hExh, ⟨hGFDeo, hGDNotDeo⟩, ⟨hGDBC, hGFNotBC⟩⟩

/--
@provenance st_id="I-II.q111.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "GratiaOperans", "GratiaCooperans", "Habitus", "Motus", "Ratio"]
@english_summary "In both its moving-help and habitual-gift aspects, sanctifying grace divides conceptually (idem re, differens ratione) into operating grace (mind moved without moving) and cooperating grace (mind moved and moving), preserving deliberate human agency."
-/
theorem thm_I_II_q111_a2 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.distinctioRationis.idemRe M.ratioOperans M.ratioCooperans ∧
    M.distinctioRationis.differensRatione M.ratioOperans M.ratioCooperans ∧
    (∀ (a : AspectusGratiae) (m : ModusOperationisGratiae), M.q111a2_operatioValida a m) ∧
    (M.q111a2_mensMoveturNonMovet .gratiaOperans ∧ ¬ M.q111a2_mensMoveturEtMovet .gratiaOperans) ∧
    (M.q111a2_mensMoveturEtMovet .gratiaCooperans ∧ ¬ M.q111a2_mensMoveturNonMovet .gratiaCooperans) ∧
    M.q111a2_preservatActumHumanum ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) := by
  rcases hB with ⟨_, hIP, _, _, hQ111, _, _, _⟩
  have h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP.2.1
  rcases hQ111 with ⟨_, _, _, _, _, _,
    hIdem, hDiff, hOpVal, hOpM, hOpNotMM, hCoMM, hCoNotM, hAct, _⟩
  exact ⟨hIdem, hDiff, hOpVal, ⟨hOpM, hOpNotMM⟩, ⟨hCoMM, hCoNotM⟩, hAct, h1092.2⟩

/--
@provenance st_id="I-II.q111.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Ratio", "Motus", "Conveniens"]
@english_summary "Prevenient and subsequent grace denote the same grace distinguished conceptually across five ordered effects (healing, willing good, effective action, perseverance, glory), so earlier effects precede later ones and later ones follow earlier ones."
-/
theorem thm_I_II_q111_a3 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.distinctioRationis.idemRe M.ratioPraeveniens M.ratioSubsequens ∧
    M.distinctioRationis.differensRatione M.ratioPraeveniens M.ratioSubsequens ∧
    (∀ e₁ e₂ : EffectusGratiae,
      (M.q111a3_praevenitEffectus e₁ e₂ ↔ ordoEffectus e₁ < ordoEffectus e₂) ∧
      (M.q111a3_subsequiturEffectus e₂ e₁ ↔ ordoEffectus e₁ < ordoEffectus e₂)) ∧
    (M.q111a3_praevenitEffectus .sanatioAnimae .velleBonum ∧
      M.q111a3_praevenitEffectus .velleBonum .efficaciterOperari ∧
      M.q111a3_praevenitEffectus .efficaciterOperari .perseverareInBono ∧
      M.q111a3_praevenitEffectus .perseverareInBono .pervenireAdGloriam ∧
      M.q111a3_subsequiturEffectus .pervenireAdGloriam .sanatioAnimae) := by
  rcases hB with ⟨_, _, _, _, hQ111, _, _, _⟩
  rcases hQ111 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hIdem, hDiff, hOrd, _⟩
  refine ⟨hIdem, hDiff, hOrd, ?_, ?_, ?_, ?_, ?_⟩
  · exact (hOrd .sanatioAnimae .velleBonum).1.mpr (by decide)
  · exact (hOrd .velleBonum .efficaciterOperari).1.mpr (by decide)
  · exact (hOrd .efficaciterOperari .perseverareInBono).1.mpr (by decide)
  · exact (hOrd .perseverareInBono .pervenireAdGloriam).1.mpr (by decide)
  · exact (hOrd .sanatioAnimae .pervenireAdGloriam).2.mpr (by decide)

/--
@provenance st_id="I-II.q111.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Conveniens", "BonumCommune", "Ratio"]
@english_summary "The Apostle's nine gifts of gratuitous grace (1 Cor. 12:8-10) fittingly fulfill all three requisites for instructing others in divine things: fullness of knowledge (3), confirmation of doctrine (4), and fitting utterance (2)."
-/
theorem thm_I_II_q111_a4 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    (∀ d : DonumGratisDatum,
      M.q111a4_donumValidum d ∧ M.q111a4_pertinetAdOfficium d (officiumDeCharismate d)) ∧
    M.q111a4_satisfacitOfficium .plenitudoCognitionis ∧
    M.q111a4_satisfacitOfficium .confirmatioDoctrinae ∧
    M.q111a4_satisfacitOfficium .conveniensProlatio ∧
    M.q111a4_pertinetAdOfficium .fides .plenitudoCognitionis ∧
    M.q111a4_pertinetAdOfficium .prophetia .confirmatioDoctrinae ∧
    M.q111a4_pertinetAdOfficium .generaLinguarum .conveniensProlatio := by
  rcases hB with ⟨_, _, _, _, hQ111, _, _, _⟩
  rcases hQ111 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hDon, hOff, _⟩
  exact ⟨hDon, hOff .plenitudoCognitionis, hOff .confirmatioDoctrinae, hOff .conveniensProlatio,
    (hDon .fides).2, (hDon .prophetia).2, (hDon .generaLinguarum).2⟩

/--
@provenance st_id="I-II.q111.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Simpliciter", "BonumCommune", "Virtus"]
@english_summary "Sanctifying grace is simply nobler than gratuitous grace because it immediately unites man to the ultimate end; gratuitous grace is asymmetric in nobility, though it may be more manifest secundum quid for confirming doctrine."
-/
theorem thm_I_II_q111_a5 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.q111a5_nobiliorSimpliciter .gratiaGratumFaciens .gratiaGratisData ∧
    ¬ M.q111a5_nobiliorSimpliciter .gratiaGratisData .gratiaGratumFaciens ∧
    (¬ M.q111a5_manifestior.simpliciter .gratiaGratisData ∧
      M.q111a5_manifestior.secundumQuid .confirmatioDoctrinae .gratiaGratisData) := by
  rcases hB with ⟨_, hIP, _, _, hQ111, _, _, _⟩
  have h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP.2.1
  rcases hQ111 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hNob, hNotNob, hNoManSimp, hManSec⟩
  exact ⟨hNob, hNotNob,
    h1092.1 M.q111a5_manifestior .gratiaGratisData .confirmatioDoctrinae hNoManSimp hManSec⟩

/-! ### Question 112: De causa gratiae (aa. 1–5) -/

/--
@provenance st_id="I-II.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Participatio", "Natura", "Essentia"]
@english_summary "Because grace participates in the divine nature beyond every created species, God alone (ActusPurus) is its principal per se efficient cause; no creature is a principal per se cause, though creatures may act instrumentally."
-/
theorem thm_I_II_q112_a1 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.q112a1_gratiaExceditNaturamCreatam ∧
    M.q112a1_deusEstCausaPrincipalisPerSe ∧
    ¬ M.q112a1_creaturaEstCausaPrincipalisPerSe ∧
    M.q112a1_creaturaPotestEsseInstrumentalis ∧
    M.q112a1_modusCausalitatisPrincipali = CausalitasModus.perSe ∧
    M.q112a1_modusCausalitatisPrincipali ≠ CausalitasModus.perAccidens ∧
    M.q112a1_gradusDei = GradusEntis.actusPurusDeus ∧
    (∀ {U : Type} (O : OntologiaPrima U) (d : U),
      O.gradus d = M.q112a1_gradusDei →
      O.esseIdemCumEssentia d ∧ ¬ O.habetPotentiamPass d ∧ ¬ O.materiaPrima d) := by
  rcases hB with ⟨_, hIP, _, _, _, hQ112, _, _⟩
  have h1091 := M.ip.bridge_ip_1091_motio_et_status_viae hIP.1
  have h1095 := M.ip.bridge_ip_1095_causa_principalis_et_necessitas hIP.2.2.2.2
  rcases hQ112 with ⟨hExc, hDeusC, hNoCrC, hCrInst, hMod, hGrad, _⟩
  refine ⟨hExc, hDeusC, hNoCrC, hCrInst, hMod, ?_, hGrad, ?_⟩
  · rw [hMod]; exact h1095.1
  · intro U O d hd
    rw [hGrad] at hd
    exact h1091.2 O d hd

/--
@provenance st_id="I-II.q112.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Motus", "GratiaOperans"]
@english_summary "A disposition through free will is ordinarily required for receiving habitual grace, whereas no prior human preparation is required for God's operating motion that itself causes the preparation."
-/
theorem thm_I_II_q112_a2 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    M.q112a2_requiritPraeparationem .donumHabituale ∧
    ¬ M.q112a2_requiritPraeparationem .auxiliumMotusDivini ∧
    M.q112a2_motioDivinaCausatPraeparationem := by
  rcases hB with ⟨_, _, _, _, _, hQ112, _, _⟩
  rcases hQ112 with ⟨_, _, _, _, _, _, hReqHab, hNoReqMot, hCaus, _⟩
  exact ⟨hReqHab, hNoReqMot, hCaus⟩

/--
@provenance st_id="I-II.q112.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Conveniens", "Natura"]
@english_summary "Considered from free will alone, preparation imposes no absolute necessity on God to grant grace; considered as moved by God, grace follows infallibly by suppositional necessity (implying possibility) without collapsing into absolute necessity."
-/
theorem thm_I_II_q112_a3 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    ¬ M.modalitas.necessariumAbsolute (M.q112a3_praeparatioExSe → M.q112a3_conferturGratia) ∧
    M.modalitas.necessariumExSuppositione (M.q112a3_praeparatioADeoMovente → M.q112a3_conferturGratia) ∧
    M.modalitas.possibile (M.q112a3_praeparatioADeoMovente → M.q112a3_conferturGratia) ∧
    ¬ M.modalitas.necessariumAbsolute (M.q112a3_praeparatioADeoMovente → M.q112a3_conferturGratia) := by
  rcases hB with ⟨_, hIP, _, _, _, hQ112, _, _⟩
  have h1095 := M.ip.bridge_ip_1095_causa_principalis_et_necessitas hIP.2.2.2.2
  rcases hQ112 with ⟨_, _, _, _, _, _, _, _, _, hNoAbs1, hSupp, hNoAbs2, _⟩
  exact ⟨hNoAbs1, hSupp,
    h1095.2.1 M.modalitas (M.q112a3_praeparatioADeoMovente → M.q112a3_conferturGratia) hSupp,
    hNoAbs2⟩

/--
@provenance st_id="I-II.q112.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Participatio", "Simpliciter", "Habitus"]
@english_summary "Grace is equal secundum quid with respect to its ultimate end yet unequal simpliciter across recipients, varying in degree of participation primarily according to God's free disposing measure."
-/
theorem thm_I_II_q112_a4 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    (¬ M.q112a4_aequalitasGratiae.simpliciter () ∧
      M.q112a4_aequalitasGratiae.secundumQuid .exParteFinisUltimi ()) ∧
    M.q112a4_maiorExMensuraDeiDisponentis ∧
    M.q112a4_gradusPrimus ≠ M.q112a4_gradusSecundus := by
  rcases hB with ⟨_, hIP, _, _, _, hQ112, _, _⟩
  have h1092 := M.ip.bridge_ip_1092_simpliciter_et_actus_humanus hIP.2.1
  rcases hQ112 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hEqSec, hNoEqSimp, hMens, hNeq, _⟩
  exact ⟨h1092.1 M.q112a4_aequalitasGratiae () .exParteFinisUltimi hNoEqSimp hEqSec,
    hMens, hNeq⟩

/--
@provenance st_id="I-II.q112.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Intentio", "PeccatumMortale", "Ratio", "Persona"]
@english_summary "In status viae man cannot know with natural demonstrative certainty that he possesses grace; he knows it infallibly only by special revelation, and otherwise imperfectly through conjectural signs."
-/
theorem thm_I_II_q112_a5 (M : I_II_Q109_Q112_DeGratiaState) (hB : RespondeoBody M) :
    (M.q112a5_scitGratiamInVia .perRevelationem ∧
      M.q112a5_certitudoInfallibilis .perRevelationem) ∧
    (¬ M.q112a5_scitGratiamInVia .perCertitudinemDemonstrativam ∧
      ¬ M.q112a5_certitudoInfallibilis .perCertitudinemDemonstrativam) ∧
    (M.q112a5_scitGratiamInVia .perSignaConiecturalia ∧
      ¬ M.q112a5_certitudoInfallibilis .perSignaConiecturalia) ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) := by
  rcases hB with ⟨_, hIP, _, _, _, hQ112, _, _⟩
  have h1091 := M.ip.bridge_ip_1091_motio_et_status_viae hIP.1
  rcases hQ112 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hRev, hRevCert, hNoDem, hNoDemCert, hSign, hNoSignCert⟩
  exact ⟨⟨hRev, hRevCert⟩, ⟨hNoDem, hNoDemCert⟩, ⟨hSign, hNoSignCert⟩, h1091.1⟩

end FormalSumma.Adjudicated.I_II_Q109_Q112_DeGratia
