import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw

/-!
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusCardinalis", "Fortitudo", "Timor", "Audacia", "Sustinere", "Aggredi", "Martyrium", "Caritas", "Fides", "Intimiditas", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "BonumCommune", "Beatitudo", "Habitus", "Imperium", "Ratio", "Simpliciter", "SecundumSe", "Vitium", "Iustitia"]
@english_summary "Pure specification-only BlindA formalization of Summa Theologiae II-II qq. 123-127 (De Fortitudine, Martyrio, Timore, Intimiditate, et Audacia), including explicit non-bijective Disputatio encodings for II-II.q123.a3, a7, a9, a12, and II-II.q125.a4."
-/
namespace FormalSumma.BlindA.II_II_Q123_Q127_DeFortitudine

open FormalSumma.Kernel

/-- The four cardinal virtues compared in `ST II-II, q. 123, a. 12`. -/
inductive VirtusCardinalis where
  | prudentia
  | iustitia
  | fortitudo
  | temperantia
  deriving DecidableEq, Repr

/-- Respects (`respectus`) under which fortitude and related acts are qualified (`simpliciter` vs. `secundum quid`). -/
inductive RespectusFortitudinis where
  | firmitasContraMortem
  | excellensGenusActus
  | praeparatioAnimi
  | manifestatioHabitus
  | involuntariumMixtum
  | martyriumSimilitudinarium
  | bonumPropriumHabitui
  | finisUltimusBeatitudo
  | arduitasMateriae
  deriving DecidableEq, Repr

/-- Principal acts of fortitude (`ST II-II, q. 123, a. 6`). -/
inductive ActusFortitudinis where
  | sustinere
  | aggredi
  deriving DecidableEq, Repr

/-- Dialectic status of a Scholastic reply (`responsum`) relative to an objection or `sed contra`. -/
inductive StatusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  | directRespondeo
  deriving DecidableEq, Repr

/-- Target node of a reply inside an article's `Disputatio` structure. -/
inductive ScopumDisputationis where
  | obj (n : Nat)
  | sedContra (n : Nat)
  deriving DecidableEq, Repr

/-- Explicit many-to-many link between a reply (or direct `respondeo`) and its target(s). -/
structure VinculumDisputationis where
  responsum : Option Nat
  scopum    : ScopumDisputationis
  status    : StatusResponsionis
  deriving DecidableEq, Repr

/-- Disputatio map for `II-II.q123.a3`: `RES_1` jointly refutes `OBJ_1`, `OBJ_2`, `OBJ_3`; `RES_2->OBJ_2`; `RES_3->OBJ_3`. -/
def disputatio_II_II_q123_a3 : List VinculumDisputationis :=
  [ ⟨some 1, .obj 1, .refutedPremise⟩
  , ⟨some 1, .obj 2, .refutedPremise⟩
  , ⟨some 1, .obj 3, .refutedPremise⟩
  , ⟨some 2, .obj 2, .refutedPremise⟩
  , ⟨some 3, .obj 3, .refutedPremise⟩ ]

/-- Disputatio map for `II-II.q123.a7`: `0 RES`; the `respondeo` directly resolves `OBJ_1`, `OBJ_2`, `OBJ_3`. -/
def disputatio_II_II_q123_a7 : List VinculumDisputationis :=
  [ ⟨none, .obj 1, .directRespondeo⟩
  , ⟨none, .obj 2, .directRespondeo⟩
  , ⟨none, .obj 3, .directRespondeo⟩ ]

/-- Disputatio map for `II-II.q123.a9`: `0 RES`; the `respondeo` directly resolves `OBJ_1`, `OBJ_2`, `OBJ_3`. -/
def disputatio_II_II_q123_a9 : List VinculumDisputationis :=
  [ ⟨none, .obj 1, .directRespondeo⟩
  , ⟨none, .obj 2, .directRespondeo⟩
  , ⟨none, .obj 3, .directRespondeo⟩ ]

/-- Disputatio map for `II-II.q123.a12`: 3 `OBJ`, 2 `SC`, 4 `RES` (`RES_3` concedes `OBJ_3` secundum quid; `RES_4` qualifies `SC_1`). -/
def disputatio_II_II_q123_a12 : List VinculumDisputationis :=
  [ ⟨some 1, .obj 1, .refutedPremise⟩
  , ⟨some 2, .obj 2, .refutedPremise⟩
  , ⟨some 3, .obj 3, .concededSecundumQuid⟩
  , ⟨some 4, .sedContra 1, .qualifiedSedContra⟩ ]

/-- Disputatio map for `II-II.q125.a4`: `RES_1->OBJ_1`; `RES_2` jointly refutes `OBJ_1`, `OBJ_2`, `OBJ_3`; `RES_3->OBJ_3`. -/
def disputatio_II_II_q125_a4 : List VinculumDisputationis :=
  [ ⟨some 1, .obj 1, .refutedPremise⟩
  , ⟨some 2, .obj 1, .refutedPremise⟩
  , ⟨some 2, .obj 2, .refutedPremise⟩
  , ⟨some 2, .obj 3, .refutedPremise⟩
  , ⟨some 3, .obj 3, .refutedPremise⟩ ]

/-- Core Thomistic specification interface covering `ST II-II, qq. 123-127` (fortitude, martyrdom, fear, fearlessness, daring). -/
structure SpecII_II_Q123_Q127_DeFortitudine (U : Type) where
  regestum               : RegestumLogicum
  persona                : U → Prop
  bonumCommune           : U → Prop
  beatitudo              : U → Prop
  essentia               : U → Prop
  esse                   : U → Prop
  habitus                : U → Prop
  habitualiter           : U → Prop
  motus                  : U → Prop
  imperium               : U → U → Prop
  ratioRecta             : U → Prop
  virtus                 : U → Prop
  virtusSpecialis        : U → Prop
  virtusCardinalis       : U → Prop
  mediumFortitudinis     : MediumVirtutis
  genusActus             : U → GenusActus
  fortitudo              : U → Prop
  firmitasAnimi          : U → Prop
  reprimitTimorem        : U → Prop
  moderaturAudaciam      : U → Prop
  circaTimoresEtAudacias : U → Prop
  periculumMortis        : U → Prop
  periculumBellicum      : U → Prop
  periculumAnalogum      : U → Prop
  modusCausalitatis      : U → CausalitasModus
  actusFortis            : U → ActusFortitudinis → Prop
  difficilius            : ActusFortitudinis → ActusFortitudinis → Prop
  praecipuusActus        : ActusFortitudinis → Prop
  finisProximus          : U → U → Prop
  finisUltimus           : U → U → Prop
  bonumPropriumHabitui   : U → Prop
  delectatioSpiritualis  : U → Prop
  tristitiaSensibilis    : U → Prop
  repentinum             : U → Prop
  praeparatioAnimi       : U → Prop
  manifestatHabitum      : U → Prop
  ira                    : U → Prop
  iraModerataRatione     : U → Prop
  utiturIra              : U → U → Prop
  ordoCardinalium        : VirtusCardinalis → Nat
  excellitCardinalis     : QualifiedPred VirtusCardinalis RespectusFortitudinis
  martyrium              : U → Prop
  eliciturAFortitudine   : U → Prop
  imperaturACaritate     : U → Prop
  caritas                : U → Prop
  fides                  : U → Prop
  perfectioActus         : QualifiedPred U RespectusFortitudinis
  morsActualis           : U → Prop
  deRationeMartyrii      : U → Prop
  referturAdFidem        : U → Prop
  causaMartyrii          : U → Prop
  distinctioCaritasFort  : DistinctioReEtRatione U
  timor                  : U → Prop
  inordinatus            : U → Prop
  vitium                 : U → Prop
  peccatum               : U → Prop
  peccatumMortale        : U → Prop
  peccatumVeniale        : U → Prop
  contrariusFortitudini  : U → Prop
  contraLegemDivinam     : U → Prop
  voluntarium            : QualifiedPred U RespectusFortitudinis
  excusat                : QualifiedPred U RespectusFortitudinis
  diminuitPeccatum       : U → Prop
  intimiditas            : U → Prop
  defectusTimorisDebiti  : U → Prop
  defectusAmoris         : U → Prop
  superbiaVelHebetudo    : U → Prop
  audacia                : U → Prop
  excessusAudaciae       : U → Prop
  bonumVirtutis          : U → Prop
  facitBonumHabentem     : U → Prop
  redditOpusBonum        : U → Prop
  sustinetAdFinemBonum   : U → Prop
  vincula                : ArticulusId → List VinculumDisputationis
  regestum_S3            : regestum = .S3_ACTION_LAW_VIRTUE
  medium_rationis        : mediumFortitudinis = .mediumRationis

/--
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Virtus", "Habitus", "Ratio", "Bonum", "Persona"]
@english_summary "Fortitude is a virtue because it removes the obstacle of fear of grave bodily harm and preserves firmness in the good of reason, making both the agent and the act good."
-/
def thesis_II_II_q123_a1 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f, S.fortitudo f →
    S.habitus f ∧ S.virtus f ∧ S.firmitasAnimi f ∧ S.facitBonumHabentem f ∧ S.redditOpusBonum f

/--
@provenance st_id="II-II.q123.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Virtus", "VirtusSpecialis", "FirmitasAnimi", "PericulumMortis"]
@english_summary "Taken as a special virtue rather than a general condition of every virtue, fortitude imparts firmness of mind specifically in the face of the greatest dangers, namely dangers of death."
-/
def thesis_II_II_q123_a2 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f, S.fortitudo f →
    S.virtusSpecialis f ∧ S.firmitasAnimi f ∧ S.periculumMortis f ∧ S.mediumFortitudinis = .mediumRationis

/--
@provenance st_id="II-II.q123.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Timor", "Audacia", "Ratio", "MediumRationis"]
@english_summary "Fortitude is concerned with both fears and darings, curbing fear and moderating daring according to reason. Non-bijective Disputatio: RES_1 jointly refutes OBJ_1, OBJ_2, and OBJ_3; RES_2 refutes OBJ_2; RES_3 refutes OBJ_3."
-/
def thesis_II_II_q123_a3 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  (∀ f, S.fortitudo f →
    S.circaTimoresEtAudacias f ∧ S.reprimitTimorem f ∧ S.moderaturAudaciam f ∧ S.ratioRecta f) ∧
  S.vincula ⟨"II-II.q123.a3"⟩ = disputatio_II_II_q123_a3

/--
@provenance st_id="II-II.q123.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Timor", "PericulumMortis", "PerSe", "PerAccidens"]
@english_summary "Fortitude is properly and primarily about dangers of death, the greatest of bodily evils, and secondarily about lesser dangers insofar as they are ordered to or reflect firmness against death."
-/
def thesis_II_II_q123_a4 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f, S.fortitudo f →
    S.periculumMortis f ∧ S.modusCausalitatis f = .perSe ∧
    (∀ d, S.periculumAnalogum d → S.periculumMortis d → S.reprimitTimorem d)

/--
@provenance st_id="II-II.q123.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "ResBellicae", "PericulumMortis", "BonumCommune", "Iustitia"]
@english_summary "Fortitude is properly about dangers of death in battle, and extends analogously to other contests where a person directly faces death for the common good, justice, or faith."
-/
def thesis_II_II_q123_a5 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f, S.fortitudo f →
    (∀ x, S.periculumBellicum x → S.periculumMortis x ∧ S.bonumCommune x) ∧
    (∀ x, S.periculumAnalogum x → S.periculumMortis x → S.bonumCommune x → S.sustinetAdFinemBonum x)

/--
@provenance st_id="II-II.q123.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Sustinere", "Aggredi", "PraecipuusActus"]
@english_summary "Endurance (sustinere) is the chief act of fortitude, because enduring a threatening evil is harder than attacking (aggredi)."
-/
def thesis_II_II_q123_a6 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  S.praecipuusActus .sustinere ∧
  ¬ S.praecipuusActus .aggredi ∧
  S.difficilius .sustinere .aggredi

/--
@provenance st_id="II-II.q123.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "BonumProprium", "Habitus", "Beatitudo", "FinisProximus", "FinisUltimus"]
@english_summary "The brave person acts for the good of the habit as proximate end and for God or beatitude as ultimate end. Non-bijective Disputatio: 0 separate RES; respondeo directly resolves OBJ_1, OBJ_2, and OBJ_3."
-/
def thesis_II_II_q123_a7 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  (∀ a, S.genusActus a = .actusHumanus →
    (∃ fp fu, S.finisProximus a fp ∧ S.bonumPropriumHabitui fp ∧
              S.finisUltimus a fu ∧ S.beatitudo fu)) ∧
  S.vincula ⟨"II-II.q123.a7"⟩ = disputatio_II_II_q123_a7

/--
@provenance st_id="II-II.q123.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Delectatio", "TristitiaSensibilis", "Actus", "Ratio"]
@english_summary "The brave person takes spiritual delight in the virtuous act itself, even while experiencing sensible sorrow from bodily pain and fear of death."
-/
def thesis_II_II_q123_a8 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ a, (S.actusFortis a .sustinere ∨ S.actusFortis a .aggredi) →
    S.delectatioSpiritualis a ∧ (S.periculumMortis a → S.tristitiaSensibilis a)

/--
@provenance st_id="II-II.q123.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Repentina", "Habitus", "PraeparatioAnimi", "Ratio"]
@english_summary "In sudden dangers the pre-existing habit of fortitude is most clearly revealed, yet the operation of fortitude properly benefits from rational preparation of mind. Non-bijective Disputatio: 0 separate RES; respondeo directly resolves OBJ_1, OBJ_2, and OBJ_3."
-/
def thesis_II_II_q123_a9 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  (∀ x, S.repentinum x → S.manifestatHabitum x) ∧
  (∀ x, S.praeparatioAnimi x → S.ratioRecta x) ∧
  S.vincula ⟨"II-II.q123.a9"⟩ = disputatio_II_II_q123_a9

/--
@provenance st_id="II-II.q123.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Ira", "Imperium", "Ratio", "Aggredi", "Motus"]
@english_summary "The brave person employs anger moderately in action, especially in attack, not as a blind passion overriding reason, but as guided and commanded by reason."
-/
def thesis_II_II_q123_a10 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f i, S.fortitudo f → S.utiturIra f i →
    S.ira i ∧ S.iraModerataRatione i ∧ S.imperium f i ∧ S.ratioRecta f

/--
@provenance st_id="II-II.q123.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "VirtusCardinalis", "FirmitasAnimi", "PericulumMortis"]
@english_summary "Fortitude is a cardinal virtue because steadfastness of mind against the greatest obstacle—fear of death—is a principal condition required for all moral action."
-/
def thesis_II_II_q123_a11 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ f, S.fortitudo f → S.virtusCardinalis f ∧ S.firmitasAnimi f

/--
@provenance st_id="II-II.q123.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "VirtusCardinalis", "Prudentia", "Iustitia", "Temperantia", "Simpliciter", "SecundumSe"]
@english_summary "Among cardinal virtues simpliciter, prudence holds first rank, then justice, then fortitude, then temperance; fortitude can still excel secundum quid in firmness against death. Non-bijective Disputatio: 3 OBJ, 2 SC, 4 RES (RES_3 concedes OBJ_3 secundum quid; RES_4 qualifies SC_1)."
-/
def thesis_II_II_q123_a12 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  (S.ordoCardinalium .prudentia < S.ordoCardinalium .iustitia ∧
   S.ordoCardinalium .iustitia < S.ordoCardinalium .fortitudo ∧
   S.ordoCardinalium .fortitudo < S.ordoCardinalium .temperantia) ∧
  ¬ S.excellitCardinalis.simpliciter .fortitudo ∧
  S.excellitCardinalis.secundumQuid .firmitasContraMortem .fortitudo ∧
  S.vincula ⟨"II-II.q123.a12"⟩ = disputatio_II_II_q123_a12

/--
@provenance st_id="II-II.q124.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Virtus", "FirmitasAnimi", "PericulumMortis", "BonumVirtutis"]
@english_summary "Martyrdom is an act of virtue because it holds the will steadfastly in the good of truth and justice despite the greatest bodily peril, namely death."
-/
def thesis_II_II_q124_a1 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ m, S.martyrium m →
    S.genusActus m = .actusHumanus ∧ S.virtus m ∧ S.firmitasAnimi m ∧ S.sustinetAdFinemBonum m

/--
@provenance st_id="II-II.q124.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Fortitudo", "Caritas", "Imperium", "Habitualiter"]
@english_summary "Martyrdom is elicited as an act of fortitude, while charity serves as its primary motivating and commanding virtue."
-/
def thesis_II_II_q124_a2 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ m, S.martyrium m →
    S.eliciturAFortitudine m ∧ S.imperaturACaritate m ∧
    (∃ c, S.caritas c ∧ S.imperium c m ∧ S.distinctioCaritasFort.differensRatione c m)

/--
@provenance st_id="II-II.q124.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Perfectio", "Caritas", "Simpliciter", "SecundumSe"]
@english_summary "Martyrdom is an act of the greatest perfection in its kind as the highest proof of charity, while charity itself as commanding virtue remains superior simpliciter."
-/
def thesis_II_II_q124_a3 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ m, S.martyrium m →
    S.perfectioActus.secundumQuid .excellensGenusActus m ∧
    ¬ S.perfectioActus.simpliciter m ∧
    S.imperaturACaritate m

/--
@provenance st_id="II-II.q124.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Mors", "Essentia", "SecundumSe"]
@english_summary "Actual death is essential to the full notion of martyrdom; lesser sufferings without death are called martyrdom only by likeness or secundum quid."
-/
def thesis_II_II_q124_a4 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ m, S.martyrium m →
    (S.deRationeMartyrii m ↔ S.morsActualis m) ∧
    (¬ S.morsActualis m → S.perfectioActus.secundumQuid .martyriumSimilitudinarium m)

/--
@provenance st_id="II-II.q124.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Fides", "Iustitia", "BonumVirtutis", "Causa"]
@english_summary "Faith is the proper cause of martyrdom, encompassing any virtuous act insofar as it is referred to God and grounded in divine faith and truth."
-/
def thesis_II_II_q124_a5 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ m, S.martyrium m →
    (S.causaMartyrii m ↔ (S.fides m ∨ (S.bonumVirtutis m ∧ S.referturAdFidem m)))

/--
@provenance st_id="II-II.q125.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "Peccatum", "Inordinatus", "Ratio", "Vitium"]
@english_summary "Fear is a sin only when it is inordinate, departing from the measure of right reason; rightly ordered fear is not sinful."
-/
def thesis_II_II_q125_a1 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ t, S.timor t → (S.peccatum t ↔ S.inordinatus t) ∧ (S.inordinatus t → ¬ S.ratioRecta t)

/--
@provenance st_id="II-II.q125.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "Peccatum", "Fortitudo", "Vitium", "PericulumMortis"]
@english_summary "The sin of inordinate fear is specifically opposed to fortitude, which moderates fear in the face of grave perils."
-/
def thesis_II_II_q125_a2 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ t, S.timor t → S.inordinatus t → S.vitium t ∧ S.contrariusFortitudini t

/--
@provenance st_id="II-II.q125.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "PeccatumMortale", "PeccatumVeniale", "Caritas", "LexDivina"]
@english_summary "Inordinate fear is a mortal sin when it moves the agent contrary to divine law or charity; otherwise it is a venial sin."
-/
def thesis_II_II_q125_a3 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ t, S.timor t → S.peccatum t →
    (S.peccatumMortale t ↔ S.contraLegemDivinam t) ∧
    (¬ S.contraLegemDivinam t → S.peccatumVeniale t)

/--
@provenance st_id="II-II.q125.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "Voluntarium", "Peccatum", "Simpliciter", "SecundumSe"]
@english_summary "Fear does not excuse from sin simpliciter because the act remains voluntary simpliciter though mixed with involuntary secundum quid, yet it diminishes sin. Non-bijective Disputatio: RES_1->OBJ_1; RES_2 jointly refutes OBJ_1, OBJ_2, OBJ_3; RES_3->OBJ_3."
-/
def thesis_II_II_q125_a4 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  (∀ t, S.timor t → S.peccatum t →
    S.voluntarium.simpliciter t ∧
    S.voluntarium.secundumQuid .involuntariumMixtum t ∧
    ¬ S.excusat.simpliciter t ∧
    S.diminuitPeccatum t) ∧
  S.vincula ⟨"II-II.q125.a4"⟩ = disputatio_II_II_q125_a4

/--
@provenance st_id="II-II.q126.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intimiditas", "Timor", "Peccatum", "Vitium", "Ratio"]
@english_summary "Fearlessness is sinful when it arises from defect of love, pride, or dullness of mind contrary to right reason."
-/
def thesis_II_II_q126_a1 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ x, S.intimiditas x →
    (S.peccatum x ↔ (S.defectusAmoris x ∨ S.superbiaVelHebetudo x)) ∧
    (S.peccatum x → ¬ S.ratioRecta x)

/--
@provenance st_id="II-II.q126.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intimiditas", "Fortitudo", "Vitium", "Timor", "MediumRationis"]
@english_summary "Fearlessness is opposed to fortitude by defect of due fear, falling short of the rational mean."
-/
def thesis_II_II_q126_a2 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ x, S.intimiditas x → S.peccatum x →
    S.vitium x ∧ S.defectusTimorisDebiti x ∧ S.contrariusFortitudini x

/--
@provenance st_id="II-II.q127.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Audacia", "Peccatum", "Inordinatus", "Ratio", "Motus"]
@english_summary "Daring is a sin when it exceeds the measure of right reason; rightly ordered daring is morally permissible or good."
-/
def thesis_II_II_q127_a1 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ a, S.audacia a → (S.peccatum a ↔ S.inordinatus a) ∧ (S.inordinatus a → ¬ S.ratioRecta a)

/--
@provenance st_id="II-II.q127.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Audacia", "Fortitudo", "Vitium", "Excessus", "MediumRationis"]
@english_summary "Inordinate daring is opposed to fortitude by excess, departing from the rational mean."
-/
def thesis_II_II_q127_a2 {U : Type} (S : SpecII_II_Q123_Q127_DeFortitudine U) : Prop :=
  ∀ a, S.audacia a → S.peccatum a →
    S.vitium a ∧ S.excessusAudaciae a ∧ S.contrariusFortitudini a

end FormalSumma.BlindA.II_II_Q123_Q127_DeFortitudine
