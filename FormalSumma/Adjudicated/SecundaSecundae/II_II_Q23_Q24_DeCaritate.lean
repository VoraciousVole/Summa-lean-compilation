import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.II_II_Q23_Q24_DeCaritate

/-!
@provenance st_id="II-II.q23.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorAmicitiae", "AliquidCreatum", "HabitusInhaerens", "SpiritusSanctus", "VirtusTheologica", "BonumDivinum", "FormaVirtutum", "Voluntas", "Infusio", "Intensio", "MeritumDeCondigno", "StatusViae", "ComprehensorBeatus", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Wave 4 Tier-1 semantically deepened Adjudicated formalization of Summa Theologiae II-II, qq. 23-24 (De Caritate, 20 articles), parameterized over a typed carrier U with complete negatively-guarded Disputatio coverage across all 20 articles and full restoration of all 7 divergence commitments."
-/

namespace FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q23_Q24_DeCaritate

/-! ### Domain Enumerations & Taxonomies -/

/-- All 20 articles of `ST II-II, qq. 23-24` (*De Caritate*) for complete *Disputatio* graph coverage. -/
inductive ArticulusCaritatis where
  | q23_a1 | q23_a2 | q23_a3 | q23_a4 | q23_a5 | q23_a6 | q23_a7 | q23_a8
  | q24_a1 | q24_a2 | q24_a3 | q24_a4 | q24_a5 | q24_a6
  | q24_a7 | q24_a8 | q24_a9 | q24_a10 | q24_a11 | q24_a12
  deriving DecidableEq, Repr

/-- *Disputatio* resolution mode across all 20 articles of `ST II-II, qq. 23-24`. -/
inductive ModusResponsionis where
  | distinguishedSecundumQuid
  | refutedPremise
  | directInRespondeo
  deriving DecidableEq, Repr

/-- The 5 objections of non-bijective `II-II.q24.a12` (`5 OBJ, 1 SC, 4 RES, DirectResp: OBJ_3`). -/
inductive ObjQ24A12 where
  | obj1 | obj2 | obj3 | obj4 | obj5
  deriving DecidableEq, Repr

/-- The 4 explicit `ad` replies of `II-II.q24.a12` (index-shifted past `OBJ_3`). -/
inductive ResQ24A12 where
  | res1 | res2 | res3 | res4
  deriving DecidableEq, Repr

/-- Genus of operative virtue distinguishing theological, moral, and intellectual virtues. -/
inductive GenusVirtutis where
  | theologica
  | moralis
  | intellectualis
  deriving DecidableEq, Repr

/-- Distinction between love of concupiscence and love of friendship (`ST II-II, q. 23, a. 1`). -/
inductive SpeciesAmoris where
  | amorConcupiscentiae
  | amorAmicitiae
  deriving DecidableEq, Repr

/-- Constitutive notes tested for analogical friendship (`ST II-II, q. 23, a. 1`). -/
inductive NotaAmicitiae where
  | benevolentia
  | redamatio
  | communicatioBeatitudinis
  | aequalitasNaturaeUnivoca
  deriving DecidableEq, Repr

/-- Respects qualifying `amicitia` between man and God (`ST II-II, q. 23, a. 1, ad 1`). -/
inductive RespectusAmicitiae where
  | communicatioBeatitudinisDivinae
  | conversatioSensibilis
  | aequalitasNaturae
  deriving DecidableEq, Repr

/-- Canonical proper object categories of virtues (`ST II-II, q. 23, a. 4`). -/
inductive ObiectumVirtutis where
  | bonumDivinumBeatificum
  | verumDivinumPrimarium
  | arduumDivinumFuturum
  | bonumParticulareRationis
  deriving DecidableEq, Repr

/-- Five material objects embraced under the single formal ratio of charity (`ST II-II, q. 23, a. 5`). -/
inductive ObiectumMaterialeCaritatis where
  | deusIpse
  | proximus
  | suiIpsius
  | inimicus
  | corpusProprium
  deriving DecidableEq, Repr

/-- Respect distinguishing true virtue unqualifiedly vs. relative to a particular good (`ST II-II, q. 23, a. 7`). -/
inductive RespectusVirtutis where
  | adBonumParticulare
  | adFinemUltimumVerum
  deriving DecidableEq, Repr

/-- Mode in which charity is called the form of all virtues (`ST II-II, q. 23, a. 8`). -/
inductive ModusFormaeVirtutis where
  | formaExtrinsecaImperans
  | formaEssentialisIntrinseca
  | formaExemplaris
  deriving DecidableEq, Repr

/-- Powers of the human soul relevant to the subject of charity (`ST II-II, q. 24, a. 1`). -/
inductive PotentiaAnimae where
  | voluntas
  | intellectus
  | appetitusSensitivusConcupiscibilis
  | appetitusSensitivusIrascibilis
  deriving DecidableEq, Repr

/-- Causal origin of an operative habit (`ST II-II, q. 24, a. 2`). -/
inductive CausaHabitualis where
  | infusioDivina
  | acquisitioPerActus
  | principiumNaturale
  deriving DecidableEq, Repr

/-- Measure governing the quantity of infused charity (`ST II-II, q. 24, a. 3`). -/
inductive MensuraInfusionis where
  | voluntasSpiritusSancti
  | capacitasNaturalis
  deriving DecidableEq, Repr

/-- Respect separating causal measure from grace-prepared disposition in infusion (`ST II-II, q. 24, a. 3, ad 3`). -/
inductive RespectusCapacitatis where
  | dispositioMaterialisPerGratiamPraeparata
  | mensuraCausalisSimpliciter
  deriving DecidableEq, Repr

/-- Mode of charity's spiritual increase (`ST II-II, q. 24, a. 5`). -/
inductive ModusAugmenti where
  | intensioRadicationis
  | additioExtensivaPartium
  deriving DecidableEq, Repr

/-- Respect qualifying augmentation language for charity (`ST II-II, q. 24, a. 5, ad 1`). -/
inductive RespectusAugmenti where
  | secundumIntensionemEtRadicationem
  | additioPropriaPartium
  deriving DecidableEq, Repr

/-- Three sources from which a ceiling (*terminus*) to formal increase might arise (`ST II-II, q. 24, a. 7`). -/
inductive PrincipiumTermini where
  | exParteFormae
  | exParteAgentis
  | exParteSubiecti
  deriving DecidableEq, Repr

/-- Modes of perfection of charity (`ST II-II, q. 24, a. 8`). -/
inductive ModusPerfectionisCaritatis where
  | quantumDiligibilis
  | semperActuInDeum
  | exclusioContrarii
  | exclusioImpedimenti
  deriving DecidableEq, Repr

/-- Three traditional spiritual degrees of charity (`ST II-II, q. 24, a. 9`). -/
inductive GradusCaritatis where
  | incipientes
  | proficientes
  | perfecti
  deriving DecidableEq, Repr

/-- Dominant spiritual pursuit (*studium*) distinguishing the three degrees (`ST II-II, q. 24, a. 9`). -/
inductive StudiumCaritatis where
  | resisterePeccato
  | proficereInBono
  | inhaerereDeoEtFrui
  deriving DecidableEq, Repr

/-- Respect separating direct diminution of the habit from indirect disposition (`ST II-II, q. 24, a. 10, ad 2`). -/
inductive RespectusDiminutionis where
  | dispositivePerVenialeVelCessationem
  | diminutioDirectaHabitus
  deriving DecidableEq, Repr

/-- Candidate intrinsic/divine causes of losing charity excluded in `ST II-II, q. 24, a. 11`. -/
inductive CausaAmissionisExclusa where
  | exParteSpiritusSancti
  | subtractioDivinaSineCulpa
  | exNaturaIpsiusCaritatis
  deriving DecidableEq, Repr

/-- Relation of an act of sin to the divine law (`ST II-II, q. 24, aa. 10, 12`). -/
inductive RelatioAdLegem where
  | praeterLegem
  | contraLegem
  deriving DecidableEq, Repr

/-- Moral species of sin contrasted in `ST II-II, q. 24, aa. 10, 12`. -/
inductive SpeciesPeccati where
  | mortale
  | veniale
  deriving DecidableEq, Repr

/-! ### Complete, Negatively-Guarded *Disputatio* Topology Across All 20 Articles -/

/-- Canonical assignment of dominant *studium* to each degree of charity (`ST II-II, q. 24, a. 9`). -/
def studiumProGradu : GradusCaritatis → StudiumCaritatis
  | .incipientes  => .resisterePeccato
  | .proficientes => .proficereInBono
  | .perfecti     => .inhaerereDeoEtFrui

/-- Injectivity of `studiumProGradu`: distinct degrees possess distinct principal pursuits. -/
theorem studiumProGradu_injective :
    ∀ g1 g2 : GradusCaritatis, g1 ≠ g2 → studiumProGradu g1 ≠ studiumProGradu g2 := by
  intro g1 g2 hne heq
  cases g1 <;> cases g2 <;> simp [studiumProGradu] at heq <;> exact hne rfl

/-- Exact `numObjections` count from `FormalSumma/Structure/SecundaSecundae.lean` across all 20 articles. -/
def canonNumObjections : ArticulusCaritatis → Nat
  | .q24_a11 => 4
  | .q24_a12 => 5
  | _        => 3

/-- Exact `numSedContra` count from `FormalSumma/Structure/SecundaSecundae.lean` (`0` for `q23.a2`, `1` otherwise). -/
def canonNumSedContra : ArticulusCaritatis → Nat
  | .q23_a2 => 0
  | _       => 1

/-- Exact `directRespondeoTargets` indicator across all 20 articles (`true` solely for `q24.a12` `OBJ_3`). -/
def canonDirectRespondeo (a : ArticulusCaritatis) (obj : Nat) : Bool :=
  match a, obj with
  | .q24_a12, 3 => true
  | _, _        => false

/-- Complete, negatively-guarded `Option ModusResponsionis` edge table `(art, res, obj)`
    for all 20 articles of `ST II-II, qq. 23-24`, returning `none` on all out-of-range,
    unmapped, or direct-*respondeo* pairs. -/
def canonDisputatioEdge (a : ArticulusCaritatis) (res obj : Nat) : Option ModusResponsionis :=
  match a with
  | .q23_a1 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q24_a3 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q24_a5 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q24_a10 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q24_a11 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | 4, 4 => some .refutedPremise
      | _, _ => none
  | .q24_a12 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | 3, 4 => some .refutedPremise
      | 4, 5 => some .refutedPremise
      | _, _ => none
  | _ =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none

/-- Dedicated finite-enum non-bijective *Disputatio* ledger for `II-II.q24.a12`:
    `RES_1 -> OBJ_1 (DISTINGUISHED_SECUNDUM_QUID)`,
    `RES_2 -> OBJ_2 (REFUTED_PREMISE)`,
    `DirectResp: OBJ_3`,
    `RES_3 -> OBJ_4 (REFUTED_PREMISE)`,
    `RES_4 -> OBJ_5 (REFUTED_PREMISE)`. -/
def disputatioMapQ24A12 : ObjQ24A12 → Option ResQ24A12 × ModusResponsionis
  | .obj1 => (some .res1, .distinguishedSecundumQuid)
  | .obj2 => (some .res2, .refutedPremise)
  | .obj3 => (none, .directInRespondeo)
  | .obj4 => (some .res3, .refutedPremise)
  | .obj5 => (some .res4, .refutedPremise)

/-- `OBJ_3` in `II-II.q24.a12` has no standalone `ad` reply; it is resolved directly in the *respondeo*. -/
theorem disputatioMapQ24A12_obj3_unmapped :
    ∀ r : ResQ24A12, (disputatioMapQ24A12 .obj3).1 ≠ some r := by
  intro r h
  cases h

/-- Non-bijectivity witness for `disputatioMapQ24A12` (5 objections, 4 indexed replies, `OBJ_3` direct). -/
theorem disputatioMapQ24A12_non_bijective :
    (∃ o : ObjQ24A12, (disputatioMapQ24A12 o).1 = none) ∧
    (∀ r : ResQ24A12, ∃ o : ObjQ24A12, (disputatioMapQ24A12 o).1 = some r) ∧
    (∀ o : ObjQ24A12, o ≠ .obj3 → ∃ r : ResQ24A12, (disputatioMapQ24A12 o).1 = some r) := by
  refine ⟨⟨.obj3, rfl⟩, ?_, ?_⟩
  · intro r; cases r
    · exact ⟨.obj1, rfl⟩
    · exact ⟨.obj2, rfl⟩
    · exact ⟨.obj4, rfl⟩
    · exact ⟨.obj5, rfl⟩
  · intro o ho; cases o
    · exact ⟨.res1, rfl⟩
    · exact ⟨.res2, rfl⟩
    · exact False.elim (ho rfl)
    · exact ⟨.res3, rfl⟩
    · exact ⟨.res4, rfl⟩

/-! ### Semantically Deepened Typed State Record (`100%` Rich Non-`Prop` Fields) -/

/--
Typed state record for `ST II-II, qq. 23-24 (De Caritate)` over carrier `(U : Type)`.
Every field is a rich non-`Prop` typed structure, function, relation, or enum value
(zero bare `: Prop` flags, zero `QualifiedPred α α` conflations, zero unused fields).
-/
structure II_II_Q23_Q24_DeCaritateState (U : Type) where
  /-- Isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0231`..`IP-0242`). -/
  ip : ImplicitPremisesII_II_Q23_Q24_DeCaritate
  /-- Core `Prima Pars` ontology separating `actusPurusDeus` from created `accidensInhaerens`. -/
  ontologia : OntologiaPrima U
  /-- Non-collapsing Thomistic modal order (`necessariumAbsolute`, `exSuppositione`, `conveniens`, `possibile`). -/
  ordoModalis : OrdoModalis

  -- Complete 20-article negatively-guarded Disputatio graph + dedicated q24.a12 ledger
  numObjections   : ArticulusCaritatis → Nat
  numSedContra    : ArticulusCaritatis → Nat
  directRespondeo : ArticulusCaritatis → Nat → Bool
  disputatioEdge  : ArticulusCaritatis → Nat → Nat → Option ModusResponsionis
  q24a12Articulus : ArticulusId
  q24a12Regestum  : RegestumLogicum
  q24a12Ledger    : ObjQ24A12 → Option ResQ24A12 × ModusResponsionis

  -- q23.a1: Charity as analogical friendship
  estCaritas        : U → Prop
  speciesAmoris     : U → SpeciesAmoris
  habetNotamAmoris  : U → NotaAmicitiae → Prop
  estAmicitia       : QualifiedPred U RespectusAmicitiae
  analogiaAmicitiae : AnalogiaEntis

  -- q23.a2: Universal (x, c) created-habit quantification against Peter Lombard
  spiritusSanctus            : U
  habetCaritatem             : U → U → Prop
  estCreatumInAnima          : U → Prop
  inhaeretInAnima            : U → U → Prop
  estHabitus                 : U → Prop
  principiumIntrinsecumActus : U → Prop
  actusEstVoluntarius        : U → U → Prop
  actusEstMeritorius         : U → U → Prop
  motioSpiritusSanctiEffective : U → U → Prop

  -- q23.a3 & q23.a4: Theological & special virtue specification
  estVirtus               : U → Prop
  estHabitusOperativusBonus : U → Prop
  regulaturRegulaSupremaDeo : U → Prop
  genusVirtutis           : U → GenusVirtutis
  genusActusVirtutis      : U → GenusActus
  obiectumProprium        : U → ObiectumVirtutis
  estVirtusSpecialis      : U → Prop

  -- q23.a5: Unity of charity across 5 material objects & formal ratio bonumDivinum
  bonumDivinum               : Ratio
  ratioFormalisAmandi        : ObiectumMaterialeCaritatis → Ratio
  ratioFormalisObiecti       : U → Ratio
  diligitDeumPropterSe       : U → Prop
  diligitProximumPropterDeum : U → Prop
  diligitObiectumPropterSe   : ObiectumMaterialeCaritatis → Prop
  distinctioMaterialis       : DistinctioReEtRatione ObiectumMaterialeCaritatis

  -- q23.a6: Supremacy of charity vs. faith & hope and persistence in patria
  fides                      : U
  spes                       : U
  attingitDeumUtInIpsoSistat : U → Prop
  attigitDeumUtAccipiendo    : U → Prop
  permanetInPatria           : U → Prop
  excellentior               : U → U → Prop

  -- q23.a7: True virtue QualifiedPred linked to agent charity possession & evil-end exclusion
  possidetHabitum                : U → U → Prop
  estVeraVirtus                  : QualifiedPred U RespectusVirtutis
  ordinataAdBonumParticulare     : U → Prop
  ordinataAdFinemMalum           : U → Prop

  -- q23.a8: Charity as extrinsic commanding form, mother, and root of virtues
  ordinatAdFinemUltimum   : U → U → Prop
  formaVirtutum           : QualifiedPred U ModusFormaeVirtutis
  estMaterEtRadixVirtutum : U → Prop
  conservatSpeciemPropriam : U → U → Prop

  -- q24.a1–a3: Will as proper subject, sole divine infusion, and Holy Spirit's measure
  subiectumPotentiae       : U → PotentiaAnimae
  estAppetitusIntellectivusBoniDivini : PotentiaAnimae → Prop
  causaHabitualis          : U → CausaHabitualis
  superatProportionemNaturae : U → Prop
  mensuraInfusionis        : U → MensuraInfusionis
  proportionalisCapacitati : QualifiedPred U RespectusCapacitatis

  -- q24.a4–a5: Pilgrim increase & qualitative intension/radication
  statusSubiecti               : U → StatusViae
  augeturSecundumStatum        : StatusViae → Prop
  appropinquatSpiritualiterDeo : U → Prop
  modusAugmenti                : U → ModusAugmenti
  augeturPerAdditionem         : QualifiedPred U RespectusAugmenti

  -- q24.a6: Fervent/equal vs. remiss acts, immediate increase, disposition & condign merit
  estActusCaritatis          : U → Prop
  estActusFervidusVelAequalis : U → Prop
  estActusRemissus           : U → Prop
  augetActualiterStatim      : U → Prop
  disponitAdAugmentum        : U → Prop
  mereturAugmentumDeCondigno : U → Prop

  -- q24.a7: 3-way PrincipiumTermini negation & syncategorematic modal progression
  habetTerminumAugmenti       : PrincipiumTermini → Prop
  estActuInfinitaInCreatura   : U → Prop
  estGradusFinitusInVia       : U → Prop
  intensior                   : U → U → Prop

  -- q24.a8–a9: Perfection modes & three degrees of charity
  perfectioPossibilis : StatusViae → ModusPerfectionisCaritatis → Prop
  gradusViatoris      : U → Option GradusCaritatis
  studiumGradus       : GradusCaritatis → StudiumCaritatis

  -- q24.a10–a11: Per accidens diminution & wayfarer mutability vs. beatific indefectibility
  minuiturPerCausam       : U → CausalitasModus → Prop
  minuiturQualificata     : QualifiedPred U RespectusDiminutionis
  venialeMinuitHabitualiter : U → Prop
  amittiturExCausaExclusa : CausaAmissionisExclusa → Prop
  videtEssentiamDivinam   : U → Prop
  liberumArbitriumMutabile : U → Prop
  potestAmittiInStatu     : StatusViae → Prop

  -- q24.a12: Mortal vs. venial sin, RelatioAdLegem.contraLegem, & acquired-habit resistance
  estHabitusAcquisitus        : U → Prop
  habitusAcquisitusResistitUni : U → Prop
  relatioPeccatiAdLegem       : SpeciesPeccati → RelatioAdLegem
  contrariumCaritati          : SpeciesPeccati → Prop
  unusActusTollitTotaliter    : SpeciesPeccati → Prop
  requiritPluresActusAdTollendum : SpeciesPeccati → Prop

/-! ### Modular Soundness Predicates & Restrictive `RespondeoBody` -/

/-- Complete, negatively-guarded *Disputatio* graph soundness across ALL 20 articles of `qq. 23-24`,
    plus the dedicated non-bijective `II-II.q24.a12` ledger (`5 OBJ, 1 SC, 4 RES, DirectResp: OBJ_3`). -/
def DisputatioClusterSound {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) : Prop :=
  (∀ a : ArticulusCaritatis, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusCaritatis, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusCaritatis, ∀ o : Nat, M.directRespondeo a o = canonDirectRespondeo a o) ∧
  (∀ a : ArticulusCaritatis, ∀ r o : Nat, M.disputatioEdge a r o = canonDisputatioEdge a r o) ∧
  M.q24a12Articulus = ⟨"II-II.q24.a12"⟩ ∧
  M.q24a12Regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE ∧
  (∀ o : ObjQ24A12, M.q24a12Ledger o = disputatioMapQ24A12 o)

/-- Conjunction of all five isolated Scholastic, Aristotelian, and Patristic bridge premises. -/
def ImplicitPremisesSound {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) : Prop :=
  M.ip.ip_0231_amicitia_analogica_et_habitus_creatus ∧
  M.ip.ip_0232_specificatio_per_obiectum_et_ordo_finium ∧
  M.ip.ip_0233_forma_extrinseca_finis_et_vera_virtus ∧
  M.ip.ip_0241_proportio_voluntatis_infusio_et_status_viae ∧
  M.ip.ip_0242_intensio_qualitativa_infinitum_et_contrarietas

/-- Doctrinal clauses for Question 23 (`aa. 1-8`). -/
def DoctrinaQ23 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) : Prop :=
  -- q23.a1
  ((∀ c, M.estCaritas c →
      M.speciesAmoris c = .amorAmicitiae ∧
      M.habetNotamAmoris c .benevolentia ∧
      M.habetNotamAmoris c .redamatio ∧
      M.habetNotamAmoris c .communicatioBeatitudinis ∧
      ¬ M.habetNotamAmoris c .aequalitasNaturaeUnivoca ∧
      M.estAmicitia.simpliciter c ∧
      M.estAmicitia.secundumQuid .communicatioBeatitudinisDivinae c ∧
      ¬ M.estAmicitia.secundumQuid .conversatioSensibilis c ∧
      ¬ M.estAmicitia.secundumQuid .aequalitasNaturae c) ∧
   M.analogiaAmicitiae = .analogiaAttributionis) ∧
  -- q23.a2
  (M.ontologia.gradus M.spiritusSanctus = .actusPurusDeus ∧
   (∃ x c, M.habetCaritatem x c) ∧
   (∀ c, M.estCaritas c ↔ ∃ x, M.habetCaritatem x c) ∧
   (∀ x c, M.habetCaritatem x c →
      c ≠ M.spiritusSanctus ∧
      M.ontologia.gradus c = .accidensInhaerens ∧
      M.ontologia.inhaerentiaActualis c ∧
      M.estCreatumInAnima c ∧
      M.inhaeretInAnima x c ∧
      M.estHabitus c ∧
      M.principiumIntrinsecumActus c ∧
      M.actusEstVoluntarius x c ∧
      M.actusEstMeritorius x c ∧
      M.motioSpiritusSanctiEffective x c)) ∧
  -- q23.a3
  (∀ c, M.estCaritas c →
      M.estHabitusOperativusBonus c ∧
      M.regulaturRegulaSupremaDeo c ∧
      M.estVirtus c ∧
      M.genusVirtutis c = .theologica ∧
      M.genusActusVirtutis c = .actusHumanus) ∧
  -- q23.a4
  ((∀ c, M.estCaritas c →
      M.obiectumProprium c = .bonumDivinumBeatificum ∧
      M.estVirtusSpecialis c) ∧
   M.genusVirtutis M.fides = .theologica ∧
   M.genusVirtutis M.spes = .theologica ∧
   M.obiectumProprium M.fides = .verumDivinumPrimarium ∧
   M.obiectumProprium M.spes = .arduumDivinumFuturum) ∧
  -- q23.a5
  ((∀ m : ObiectumMaterialeCaritatis, M.ratioFormalisAmandi m = M.bonumDivinum) ∧
   (∀ c, M.estCaritas c →
      M.ratioFormalisObiecti c = M.bonumDivinum ∧
      M.diligitDeumPropterSe c ∧
      M.diligitProximumPropterDeum c) ∧
   (∀ c1 c2, M.estCaritas c1 → M.estCaritas c2 →
      M.ratioFormalisObiecti c1 = M.ratioFormalisObiecti c2) ∧
   M.diligitObiectumPropterSe .deusIpse ∧
   (∀ m : ObiectumMaterialeCaritatis, m ≠ .deusIpse → ¬ M.diligitObiectumPropterSe m) ∧
   (∀ m1 m2 : ObiectumMaterialeCaritatis, M.distinctioMaterialis.idemRe m1 m2) ∧
   (∀ m1 m2 : ObiectumMaterialeCaritatis, m1 ≠ m2 → M.distinctioMaterialis.differensRatione m1 m2)) ∧
  -- q23.a6
  (M.estVirtus M.fides ∧
   M.estVirtus M.spes ∧
   M.fides ≠ M.spes ∧
   ¬ M.estCaritas M.fides ∧
   ¬ M.estCaritas M.spes ∧
   M.attigitDeumUtAccipiendo M.fides ∧
   M.attigitDeumUtAccipiendo M.spes ∧
   ¬ M.permanetInPatria M.fides ∧
   ¬ M.permanetInPatria M.spes ∧
   (∀ c, M.estCaritas c →
      M.attingitDeumUtInIpsoSistat c ∧
      ¬ M.attigitDeumUtAccipiendo c ∧
      M.permanetInPatria c) ∧
   (∀ v, M.estVirtus v → ¬ M.estCaritas v → ¬ M.attingitDeumUtInIpsoSistat v) ∧
   (∀ c v, M.estCaritas c → M.estVirtus v → ¬ M.estCaritas v → M.excellentior c v)) ∧
  -- q23.a7
  ((∀ x c, M.habetCaritatem x c → M.possidetHabitum x c ∧ ¬ M.ordinataAdFinemMalum c) ∧
   (∀ x v, M.possidetHabitum x v → (¬ ∃ c, M.habetCaritatem x c) →
      ¬ M.estVeraVirtus.simpliciter v ∧
      ¬ M.estVeraVirtus.secundumQuid .adFinemUltimumVerum v) ∧
   (∀ x v, M.possidetHabitum x v → (∃ c, M.habetCaritatem x c) → ¬ M.ordinataAdFinemMalum v →
      M.estVeraVirtus.simpliciter v ∧
      M.estVeraVirtus.secundumQuid .adFinemUltimumVerum v) ∧
   (∀ v, M.ordinataAdBonumParticulare v → ¬ M.ordinataAdFinemMalum v →
      M.estVeraVirtus.secundumQuid .adBonumParticulare v) ∧
   (∃ x v, M.possidetHabitum x v ∧ (¬ ∃ c, M.habetCaritatem x c) ∧
      M.ordinataAdBonumParticulare v ∧ ¬ M.ordinataAdFinemMalum v) ∧
   (∀ v, M.ordinataAdFinemMalum v →
      ¬ M.estVeraVirtus.simpliciter v ∧
      ¬ M.estVeraVirtus.secundumQuid .adFinemUltimumVerum v ∧
      ¬ M.estVeraVirtus.secundumQuid .adBonumParticulare v) ∧
   (∃ v, M.ordinataAdFinemMalum v)) ∧
  -- q23.a8
  (∀ c, M.estCaritas c →
      M.formaVirtutum.simpliciter c ∧
      M.formaVirtutum.secundumQuid .formaExtrinsecaImperans c ∧
      ¬ M.formaVirtutum.secundumQuid .formaEssentialisIntrinseca c ∧
      ¬ M.formaVirtutum.secundumQuid .formaExemplaris c ∧
      M.estMaterEtRadixVirtutum c ∧
      (∀ v, M.estVirtus v → M.ordinatAdFinemUltimum c v ∧ M.conservatSpeciemPropriam c v))

/-- Doctrinal clauses for Question 24 (`aa. 1-12`). -/
def DoctrinaQ24 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) : Prop :=
  -- q24.a1
  ((∀ c, M.estCaritas c → M.subiectumPotentiae c = .voluntas) ∧
   M.estAppetitusIntellectivusBoniDivini .voluntas ∧
   (∀ p : PotentiaAnimae, p ≠ .voluntas → ¬ M.estAppetitusIntellectivusBoniDivini p)) ∧
  -- q24.a2
  (∀ c, M.estCaritas c →
      M.superatProportionemNaturae c ∧
      M.causaHabitualis c = .infusioDivina) ∧
  -- q24.a3
  (∀ c, M.estCaritas c →
      M.mensuraInfusionis c = .voluntasSpiritusSancti ∧
      ¬ M.proportionalisCapacitati.simpliciter c ∧
      ¬ M.proportionalisCapacitati.secundumQuid .mensuraCausalisSimpliciter c ∧
      M.proportionalisCapacitati.secundumQuid .dispositioMaterialisPerGratiamPraeparata c) ∧
  -- q24.a4
  ((∃ x c, M.habetCaritatem x c ∧ M.statusSubiecti x = .inVia ∧ M.appropinquatSpiritualiterDeo x) ∧
   (∃ b cb, M.habetCaritatem b cb ∧ M.statusSubiecti b = .comprehensorBeatus) ∧
   M.ordoModalis.possibile (M.augeturSecundumStatum .inVia) ∧
   ¬ M.ordoModalis.necessariumAbsolute (M.augeturSecundumStatum .inVia) ∧
   ¬ M.ordoModalis.possibile (M.augeturSecundumStatum .comprehensorBeatus)) ∧
  -- q24.a5
  (∀ c, M.estCaritas c →
      M.modusAugmenti c = .intensioRadicationis ∧
      ¬ M.augeturPerAdditionem.simpliciter c ∧
      ¬ M.augeturPerAdditionem.secundumQuid .additioPropriaPartium c ∧
      M.augeturPerAdditionem.secundumQuid .secundumIntensionemEtRadicationem c) ∧
  -- q24.a6
  ((∃ a, M.estActusCaritatis a ∧ M.estActusFervidusVelAequalis a) ∧
   (∃ a, M.estActusCaritatis a ∧ M.estActusRemissus a) ∧
   (∀ a, M.estActusCaritatis a → (M.estActusFervidusVelAequalis a ↔ ¬ M.estActusRemissus a)) ∧
   (∀ a, M.estActusCaritatis a → M.disponitAdAugmentum a ∧ M.mereturAugmentumDeCondigno a) ∧
   (∀ a, M.estActusCaritatis a → M.estActusFervidusVelAequalis a → M.augetActualiterStatim a) ∧
   (∀ a, M.estActusCaritatis a → M.estActusRemissus a → ¬ M.augetActualiterStatim a)) ∧
  -- q24.a7
  ((∀ t : PrincipiumTermini, ¬ M.habetTerminumAugmenti t) ∧
   (∀ c, M.estCaritas c → ¬ M.estActuInfinitaInCreatura c) ∧
   (∃ g, M.estGradusFinitusInVia g) ∧
   (∀ g, ¬ M.intensior g g) ∧
   (∀ g1 g2 g3, M.intensior g1 g2 → M.intensior g2 g3 → M.intensior g1 g3) ∧
   (∀ x c g, M.habetCaritatem x c → M.statusSubiecti x = .inVia → M.estGradusFinitusInVia g →
      M.ordoModalis.possibile (∃ g', M.estGradusFinitusInVia g' ∧ M.intensior g' g))) ∧
  -- q24.a8
  ((∀ st : StatusViae, ¬ M.perfectioPossibilis st .quantumDiligibilis) ∧
   ¬ M.perfectioPossibilis .inVia .semperActuInDeum ∧
   M.perfectioPossibilis .inVia .exclusioContrarii ∧
   M.perfectioPossibilis .inVia .exclusioImpedimenti ∧
   M.perfectioPossibilis .comprehensorBeatus .semperActuInDeum) ∧
  -- q24.a9
  (M.ordoModalis.conveniens (∀ g : GradusCaritatis, M.studiumGradus g = studiumProGradu g) ∧
   ¬ M.ordoModalis.necessariumAbsolute (∀ g : GradusCaritatis, M.studiumGradus g = studiumProGradu g) ∧
   (∀ g : GradusCaritatis, M.studiumGradus g = studiumProGradu g) ∧
   (∀ x c, M.habetCaritatem x c → M.statusSubiecti x = .inVia → ∃ g, M.gradusViatoris x = some g)) ∧
  -- q24.a10
  ((∀ c, M.estCaritas c →
      ¬ M.minuiturPerCausam c .perSe ∧
      M.minuiturPerCausam c .perAccidens ∧
      ¬ M.minuiturQualificata.simpliciter c ∧
      ¬ M.minuiturQualificata.secundumQuid .diminutioDirectaHabitus c ∧
      M.minuiturQualificata.secundumQuid .dispositivePerVenialeVelCessationem c ∧
      ¬ M.venialeMinuitHabitualiter c) ∧
   M.relatioPeccatiAdLegem .veniale = .praeterLegem) ∧
  -- q24.a11
  ((∀ k : CausaAmissionisExclusa, ¬ M.amittiturExCausaExclusa k) ∧
   (∀ x, M.statusSubiecti x = .comprehensorBeatus →
      M.videtEssentiamDivinam x ∧ ¬ M.liberumArbitriumMutabile x) ∧
   (∀ x, M.statusSubiecti x = .inVia →
      ¬ M.videtEssentiamDivinam x ∧ M.liberumArbitriumMutabile x) ∧
   M.ordoModalis.possibile (M.potestAmittiInStatu .inVia) ∧
   ¬ M.ordoModalis.possibile (M.potestAmittiInStatu .comprehensorBeatus)) ∧
  -- q24.a12
  (M.relatioPeccatiAdLegem .mortale = .contraLegem ∧
   M.contrariumCaritati .mortale ∧
   ¬ M.contrariumCaritati .veniale ∧
   M.unusActusTollitTotaliter .mortale ∧
   ¬ M.unusActusTollitTotaliter .veniale ∧
   ¬ M.requiritPluresActusAdTollendum .mortale ∧
   ¬ M.requiritPluresActusAdTollendum .veniale ∧
   (∃ h, M.estHabitusAcquisitus h) ∧
   (∀ h, M.estHabitusAcquisitus h → M.habitusAcquisitusResistitUni h))

/-- Restrictive `RespondeoBody` conjoining all five bridge premises, complete negatively-guarded
    20-article *Disputatio* graph soundness, and all 20 doctrinal articles of `ST II-II, qq. 23-24`. -/
def RespondeoBody {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) : Prop :=
  ImplicitPremisesSound M ∧
  DisputatioClusterSound M ∧
  DoctrinaQ23 M ∧
  DoctrinaQ24 M

/-! ### Adjudicated Theorems for All 20 Articles (`ST II-II, qq. 23-24`) -/

/--
@provenance st_id="II-II.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorAmicitiae", "Benevolentia", "Redamatio", "Communicatio", "Beatitudo", "AnalogiaEntis"]
@english_summary "Charity is a true analogical friendship of man for God (amor amicitiae), constituted by benevolence, mutual return of love, and communication of divine beatitude rather than univocal equality of nature or sensible conversation, with negatively-guarded Disputatio edges (3 OBJ, 1 SC, RES_1 distinguished secundum quid)."
-/
theorem thm_II_II_q23_a1 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    (∀ c, M.estCaritas c →
      M.speciesAmoris c = .amorAmicitiae ∧
      M.speciesAmoris c ≠ .amorConcupiscentiae ∧
      M.habetNotamAmoris c .benevolentia ∧
      M.habetNotamAmoris c .redamatio ∧
      M.habetNotamAmoris c .communicatioBeatitudinis ∧
      ¬ M.habetNotamAmoris c .aequalitasNaturaeUnivoca ∧
      M.estAmicitia.simpliciter c ∧
      M.estAmicitia.secundumQuid .communicatioBeatitudinisDivinae c ∧
      ¬ M.estAmicitia.secundumQuid .conversatioSensibilis c ∧
      ¬ M.estAmicitia.secundumQuid .aequalitasNaturae c) ∧
    M.analogiaAmicitiae ≠ .univocum ∧
    M.numObjections .q23_a1 = 3 ∧
    M.numSedContra .q23_a1 = 1 ∧
    M.disputatioEdge .q23_a1 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q23_a1 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q23_a1 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q23_a1 1 2 = none ∧
    M.disputatioEdge .q23_a1 4 1 = none ∧
    M.directRespondeo .q23_a1 1 = false := by
  have hIP := M.ip.bridge_ip_0231_analogia_et_inhaerentia hB.1.1
  rcases hB.2.1 with ⟨hNObj, hNSC, hDir, hEdge, _⟩
  rcases hB.2.2.1.1 with ⟨hCar, hAnal⟩
  refine ⟨?_, ?_, hNObj .q23_a1, hNSC .q23_a1, hEdge .q23_a1 1 1, hEdge .q23_a1 2 2,
    hEdge .q23_a1 3 3, hEdge .q23_a1 1 2, hEdge .q23_a1 4 1, hDir .q23_a1 1⟩
  · intro c hc
    rcases hCar c hc with ⟨hSp, hBen, hRed, hComm, hNUniv, hSimp, hSec, hNSens, hNAeq⟩
    refine ⟨hSp, ?_, hBen, hRed, hComm, hNUniv, hSimp, hSec, hNSens, hNAeq⟩
    rw [hSp]; decide
  · rw [hAnal]; exact hIP.1

/--
@provenance st_id="II-II.q23.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AliquidCreatum", "HabitusInhaerens", "SpiritusSanctus", "ActusPurus", "AccidensInhaerens", "Meritum"]
@english_summary "Universally for any subject x and habit c, charity is a created accidental habit actually inhering in the soul—distinct from the uncreated Holy Spirit (ActusPurus)—serving as intrinsic principle of voluntary and meritorious acts, with negatively-guarded 0-SC Disputatio topology."
-/
theorem thm_II_II_q23_a2 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    M.ontologia.gradus M.spiritusSanctus = .actusPurusDeus ∧
    (∃ x c, M.habetCaritatem x c) ∧
    (∀ x c, M.habetCaritatem x c →
      c ≠ M.spiritusSanctus ∧
      M.ontologia.gradus c = .accidensInhaerens ∧
      M.ontologia.gradus c ≠ M.ontologia.gradus M.spiritusSanctus ∧
      M.ontologia.aptitudoAdSubiectum c ∧
      M.ontologia.inhaerentiaActualis c ∧
      M.estCreatumInAnima c ∧
      M.inhaeretInAnima x c ∧
      M.estHabitus c ∧
      M.principiumIntrinsecumActus c ∧
      M.actusEstVoluntarius x c ∧
      M.actusEstMeritorius x c ∧
      M.motioSpiritusSanctiEffective x c) ∧
    M.numObjections .q23_a2 = 3 ∧
    M.numSedContra .q23_a2 = 0 ∧
    M.disputatioEdge .q23_a2 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q23_a2 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q23_a2 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q23_a2 1 3 = none ∧
    M.directRespondeo .q23_a2 2 = false := by
  have hIP := M.ip.bridge_ip_0231_analogia_et_inhaerentia hB.1.1
  rcases hB.2.1 with ⟨hNObj, hNSC, hDir, hEdge, _⟩
  rcases hB.2.2.1.2.1 with ⟨hSpG, hEx, _, hUniv⟩
  refine ⟨hSpG, hEx, ?_, hNObj .q23_a2, hNSC .q23_a2, hEdge .q23_a2 1 1,
    hEdge .q23_a2 2 2, hEdge .q23_a2 3 3, hEdge .q23_a2 1 3, hDir .q23_a2 2⟩
  intro x c hxc
  rcases hUniv x c hxc with ⟨hNe, hGr, hInh, hCr, hInAn, hHab, hPrin, hVol, hMer, hMot⟩
  have hOnt := hIP.2.2 M.ontologia c hGr
  refine ⟨hNe, hGr, ?_, hOnt.1, hInh, hCr, hInAn, hHab, hPrin, hVol, hMer, hMot⟩
  rw [hGr, hSpG]; exact Ne.symm hIP.2.1

/--
@provenance st_id="II-II.q23.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Virtus", "VirtusTheologica", "RegulaEtMensura", "HabitusOperativusBonus", "ActusHumanus"]
@english_summary "Charity is a good operative habit regulated by the supreme divine rule and attaining God Himself; hence it is a theological virtue eliciting deliberate human acts (actus humanus, distinct from actus hominis), with negatively-guarded Disputatio edges."
-/
theorem thm_II_II_q23_a3 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    (∀ c, M.estCaritas c →
      M.estHabitusOperativusBonus c ∧
      M.regulaturRegulaSupremaDeo c ∧
      M.estVirtus c ∧
      M.genusVirtutis c = .theologica ∧
      M.genusVirtutis c ≠ .moralis ∧
      M.genusVirtutis c ≠ .intellectualis ∧
      M.genusActusVirtutis c ≠ .actusHominis) ∧
    M.numObjections .q23_a3 = 3 ∧
    M.numSedContra .q23_a3 = 1 ∧
    M.disputatioEdge .q23_a3 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q23_a3 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q23_a3 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q23_a3 2 3 = none := by
  have hIP := M.ip.bridge_ip_0232_actus_et_ratio_obiecti hB.1.2.1
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  have hA3 := hB.2.2.1.2.2.1
  refine ⟨?_, hNObj .q23_a3, hNSC .q23_a3, hEdge .q23_a3 1 1, hEdge .q23_a3 2 2,
    hEdge .q23_a3 3 3, hEdge .q23_a3 2 3⟩
  intro c hc
  rcases hA3 c hc with ⟨hOp, hReg, hVirt, hGen, hAct⟩
  refine ⟨hOp, hReg, hVirt, hGen, ?_, ?_, ?_⟩
  · rw [hGen]; decide
  · rw [hGen]; decide
  · rw [hAct]; exact hIP.1

/--
@provenance st_id="II-II.q23.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "VirtusSpecialis", "ObiectumProprium", "BonumDivinum", "Fides", "Spes"]
@english_summary "Because habits are specified by their proper objects and divine beatific goodness has a distinct formal ratio from primary unseen truth and future arduous good, charity is a special theological virtue distinct from faith and hope."
-/
theorem thm_II_II_q23_a4 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    (∀ c, M.estCaritas c →
      M.obiectumProprium c = .bonumDivinumBeatificum ∧
      M.obiectumProprium c ≠ M.obiectumProprium M.fides ∧
      M.obiectumProprium c ≠ M.obiectumProprium M.spes ∧
      M.estVirtusSpecialis c) ∧
    M.genusVirtutis M.fides = .theologica ∧
    M.genusVirtutis M.spes = .theologica ∧
    M.numObjections .q23_a4 = 3 ∧
    M.numSedContra .q23_a4 = 1 ∧
    M.disputatioEdge .q23_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q23_a4 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q23_a4 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q23_a4 1 2 = none := by
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  rcases hB.2.2.1.2.2.2.1 with ⟨hCar, hGF, hGS, hObF, hObS⟩
  refine ⟨?_, hGF, hGS, hNObj .q23_a4, hNSC .q23_a4, hEdge .q23_a4 1 1,
    hEdge .q23_a4 2 2, hEdge .q23_a4 3 3, hEdge .q23_a4 1 2⟩
  intro c hc
  rcases hCar c hc with ⟨hObC, hSpec⟩
  refine ⟨hObC, ?_, ?_, hSpec⟩
  · rw [hObC, hObF]; decide
  · rw [hObC, hObS]; decide

/--
@provenance st_id="II-II.q23.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "VirtusUna", "DilectioDei", "DilectioProximi", "BonumDivinum", "IdemRe", "DifferensRatione"]
@english_summary "Charity is one single virtue: all five material objects (God, neighbor, self, enemy, own body) are anchored to the single formal ratio bonumDivinum with cross-instance formal-ratio equality, while God is loved propter se and neighbor propter Deum."
-/
theorem thm_II_II_q23_a5 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    (∀ m : ObiectumMaterialeCaritatis, M.ratioFormalisAmandi m = M.bonumDivinum) ∧
    (∀ c, M.estCaritas c → M.diligitDeumPropterSe c ∧ M.diligitProximumPropterDeum c) ∧
    (∀ c1 c2, M.estCaritas c1 → M.estCaritas c2 →
      M.ratioFormalisObiecti c1 = M.ratioFormalisObiecti c2) ∧
    M.diligitObiectumPropterSe .deusIpse ∧
    ¬ M.diligitObiectumPropterSe .proximus ∧
    ¬ M.diligitObiectumPropterSe .inimicus ∧
    (M.distinctioMaterialis.idemRe .deusIpse .proximus ∧
     M.distinctioMaterialis.differensRatione .deusIpse .proximus) ∧
    M.numObjections .q23_a5 = 3 ∧
    M.numSedContra .q23_a5 = 1 ∧
    M.disputatioEdge .q23_a5 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q23_a5 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q23_a5 3 1 = none := by
  have hIP := M.ip.bridge_ip_0232_actus_et_ratio_obiecti hB.1.2.1
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  rcases hB.2.2.1.2.2.2.2.1 with ⟨hAm, hCar, hCross, hPropSe, hNPropSe, hId, hDiff⟩
  have hBridge := hIP.2 M.distinctioMaterialis .deusIpse .proximus
    (hId .deusIpse .proximus) (hDiff .deusIpse .proximus (by decide))
  refine ⟨hAm, fun c hc => ⟨(hCar c hc).2.1, (hCar c hc).2.2⟩, hCross, hPropSe,
    hNPropSe .proximus (by decide), hNPropSe .inimicus (by decide), hBridge,
    hNObj .q23_a5, hNSC .q23_a5, hEdge .q23_a5 1 1, hEdge .q23_a5 3 3, hEdge .q23_a5 3 1⟩

/--
@provenance st_id="II-II.q23.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "ExcellentissimaVirtutum", "VirtusTheologica", "Fides", "Spes", "InIpsoSistat"]
@english_summary "Charity excels all non-charity virtues universally, attaining God to rest in Him (attingitDeumUtInIpsoSistat) and enduring in patria, whereas faith and hope attain God as receiving from Him (attigitDeumUtAccipiendo) and cease in patria."
-/
theorem thm_II_II_q23_a6 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    M.attigitDeumUtAccipiendo M.fides ∧
    M.attigitDeumUtAccipiendo M.spes ∧
    ¬ M.permanetInPatria M.fides ∧
    ¬ M.permanetInPatria M.spes ∧
    (∀ c, M.estCaritas c →
      M.attingitDeumUtInIpsoSistat c ∧
      ¬ M.attigitDeumUtAccipiendo c ∧
      M.permanetInPatria c ∧
      M.excellentior c M.fides ∧
      M.excellentior c M.spes) ∧
    (∀ c v, M.estCaritas c → M.estVirtus v → ¬ M.estCaritas v → M.excellentior c v) ∧
    M.numObjections .q23_a6 = 3 ∧
    M.numSedContra .q23_a6 = 1 ∧
    M.disputatioEdge .q23_a6 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q23_a6 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q23_a6 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q23_a6 2 1 = none := by
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  rcases hB.2.2.1.2.2.2.2.2.1 with
    ⟨hVF, hVS, _, hNCF, hNCS, hAccF, hAccS, hNPF, hNPS, hCar, _, hExc⟩
  refine ⟨hAccF, hAccS, hNPF, hNPS, ?_, hExc, hNObj .q23_a6, hNSC .q23_a6,
    hEdge .q23_a6 1 1, hEdge .q23_a6 2 2, hEdge .q23_a6 3 3, hEdge .q23_a6 2 1⟩
  intro c hc
  rcases hCar c hc with ⟨hSist, hNAcc, hPerm⟩
  exact ⟨hSist, hNAcc, hPerm, hExc c M.fides hc hVF hNCF, hExc c M.spes hc hVS hNCS⟩

/--
@provenance st_id="II-II.q23.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VeraVirtus", "Simpliciter", "SecundumQuid", "VirtusImperfecta", "BonumParticulare", "FinisUltimus"]
@english_summary "Without charity an agent's habit is neither true virtue simpliciter nor secundumQuid adFinemUltimumVerum; imperfect true virtue secundumQuid adBonumParticulare holds when not ordered to an evil end, while ordering to an evil end excludes all true virtue."
-/
theorem thm_II_II_q23_a7 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    (∀ x v, M.possidetHabitum x v → (¬ ∃ c, M.habetCaritatem x c) →
      ¬ M.estVeraVirtus.simpliciter v ∧
      ¬ M.estVeraVirtus.secundumQuid .adFinemUltimumVerum v) ∧
    (∃ x v, M.possidetHabitum x v ∧ (¬ ∃ c, M.habetCaritatem x c) ∧
      ¬ M.estVeraVirtus.simpliciter v ∧
      M.estVeraVirtus.secundumQuid .adBonumParticulare v) ∧
    (∀ v, M.ordinataAdFinemMalum v →
      ¬ M.estVeraVirtus.simpliciter v ∧
      ¬ M.estVeraVirtus.secundumQuid .adFinemUltimumVerum v ∧
      ¬ M.estVeraVirtus.secundumQuid .adBonumParticulare v) ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    M.numObjections .q23_a7 = 3 ∧
    M.numSedContra .q23_a7 = 1 ∧
    M.disputatioEdge .q23_a7 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q23_a7 1 2 = none := by
  have hIP := M.ip.bridge_ip_0233_distinguo_virtutis hB.1.2.2.1
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  rcases hB.2.2.1.2.2.2.2.2.2.1 with ⟨_, hNoCar, _, hPart, ⟨x, v, hPoss, hLack, hBon, hNMal⟩, hMal, _⟩
  have hNSimp := (hNoCar x v hPoss hLack).1
  have hSec := hPart v hBon hNMal
  have hDist := hIP.2 M.estVeraVirtus v .adBonumParticulare hNSimp hSec
  exact ⟨hNoCar, ⟨x, v, hPoss, hLack, hDist.1, hDist.2⟩, hMal, hIP.1,
    hNObj .q23_a7, hNSC .q23_a7, hEdge .q23_a7 1 1, hEdge .q23_a7 1 2⟩

/--
@provenance st_id="II-II.q23.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "FormaVirtutum", "FormaExtrinsecaImperans", "Finis", "MaterVirtutum", "RadixVirtutum"]
@english_summary "Charity is the form, mother, and root of all virtues as extrinsic commanding final form ordering virtuous acts to the ultimate end—neither intrinsic essential form nor exemplary form—while preserving each virtue's proper species."
-/
theorem thm_II_II_q23_a8 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    (∀ c, M.estCaritas c →
      M.formaVirtutum.simpliciter c ∧
      M.formaVirtutum.secundumQuid .formaExtrinsecaImperans c ∧
      ¬ M.formaVirtutum.secundumQuid .formaEssentialisIntrinseca c ∧
      ¬ M.formaVirtutum.secundumQuid .formaExemplaris c ∧
      M.estMaterEtRadixVirtutum c ∧
      (∀ v, M.estVirtus v → M.ordinatAdFinemUltimum c v ∧ M.conservatSpeciemPropriam c v)) ∧
    M.numObjections .q23_a8 = 3 ∧
    M.numSedContra .q23_a8 = 1 ∧
    M.disputatioEdge .q23_a8 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q23_a8 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q23_a8 3 2 = none := by
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  exact ⟨hB.2.2.1.2.2.2.2.2.2.2, hNObj .q23_a8, hNSC .q23_a8,
    hEdge .q23_a8 1 1, hEdge .q23_a8 3 3, hEdge .q23_a8 3 2⟩

/--
@provenance st_id="II-II.q24.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Voluntas", "Subiectum", "AppetitusIntellectivus", "BonumDivinum"]
@english_summary "The will alone (the intellective appetite for the intelligible divine good) is the proper subject of charity; intellect and sensitive appetites are excluded, with negatively-guarded Disputatio edges."
-/
theorem thm_II_II_q24_a1 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    (∀ c, M.estCaritas c →
      M.subiectumPotentiae c = .voluntas ∧
      M.subiectumPotentiae c ≠ .intellectus ∧
      M.subiectumPotentiae c ≠ .appetitusSensitivusConcupiscibilis ∧
      M.subiectumPotentiae c ≠ .appetitusSensitivusIrascibilis) ∧
    M.estAppetitusIntellectivusBoniDivini .voluntas ∧
    ¬ M.estAppetitusIntellectivusBoniDivini .intellectus ∧
    M.numObjections .q24_a1 = 3 ∧
    M.numSedContra .q24_a1 = 1 ∧
    M.disputatioEdge .q24_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q24_a1 1 2 = none := by
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  rcases hB.2.2.2.1 with ⟨hSub, hVol, hExcl⟩
  refine ⟨?_, hVol, hExcl .intellectus (by decide), hNObj .q24_a1, hNSC .q24_a1,
    hEdge .q24_a1 1 1, hEdge .q24_a1 1 2⟩
  intro c hc
  have hs := hSub c hc
  refine ⟨hs, ?_, ?_, ?_⟩ <;> rw [hs] <;> decide

/--
@provenance st_id="II-II.q24.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Infusio", "DonumGratuitum", "Supernaturalis", "SpiritusSanctus"]
@english_summary "Because charity exceeds the proportion of created nature, it is caused neither by natural principles nor by acquisition through repeated human acts, but solely by divine infusion."
-/
theorem thm_II_II_q24_a2 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    (∀ c, M.estCaritas c →
      M.superatProportionemNaturae c ∧
      M.causaHabitualis c = .infusioDivina ∧
      M.causaHabitualis c ≠ .acquisitioPerActus ∧
      M.causaHabitualis c ≠ .principiumNaturale) ∧
    M.numObjections .q24_a2 = 3 ∧
    M.numSedContra .q24_a2 = 1 ∧
    M.disputatioEdge .q24_a2 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q24_a2 2 3 = none := by
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  have hA2 := hB.2.2.2.2.1
  refine ⟨?_, hNObj .q24_a2, hNSC .q24_a2, hEdge .q24_a2 1 1, hEdge .q24_a2 2 3⟩
  intro c hc
  rcases hA2 c hc with ⟨hSup, hCau⟩
  refine ⟨hSup, hCau, ?_, ?_⟩ <;> rw [hCau] <;> decide

/--
@provenance st_id="II-II.q24.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "MensuraInfusionis", "CapacitasNaturalis", "VoluntasSpiritusSancti", "Dispositio"]
@english_summary "Infused charity is measured by the free will of the Holy Spirit rather than natural capacity simpliciter; only secundum quid does grace-prepared disposition accompany infusion (RES_3 -> OBJ_3 distinguished secundum quid)."
-/
theorem thm_II_II_q24_a3 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    (∀ c, M.estCaritas c →
      M.mensuraInfusionis c = .voluntasSpiritusSancti ∧
      M.mensuraInfusionis c ≠ .capacitasNaturalis ∧
      ¬ M.proportionalisCapacitati.simpliciter c ∧
      ¬ M.proportionalisCapacitati.secundumQuid .mensuraCausalisSimpliciter c ∧
      M.proportionalisCapacitati.secundumQuid .dispositioMaterialisPerGratiamPraeparata c) ∧
    M.numObjections .q24_a3 = 3 ∧
    M.numSedContra .q24_a3 = 1 ∧
    M.disputatioEdge .q24_a3 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q24_a3 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q24_a3 3 1 = none := by
  have hIP := M.ip.bridge_ip_0233_distinguo_virtutis hB.1.2.2.1
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  have hA3 := hB.2.2.2.2.2.1
  refine ⟨?_, hNObj .q24_a3, hNSC .q24_a3, hEdge .q24_a3 3 3,
    hEdge .q24_a3 1 1, hEdge .q24_a3 3 1⟩
  intro c hc
  rcases hA3 c hc with ⟨hMen, hNSimp, hNCaus, hDisp⟩
  have hDist := hIP.2 M.proportionalisCapacitati c .dispositioMaterialisPerGratiamPraeparata hNSimp hDisp
  refine ⟨hMen, ?_, hDist.1, hNCaus, hDist.2⟩
  rw [hMen]; decide

/--
@provenance st_id="II-II.q24.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Augmentum", "StatusViae", "ComprehensorBeatus", "AppropinquatioSpiritualis", "OrdoModalis"]
@english_summary "A wayfarer's charity in this life can increase by spiritual approach to God (possibile, not necessariumAbsolute), whereas the consummated charity of the blessed in patria cannot increase."
-/
theorem thm_II_II_q24_a4 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (∃ x c, M.habetCaritatem x c ∧ M.statusSubiecti x = .inVia ∧ M.appropinquatSpiritualiterDeo x) ∧
    M.ordoModalis.possibile (M.augeturSecundumStatum .inVia) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.augeturSecundumStatum .inVia) ∧
    ¬ M.ordoModalis.possibile (M.augeturSecundumStatum .comprehensorBeatus) ∧
    M.numObjections .q24_a4 = 3 ∧
    M.numSedContra .q24_a4 = 1 ∧
    M.disputatioEdge .q24_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q24_a4 1 3 = none := by
  have hIP := M.ip.bridge_ip_0241_status_et_modalitas hB.1.2.2.2.1
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  rcases hB.2.2.2.2.2.2.1 with ⟨hVia, _, hPoss, hNNec, hNPat⟩
  exact ⟨hIP.1, hVia, hPoss, hNNec, hNPat, hNObj .q24_a4, hNSC .q24_a4,
    hEdge .q24_a4 1 1, hEdge .q24_a4 1 3⟩

/--
@provenance st_id="II-II.q24.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Augmentum", "Additio", "Intensio", "RadicatioInSubiecto"]
@english_summary "Charity does not increase simpliciter by extensive part-to-part addition, but by qualitative intension and deeper radication in the subject—called addition only secundum quid (RES_1 -> OBJ_1 distinguished secundum quid)."
-/
theorem thm_II_II_q24_a5 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    (∀ c, M.estCaritas c →
      M.modusAugmenti c = .intensioRadicationis ∧
      M.modusAugmenti c ≠ .additioExtensivaPartium ∧
      ¬ M.augeturPerAdditionem.simpliciter c ∧
      ¬ M.augeturPerAdditionem.secundumQuid .additioPropriaPartium c ∧
      M.augeturPerAdditionem.secundumQuid .secundumIntensionemEtRadicationem c) ∧
    M.numObjections .q24_a5 = 3 ∧
    M.numSedContra .q24_a5 = 1 ∧
    M.disputatioEdge .q24_a5 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q24_a5 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q24_a5 1 2 = none := by
  have hIP := M.ip.bridge_ip_0233_distinguo_virtutis hB.1.2.2.1
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  have hA5 := hB.2.2.2.2.2.2.2.1
  refine ⟨?_, hNObj .q24_a5, hNSC .q24_a5, hEdge .q24_a5 1 1,
    hEdge .q24_a5 2 2, hEdge .q24_a5 1 2⟩
  intro c hc
  rcases hA5 c hc with ⟨hMod, hNSimp, hNPart, hInt⟩
  have hDist := hIP.2 M.augeturPerAdditionem c .secundumIntensionemEtRadicationem hNSimp hInt
  refine ⟨hMod, ?_, hDist.1, hNPart, hDist.2⟩
  rw [hMod]; decide

/--
@provenance st_id="II-II.q24.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "ActusCaritatis", "DispositioAdAugmentum", "MeritumDeCondigno", "ActusRemissus", "Fervor"]
@english_summary "Every act of charity disposes toward increase and merits increase de condigno; mutually exclusive fervent/equal acts cause immediate actual increase (augetActualiterStatim), whereas remiss acts do not immediately cause actual increase."
-/
theorem thm_II_II_q24_a6 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    (∃ a, M.estActusCaritatis a ∧ M.estActusFervidusVelAequalis a ∧ M.augetActualiterStatim a) ∧
    (∃ a, M.estActusCaritatis a ∧ M.estActusRemissus a ∧ ¬ M.augetActualiterStatim a) ∧
    (∀ a, M.estActusCaritatis a → (M.estActusFervidusVelAequalis a ↔ ¬ M.estActusRemissus a)) ∧
    (∀ a, M.estActusCaritatis a → M.disponitAdAugmentum a ∧ M.mereturAugmentumDeCondigno a) ∧
    M.numObjections .q24_a6 = 3 ∧
    M.numSedContra .q24_a6 = 1 ∧
    M.disputatioEdge .q24_a6 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q24_a6 2 3 = none := by
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  rcases hB.2.2.2.2.2.2.2.2.1 with ⟨⟨af, hAf, hFerv⟩, ⟨ar, hAr, hRem⟩, hExcl, hUniv, hFImp, hRImp⟩
  exact ⟨⟨af, hAf, hFerv, hFImp af hAf hFerv⟩,
    ⟨ar, hAr, hRem, hRImp ar hAr hRem⟩,
    hExcl, hUniv, hNObj .q24_a6, hNSC .q24_a6, hEdge .q24_a6 1 1, hEdge .q24_a6 2 3⟩

/--
@provenance st_id="II-II.q24.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AugmentumInInfinitum", "ExParteFormae", "ExParteAgentis", "ExParteSubiecti", "ActusPurus"]
@english_summary "In this life charity has no upper terminus from form, infinite divine agent, or subject (PrincipiumTermini): while never actually infinite in a creature, for any finite wayfarer degree g it is modally possible for a strictly more intense finite degree g' to exist."
-/
theorem thm_II_II_q24_a7 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    ¬ M.habetTerminumAugmenti .exParteFormae ∧
    ¬ M.habetTerminumAugmenti .exParteAgentis ∧
    ¬ M.habetTerminumAugmenti .exParteSubiecti ∧
    (∀ c, M.estCaritas c → ¬ M.estActuInfinitaInCreatura c) ∧
    (∀ x c g, M.habetCaritatem x c → M.statusSubiecti x = .inVia → M.estGradusFinitusInVia g →
      M.ordoModalis.possibile (∃ g', M.estGradusFinitusInVia g' ∧ M.intensior g' g)) ∧
    M.ontologia.esseIdemCumEssentia M.spiritusSanctus ∧
    ¬ M.ontologia.habetPotentiamPass M.spiritusSanctus ∧
    M.numObjections .q24_a7 = 3 ∧
    M.numSedContra .q24_a7 = 1 ∧
    M.disputatioEdge .q24_a7 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q24_a7 1 2 = none := by
  have hIP := M.ip.bridge_ip_0242_causalitas_et_infinitum hB.1.2.2.2.2
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  have hSpG := hB.2.2.1.2.1.1
  have hPure := hIP.2.2 M.ontologia M.spiritusSanctus hSpG
  rcases hB.2.2.2.2.2.2.2.2.2.1 with ⟨hNTerm, hNInf, _, _, _, hProg⟩
  exact ⟨hNTerm .exParteFormae, hNTerm .exParteAgentis, hNTerm .exParteSubiecti,
    hNInf, hProg, hPure.1, hPure.2.1, hNObj .q24_a7, hNSC .q24_a7,
    hEdge .q24_a7 1 1, hEdge .q24_a7 1 2⟩

/--
@provenance st_id="II-II.q24.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Perfectio", "StatusViae", "ComprehensorBeatus", "ExclusioContrarii", "ExclusioImpedimenti"]
@english_summary "No creature can love God as infinitely as He is lovable, and perpetual actual thought of God belongs to patria alone; wayfarer perfection consists in excluding mortal sin and hindrances to loving God."
-/
theorem thm_II_II_q24_a8 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    ¬ M.perfectioPossibilis .inVia .quantumDiligibilis ∧
    ¬ M.perfectioPossibilis .comprehensorBeatus .quantumDiligibilis ∧
    ¬ M.perfectioPossibilis .inVia .semperActuInDeum ∧
    M.perfectioPossibilis .inVia .exclusioContrarii ∧
    M.perfectioPossibilis .inVia .exclusioImpedimenti ∧
    M.perfectioPossibilis .comprehensorBeatus .semperActuInDeum ∧
    M.numObjections .q24_a8 = 3 ∧
    M.numSedContra .q24_a8 = 1 ∧
    M.disputatioEdge .q24_a8 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q24_a8 3 1 = none := by
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  rcases hB.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNQ, hNSemp, hExC, hExI, hPat⟩
  exact ⟨hNQ .inVia, hNQ .comprehensorBeatus, hNSemp, hExC, hExI, hPat,
    hNObj .q24_a8, hNSC .q24_a8, hEdge .q24_a8 1 1, hEdge .q24_a8 3 1⟩

/--
@provenance st_id="II-II.q24.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Incipientes", "Proficientes", "Perfecti", "Studium", "Conveniens"]
@english_summary "Wayfarer charity is fittingly (conveniens, not necessariumAbsolute) divided into three degrees—beginners, proficient, and perfect—injectively distinguished by principal spiritual pursuit."
-/
theorem thm_II_II_q24_a9 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens (∀ g : GradusCaritatis, M.studiumGradus g = studiumProGradu g) ∧
    M.ordoModalis.possibile (∀ g : GradusCaritatis, M.studiumGradus g = studiumProGradu g) ∧
    ¬ M.ordoModalis.necessariumAbsolute (∀ g : GradusCaritatis, M.studiumGradus g = studiumProGradu g) ∧
    (∀ g1 g2 : GradusCaritatis, g1 ≠ g2 → M.studiumGradus g1 ≠ M.studiumGradus g2) ∧
    (∀ x c, M.habetCaritatem x c → M.statusSubiecti x = .inVia → ∃ g, M.gradusViatoris x = some g) ∧
    M.numObjections .q24_a9 = 3 ∧
    M.numSedContra .q24_a9 = 1 ∧
    M.disputatioEdge .q24_a9 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q24_a9 2 1 = none := by
  have hIP := M.ip.bridge_ip_0241_status_et_modalitas hB.1.2.2.2.1
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hConv, hNNec, hEq, hViaG⟩
  refine ⟨hConv, hIP.2.1 M.ordoModalis _ hConv, hNNec, ?_, hViaG,
    hNObj .q24_a9, hNSC .q24_a9, hEdge .q24_a9 1 1, hEdge .q24_a9 2 1⟩
  intro g1 g2 hne
  rw [hEq g1, hEq g2]
  exact studiumProGradu_injective g1 g2 hne

/--
@provenance st_id="II-II.q24.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Diminutio", "PerSe", "PerAccidens", "PeccatumVeniale", "PraeterLegem", "Dispositive"]
@english_summary "Charity cannot decrease per se or habitually by venial sin (which is praeterLegem); it decreases only per accidens and dispositively secundum quid (RES_2 -> OBJ_2 distinguished secundum quid)."
-/
theorem thm_II_II_q24_a10 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    (∀ c, M.estCaritas c →
      ¬ M.minuiturPerCausam c .perSe ∧
      M.minuiturPerCausam c .perAccidens ∧
      ¬ M.minuiturQualificata.simpliciter c ∧
      ¬ M.minuiturQualificata.secundumQuid .diminutioDirectaHabitus c ∧
      M.minuiturQualificata.secundumQuid .dispositivePerVenialeVelCessationem c ∧
      ¬ M.venialeMinuitHabitualiter c) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.relatioPeccatiAdLegem .veniale = .praeterLegem ∧
    M.numObjections .q24_a10 = 3 ∧
    M.numSedContra .q24_a10 = 1 ∧
    M.disputatioEdge .q24_a10 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q24_a10 1 2 = none := by
  have hIP := M.ip.bridge_ip_0242_causalitas_et_infinitum hB.1.2.2.2.2
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hMin, hVen⟩
  exact ⟨hMin, hIP.1, hVen, hNObj .q24_a10, hNSC .q24_a10,
    hEdge .q24_a10 2 2, hEdge .q24_a10 1 2⟩

/--
@provenance st_id="II-II.q24.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AmissioCaritatis", "SpiritusSanctus", "StatusViae", "ComprehensorBeatus", "LiberumArbitrium"]
@english_summary "Charity is never lost from the Holy Spirit, divine withdrawal without fault, or its own nature; it is indefectible in patria through vision of the divine essence, but can be lost in via through mutable free choice (4 OBJ, 1 SC, 4 RES)."
-/
theorem thm_II_II_q24_a11 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    ¬ M.amittiturExCausaExclusa .exParteSpiritusSancti ∧
    ¬ M.amittiturExCausaExclusa .subtractioDivinaSineCulpa ∧
    ¬ M.amittiturExCausaExclusa .exNaturaIpsiusCaritatis ∧
    (∀ x, M.statusSubiecti x = .comprehensorBeatus →
      M.videtEssentiamDivinam x ∧ ¬ M.liberumArbitriumMutabile x) ∧
    (∀ x, M.statusSubiecti x = .inVia →
      ¬ M.videtEssentiamDivinam x ∧ M.liberumArbitriumMutabile x) ∧
    M.ordoModalis.possibile (M.potestAmittiInStatu .inVia) ∧
    ¬ M.ordoModalis.possibile (M.potestAmittiInStatu .comprehensorBeatus) ∧
    M.numObjections .q24_a11 = 4 ∧
    M.numSedContra .q24_a11 = 1 ∧
    M.disputatioEdge .q24_a11 4 4 = some .refutedPremise ∧
    M.disputatioEdge .q24_a11 5 5 = none := by
  rcases hB.2.1 with ⟨hNObj, hNSC, _, hEdge, _⟩
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hExcl, hBeatus, hVia, hPossVia, hNPossPat⟩
  exact ⟨hExcl .exParteSpiritusSancti, hExcl .subtractioDivinaSineCulpa,
    hExcl .exNaturaIpsiusCaritatis, hBeatus, hVia, hPossVia, hNPossPat,
    hNObj .q24_a11, hNSC .q24_a11, hEdge .q24_a11 4 4, hEdge .q24_a11 5 5⟩

/--
@provenance st_id="II-II.q24.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "PeccatumMortale", "PeccatumVeniale", "ContraLegem", "Contrarium", "HabitusAcquisitus", "DirectResp"]
@english_summary "A single mortal sin (RelatioAdLegem.contraLegem, directly contrary to charity) removes infused charity totally—whereas acquired habits resist a single contrary act (habitusAcquisitusResistitUni) and venial sin (praeterLegem) does not destroy charity. Certifies the non-bijective q24.a12 Disputatio ledger (5 OBJ, 1 SC, 4 RES, DirectResp: OBJ_3)."
-/
theorem thm_II_II_q24_a12 {U : Type} (M : II_II_Q23_Q24_DeCaritateState U) (hB : RespondeoBody M) :
    M.relatioPeccatiAdLegem .mortale = .contraLegem ∧
    M.relatioPeccatiAdLegem .mortale ≠ M.relatioPeccatiAdLegem .veniale ∧
    M.contrariumCaritati .mortale ∧
    ¬ M.contrariumCaritati .veniale ∧
    M.unusActusTollitTotaliter .mortale ∧
    ¬ M.unusActusTollitTotaliter .veniale ∧
    ¬ M.requiritPluresActusAdTollendum .mortale ∧
    (∃ h, M.estHabitusAcquisitus h ∧ M.habitusAcquisitusResistitUni h) ∧
    M.numObjections .q24_a12 = 5 ∧
    M.numSedContra .q24_a12 = 1 ∧
    M.directRespondeo .q24_a12 3 = true ∧
    M.disputatioEdge .q24_a12 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q24_a12 3 4 = some .refutedPremise ∧
    M.disputatioEdge .q24_a12 4 5 = some .refutedPremise ∧
    (∀ r : Nat, M.disputatioEdge .q24_a12 r 3 = none) ∧
    M.q24a12Articulus = ⟨"II-II.q24.a12"⟩ ∧
    M.q24a12Regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE ∧
    M.q24a12Ledger .obj3 = (none, .directInRespondeo) ∧
    (∀ r : ResQ24A12, (M.q24a12Ledger .obj3).1 ≠ some r) := by
  rcases hB.2.1 with ⟨hNObj, hNSC, hDir, hEdge, hArt, hReg, hLed⟩
  have hVenRel := hB.2.2.2.2.2.2.2.2.2.2.2.2.1.2
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2 with
    ⟨hMRel, hConM, hNConV, hTollM, hNTollV, hNPlM, _, ⟨h, hAcq⟩, hResAcq⟩
  have hL3 : M.q24a12Ledger .obj3 = (none, .directInRespondeo) := hLed .obj3
  refine ⟨hMRel, ?_, hConM, hNConV, hTollM, hNTollV, hNPlM, ⟨h, hAcq, hResAcq h hAcq⟩,
    hNObj .q24_a12, hNSC .q24_a12, hDir .q24_a12 3, hEdge .q24_a12 1 1,
    hEdge .q24_a12 3 4, hEdge .q24_a12 4 5, ?_, hArt, hReg, hL3, ?_⟩
  · rw [hMRel, hVenRel]; decide
  · intro r
    rw [hEdge .q24_a12 r 3]
    cases r with
    | zero => rfl
    | succ n =>
      cases n with
      | zero => rfl
      | succ n2 =>
        cases n2 with
        | zero => rfl
        | succ n3 =>
          cases n3 with
          | zero => rfl
          | succ n4 =>
            cases n4 <;> rfl
  · intro r
    rw [hL3]
    exact disputatioMapQ24A12_obj3_unmapped r

end FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate
