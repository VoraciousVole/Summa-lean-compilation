import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics

/-!
Pure specification-only Lean 4 module formalizing *Summa Theologiae* II-II,
qq. 23-24 (*De Caritate*, 20 articles, register `S3_ACTION_LAW_VIRTUE`).
Includes explicit non-bijective *Disputatio* encoding for `II-II.q24.a12`.
-/
namespace FormalSumma.BlindB.II_II_Q23_Q24_DeCaritate

open FormalSumma.Kernel

/-- Distinction between love of concupiscence and love of friendship (`ST II-II, q. 23, a. 1`). -/
inductive SpeciesAmoris where
  | amorConcupiscentiae
  | amorAmicitiae
  deriving DecidableEq, Repr

/-- Respects qualifying `amicitia` with God (`ST II-II, q. 23, a. 1, ad 1`). -/
inductive RespectusAmicitiae where
  | conversatioSensibilis
  | communicatioBeatitudinisDivinae
  deriving DecidableEq, Repr

/-- Classification of virtues relative to rule and object (`ST II-II, q. 23, aa. 3-4, 6`). -/
inductive OrdoVirtutis where
  | moralis
  | intellectualis
  | theologica
  deriving DecidableEq, Repr

/-- Material objects embraced under the single formal ratio of charity (`ST II-II, q. 23, a. 5`). -/
inductive ObiectumMaterialeCaritatis where
  | deusIpse
  | proximus
  | suiIpsius
  | inimicus
  | corpusProprium
  deriving DecidableEq, Repr

/-- Qualification distinguishing true virtue unqualifiedly vs. relative to a particular good (`ST II-II, q. 23, a. 7`). -/
inductive RespectusVirtutisVerae where
  | adBonumParticulare
  | adFinemUltimumVerum
  deriving DecidableEq, Repr

/-- Sense in which charity is called the form of all virtues (`ST II-II, q. 23, a. 8`). -/
inductive ModusFormaeVirtutis where
  | formaEssentialisIntrinseca
  | formaExemplaris
  | formaImperansFinalis
  deriving DecidableEq, Repr

/-- Qualification distinguishing causal measure vs. material disposition in infusion (`ST II-II, q. 24, a. 3, ad 3`). -/
inductive RespectusInfusionis where
  | mensuraCausalisSimpliciter
  | dispositioMaterialis
  deriving DecidableEq, Repr

/-- Mode of formal increase separating extensive addition from intensive radication (`ST II-II, q. 24, a. 5`). -/
inductive ModusAugmenti where
  | additioExtensivaPartium
  | intensioRadicationisInSubiecto
  deriving DecidableEq, Repr

/-- Qualification separating literal part-addition from improper intensive augmentation (`ST II-II, q. 24, a. 5, ad 1`). -/
inductive RespectusAugmenti where
  | additioPropriaPartium
  | augmentumIntensionisImproprie
  deriving DecidableEq, Repr

/-- Three sources from which a limit (*terminus*) to the increase of a form might arise (`ST II-II, q. 24, a. 7`). -/
inductive PrincipiumTermini where
  | exParteFormae
  | exParteAgentis
  | exParteSubiecti
  deriving DecidableEq, Repr

/-- Levels of perfection of charity (`ST II-II, q. 24, a. 8`). -/
inductive GradusPerfectionisCaritatis where
  | exParteObiectiInfinita
  | exParteDiligentisActualisSemper
  | exParteDiligentisViaExclusioMortalis
  | exParteDiligentisViaExclusioImpedimentorum
  deriving DecidableEq, Repr

/-- Three spiritual degrees of charity in the wayfarer (`ST II-II, q. 24, a. 9`). -/
inductive GradusCaritatis where
  | incipientes
  | proficientes
  | perfecti
  deriving DecidableEq, Repr

/-- Qualification separating direct diminution of the habit from indirect disposition (`ST II-II, q. 24, a. 10, ad 2`). -/
inductive RespectusDiminutionis where
  | diminutioDirectaHabitus
  | dispositioIndirectaPerPeccatumVeniale
  deriving DecidableEq, Repr

/-- Relation of an act of sin to the divine law (`ST II-II, q. 24, aa. 10, 12`). -/
inductive RelatioAdLegem where
  | praeterLegem
  | contraLegem
  deriving DecidableEq, Repr

/-- Reply classification tag matching the *Disputatio* map of the packet. -/
inductive ModusResponsionis where
  | distinguishedSecundumQuid
  | refutedPremise
  | directRespondeo
  deriving DecidableEq, Repr

/-- The 5 objections of `II-II.q24.a12` (`5 OBJ, 1 SC, 4 RES`, `DirectResp: OBJ_3`). -/
inductive Obj_q24_a12 where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  deriving DecidableEq, Repr

/-- The 4 explicit replies of `II-II.q24.a12` (index-shifted past `OBJ_3`). -/
inductive Res_q24_a12 where
  | res1
  | res2
  | res3
  | res4
  deriving DecidableEq, Repr

/-- Non-bijective *Disputatio* correspondence table for `II-II.q24.a12`. -/
def disputatioMap_q24_a12 : Obj_q24_a12 → Option Res_q24_a12 × ModusResponsionis
  | .obj1 => (some .res1, .distinguishedSecundumQuid)
  | .obj2 => (some .res2, .refutedPremise)
  | .obj3 => (none,      .directRespondeo)
  | .obj4 => (some .res3, .refutedPremise)
  | .obj5 => (some .res4, .refutedPremise)

/-- Core specification interface for *De Caritate* (`ST II-II, qq. 23-24`). -/
structure SpecII_II_Q23_Q24_DeCaritate (U : Type) where
  ontologia                    : OntologiaPrima U
  ordoModalis                  : OrdoModalis
  -- Distinguished entities
  deus                         : U
  spiritusSanctus              : U
  caritas                      : U
  fides                        : U
  spes                         : U
  bonumDivinum                 : U
  voluntas                     : U
  intellectus                  : U
  appetitusSensitivus          : U
  -- Agents, states, acts, and habits
  estCreaturaRationalis        : U → Prop
  statusCreature               : U → StatusViae
  estActusHumanus              : U → Prop
  genusActus                   : U → GenusActus
  estHabitus                   : U → Prop
  estVirtus                    : U → Prop
  ordoVirtutis                 : U → OrdoVirtutis
  estVirtusSpecialis           : U → Prop
  estVirtusUna                 : U → Prop
  obiectumFormale              : U → U
  attigitDeumSecundumSe        : U → Prop
  attigitDeumUtAccipiendo      : U → Prop
  permanetInPatria             : U → Prop
  excellentior                 : U → U → Prop
  mediumVirtutis               : U → MediumVirtutis
  -- Friendship & love (q. 23, a. 1)
  speciesAmoris                : U → SpeciesAmoris
  amorBenevolentiae            : U → Prop
  redamatio                    : U → Prop
  communicatioBeatitudinis     : U → Prop
  estAmicitia                  : QualifiedPred U RespectusAmicitiae
  -- Created habit vs. uncreated Spirit (q. 23, a. 2)
  estAliquidCreatumInAnima     : U → Prop
  movetAnimamVoluntarie        : U → U → Prop
  principiumIntrinsecumActus   : U → Prop
  -- Virtue, rule, unity, form (q. 23, aa. 3-8)
  regulaturRegulaDebita        : U → Prop
  regulaSupremaDivina          : U → Prop
  ratioFormalisAmandi          : ObiectumMaterialeCaritatis → U
  estVirtusVera                : QualifiedPred U RespectusVirtutisVerae
  ordinatAdFinemUltimum        : U → U → Prop
  ordinatAdBonumParticulare    : U → Prop
  habetCaritatem               : U → Prop
  estFormaVirtutum             : ModusFormaeVirtutis → U → Prop
  conservatSpeciemPropriam     : U → Prop
  -- Subject, infusion, natural capacity (q. 24, aa. 1-3)
  subiectumHabitus             : U → U → Prop
  estAppetitusIntellectivus    : U → Prop
  estAppetitusSensitivus       : U → Prop
  estNaturaeSupernaturalis     : U → Prop
  causaturNaturaliter          : U → Prop
  causaturPerInfusionemDivinam : U → Prop
  capacitasNaturalis           : U → Prop
  mensuraInfusionis            : QualifiedPred U RespectusInfusionis
  voluntasDivinaMensura        : U → Prop
  -- Increase of charity (q. 24, aa. 4-7)
  potestAugeri                 : U → Prop
  estGradusFinitusInVia        : U → Prop
  intensior                    : U → U → Prop
  actualiterInfinitus          : U → Prop
  modusAugmenti                : U → ModusAugmenti
  qualificatioAugmenti         : QualifiedPred U RespectusAugmenti
  estActusCaritatis            : U → Prop
  disponitAdAugmentum          : U → Prop
  mereturAugmentumDeCondigno   : U → Prop
  augetActualiterStatim        : U → Prop
  habetTerminumAugmenti        : PrincipiumTermini → U → Prop
  -- Perfection & three degrees (q. 24, aa. 8-9)
  realisatPerfectionem         : GradusPerfectionisCaritatis → U → Prop
  gradusSpiritualis            : U → GradusCaritatis
  studiumPrincipale            : GradusCaritatis → Prop
  -- Decrease, loss, mortal sin (q. 24, aa. 10-12)
  estPeccatumVeniale           : U → Prop
  estPeccatumMortale           : U → Prop
  relatioLegis                 : U → RelatioAdLegem
  qualificatioDiminutionis     : QualifiedPred U RespectusDiminutionis
  directeDiminuitCaritatem     : U → Prop
  potestAmittereCaritatem      : U → Prop
  liberumArbitriumMutabile     : U → Prop
  videtEssentiamDivinam        : U → Prop
  deusSubtrahitSineCulpa       : U → Prop
  contrariumCaritati           : U → Prop
  tollitCaritatemTotaliter     : U → U → Prop
  requiritPluralitatemActuum   : U → Prop
  habitusAcquisitusResistitUni : Prop
  -- Disputatio marker for II-II.q24.a12
  sedContra_q24_a12            : Prop

/-!
@provenance st_id="II-II.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorAmicitiae", "AmorConcupiscentiae", "Benevolentia", "Redamatio", "Communicatio", "Beatitudo"]
@english_summary "Charity is friendship of man for God, combining benevolent love, mutuality, and fellowship in divine beatitude, qualified against merely sensible conversation."
-/
def thesis_II_II_q23_a1 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.speciesAmoris S.caritas = SpeciesAmoris.amorAmicitiae ∧
  S.amorBenevolentiae S.caritas ∧
  S.redamatio S.caritas ∧
  S.communicatioBeatitudinis S.caritas ∧
  S.estAmicitia.simpliciter S.caritas ∧
  S.estAmicitia.secundumQuid RespectusAmicitiae.communicatioBeatitudinisDivinae S.caritas ∧
  ¬ S.estAmicitia.secundumQuid RespectusAmicitiae.conversatioSensibilis S.caritas

/-!
@provenance st_id="II-II.q23.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AliquidCreatumInAnima", "SpiritusSanctus", "AccidensInhaerens", "ActusPurus", "Habitus"]
@english_summary "Charity is something created in the soul—an inherent accidental habit—distinct from the uncreated Holy Spirit Who moves the will voluntarily through it."
-/
def thesis_II_II_q23_a2 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.ontologia.gradus S.spiritusSanctus = GradusEntis.actusPurusDeus ∧
  S.ontologia.gradus S.caritas = GradusEntis.accidensInhaerens ∧
  S.ontologia.inhaerentiaActualis S.caritas ∧
  S.caritas ≠ S.spiritusSanctus ∧
  S.estAliquidCreatumInAnima S.caritas ∧
  S.estHabitus S.caritas ∧
  S.movetAnimamVoluntarie S.spiritusSanctus S.caritas ∧
  S.principiumIntrinsecumActus S.caritas

/-!
@provenance st_id="II-II.q23.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Virtus", "VirtusTheologica", "ActusHumanus", "RegulaDebita", "RegulaDivina"]
@english_summary "Because human acts are good as regulated by their due rule and charity attains God Himself as supreme rule, charity is a true theological virtue."
-/
def thesis_II_II_q23_a3 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.estVirtus S.caritas ∧
  S.ordoVirtutis S.caritas = OrdoVirtutis.theologica ∧
  S.regulaturRegulaDebita S.caritas ∧
  S.regulaSupremaDivina S.caritas ∧
  S.obiectumFormale S.caritas = S.bonumDivinum ∧
  (∀ x, S.estActusCaritatis x → S.genusActus x = GenusActus.actusHumanus ∧ S.estActusHumanus x)

/-!
@provenance st_id="II-II.q23.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "VirtusSpecialis", "ObiectumFormale", "BonumDivinum", "Fides", "Spes"]
@english_summary "Since acts and habits are specified by their formal objects and charity has divine goodness as its proper object of friendship, charity is a special virtue distinct from faith and hope."
-/
def thesis_II_II_q23_a4 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.estVirtusSpecialis S.caritas ∧
  S.obiectumFormale S.caritas = S.bonumDivinum ∧
  S.caritas ≠ S.fides ∧
  S.caritas ≠ S.spes ∧
  S.fides ≠ S.spes ∧
  S.ordoVirtutis S.fides = OrdoVirtutis.theologica ∧
  S.ordoVirtutis S.spes = OrdoVirtutis.theologica

/-!
@provenance st_id="II-II.q23.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "UnitasVirtutis", "RatioFormalisObiecti", "BonumDivinum", "Proximus"]
@english_summary "Charity is one single virtue because God, neighbor, self, enemies, and one's body are all loved under the single formal ratio of divine goodness."
-/
def thesis_II_II_q23_a5 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.estVirtusUna S.caritas ∧
  (∀ m : ObiectumMaterialeCaritatis, S.ratioFormalisAmandi m = S.bonumDivinum)

/-!
@provenance st_id="II-II.q23.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "ExcellentiaVirtutum", "VirtusTheologica", "Fides", "Spes", "StatusViae"]
@english_summary "Charity is the most excellent of all virtues: theological virtues exceed moral and intellectual virtues, and charity excels faith and hope by attaining God in Himself and remaining in glory."
-/
def thesis_II_II_q23_a6 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.attigitDeumSecundumSe S.caritas ∧
  S.permanetInPatria S.caritas ∧
  S.attigitDeumUtAccipiendo S.fides ∧
  S.attigitDeumUtAccipiendo S.spes ∧
  ¬ S.permanetInPatria S.fides ∧
  ¬ S.permanetInPatria S.spes ∧
  S.excellentior S.caritas S.fides ∧
  S.excellentior S.caritas S.spes ∧
  (∀ v, S.estVirtus v → v ≠ S.caritas → S.excellentior S.caritas v)

/-!
@provenance st_id="II-II.q23.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusVera", "Simpliciter", "SecundumQuid", "FinisUltimus", "BonumParticulare", "Caritas"]
@english_summary "Without charity, true virtue unqualifiedly (ordered to the ultimate true end) is impossible, though true virtue in a restricted respect (ordered to a particular genuine good) can exist."
-/
def thesis_II_II_q23_a7 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  (∀ a, S.estCreaturaRationalis a → ¬ S.habetCaritatem a →
    ¬ S.estVirtusVera.simpliciter a ∧
    ¬ S.estVirtusVera.secundumQuid RespectusVirtutisVerae.adFinemUltimumVerum a) ∧
  (∃ a, S.estCreaturaRationalis a ∧ ¬ S.habetCaritatem a ∧
    S.ordinatAdBonumParticulare a ∧
    S.estVirtusVera.secundumQuid RespectusVirtutisVerae.adBonumParticulare a)

/-!
@provenance st_id="II-II.q23.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["FormaVirtutum", "Finis", "Imperium", "SpeciesPropria", "Caritas"]
@english_summary "Charity is the form of the virtues not intrinsically or exemplarily, but as the commanding final form ordering all virtuous acts to the ultimate end while preserving each virtue's proper species."
-/
def thesis_II_II_q23_a8 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.estFormaVirtutum ModusFormaeVirtutis.formaImperansFinalis S.caritas ∧
  ¬ S.estFormaVirtutum ModusFormaeVirtutis.formaEssentialisIntrinseca S.caritas ∧
  ¬ S.estFormaVirtutum ModusFormaeVirtutis.formaExemplaris S.caritas ∧
  (∀ v, S.estVirtus v → S.ordinatAdFinemUltimum S.caritas v ∧ S.conservatSpeciemPropriam v)

/-!
@provenance st_id="II-II.q24.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["SubiectumCaritatis", "Voluntas", "AppetitusIntellectivus", "AppetitusSensitivus", "BonumDivinum"]
@english_summary "The will (intellective appetite), not the sensitive appetite nor the intellect, is the proper subject of charity because its object is the intelligible divine good."
-/
def thesis_II_II_q24_a1 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.estAppetitusIntellectivus S.voluntas ∧
  S.estAppetitusSensitivus S.appetitusSensitivus ∧
  S.subiectumHabitus S.caritas S.voluntas ∧
  ¬ S.subiectumHabitus S.caritas S.appetitusSensitivus ∧
  ¬ S.subiectumHabitus S.caritas S.intellectus

/-!
@provenance st_id="II-II.q24.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Infusio", "Caritas", "Supernaturalis", "AmicitiaDei", "SpiritusSanctus"]
@english_summary "Because charity is friendship with God based on sharing supernatural beatitude, it cannot arise naturally or by acquisition, but is caused in us solely by divine infusion."
-/
def thesis_II_II_q24_a2 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.estNaturaeSupernaturalis S.caritas ∧
  ¬ S.causaturNaturaliter S.caritas ∧
  S.causaturPerInfusionemDivinam S.caritas

/-!
@provenance st_id="II-II.q24.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MensuraInfusionis", "CapacitasNaturalis", "VoluntasDivina", "DispositioMaterialis", "SecundumQuid"]
@english_summary "Charity is not infused in proportion to natural capacity as its causal measure, since its proper measure is the free divine will; natural disposition can serve only dispositively in a restricted respect."
-/
def thesis_II_II_q24_a3 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.voluntasDivinaMensura S.caritas ∧
  ¬ S.mensuraInfusionis.simpliciter S.caritas ∧
  ¬ S.mensuraInfusionis.secundumQuid RespectusInfusionis.mensuraCausalisSimpliciter S.caritas ∧
  S.mensuraInfusionis.secundumQuid RespectusInfusionis.dispositioMaterialis S.caritas

/-!
@provenance st_id="II-II.q24.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AugmentumCaritatis", "StatusViae", "InVia", "ComprehensorBeatus", "MotusAdFinem"]
@english_summary "The charity of a wayfarer can increase as the soul draws closer to God its end, whereas the charity of the blessed in glory is already consummated."
-/
def thesis_II_II_q24_a4 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  (∀ a, S.estCreaturaRationalis a → S.statusCreature a = StatusViae.inVia →
    S.habetCaritatem a → S.potestAugeri a) ∧
  (∀ a, S.estCreaturaRationalis a → S.statusCreature a = StatusViae.comprehensorBeatus →
    ¬ S.potestAugeri a)

/-!
@provenance st_id="II-II.q24.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Augmentum", "Additio", "Intensio", "RadicatioInSubiecto", "FormaSimplex", "SecundumQuid"]
@english_summary "Charity does not increase by quantitative addition of part to part, but by intensification—deeper radication of the same simple form in the subject—and is called addition only improperly."
-/
def thesis_II_II_q24_a5 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.modusAugmenti S.caritas = ModusAugmenti.intensioRadicationisInSubiecto ∧
  S.modusAugmenti S.caritas ≠ ModusAugmenti.additioExtensivaPartium ∧
  ¬ S.qualificatioAugmenti.simpliciter S.caritas ∧
  ¬ S.qualificatioAugmenti.secundumQuid RespectusAugmenti.additioPropriaPartium S.caritas ∧
  S.qualificatioAugmenti.secundumQuid RespectusAugmenti.augmentumIntensionisImproprie S.caritas

/-!
@provenance st_id="II-II.q24.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusCaritatis", "DispositioAdAugmentum", "MeritumDeCondigno", "AugmentumActuale"]
@english_summary "Every act of charity disposes toward and merits an increase of charity, yet does not immediately produce an actual increase at every single act."
-/
def thesis_II_II_q24_a6 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  (∀ x, S.estActusCaritatis x → S.disponitAdAugmentum x ∧ S.mereturAugmentumDeCondigno x) ∧
  (∃ x, S.estActusCaritatis x ∧ ¬ S.augetActualiterStatim x)

/-!
@provenance st_id="II-II.q24.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AugmentumInInfinitum", "TerminusFormae", "ExParteFormae", "ExParteAgentis", "ExParteSubiecti"]
@english_summary "In this life charity has no fixed upper limit from form, agent, or subject: it can always grow to a greater finite degree (syncategorematic infinity) without ever becoming actually infinite."
-/
def thesis_II_II_q24_a7 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ¬ S.habetTerminumAugmenti PrincipiumTermini.exParteFormae S.caritas ∧
  ¬ S.habetTerminumAugmenti PrincipiumTermini.exParteAgentis S.caritas ∧
  ¬ S.habetTerminumAugmenti PrincipiumTermini.exParteSubiecti S.caritas ∧
  (∀ g, S.estGradusFinitusInVia g → ∃ g', S.estGradusFinitusInVia g' ∧ S.intensior g' g) ∧
  (¬ ∃ g, S.estGradusFinitusInVia g ∧ S.actualiterInfinitus g)

/-!
@provenance st_id="II-II.q24.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerfectioCaritatis", "StatusViae", "ComprehensorBeatus", "ExParteObiecti", "ExParteDiligentis"]
@english_summary "Infinite perfection on the part of the divine object is impossible for creatures, and perpetual actual loving belongs to glory; perfection of charity in this life consists in excluding mortal sin and impediments to loving God."
-/
def thesis_II_II_q24_a8 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  (∀ a, S.estCreaturaRationalis a →
    ¬ S.ordoModalis.possibile (S.realisatPerfectionem GradusPerfectionisCaritatis.exParteObiectiInfinita a)) ∧
  (∀ a, S.estCreaturaRationalis a → S.statusCreature a = StatusViae.inVia →
    ¬ S.ordoModalis.possibile (S.realisatPerfectionem GradusPerfectionisCaritatis.exParteDiligentisActualisSemper a) ∧
    S.ordoModalis.possibile (S.realisatPerfectionem GradusPerfectionisCaritatis.exParteDiligentisViaExclusioMortalis a) ∧
    S.ordoModalis.possibile (S.realisatPerfectionem GradusPerfectionisCaritatis.exParteDiligentisViaExclusioImpedimentorum a))

/-!
@provenance st_id="II-II.q24.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["GradusCaritatis", "Incipientes", "Proficientes", "Perfecti", "AugmentumSpirituale"]
@english_summary "Charity in this life is rightly distinguished into three ordered degrees—beginners, proficient, and perfect—according to the soul's principal spiritual pursuit."
-/
def thesis_II_II_q24_a9 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.studiumPrincipale GradusCaritatis.incipientes ∧
  S.studiumPrincipale GradusCaritatis.proficientes ∧
  S.studiumPrincipale GradusCaritatis.perfecti ∧
  (∀ a, S.estCreaturaRationalis a → S.habetCaritatem a →
    S.gradusSpiritualis a = GradusCaritatis.incipientes ∨
    S.gradusSpiritualis a = GradusCaritatis.proficientes ∨
    S.gradusSpiritualis a = GradusCaritatis.perfecti)

/-!
@provenance st_id="II-II.q24.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["DiminutioCaritatis", "PeccatumVeniale", "PraeterLegem", "ContraLegem", "DispositioIndirecta"]
@english_summary "Charity cannot decrease directly in its habit by venial sin (which is beside, not contrary to, the law), though venial sin indirectly disposes toward weakening fervor and falling into mortal sin."
-/
def thesis_II_II_q24_a10 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ¬ S.qualificatioDiminutionis.simpliciter S.caritas ∧
  ¬ S.qualificatioDiminutionis.secundumQuid RespectusDiminutionis.diminutioDirectaHabitus S.caritas ∧
  S.qualificatioDiminutionis.secundumQuid RespectusDiminutionis.dispositioIndirectaPerPeccatumVeniale S.caritas ∧
  (∀ pv, S.estPeccatumVeniale pv →
    S.relatioLegis pv = RelatioAdLegem.praeterLegem ∧ ¬ S.directeDiminuitCaritatem pv)

/-!
@provenance st_id="II-II.q24.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AmissioCaritatis", "InhabitatioSpiritusSancti", "StatusViae", "ComprehensorBeatus", "LiberumArbitrium"]
@english_summary "Charity cannot be lost by the blessed who see God's essence, but can be lost in this life owing to the mutability of free choice—never through God withdrawing charity without human fault."
-/
def thesis_II_II_q24_a11 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  (∀ a, S.estCreaturaRationalis a → S.statusCreature a = StatusViae.comprehensorBeatus →
    S.videtEssentiamDivinam a ∧ ¬ S.potestAmittereCaritatem a) ∧
  (∀ a, S.estCreaturaRationalis a → S.statusCreature a = StatusViae.inVia →
    S.habetCaritatem a →
      S.liberumArbitriumMutabile a ∧
      ¬ S.videtEssentiamDivinam a ∧
      S.potestAmittereCaritatem a ∧
      ¬ S.deusSubtrahitSineCulpa a)

/-!
@provenance st_id="II-II.q24.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "ContraLegem", "Contrarium", "AmissioTotalis", "HabitusInfusus", "DisputatioNonBijectiva"]
@english_summary "One mortal sin is directly contrary to charity and removes the infused habit completely (unlike acquired habits that resist a single contrary act). Non-bijective Disputatio: 5 objections, 1 sed contra, 4 replies, with OBJ_3 answered directly in the respondeo and RES_3/RES_4 shifted to OBJ_4/OBJ_5."
-/
def thesis_II_II_q24_a12 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.sedContra_q24_a12 ∧
  S.habitusAcquisitusResistitUni ∧
  ¬ S.requiritPluralitatemActuum S.caritas ∧
  (∀ a pm, S.estCreaturaRationalis a → S.statusCreature a = StatusViae.inVia →
    S.habetCaritatem a → S.estPeccatumMortale pm →
      S.relatioLegis pm = RelatioAdLegem.contraLegem ∧
      S.contrariumCaritati pm ∧
      S.tollitCaritatemTotaliter a pm) ∧
  disputatioMap_q24_a12 .obj1 = (some .res1, .distinguishedSecundumQuid) ∧
  disputatioMap_q24_a12 .obj2 = (some .res2, .refutedPremise) ∧
  disputatioMap_q24_a12 .obj3 = (none,      .directRespondeo) ∧
  disputatioMap_q24_a12 .obj4 = (some .res3, .refutedPremise) ∧
  disputatioMap_q24_a12 .obj5 = (some .res4, .refutedPremise) ∧
  (∃ o : Obj_q24_a12, ∀ r : Res_q24_a12, (disputatioMap_q24_a12 o).1 ≠ some r)

end FormalSumma.BlindB.II_II_Q23_Q24_DeCaritate
