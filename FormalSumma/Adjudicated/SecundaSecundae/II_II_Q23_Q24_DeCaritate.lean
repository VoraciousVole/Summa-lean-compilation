import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.II_II_Q23_Q24_DeCaritate

/-!
Adjudicated Lean 4 formalization of *Summa Theologiae* II-II, qq. 23-24 (*De Caritate*).
Authorship: `AUTHENTIC_ST` | Register: `S3_ACTION_LAW_VIRTUE` | Articles: 20
Non-bijective *Disputatio* article explicitly encoded: `II-II.q24.a12`
(`5 OBJ, 1 SC, 4 RES`, `DirectResp: OBJ_3`, `RES_3 -> OBJ_4`, `RES_4 -> OBJ_5`).

Reconciles independent `BlindA` and `BlindB` specifications against the isolated
bridge premises `ImplicitPremisesII_II_Q23_Q24_DeCaritate` (`IP-0231`..`IP-0242`).
-/

namespace FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q23_Q24_DeCaritate

/-! ### Domain Enumerations -/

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

/-- Respects qualifying `amicitia` between man and God (`ST II-II, q. 23, a. 1, ad 1`). -/
inductive RespectusAmicitiae where
  | communicatioBeatitudinisDivinae
  | conversatioSensibilis
  | aequalitasNaturae
  deriving DecidableEq, Repr

/-- Canonical proper object categories of virtues (`ST II-II, q. 23, a. 4`). -/
inductive ObiectumVirtutis where
  | bonumDivinumBeatificum
  | bonumParticulareSensibile
  | verumIntelligibile
  | bonumOrdinisRationis
  deriving DecidableEq, Repr

/-- Material objects embraced under the single formal ratio of charity (`ST II-II, q. 23, a. 5`). -/
inductive ObiectumMaterialeCaritatis where
  | deusIpse
  | proximus
  | suiIpsius
  | inimicus
  | corpusProprium
  deriving DecidableEq, Repr

/-- Respect distinguishing true virtue unqualifiedly vs. relative to a particular good (`ST II-II, q. 23, a. 7`). -/
inductive RespectusVirtutisVerae where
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
  | exParteSubiectiInVia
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

/-- Relation of an act of sin to the divine law (`ST II-II, q. 24, aa. 10, 12`). -/
inductive RelatioAdLegem where
  | praeterLegem
  | contraLegem
  deriving DecidableEq, Repr

/-! ### Non-Bijective *Disputatio* Structure for `II-II.q24.a12` -/

/-- The 5 objections of `II-II.q24.a12` (`5 OBJ, 1 SC, 4 RES`, `DirectResp: OBJ_3`). -/
inductive ObjQ24A12 where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  deriving DecidableEq, Repr

/-- The 4 explicit `ad` replies of `II-II.q24.a12` (index-shifted past `OBJ_3`). -/
inductive ResQ24A12 where
  | res1
  | res2
  | res3
  | res4
  deriving DecidableEq, Repr

/-- *Disputatio* resolution mode matching the packet map of `II-II.q24.a12`. -/
inductive ModusResponsionis where
  | distinguishedSecundumQuid
  | refutedPremise
  | directInRespondeo
  deriving DecidableEq, Repr

/-- Canonical assignment of dominant *studium* to each degree of charity (`ST II-II, q. 24, a. 9`). -/
def studiumProGradu : GradusCaritatis → StudiumCaritatis
  | .incipientes => .resisterePeccato
  | .proficientes => .proficereInBono
  | .perfecti => .inhaerereDeoEtFrui

/-- Injectivity of `studiumProGradu`: distinct degrees possess distinct principal pursuits. -/
theorem studiumProGradu_injective :
    ∀ g1 g2 : GradusCaritatis, g1 ≠ g2 → studiumProGradu g1 ≠ studiumProGradu g2 := by
  intro g1 g2 hne heq
  cases g1 <;> cases g2 <;> simp [studiumProGradu] at heq <;> exact hne rfl

/-- Explicit non-bijective *Disputatio* correspondence for `II-II.q24.a12`:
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

/-- `OBJ_3` in `II-II.q24.a12` has no separate `ad` reply; it is answered directly in the *respondeo*. -/
theorem disputatioMapQ24A12_obj3_unmapped :
    ∀ r : ResQ24A12, (disputatioMapQ24A12 .obj3).1 ≠ some r := by
  intro r h
  cases h

/-- Witness confirming `disputatioMapQ24A12` is non-bijective (5 objections, 4 indexed replies,
    `OBJ_3` answered directly, and every explicit reply hits a unique non-`obj3` objection). -/
theorem disputatioMapQ24A12_non_bijective :
    (∃ o : ObjQ24A12, (disputatioMapQ24A12 o).1 = none) ∧
    (∀ r : ResQ24A12, ∃ o : ObjQ24A12, (disputatioMapQ24A12 o).1 = some r) ∧
    (∀ o : ObjQ24A12, o ≠ .obj3 → ∃ r : ResQ24A12, (disputatioMapQ24A12 o).1 = some r) := by
  refine ⟨⟨.obj3, rfl⟩, ?_, ?_⟩
  · intro r
    cases r
    · exact ⟨.obj1, rfl⟩
    · exact ⟨.obj2, rfl⟩
    · exact ⟨.obj4, rfl⟩
    · exact ⟨.obj5, rfl⟩
  · intro o ho
    cases o
    · exact ⟨.res1, rfl⟩
    · exact ⟨.res2, rfl⟩
    · exact False.elim (ho rfl)
    · exact ⟨.res3, rfl⟩
    · exact ⟨.res4, rfl⟩

/-! ### Open State Record for Verifier Instantiation & Mutant Construction -/

/--
Open, clean record for `ST II-II, qq. 23-24 (De Caritate)`.
All doctrinal fields are exposed as independent propositions/values (no internal dependent
proof obligations) alongside `ip : ImplicitPremisesII_II_Q23_Q24_DeCaritate`, enabling a
Verifier to instantiate `Ω₀` directly and flip individual fields to construct
counterfeit-satisfiable mutants.
-/
structure II_II_Q23_Q24_DeCaritateState where
  /-- Isolated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0231`..`IP-0242`). -/
  ip : ImplicitPremisesII_II_Q23_Q24_DeCaritate
  -- q23.a1: Charity as analogical friendship (`RES_1 -> OBJ_1: DISTINGUISHED_SECUNDUM_QUID`)
  caritasSpeciesAmoris                  : SpeciesAmoris
  habetBenevolentiam                    : Prop
  habetRedamationem                     : Prop
  fundaturInCommunicationeBeatitudinis  : Prop
  estAmicitiaSimpliciter                : Prop
  estAmicitiaSecundumQuid               : RespectusAmicitiae → Prop
  analogiaAmicitiae                     : AnalogiaEntis
  requiritAequalitatemNaturae           : Prop
  -- q23.a2: Charity as created inherent habit (`3 OBJ, 0 SC, 3 RES`)
  gradusSpiritusSancti                  : GradusEntis
  gradusCaritatis                       : GradusEntis
  caritasEstAliquidCreatumInAnima       : Prop
  caritasDistinctaASpirituSancto        : Prop
  caritasHabitusInhaerens               : Prop
  caritasAptitudoAdSubiectum            : Prop
  caritasInhaerentiaActualis            : Prop
  actusEstVoluntarius                   : Prop
  actusEstMeritorius                    : Prop
  motioSpiritusSanctiEffective          : Prop
  principiumIntrinsecumActus            : Prop
  -- q23.a3: Charity as theological virtue
  estHabitusOperativusBonus             : Prop
  regulaturRegulaDebita                 : Prop
  regulaSupremaEstDeus                  : Prop
  attingitIpsumDeum                     : Prop
  estVirtus                             : Prop
  genusVirtutisCaritatis                : GenusVirtutis
  actusCaritatisGenus                   : GenusActus
  -- q23.a4: Charity as special virtue
  obiectumPropriumCaritatis             : ObiectumVirtutis
  habetPropriamRationemBoni             : Prop
  estVirtusSpecialis                    : Prop
  caritasDistinctaAFideEtSpe            : Prop
  fidesEtSpesSuntTheologicae            : Prop
  -- q23.a5: Charity as one single virtue
  estVirtusUna                          : Prop
  diligitDeumPropterSe                  : Prop
  diligitProximumPropterDeum            : Prop
  ratioFormalisProObiecto               : ObiectumMaterialeCaritatis → Ratio
  ratioFormalisCaritatis                : Ratio
  idemReInRationeFormali                : Prop
  differensRationeInObiectoMateriali    : Prop
  -- q23.a6: Charity as most excellent of virtues
  attingitDeumSecundumSeEtSistat        : Prop
  caritasPermanetInPatria               : Prop
  fidesEtSpesUtAccipiendo               : Prop
  fidesEtSpesPermanetInPatria           : Prop
  caritasExcellentiorFideEtSpe          : Prop
  caritasExcellentiorAliisVirtutibus    : Prop
  -- q23.a7: True virtue with vs. without charity
  veraVirtusSimpliciterRequiritCaritatem     : Prop
  veraVirtusAdFinemUltimumRequiritCaritatem  : Prop
  veraVirtusSecundumQuidSineCaritate         : Prop
  veraVirtusSecundumQuidBonumParticulare     : Prop
  ordinataAdFinemMalumExcluditVeramVirtutem  : Prop
  -- q23.a8: Charity as extrinsic commanding form of virtues
  ordinatActusAdFinemUltimum            : Prop
  estFormaVirtutumSimpliciter           : Prop
  estFormaVirtutumModus                 : ModusFormaeVirtutis → Prop
  estMaterEtRadixVirtutum               : Prop
  conservatSpeciemPropriamAliarum       : Prop
  -- q24.a1: Will as proper subject of charity
  obiectumEstBonumDivinumIntelligibile  : Prop
  voluntasEstAppetitusIntellectivus     : Prop
  subiectumCaritatis                    : PotentiaAnimae
  -- q24.a2: Charity caused solely by divine infusion
  superatProportionemNaturae            : Prop
  causaHabitualisCaritatis              : CausaHabitualis
  causaturExNaturalibus                 : Prop
  causaturPerActusAcquisita             : Prop
  -- q24.a3: Measure of infusion (`RES_3 -> OBJ_3: DISTINGUISHED_SECUNDUM_QUID`)
  mensuraInfusionisCaritatis            : MensuraInfusionis
  proportionalisCapacitatiSimpliciter   : Prop
  proportionalisCapacitatiSecundumQuid  : RespectusCapacitatis → Prop
  -- q24.a4: Increase of wayfarer's charity
  statusViatoris                        : StatusViae
  statusBeati                           : StatusViae
  augeturInViaPossibile                 : Prop
  appropinquatSpiritualiterAdDeum       : Prop
  augeturInViaNecessariumAbsolute       : Prop
  augeturInPatriaPossibile              : Prop
  -- q24.a5: Increase by intension (`RES_1 -> OBJ_1: DISTINGUISHED_SECUNDUM_QUID`)
  modusAugmentiCaritatis                : ModusAugmenti
  augeturPerAdditionemSimpliciter       : Prop
  augeturPerAdditionemSecundumQuid      : RespectusAugmenti → Prop
  -- q24.a6: Every act disposes; fervid/equal increases; remiss does not immediately
  omnisActusDisponitAdAugmentum         : Prop
  omnisActusMereturAugmentumDeCondigno  : Prop
  actusFervidusVelAequalisAugetActualiter : Prop
  actusRemissusAugetStatim              : Prop
  fervorExcluditRemissionem             : Prop
  -- q24.a7: Indefinite potential increase, never actual infinity
  habetTerminumAugmenti                 : PrincipiumTermini → Prop
  potestEsseActuInfinitaInCreatura      : Prop
  admittitGradumSuperioremFinitumInVia  : Nat → Prop
  omnisGradusInViaEstFinitus            : Prop
  -- q24.a8: Perfection in this life vs. glory
  perfectioPossibilisInCreatura         : ModusPerfectionisCaritatis → Prop
  perfectioPossibilisInVia              : ModusPerfectionisCaritatis → Prop
  comprehensorHabetSemperActu           : Prop
  -- q24.a9: Three degrees of charity
  divisioTresGradusConveniens           : Prop
  divisioTresGradusNecessariaAbsolute   : Prop
  studiumDefinitumProGradu              : GradusCaritatis → Prop
  omnisViatorCumCaritateInAliquoGradu   : Prop
  -- q24.a10: Diminution (`RES_2 -> OBJ_2: DISTINGUISHED_SECUNDUM_QUID`)
  minuiturModusPossibilis               : CausalitasModus → Prop
  minuiturPerSeSimpliciter              : Prop
  minuiturSecundumQuid                  : RespectusDiminutionis → Prop
  venialeMinuitHabitualiter             : Prop
  venialeRelatioAdLegem                 : RelatioAdLegem
  cessatioVelVenialeDisponitInVia       : Prop
  -- q24.a11: Loss of charity
  amittiturExParteSpiritusSancti        : Prop
  deusSubtrahitSineCulpa                : Prop
  amittiturExParteNaturaeCaritatis      : Prop
  comprehensorVidetEssentiamDivinam     : Prop
  amittiturInPatriaPossibile            : Prop
  viatorHabetLiberumArbitriumMutabile   : Prop
  viatorVidetEssentiamDivinam           : Prop
  amittiturInViaPossibile               : Prop
  -- q24.a12: Single mortal sin destroys charity + non-bijective Disputatio hook
  peccatumMortaleRelatioAdLegem         : RelatioAdLegem
  peccatumMortaleContrariumCaritati     : Prop
  peccatumMortaleDistinctumAVeniali     : Prop
  unumPeccatumMortaleTollitCaritatemTotaliter : Prop
  requiritPluraPeccataMortalia          : Prop
  peccatumVenialeContrariumCaritati     : Prop
  peccatumVenialeTollitCaritatem        : Prop
  habitusAcquisitusResistitUniContrario : Prop
  q24a12SedContra                       : Prop
  q24a12Articulus                       : ArticulusId
  q24a12Regestum                        : RegestumLogicum
  q24a12Ledger                          : ObjQ24A12 → Option ResQ24A12 × ModusResponsionis

/-! ### Restrictive `RespondeoBody` Predicate -/

/-- Explicit soundness predicate for the non-bijective *Disputatio* structure of `II-II.q24.a12`. -/
def DisputatioQ24A12Sound (M : II_II_Q23_Q24_DeCaritateState) : Prop :=
  M.q24a12SedContra ∧
  M.q24a12Articulus = ⟨"II-II.q24.a12"⟩ ∧
  M.q24a12Regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE ∧
  (∀ o : ObjQ24A12, M.q24a12Ledger o = disputatioMapQ24A12 o)

/-- Conjunction of all five isolated Scholastic, Aristotelian, and Patristic bridge premises. -/
def ImplicitPremisesSound (M : II_II_Q23_Q24_DeCaritateState) : Prop :=
  M.ip.ip_0231_amicitia_analogica_et_habitus_creatus ∧
  M.ip.ip_0232_specificatio_per_obiectum_et_ordo_finium ∧
  M.ip.ip_0233_forma_extrinseca_finis_et_vera_virtus ∧
  M.ip.ip_0241_proportio_voluntatis_infusio_et_status_viae ∧
  M.ip.ip_0242_intensio_qualitativa_infinitum_et_contrarietas

/-- Restrictive `RespondeoBody` conjoining the five bridge premises, all 20 doctrinal
    propositions of `ST II-II, qq. 23-24`, and the non-bijective *Disputatio* ledger
    of `II-II.q24.a12`. -/
def RespondeoBody (M : II_II_Q23_Q24_DeCaritateState) : Prop :=
  ImplicitPremisesSound M ∧
  -- q23.a1
  (M.caritasSpeciesAmoris = .amorAmicitiae ∧
   M.habetBenevolentiam ∧
   M.habetRedamationem ∧
   M.fundaturInCommunicationeBeatitudinis ∧
   M.estAmicitiaSimpliciter ∧
   M.estAmicitiaSecundumQuid .communicatioBeatitudinisDivinae ∧
   ¬ M.estAmicitiaSecundumQuid .conversatioSensibilis ∧
   ¬ M.estAmicitiaSecundumQuid .aequalitasNaturae ∧
   M.analogiaAmicitiae = AnalogiaEntis.analogiaAttributionis ∧
   ¬ M.requiritAequalitatemNaturae) ∧
  -- q23.a2
  (M.gradusSpiritusSancti = GradusEntis.actusPurusDeus ∧
   M.gradusCaritatis = GradusEntis.accidensInhaerens ∧
   M.caritasEstAliquidCreatumInAnima ∧
   M.caritasDistinctaASpirituSancto ∧
   M.caritasHabitusInhaerens ∧
   M.caritasAptitudoAdSubiectum ∧
   M.caritasInhaerentiaActualis ∧
   M.actusEstVoluntarius ∧
   M.actusEstMeritorius ∧
   M.motioSpiritusSanctiEffective ∧
   M.principiumIntrinsecumActus) ∧
  -- q23.a3
  (M.estHabitusOperativusBonus ∧
   M.regulaturRegulaDebita ∧
   M.regulaSupremaEstDeus ∧
   M.attingitIpsumDeum ∧
   M.estVirtus ∧
   M.genusVirtutisCaritatis = .theologica ∧
   M.actusCaritatisGenus = GenusActus.actusHumanus) ∧
  -- q23.a4
  (M.obiectumPropriumCaritatis = .bonumDivinumBeatificum ∧
   M.habetPropriamRationemBoni ∧
   M.estVirtusSpecialis ∧
   M.caritasDistinctaAFideEtSpe ∧
   M.fidesEtSpesSuntTheologicae) ∧
  -- q23.a5
  (M.estVirtusUna ∧
   M.diligitDeumPropterSe ∧
   M.diligitProximumPropterDeum ∧
   (∀ m : ObiectumMaterialeCaritatis, M.ratioFormalisProObiecto m = M.ratioFormalisCaritatis) ∧
   M.idemReInRationeFormali ∧
   M.differensRationeInObiectoMateriali) ∧
  -- q23.a6
  (M.attingitDeumSecundumSeEtSistat ∧
   M.caritasPermanetInPatria ∧
   M.fidesEtSpesUtAccipiendo ∧
   ¬ M.fidesEtSpesPermanetInPatria ∧
   M.caritasExcellentiorFideEtSpe ∧
   M.caritasExcellentiorAliisVirtutibus) ∧
  -- q23.a7
  (M.veraVirtusSimpliciterRequiritCaritatem ∧
   M.veraVirtusAdFinemUltimumRequiritCaritatem ∧
   M.veraVirtusSecundumQuidSineCaritate ∧
   M.veraVirtusSecundumQuidBonumParticulare ∧
   M.ordinataAdFinemMalumExcluditVeramVirtutem) ∧
  -- q23.a8
  (M.ordinatActusAdFinemUltimum ∧
   M.estFormaVirtutumSimpliciter ∧
   M.estFormaVirtutumModus .formaExtrinsecaImperans ∧
   ¬ M.estFormaVirtutumModus .formaEssentialisIntrinseca ∧
   ¬ M.estFormaVirtutumModus .formaExemplaris ∧
   M.estMaterEtRadixVirtutum ∧
   M.conservatSpeciemPropriamAliarum) ∧
  -- q24.a1
  (M.obiectumEstBonumDivinumIntelligibile ∧
   M.voluntasEstAppetitusIntellectivus ∧
   M.subiectumCaritatis = .voluntas) ∧
  -- q24.a2
  (M.superatProportionemNaturae ∧
   M.causaHabitualisCaritatis = .infusioDivina ∧
   ¬ M.causaturExNaturalibus ∧
   ¬ M.causaturPerActusAcquisita) ∧
  -- q24.a3
  (M.mensuraInfusionisCaritatis = .voluntasSpiritusSancti ∧
   ¬ M.proportionalisCapacitatiSimpliciter ∧
   ¬ M.proportionalisCapacitatiSecundumQuid .mensuraCausalisSimpliciter ∧
   M.proportionalisCapacitatiSecundumQuid .dispositioMaterialisPerGratiamPraeparata) ∧
  -- q24.a4
  (M.statusViatoris = StatusViae.inVia ∧
   M.statusBeati = StatusViae.comprehensorBeatus ∧
   M.augeturInViaPossibile ∧
   M.appropinquatSpiritualiterAdDeum ∧
   ¬ M.augeturInViaNecessariumAbsolute ∧
   ¬ M.augeturInPatriaPossibile) ∧
  -- q24.a5
  (M.modusAugmentiCaritatis = .intensioRadicationis ∧
   ¬ M.augeturPerAdditionemSimpliciter ∧
   ¬ M.augeturPerAdditionemSecundumQuid .additioPropriaPartium ∧
   M.augeturPerAdditionemSecundumQuid .secundumIntensionemEtRadicationem) ∧
  -- q24.a6
  (M.omnisActusDisponitAdAugmentum ∧
   M.omnisActusMereturAugmentumDeCondigno ∧
   M.actusFervidusVelAequalisAugetActualiter ∧
   ¬ M.actusRemissusAugetStatim ∧
   M.fervorExcluditRemissionem) ∧
  -- q24.a7
  ((∀ p : PrincipiumTermini, ¬ M.habetTerminumAugmenti p) ∧
   ¬ M.potestEsseActuInfinitaInCreatura ∧
   (∀ n : Nat, M.admittitGradumSuperioremFinitumInVia n) ∧
   M.omnisGradusInViaEstFinitus) ∧
  -- q24.a8
  (¬ M.perfectioPossibilisInCreatura .quantumDiligibilis ∧
   ¬ M.perfectioPossibilisInVia .semperActuInDeum ∧
   M.perfectioPossibilisInVia .exclusioContrarii ∧
   M.perfectioPossibilisInVia .exclusioImpedimenti ∧
   M.comprehensorHabetSemperActu) ∧
  -- q24.a9
  (M.divisioTresGradusConveniens ∧
   ¬ M.divisioTresGradusNecessariaAbsolute ∧
   (∀ g : GradusCaritatis, M.studiumDefinitumProGradu g) ∧
   M.omnisViatorCumCaritateInAliquoGradu) ∧
  -- q24.a10
  (¬ M.minuiturModusPossibilis CausalitasModus.perSe ∧
   M.minuiturModusPossibilis CausalitasModus.perAccidens ∧
   ¬ M.minuiturPerSeSimpliciter ∧
   ¬ M.minuiturSecundumQuid .diminutioDirectaHabitus ∧
   M.minuiturSecundumQuid .dispositivePerVenialeVelCessationem ∧
   ¬ M.venialeMinuitHabitualiter ∧
   M.venialeRelatioAdLegem = .praeterLegem ∧
   M.cessatioVelVenialeDisponitInVia) ∧
  -- q24.a11
  (¬ M.amittiturExParteSpiritusSancti ∧
   ¬ M.deusSubtrahitSineCulpa ∧
   ¬ M.amittiturExParteNaturaeCaritatis ∧
   M.comprehensorVidetEssentiamDivinam ∧
   ¬ M.amittiturInPatriaPossibile ∧
   M.viatorHabetLiberumArbitriumMutabile ∧
   ¬ M.viatorVidetEssentiamDivinam ∧
   M.amittiturInViaPossibile) ∧
  -- q24.a12 + non-bijective Disputatio soundness
  (M.peccatumMortaleRelatioAdLegem = .contraLegem ∧
   M.peccatumMortaleContrariumCaritati ∧
   M.peccatumMortaleDistinctumAVeniali ∧
   M.unumPeccatumMortaleTollitCaritatemTotaliter ∧
   ¬ M.requiritPluraPeccataMortalia ∧
   ¬ M.peccatumVenialeContrariumCaritati ∧
   ¬ M.peccatumVenialeTollitCaritatem ∧
   M.habitusAcquisitusResistitUniContrario ∧
   DisputatioQ24A12Sound M)

/-! ### Adjudicated Theorems for All 20 Articles (`ST II-II, qq. 23-24`) -/

/--
@provenance st_id="II-II.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorAmicitiae", "Benevolentia", "Redamatio", "Communicatio", "Beatitudo", "AnalogiaEntis"]
@english_summary "Charity is a true analogical friendship of man for God (amor amicitiae rather than amor concupiscentiae), constituted by benevolence, mutual love, and communication of divine beatitude—not univocal equality of nature or sensible conversation (RES_1 -> OBJ_1 distinguished secundum quid)."
-/
theorem thm_II_II_q23_a1 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.caritasSpeciesAmoris = .amorAmicitiae ∧
    M.caritasSpeciesAmoris ≠ .amorConcupiscentiae ∧
    M.habetBenevolentiam ∧
    M.habetRedamationem ∧
    M.fundaturInCommunicationeBeatitudinis ∧
    M.estAmicitiaSimpliciter ∧
    M.estAmicitiaSecundumQuid .communicatioBeatitudinisDivinae ∧
    ¬ M.estAmicitiaSecundumQuid .conversatioSensibilis ∧
    ¬ M.estAmicitiaSecundumQuid .aequalitasNaturae ∧
    ¬ M.requiritAequalitatemNaturae ∧
    M.analogiaAmicitiae ≠ AnalogiaEntis.univocum := by
  have hIP := M.ip.bridge_ip_0231_analogia_et_inhaerentia hB.1.1
  rcases hB.2.1 with ⟨hSp, hBen, hRed, hComm, hSimp, hSecComm, hNSens, hNAeq, hAnal, hNReq⟩
  refine ⟨hSp, ?_, hBen, hRed, hComm, hSimp, hSecComm, hNSens, hNAeq, hNReq, ?_⟩
  · rw [hSp]; intro h; cases h
  · rw [hAnal]; exact hIP.1

/--
@provenance st_id="II-II.q23.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AliquidCreatum", "HabitusInhaerens", "SpiritusSanctus", "ActusPurus", "AccidensInhaerens", "Meritum"]
@english_summary "Charity is a created accidental habit inhering in the soul—ontologically distinct from the uncreated Holy Spirit (ActusPurus)—serving as intrinsic principle of voluntary and meritorious acts under the Spirit's effective motion (3 OBJ, 0 SC, 3 RES)."
-/
theorem thm_II_II_q23_a2 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.gradusSpiritusSancti ≠ M.gradusCaritatis ∧
    M.caritasEstAliquidCreatumInAnima ∧
    M.caritasDistinctaASpirituSancto ∧
    M.caritasHabitusInhaerens ∧
    M.caritasAptitudoAdSubiectum ∧
    M.caritasInhaerentiaActualis ∧
    M.actusEstVoluntarius ∧
    M.actusEstMeritorius ∧
    M.motioSpiritusSanctiEffective ∧
    M.principiumIntrinsecumActus ∧
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.accidensInhaerens →
      O.aptitudoAdSubiectum x ∧ O.inhaerentiaActualis x) := by
  have hIP := M.ip.bridge_ip_0231_analogia_et_inhaerentia hB.1.1
  rcases hB.2.2.1 with ⟨hGSp, hGCa, hCr, hDist, hHab, hApt, hInh, hVol, hMer, hMot, hPrin⟩
  refine ⟨?_, hCr, hDist, hHab, hApt, hInh, hVol, hMer, hMot, hPrin, hIP.2.2⟩
  rw [hGSp, hGCa]
  exact hIP.2.1

/--
@provenance st_id="II-II.q23.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Virtus", "VirtusTheologica", "RegulaEtMensura", "HabitusOperativusBonus", "ActusHumanus"]
@english_summary "Because charity is a good operative habit regulated by the supreme divine rule and attaining God Himself, it is a theological virtue whose elicited acts are deliberate human acts (actus humanus, distinct from actus hominis)."
-/
theorem thm_II_II_q23_a3 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.estHabitusOperativusBonus ∧
    M.regulaturRegulaDebita ∧
    M.regulaSupremaEstDeus ∧
    M.attingitIpsumDeum ∧
    M.estVirtus ∧
    M.genusVirtutisCaritatis = .theologica ∧
    M.genusVirtutisCaritatis ≠ .moralis ∧
    M.genusVirtutisCaritatis ≠ .intellectualis ∧
    M.actusCaritatisGenus ≠ GenusActus.actusHominis := by
  have hIP := M.ip.bridge_ip_0232_actus_et_ratio_obiecti hB.1.2.1
  rcases hB.2.2.2.1 with ⟨hOp, hReg, hSup, hAtt, hVirt, hGen, hAct⟩
  refine ⟨hOp, hReg, hSup, hAtt, hVirt, hGen, ?_, ?_, ?_⟩
  · rw [hGen]; intro h; cases h
  · rw [hGen]; intro h; cases h
  · rw [hAct]; exact hIP.1

/--
@provenance st_id="II-II.q23.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "VirtusSpecialis", "ObiectumProprium", "BonumDivinum", "Fides", "Spes"]
@english_summary "Because habits are specified by their proper objects and divine beatific goodness has a distinct formal ratio of good, charity is a special theological virtue distinct from faith and hope."
-/
theorem thm_II_II_q23_a4 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.obiectumPropriumCaritatis = .bonumDivinumBeatificum ∧
    M.obiectumPropriumCaritatis ≠ .bonumParticulareSensibile ∧
    M.obiectumPropriumCaritatis ≠ .verumIntelligibile ∧
    M.obiectumPropriumCaritatis ≠ .bonumOrdinisRationis ∧
    M.habetPropriamRationemBoni ∧
    M.estVirtusSpecialis ∧
    M.caritasDistinctaAFideEtSpe ∧
    M.fidesEtSpesSuntTheologicae ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis := by
  have hIP := M.ip.bridge_ip_0232_actus_et_ratio_obiecti hB.1.2.1
  rcases hB.2.2.2.2.1 with ⟨hOb, hRat, hSpec, hDist, hFS⟩
  refine ⟨hOb, ?_, ?_, ?_, hRat, hSpec, hDist, hFS, hIP.1⟩
  · rw [hOb]; intro h; cases h
  · rw [hOb]; intro h; cases h
  · rw [hOb]; intro h; cases h

/--
@provenance st_id="II-II.q23.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "VirtusUna", "DilectioDei", "DilectioProximi", "RatioFormalis", "IdemRe", "DifferensRatione"]
@english_summary "Charity is one single virtue because God (loved for His own sake) and neighbor, self, enemies, and one's body (loved for God's sake) share the same formal ratio of divine goodness while remaining conceptually distinct as material objects."
-/
theorem thm_II_II_q23_a5 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.estVirtusUna ∧
    M.diligitDeumPropterSe ∧
    M.diligitProximumPropterDeum ∧
    M.ratioFormalisProObiecto .deusIpse = M.ratioFormalisProObiecto .proximus ∧
    M.ratioFormalisProObiecto .deusIpse = M.ratioFormalisProObiecto .suiIpsius ∧
    M.ratioFormalisProObiecto .deusIpse = M.ratioFormalisProObiecto .inimicus ∧
    M.ratioFormalisProObiecto .deusIpse = M.ratioFormalisProObiecto .corpusProprium ∧
    M.idemReInRationeFormali ∧
    M.differensRationeInObiectoMateriali := by
  have hIP := M.ip.bridge_ip_0232_actus_et_ratio_obiecti hB.1.2.1
  rcases hB.2.2.2.2.2.1 with ⟨hUna, hDeum, hProx, hAll, hId, hDiff⟩
  let D : DistinctioReEtRatione ObiectumMaterialeCaritatis := {
    idemRe := fun _ _ => M.idemReInRationeFormali
    differensRatione := fun _ _ => M.differensRationeInObiectoMateriali
  }
  have hSep := hIP.2 D .deusIpse .proximus hId hDiff
  refine ⟨hUna, hDeum, hProx, ?_, ?_, ?_, ?_, hSep.1, hSep.2⟩
  · exact (hAll .deusIpse).trans (hAll .proximus).symm
  · exact (hAll .deusIpse).trans (hAll .suiIpsius).symm
  · exact (hAll .deusIpse).trans (hAll .inimicus).symm
  · exact (hAll .deusIpse).trans (hAll .corpusProprium).symm

/--
@provenance st_id="II-II.q23.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "ExcellentissimaVirtutum", "VirtusTheologica", "Fides", "Spes", "InIpsoSistat"]
@english_summary "Charity is the most excellent of all virtues: it surpasses moral and intellectual virtues as theological, and excels faith and hope by attaining God in Himself to rest in Him and enduring in glory."
-/
theorem thm_II_II_q23_a6 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.attingitDeumSecundumSeEtSistat ∧
    M.caritasPermanetInPatria ∧
    M.fidesEtSpesUtAccipiendo ∧
    ¬ M.fidesEtSpesPermanetInPatria ∧
    M.caritasExcellentiorFideEtSpe ∧
    M.caritasExcellentiorAliisVirtutibus ∧
    M.genusVirtutisCaritatis = .theologica := by
  have _hIP := M.ip.bridge_ip_0232_actus_et_ratio_obiecti hB.1.2.1
  rcases hB.2.2.2.1 with ⟨_, _, _, _, _, hGen, _⟩
  rcases hB.2.2.2.2.2.2.1 with ⟨hSist, hPerm, hFSAcc, hFSNPerm, hExcFS, hExcAl⟩
  exact ⟨hSist, hPerm, hFSAcc, hFSNPerm, hExcFS, hExcAl, hGen⟩

/--
@provenance st_id="II-II.q23.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VeraVirtus", "Simpliciter", "SecundumQuid", "VirtusImperfecta", "BonumParticulare", "FinisUltimus"]
@english_summary "No true virtue simpliciter (ordered to the true ultimate end) is possible without charity, whereas an imperfect true virtue secundum quid ordered to a genuine particular good (never to an evil end) can exist without charity."
-/
theorem thm_II_II_q23_a7 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.veraVirtusSimpliciterRequiritCaritatem ∧
    M.veraVirtusAdFinemUltimumRequiritCaritatem ∧
    M.veraVirtusSecundumQuidSineCaritate ∧
    M.veraVirtusSecundumQuidBonumParticulare ∧
    M.ordinataAdFinemMalumExcluditVeramVirtutem ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis := by
  have hIP := M.ip.bridge_ip_0233_distinguo_virtutis hB.1.2.2.1
  rcases hB.2.2.2.2.2.2.2.1 with ⟨hSimp, hUlt, hSec, hPart, hMal⟩
  let P : QualifiedPred Unit RespectusVirtutisVerae := {
    simpliciter := fun _ => ¬ M.veraVirtusSimpliciterRequiritCaritatem
    secundumQuid := fun r _ =>
      match r with
      | .adBonumParticulare => M.veraVirtusSecundumQuidSineCaritate
      | .adFinemUltimumVerum => ¬ M.veraVirtusAdFinemUltimumRequiritCaritatem
  }
  have hDist := hIP.2 P () .adBonumParticulare (fun h => h hSimp) hSec
  exact ⟨hSimp, hUlt, hDist.2, hPart, hMal, hIP.1⟩

/--
@provenance st_id="II-II.q23.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "FormaVirtutum", "FormaExtrinsecaImperans", "Finis", "MaterVirtutum", "RadixVirtutum", "SpeciesPropria"]
@english_summary "Charity is the form of the virtues (their mother and root) as the extrinsic commanding final form ordering all virtuous acts to the ultimate end—neither intrinsic essential form nor exemplary form—while preserving each virtue's proper species."
-/
theorem thm_II_II_q23_a8 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.ordinatActusAdFinemUltimum ∧
    M.estFormaVirtutumSimpliciter ∧
    M.estFormaVirtutumModus .formaExtrinsecaImperans ∧
    ¬ M.estFormaVirtutumModus .formaEssentialisIntrinseca ∧
    ¬ M.estFormaVirtutumModus .formaExemplaris ∧
    M.estMaterEtRadixVirtutum ∧
    M.conservatSpeciemPropriamAliarum ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis := by
  have hIP := M.ip.bridge_ip_0233_distinguo_virtutis hB.1.2.2.1
  rcases hB.2.2.2.2.2.2.2.2.1 with ⟨hOrd, hSimp, hExt, hNInt, hNEx, hMat, hSpec⟩
  exact ⟨hOrd, hSimp, hExt, hNInt, hNEx, hMat, hSpec, hIP.1⟩

/--
@provenance st_id="II-II.q24.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Voluntas", "Subiectum", "AppetitusIntellectivus", "BonumDivinum"]
@english_summary "The will alone (the intellective appetite) is the proper subject of charity, because its object is the intelligible divine good rather than a sensible good or purely cognitive truth; intellect and sensitive appetites are excluded."
-/
theorem thm_II_II_q24_a1 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.obiectumEstBonumDivinumIntelligibile ∧
    M.voluntasEstAppetitusIntellectivus ∧
    M.subiectumCaritatis = .voluntas ∧
    M.subiectumCaritatis ≠ .intellectus ∧
    M.subiectumCaritatis ≠ .appetitusSensitivusConcupiscibilis ∧
    M.subiectumCaritatis ≠ .appetitusSensitivusIrascibilis ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus := by
  have hIP := M.ip.bridge_ip_0241_status_et_modalitas hB.1.2.2.2.1
  rcases hB.2.2.2.2.2.2.2.2.2.1 with ⟨hObj, hVol, hSub⟩
  refine ⟨hObj, hVol, hSub, ?_, ?_, ?_, hIP.1⟩
  · rw [hSub]; intro h; cases h
  · rw [hSub]; intro h; cases h
  · rw [hSub]; intro h; cases h

/--
@provenance st_id="II-II.q24.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Infusio", "DonumGratuitum", "Supernaturalis", "SpiritusSanctus"]
@english_summary "Because charity exceeds the proportion of created nature, it is caused neither by natural principles nor by acquisition through human acts, but solely by divine infusion."
-/
theorem thm_II_II_q24_a2 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.superatProportionemNaturae ∧
    M.causaHabitualisCaritatis = .infusioDivina ∧
    M.causaHabitualisCaritatis ≠ .acquisitioPerActus ∧
    M.causaHabitualisCaritatis ≠ .principiumNaturale ∧
    ¬ M.causaturExNaturalibus ∧
    ¬ M.causaturPerActusAcquisita ∧
    (∀ (O : OrdoModalis) (p : Prop), O.conveniens p → O.possibile p) := by
  have hIP := M.ip.bridge_ip_0241_status_et_modalitas hB.1.2.2.2.1
  rcases hB.2.2.2.2.2.2.2.2.2.2.1 with ⟨hSup, hCau, hNNat, hNAcq⟩
  refine ⟨hSup, hCau, ?_, ?_, hNNat, hNAcq, hIP.2.1⟩
  · rw [hCau]; intro h; cases h
  · rw [hCau]; intro h; cases h

/--
@provenance st_id="II-II.q24.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "MensuraInfusionis", "CapacitasNaturalis", "VoluntasSpiritusSancti", "Dispositio"]
@english_summary "The quantity of infused charity is governed not simpliciter by natural capacity as causal measure, but solely by the free will of the Holy Spirit; only secundum quid does a grace-prepared material disposition accompany infusion (RES_3 -> OBJ_3 distinguished secundum quid)."
-/
theorem thm_II_II_q24_a3 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.mensuraInfusionisCaritatis = .voluntasSpiritusSancti ∧
    M.mensuraInfusionisCaritatis ≠ .capacitasNaturalis ∧
    ¬ M.proportionalisCapacitatiSimpliciter ∧
    ¬ M.proportionalisCapacitatiSecundumQuid .mensuraCausalisSimpliciter ∧
    M.proportionalisCapacitatiSecundumQuid .dispositioMaterialisPerGratiamPraeparata := by
  have hIP := M.ip.bridge_ip_0233_distinguo_virtutis hB.1.2.2.1
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hMen, hNSimp, hNCaus, hDisp⟩
  let P : QualifiedPred Unit RespectusCapacitatis := {
    simpliciter := fun _ => M.proportionalisCapacitatiSimpliciter
    secundumQuid := fun r _ => M.proportionalisCapacitatiSecundumQuid r
  }
  have hDist := hIP.2 P () .dispositioMaterialisPerGratiamPraeparata hNSimp hDisp
  refine ⟨hMen, ?_, hDist.1, hNCaus, hDist.2⟩
  rw [hMen]; intro h; cases h

/--
@provenance st_id="II-II.q24.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Augmentum", "StatusViae", "ComprehensorBeatus", "AppropinquatioSpiritualis", "OrdoModalis"]
@english_summary "A wayfarer's charity in this life can increase by spiritual approach to God (possibile, not necessariumAbsolute), whereas the consummated charity of the blessed in glory does not increase."
-/
theorem thm_II_II_q24_a4 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.statusViatoris ≠ M.statusBeati ∧
    M.augeturInViaPossibile ∧
    M.appropinquatSpiritualiterAdDeum ∧
    ¬ M.augeturInViaNecessariumAbsolute ∧
    ¬ M.augeturInPatriaPossibile ∧
    (∃ (O : OrdoModalis) (p : Prop), O.conveniens p ∧ ¬ O.necessariumAbsolute p) := by
  have hIP := M.ip.bridge_ip_0241_status_et_modalitas hB.1.2.2.2.1
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hSV, hSB, hPoss, hApp, hNNec, hNPat⟩
  refine ⟨?_, hPoss, hApp, hNNec, hNPat, hIP.2.2⟩
  rw [hSV, hSB]
  exact hIP.1

/--
@provenance st_id="II-II.q24.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Augmentum", "Additio", "Intensio", "RadicatioInSubiecto"]
@english_summary "Charity does not increase simpliciter by extensive part-to-part addition of distinct forms, but by intension and deeper radication of the same unified habit in the subject—called addition only secundum quid (RES_1 -> OBJ_1 distinguished secundum quid)."
-/
theorem thm_II_II_q24_a5 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.modusAugmentiCaritatis = .intensioRadicationis ∧
    M.modusAugmentiCaritatis ≠ .additioExtensivaPartium ∧
    ¬ M.augeturPerAdditionemSimpliciter ∧
    ¬ M.augeturPerAdditionemSecundumQuid .additioPropriaPartium ∧
    M.augeturPerAdditionemSecundumQuid .secundumIntensionemEtRadicationem := by
  have hIP := M.ip.bridge_ip_0233_distinguo_virtutis hB.1.2.2.1
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hMod, hNSimp, hNPart, hInt⟩
  let P : QualifiedPred Unit RespectusAugmenti := {
    simpliciter := fun _ => M.augeturPerAdditionemSimpliciter
    secundumQuid := fun r _ => M.augeturPerAdditionemSecundumQuid r
  }
  have hDist := hIP.2 P () .secundumIntensionemEtRadicationem hNSimp hInt
  refine ⟨hMod, ?_, hDist.1, hNPart, hDist.2⟩
  rw [hMod]; intro h; cases h

/--
@provenance st_id="II-II.q24.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "ActusCaritatis", "DispositioAdAugmentum", "MeritumDeCondigno", "ActusRemissus", "Fervor"]
@english_summary "Every act of charity disposes toward and merits increase de condigno; fervid or equal acts cause immediate actual increase, whereas remiss acts do not immediately effect actual increase. (Incidental corporeal-growth simile is isolated under PhysicalCosmologyPremisesII_II_Q23_Q24_DeCaritate.)"
-/
theorem thm_II_II_q24_a6 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.omnisActusDisponitAdAugmentum ∧
    M.omnisActusMereturAugmentumDeCondigno ∧
    M.actusFervidusVelAequalisAugetActualiter ∧
    ¬ M.actusRemissusAugetStatim ∧
    M.fervorExcluditRemissionem ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens := by
  have hIP := M.ip.bridge_ip_0242_causalitas_et_infinitum hB.1.2.2.2.2
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hDisp, hMer, hFerv, hNRem, hExcl⟩
  exact ⟨hDisp, hMer, hFerv, hNRem, hExcl, hIP.1⟩

/--
@provenance st_id="II-II.q24.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AugmentumInInfinitum", "TerminusFormae", "ExParteAgentis", "ExParteSubiecti", "ActusPurus"]
@english_summary "In this life charity admits no fixed upper limit from form, infinite divine agent, or wayfarer's subject: it can grow endlessly through finite degrees (syncategorematic infinity) while never becoming actually infinite in a creature."
-/
theorem thm_II_II_q24_a7 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    ¬ M.habetTerminumAugmenti .exParteFormae ∧
    ¬ M.habetTerminumAugmenti .exParteAgentis ∧
    ¬ M.habetTerminumAugmenti .exParteSubiectiInVia ∧
    ¬ M.potestEsseActuInfinitaInCreatura ∧
    (∀ n : Nat, M.admittitGradumSuperioremFinitumInVia n) ∧
    M.omnisGradusInViaEstFinitus ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) := by
  have hIP := M.ip.bridge_ip_0242_causalitas_et_infinitum hB.1.2.2.2.2
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNTerm, hNInf, hGrad, hFin⟩
  exact ⟨hNTerm .exParteFormae, hNTerm .exParteAgentis, hNTerm .exParteSubiectiInVia,
         hNInf, hGrad, hFin, hIP.2.2⟩

/--
@provenance st_id="II-II.q24.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Perfectio", "StatusViae", "ComprehensorBeatus", "ExclusioContrarii", "ExclusioImpedimenti"]
@english_summary "No creature can love God as infinitely as He is lovable, and perpetual actual loving belongs to the blessed alone; perfection of charity in this life is possible by excluding mortal sin (what is contrary) and hindrances to loving God."
-/
theorem thm_II_II_q24_a8 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    ¬ M.perfectioPossibilisInCreatura .quantumDiligibilis ∧
    ¬ M.perfectioPossibilisInVia .semperActuInDeum ∧
    M.perfectioPossibilisInVia .exclusioContrarii ∧
    M.perfectioPossibilisInVia .exclusioImpedimenti ∧
    M.comprehensorHabetSemperActu ∧
    M.statusViatoris ≠ M.statusBeati := by
  have hIP := M.ip.bridge_ip_0241_status_et_modalitas hB.1.2.2.2.1
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hSV, hSB, _, _, _, _⟩
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNQuant, hNSemp, hExC, hExI, hComp⟩
  refine ⟨hNQuant, hNSemp, hExC, hExI, hComp, ?_⟩
  rw [hSV, hSB]
  exact hIP.1

/--
@provenance st_id="II-II.q24.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Incipientes", "Proficientes", "Perfecti", "Studium", "Conveniens"]
@english_summary "Charity in this life is fittingly (convenienter, not by absolute necessity) divided into three ordered degrees—beginners, proficient, and perfect—distinguished injectively by resisting sin, progressing in good, and adhering to God."
-/
theorem thm_II_II_q24_a9 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.divisioTresGradusConveniens ∧
    ¬ M.divisioTresGradusNecessariaAbsolute ∧
    M.studiumDefinitumProGradu .incipientes ∧
    M.studiumDefinitumProGradu .proficientes ∧
    M.studiumDefinitumProGradu .perfecti ∧
    (∀ g1 g2 : GradusCaritatis, g1 ≠ g2 → studiumProGradu g1 ≠ studiumProGradu g2) ∧
    M.omnisViatorCumCaritateInAliquoGradu ∧
    (∃ (O : OrdoModalis) (p : Prop), O.conveniens p ∧ ¬ O.necessariumAbsolute p) := by
  have hIP := M.ip.bridge_ip_0241_status_et_modalitas hB.1.2.2.2.1
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hConv, hNNec, hSt, hAll⟩
  exact ⟨hConv, hNNec, hSt .incipientes, hSt .proficientes, hSt .perfecti,
         studiumProGradu_injective, hAll, hIP.2.2⟩

/--
@provenance st_id="II-II.q24.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Diminutio", "PerSe", "PerAccidens", "PeccatumVeniale", "PraeterLegem", "Dispositive"]
@english_summary "Charity cannot decrease per se or habitually through venial sin (which is praeter legem, not contra legem); it decreases only per accidens and dispositively secundum quid in this life through venial sin or cessation of acts (RES_2 -> OBJ_2 distinguished secundum quid)."
-/
theorem thm_II_II_q24_a10 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    ¬ M.minuiturModusPossibilis CausalitasModus.perSe ∧
    M.minuiturModusPossibilis CausalitasModus.perAccidens ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    ¬ M.minuiturPerSeSimpliciter ∧
    ¬ M.minuiturSecundumQuid .diminutioDirectaHabitus ∧
    M.minuiturSecundumQuid .dispositivePerVenialeVelCessationem ∧
    ¬ M.venialeMinuitHabitualiter ∧
    M.venialeRelatioAdLegem = .praeterLegem ∧
    M.venialeRelatioAdLegem ≠ .contraLegem ∧
    M.cessatioVelVenialeDisponitInVia := by
  have hIP233 := M.ip.bridge_ip_0233_distinguo_virtutis hB.1.2.2.1
  have hIP242 := M.ip.bridge_ip_0242_causalitas_et_infinitum hB.1.2.2.2.2
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with
    ⟨hNPerSe, hPerAcc, hNSimp, hNDir, hDisp, hNHab, hRel, hCess⟩
  let P : QualifiedPred Unit RespectusDiminutionis := {
    simpliciter := fun _ => M.minuiturPerSeSimpliciter
    secundumQuid := fun r _ => M.minuiturSecundumQuid r
  }
  have hDist := hIP233.2 P () .dispositivePerVenialeVelCessationem hNSimp hDisp
  refine ⟨hNPerSe, hPerAcc, hIP242.1, hDist.1, hNDir, hDist.2, hNHab, hRel, ?_, hCess⟩
  rw [hRel]; intro h; cases h

/--
@provenance st_id="II-II.q24.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AmissioCaritatis", "SpiritusSanctus", "StatusViae", "ComprehensorBeatus", "LiberumArbitrium"]
@english_summary "Charity is never lost from the Holy Spirit (Who never withdraws it without human fault) or from its own nature; it cannot be lost by the blessed who see the divine essence, but can be lost by a wayfarer due to mutable free choice."
-/
theorem thm_II_II_q24_a11 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    ¬ M.amittiturExParteSpiritusSancti ∧
    ¬ M.deusSubtrahitSineCulpa ∧
    ¬ M.amittiturExParteNaturaeCaritatis ∧
    M.comprehensorVidetEssentiamDivinam ∧
    ¬ M.amittiturInPatriaPossibile ∧
    M.viatorHabetLiberumArbitriumMutabile ∧
    ¬ M.viatorVidetEssentiamDivinam ∧
    M.amittiturInViaPossibile ∧
    M.statusViatoris ≠ M.statusBeati := by
  have hIP := M.ip.bridge_ip_0241_status_et_modalitas hB.1.2.2.2.1
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hSV, hSB, _, _, _, _⟩
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with
    ⟨hNSp, hNCulp, hNNat, hCompV, hNPat, hMut, hNViaV, hViaP⟩
  refine ⟨hNSp, hNCulp, hNNat, hCompV, hNPat, hMut, hNViaV, hViaP, ?_⟩
  rw [hSV, hSB]
  exact hIP.1

/--
@provenance st_id="II-II.q24.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "PeccatumMortale", "PeccatumVeniale", "ContraLegem", "Contrarium", "AmissioTotalis", "DirectResp"]
@english_summary "One mortal sin (contra legem and directly contrary to charity) removes the infused habit totally without requiring multiple acts—unlike acquired habits that resist one contrary act—while venial sin (praeter legem) does not remove charity. Encodes the non-bijective Disputatio map (5 OBJ, 1 SC, 4 RES, DirectResp: OBJ_3, RES_3 -> OBJ_4, RES_4 -> OBJ_5)."
-/
theorem thm_II_II_q24_a12 (M : II_II_Q23_Q24_DeCaritateState) (hB : RespondeoBody M) :
    M.peccatumMortaleRelatioAdLegem = .contraLegem ∧
    M.peccatumMortaleRelatioAdLegem ≠ M.venialeRelatioAdLegem ∧
    M.peccatumMortaleContrariumCaritati ∧
    M.peccatumMortaleDistinctumAVeniali ∧
    M.unumPeccatumMortaleTollitCaritatemTotaliter ∧
    ¬ M.requiritPluraPeccataMortalia ∧
    ¬ M.peccatumVenialeContrariumCaritati ∧
    ¬ M.peccatumVenialeTollitCaritatem ∧
    M.habitusAcquisitusResistitUniContrario ∧
    M.q24a12SedContra ∧
    M.q24a12Articulus = ⟨"II-II.q24.a12"⟩ ∧
    M.q24a12Regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE ∧
    M.q24a12Ledger .obj1 = (some .res1, .distinguishedSecundumQuid) ∧
    M.q24a12Ledger .obj2 = (some .res2, .refutedPremise) ∧
    M.q24a12Ledger .obj3 = (none, .directInRespondeo) ∧
    M.q24a12Ledger .obj4 = (some .res3, .refutedPremise) ∧
    M.q24a12Ledger .obj5 = (some .res4, .refutedPremise) ∧
    (∀ r : ResQ24A12, (M.q24a12Ledger .obj3).1 ≠ some r) ∧
    (∃ o : ObjQ24A12, (M.q24a12Ledger o).1 = none) ∧
    (∀ r : ResQ24A12, ∃ o : ObjQ24A12, (M.q24a12Ledger o).1 = some r) := by
  have _hIP := M.ip.bridge_ip_0242_causalitas_et_infinitum hB.1.2.2.2.2
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨_, _, _, _, _, _, hVenRel, _⟩
  rcases hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2 with
    ⟨hMRel, hMCon, hMDist, hToll, hNPlur, hVNCon, hVNToll, hAcq, hDisp⟩
  rcases hDisp with ⟨hSC, hArt, hReg, hLed⟩
  have h1 : M.q24a12Ledger .obj1 = (some .res1, .distinguishedSecundumQuid) := hLed .obj1
  have h2 : M.q24a12Ledger .obj2 = (some .res2, .refutedPremise) := hLed .obj2
  have h3 : M.q24a12Ledger .obj3 = (none, .directInRespondeo) := hLed .obj3
  have h4 : M.q24a12Ledger .obj4 = (some .res3, .refutedPremise) := hLed .obj4
  have h5 : M.q24a12Ledger .obj5 = (some .res4, .refutedPremise) := hLed .obj5
  refine ⟨hMRel, ?_, hMCon, hMDist, hToll, hNPlur, hVNCon, hVNToll, hAcq,
          hSC, hArt, hReg, h1, h2, h3, h4, h5, ?_, ?_, ?_⟩
  · rw [hMRel, hVenRel]; intro h; cases h
  · intro r
    rw [h3]
    exact disputatioMapQ24A12_obj3_unmapped r
  · exact ⟨.obj3, by rw [h3]⟩
  · intro r
    rcases disputatioMapQ24A12_non_bijective.2.1 r with ⟨o, ho⟩
    exact ⟨o, by rw [hLed o]; exact ho⟩

end FormalSumma.Adjudicated.II_II_Q23_Q24_DeCaritate
