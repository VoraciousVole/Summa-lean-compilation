import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.II_II_Q123_Q127_DeFortitudine

/-!
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusCardinalis", "Fortitudo", "Timor", "Audacia", "Sustinere", "Aggredi", "Martyrium", "Caritas", "Fides", "Intimiditas", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "BonumCommune", "Beatitudo", "Habitus", "Habitualiter", "Imperium", "Ratio", "Simpliciter", "SecundumSe", "Vitium", "Iustitia", "Esse", "Essentia", "Motus", "Persona"]
@english_summary "Adjudicated formalization of Summa Theologiae II-II, qq. 123-127 (De Fortitudine, Martyrio, Timore, Intimiditate, et Audacia; 25 articles) reconciling competing specifications against Kernel contracts and explicit ImplicitPremises (IP-1231..IP-1235), with explicit non-bijective Disputatio structures for II-II.q123.a3, a7, a9, a12, and II-II.q125.a4."
-/
namespace FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q123_Q127_DeFortitudine

/-! ### Domain Enums & Non-Bijective Disputatio Representation -/

/-- The four cardinal virtues compared in `ST II-II, q. 123, a. 12`. -/
inductive CardinalVirtue where
  | prudentia
  | iustitia
  | fortitudo
  | temperantia
  deriving DecidableEq, Repr

/-- Principal acts of fortitude (`ST II-II, q. 123, a. 6, 10`). -/
inductive ActusFortitudinis where
  | sustinere
  | aggredi
  deriving DecidableEq, Repr

/-- Dialectic resolution mode for a Scholastic reply (`responsum`) inside a `Disputatio`. -/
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

/-- Proposition-level non-bijective `Disputatio` schema (`m` objections, `n` sed contra, `k` replies). -/
structure SchemaDisputatio (m n k : Nat) where
  obiectum    : Fin m → Prop
  sedContra   : Fin n → Prop
  responsio   : Fin k → Prop
  directeResp : Fin m → Prop

/-- Canonical many-to-many link map for `II-II.q123.a3`: `RES_1` refutes `OBJ_1, OBJ_2, OBJ_3`; `RES_2->OBJ_2`; `RES_3->OBJ_3`. -/
def disputatio_II_II_q123_a3 : List VinculumDisputationis :=
  [ ⟨some 1, .obj 1, .refutedPremise⟩
  , ⟨some 1, .obj 2, .refutedPremise⟩
  , ⟨some 1, .obj 3, .refutedPremise⟩
  , ⟨some 2, .obj 2, .refutedPremise⟩
  , ⟨some 3, .obj 3, .refutedPremise⟩ ]

/-- Canonical link map for `II-II.q123.a7`: `0 RES`; `respondeo` directly resolves `OBJ_1, OBJ_2, OBJ_3`. -/
def disputatio_II_II_q123_a7 : List VinculumDisputationis :=
  [ ⟨none, .obj 1, .directRespondeo⟩
  , ⟨none, .obj 2, .directRespondeo⟩
  , ⟨none, .obj 3, .directRespondeo⟩ ]

/-- Canonical link map for `II-II.q123.a9`: `0 RES`; `respondeo` directly resolves `OBJ_1, OBJ_2, OBJ_3`. -/
def disputatio_II_II_q123_a9 : List VinculumDisputationis :=
  [ ⟨none, .obj 1, .directRespondeo⟩
  , ⟨none, .obj 2, .directRespondeo⟩
  , ⟨none, .obj 3, .directRespondeo⟩ ]

/-- Canonical link map for `II-II.q123.a12`: 3 `OBJ`, 2 `SC`, 4 `RES` (`RES_3` concedes `OBJ_3` secundum quid; `RES_4` qualifies `SC_2`). -/
def disputatio_II_II_q123_a12 : List VinculumDisputationis :=
  [ ⟨some 1, .obj 1, .refutedPremise⟩
  , ⟨some 2, .obj 2, .refutedPremise⟩
  , ⟨some 3, .obj 3, .concededSecundumQuid⟩
  , ⟨some 4, .sedContra 2, .qualifiedSedContra⟩ ]

/-- Canonical link map for `II-II.q125.a4`: `RES_1->OBJ_1`; `RES_2` refutes `OBJ_1, OBJ_2, OBJ_3`; `RES_3->OBJ_3`. -/
def disputatio_II_II_q125_a4 : List VinculumDisputationis :=
  [ ⟨some 1, .obj 1, .refutedPremise⟩
  , ⟨some 2, .obj 1, .refutedPremise⟩
  , ⟨some 2, .obj 2, .refutedPremise⟩
  , ⟨some 2, .obj 3, .refutedPremise⟩
  , ⟨some 3, .obj 3, .refutedPremise⟩ ]

/-! ### Open Adjudicated State Record -/

/--
Open, clean state record for `ST II-II, qq. 123-127` (*De Fortitudine*).
Each key doctrinal thesis of Aquinas is represented as an individual `Prop` field (alongside
Kernel-typed metadata and the five explicit non-bijective `Disputatio` structures), so a
separate verifier can instantiate it over a concrete domain model and flip individual fields
for counterfeit-satisfiable mutant checks.
-/
structure II_II_Q123_Q127_DeFortitudineState where
  /-- Explicit unstated Scholastic, Aristotelian, and Patristic bridge premises (`IP-1231`..`IP-1235`). -/
  ip : ImplicitPremisesII_II_Q123_Q127_DeFortitudine

  /-- Register classification (locked to `S3_ACTION_LAW_VIRTUE`). -/
  regestum : RegestumLogicum

  /-- Mean of moral virtue proper to fortitude (`MediumVirtutis.mediumRationis`). -/
  mediumFortitudinis : MediumVirtutis

  /-- Cardinal virtue ranking index (lower number = higher rank *simpliciter*). -/
  ordoCardinalium : CardinalVirtue → Nat

  /-- `q123.a1`: Fortitude is a habitual virtue imparting firmness in the good of reason, making both possessor and act good. -/
  fortitudoEstVirtus : Prop

  /-- `q123.a2`: Fortitude names both a general condition of every virtue (firmness) and a special virtue against dangers of death. -/
  fortitudoGeneralisEtSpecialis : Prop

  /-- `q123.a3`: Fortitude governs both fears and darings, principally restraining fear and secondarily moderating daring by right reason. -/
  fortitudoCircaTimoresEtAudacias : Prop

  /-- `q123.a4`: Fortitude is *per se* and primarily about dangers of death, and secondarily about lesser bodily evils related to death. -/
  fortitudoCircaPericulaMortis : Prop

  /-- `q123.a5`: Fortitude is properly about dangers of death in battle for the `BonumCommune`, and analogously in other deadly perils for a good end. -/
  fortitudoInRebusBellicisEtAnalogis : Prop

  /-- `q123.a6`: Endurance (`sustinere`) is the chief, harder, and nobler act of fortitude over attack (`aggredi`), both as `actusHumanus`. -/
  sustinereEstPraecipuusActus : Prop

  /-- `q123.a7`: The brave agent acts for the good of the habit as proximate end and God/beatitude as ultimate end. -/
  duplexFinisActusFortitudinis : Prop

  /-- `q123.a8`: Spiritual delight in the virtuous act outweighs sensible sorrow from bodily pain, though sorrow may hinder actual fruition. -/
  delectatioSpiritualisCumTristitiaSensibili : Prop

  /-- `q123.a9`: Sudden perils best manifest a pre-existing habit of fortitude, while premeditation prepares deliberate rational choice. -/
  repentinaManifestantHabitumCumPraemeditatione : Prop

  /-- `q123.a10`: Fortitude uses reason-moderated anger instrumentally in attack (`aggredi`), never immoderately and not in pure endurance (`sustinere`). -/
  iraModerataInstrumentalisInAggredi : Prop

  /-- `q123.a11`: Fortitude is a cardinal virtue (`VirtusCardinalis`) providing firmness against the greatest obstacle to moral action. -/
  fortitudoEstVirtusCardinalis : Prop

  /-- `q123.a12`: Among cardinal virtues *simpliciter*, prudence > justice > fortitude > temperance; fortitude excels *secundum quid* in firmness against death. -/
  fortitudoExcellitSecundumQuidNonSimpliciter : Prop

  /-- `q124.a1`: Martyrdom is a deliberate act of virtue (`actusHumanus`) holding the will steadfastly in truth and justice unto death. -/
  martyriumEstActusVirtutis : Prop

  /-- `q124.a2`: Martyrdom is elicited by fortitude and commanded by charity (`Imperium`), identical in reality yet distinct in *ratio*. -/
  martyriumElicitumAFortitudineImperatumACaritate : Prop

  /-- `q124.a3`: Martyrdom is the greatest act *secundum quid* (as proof of charity and supreme in fortitude's genus), not superior to charity *simpliciter*. -/
  martyriumMaximaPerfectioSecundumQuid : Prop

  /-- `q124.a4`: Actual death is *de ratione martyrii*; non-fatal suffering is martyrdom only by likeness (`secundum quid`). -/
  morsActualisDeRationeMartyrii : Prop

  /-- `q124.a5`: Faith is the proper formal cause of martyrdom, encompassing every good of virtue referred to God and divine truth. -/
  fidesCausaPropriaMartyriiEtBonumAdDeum : Prop

  /-- `q125.a1`: Fear is a sin iff inordinate (departing from right reason); rightly ordered fear is not sinful. -/
  timorEstPeccatumIffInordinatus : Prop

  /-- `q125.a2`: Inordinate excessive fear is a vice specifically opposed to fortitude. -/
  timorInordinatusOpponiturFortitudini : Prop

  /-- `q125.a3`: Inordinate fear is mortal sin when contrary to divine law/charity, and venial sin when compatible with charity. -/
  timorPeccatumMortaleVelVeniale : Prop

  /-- `q125.a4`: Under *mixtum voluntarium*, fear does not excuse from sin *simpliciter*, diminishes sin proportionally, and excuses *secundum quid* when removing use of reason. -/
  timorNonExcusatSimpliciterDiminuitPeccatum : Prop

  /-- `q126.a1`: Fearlessness (`intimiditas`) is sinful when from defect of due love, pride, or dullness of mind, and blameless when grounded in divine hope. -/
  intimiditasPeccatumExDefectuAmorisNonSpe : Prop

  /-- `q126.a2`: Sinful fearlessness (defect of due fear) is a vice opposed to fortitude relative to `mediumRationis`. -/
  intimiditasOpponiturFortitudini : Prop

  /-- `q127.a1`: Daring (`audacia`) as passion is indifferent *secundum se* and sinful only when excessive/inordinate beyond right reason. -/
  audaciaIndifferensSecundumSePeccatumExExcessu : Prop

  /-- `q127.a2`: Inordinate daring (excess beyond `mediumRationis`) is a vice opposed to fortitude. -/
  audaciaInordinataOpponiturFortitudini : Prop

  /-- Explicit non-bijective `Disputatio` link maps for the 5 flagged articles. -/
  vincula_q123_a3  : List VinculumDisputationis
  vincula_q123_a7  : List VinculumDisputationis
  vincula_q123_a9  : List VinculumDisputationis
  vincula_q123_a12 : List VinculumDisputationis
  vincula_q125_a4  : List VinculumDisputationis

  /-- Explicit proposition-level `Disputatio` schemas for the 5 flagged articles. -/
  disp_q123_a3  : SchemaDisputatio 3 1 3
  disp_q123_a7  : SchemaDisputatio 3 1 0
  disp_q123_a9  : SchemaDisputatio 3 1 0
  disp_q123_a12 : SchemaDisputatio 3 2 4
  disp_q125_a4  : SchemaDisputatio 3 1 3

/-! ### Non-Bijective Disputatio Soundness Predicates -/

/-- Soundness of the non-bijective `Disputatio` for `II-II.q123.a3`: `RES_1` jointly refutes `OBJ_1..3`; `RES_2->OBJ_2`; `RES_3->OBJ_3`. -/
def disputatioSound_q123_a3 (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.vincula_q123_a3 = disputatio_II_II_q123_a3 ∧
  (M.disp_q123_a3.responsio ⟨0, by decide⟩ →
    ¬ M.disp_q123_a3.obiectum ⟨0, by decide⟩ ∧
    ¬ M.disp_q123_a3.obiectum ⟨1, by decide⟩ ∧
    ¬ M.disp_q123_a3.obiectum ⟨2, by decide⟩) ∧
  (M.disp_q123_a3.responsio ⟨1, by decide⟩ →
    ¬ M.disp_q123_a3.obiectum ⟨1, by decide⟩) ∧
  (M.disp_q123_a3.responsio ⟨2, by decide⟩ →
    ¬ M.disp_q123_a3.obiectum ⟨2, by decide⟩)

/-- Soundness of the non-bijective `Disputatio` for `II-II.q123.a7`: `0 RES`; `respondeo` directly resolves `OBJ_1..3`. -/
def disputatioSound_q123_a7 (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.vincula_q123_a7 = disputatio_II_II_q123_a7 ∧
  M.disp_q123_a7.directeResp ⟨0, by decide⟩ ∧
  M.disp_q123_a7.directeResp ⟨1, by decide⟩ ∧
  M.disp_q123_a7.directeResp ⟨2, by decide⟩

/-- Soundness of the non-bijective `Disputatio` for `II-II.q123.a9`: `0 RES`; `respondeo` directly resolves `OBJ_1..3`. -/
def disputatioSound_q123_a9 (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.vincula_q123_a9 = disputatio_II_II_q123_a9 ∧
  M.disp_q123_a9.directeResp ⟨0, by decide⟩ ∧
  M.disp_q123_a9.directeResp ⟨1, by decide⟩ ∧
  M.disp_q123_a9.directeResp ⟨2, by decide⟩

/-- Soundness of the non-bijective `Disputatio` for `II-II.q123.a12`: 3 `OBJ`, 2 `SC`, 4 `RES` (`RES_3` concedes `OBJ_3` *secundum quid*; `RES_4` qualifies `SC_2`). -/
def disputatioSound_q123_a12 (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.vincula_q123_a12 = disputatio_II_II_q123_a12 ∧
  (M.disp_q123_a12.responsio ⟨0, by decide⟩ → ¬ M.disp_q123_a12.obiectum ⟨0, by decide⟩) ∧
  (M.disp_q123_a12.responsio ⟨1, by decide⟩ → ¬ M.disp_q123_a12.obiectum ⟨1, by decide⟩) ∧
  (M.disp_q123_a12.responsio ⟨2, by decide⟩ → M.disp_q123_a12.obiectum ⟨2, by decide⟩) ∧
  (M.disp_q123_a12.responsio ⟨3, by decide⟩ → M.disp_q123_a12.sedContra ⟨1, by decide⟩)

/-- Soundness of the non-bijective `Disputatio` for `II-II.q125.a4`: `RES_1->OBJ_1`; `RES_2` jointly refutes `OBJ_1..3`; `RES_3->OBJ_3`. -/
def disputatioSound_q125_a4 (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.vincula_q125_a4 = disputatio_II_II_q125_a4 ∧
  (M.disp_q125_a4.responsio ⟨0, by decide⟩ → ¬ M.disp_q125_a4.obiectum ⟨0, by decide⟩) ∧
  (M.disp_q125_a4.responsio ⟨1, by decide⟩ →
    ¬ M.disp_q125_a4.obiectum ⟨0, by decide⟩ ∧
    ¬ M.disp_q125_a4.obiectum ⟨1, by decide⟩ ∧
    ¬ M.disp_q125_a4.obiectum ⟨2, by decide⟩) ∧
  (M.disp_q125_a4.responsio ⟨2, by decide⟩ → ¬ M.disp_q125_a4.obiectum ⟨2, by decide⟩)

/-! ### Restrictive RespondeoBody Conjunction -/

/-- Conjunction of the five explicit `ImplicitPremises` (`IP-1231`..`IP-1235`). -/
def IPBody (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.ip.ip_1231_fortitudo_generalis_specialis_et_ordo_cardinalium ∧
  M.ip.ip_1232_sustinere_duplex_finis_delectatio_et_ira_instrumentalis ∧
  M.ip.ip_1233_martyrium_elicitum_imperatum_et_causa_fidei ∧
  M.ip.ip_1234_timor_inordinatus_et_voluntarium_mixtum ∧
  M.ip.ip_1235_prioritas_amoris_intimiditas_et_audacia_ultra_medium

/-- Locked Kernel metadata and cardinal virtue ranking (`S3_ACTION_LAW_VIRTUE`, `mediumRationis`). -/
def MetaBody (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE ∧
  M.mediumFortitudinis = MediumVirtutis.mediumRationis ∧
  M.ordoCardinalium .prudentia < M.ordoCardinalium .iustitia ∧
  M.ordoCardinalium .iustitia < M.ordoCardinalium .fortitudo ∧
  M.ordoCardinalium .fortitudo < M.ordoCardinalium .temperantia

/-- Doctrinal conjunction for `ST II-II, q. 123` (aa. 1-12). -/
def Q123Body (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.fortitudoEstVirtus ∧
  M.fortitudoGeneralisEtSpecialis ∧
  M.fortitudoCircaTimoresEtAudacias ∧
  M.fortitudoCircaPericulaMortis ∧
  M.fortitudoInRebusBellicisEtAnalogis ∧
  M.sustinereEstPraecipuusActus ∧
  M.duplexFinisActusFortitudinis ∧
  M.delectatioSpiritualisCumTristitiaSensibili ∧
  M.repentinaManifestantHabitumCumPraemeditatione ∧
  M.iraModerataInstrumentalisInAggredi ∧
  M.fortitudoEstVirtusCardinalis ∧
  M.fortitudoExcellitSecundumQuidNonSimpliciter

/-- Doctrinal conjunction for `ST II-II, q. 124` (aa. 1-5). -/
def Q124Body (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.martyriumEstActusVirtutis ∧
  M.martyriumElicitumAFortitudineImperatumACaritate ∧
  M.martyriumMaximaPerfectioSecundumQuid ∧
  M.morsActualisDeRationeMartyrii ∧
  M.fidesCausaPropriaMartyriiEtBonumAdDeum

/-- Doctrinal conjunction for `ST II-II, q. 125` (aa. 1-4). -/
def Q125Body (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.timorEstPeccatumIffInordinatus ∧
  M.timorInordinatusOpponiturFortitudini ∧
  M.timorPeccatumMortaleVelVeniale ∧
  M.timorNonExcusatSimpliciterDiminuitPeccatum

/-- Doctrinal conjunction for `ST II-II, q. 126` (aa. 1-2). -/
def Q126Body (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.intimiditasPeccatumExDefectuAmorisNonSpe ∧
  M.intimiditasOpponiturFortitudini

/-- Doctrinal conjunction for `ST II-II, q. 127` (aa. 1-2). -/
def Q127Body (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  M.audaciaIndifferensSecundumSePeccatumExExcessu ∧
  M.audaciaInordinataOpponiturFortitudini

/-- Conjunction of all five non-bijective `Disputatio` soundness predicates. -/
def DisputatioBody (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  disputatioSound_q123_a3 M ∧
  disputatioSound_q123_a7 M ∧
  disputatioSound_q123_a9 M ∧
  disputatioSound_q123_a12 M ∧
  disputatioSound_q125_a4 M

/--
Restrictive body predicate conjoining:
1. All five explicit `ImplicitPremises` (`IP-1231`..`IP-1235`),
2. Locked Kernel metadata (`S3_ACTION_LAW_VIRTUE`, `MediumVirtutis.mediumRationis`, cardinal virtue ranking),
3. All 25 doctrinal propositions of `ST II-II, qq. 123-127`, and
4. Full non-bijective `Disputatio` soundness for `q123.a3`, `q123.a7`, `q123.a9`, `q123.a12`, and `q125.a4`.
-/
def RespondeoBody (M : II_II_Q123_Q127_DeFortitudineState) : Prop :=
  IPBody M ∧
  MetaBody M ∧
  Q123Body M ∧
  Q124Body M ∧
  Q125Body M ∧
  Q126Body M ∧
  Q127Body M ∧
  DisputatioBody M

/-! ### Private Projection Helpers -/

private theorem rb_ip {M : II_II_Q123_Q127_DeFortitudineState} (hB : RespondeoBody M) :
    IPBody M := hB.1

private theorem rb_meta {M : II_II_Q123_Q127_DeFortitudineState} (hB : RespondeoBody M) :
    MetaBody M := hB.2.1

private theorem rb_q123 {M : II_II_Q123_Q127_DeFortitudineState} (hB : RespondeoBody M) :
    Q123Body M := hB.2.2.1

private theorem rb_q124 {M : II_II_Q123_Q127_DeFortitudineState} (hB : RespondeoBody M) :
    Q124Body M := hB.2.2.2.1

private theorem rb_q125 {M : II_II_Q123_Q127_DeFortitudineState} (hB : RespondeoBody M) :
    Q125Body M := hB.2.2.2.2.1

private theorem rb_q126 {M : II_II_Q123_Q127_DeFortitudineState} (hB : RespondeoBody M) :
    Q126Body M := hB.2.2.2.2.2.1

private theorem rb_q127 {M : II_II_Q123_Q127_DeFortitudineState} (hB : RespondeoBody M) :
    Q127Body M := hB.2.2.2.2.2.2.1

private theorem rb_disp {M : II_II_Q123_Q127_DeFortitudineState} (hB : RespondeoBody M) :
    DisputatioBody M := hB.2.2.2.2.2.2.2

/-! ### Adjudicated Theorems (25 Articles: `II-II.q123.a1` .. `II-II.q127.a2`) -/

/--
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Virtus", "Habitus", "Ratio", "Persona"]
@english_summary "Fortitude is a virtue because it firmly binds the will to the good of reason against grave bodily evils, making both its possessor and its operation good under the rational mean."
-/
theorem thm_II_II_q123_a1 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.fortitudoEstVirtus ∧
    M.regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE ∧
    M.mediumFortitudinis = MediumVirtutis.mediumRationis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei := by
  have h1231 := M.ip.bridge_ip_1231_fortitudo_et_cardinales (rb_ip hB).1
  exact ⟨(rb_q123 hB).1, (rb_meta hB).1, (rb_meta hB).2.1, h1231.1⟩

/--
@provenance st_id="II-II.q123.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Virtus", "VirtusCardinalis", "Simpliciter", "SecundumSe"]
@english_summary "Fortitude signifies both a general condition of every virtue (firmness of mind) and a special cardinal virtue concerned specifically with dangers of death."
-/
theorem thm_II_II_q123_a2 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.fortitudoGeneralisEtSpecialis ∧
    M.fortitudoEstVirtus ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens := by
  have h1231 := M.ip.bridge_ip_1231_fortitudo_et_cardinales (rb_ip hB).1
  exact ⟨(rb_q123 hB).2.1, (rb_q123 hB).1, h1231.2.1⟩

/--
@provenance st_id="II-II.q123.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Timor", "Audacia", "Ratio", "Motus"]
@english_summary "Fortitude governs fears and darings, principally restraining fear and secondarily moderating daring according to the rational mean. Non-bijective Disputatio: RES_1 jointly refutes OBJ_1, OBJ_2, OBJ_3; RES_2 refutes OBJ_2; RES_3 refutes OBJ_3."
-/
theorem thm_II_II_q123_a3 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.fortitudoCircaTimoresEtAudacias ∧
    M.mediumFortitudinis = MediumVirtutis.mediumRationis ∧
    M.vincula_q123_a3 = disputatio_II_II_q123_a3 ∧
    (M.disp_q123_a3.responsio ⟨0, by decide⟩ →
      ¬ M.disp_q123_a3.obiectum ⟨0, by decide⟩ ∧
      ¬ M.disp_q123_a3.obiectum ⟨1, by decide⟩ ∧
      ¬ M.disp_q123_a3.obiectum ⟨2, by decide⟩) ∧
    (M.disp_q123_a3.responsio ⟨1, by decide⟩ →
      ¬ M.disp_q123_a3.obiectum ⟨1, by decide⟩) ∧
    (M.disp_q123_a3.responsio ⟨2, by decide⟩ →
      ¬ M.disp_q123_a3.obiectum ⟨2, by decide⟩) := by
  have hd := (rb_disp hB).1
  exact ⟨(rb_q123 hB).2.2.1, (rb_meta hB).2.1, hd.1, hd.2.1, hd.2.2.1, hd.2.2.2⟩

/--
@provenance st_id="II-II.q123.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Timor", "Essentia", "SecundumSe"]
@english_summary "Fortitude is per se and primarily about dangers of death, the greatest natural bodily evil, and secondarily about lesser bodily evils insofar as they relate to death."
-/
theorem thm_II_II_q123_a4 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.fortitudoCircaPericulaMortis ∧
    M.fortitudoCircaTimoresEtAudacias ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens := by
  have h1231 := M.ip.bridge_ip_1231_fortitudo_et_cardinales (rb_ip hB).1
  exact ⟨(rb_q123 hB).2.2.2.1, (rb_q123 hB).2.2.1, h1231.2.1⟩

/--
@provenance st_id="II-II.q123.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "BonumCommune", "Iustitia", "Simpliciter"]
@english_summary "Fortitude is properly about dangers of death in battle for the common good, and extends analogously to other deadly perils sustained for justice, faith, or a good work."
-/
theorem thm_II_II_q123_a5 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.fortitudoInRebusBellicisEtAnalogis ∧
    M.fortitudoCircaPericulaMortis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei := by
  have h1231 := M.ip.bridge_ip_1231_fortitudo_et_cardinales (rb_ip hB).1
  exact ⟨(rb_q123 hB).2.2.2.2.1, (rb_q123 hB).2.2.2.1, h1231.1⟩

/--
@provenance st_id="II-II.q123.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Virtus", "Motus", "Ratio"]
@english_summary "Endurance (sustinere) is the chief act of fortitude, harder and nobler than attack (aggredi), distinguishing deliberate actusHumanus from non-deliberate actusHominis."
-/
theorem thm_II_II_q123_a6 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.sustinereEstPraecipuusActus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    ActusFortitudinis.sustinere ≠ ActusFortitudinis.aggredi := by
  have h1232 := M.ip.bridge_ip_1232_sustinere_et_finis (rb_ip hB).2.1
  exact ⟨(rb_q123 hB).2.2.2.2.2.1, h1232.1, fun h => ActusFortitudinis.noConfusion h⟩

/--
@provenance st_id="II-II.q123.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Habitus", "Beatitudo", "Ratio"]
@english_summary "The brave agent acts for the good of the habit as proximate end and God or beatitude as ultimate end (idem re, differens ratione). Non-bijective Disputatio: 0 separate RES; respondeo directly resolves OBJ_1, OBJ_2, and OBJ_3."
-/
theorem thm_II_II_q123_a7 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.duplexFinisActusFortitudinis ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "actusFortitudinis") (Ratio.mk "actusFortitudinis") ∧
      D.differensRatione (Ratio.mk "finisProximusBonumHabitus") (Ratio.mk "finisUltimusBeatitudo")) ∧
    M.vincula_q123_a7 = disputatio_II_II_q123_a7 ∧
    M.disp_q123_a7.directeResp ⟨0, by decide⟩ ∧
    M.disp_q123_a7.directeResp ⟨1, by decide⟩ ∧
    M.disp_q123_a7.directeResp ⟨2, by decide⟩ := by
  have h1232 := M.ip.bridge_ip_1232_sustinere_et_finis (rb_ip hB).2.1
  have hd := (rb_disp hB).2.1
  exact ⟨(rb_q123 hB).2.2.2.2.2.2.1, h1232.2.2, hd.1, hd.2.1, hd.2.2.1, hd.2.2.2⟩

/--
@provenance st_id="II-II.q123.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Motus", "Ratio", "Beatitudo"]
@english_summary "The brave agent experiences spiritual delight in the virtuous act outweighing bodily pain, even though sensible sorrow can impede actual fruition of that delight."
-/
theorem thm_II_II_q123_a8 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.delectatioSpiritualisCumTristitiaSensibili ∧
    M.sustinereEstPraecipuusActus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis := by
  have h1232 := M.ip.bridge_ip_1232_sustinere_et_finis (rb_ip hB).2.1
  exact ⟨(rb_q123 hB).2.2.2.2.2.2.2.1, (rb_q123 hB).2.2.2.2.2.1, h1232.1⟩

/--
@provenance st_id="II-II.q123.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Habitus", "Habitualiter", "Ratio"]
@english_summary "Sudden perils best manifest the pre-existing habit of fortitude, whereas rational forethought prepares deliberate choice. Non-bijective Disputatio: 0 separate RES; respondeo directly resolves OBJ_1, OBJ_2, and OBJ_3."
-/
theorem thm_II_II_q123_a9 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.repentinaManifestantHabitumCumPraemeditatione ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.vincula_q123_a9 = disputatio_II_II_q123_a9 ∧
    M.disp_q123_a9.directeResp ⟨0, by decide⟩ ∧
    M.disp_q123_a9.directeResp ⟨1, by decide⟩ ∧
    M.disp_q123_a9.directeResp ⟨2, by decide⟩ := by
  have h1232 := M.ip.bridge_ip_1232_sustinere_et_finis (rb_ip hB).2.1
  have hd := (rb_disp hB).2.2.1
  exact ⟨(rb_q123 hB).2.2.2.2.2.2.2.2.1, h1232.1, hd.1, hd.2.1, hd.2.2.1, hd.2.2.2⟩

/--
@provenance st_id="II-II.q123.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Imperium", "Ratio", "Motus"]
@english_summary "Anger moderated and commanded by reason serves instrumentally and fittingly (without absolute necessity) in attack (aggredi), not as unmoderated passion and not in pure endurance (sustinere)."
-/
theorem thm_II_II_q123_a10 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.iraModerataInstrumentalisInAggredi ∧
    (∃ (O : OrdoModalis) (p : Prop), O.conveniens p ∧ ¬ O.necessariumAbsolute p) := by
  have h1232 := M.ip.bridge_ip_1232_sustinere_et_finis (rb_ip hB).2.1
  exact ⟨(rb_q123 hB).2.2.2.2.2.2.2.2.2.1, h1232.2.1⟩

/--
@provenance st_id="II-II.q123.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "VirtusCardinalis", "Virtus", "Ratio"]
@english_summary "Fortitude is a cardinal virtue because firmness of mind against the greatest sensible terror—fear of death—is a principal condition required for moral action."
-/
theorem thm_II_II_q123_a11 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.fortitudoEstVirtusCardinalis ∧
    M.fortitudoGeneralisEtSpecialis ∧
    M.mediumFortitudinis = MediumVirtutis.mediumRationis :=
  ⟨(rb_q123 hB).2.2.2.2.2.2.2.2.2.2.1, (rb_q123 hB).2.1, (rb_meta hB).2.1⟩

/--
@provenance st_id="II-II.q123.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "VirtusCardinalis", "Iustitia", "Simpliciter", "SecundumSe"]
@english_summary "Among cardinal virtues simpliciter, prudence precedes justice, justice precedes fortitude, and fortitude precedes temperance; fortitude excels secundum quid in firmness against death. Non-bijective Disputatio: 3 OBJ, 2 SC, 4 RES (RES_3 concedes OBJ_3 secundum quid; RES_4 qualifies SC_2)."
-/
theorem thm_II_II_q123_a12 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.fortitudoExcellitSecundumQuidNonSimpliciter ∧
    M.ordoCardinalium .prudentia < M.ordoCardinalium .iustitia ∧
    M.ordoCardinalium .iustitia < M.ordoCardinalium .fortitudo ∧
    M.ordoCardinalium .fortitudo < M.ordoCardinalium .temperantia ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ P.simpliciter (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes") ∧
      P.secundumQuid (Ratio.mk "firmitasContraTimoremMortis") (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes")) ∧
    M.vincula_q123_a12 = disputatio_II_II_q123_a12 ∧
    (M.disp_q123_a12.responsio ⟨0, by decide⟩ → ¬ M.disp_q123_a12.obiectum ⟨0, by decide⟩) ∧
    (M.disp_q123_a12.responsio ⟨1, by decide⟩ → ¬ M.disp_q123_a12.obiectum ⟨1, by decide⟩) ∧
    (M.disp_q123_a12.responsio ⟨2, by decide⟩ → M.disp_q123_a12.obiectum ⟨2, by decide⟩) ∧
    (M.disp_q123_a12.responsio ⟨3, by decide⟩ → M.disp_q123_a12.sedContra ⟨1, by decide⟩) := by
  have h1231 := M.ip.bridge_ip_1231_fortitudo_et_cardinales (rb_ip hB).1
  have hm := rb_meta hB
  have hd := (rb_disp hB).2.2.2.1
  exact ⟨(rb_q123 hB).2.2.2.2.2.2.2.2.2.2.2,
    hm.2.2.1, hm.2.2.2.1, hm.2.2.2.2,
    h1231.2.2, hd.1, hd.2.1, hd.2.2.1, hd.2.2.2.1, hd.2.2.2.2⟩

/--
@provenance st_id="II-II.q124.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Fortitudo", "Iustitia", "Persona"]
@english_summary "Martyrdom is a deliberate act of virtue holding the will steadfastly in truth and justice despite the peril of death."
-/
theorem thm_II_II_q124_a1 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.martyriumEstActusVirtutis ∧
    M.fortitudoEstVirtus ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis := by
  have h1233 := M.ip.bridge_ip_1233_martyrium_et_imperium (rb_ip hB).2.2.1
  exact ⟨(rb_q124 hB).1, (rb_q123 hB).1, h1233.1⟩

/--
@provenance st_id="II-II.q124.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Imperium", "Habitualiter", "Ratio"]
@english_summary "Martyrdom is elicited by fortitude as steadfast endurance of death and commanded by charity as formal motive, being idem re yet differens ratione."
-/
theorem thm_II_II_q124_a2 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.martyriumElicitumAFortitudineImperatumACaritate ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "actusMartyrii") (Ratio.mk "actusMartyrii") ∧
      D.differensRatione (Ratio.mk "elicitusAFortitudine") (Ratio.mk "imperatusACaritate")) := by
  have h1233 := M.ip.bridge_ip_1233_martyrium_et_imperium (rb_ip hB).2.2.1
  exact ⟨(rb_q124 hB).2.1, h1233.2.1⟩

/--
@provenance st_id="II-II.q124.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Virtus", "Simpliciter", "SecundumSe"]
@english_summary "Martyrdom is an act of the greatest perfection secundum quid (as supreme act in fortitude's genus and proof of charity), while charity itself remains superior simpliciter."
-/
theorem thm_II_II_q124_a3 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.martyriumMaximaPerfectioSecundumQuid ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ P.simpliciter (SubiectumFortitudinis.mk "martyriumPraestatCaritati") ∧
      P.secundumQuid (Ratio.mk "excellensGenusActusFortitudinis") (SubiectumFortitudinis.mk "martyriumPraestatCaritati")) := by
  have h1233 := M.ip.bridge_ip_1233_martyrium_et_imperium (rb_ip hB).2.2.1
  exact ⟨(rb_q124 hB).2.2.1, h1233.2.2⟩

/--
@provenance st_id="II-II.q124.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Essentia", "Esse", "Simpliciter", "SecundumSe"]
@english_summary "Actual death is essential (de ratione) to martyrdom simpliciter; non-fatal suffering is called martyrdom only by likeness (secundum quid)."
-/
theorem thm_II_II_q124_a4 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.morsActualisDeRationeMartyrii ∧
    M.martyriumEstActusVirtutis ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis := by
  have h1233 := M.ip.bridge_ip_1233_martyrium_et_imperium (rb_ip hB).2.2.1
  exact ⟨(rb_q124 hB).2.2.2.1, (rb_q124 hB).1, h1233.1⟩

/--
@provenance st_id="II-II.q124.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Iustitia", "BonumCommune", "Ratio"]
@english_summary "Faith is the proper cause of martyrdom, encompassing every virtuous good and truth referred to God and divine truth."
-/
theorem thm_II_II_q124_a5 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.fidesCausaPropriaMartyriiEtBonumAdDeum ∧
    M.martyriumElicitumAFortitudineImperatumACaritate :=
  ⟨(rb_q124 hB).2.2.2.2, (rb_q124 hB).2.1⟩

/--
@provenance st_id="II-II.q125.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Ratio", "Motus", "SecundumSe"]
@english_summary "Fear is a sin strictly insofar as it is inordinate and departs from the rule of right reason; rightly ordered fear is not sinful."
-/
theorem thm_II_II_q125_a1 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.timorEstPeccatumIffInordinatus ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus := by
  have h1234 := M.ip.bridge_ip_1234_timor_et_voluntarium (rb_ip hB).2.2.2.1
  exact ⟨(rb_q125 hB).1, h1234.1⟩

/--
@provenance st_id="II-II.q125.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Virtus", "Fortitudo", "Ratio"]
@english_summary "The sin of inordinate excessive fear is a vice directly opposed to the virtue of fortitude."
-/
theorem thm_II_II_q125_a2 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.timorInordinatusOpponiturFortitudini ∧
    M.timorEstPeccatumIffInordinatus ∧
    M.mediumFortitudinis = MediumVirtutis.mediumRationis :=
  ⟨(rb_q125 hB).2.1, (rb_q125 hB).1, (rb_meta hB).2.1⟩

/--
@provenance st_id="II-II.q125.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Vitium", "Ratio"]
@english_summary "Inordinate fear is a mortal sin when it turns the will away from God or violates divine law, and a venial sin when its disorder remains compatible with charity."
-/
theorem thm_II_II_q125_a3 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.timorPeccatumMortaleVelVeniale ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus := by
  have h1234 := M.ip.bridge_ip_1234_timor_et_voluntarium (rb_ip hB).2.2.2.1
  exact ⟨(rb_q125 hB).2.2.1, h1234.1⟩

/--
@provenance st_id="II-II.q125.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumSe", "Ratio"]
@english_summary "Under mixed voluntariness, acts from fear remain voluntary simpliciter (with involuntary secundum quid); fear does not excuse from sin simpliciter, diminishes sin proportionally, and excuses secundum quid when overwhelming reason. Non-bijective Disputatio: RES_1->OBJ_1; RES_2 refutes OBJ_1, OBJ_2, OBJ_3; RES_3->OBJ_3."
-/
theorem thm_II_II_q125_a4 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.timorNonExcusatSimpliciterDiminuitPeccatum ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      P.simpliciter (SubiectumFortitudinis.mk "actusExMetuVoluntarius") ∧
      P.secundumQuid (Ratio.mk "involuntariumMixtum") (SubiectumFortitudinis.mk "actusExMetuVoluntarius")) ∧
    (∃ (Q : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ Q.simpliciter (SubiectumFortitudinis.mk "timorExcusatAPeccato") ∧
      Q.secundumQuid (Ratio.mk "cumTollitUsumRationis") (SubiectumFortitudinis.mk "timorExcusatAPeccato")) ∧
    M.vincula_q125_a4 = disputatio_II_II_q125_a4 ∧
    (M.disp_q125_a4.responsio ⟨0, by decide⟩ → ¬ M.disp_q125_a4.obiectum ⟨0, by decide⟩) ∧
    (M.disp_q125_a4.responsio ⟨1, by decide⟩ →
      ¬ M.disp_q125_a4.obiectum ⟨0, by decide⟩ ∧
      ¬ M.disp_q125_a4.obiectum ⟨1, by decide⟩ ∧
      ¬ M.disp_q125_a4.obiectum ⟨2, by decide⟩) ∧
    (M.disp_q125_a4.responsio ⟨2, by decide⟩ → ¬ M.disp_q125_a4.obiectum ⟨2, by decide⟩) := by
  have h1234 := M.ip.bridge_ip_1234_timor_et_voluntarium (rb_ip hB).2.2.2.1
  have hd := (rb_disp hB).2.2.2.2
  exact ⟨(rb_q125 hB).2.2.2, h1234.2.1, h1234.2.2, hd.1, hd.2.1, hd.2.2.1, hd.2.2.2⟩

/--
@provenance st_id="II-II.q126.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Ratio", "Simpliciter", "SecundumSe"]
@english_summary "Because fear arises from love, fearlessness is sinful when caused by defect of due love, pride, or dullness of mind, and blameless when grounded in divine hope or trust."
-/
theorem thm_II_II_q126_a1 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.intimiditasPeccatumExDefectuAmorisNonSpe ∧
    AnalogiaEntis.univocum ≠ AnalogiaEntis.analogiaAttributionis := by
  have h1235 := M.ip.bridge_ip_1235_intimiditas_et_audacia (rb_ip hB).2.2.2.2
  exact ⟨(rb_q126 hB).1, h1235.2.1⟩

/--
@provenance st_id="II-II.q126.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Fortitudo", "Ratio"]
@english_summary "Sinful fearlessness (defect of due fear) is a vice directly opposed to fortitude, falling short of the rational mean."
-/
theorem thm_II_II_q126_a2 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.intimiditasOpponiturFortitudini ∧
    M.mediumFortitudinis = MediumVirtutis.mediumRationis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei := by
  have h1235 := M.ip.bridge_ip_1235_intimiditas_et_audacia (rb_ip hB).2.2.2.2
  exact ⟨(rb_q126 hB).2, (rb_meta hB).2.1, h1235.1⟩

/--
@provenance st_id="II-II.q127.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Ratio", "SecundumSe", "Simpliciter"]
@english_summary "Daring (audacia) as a sensitive appetite movement is morally indifferent secundum se and becomes sinful only by excess beyond the rule of right reason."
-/
theorem thm_II_II_q127_a1 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.audaciaIndifferensSecundumSePeccatumExExcessu ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ P.simpliciter (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum") ∧
      P.secundumQuid (Ratio.mk "excessusUltraMediumRationis") (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum")) := by
  have h1235 := M.ip.bridge_ip_1235_intimiditas_et_audacia (rb_ip hB).2.2.2.2
  exact ⟨(rb_q127 hB).1, h1235.2.2⟩

/--
@provenance st_id="II-II.q127.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Fortitudo", "Ratio"]
@english_summary "Inordinate daring exceeding the rational mean is a vice directly opposed to fortitude, completing the threefold mean flanking fortitude."
-/
theorem thm_II_II_q127_a2 (M : II_II_Q123_Q127_DeFortitudineState) (hB : RespondeoBody M) :
    M.audaciaInordinataOpponiturFortitudini ∧
    M.timorInordinatusOpponiturFortitudini ∧
    M.intimiditasOpponiturFortitudini ∧
    M.mediumFortitudinis = MediumVirtutis.mediumRationis :=
  ⟨(rb_q127 hB).2, (rb_q125 hB).2.1, (rb_q126 hB).2, (rb_meta hB).2.1⟩

end FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine
