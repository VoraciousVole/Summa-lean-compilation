import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.ActionCorridor
import FormalSumma.ImplicitPremises.II_II_Q123_Q127_DeFortitudine

/-!
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusCardinalis", "Fortitudo", "Timor", "Audacia", "Sustinere", "Aggredi", "Martyrium", "Caritas", "Fides", "Intimiditas", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "BonumCommune", "Beatitudo", "Habitus", "Habitualiter", "Imperium", "Ratio", "Simpliciter", "SecundumSe", "Vitium", "Iustitia", "Esse", "Essentia", "Motus", "Persona"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP Adjudicated formalization of Summa Theologiae II-II, qq. 123–127 (De Fortitudine, Martyrio, Timore, Intimiditate, et Audacia; 25 articles), parameterized over a typed carrier (U : Type) with 100% rich non-Prop fields (0 bare Prop flags, 0 unused fields, 0 QualifiedPred α α self-conflations, preserving SubiectumFortitudinis carrier separation), ActionCorridor (ActusCorridorSpec, HabitusCorridorSpec), active deductive consumption of ImplicitPremises bridges (bridge_ip_1231..1235) across all 25 articles, preservation of all 9 divergence resolutions, and a total negatively-guarded Option ModusResponsionisFortitudinis Disputatio table across all 25 articles including multi-SC II-II.q123.a12 (3 OBJ, 2 SC, 4 RES; RES_4 -> SC_2 qualifiedSedContra)."
-/
namespace FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q123_Q127_DeFortitudine

/-! ### Complete 25-Article *Disputatio* Enumeration & Total Negatively-Guarded `Option` Table -/

/-- All 25 articles of `ST II-II, qq. 123–127` (*De Fortitudine*) for total *Disputatio* graph coverage. -/
inductive ArticulusFortitudinis where
  | q123_a1 | q123_a2 | q123_a3 | q123_a4 | q123_a5 | q123_a6
  | q123_a7 | q123_a8 | q123_a9 | q123_a10 | q123_a11 | q123_a12
  | q124_a1 | q124_a2 | q124_a3 | q124_a4 | q124_a5
  | q125_a1 | q125_a2 | q125_a3 | q125_a4
  | q126_a1 | q126_a2
  | q127_a1 | q127_a2
  deriving DecidableEq, Repr

/-- Target node (`OBJ` or `SC`) inside an article's *Disputatio* graph (`II-II.q123.a12` targets `.sc 2`). -/
inductive ScopumDisputationis where
  | obj (n : Nat)
  | sc (n : Nat)
  deriving DecidableEq, Repr

/-- Dialectical resolution mode across all 25 articles of `ST II-II, qq. 123–127`. -/
inductive ModusResponsionisFortitudinis where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  | directInRespondeo
  deriving DecidableEq, Repr

/-- Canonical `ArticulusId` projection matching `FormalSumma/Structure/SecundaSecundae.lean`. -/
def articulusIdOf : ArticulusFortitudinis → ArticulusId
  | .q123_a1  => ⟨"II-II.q123.a1"⟩
  | .q123_a2  => ⟨"II-II.q123.a2"⟩
  | .q123_a3  => ⟨"II-II.q123.a3"⟩
  | .q123_a4  => ⟨"II-II.q123.a4"⟩
  | .q123_a5  => ⟨"II-II.q123.a5"⟩
  | .q123_a6  => ⟨"II-II.q123.a6"⟩
  | .q123_a7  => ⟨"II-II.q123.a7"⟩
  | .q123_a8  => ⟨"II-II.q123.a8"⟩
  | .q123_a9  => ⟨"II-II.q123.a9"⟩
  | .q123_a10 => ⟨"II-II.q123.a10"⟩
  | .q123_a11 => ⟨"II-II.q123.a11"⟩
  | .q123_a12 => ⟨"II-II.q123.a12"⟩
  | .q124_a1  => ⟨"II-II.q124.a1"⟩
  | .q124_a2  => ⟨"II-II.q124.a2"⟩
  | .q124_a3  => ⟨"II-II.q124.a3"⟩
  | .q124_a4  => ⟨"II-II.q124.a4"⟩
  | .q124_a5  => ⟨"II-II.q124.a5"⟩
  | .q125_a1  => ⟨"II-II.q125.a1"⟩
  | .q125_a2  => ⟨"II-II.q125.a2"⟩
  | .q125_a3  => ⟨"II-II.q125.a3"⟩
  | .q125_a4  => ⟨"II-II.q125.a4"⟩
  | .q126_a1  => ⟨"II-II.q126.a1"⟩
  | .q126_a2  => ⟨"II-II.q126.a2"⟩
  | .q127_a1  => ⟨"II-II.q127.a1"⟩
  | .q127_a2  => ⟨"II-II.q127.a2"⟩

/-- Exact `numObjections` count from `FormalSumma/Structure/SecundaSecundae.lean` across all 25 articles. -/
def canonNumObjections : ArticulusFortitudinis → Nat
  | .q124_a4 => 4
  | _        => 3

/-- Exact `numSedContra` count from `FormalSumma/Structure/SecundaSecundae.lean` (`2` for `q123.a12`, `1` elsewhere). -/
def canonNumSedContra : ArticulusFortitudinis → Nat
  | .q123_a12 => 2
  | _         => 1

/-- Exact standalone `ad` reply count (`0` for `q123.a7` and `q123.a9`, `4` for `q123.a12` and `q124.a4`, `3` elsewhere). -/
def canonNumResponsiones : ArticulusFortitudinis → Nat
  | .q123_a7 | .q123_a9   => 0
  | .q123_a12 | .q124_a4  => 4
  | _                     => 3

/-- Total `Option ModusResponsionisFortitudinis` map for objections answered directly inside the *Respondeo*
    (`some .directInRespondeo` solely on `OBJ_1..3` of `q123.a7` and `q123.a9`, `none` everywhere else). -/
def canonDirectRespondeo (a : ArticulusFortitudinis) (obj : Nat) :
    Option ModusResponsionisFortitudinis :=
  match a, obj with
  | .q123_a7, 1 | .q123_a7, 2 | .q123_a7, 3 => some .directInRespondeo
  | .q123_a9, 1 | .q123_a9, 2 | .q123_a9, 3 => some .directInRespondeo
  | _, _                                    => none

/-- Total, negatively-guarded `Option ModusResponsionisFortitudinis` edge table `(art, res, target)`
    across all 25 articles of `ST II-II, qq. 123–127`, returning `none` on all non-edges, out-of-range
    indices, and `0-RES` non-bijective articles (`q123.a7`, `q123.a9`), while preserving many-to-many
    refutations (`q123.a3`, `q125.a4`) and multi-`SC` `q123.a12` (`RES_3 -> OBJ_3 concededSecundumQuid`,
    `RES_4 -> SC_2 qualifiedSedContra`). -/
def canonDisputatioEdge (a : ArticulusFortitudinis) (res : Nat) (target : ScopumDisputationis) :
    Option ModusResponsionisFortitudinis :=
  match a with
  | .q123_a7 | .q123_a9 => none
  | .q123_a1 | .q124_a3 =>
      match res, target with
      | 1, .obj 1 | 3, .obj 3 => some .refutedPremise
      | 2, .obj 2             => some .distinguishedSecundumQuid
      | _, _                  => none
  | .q123_a2 | .q123_a4 | .q124_a2 =>
      match res, target with
      | 1, .obj 1             => some .distinguishedSecundumQuid
      | 2, .obj 2 | 3, .obj 3 => some .refutedPremise
      | _, _                  => none
  | .q123_a3 =>
      match res, target with
      | 1, .obj 1 | 1, .obj 2 | 1, .obj 3 => some .refutedPremise
      | 2, .obj 2                         => some .refutedPremise
      | 3, .obj 3                         => some .refutedPremise
      | _, _                              => none
  | .q123_a10 =>
      match res, target with
      | 1, .obj 1 | 2, .obj 2 => some .refutedPremise
      | 3, .obj 3             => some .distinguishedSecundumQuid
      | _, _                  => none
  | .q123_a12 =>
      match res, target with
      | 1, .obj 1 => some .refutedPremise
      | 2, .obj 2 => some .refutedPremise
      | 3, .obj 3 => some .concededSecundumQuid
      | 4, .sc 2  => some .qualifiedSedContra
      | _, _      => none
  | .q124_a4 =>
      match res, target with
      | 1, .obj 1 | 2, .obj 2 | 3, .obj 3 | 4, .obj 4 => some .refutedPremise
      | _, _                                          => none
  | .q125_a4 =>
      match res, target with
      | 1, .obj 1                         => some .refutedPremise
      | 2, .obj 1 | 2, .obj 2 | 2, .obj 3 => some .refutedPremise
      | 3, .obj 3                         => some .refutedPremise
      | _, _                              => none
  | .q123_a5 | .q123_a6 | .q123_a8 | .q123_a11
  | .q124_a1 | .q124_a5
  | .q125_a1 | .q125_a2 | .q125_a3
  | .q126_a1 | .q126_a2
  | .q127_a1 | .q127_a2 =>
      match res, target with
      | 1, .obj 1 | 2, .obj 2 | 3, .obj 3 => some .refutedPremise
      | _, _                              => none

/-! ### First-Order Virtue, Passion, Martyrdom, and Action-Corridor Taxonomies (`ST II-II, qq. 123–127`) -/

/-- The four cardinal virtues compared in `ST II-II, q. 123, a. 12`. -/
inductive CardinalVirtue where
  | prudentia
  | iustitia
  | fortitudo
  | temperantia
  deriving DecidableEq, Repr

/-- Principal acts of fortitude (`ST II-II, q. 123, aa. 6, 10`). -/
inductive ActusFortitudinis where
  | sustinere
  | aggredi
  deriving DecidableEq, Repr

/-- Irascible sensitive-appetite passions governed or employed by fortitude (`ST II-II, q. 123, aa. 3, 10`). -/
inductive PassioIrascibilis where
  | timor
  | audacia
  | ira
  deriving DecidableEq, Repr

/-- Operative faculties hosting habits of fortitude, justice, and charity (`HabitusCorridorSpec`). -/
inductive FacultasFortitudinis where
  | appetitusIrascibilis
  | voluntas
  | ratioPractica
  deriving DecidableEq, Repr

/-- Exterior/moral objects projected into `ActusCorridorSpec` across `ST II-II, qq. 123–127`. -/
inductive ObiectumActusFortitudinis where
  | sustinentiaPericuliMortisBoniCommunis
  | aggressioModerataHostis
  | sustinentiaMortisInTestimoniumFidei
  | transgressioLegisDivinaeExMetuMortis
  | recessusInordinatusCitraLegem
  | contemptusSuperbusPericuliSineAmore
  | incursusTemerariusUltraRationem
  deriving DecidableEq, Repr

/-- Operative ends (`finisOperantis`) projected into `ActusCorridorSpec` across `ST II-II, qq. 123–127`. -/
inductive FinisActusFortitudinis where
  | bonumHabitusEtBeatitudoDivina
  | testimoniumVeritatisEtCaritasDei
  | evasioMortisCorporalis
  | quiesSensibilisPropria
  | ostentatioSuperbiaeVelPraesumptio
  deriving DecidableEq, Repr

/-- Respect separating fortitude as a general condition of all virtue vs. special virtue against death (`ST II-II, q. 123, a. 2`). -/
inductive RespectusFortitudinis where
  | generalisConditioOmnisVirtutis
  | specialisCircaPericulaMortis
  deriving DecidableEq, Repr

/-- Respect separating military dangers for the common good from analogous deadly perils (`ST II-II, q. 123, a. 5`). -/
inductive RespectusPericuliBellici where
  | bellumProBonoCommuniProprie
  | periculumMortisParticularePerAnalogiam
  deriving DecidableEq, Repr

/-- Proximate vs. ultimate end of a courageous human act (`ST II-II, q. 123, a. 7`). -/
inductive OrdoFinisFortitudinis where
  | finisProximus
  | finisUltimus
  deriving DecidableEq, Repr

/-- Twofold consideration of sudden perils in fortitude (`ST II-II, q. 123, a. 9`). -/
inductive AspectusRepentini where
  | exParteOperisEtManifestationis
  | exPartePraemeditationisEtRationis
  deriving DecidableEq, Repr

/-- Twofold axis of perfection in martyrdom (`ST II-II, q. 124, a. 3`). -/
inductive RatioPerfectionisActus where
  | exGenereActusFortitudinis
  | exParteMotiviImperantisCaritatis
  deriving DecidableEq, Repr

/-- Respect separating actual death *simpliciter* from non-fatal confessor suffering *secundum quid* (`ST II-II, q. 124, a. 4`). -/
inductive RespectusMartyrii where
  | morsActualisSimpliciter
  | passioNonMortalisPerSimilitudinem
  deriving DecidableEq, Repr

/-- Moral gravity of sinful fear relative to divine law and charity (`ST II-II, q. 125, a. 3`). -/
inductive GravitasPeccatiTimoris where
  | mortaleContraCaritatemEtLegem
  | venialeCitraLegemDivinam
  deriving DecidableEq, Repr

/-- Respects qualifying mixed voluntariness and non-imputability under overwhelming fear (`ST II-II, q. 125, a. 4`). -/
inductive RespectusVoluntariiMetus where
  | involuntariumMixtumSecundumQuid
  | cumTollitUsumRationis
  deriving DecidableEq, Repr

/-- Moral causes differentiating sinful fearlessness from hopeful trust (`ST II-II, q. 126, a. 1`). -/
inductive CausaIntimiditatis where
  | defectusDebitiAmoris
  | superbiaPraesumptuosa
  | stuporAnimi
  | fiduciaSpeiDivinae
  deriving DecidableEq, Repr

/-- Threefold Aristotelian vice axes flanking fortitude's `mediumRationis` (`ST II-II, qq. 125–127`). -/
inductive AxisOppositiFortitudinis where
  | excessusTimoris
  | defectusTimorisIntimiditas
  | excessusAudaciae
  deriving DecidableEq, Repr

/-! ### Semantically Deepened First-Order Typed State Record (`100%` Rich Non-`Prop` Fields) -/

/--
First-order typed state record for `ST II-II, qq. 123–127` (*De Fortitudine*) over carrier `(U : Type)`.
Contains 100% rich non-`Prop` fields (zero bare `: Prop` flags, zero unused fields,
zero `QualifiedPred α α` self-conflations — preserving `SubiectumFortitudinis` carrier separation),
unifying `OntologiaPrima U`, `OrdoModalis`, `Lex U`, `DistinctioReEtRatione`, `QualifiedPred`,
`ActusCorridorSpec`, `HabitusCorridorSpec`, `ImplicitPremises`, and the total 25-article
negatively-guarded `Option ModusResponsionisFortitudinis` *Disputatio* table.
-/
structure II_II_Q123_Q127_DeFortitudineState (U : Type) where
  -- Kernel operators & isolated ImplicitPremises (IP-1231 .. IP-1235)
  ip          : ImplicitPremisesII_II_Q123_Q127_DeFortitudine
  ontologia   : OntologiaPrima U
  ordoModalis : OrdoModalis
  lexDivina   : Lex U
  regestum    : RegestumLogicum

  -- Complete 25-article negatively-guarded Disputatio table (supporting multi-SC q123.a12)
  numObjections   : ArticulusFortitudinis → Nat
  numSedContra    : ArticulusFortitudinis → Nat
  numResponsiones : ArticulusFortitudinis → Nat
  disputatioEdge  : ArticulusFortitudinis → Nat → ScopumDisputationis → Option ModusResponsionisFortitudinis
  directRespondeo : ArticulusFortitudinis → Nat → Option ModusResponsionisFortitudinis

  -- Cross-treatise ActionCorridor (HabitusCorridorSpec & ActusCorridorSpec)
  habitusFortitudinisInfusus    : U
  habitusFortitudinisAcquisitus : U
  habitusIustitiaeCardinalis    : U
  habitusCaritatisImperans      : U
  estHabitusFortitudinis        : U → Prop
  habitusCorridor               : U → HabitusCorridorSpec U FacultasFortitudinis Ratio
  actusSustinendiBellicus       : U
  actusAggrediendiModeratus     : U
  actusMartyriiConsummatus      : U
  passioConfessorisSineMorte    : U
  actusTransgressionisExMetu    : U
  actusTimorisVenialis          : U
  actusExMetuTollenteRationem   : U
  actusIntimiditatisSuperbae    : U
  actusFiduciaeSpei             : U
  actusAudaciaeExcessivae       : U
  actusCorridor                 : U → ActusCorridorSpec U ObiectumActusFortitudinis FinisActusFortitudinis

  -- q123.a1–a5: Virtue firmness, general vs. special QualifiedPred, fear/daring priority, death perils, & battle/analogous perils
  firmitasAnimiInBonoRationis : U → Prop
  bonumFacitHabentemEtOpus    : U → Prop
  fortitudoPraedicata         : QualifiedPred U RespectusFortitudinis
  periculumMortis             : U
  malumCorporaleMinus         : U
  circaPericulaModo           : U → U → CausalitasModus → Prop
  principaliterCircaPassio    : U → PassioIrascibilis → Prop
  secundarioCircaPassio       : U → PassioIrascibilis → Prop
  ambitusBellicusQual         : QualifiedPred U RespectusPericuliBellici
  actusPericuliPrivati        : U
  ordinaturAdBonumCommune     : U → Prop

  -- q123.a6–a10: Sustinere vs. aggredi, twofold end existential + DistinctioReEtRatione, spiritual delight, AspectusRepentini, & instrumental anger
  estActusFortitudinis           : U → Prop
  speciesActusFortitudinis       : U → Option ActusFortitudinis
  praecipuusActusSpeciei         : ActusFortitudinis → Prop
  difficiliusEtNobilius          : U → U → Prop
  finisActus                     : U → OrdoFinisFortitudinis → U → Prop
  estBonumPropriumHabitus        : U → Prop
  estDeusIpse                    : U → Prop
  estBeatitudoUltima             : U → Prop
  distinctioActusEtFinis         : DistinctioReEtRatione U
  habetDelectationemSpiritualem  : U → Prop
  patiturDoloremCorporalem       : U → Prop
  delectatioVincitTristitiam     : U → Prop
  impeditFruitionemSensibilem    : U → Prop
  operatioRepentina              : U
  operatioPraemeditata           : U
  sinePraemeditatione            : U → Prop
  exDeliberataElectione          : U → Prop
  valetSubAspectuRepentino       : U → AspectusRepentini → Prop
  manifestatHabitumPraeexistentem : U → Prop
  praeparatioAnimi               : U → Prop
  secundumRationemRectam         : U → Prop
  passioIraeModeratae            : U
  passioIraeImmoderatae          : U
  estIraModerataRatione          : U → Prop
  subImperioRationis             : U → U → Prop
  utiturIraInstrumentali         : U → U → Prop

  -- q123.a11–a12: Cardinal virtue status, strict ranking, explanatory grounds, & QualifiedPred SubiectumFortitudinis Ratio
  estVirtusCardinalis            : CardinalVirtue → Prop
  ordoCardinalium                : CardinalVirtue → Nat
  habetDirectionemRationis       : CardinalVirtue → Prop
  habetOrdinationemAdBonumCommune : CardinalVirtue → Prop
  excellitCardinalisSubiectum    : QualifiedPred SubiectumFortitudinis Ratio

  -- q124.a1–a5: Martyrdom elicited by fortitude & commanded by charity, RatioPerfectionisActus, actual death de ratione, & faith causality
  estActusMartyrii         : U → Prop
  eliciturAFortitudine     : U → Prop
  imperaturACaritate       : U → Prop
  distinctioRationum       : DistinctioReEtRatione Ratio
  perfectioMartyriiAxis    : U → RatioPerfectionisActus → Prop
  praestatCaritatiSubiectum : QualifiedPred SubiectumFortitudinis Ratio
  martyriumSecundumMortem  : QualifiedPred U RespectusMartyrii
  habetMortemActualem      : U → Prop
  causaVeritatisFideiAdDeum : U → Prop

  -- q125.a1–a4: Inordinate fear, opposition to fortitude, mortal vs. venial gravity, & mixed voluntariness separating passion t from act
  passioTimorisOrdinati          : U
  passioTimorisMortalis          : U
  passioTimorisVenialis          : U
  passioTimorisTollensRationem   : U
  estPassioTimoris               : U → Prop
  estInordinatusContraRationem   : U → Prop
  estPeccatumPassioVelActus      : U → Prop
  opponiturFortitudiniSubAxe     : U → AxisOppositiFortitudinis → Prop
  gravitasTimorisActus           : U → Option GravitasPeccatiTimoris
  agiturExMetu                   : U → U → Prop
  voluntariumExMetu              : QualifiedPred U RespectusVoluntariiMetus
  excusatAPeccatoExMetu          : QualifiedPred U RespectusVoluntariiMetus
  diminuitVoluntarium            : U → Prop
  diminuitPeccatum               : U → Prop
  tollitUsumRationis             : U → Prop

  -- q126.a1–a2 & q127.a1–a2: Fearlessness causes vs. divine hope; daring passion indifferent secundum se, sinful by excess
  causaIntimiditatisActus : U → Option CausaIntimiditatis
  passioAudaciaeSecundumSe : U
  estPassioAudaciae       : U → Prop
  audaciaPeccatumSubiectum : QualifiedPred SubiectumFortitudinis Ratio

/-! ### Modular First-Order Doctrinal Clauses & Restrictive `RespondeoBody` -/

/-- Complete negatively-guarded 25-article *Disputatio* soundness matching `Structure/SecundaSecundae.lean`. -/
def DisputatioClusterSound {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  M.regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE ∧
  (∀ a : ArticulusFortitudinis, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusFortitudinis, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusFortitudinis, M.numResponsiones a = canonNumResponsiones a) ∧
  (∀ a : ArticulusFortitudinis, ∀ r : Nat, ∀ t : ScopumDisputationis,
    M.disputatioEdge a r t = canonDisputatioEdge a r t) ∧
  (∀ a : ArticulusFortitudinis, ∀ o : Nat, M.directRespondeo a o = canonDirectRespondeo a o)

/-- Explicit `IP-1231`..`IP-1235` assumption bundle for `II_II_Q123_Q127_DeFortitudine`. -/
def ImplicitPremisesSound {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  M.ip.ip_1231_fortitudo_generalis_specialis_et_ordo_cardinalium ∧
  M.ip.ip_1232_sustinere_duplex_finis_delectatio_et_ira_instrumentalis ∧
  M.ip.ip_1233_martyrium_elicitum_imperatum_et_causa_fidei ∧
  M.ip.ip_1234_timor_inordinatus_et_voluntarium_mixtum ∧
  M.ip.ip_1235_prioritas_amoris_intimiditas_et_audacia_ultra_medium

/-- Cross-treatise `ActionCorridor` coupling (`HabitusCorridorSpec` for infused vs. civic acquired fortitude,
    cardinal justice, and commanding charity; `ActusCorridorSpec` for endurance, attack, martyrdom,
    transgression from fear, fearlessness, and excessive daring). -/
def CorridorFortitudinisSound {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  -- Habits in HabitusCorridorSpec
  (M.estHabitusFortitudinis M.habitusFortitudinisInfusus ∧
   M.estHabitusFortitudinis M.habitusFortitudinisAcquisitus ∧
   ¬ M.estHabitusFortitudinis M.habitusIustitiaeCardinalis ∧
   (∀ h : U, M.estHabitusFortitudinis h →
      (M.habitusCorridor h).facultas = .appetitusIrascibilis ∧
      (M.habitusCorridor h).medium = .mediumRationis) ∧
   (M.habitusCorridor M.habitusFortitudinisInfusus).origo = .infususADeo ∧
   (M.habitusCorridor M.habitusFortitudinisInfusus).habetCaritatem = true ∧
   (M.habitusCorridor M.habitusFortitudinisInfusus).habetPrudentiam = true ∧
   (M.habitusCorridor M.habitusFortitudinisAcquisitus).origo = .acquisitusPerActus ∧
   (M.habitusCorridor M.habitusFortitudinisAcquisitus).habetCaritatem = false ∧
   (M.habitusCorridor M.habitusIustitiaeCardinalis).facultas = .voluntas ∧
   (M.habitusCorridor M.habitusIustitiaeCardinalis).medium = .mediumRei ∧
   (M.habitusCorridor M.habitusCaritatisImperans).facultas = .voluntas ∧
   (M.habitusCorridor M.habitusCaritatisImperans).habetCaritatem = true ∧
   (M.habitusCorridor M.habitusCaritatisImperans).habetPrudentiam = true) ∧
  -- Acts in ActusCorridorSpec
  ((M.actusCorridor M.actusSustinendiBellicus).genus = .actusHumanus ∧
   (M.actusCorridor M.actusSustinendiBellicus).obiectumExterius = .sustinentiaPericuliMortisBoniCommunis ∧
   (M.actusCorridor M.actusSustinendiBellicus).finisOperantis = .bonumHabitusEtBeatitudoDivina ∧
   (M.actusCorridor M.actusSustinendiBellicus).qualObiecti = .bonum ∧
   (M.actusCorridor M.actusSustinendiBellicus).qualCircumstantiae = .bonum ∧
   (M.actusCorridor M.actusSustinendiBellicus).qualFinis = .bonum ∧
   (M.actusCorridor M.actusSustinendiBellicus).conscientia = .recta ∧
   (M.actusCorridor M.actusSustinendiBellicus).sequiturConscientiam = true ∧
   (M.actusCorridor M.actusAggrediendiModeratus).genus = .actusHumanus ∧
   (M.actusCorridor M.actusAggrediendiModeratus).obiectumExterius = .aggressioModerataHostis ∧
   (M.actusCorridor M.actusAggrediendiModeratus).qualObiecti = .bonum ∧
   (M.actusCorridor M.actusAggrediendiModeratus).qualCircumstantiae = .bonum ∧
   (M.actusCorridor M.actusAggrediendiModeratus).qualFinis = .bonum ∧
   (M.actusCorridor M.actusAggrediendiModeratus).conscientia = .recta ∧
   (M.actusCorridor M.actusAggrediendiModeratus).sequiturConscientiam = true ∧
   (M.actusCorridor M.actusMartyriiConsummatus).genus = .actusHumanus ∧
   (M.actusCorridor M.actusMartyriiConsummatus).obiectumExterius = .sustinentiaMortisInTestimoniumFidei ∧
   (M.actusCorridor M.actusMartyriiConsummatus).finisOperantis = .testimoniumVeritatisEtCaritasDei ∧
   (M.actusCorridor M.actusMartyriiConsummatus).qualObiecti = .bonum ∧
   (M.actusCorridor M.actusMartyriiConsummatus).qualCircumstantiae = .bonum ∧
   (M.actusCorridor M.actusMartyriiConsummatus).qualFinis = .bonum ∧
   (M.actusCorridor M.actusMartyriiConsummatus).conscientia = .recta ∧
   (M.actusCorridor M.actusMartyriiConsummatus).sequiturConscientiam = true ∧
   (M.actusCorridor M.actusTransgressionisExMetu).genus = .actusHumanus ∧
   (M.actusCorridor M.actusTransgressionisExMetu).obiectumExterius = .transgressioLegisDivinaeExMetuMortis ∧
   (M.actusCorridor M.actusTransgressionisExMetu).finisOperantis = .evasioMortisCorporalis ∧
   (M.actusCorridor M.actusTransgressionisExMetu).qualObiecti = .malum ∧
   (M.actusCorridor M.actusTransgressionisExMetu).qualFinis = .bonum ∧
   (M.actusCorridor M.actusExMetuTollenteRationem).genus = .actusHominis ∧
   (M.actusCorridor M.actusIntimiditatisSuperbae).genus = .actusHumanus ∧
   (M.actusCorridor M.actusIntimiditatisSuperbae).qualObiecti = .malum ∧
   (M.actusCorridor M.actusAudaciaeExcessivae).genus = .actusHumanus ∧
   (M.actusCorridor M.actusAudaciaeExcessivae).qualObiecti = .malum)

/-- First-order doctrinal specification for `ST II-II, q. 123` (`aa. 1–12`: *De Fortitudine*). -/
def Q123Doctrina {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  -- q123.a1 & a2: Virtue firmness, general condition vs. special virtue against death (Divergence 1)
  ((∀ h : U, M.estHabitusFortitudinis h →
      M.firmitasAnimiInBonoRationis h ∧
      M.bonumFacitHabentemEtOpus h ∧
      M.fortitudoPraedicata.simpliciter h ∧
      M.fortitudoPraedicata.secundumQuid .generalisConditioOmnisVirtutis h ∧
      M.fortitudoPraedicata.secundumQuid .specialisCircaPericulaMortis h) ∧
   ¬ M.fortitudoPraedicata.simpliciter M.habitusIustitiaeCardinalis ∧
   M.fortitudoPraedicata.secundumQuid .generalisConditioOmnisVirtutis M.habitusIustitiaeCardinalis ∧
   ¬ M.fortitudoPraedicata.secundumQuid .specialisCircaPericulaMortis M.habitusIustitiaeCardinalis) ∧
  -- q123.a3, a4, a5: Principal fear vs. secondary daring (Divergence 2); death perils per se; battle vs. analogous perils
  ((∀ h : U, M.estHabitusFortitudinis h →
      M.principaliterCircaPassio h .timor ∧
      ¬ M.principaliterCircaPassio h .audacia ∧
      M.secundarioCircaPassio h .audacia ∧
      M.circaPericulaModo h M.periculumMortis .perSe ∧
      ¬ M.circaPericulaModo h M.malumCorporaleMinus .perSe ∧
      M.circaPericulaModo h M.malumCorporaleMinus .perAccidens) ∧
   M.ambitusBellicusQual.simpliciter M.actusSustinendiBellicus ∧
   M.ambitusBellicusQual.secundumQuid .bellumProBonoCommuniProprie M.actusSustinendiBellicus ∧
   M.ordinaturAdBonumCommune M.actusSustinendiBellicus ∧
   ¬ M.ambitusBellicusQual.simpliciter M.actusPericuliPrivati ∧
   M.ambitusBellicusQual.secundumQuid .periculumMortisParticularePerAnalogiam M.actusPericuliPrivati) ∧
  -- q123.a6 & a7: Sustinere chief act (Divergence 3) & twofold-end existential guarantee (Divergence 4)
  (M.estActusFortitudinis M.actusSustinendiBellicus ∧
   M.estActusFortitudinis M.actusAggrediendiModeratus ∧
   M.speciesActusFortitudinis M.actusSustinendiBellicus = some .sustinere ∧
   M.speciesActusFortitudinis M.actusAggrediendiModeratus = some .aggredi ∧
   M.praecipuusActusSpeciei .sustinere ∧
   ¬ M.praecipuusActusSpeciei .aggredi ∧
   M.difficiliusEtNobilius M.actusSustinendiBellicus M.actusAggrediendiModeratus ∧
   ¬ M.difficiliusEtNobilius M.actusAggrediendiModeratus M.actusSustinendiBellicus ∧
   (∀ a : U, M.estActusFortitudinis a → (M.actusCorridor a).genus = .actusHumanus →
      ∃ fp fu : U,
        M.finisActus a .finisProximus fp ∧
        M.estBonumPropriumHabitus fp ∧
        M.finisActus a .finisUltimus fu ∧
        (M.estDeusIpse fu ∨ M.estBeatitudoUltima fu) ∧
        M.distinctioActusEtFinis.idemRe a a ∧
        M.distinctioActusEtFinis.differensRatione fp fu)) ∧
  -- q123.a8, a9, a10: Spiritual delight vs. sensible pain; AspectusRepentini (Divergence 5); instrumental anger split (Divergence 6)
  (M.habetDelectationemSpiritualem M.actusSustinendiBellicus ∧
   M.patiturDoloremCorporalem M.actusSustinendiBellicus ∧
   M.delectatioVincitTristitiam M.actusSustinendiBellicus ∧
   M.impeditFruitionemSensibilem M.actusSustinendiBellicus ∧
   M.sinePraemeditatione M.operatioRepentina ∧
   M.valetSubAspectuRepentino M.operatioRepentina .exParteOperisEtManifestationis ∧
   (∀ x : U, M.sinePraemeditatione x → M.valetSubAspectuRepentino x .exParteOperisEtManifestationis →
      M.manifestatHabitumPraeexistentem x) ∧
   M.exDeliberataElectione M.operatioPraemeditata ∧
   M.valetSubAspectuRepentino M.operatioPraemeditata .exPartePraemeditationisEtRationis ∧
   (∀ x : U, M.exDeliberataElectione x → M.valetSubAspectuRepentino x .exPartePraemeditationisEtRationis →
      M.praeparatioAnimi x ∧ M.secundumRationemRectam x) ∧
   M.estIraModerataRatione M.passioIraeModeratae ∧
   ¬ M.estIraModerataRatione M.passioIraeImmoderatae ∧
   M.utiturIraInstrumentali M.actusAggrediendiModeratus M.passioIraeModeratae ∧
   M.subImperioRationis M.actusAggrediendiModeratus M.passioIraeModeratae ∧
   M.secundumRationemRectam M.actusAggrediendiModeratus ∧
   M.ordoModalis.conveniens (M.utiturIraInstrumentali M.actusAggrediendiModeratus M.passioIraeModeratae) ∧
   ¬ M.ordoModalis.necessariumAbsolute (M.utiturIraInstrumentali M.actusAggrediendiModeratus M.passioIraeModeratae) ∧
   (∀ a i : U, M.speciesActusFortitudinis a = some .sustinere → ¬ M.utiturIraInstrumentali a i) ∧
   (∀ a i : U, ¬ M.estIraModerataRatione i → ¬ M.utiturIraInstrumentali a i)) ∧
  -- q123.a11 & a12: Cardinal virtue status, strict ranking, explanatory grounds, & SubiectumFortitudinis QualifiedPred (Divergence 7)
  ((∀ c : CardinalVirtue, M.estVirtusCardinalis c) ∧
   M.ordoCardinalium .prudentia < M.ordoCardinalium .iustitia ∧
   M.ordoCardinalium .iustitia < M.ordoCardinalium .fortitudo ∧
   M.ordoCardinalium .fortitudo < M.ordoCardinalium .temperantia ∧
   M.habetDirectionemRationis .prudentia ∧
   M.habetOrdinationemAdBonumCommune .iustitia ∧
   ¬ M.excellitCardinalisSubiectum.simpliciter (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes") ∧
   M.excellitCardinalisSubiectum.secundumQuid
     (Ratio.mk "firmitasContraTimoremMortis")
     (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes"))

/-- First-order doctrinal specification for `ST II-II, q. 124` (`aa. 1–5`: *De Martyrio*). -/
def Q124Doctrina {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  -- q124.a1 & a2: Martyrdom as virtuous act elicited by fortitude & commanded by charity (idem re, differens ratione)
  (M.estActusMartyrii M.actusMartyriiConsummatus ∧
   M.ontologia.gradus M.habitusCaritatisImperans ≠ .actusPurusDeus ∧
   M.eliciturAFortitudine M.actusMartyriiConsummatus ∧
   M.imperaturACaritate M.actusMartyriiConsummatus ∧
   M.distinctioRationum.idemRe (Ratio.mk "actusMartyrii") (Ratio.mk "actusMartyrii") ∧
   M.distinctioRationum.differensRatione
     (Ratio.mk "elicitusAFortitudine")
     (Ratio.mk "imperatusACaritate")) ∧
  -- q124.a3: RatioPerfectionisActus split + SubiectumFortitudinis QualifiedPred guard (Divergence 8)
  (M.perfectioMartyriiAxis M.actusMartyriiConsummatus .exGenereActusFortitudinis ∧
   M.perfectioMartyriiAxis M.actusMartyriiConsummatus .exParteMotiviImperantisCaritatis ∧
   ¬ M.praestatCaritatiSubiectum.simpliciter (SubiectumFortitudinis.mk "martyriumPraestatCaritati") ∧
   M.praestatCaritatiSubiectum.secundumQuid
     (Ratio.mk "excellensGenusActusFortitudinis")
     (SubiectumFortitudinis.mk "martyriumPraestatCaritati")) ∧
  -- q124.a4 & a5: Actual death de ratione martyrii simpliciter vs. non-fatal likeness; faith as proper cause
  (M.habetMortemActualem M.actusMartyriiConsummatus ∧
   ¬ M.habetMortemActualem M.passioConfessorisSineMorte ∧
   (∀ m : U, M.martyriumSecundumMortem.simpliciter m ↔ (M.estActusMartyrii m ∧ M.habetMortemActualem m)) ∧
   M.martyriumSecundumMortem.secundumQuid .morsActualisSimpliciter M.actusMartyriiConsummatus ∧
   ¬ M.martyriumSecundumMortem.simpliciter M.passioConfessorisSineMorte ∧
   M.martyriumSecundumMortem.secundumQuid .passioNonMortalisPerSimilitudinem M.passioConfessorisSineMorte ∧
   M.causaVeritatisFideiAdDeum M.actusMartyriiConsummatus)

/-- First-order doctrinal specification for `ST II-II, qq. 125–127` (*De Timore, Intimiditate, et Audacia*). -/
def Q125Ad127Doctrina {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  -- q125.a1, a2, a3: Sinful fear iff inordinate; opposition to fortitude; mortal vs. venial gravity under divine law
  (estLexVera M.lexDivina ∧
   M.lexDivina.praecipit M.actusSustinendiBellicus ∧
   M.estPassioTimoris M.passioTimorisOrdinati ∧
   M.estPassioTimoris M.passioTimorisMortalis ∧
   M.estPassioTimoris M.passioTimorisVenialis ∧
   M.estPassioTimoris M.passioTimorisTollensRationem ∧
   ¬ M.estInordinatusContraRationem M.passioTimorisOrdinati ∧
   M.estInordinatusContraRationem M.passioTimorisMortalis ∧
   M.estInordinatusContraRationem M.passioTimorisVenialis ∧
   (∀ t : U, M.estPassioTimoris t → (M.estPeccatumPassioVelActus t ↔ M.estInordinatusContraRationem t)) ∧
   M.opponiturFortitudiniSubAxe M.actusTransgressionisExMetu .excessusTimoris ∧
   M.gravitasTimorisActus M.actusTransgressionisExMetu = some .mortaleContraCaritatemEtLegem ∧
   M.gravitasTimorisActus M.actusTimorisVenialis = some .venialeCitraLegemDivinam) ∧
  -- q125.a4: Separation of fear passion t from human act act, mixed voluntariness, proportional diminution, & overwhelmed reason (Divergence 9)
  (M.agiturExMetu M.actusTransgressionisExMetu M.passioTimorisMortalis ∧
   M.agiturExMetu M.actusExMetuTollenteRationem M.passioTimorisTollensRationem ∧
   ¬ M.tollitUsumRationis M.passioTimorisMortalis ∧
   M.tollitUsumRationis M.passioTimorisTollensRationem ∧
   M.voluntariumExMetu.simpliciter M.actusTransgressionisExMetu ∧
   M.voluntariumExMetu.secundumQuid .involuntariumMixtumSecundumQuid M.actusTransgressionisExMetu ∧
   M.diminuitVoluntarium M.actusTransgressionisExMetu ∧
   (∀ act : U, M.diminuitVoluntarium act → M.diminuitPeccatum act) ∧
   ¬ M.excusatAPeccatoExMetu.simpliciter M.actusTransgressionisExMetu ∧
   ¬ M.excusatAPeccatoExMetu.secundumQuid .cumTollitUsumRationis M.actusTransgressionisExMetu ∧
   (∀ act t : U, M.agiturExMetu act t → M.tollitUsumRationis t →
      M.excusatAPeccatoExMetu.secundumQuid .cumTollitUsumRationis act)) ∧
  -- q126.a1–a2 & q127.a1–a2: Fearlessness causes vs. divine hope; daring indifferent secundum se, sinful by excess; threefold vice opposition
  (M.causaIntimiditatisActus M.actusIntimiditatisSuperbae = some .superbiaPraesumptuosa ∧
   M.causaIntimiditatisActus M.actusFiduciaeSpei = some .fiduciaSpeiDivinae ∧
   M.estPeccatumPassioVelActus M.actusIntimiditatisSuperbae ∧
   ¬ M.estPeccatumPassioVelActus M.actusFiduciaeSpei ∧
   M.opponiturFortitudiniSubAxe M.actusIntimiditatisSuperbae .defectusTimorisIntimiditas ∧
   M.estPassioAudaciae M.passioAudaciaeSecundumSe ∧
   ¬ M.estPeccatumPassioVelActus M.passioAudaciaeSecundumSe ∧
   M.estPeccatumPassioVelActus M.actusAudaciaeExcessivae ∧
   ¬ M.audaciaPeccatumSubiectum.simpliciter (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum") ∧
   M.audaciaPeccatumSubiectum.secundumQuid
     (Ratio.mk "excessusUltraMediumRationis")
     (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum") ∧
   M.opponiturFortitudiniSubAxe M.actusAudaciaeExcessivae .excessusAudaciae)

/--
Restrictive first-order `RespondeoBody` across all 25 articles of `ST II-II, qq. 123–127` (*De Fortitudine*),
conjoining the total negatively-guarded 25-article `Option ModusResponsionisFortitudinis` *Disputatio* table,
`ImplicitPremises` (`IP-1231`..`IP-1235`), cross-treatise `ActionCorridor` coupling, and `Q123Doctrina`..`Q125Ad127Doctrina`.
-/
def RespondeoBody {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  DisputatioClusterSound M ∧
  ImplicitPremisesSound M ∧
  CorridorFortitudinisSound M ∧
  Q123Doctrina M ∧
  Q124Doctrina M ∧
  Q125Ad127Doctrina M

/-! ### Private Projection Helpers -/

private theorem rb_disp {U : Type} {M : II_II_Q123_Q127_DeFortitudineState U} (hB : RespondeoBody M) :
    DisputatioClusterSound M := hB.1

private theorem rb_ip {U : Type} {M : II_II_Q123_Q127_DeFortitudineState U} (hB : RespondeoBody M) :
    ImplicitPremisesSound M := hB.2.1

private theorem rb_corr {U : Type} {M : II_II_Q123_Q127_DeFortitudineState U} (hB : RespondeoBody M) :
    CorridorFortitudinisSound M := hB.2.2.1

private theorem rb_q123 {U : Type} {M : II_II_Q123_Q127_DeFortitudineState U} (hB : RespondeoBody M) :
    Q123Doctrina M := hB.2.2.2.1

private theorem rb_q124 {U : Type} {M : II_II_Q123_Q127_DeFortitudineState U} (hB : RespondeoBody M) :
    Q124Doctrina M := hB.2.2.2.2.1

private theorem rb_q125_127 {U : Type} {M : II_II_Q123_Q127_DeFortitudineState U} (hB : RespondeoBody M) :
    Q125Ad127Doctrina M := hB.2.2.2.2.2

/-! ### Per-Article Adjudicated Theorems (`II-II.q123.a1` through `II-II.q127.a2`) -/

/--
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Virtus", "Habitus", "Ratio", "MediumRationis", "Persona"]
@english_summary "Fortitude is a virtue binding the will firmly to the good of reason under mediumRationis (proved ≠ mediumRei via bridge_ip_1231), separating charity-informed estVirtusPerfectaSimpliciter from civic acquired fortitude without charity via ActionCorridor.virtus_imperfecta_non_est_perfecta."
-/
theorem thm_II_II_q123_a1 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE ∧
    M.firmitasAnimiInBonoRationis M.habitusFortitudinisInfusus ∧
    M.bonumFacitHabentemEtOpus M.habitusFortitudinisInfusus ∧
    (M.habitusCorridor M.habitusFortitudinisInfusus).medium = .mediumRationis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    estVirtusPerfectaSimpliciter (M.habitusCorridor M.habitusFortitudinisInfusus) ∧
    estVirtusImperfectaSecundumQuid (M.habitusCorridor M.habitusFortitudinisAcquisitus) ∧
    ¬ estVirtusPerfectaSimpliciter (M.habitusCorridor M.habitusFortitudinisAcquisitus) ∧
    M.disputatioEdge .q123_a1 2 (.obj 2) = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q123_a1 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1231 := M.ip.bridge_ip_1231_fortitudo_et_cardinales (rb_ip hB).1
  have hcorr := rb_corr hB
  have hq := (rb_q123 hB).1.1 M.habitusFortitudinisInfusus hcorr.1.1
  have hMed := (hcorr.1.2.2.2.1 M.habitusFortitudinisInfusus hcorr.1.1).2
  have hPerf : estVirtusPerfectaSimpliciter (M.habitusCorridor M.habitusFortitudinisInfusus) :=
    ⟨hcorr.1.2.2.2.2.2.1, hcorr.1.2.2.2.2.2.2.1⟩
  have hImp : estVirtusImperfectaSecundumQuid (M.habitusCorridor M.habitusFortitudinisAcquisitus) :=
    ⟨hcorr.1.2.2.2.2.2.2.2.1, hcorr.1.2.2.2.2.2.2.2.2.1⟩
  exact ⟨hd.1, hq.1, hq.2.1, hMed, h1231.1, hPerf, hImp,
    virtus_imperfecta_non_est_perfecta _ hImp,
    hd.2.2.2.2.1 .q123_a1 2 (.obj 2), hd.2.2.2.2.1 .q123_a1 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q123.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Virtus", "VirtusCardinalis", "Simpliciter", "SecundumSe"]
@english_summary "Fortitude signifies both a general firmness-condition shared by every virtue (such as cardinal justice) and a special moral virtue observing mediumRationis specifically against dangers of death (via bridge_ip_1231)."
-/
theorem thm_II_II_q123_a2 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.fortitudoPraedicata.secundumQuid .generalisConditioOmnisVirtutis M.habitusFortitudinisInfusus ∧
    M.fortitudoPraedicata.secundumQuid .specialisCircaPericulaMortis M.habitusFortitudinisInfusus ∧
    (¬ M.fortitudoPraedicata.simpliciter M.habitusIustitiaeCardinalis ∧
     M.fortitudoPraedicata.secundumQuid .generalisConditioOmnisVirtutis M.habitusIustitiaeCardinalis) ∧
    ¬ M.fortitudoPraedicata.secundumQuid .specialisCircaPericulaMortis M.habitusIustitiaeCardinalis ∧
    (M.habitusCorridor M.habitusFortitudinisInfusus).medium = .mediumRationis ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .q123_a2 1 (.obj 1) = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q123_a2 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1231 := M.ip.bridge_ip_1231_fortitudo_et_cardinales (rb_ip hB).1
  have hcorr := rb_corr hB
  have hq1 := (rb_q123 hB).1
  have hInf := hq1.1 M.habitusFortitudinisInfusus hcorr.1.1
  have hDist := distinguo_simpliciter_secundumQuid
    M.fortitudoPraedicata M.habitusIustitiaeCardinalis .generalisConditioOmnisVirtutis
    hq1.2.1 hq1.2.2.1
  exact ⟨hInf.2.2.2.1, hInf.2.2.2.2, hDist, hq1.2.2.2,
    (hcorr.1.2.2.2.1 M.habitusFortitudinisInfusus hcorr.1.1).2, h1231.2.1,
    hd.2.2.2.2.1 .q123_a2 1 (.obj 1), hd.2.2.2.2.1 .q123_a2 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q123.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Timor", "Audacia", "Ratio", "Motus"]
@english_summary "Fortitude resides in the irascible appetite under mediumRationis (bridge_ip_1231), principally restraining fear and secondarily moderating daring. Certifies many-to-many Disputatio: RES_1 refutes OBJ_1..3, RES_2->OBJ_2, RES_3->OBJ_3, with explicit = none negative guards."
-/
theorem thm_II_II_q123_a3 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.principaliterCircaPassio M.habitusFortitudinisInfusus .timor ∧
    ¬ M.principaliterCircaPassio M.habitusFortitudinisInfusus .audacia ∧
    M.secundarioCircaPassio M.habitusFortitudinisInfusus .audacia ∧
    (M.habitusCorridor M.habitusFortitudinisInfusus).facultas = .appetitusIrascibilis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    M.disputatioEdge .q123_a3 1 (.obj 1) = some .refutedPremise ∧
    M.disputatioEdge .q123_a3 1 (.obj 2) = some .refutedPremise ∧
    M.disputatioEdge .q123_a3 1 (.obj 3) = some .refutedPremise ∧
    M.disputatioEdge .q123_a3 2 (.obj 2) = some .refutedPremise ∧
    M.disputatioEdge .q123_a3 3 (.obj 3) = some .refutedPremise ∧
    M.disputatioEdge .q123_a3 2 (.obj 1) = none ∧
    M.disputatioEdge .q123_a3 3 (.obj 2) = none := by
  have hd := rb_disp hB
  have h1231 := M.ip.bridge_ip_1231_fortitudo_et_cardinales (rb_ip hB).1
  have hcorr := rb_corr hB
  have hq := (rb_q123 hB).2.1.1 M.habitusFortitudinisInfusus hcorr.1.1
  exact ⟨hq.1, hq.2.1, hq.2.2.1,
    (hcorr.1.2.2.2.1 M.habitusFortitudinisInfusus hcorr.1.1).1, h1231.1,
    hd.2.2.2.2.1 .q123_a3 1 (.obj 1), hd.2.2.2.2.1 .q123_a3 1 (.obj 2),
    hd.2.2.2.2.1 .q123_a3 1 (.obj 3), hd.2.2.2.2.1 .q123_a3 2 (.obj 2),
    hd.2.2.2.2.1 .q123_a3 3 (.obj 3), hd.2.2.2.2.1 .q123_a3 2 (.obj 1),
    hd.2.2.2.2.1 .q123_a3 3 (.obj 2)⟩

/--
@provenance st_id="II-II.q123.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Timor", "Essentia", "SecundumSe"]
@english_summary "Fortitude is per se about dangers of death and only per accidens / secondarily about lesser bodily evils (separating perSe ≠ perAccidens via bridge_ip_1231)."
-/
theorem thm_II_II_q123_a4 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.circaPericulaModo M.habitusFortitudinisInfusus M.periculumMortis .perSe ∧
    ¬ M.circaPericulaModo M.habitusFortitudinisInfusus M.malumCorporaleMinus .perSe ∧
    M.circaPericulaModo M.habitusFortitudinisInfusus M.malumCorporaleMinus .perAccidens ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .q123_a4 1 (.obj 1) = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q123_a4 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1231 := M.ip.bridge_ip_1231_fortitudo_et_cardinales (rb_ip hB).1
  have hcorr := rb_corr hB
  have hq := (rb_q123 hB).2.1.1 M.habitusFortitudinisInfusus hcorr.1.1
  exact ⟨hq.2.2.2.1, hq.2.2.2.2.1, hq.2.2.2.2.2, h1231.2.1,
    hd.2.2.2.2.1 .q123_a4 1 (.obj 1), hd.2.2.2.2.1 .q123_a4 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q123.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "BonumCommune", "Iustitia", "Simpliciter"]
@english_summary "Fortitude is properly about dangers of death in battle defending the BonumCommune (estActusBonusSimpliciter in ActusCorridorSpec), and extends secundum quid by analogy to private deadly perils sustained for a virtuous good (bridge_ip_1231)."
-/
theorem thm_II_II_q123_a5 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.ambitusBellicusQual.simpliciter M.actusSustinendiBellicus ∧
    M.ordinaturAdBonumCommune M.actusSustinendiBellicus ∧
    estActusBonusSimpliciter (M.actusCorridor M.actusSustinendiBellicus) ∧
    (¬ M.ambitusBellicusQual.simpliciter M.actusPericuliPrivati ∧
     M.ambitusBellicusQual.secundumQuid .periculumMortisParticularePerAnalogiam M.actusPericuliPrivati) ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    M.disputatioEdge .q123_a5 3 (.obj 3) = some .refutedPremise ∧
    M.disputatioEdge .q123_a5 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1231 := M.ip.bridge_ip_1231_fortitudo_et_cardinales (rb_ip hB).1
  have hc := (rb_corr hB).2
  have hq := (rb_q123 hB).2.1
  have hBon : estActusBonusSimpliciter (M.actusCorridor M.actusSustinendiBellicus) := by
    refine ⟨hc.1, ?_, ?_, hc.2.2.2.2.2.1, hc.2.2.2.2.2.2.2.1, Or.inl hc.2.2.2.2.2.2.1⟩
    · rw [hc.2.2.2.1]; decide
    · rw [hc.2.2.2.2.1]; decide
  have hDist := distinguo_simpliciter_secundumQuid
    M.ambitusBellicusQual M.actusPericuliPrivati .periculumMortisParticularePerAnalogiam
    hq.2.2.2.2.1 hq.2.2.2.2.2
  exact ⟨hq.2.1, hq.2.2.2.1, hBon, hDist, h1231.1,
    hd.2.2.2.2.1 .q123_a5 3 (.obj 3), hd.2.2.2.2.1 .q123_a5 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q123.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Sustinere", "Aggredi", "ActusHumanus", "Motus", "Ratio"]
@english_summary "Endurance (sustinere) is the chief act of fortitude and attack (aggredi) is explicitly not chief; both instances are deliberate actusHumanus (proved ≠ actusHominis via bridge_ip_1232), with endurance strictly harder and nobler than attack."
-/
theorem thm_II_II_q123_a6 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.praecipuusActusSpeciei .sustinere ∧
    ¬ M.praecipuusActusSpeciei .aggredi ∧
    (M.actusCorridor M.actusSustinendiBellicus).genus = .actusHumanus ∧
    (M.actusCorridor M.actusAggrediendiModeratus).genus = .actusHumanus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.difficiliusEtNobilius M.actusSustinendiBellicus M.actusAggrediendiModeratus ∧
    ¬ M.difficiliusEtNobilius M.actusAggrediendiModeratus M.actusSustinendiBellicus ∧
    M.disputatioEdge .q123_a6 2 (.obj 2) = some .refutedPremise ∧
    M.disputatioEdge .q123_a6 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1232 := M.ip.bridge_ip_1232_sustinere_et_finis (rb_ip hB).2.1
  have hc := (rb_corr hB).2
  have hq := (rb_q123 hB).2.2.1
  exact ⟨hq.2.2.2.2.1, hq.2.2.2.2.2.1, hc.1, hc.2.2.2.2.2.2.2.2.1, h1232.1,
    hq.2.2.2.2.2.2.1, hq.2.2.2.2.2.2.2.1,
    hd.2.2.2.2.1 .q123_a6 2 (.obj 2), hd.2.2.2.2.1 .q123_a6 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q123.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Habitus", "Beatitudo", "IdemRe", "DifferensRatione", "Ratio"]
@english_summary "Every courageous actusHumanus possesses both a proximate end (the good of its habit) and an ultimate end (God or beatitude), distinct in ratio via bridge_ip_1232. Certifies 0-RES non-bijective Disputatio (directRespondeo on OBJ_1..3; disputatioEdge = none everywhere)."
-/
theorem thm_II_II_q123_a7 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    (∃ fp fu : U,
      M.finisActus M.actusSustinendiBellicus .finisProximus fp ∧
      M.estBonumPropriumHabitus fp ∧
      M.finisActus M.actusSustinendiBellicus .finisUltimus fu ∧
      (M.estDeusIpse fu ∨ M.estBeatitudoUltima fu) ∧
      M.distinctioActusEtFinis.idemRe M.actusSustinendiBellicus M.actusSustinendiBellicus ∧
      M.distinctioActusEtFinis.differensRatione fp fu) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "actusFortitudinis") (Ratio.mk "actusFortitudinis") ∧
      D.differensRatione (Ratio.mk "finisProximusBonumHabitus") (Ratio.mk "finisUltimusBeatitudo")) ∧
    M.numResponsiones .q123_a7 = 0 ∧
    M.directRespondeo .q123_a7 1 = some .directInRespondeo ∧
    M.directRespondeo .q123_a7 2 = some .directInRespondeo ∧
    M.directRespondeo .q123_a7 3 = some .directInRespondeo ∧
    M.directRespondeo .q123_a7 4 = none ∧
    M.disputatioEdge .q123_a7 1 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1232 := M.ip.bridge_ip_1232_sustinere_et_finis (rb_ip hB).2.1
  have hc := (rb_corr hB).2
  have hq := (rb_q123 hB).2.2.1
  have hEx := hq.2.2.2.2.2.2.2.2 M.actusSustinendiBellicus hq.1 hc.1
  exact ⟨hEx, h1232.2.2, hd.2.2.2.1 .q123_a7,
    hd.2.2.2.2.2 .q123_a7 1, hd.2.2.2.2.2 .q123_a7 2, hd.2.2.2.2.2 .q123_a7 3,
    hd.2.2.2.2.2 .q123_a7 4, hd.2.2.2.2.1 .q123_a7 1 (.obj 1)⟩

/--
@provenance st_id="II-II.q123.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Motus", "Ratio", "Beatitudo"]
@english_summary "In enduring deadly danger as a deliberate actusHumanus (bridge_ip_1232), spiritual delight in rational virtue outweighs bodily pain, though sensible sorrow impedes sensible fruition."
-/
theorem thm_II_II_q123_a8 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.habetDelectationemSpiritualem M.actusSustinendiBellicus ∧
    M.patiturDoloremCorporalem M.actusSustinendiBellicus ∧
    M.delectatioVincitTristitiam M.actusSustinendiBellicus ∧
    M.impeditFruitionemSensibilem M.actusSustinendiBellicus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.disputatioEdge .q123_a8 1 (.obj 1) = some .refutedPremise ∧
    M.disputatioEdge .q123_a8 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1232 := M.ip.bridge_ip_1232_sustinere_et_finis (rb_ip hB).2.1
  have hq := (rb_q123 hB).2.2.2.1
  exact ⟨hq.1, hq.2.1, hq.2.2.1, hq.2.2.2.1, h1232.1,
    hd.2.2.2.2.1 .q123_a8 1 (.obj 1), hd.2.2.2.2.1 .q123_a8 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q123.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Habitus", "Habitualiter", "Ratio"]
@english_summary "Under AspectusRepentini, sudden dangers without premeditation manifest a pre-existing habit of fortitude, while deliberated forethought prepares rational choice according to right reason (bridge_ip_1232). Certifies 0-RES non-bijective Disputatio (directRespondeo on OBJ_1..3; disputatioEdge = none)."
-/
theorem thm_II_II_q123_a9 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.manifestatHabitumPraeexistentem M.operatioRepentina ∧
    M.praeparatioAnimi M.operatioPraemeditata ∧
    M.secundumRationemRectam M.operatioPraemeditata ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.numResponsiones .q123_a9 = 0 ∧
    M.directRespondeo .q123_a9 1 = some .directInRespondeo ∧
    M.directRespondeo .q123_a9 2 = some .directInRespondeo ∧
    M.directRespondeo .q123_a9 3 = some .directInRespondeo ∧
    M.directRespondeo .q123_a9 0 = none ∧
    M.disputatioEdge .q123_a9 1 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1232 := M.ip.bridge_ip_1232_sustinere_et_finis (rb_ip hB).2.1
  have hq := (rb_q123 hB).2.2.2.1
  have hMan := hq.2.2.2.2.2.2.1 M.operatioRepentina hq.2.2.2.2.1 hq.2.2.2.2.2.1
  have hPraep := hq.2.2.2.2.2.2.2.2.2.1 M.operatioPraemeditata
    hq.2.2.2.2.2.2.2.1 hq.2.2.2.2.2.2.2.2.1
  exact ⟨hMan, hPraep.1, hPraep.2, h1232.1, hd.2.2.2.1 .q123_a9,
    hd.2.2.2.2.2 .q123_a9 1, hd.2.2.2.2.2 .q123_a9 2, hd.2.2.2.2.2 .q123_a9 3,
    hd.2.2.2.2.2 .q123_a9 0, hd.2.2.2.2.1 .q123_a9 1 (.obj 1)⟩

/--
@provenance st_id="II-II.q123.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Imperium", "Ratio", "Conveniens", "Motus"]
@english_summary "Fortitude fittingly (not by absolute necessity, bridge_ip_1232) uses reason-moderated anger under rational command in attack (aggredi), while excluding anger in pure endurance (sustinere) and forbidding immoderate anger."
-/
theorem thm_II_II_q123_a10 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.utiturIraInstrumentali M.actusAggrediendiModeratus M.passioIraeModeratae ∧
    M.subImperioRationis M.actusAggrediendiModeratus M.passioIraeModeratae ∧
    M.ordoModalis.conveniens (M.utiturIraInstrumentali M.actusAggrediendiModeratus M.passioIraeModeratae) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.utiturIraInstrumentali M.actusAggrediendiModeratus M.passioIraeModeratae) ∧
    ¬ M.utiturIraInstrumentali M.actusSustinendiBellicus M.passioIraeModeratae ∧
    ¬ M.utiturIraInstrumentali M.actusAggrediendiModeratus M.passioIraeImmoderatae ∧
    (∃ (O : OrdoModalis) (p : Prop), O.conveniens p ∧ ¬ O.necessariumAbsolute p) ∧
    M.disputatioEdge .q123_a10 3 (.obj 3) = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q123_a10 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1232 := M.ip.bridge_ip_1232_sustinere_et_finis (rb_ip hB).2.1
  have hq6 := (rb_q123 hB).2.2.1
  have hq := (rb_q123 hB).2.2.2.1
  have hc := hq.2.2.2.2.2.2.2.2.2.2
  have hNoSust := hc.2.2.2.2.2.2.2.1 M.actusSustinendiBellicus M.passioIraeModeratae hq6.2.2.1
  have hNoImm := hc.2.2.2.2.2.2.2.2 M.actusAggrediendiModeratus M.passioIraeImmoderatae hc.2.1
  exact ⟨hc.2.2.1, hc.2.2.2.1, hc.2.2.2.2.2.1, hc.2.2.2.2.2.2.1, hNoSust, hNoImm, h1232.2.1,
    hd.2.2.2.2.1 .q123_a10 3 (.obj 3), hd.2.2.2.2.1 .q123_a10 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q123.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "VirtusCardinalis", "Virtus", "MediumRationis", "Ratio"]
@english_summary "Fortitude is a cardinal virtue imparting principal firmness of mind under mediumRationis (bridge_ip_1231) against the gravest sensible terror."
-/
theorem thm_II_II_q123_a11 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.estVirtusCardinalis .fortitudo ∧
    M.fortitudoPraedicata.secundumQuid .specialisCircaPericulaMortis M.habitusFortitudinisInfusus ∧
    (M.habitusCorridor M.habitusFortitudinisInfusus).medium = .mediumRationis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    M.disputatioEdge .q123_a11 3 (.obj 3) = some .refutedPremise ∧
    M.disputatioEdge .q123_a11 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1231 := M.ip.bridge_ip_1231_fortitudo_et_cardinales (rb_ip hB).1
  have hcorr := rb_corr hB
  have hq1 := (rb_q123 hB).1.1 M.habitusFortitudinisInfusus hcorr.1.1
  have hq11 := (rb_q123 hB).2.2.2.2
  exact ⟨hq11.1 .fortitudo, hq1.2.2.2.2,
    (hcorr.1.2.2.2.1 M.habitusFortitudinisInfusus hcorr.1.1).2, h1231.1,
    hd.2.2.2.2.1 .q123_a11 3 (.obj 3), hd.2.2.2.2.1 .q123_a11 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q123.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "VirtusCardinalis", "Prudentia", "Iustitia", "Simpliciter", "SecundumQuid"]
@english_summary "Among cardinal virtues simpliciter, prudence (directing reason) < justice (ordering to common good) < fortitude < temperance; over SubiectumFortitudinis (via bridge_ip_1231), fortitude excels secundum quid in firmness against fear of death, not simpliciter. Preserves Wave-1 multi-SC topology: 3 OBJ, 2 SC, 4 RES (RES_3->OBJ_3 concededSecundumQuid; RES_4->SC_2 qualifiedSedContra; RES_4->SC_1 = none)."
-/
theorem thm_II_II_q123_a12 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.ordoCardinalium .prudentia < M.ordoCardinalium .iustitia ∧
    M.ordoCardinalium .iustitia < M.ordoCardinalium .fortitudo ∧
    M.ordoCardinalium .fortitudo < M.ordoCardinalium .temperantia ∧
    M.habetDirectionemRationis .prudentia ∧
    M.habetOrdinationemAdBonumCommune .iustitia ∧
    (¬ M.excellitCardinalisSubiectum.simpliciter
        (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes") ∧
     M.excellitCardinalisSubiectum.secundumQuid
        (Ratio.mk "firmitasContraTimoremMortis")
        (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes")) ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ P.simpliciter (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes") ∧
      P.secundumQuid (Ratio.mk "firmitasContraTimoremMortis")
        (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes")) ∧
    M.numObjections .q123_a12 = 3 ∧
    M.numSedContra .q123_a12 = 2 ∧
    M.numResponsiones .q123_a12 = 4 ∧
    M.disputatioEdge .q123_a12 1 (.obj 1) = some .refutedPremise ∧
    M.disputatioEdge .q123_a12 2 (.obj 2) = some .refutedPremise ∧
    M.disputatioEdge .q123_a12 3 (.obj 3) = some .concededSecundumQuid ∧
    M.disputatioEdge .q123_a12 4 (.sc 2) = some .qualifiedSedContra ∧
    M.disputatioEdge .q123_a12 4 (.sc 1) = none ∧
    M.disputatioEdge .q123_a12 4 (.obj 3) = none ∧
    M.disputatioEdge .q123_a12 5 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1231 := M.ip.bridge_ip_1231_fortitudo_et_cardinales (rb_ip hB).1
  have hq := (rb_q123 hB).2.2.2.2
  have hDist := distinguo_simpliciter_secundumQuid
    M.excellitCardinalisSubiectum
    (SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes")
    (Ratio.mk "firmitasContraTimoremMortis")
    hq.2.2.2.2.2.2.1 hq.2.2.2.2.2.2.2
  exact ⟨hq.2.1, hq.2.2.1, hq.2.2.2.1, hq.2.2.2.2.1, hq.2.2.2.2.2.1, hDist, h1231.2.2,
    hd.2.1 .q123_a12, hd.2.2.1 .q123_a12, hd.2.2.2.1 .q123_a12,
    hd.2.2.2.2.1 .q123_a12 1 (.obj 1), hd.2.2.2.2.1 .q123_a12 2 (.obj 2),
    hd.2.2.2.2.1 .q123_a12 3 (.obj 3), hd.2.2.2.2.1 .q123_a12 4 (.sc 2),
    hd.2.2.2.2.1 .q123_a12 4 (.sc 1), hd.2.2.2.2.1 .q123_a12 4 (.obj 3),
    hd.2.2.2.2.1 .q123_a12 5 (.obj 1)⟩

/--
@provenance st_id="II-II.q124.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Virtus", "Fortitudo", "ActusHumanus", "Persona"]
@english_summary "Martyrdom is an upright actusHumanus of virtue (estActusBonusSimpliciter in ActusCorridorSpec), separating composite rational creatures from ActusPurus via bridge_ip_1233."
-/
theorem thm_II_II_q124_a1 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.estActusMartyrii M.actusMartyriiConsummatus ∧
    estActusBonusSimpliciter (M.actusCorridor M.actusMartyriiConsummatus) ∧
    M.ontologia.gradus M.habitusCaritatisImperans ≠ .actusPurusDeus ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    M.disputatioEdge .q124_a1 3 (.obj 3) = some .refutedPremise ∧
    M.disputatioEdge .q124_a1 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1233 := M.ip.bridge_ip_1233_martyrium_et_imperium (rb_ip hB).2.2.1
  have hc := (rb_corr hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  have hq := (rb_q124 hB).1
  have hBon : estActusBonusSimpliciter (M.actusCorridor M.actusMartyriiConsummatus) := by
    refine ⟨hc.2.1, ?_, ?_, hc.2.2.2.2.2.2.1, hc.2.2.2.2.2.2.2.2.1, Or.inl hc.2.2.2.2.2.2.2.1⟩
    · rw [hc.2.2.2.2.1]; decide
    · rw [hc.2.2.2.2.2.1]; decide
  exact ⟨hq.1, hBon, hq.2.1, h1233.1,
    hd.2.2.2.2.1 .q124_a1 3 (.obj 3), hd.2.2.2.2.1 .q124_a1 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q124.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Fortitudo", "Caritas", "Imperium", "IdemRe", "DifferensRatione"]
@english_summary "Martyrdom is elicited by fortitude as proper habit and commanded by charity (estVirtusPerfectaSimpliciter) as primary motive, being idem re yet differens ratione (via bridge_ip_1233)."
-/
theorem thm_II_II_q124_a2 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.eliciturAFortitudine M.actusMartyriiConsummatus ∧
    M.imperaturACaritate M.actusMartyriiConsummatus ∧
    estVirtusPerfectaSimpliciter (M.habitusCorridor M.habitusCaritatisImperans) ∧
    M.distinctioRationum.idemRe (Ratio.mk "actusMartyrii") (Ratio.mk "actusMartyrii") ∧
    M.distinctioRationum.differensRatione
      (Ratio.mk "elicitusAFortitudine") (Ratio.mk "imperatusACaritate") ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "actusMartyrii") (Ratio.mk "actusMartyrii") ∧
      D.differensRatione (Ratio.mk "elicitusAFortitudine") (Ratio.mk "imperatusACaritate")) ∧
    M.disputatioEdge .q124_a2 1 (.obj 1) = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q124_a2 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1233 := M.ip.bridge_ip_1233_martyrium_et_imperium (rb_ip hB).2.2.1
  have hcorr := (rb_corr hB).1
  have hq := (rb_q124 hB).1
  have hPerfCar : estVirtusPerfectaSimpliciter (M.habitusCorridor M.habitusCaritatisImperans) :=
    ⟨hcorr.2.2.2.2.2.2.2.2.2.2.2.2.1, hcorr.2.2.2.2.2.2.2.2.2.2.2.2.2⟩
  exact ⟨hq.2.2.1, hq.2.2.2.1, hPerfCar, hq.2.2.2.2.1, hq.2.2.2.2.2, h1233.2.1,
    hd.2.2.2.2.1 .q124_a2 1 (.obj 1), hd.2.2.2.2.1 .q124_a2 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q124.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Caritas", "Fortitudo", "Simpliciter", "SecundumQuid"]
@english_summary "Under RatioPerfectionisActus, martyrdom excels both within fortitude's genus and as proof of commanding charity, yet over SubiectumFortitudinis (via bridge_ip_1233) it does not surpass charity itself simpliciter."
-/
theorem thm_II_II_q124_a3 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.perfectioMartyriiAxis M.actusMartyriiConsummatus .exGenereActusFortitudinis ∧
    M.perfectioMartyriiAxis M.actusMartyriiConsummatus .exParteMotiviImperantisCaritatis ∧
    (¬ M.praestatCaritatiSubiectum.simpliciter
        (SubiectumFortitudinis.mk "martyriumPraestatCaritati") ∧
     M.praestatCaritatiSubiectum.secundumQuid
        (Ratio.mk "excellensGenusActusFortitudinis")
        (SubiectumFortitudinis.mk "martyriumPraestatCaritati")) ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ P.simpliciter (SubiectumFortitudinis.mk "martyriumPraestatCaritati") ∧
      P.secundumQuid (Ratio.mk "excellensGenusActusFortitudinis")
        (SubiectumFortitudinis.mk "martyriumPraestatCaritati")) ∧
    M.disputatioEdge .q124_a3 2 (.obj 2) = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q124_a3 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1233 := M.ip.bridge_ip_1233_martyrium_et_imperium (rb_ip hB).2.2.1
  have hq := (rb_q124 hB).2.1
  have hDist := distinguo_simpliciter_secundumQuid
    M.praestatCaritatiSubiectum
    (SubiectumFortitudinis.mk "martyriumPraestatCaritati")
    (Ratio.mk "excellensGenusActusFortitudinis")
    hq.2.2.1 hq.2.2.2
  exact ⟨hq.1, hq.2.1, hDist, h1233.2.2,
    hd.2.2.2.2.1 .q124_a3 2 (.obj 2), hd.2.2.2.2.1 .q124_a3 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q124.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Mors", "Essentia", "Simpliciter", "SecundumQuid"]
@english_summary "Actual death is essential (de ratione) to martyrdom simpliciter, while non-fatal confessor suffering is martyrdom only secundum quid by likeness (bridge_ip_1233; 4 OBJ, 4 RES)."
-/
theorem thm_II_II_q124_a4 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.martyriumSecundumMortem.simpliciter M.actusMartyriiConsummatus ∧
    (¬ M.martyriumSecundumMortem.simpliciter M.passioConfessorisSineMorte ∧
     M.martyriumSecundumMortem.secundumQuid .passioNonMortalisPerSimilitudinem M.passioConfessorisSineMorte) ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    M.numObjections .q124_a4 = 4 ∧
    M.disputatioEdge .q124_a4 4 (.obj 4) = some .refutedPremise ∧
    M.disputatioEdge .q124_a4 5 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1233 := M.ip.bridge_ip_1233_martyrium_et_imperium (rb_ip hB).2.2.1
  have hq1 := (rb_q124 hB).1
  have hq4 := (rb_q124 hB).2.2
  have hSimp := (hq4.2.2.1 M.actusMartyriiConsummatus).mpr ⟨hq1.1, hq4.1⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.martyriumSecundumMortem M.passioConfessorisSineMorte .passioNonMortalisPerSimilitudinem
    hq4.2.2.2.2.1 hq4.2.2.2.2.2.1
  exact ⟨hSimp, hDist, h1233.1, hd.2.1 .q124_a4,
    hd.2.2.2.2.1 .q124_a4 4 (.obj 4), hd.2.2.2.2.1 .q124_a4 5 (.obj 1)⟩

/--
@provenance st_id="II-II.q124.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Martyrium", "Fides", "Veritas", "Iustitia", "Ratio"]
@english_summary "Faith is the proper truth-cause of martyrdom encompassing every virtuous work ordered to God, coupled with fortitude's elicited endurance and charity's command (bridge_ip_1233)."
-/
theorem thm_II_II_q124_a5 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.causaVeritatisFideiAdDeum M.actusMartyriiConsummatus ∧
    M.eliciturAFortitudine M.actusMartyriiConsummatus ∧
    M.imperaturACaritate M.actusMartyriiConsummatus ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "actusMartyrii") (Ratio.mk "actusMartyrii") ∧
      D.differensRatione (Ratio.mk "elicitusAFortitudine") (Ratio.mk "imperatusACaritate")) ∧
    M.disputatioEdge .q124_a5 3 (.obj 3) = some .refutedPremise ∧
    M.disputatioEdge .q124_a5 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1233 := M.ip.bridge_ip_1233_martyrium_et_imperium (rb_ip hB).2.2.1
  have hq := rb_q124 hB
  exact ⟨hq.2.2.2.2.2.2.2.2, hq.1.2.2.1, hq.1.2.2.2.1, h1233.2.1,
    hd.2.2.2.2.1 .q124_a5 3 (.obj 3), hd.2.2.2.2.1 .q124_a5 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q125.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "Peccatum", "Vitium", "Ratio", "StatusViae"]
@english_summary "In via (proved ≠ comprehensorBeatus via bridge_ip_1234), a passion of fear is sinful iff inordinate against right reason; rightly ordered fear is non-sinful."
-/
theorem thm_II_II_q125_a1 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    (∀ t : U, M.estPassioTimoris t → (M.estPeccatumPassioVelActus t ↔ M.estInordinatusContraRationem t)) ∧
    ¬ M.estPeccatumPassioVelActus M.passioTimorisOrdinati ∧
    M.estPeccatumPassioVelActus M.passioTimorisMortalis ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    M.disputatioEdge .q125_a1 2 (.obj 2) = some .refutedPremise ∧
    M.disputatioEdge .q125_a1 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1234 := M.ip.bridge_ip_1234_timor_et_voluntarium (rb_ip hB).2.2.2.1
  have hq := (rb_q125_127 hB).1
  have hLaw := hq.2.2.2.2.2.2.2.2.2.1
  have hNotOrd : ¬ M.estPeccatumPassioVelActus M.passioTimorisOrdinati :=
    fun hP => hq.2.2.2.2.2.2.1 ((hLaw M.passioTimorisOrdinati hq.2.2.1).mp hP)
  have hMort : M.estPeccatumPassioVelActus M.passioTimorisMortalis :=
    (hLaw M.passioTimorisMortalis hq.2.2.2.1).mpr hq.2.2.2.2.2.2.2.1
  exact ⟨hLaw, hNotOrd, hMort, h1234.1,
    hd.2.2.2.2.1 .q125_a1 2 (.obj 2), hd.2.2.2.2.1 .q125_a1 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q125.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "Vitium", "Fortitudo", "MediumRationis"]
@english_summary "Inordinate excessive fear is a vice directly opposed to fortitude on the axis of excessusTimoris relative to mediumRationis (bridge_ip_1231 & bridge_ip_1234)."
-/
theorem thm_II_II_q125_a2 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.opponiturFortitudiniSubAxe M.actusTransgressionisExMetu .excessusTimoris ∧
    (M.habitusCorridor M.habitusFortitudinisInfusus).medium = .mediumRationis ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    M.disputatioEdge .q125_a2 3 (.obj 3) = some .refutedPremise ∧
    M.disputatioEdge .q125_a2 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1234 := M.ip.bridge_ip_1234_timor_et_voluntarium (rb_ip hB).2.2.2.1
  have hcorr := (rb_corr hB).1
  have hq := (rb_q125_127 hB).1
  exact ⟨hq.2.2.2.2.2.2.2.2.2.2.1,
    (hcorr.2.2.2.1 M.habitusFortitudinisInfusus hcorr.1).2, h1234.1,
    hd.2.2.2.2.1 .q125_a2 3 (.obj 3), hd.2.2.2.2.1 .q125_a2 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q125.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "PeccatumMortale", "PeccatumVeniale", "LexDivina", "Caritas"]
@english_summary "Under genuine divine law (estLexVera), inordinate fear is a mortal sin when it induces transgression contrary to charity and divine law, and a venial sin when remaining citra legem divinam (bridge_ip_1234)."
-/
theorem thm_II_II_q125_a3 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    estLexVera M.lexDivina ∧
    M.lexDivina.praecipit M.actusSustinendiBellicus ∧
    M.gravitasTimorisActus M.actusTransgressionisExMetu = some .mortaleContraCaritatemEtLegem ∧
    M.gravitasTimorisActus M.actusTimorisVenialis = some .venialeCitraLegemDivinam ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    M.disputatioEdge .q125_a3 1 (.obj 1) = some .refutedPremise ∧
    M.disputatioEdge .q125_a3 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1234 := M.ip.bridge_ip_1234_timor_et_voluntarium (rb_ip hB).2.2.2.1
  have hq := (rb_q125_127 hB).1
  exact ⟨hq.1, hq.2.1, hq.2.2.2.2.2.2.2.2.2.2.2.1, hq.2.2.2.2.2.2.2.2.2.2.2.2, h1234.1,
    hd.2.2.2.2.1 .q125_a3 1 (.obj 1), hd.2.2.2.2.1 .q125_a3 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q125.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timor", "Voluntarium", "ObiectumMorale", "FinisOperantis", "Simpliciter", "SecundumQuid"]
@english_summary "Separating fear passion t from resulting act: under mixed voluntariness (bridge_ip_1234), transgressing divine law out of fear of death remains voluntary simpliciter (with involuntariumMixtum secundum quid) and estActusMalusSimpliciter via ActionCorridor.malum_ex_obiecto_non_excusatur_fine despite its good end (evasioMortisCorporalis); fear diminishes sin proportionally and excuses secundum quid when overwhelming reason. Certifies many-to-many Disputatio (RES_2->OBJ_1..3) with = none negative guards."
-/
theorem thm_II_II_q125_a4 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.voluntariumExMetu.simpliciter M.actusTransgressionisExMetu ∧
    M.voluntariumExMetu.secundumQuid .involuntariumMixtumSecundumQuid M.actusTransgressionisExMetu ∧
    (estActusMalusSimpliciter (M.actusCorridor M.actusTransgressionisExMetu) ∧
     ¬ estActusBonusSimpliciter (M.actusCorridor M.actusTransgressionisExMetu)) ∧
    M.diminuitPeccatum M.actusTransgressionisExMetu ∧
    (¬ M.excusatAPeccatoExMetu.simpliciter M.actusTransgressionisExMetu ∧
     M.excusatAPeccatoExMetu.secundumQuid .cumTollitUsumRationis M.actusExMetuTollenteRationem) ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      P.simpliciter (SubiectumFortitudinis.mk "actusExMetuVoluntarius") ∧
      P.secundumQuid (Ratio.mk "involuntariumMixtum")
        (SubiectumFortitudinis.mk "actusExMetuVoluntarius")) ∧
    M.disputatioEdge .q125_a4 1 (.obj 1) = some .refutedPremise ∧
    M.disputatioEdge .q125_a4 2 (.obj 1) = some .refutedPremise ∧
    M.disputatioEdge .q125_a4 2 (.obj 2) = some .refutedPremise ∧
    M.disputatioEdge .q125_a4 2 (.obj 3) = some .refutedPremise ∧
    M.disputatioEdge .q125_a4 3 (.obj 3) = some .refutedPremise ∧
    M.disputatioEdge .q125_a4 1 (.obj 2) = none ∧
    M.disputatioEdge .q125_a4 3 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1234 := M.ip.bridge_ip_1234_timor_et_voluntarium (rb_ip hB).2.2.2.1
  rcases (rb_corr hB).2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hMetuG, _, _, hMetuObj, _⟩
  have hMal := malum_ex_obiecto_non_excusatur_fine
    (M.actusCorridor M.actusTransgressionisExMetu) hMetuG hMetuObj
  have hq := (rb_q125_127 hB).2.1
  have hDim := hq.2.2.2.2.2.2.2.1 M.actusTransgressionisExMetu hq.2.2.2.2.2.2.1
  have hExcToll := hq.2.2.2.2.2.2.2.2.2.2 M.actusExMetuTollenteRationem
    M.passioTimorisTollensRationem hq.2.1 hq.2.2.2.1
  exact ⟨hq.2.2.2.2.1, hq.2.2.2.2.2.1, hMal, hDim,
    ⟨hq.2.2.2.2.2.2.2.2.1, hExcToll⟩, h1234.2.1,
    hd.2.2.2.2.1 .q125_a4 1 (.obj 1), hd.2.2.2.2.1 .q125_a4 2 (.obj 1),
    hd.2.2.2.2.1 .q125_a4 2 (.obj 2), hd.2.2.2.2.1 .q125_a4 2 (.obj 3),
    hd.2.2.2.2.1 .q125_a4 3 (.obj 3), hd.2.2.2.2.1 .q125_a4 1 (.obj 2),
    hd.2.2.2.2.1 .q125_a4 3 (.obj 1)⟩

/--
@provenance st_id="II-II.q126.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intimiditas", "Amor", "Spes", "Vitium", "AnalogiaEntis"]
@english_summary "Because fear springs from love, prideful or loveless fearlessness is estActusMalusSimpliciter in ActusCorridorSpec, whereas confidence grounded in divine hope is blameless (bridge_ip_1235)."
-/
theorem thm_II_II_q126_a1 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.causaIntimiditatisActus M.actusIntimiditatisSuperbae = some .superbiaPraesumptuosa ∧
    M.causaIntimiditatisActus M.actusFiduciaeSpei = some .fiduciaSpeiDivinae ∧
    M.estPeccatumPassioVelActus M.actusIntimiditatisSuperbae ∧
    ¬ M.estPeccatumPassioVelActus M.actusFiduciaeSpei ∧
    estActusMalusSimpliciter (M.actusCorridor M.actusIntimiditatisSuperbae) ∧
    AnalogiaEntis.univocum ≠ AnalogiaEntis.analogiaAttributionis ∧
    M.disputatioEdge .q126_a1 2 (.obj 2) = some .refutedPremise ∧
    M.disputatioEdge .q126_a1 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1235 := M.ip.bridge_ip_1235_intimiditas_et_audacia (rb_ip hB).2.2.2.2
  rcases (rb_corr hB).2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hIntG, hIntObj, _⟩
  have hMal := (malum_ex_obiecto_non_excusatur_fine
    (M.actusCorridor M.actusIntimiditatisSuperbae) hIntG hIntObj).1
  have hq := (rb_q125_127 hB).2.2
  exact ⟨hq.1, hq.2.1, hq.2.2.1, hq.2.2.2.1, hMal, h1235.2.1,
    hd.2.2.2.2.1 .q126_a1 2 (.obj 2), hd.2.2.2.2.1 .q126_a1 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q126.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intimiditas", "Vitium", "Fortitudo", "MediumRationis"]
@english_summary "Sinful fearlessness is a vice opposed to fortitude by defect of due fear relative to mediumRationis (proved ≠ mediumRei via bridge_ip_1235)."
-/
theorem thm_II_II_q126_a2 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.opponiturFortitudiniSubAxe M.actusIntimiditatisSuperbae .defectusTimorisIntimiditas ∧
    (M.habitusCorridor M.habitusFortitudinisInfusus).medium = .mediumRationis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    M.disputatioEdge .q126_a2 3 (.obj 3) = some .refutedPremise ∧
    M.disputatioEdge .q126_a2 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1235 := M.ip.bridge_ip_1235_intimiditas_et_audacia (rb_ip hB).2.2.2.2
  have hcorr := (rb_corr hB).1
  have hq := (rb_q125_127 hB).2.2
  exact ⟨hq.2.2.2.2.1, (hcorr.2.2.2.1 M.habitusFortitudinisInfusus hcorr.1).2, h1235.1,
    hd.2.2.2.2.1 .q126_a2 3 (.obj 3), hd.2.2.2.2.1 .q126_a2 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q127.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Audacia", "Passio", "Peccatum", "MediumRationis", "Simpliciter", "SecundumQuid"]
@english_summary "Daring as a sensitive-appetite passion is morally indifferent secundum se, becoming sinful (estActusMalusSimpliciter in ActusCorridorSpec) only secundum quid by excess beyond mediumRationis (bridge_ip_1235, SubiectumFortitudinis)."
-/
theorem thm_II_II_q127_a1 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.estPassioAudaciae M.passioAudaciaeSecundumSe ∧
    ¬ M.estPeccatumPassioVelActus M.passioAudaciaeSecundumSe ∧
    M.estPeccatumPassioVelActus M.actusAudaciaeExcessivae ∧
    estActusMalusSimpliciter (M.actusCorridor M.actusAudaciaeExcessivae) ∧
    (¬ M.audaciaPeccatumSubiectum.simpliciter
        (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum") ∧
     M.audaciaPeccatumSubiectum.secundumQuid
        (Ratio.mk "excessusUltraMediumRationis")
        (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum")) ∧
    (∃ (P : QualifiedPred SubiectumFortitudinis Ratio),
      ¬ P.simpliciter (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum") ∧
      P.secundumQuid (Ratio.mk "excessusUltraMediumRationis")
        (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum")) ∧
    M.disputatioEdge .q127_a1 1 (.obj 1) = some .refutedPremise ∧
    M.disputatioEdge .q127_a1 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1235 := M.ip.bridge_ip_1235_intimiditas_et_audacia (rb_ip hB).2.2.2.2
  rcases (rb_corr hB).2 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hAudG, hAudObj⟩
  have hMal := (malum_ex_obiecto_non_excusatur_fine
    (M.actusCorridor M.actusAudaciaeExcessivae) hAudG hAudObj).1
  have hq := (rb_q125_127 hB).2.2
  have hDist := distinguo_simpliciter_secundumQuid
    M.audaciaPeccatumSubiectum
    (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum")
    (Ratio.mk "excessusUltraMediumRationis")
    hq.2.2.2.2.2.2.2.2.1 hq.2.2.2.2.2.2.2.2.2.1
  exact ⟨hq.2.2.2.2.2.1, hq.2.2.2.2.2.2.1, hq.2.2.2.2.2.2.2.1, hMal, hDist, h1235.2.2,
    hd.2.2.2.2.1 .q127_a1 1 (.obj 1), hd.2.2.2.2.1 .q127_a1 4 (.obj 1)⟩

/--
@provenance st_id="II-II.q127.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Audacia", "Timor", "Intimiditas", "Vitium", "Fortitudo", "MediumRationis"]
@english_summary "Inordinate daring exceeding mediumRationis (bridge_ip_1235) is a vice opposed to fortitude, completing the threefold Aristotelian vice opposition (excessusTimoris, defectusTimorisIntimiditas, excessusAudaciae)."
-/
theorem thm_II_II_q127_a2 {U : Type} (M : II_II_Q123_Q127_DeFortitudineState U) (hB : RespondeoBody M) :
    M.opponiturFortitudiniSubAxe M.actusAudaciaeExcessivae .excessusAudaciae ∧
    M.opponiturFortitudiniSubAxe M.actusTransgressionisExMetu .excessusTimoris ∧
    M.opponiturFortitudiniSubAxe M.actusIntimiditatisSuperbae .defectusTimorisIntimiditas ∧
    (M.habitusCorridor M.habitusFortitudinisInfusus).medium = .mediumRationis ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    M.disputatioEdge .q127_a2 3 (.obj 3) = some .refutedPremise ∧
    M.disputatioEdge .q127_a2 4 (.obj 1) = none := by
  have hd := rb_disp hB
  have h1235 := M.ip.bridge_ip_1235_intimiditas_et_audacia (rb_ip hB).2.2.2.2
  have hcorr := (rb_corr hB).1
  have hq := rb_q125_127 hB
  rcases hq.1 with ⟨_, _, _, _, _, _, _, _, _, _, hOppTim, _, _⟩
  rcases hq.2.2 with ⟨_, _, _, _, hOppInt, _, _, _, _, _, hOppAud⟩
  exact ⟨hOppAud, hOppTim, hOppInt,
    (hcorr.2.2.2.1 M.habitusFortitudinisInfusus hcorr.1).2, h1235.1,
    hd.2.2.2.2.1 .q127_a2 3 (.obj 3), hd.2.2.2.2.1 .q127_a2 4 (.obj 1)⟩

end FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine
