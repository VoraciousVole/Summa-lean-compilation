import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
BlindB pure specification module for ST I-II, qq. 109–112 (*De Gratia*):
  - q. 109 (aa. 1–10): Necessity of grace (with q.109 a.1 `[PHYS]` isolated via `PhysicalCosmology` and q.109 a.10 `[NON-BIJ]`)
  - q. 110 (aa. 1–4):  Essence of grace (with q.110 a.4 `[NON-BIJ]`)
  - q. 111 (aa. 1–5):  Division of grace
  - q. 112 (aa. 1–5):  Cause of grace

Register: `S3_ACTION_LAW_VIRTUE` | Authorship: `AUTHENTIC_ST` | Specification-only module.
-/
namespace FormalSumma.BlindB.I_II_Q109_Q112_DeGratia

open FormalSumma.Kernel

/-! ### Domain Enums and Disputatio Helpers -/

/-- State of human nature: integral (`naturaIntegra`) vs. fallen/corrupted (`naturaCorrupta`). -/
inductive StatusNaturae where
  | naturaIntegra
  | naturaCorrupta
  deriving DecidableEq, Repr

/-- Order of truth knowable by a created intellect (`I-II.q109.a1`). -/
inductive GradusVeritatis where
  | verumNaturale
  | verumSupernaturale
  deriving DecidableEq, Repr

/-- Order of good willed or performed by man (`I-II.q109.a2`). -/
inductive GenusBoni where
  | bonumParticulareProportionale
  | bonumTotaleProportionale
  | bonumSupernaturale
  deriving DecidableEq, Repr

/-- Twofold love of God above all things (`I-II.q109.a3`). -/
inductive ModusAmorisDei where
  | amorNaturalis
  | amorCaritatis
  deriving DecidableEq, Repr

/-- Fulfillment of Law precepts: substance of the work vs. mode of charity (`I-II.q109.a4`). -/
inductive ModusImpletionisLegis where
  | substantiaOperis
  | modusCaritatis
  deriving DecidableEq, Repr

/-- Threefold detriment introduced by mortal sin (`I-II.q109.a7`). -/
inductive DetrimentumPeccati where
  | maculaAnimae
  | corruptioBoniNaturae
  | reatusPoenae
  deriving DecidableEq, Repr

/-- Distinction between mortal (`peccatumMortale`) and venial sin (`peccatumVeniale`) (`I-II.q109.a8`). -/
inductive GenusPeccati where
  | peccatumMortale
  | peccatumVeniale
  deriving DecidableEq, Repr

/-- Three senses of perseverance (`I-II.q109.a10`). -/
inductive ModusPerseverantiae where
  | habitusPerseverantiae
  | propositumPermanendi
  | perseverantiaFinalis
  deriving DecidableEq, Repr

/-- Three senses of the term `gratia` (`I-II.q110.a1`). -/
inductive SignificatioGratiae where
  | dilectioDei
  | donumGratisDatum
  | gratiarumActio
  deriving DecidableEq, Repr

/-- Subject distinction in the soul: `essentia` vs. operative `potentia` (`I-II.q110.a4`). -/
inductive SubiectumInAnima where
  | essentiaAnimae
  | potentiaAnimae
  deriving DecidableEq, Repr

/-- Primary division of grace (`I-II.q111.a1`, `I-II.q111.a5`). -/
inductive SpeciesGratiae where
  | gratiaGratumFaciens
  | gratiaGratisData
  deriving DecidableEq, Repr

/-- Twofold aspect of sanctifying grace: actual divine motion vs. habitual gift (`I-II.q110.a2`, `I-II.q111.a2`, `I-II.q112.a2`). -/
inductive AspectusGratiae where
  | auxiliumMovens
  | donumHabituale
  deriving DecidableEq, Repr

/-- Operating vs. cooperating ratio of grace (`I-II.q111.a2`). -/
inductive RatioGratiaeOperantis where
  | gratiaOperans
  | gratiaCooperans
  deriving DecidableEq, Repr

/-- Five ordered effects distinguishing prevenient vs. subsequent grace (`I-II.q111.a3`). -/
inductive EffectusGratiae where
  | sanatioAnimae
  | velleBonum
  | efficereBonum
  | perseverareInBono
  | pervenireAdGloriam
  deriving DecidableEq, Repr

/-- Canonical ordinal rank of the five effects of grace (`I-II.q111.a3`). -/
def ordoEffectus : EffectusGratiae → Nat
  | .sanatioAnimae      => 1
  | .velleBonum         => 2
  | .efficereBonum      => 3
  | .perseverareInBono  => 4
  | .pervenireAdGloriam => 5

/-- Three ministerial offices of gratuitous grace (`I-II.q111.a4`). -/
inductive OfficiumCharismatis where
  | cognitio
  | confirmatio
  | elocutio
  deriving DecidableEq, Repr

/-- Nine apostolic charisms enumerated in 1 Cor. 12:8–10 (`I-II.q111.a4`). -/
inductive CharismaApostolicum where
  | fides
  | sermoSapientiae
  | sermoScientiae
  | gratiaSanitatum
  | operatioVirtutum
  | prophetia
  | discretioSpirituum
  | generaLinguarum
  | interpretatioSermonum
  deriving DecidableEq, Repr

/-- Assignment of each of the nine charisms to its ministerial office (`I-II.q111.a4`). -/
def officiumDeCharismate : CharismaApostolicum → OfficiumCharismatis
  | .fides                 => .cognitio
  | .sermoSapientiae       => .cognitio
  | .sermoScientiae        => .cognitio
  | .gratiaSanitatum       => .confirmatio
  | .operatioVirtutum      => .confirmatio
  | .prophetia             => .confirmatio
  | .discretioSpirituum    => .confirmatio
  | .generaLinguarum       => .elocutio
  | .interpretatioSermonum => .elocutio

/-- Three ways of knowing whether one possesses grace (`I-II.q112.a5`). -/
inductive ModusCognoscendiGratiam where
  | perRevelationem
  | perScientiamCertam
  | coniecturaliterPerSigna
  deriving DecidableEq, Repr

/-- Classification of Disputatio reply relations for non-bijective articles. -/
inductive ModusResponsionis where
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

/-- Non-bijective Disputatio map for `I-II.q109.a10`: 3 OBJ, 1 SC, 2 RES, with `OBJ_2` answered directly in *respondeo*. -/
structure DisputatioNonBij_q109_a10 where
  numObj      : Nat
  numSc       : Nat
  numRes      : Nat
  targetOf    : Res_q109_a10 → Obj_q109_a10
  modeOfObj   : Obj_q109_a10 → ModusResponsionis
  countsExact : numObj = 3 ∧ numSc = 1 ∧ numRes = 2
  res1Map     : targetOf .res1 = .obj1 ∧ modeOfObj .obj1 = .refutedPremise
  res2Map     : targetOf .res2 = .obj3 ∧ modeOfObj .obj3 = .refutedPremise
  obj2Direct  : modeOfObj .obj2 = .directRespondeo ∧ ∀ r : Res_q109_a10, targetOf r ≠ .obj2

/-- Objections of `I-II.q110.a4` (4 OBJ). -/
inductive Obj_q110_a4 where
  | obj1 | obj2 | obj3 | obj4
  deriving DecidableEq, Repr

/-- Explicit replies (*ad*) of `I-II.q110.a4` (3 RES). -/
inductive Res_q110_a4 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Non-bijective Disputatio map for `I-II.q110.a4`: 4 OBJ, 1 SC, 3 RES, with `OBJ_2` answered directly in *respondeo*. -/
structure DisputatioNonBij_q110_a4 where
  numObj      : Nat
  numSc       : Nat
  numRes      : Nat
  targetOf    : Res_q110_a4 → Obj_q110_a4
  modeOfObj   : Obj_q110_a4 → ModusResponsionis
  countsExact : numObj = 4 ∧ numSc = 1 ∧ numRes = 3
  res1Map     : targetOf .res1 = .obj1 ∧ modeOfObj .obj1 = .distinguishedSecundumQuid
  res2Map     : targetOf .res2 = .obj3 ∧ modeOfObj .obj3 = .refutedPremise
  res3Map     : targetOf .res3 = .obj4 ∧ modeOfObj .obj4 = .refutedPremise
  obj2Direct  : modeOfObj .obj2 = .directRespondeo ∧ ∀ r : Res_q110_a4, targetOf r ≠ .obj2

/-! ### Core Specification Structure -/

/--
Unified specification interface for ST I-II, qq. 109–112 (*De Gratia*).
Integrates Kernel ontology (`OntologiaPrima`), distinctions (`QualifiedPred`, `DistinctioReEtRatione`),
modality (`OrdoModalis`), action/state tags (`StatusViae`, `GenusActus`), lexicon wrappers (`Essentia`,
`Esse`, `Natura`, `Ratio`, `Suppositum`), and isolated `PhysicalCosmology`.
-/
structure SpecI_II_Q109_Q112_DeGratia (U : Type) where
  ontologia                    : OntologiaPrima U
  modalitas                    : OrdoModalis
  deus                         : U
  deusEstActusPurus            : ontologia.gradus deus = GradusEntis.actusPurusDeus
  estHomo                      : U → Prop
  estPersona                   : Suppositum U → Prop
  estGratia                    : U → Prop
  estVirtusInfusa              : U → Prop
  estActusHumanus              : U → GenusActus → Prop
  statusViae                   : U → StatusViae
  statusNaturae                : U → StatusNaturae
  naturaHominis                : U → Natura U
  essentiaAnimae               : U → Essentia U
  esseSupernaturale            : U → Esse U
  ratioDistinctio              : DistinctioReEtRatione Ratio
  ratioOperans                 : Ratio
  ratioCooperans               : Ratio
  ratioPraeveniens             : Ratio
  ratioSubsequens              : Ratio
  distinctioGratiaEtVirtus     : DistinctioReEtRatione U
  -- q.109 a.1: knowledge of truth and physics-invariant divine motion
  lumenNaturaleIntellectus     : U → Prop
  potestCognoscereSineDonum    : U → GradusVeritatis → Prop
  requiritMotumDivinum         : PhysicalCosmology → U → Prop
  requiritLumenSuperadditum    : U → GradusVeritatis → Prop
  motusDivinusEstInvarians     : ∀ (c₁ c₂ : PhysicalCosmology) (x : U),
    estHomo x → (requiritMotumDivinum c₁ x ↔ requiritMotumDivinum c₂ x)
  -- q.109 a.2: willing/doing good (with simpliciter/secundum quid qualification)
  potestBonum                  : QualifiedPred (U × GenusBoni) StatusNaturae
  requiritAuxiliumMovens       : U → GenusBoni → Prop
  requiritGratiamSanantem      : U → Prop
  requiritGratiamVacantemElev  : U → GenusBoni → Prop
  -- q.109 a.3: loving God above all (natural vs. charity)
  potestDiligereDeumSuperOmnia : QualifiedPred (U × ModusAmorisDei) StatusNaturae
  requiritGratiamProAmore      : U → ModusAmorisDei → Prop
  -- q.109 a.4: fulfilling Law precepts
  potestImplerePraecepta       : U → ModusImpletionisLegis → Prop
  implereExCaritateRequiritG   : U → Prop
  -- q.109 a.5: meriting eternal life
  vitaAeternaExceeditNaturam   : U → Prop
  potestMereriVitamSineGratia  : U → Prop
  potestMereriVitamCumGratia   : U → Prop
  -- q.109 a.6: preparing oneself for grace
  potestPraeparareSineHabitu   : U → Prop
  potestPraeparareSineAuxilio  : U → Prop
  auxiliumPraeveniensNecess    : U → Prop
  -- q.109 a.7: rising from sin (threefold detriment)
  habetPeccatumMortale         : U → Prop
  reparatDetrimentumSineGratia : U → DetrimentumPeccati → Prop
  requiritGratiamAdResurgendum : U → DetrimentumPeccati → Prop
  potestCessareAbActuSineG     : QualifiedPred U DetrimentumPeccati
  -- q.109 a.8: avoiding sin
  potestVitareSingulum         : U → GenusPeccati → Prop
  potestVitareOmneDiu          : U → GenusPeccati → Prop
  -- q.109 a.9: post-grace necessity of further actual help
  habetGratiamHabitualem       : U → Prop
  potestBonumPostGratiamSineA  : U → Prop
  potestVitarePeccatumPostG    : U → Prop
  requiritUlteriusAuxilium     : U → Prop
  -- q.109 a.10: perseverance and non-bijective Disputatio map
  requiritAuxiliumPersev       : U → ModusPerseverantiae → Prop
  perseverantiaFinalisEstDonum : U → Prop
  disputatio_q109_a10          : DisputatioNonBij_q109_a10
  -- q.110 a.1: grace posits something real in the soul
  significatGratiam            : SignificatioGratiae → Prop
  dilectioDeiCausatBonum       : U → Prop
  ponitAliquidInAnima          : U → Prop
  effectusEstTemporalis        : QualifiedPred U SignificatioGratiae
  -- q.110 a.2: grace is a quality (inherent accident, not substance)
  estQualitasAnimae            : U → Prop
  estSubstantia                : U → Prop
  estMotusTransiensTantum      : U → Prop
  -- q.110 a.3: grace differs from infused virtue
  estParticipatioDivinaeNat    : U → Prop
  virtusFluitAGratia           : U → U → Prop
  -- q.110 a.4: subject of grace (essence vs. powers) and non-bijective Disputatio map
  subiectumGratiae             : SubiectumInAnima → Prop
  subiectumVirtutis            : SubiectumInAnima → Prop
  disputatio_q110_a4           : DisputatioNonBij_q110_a4
  -- q.111 a.1: sanctifying vs. gratuitous grace
  ordinatImmediateAdDeum       : SpeciesGratiae → Prop
  cooperaturAdSalutemAlterius  : SpeciesGratiae → Prop
  adBonumCommuneEcclesiae      : SpeciesGratiae → Prop
  -- q.111 a.2: operating vs. cooperating grace
  mensMoveturNonMovet          : AspectusGratiae → RatioGratiaeOperantis → Prop
  mensMoveturEtMovet           : AspectusGratiae → RatioGratiaeOperantis → Prop
  -- q.111 a.3: prevenient vs. subsequent grace
  praevenitEffectus            : EffectusGratiae → EffectusGratiae → Prop
  subsequiturEffectus          : EffectusGratiae → EffectusGratiae → Prop
  -- q.111 a.4: apostolic division of gratuitous grace
  charismaPertinetAd           : CharismaApostolicum → OfficiumCharismatis → Prop
  expletOrdinemCharismatum     : OfficiumCharismatis → Prop
  -- q.111 a.5: nobility comparison (gratum faciens vs. gratis data)
  digniorSimpliciter           : SpeciesGratiae → SpeciesGratiae → Prop
  manifestiorSecundumQuid      : QualifiedPred SpeciesGratiae OfficiumCharismatis
  -- q.112 a.1: God alone is principal efficient cause of grace
  causaEfficiensPrincipalis    : U → U → Prop
  causaInstrumentalis          : U → U → Prop
  exceditOmnemNaturamCreatam   : U → Prop
  -- q.112 a.2: disposition/preparation required for habitual grace, not actual motion
  requiritPraeparationem       : U → AspectusGratiae → Prop
  motioDivinaCausatPraep       : U → Prop
  -- q.112 a.3: necessity of grace given preparation (absolute vs. suppositional)
  praeparatioExSe              : U → Prop
  praeparatioADeoMovente       : U → Prop
  conferturGratia              : U → Prop
  -- q.112 a.4: inequality of grace across subjects
  aequalisExParteFinis         : U → U → Prop
  maiorInAliquo                : U → U → Prop
  exMensuraDeiDisponentis      : U → U → Prop
  gradusParticipationis        : QualifiedPred U AspectusGratiae
  -- q.112 a.5: knowledge of possessing grace
  potestScireSeHabereGratiam   : U → ModusCognoscendiGratiam → Prop
  certitudoInfallibilis        : U → ModusCognoscendiGratiam → Prop

/-! ### Article Specifications (`I-II.q109.a1` – `I-II.q112.a5`) -/

/--
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura", "CorpusCaeleste", "Ratio", "Participatio"]
@english_summary "Without gratuitous superadded light man can know truths proportionate to natural reason, though never supernatural truths; yet every intellectual act requires God's moving aid, invariant across PhysicalCosmology instantiations."
-/
def thesis_I_II_q109_a1 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x : U, S.estHomo x →
    S.lumenNaturaleIntellectus x ∧
    S.potestCognoscereSineDonum x .verumNaturale ∧
    ¬ S.potestCognoscereSineDonum x .verumSupernaturale ∧
    S.requiritLumenSuperadditum x .verumSupernaturale ∧
    (∀ c : PhysicalCosmology, S.requiritMotumDivinum c x) ∧
    (∀ c₁ c₂ : PhysicalCosmology,
      S.requiritMotumDivinum c₁ x ↔ S.requiritMotumDivinum c₂ x)

/--
@provenance st_id="I-II.q109.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Gratia", "Simpliciter", "Motus", "Virtus"]
@english_summary "In integral nature man can do natural proportionate good with divine motion (not supernatural good); in corrupted nature he falls short of total natural good without healing grace, though still able secundum quid to perform particular proportionate goods."
-/
def thesis_I_II_q109_a2 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x : U, S.estHomo x →
    (S.statusNaturae x = .naturaIntegra →
      S.potestBonum.secundumQuid .naturaIntegra (x, .bonumTotaleProportionale) ∧
      S.requiritAuxiliumMovens x .bonumTotaleProportionale ∧
      ¬ S.potestBonum.simpliciter (x, .bonumSupernaturale) ∧
      S.requiritGratiamVacantemElev x .bonumSupernaturale) ∧
    (S.statusNaturae x = .naturaCorrupta →
      S.potestBonum.secundumQuid .naturaCorrupta (x, .bonumParticulareProportionale) ∧
      ¬ S.potestBonum.simpliciter (x, .bonumTotaleProportionale) ∧
      S.requiritGratiamSanantem x ∧
      ¬ S.potestBonum.simpliciter (x, .bonumSupernaturale) ∧
      S.requiritGratiamVacantemElev x .bonumSupernaturale)

/--
@provenance st_id="I-II.q109.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Gratia", "Simpliciter", "Participatio"]
@english_summary "In integral nature man could love God above all by natural love without habitual grace; in corrupted nature even that natural love requires healing grace; loving God above all by charity always requires grace."
-/
def thesis_I_II_q109_a3 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x : U, S.estHomo x →
    (S.statusNaturae x = .naturaIntegra →
      S.potestDiligereDeumSuperOmnia.secundumQuid .naturaIntegra (x, .amorNaturalis) ∧
      ¬ S.potestDiligereDeumSuperOmnia.simpliciter (x, .amorCaritatis) ∧
      S.requiritGratiamProAmore x .amorCaritatis) ∧
    (S.statusNaturae x = .naturaCorrupta →
      ¬ S.potestDiligereDeumSuperOmnia.secundumQuid .naturaCorrupta (x, .amorNaturalis) ∧
      S.requiritGratiamProAmore x .amorNaturalis ∧
      ¬ S.potestDiligereDeumSuperOmnia.simpliciter (x, .amorCaritatis) ∧
      S.requiritGratiamProAmore x .amorCaritatis)

/--
@provenance st_id="I-II.q109.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Gratia", "Virtus", "Ratio"]
@english_summary "Fulfilling the Law as to the substance of the act was possible naturally in integral nature but not in corrupted nature; fulfilling it in the mode of charity requires sanctifying grace in both states."
-/
def thesis_I_II_q109_a4 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x : U, S.estHomo x →
    (S.statusNaturae x = .naturaIntegra →
      S.potestImplerePraecepta x .substantiaOperis) ∧
    (S.statusNaturae x = .naturaCorrupta →
      ¬ S.potestImplerePraecepta x .substantiaOperis) ∧
    ¬ S.potestImplerePraecepta x .modusCaritatis ∧
    S.implereExCaritateRequiritG x

/--
@provenance st_id="I-II.q109.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Participatio", "Virtus"]
@english_summary "Everlasting life exceeds the proportion of created human nature in every state; therefore man cannot merit everlasting life without grace."
-/
def thesis_I_II_q109_a5 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x : U, S.estHomo x →
    S.vitaAeternaExceeditNaturam x ∧
    ¬ S.potestMereriVitamSineGratia x ∧
    (S.habetGratiamHabitualem x → S.potestMereriVitamCumGratia x)

/--
@provenance st_id="I-II.q109.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Intentio", "GratiaOperans"]
@english_summary "Preparation for habitual grace does not require a prior habitual grace, avoiding infinite regress, yet it strictly requires the gratuitous interior motion of God turning the free will to Himself."
-/
def thesis_I_II_q109_a6 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x : U, S.estHomo x →
    S.potestPraeparareSineHabitu x ∧
    ¬ S.potestPraeparareSineAuxilio x ∧
    S.auxiliumPraeveniensNecess x

/--
@provenance st_id="I-II.q109.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Gratia", "Simpliciter", "Natura"]
@english_summary "Mortal sin incurs stain, corruption of natural good, and debt of eternal punishment; while man may cease from an act of sin secundum quid, he cannot repair any of the threefold detriment or rise from sin simpliciter without grace."
-/
def thesis_I_II_q109_a7 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x : U, S.estHomo x → S.habetPeccatumMortale x →
    (∀ d : DetrimentumPeccati,
      ¬ S.reparatDetrimentumSineGratia x d ∧ S.requiritGratiamAdResurgendum x d) ∧
    ¬ S.potestCessareAbActuSineG.simpliciter x ∧
    S.potestCessareAbActuSineG.secundumQuid .maculaAnimae x

/--
@provenance st_id="I-II.q109.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Natura", "Gratia", "Simpliciter"]
@english_summary "In integral nature man could avoid all sin; in corrupted nature without grace he can avoid single mortal sins for a time but not all mortal sins over the long run; even restored by grace in via, he cannot avoid all venial sins collectively without special privilege."
-/
def thesis_I_II_q109_a8 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x : U, S.estHomo x →
    (S.statusNaturae x = .naturaIntegra →
      S.potestVitareOmneDiu x .peccatumMortale ∧
      S.potestVitareOmneDiu x .peccatumVeniale) ∧
    (S.statusNaturae x = .naturaCorrupta → ¬ S.habetGratiamHabitualem x →
      S.potestVitareSingulum x .peccatumMortale ∧
      ¬ S.potestVitareOmneDiu x .peccatumMortale) ∧
    (S.statusViae x = .inVia → S.habetGratiamHabitualem x →
      S.potestVitareOmneDiu x .peccatumMortale ∧
      ¬ S.potestVitareOmneDiu x .peccatumVeniale)

/--
@provenance st_id="I-II.q109.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Habitus", "Natura"]
@english_summary "Even after receiving habitual grace, man in status viae still requires a further gratuitous divine help to act well and avoid sin, both because every creature requires divine motion to act and because corrupted nature remains imperfectly healed."
-/
def thesis_I_II_q109_a9 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x : U, S.estHomo x → S.statusViae x = .inVia → S.habetGratiamHabitualem x →
    ¬ S.potestBonumPostGratiamSineA x ∧
    ¬ S.potestVitarePeccatumPostG x ∧
    S.requiritUlteriusAuxilium x

/--
@provenance st_id="I-II.q109.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Intentio", "Motus"]
@english_summary "Distinguishing perseverance as habit, purpose, and final perseverance, even one possessing habitual grace requires further divine gratuitous help for final perseverance; non-bijective Disputatio has 3 OBJ, 1 SC, 2 RES with OBJ_2 answered directly in respondeo."
-/
def thesis_I_II_q109_a10 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  (∀ x : U, S.estHomo x → S.habetGratiamHabitualem x →
    S.requiritAuxiliumPersev x .perseverantiaFinalis ∧
    S.perseverantiaFinalisEstDonum x) ∧
  S.disputatio_q109_a10.numObj = 3 ∧
  S.disputatio_q109_a10.numSc = 1 ∧
  S.disputatio_q109_a10.numRes = 2 ∧
  S.disputatio_q109_a10.targetOf .res1 = .obj1 ∧
  S.disputatio_q109_a10.modeOfObj .obj1 = .refutedPremise ∧
  S.disputatio_q109_a10.targetOf .res2 = .obj3 ∧
  S.disputatio_q109_a10.modeOfObj .obj3 = .refutedPremise ∧
  S.disputatio_q109_a10.modeOfObj .obj2 = .directRespondeo ∧
  (∀ r : Res_q109_a10, S.disputatio_q109_a10.targetOf r ≠ .obj2)

/--
@provenance st_id="I-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Esse", "Simpliciter", "Persona"]
@english_summary "Grace is said in three ways (God's love, gratuitous gift, thanksgiving); because God's love infuses and causes goodness in the creature, sanctifying grace posits something real in the soul, temporal in its created effect while eternal in God's love."
-/
def thesis_I_II_q110_a1 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  (∀ s : SignificatioGratiae, S.significatGratiam s) ∧
  (∀ x : U, S.estHomo x → S.habetGratiamHabitualem x →
    S.dilectioDeiCausatBonum x ∧
    S.ponitAliquidInAnima x ∧
    ¬ S.effectusEstTemporalis.simpliciter x ∧
    S.effectusEstTemporalis.secundumQuid .donumGratisDatum x)

/--
@provenance st_id="I-II.q110.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Motus", "Esse"]
@english_summary "Beyond God's transient actual motion, habitual grace is a permanent accidental quality inherent in the soul, distinct from substance and from passing movement."
-/
def thesis_I_II_q110_a2 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ g : U, S.estGratia g →
    S.estQualitasAnimae g ∧
    S.ontologia.gradus g = GradusEntis.accidensInhaerens ∧
    S.ontologia.aptitudoAdSubiectum g ∧
    S.ontologia.inhaerentiaActualis g ∧
    ¬ S.estSubstantia g ∧
    ¬ S.estMotusTransiensTantum g

/--
@provenance st_id="I-II.q110.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Participatio", "Natura", "Habitus"]
@english_summary "Sanctifying grace is distinct from infused virtue: grace is a prior supernatural participation in the divine nature from which the infused virtues flow into the powers of the soul."
-/
def thesis_I_II_q110_a3 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ g v : U, S.estGratia g → S.estVirtusInfusa v →
    S.estParticipatioDivinaeNat g ∧
    ¬ S.distinctioGratiaEtVirtus.idemRe g v ∧
    S.distinctioGratiaEtVirtus.differensRatione g v ∧
    S.virtusFluitAGratia g v

/--
@provenance st_id="I-II.q110.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Essentia", "Virtus", "Esse", "Participatio"]
@english_summary "Because grace precedes infused virtue as a supernatural esse, its proper subject is the essence of the soul rather than any operative power; non-bijective Disputatio has 4 OBJ, 1 SC, 3 RES with OBJ_2 answered directly in respondeo."
-/
def thesis_I_II_q110_a4 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  S.subiectumGratiae .essentiaAnimae ∧
  ¬ S.subiectumGratiae .potentiaAnimae ∧
  S.subiectumVirtutis .potentiaAnimae ∧
  S.disputatio_q110_a4.numObj = 4 ∧
  S.disputatio_q110_a4.numSc = 1 ∧
  S.disputatio_q110_a4.numRes = 3 ∧
  S.disputatio_q110_a4.targetOf .res1 = .obj1 ∧
  S.disputatio_q110_a4.modeOfObj .obj1 = .distinguishedSecundumQuid ∧
  S.disputatio_q110_a4.targetOf .res2 = .obj3 ∧
  S.disputatio_q110_a4.modeOfObj .obj3 = .refutedPremise ∧
  S.disputatio_q110_a4.targetOf .res3 = .obj4 ∧
  S.disputatio_q110_a4.modeOfObj .obj4 = .refutedPremise ∧
  S.disputatio_q110_a4.modeOfObj .obj2 = .directRespondeo ∧
  (∀ r : Res_q110_a4, S.disputatio_q110_a4.targetOf r ≠ .obj2)

/--
@provenance st_id="I-II.q111.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Conveniens", "BonumCommune", "Persona"]
@english_summary "Grace is fittingly divided into sanctifying grace (gratia gratum faciens), which immediately unites man to God, and gratuitous grace (gratia gratis data), which equips one to cooperate in the salvation of others for the common good of the Church."
-/
def thesis_I_II_q111_a1 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  S.ordinatImmediateAdDeum .gratiaGratumFaciens ∧
  ¬ S.ordinatImmediateAdDeum .gratiaGratisData ∧
  S.cooperaturAdSalutemAlterius .gratiaGratisData ∧
  S.adBonumCommuneEcclesiae .gratiaGratisData

/--
@provenance st_id="I-II.q111.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["GratiaOperans", "GratiaCooperans", "Gratia", "Habitus", "Motus", "Ratio"]
@english_summary "In both its actual-motion and habitual-gift aspects, one grace is distinguished by ratio into operating grace (where the mind is moved without moving) and cooperating grace (where the mind both is moved and moves)."
-/
def thesis_I_II_q111_a2 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  S.ratioDistinctio.idemRe S.ratioOperans S.ratioCooperans ∧
  S.ratioDistinctio.differensRatione S.ratioOperans S.ratioCooperans ∧
  (∀ a : AspectusGratiae,
    S.mensMoveturNonMovet a .gratiaOperans ∧
    S.mensMoveturEtMovet a .gratiaCooperans ∧
    ¬ S.mensMoveturEtMovet a .gratiaOperans)

/--
@provenance st_id="I-II.q111.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Ratio", "Conveniens", "Motus"]
@english_summary "Prevenient and subsequent grace signify the same grace distinguished in ratio by causal priority among its five ordered effects: healing, willing good, doing good, persevering, and attaining glory."
-/
def thesis_I_II_q111_a3 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  S.ratioDistinctio.idemRe S.ratioPraeveniens S.ratioSubsequens ∧
  S.ratioDistinctio.differensRatione S.ratioPraeveniens S.ratioSubsequens ∧
  (∀ e₁ e₂ : EffectusGratiae,
    (S.praevenitEffectus e₁ e₂ ↔ ordoEffectus e₁ < ordoEffectus e₂) ∧
    (S.subsequiturEffectus e₂ e₁ ↔ ordoEffectus e₁ < ordoEffectus e₂))

/--
@provenance st_id="I-II.q111.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Conveniens", "BonumCommune", "Ratio"]
@english_summary "The nine Pauline charisms of gratuitous grace fittingly cover the three requirements for instructing others in divine things: fullness of knowledge (3), confirmation of truth (4), and fitting expression (2)."
-/
def thesis_I_II_q111_a4 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  (∀ c : CharismaApostolicum, S.charismaPertinetAd c (officiumDeCharismate c)) ∧
  (∀ o : OfficiumCharismatis, S.expletOrdinemCharismatum o)

/--
@provenance st_id="I-II.q111.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Simpliciter", "BonumCommune", "Virtus"]
@english_summary "Sanctifying grace is simpliciter nobler than gratuitous grace because it directly unites man to the ultimate end itself, whereas gratuitous grace is instrumental toward another's union, even if more manifest secundum quid."
-/
def thesis_I_II_q111_a5 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  S.digniorSimpliciter .gratiaGratumFaciens .gratiaGratisData ∧
  ¬ S.digniorSimpliciter .gratiaGratisData .gratiaGratumFaciens ∧
  ¬ S.manifestiorSecundumQuid.simpliciter .gratiaGratisData ∧
  S.manifestiorSecundumQuid.secundumQuid .confirmatio .gratiaGratisData

/--
@provenance st_id="I-II.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Participatio", "Natura", "Esse"]
@english_summary "Because grace is a participation in the divine nature exceeding every created nature, God alone (ActusPurus) is its principal efficient cause; creatures can act at most instrumentally."
-/
def thesis_I_II_q112_a1 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  S.ontologia.gradus S.deus = GradusEntis.actusPurusDeus ∧
  ∀ g c : U, S.estGratia g →
    S.exceditOmnemNaturamCreatam g ∧
    S.causaEfficiensPrincipalis S.deus g ∧
    (S.causaEfficiensPrincipalis c g → c = S.deus) ∧
    (c ≠ S.deus → S.causaInstrumentalis c g ∨ ¬ S.causaEfficiensPrincipalis c g)

/--
@provenance st_id="I-II.q112.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Habitus", "Motus", "GratiaOperans"]
@english_summary "Habitual grace ordinarily presupposes a preparation or disposition of the free will, whereas divine actual motion (auxilium) presupposes no prior human preparation because it causes that preparation itself."
-/
def thesis_I_II_q112_a2 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x : U, S.estHomo x →
    S.requiritPraeparationem x .donumHabituale ∧
    ¬ S.requiritPraeparationem x .auxiliumMovens ∧
    S.motioDivinaCausatPraep x

/--
@provenance st_id="I-II.q112.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Conveniens", "Ratio"]
@english_summary "Human preparation considered in itself imposes no absolute necessity on God to grant grace; considered as moved by God toward grace, it infallibly attains grace by suppositional necessity."
-/
def thesis_I_II_q112_a3 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x : U, S.estHomo x →
    ¬ S.modalitas.necessariumAbsolute (S.praeparatioExSe x → S.conferturGratia x) ∧
    S.modalitas.necessariumExSuppositione (S.praeparatioADeoMovente x → S.conferturGratia x)

/--
@provenance st_id="I-II.q112.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Participatio", "Simpliciter", "Natura"]
@english_summary "As to its ultimate end grace does not vary specifically among recipients, yet as to intensity of participation in the subject grace is greater in one than in another according to God's free disposing measure."
-/
def thesis_I_II_q112_a4 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x y : U, S.estHomo x → S.estHomo y →
    S.aequalisExParteFinis x y ∧
    (S.maiorInAliquo x y → S.exMensuraDeiDisponentis x y) ∧
    ¬ S.gradusParticipationis.simpliciter x ∧
    S.gradusParticipationis.secundumQuid .donumHabituale x

/--
@provenance st_id="I-II.q112.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PeccatumMortale", "Ratio", "Persona"]
@english_summary "Man may know he possesses grace with infallible certainty only by special divine revelation; ordinarily in status viae he lacks certain scientific knowledge of his grace and knows it only conjecturally through signs."
-/
def thesis_I_II_q112_a5 {U : Type} (S : SpecI_II_Q109_Q112_DeGratia U) : Prop :=
  ∀ x : U, S.estHomo x → S.statusViae x = .inVia →
    S.potestScireSeHabereGratiam x .perRevelationem ∧
    S.certitudoInfallibilis x .perRevelationem ∧
    ¬ S.potestScireSeHabereGratiam x .perScientiamCertam ∧
    ¬ S.certitudoInfallibilis x .perScientiamCertam ∧
    S.potestScireSeHabereGratiam x .coniecturaliterPerSigna ∧
    ¬ S.certitudoInfallibilis x .coniecturaliterPerSigna

end FormalSumma.BlindB.I_II_Q109_Q112_DeGratia
