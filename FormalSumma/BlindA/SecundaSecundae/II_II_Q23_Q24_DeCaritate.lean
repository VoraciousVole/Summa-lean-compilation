import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw

/-
BlindA pure specification-only formalization of ST II-II, qq. 23-24 (De Caritate).
Authorship: AUTHENTIC_ST | Register: S3_ACTION_LAW_VIRTUE | Articles: 20
Non-bijective Disputatio article encoded explicitly: II-II.q24.a12
-/
namespace FormalSumma.BlindA.II_II_Q23_Q24_DeCaritate

open FormalSumma.Kernel

/-- Genus of operative virtue distinguishing theological, moral, and intellectual virtues. -/
inductive GenusVirtutis where
  | theologica
  | moralis
  | intellectualis
  deriving DecidableEq, Repr

/-- Respects of friendship relevant to charity (`ST II-II, q. 23, a. 1`). -/
inductive RespectusCaritatis where
  | communicatioDivina
  | aequalitasNaturae
  | amorConcupiscentiae
  deriving DecidableEq, Repr

/-- Canonical proper object category of charity (`ST II-II, q. 23, a. 4`). -/
inductive ObiectumVirtutis where
  | bonumDivinumBeatificum
  | bonumParticulareSensibile
  | verumIntelligibile
  | bonumOrdinisRationis
  deriving DecidableEq, Repr

/-- Respect under which an imperfect true virtue exists without charity (`ST II-II, q. 23, a. 7`). -/
inductive RespectusVirtutis where
  | adBonumParticulare
  | adFinemUltimum
  deriving DecidableEq, Repr

/-- Respect in which charity is the form of the virtues (`ST II-II, q. 23, a. 8`). -/
inductive RespectusFormae where
  | formaExtrinsecaImperans
  | formaIntrinsecaSpeciei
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

/-- Respect in which recipient disposition accompanies infused charity (`ST II-II, q. 24, a. 3`). -/
inductive RespectusCapacitatis where
  | dispositioPerGratiamPraeparata
  | causaNaturalisProportionalis
  deriving DecidableEq, Repr

/-- Mode of charity's spiritual increase (`ST II-II, q. 24, a. 5`). -/
inductive ModusAugmenti where
  | intensioRadicationis
  | additioFormarum
  deriving DecidableEq, Repr

/-- Respect qualifying augmentation language for charity (`ST II-II, q. 24, a. 5`). -/
inductive RespectusAugmenti where
  | secundumIntensionemEtRadicationem
  | secundumQuantitatemDimensivam
  deriving DecidableEq, Repr

/-- Modes of perfection of charity (`ST II-II, q. 24, a. 8`). -/
inductive ModusPerfectionisCaritatis where
  | quantumDiligibilis
  | semperActuInDeum
  | exclusioContrarii
  | exclusioImpedimenti
  deriving DecidableEq, Repr

/-- Three traditional degrees of charity (`ST II-II, q. 24, a. 9`). -/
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

/-- Respect in which charity admits indirect diminution (`ST II-II, q. 24, a. 10`). -/
inductive RespectusDiminutionis where
  | dispositivePerVenialeVelCessationem
  | effectivePerSe
  deriving DecidableEq, Repr

/-- Objections of `II-II.q24.a12` (5 objections). -/
inductive ObjQ24A12 where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  deriving DecidableEq, Repr

/-- Explicit `ad` replies of `II-II.q24.a12` (4 replies). -/
inductive ResQ24A12 where
  | res1
  | res2
  | res3
  | res4
  deriving DecidableEq, Repr

/-- Disputatio resolution mode for non-bijective mapping (`II-II.q24.a12`). -/
inductive ModusResponsionis where
  | distinguishedSecundumQuid
  | refutedPremise
  | directInRespondeo
  deriving DecidableEq, Repr

/-- Explicit non-bijective Disputatio correspondence for `II-II.q24.a12`:
    `RES_1 -> OBJ_1`, `RES_2 -> OBJ_2`, `DirectResp: OBJ_3`, `RES_3 -> OBJ_4`, `RES_4 -> OBJ_5`. -/
def disputatioMapQ24A12 : ObjQ24A12 → Option ResQ24A12 × ModusResponsionis
  | .obj1 => (some .res1, .distinguishedSecundumQuid)
  | .obj2 => (some .res2, .refutedPremise)
  | .obj3 => (none, .directInRespondeo)
  | .obj4 => (some .res3, .refutedPremise)
  | .obj5 => (some .res4, .refutedPremise)

/-- Canonical assignment of dominant *studium* to each degree of charity (`ST II-II, q. 24, a. 9`). -/
def studiumProGradu : GradusCaritatis → StudiumCaritatis
  | .incipientes => .resisterePeccato
  | .proficientes => .proficereInBono
  | .perfecti => .inhaerereDeoEtFrui

/-- Core specification structure for `ST II-II, qq. 23-24 (De Caritate)`. -/
structure SpecII_II_Q23_Q24_DeCaritate (U : Type) where
  ontologia                          : OntologiaPrima U
  modalitas                          : OrdoModalis
  spiritusSanctus                    : U
  estCreatura                        : U → Prop
  estCaritas                         : U → Prop
  habetCaritatem                     : U → U → Prop
  statusViae                         : U → StatusViae
  -- q23.a1: Friendship
  habetBenevolentiam                 : U → Prop
  habetMutuamAmationem               : U → Prop
  fundaturInCommunicationeBeatitud   : U → Prop
  requiritAequalitatemNaturae        : U → Prop
  estAmicitia                        : QualifiedPred U RespectusCaritatis
  -- q23.a2: Created habit vs. uncreated Holy Spirit
  estCreatumInAnima                  : U → Prop
  inhaeretInAnima                    : U → U → Prop
  actusEstVoluntarius                : U → U → Prop
  actusEstMeritorius                 : U → U → Prop
  motioSpiritusSanctiEffective       : U → U → Prop
  -- q23.a3: Virtue
  estHabitusOperativusBonus          : U → Prop
  regulaEstDeus                      : U → Prop
  attingitIpsumDeum                  : U → Prop
  estVirtus                           : U → Prop
  genusVirtutis                      : U → GenusVirtutis
  -- q23.a4: Special virtue
  obiectumProprium                   : U → ObiectumVirtutis
  habetPropriamRationemBoni          : U → Prop
  estVirtusSpecialis                 : U → Prop
  -- q23.a5: One virtue
  estVirtusUna                       : U → Prop
  diligitDeumPropterSe               : U → Prop
  diligitProximumPropterDeum         : U → Prop
  ratioFormalisObiecti               : U → Ratio
  ratioFormalisDiligendiDeum         : U → Ratio
  ratioFormalisDiligendiProximum     : U → Ratio
  -- q23.a6: Most excellent virtue
  attingitDeumUtInIpsoSistat         : U → Prop
  excellentior                       : U → U → Prop
  -- q23.a7: True virtue without charity
  habetCaritatemInAgente             : U → Prop
  ordinataAdFinemMalum               : U → Prop
  estVeraVirtus                      : QualifiedPred U RespectusVirtutis
  -- q23.a8: Form of the virtues
  ordinatActusAdFinemUltimum         : U → Prop
  estFormaVirtutum                   : QualifiedPred U RespectusFormae
  estMaterEtRadixVirtutum            : U → Prop
  estFormaIntrinsecaSpecieiAliarum   : U → Prop
  -- q24.a1: Subject in the will
  obiectumEstBonumDivinumIntellig    : U → Prop
  subiectumPotentia                  : U → PotentiaAnimae
  -- q24.a2: Infused, not natural or acquired
  superatProportionemNaturae         : U → Prop
  causaHabitualis                    : U → CausaHabitualis
  causaturExNaturalibus              : U → Prop
  causaturPerActusAcquisita          : U → Prop
  -- q24.a3: Measure of infusion
  mensuraInfusionis                  : U → MensuraInfusionis
  proportionalisCapacitatiNaturali   : QualifiedPred U RespectusCapacitatis
  -- q24.a4: Increase in via
  augetur                            : U → U → Prop
  appropinquatSpiritualiterAdDeum    : U → U → Prop
  -- q24.a5: Increase by intension, not addition
  modusAugmenti                      : U → ModusAugmenti
  augeturPerAdditionem               : QualifiedPred U RespectusAugmenti
  -- q24.a6: Every act disposes; not every remiss act increases
  estActusCaritatis                  : U → U → U → Prop
  estActusFervidusVelAequalis        : U → U → U → Prop
  estActusRemissus                   : U → U → U → Prop
  disponitAdAugmentum                : U → U → U → Prop
  augetActualiter                    : U → U → U → Prop
  -- q24.a7: Indefinite potential increase in via, never actual infinity
  habetTerminumExParteFormae         : U → Prop
  habetTerminumExParteAgentis        : U → Prop
  potestEsseActuInfinitaInCreatura   : U → U → Prop
  habetGradumSuperiorem              : U → U → Nat → Prop
  -- q24.a8: Perfection in this life
  habetPerfectionem                  : U → ModusPerfectionisCaritatis → Prop
  -- q24.a9: Three degrees
  divisioInTresGradus                : (GradusCaritatis → StudiumCaritatis) → Prop
  habetGradumCaritatis               : U → GradusCaritatis → Prop
  studiumPraecipuum                  : U → StudiumCaritatis → Prop
  -- q24.a10: Diminution
  minuiturSecundumModum              : U → U → CausalitasModus → Prop
  minuiturPerSe                      : QualifiedPred U RespectusDiminutionis
  minuitHabitualiter                 : U → U → U → Prop
  -- q24.a11: Loss of charity
  amittiturExParteSpiritusSancti     : U → Prop
  amittiturExParteNaturaeCaritatis   : U → Prop
  amittiturExParteSubiecti           : U → U → Prop
  -- q24.a12: Single mortal sin destroys charity; venial sin does not
  estPeccatumMortale                 : U → Prop
  estPeccatumVeniale                 : U → Prop
  contrariumCaritati                 : U → Prop
  committit                          : U → U → Prop
  tollitTotaliter                    : U → U → U → Prop
  requiritPluraPeccataMortalia       : U → Prop
  -- Explicit Disputatio ledger hook for II-II.q24.a12
  q24a12Articulus                    : ArticulusId
  q24a12Regestum                     : RegestumLogicum
  q24a12Ledger                       : ObjQ24A12 → Option ResQ24A12 × ModusResponsionis

/--
@provenance st_id="II-II.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "Amor", "Benevolentia", "MutuaAmatio", "Communicatio", "Beatitudo"]
@english_summary "Charity is a true friendship of man for God, characterized by benevolence, mutual love, and communication of divine beatitude, without requiring equality of nature."
-/
def thesis_II_II_q23_a1 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ∀ c, S.estCaritas c →
    S.habetBenevolentiam c ∧
    S.habetMutuamAmationem c ∧
    S.fundaturInCommunicationeBeatitud c ∧
    S.estAmicitia.simpliciter c ∧
    S.estAmicitia.secundumQuid RespectusCaritatis.communicatioDivina c ∧
    ¬ S.requiritAequalitatemNaturae c

/--
@provenance st_id="II-II.q23.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AliquidCreatum", "HabitusInhaerens", "SpiritusSanctus", "ActusVoluntarius", "Meritum"]
@english_summary "Charity is something created inhering formally as an accident in the soul, distinct from the uncreated Holy Spirit who moves the soul effectively, ensuring voluntary and meritorious acts."
-/
def thesis_II_II_q23_a2 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.ontologia.gradus S.spiritusSanctus = GradusEntis.actusPurusDeus ∧
  ∀ x c, S.habetCaritatem x c →
    c ≠ S.spiritusSanctus ∧
    S.ontologia.gradus c = GradusEntis.accidensInhaerens ∧
    S.estCreatumInAnima c ∧
    S.inhaeretInAnima x c ∧
    S.actusEstVoluntarius x c ∧
    S.actusEstMeritorius x c ∧
    S.motioSpiritusSanctiEffective x c

/--
@provenance st_id="II-II.q23.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Virtus", "VirtusTheologica", "RegulaEtMensura", "HabitusOperativusBonus"]
@english_summary "Because charity attains God Himself as the supreme rule and measure of human acts, it is a genuine theological virtue."
-/
def thesis_II_II_q23_a3 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ∀ c, S.estCaritas c →
    S.estHabitusOperativusBonus c ∧
    S.regulaEstDeus c ∧
    S.attingitIpsumDeum c ∧
    S.estVirtus c ∧
    S.genusVirtutis c = GenusVirtutis.theologica

/--
@provenance st_id="II-II.q23.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "VirtusSpecialis", "ObiectumProprium", "BonumDivinum", "Beatitudo"]
@english_summary "Because habits are specified by their objects and the divine good as object of beatitude has a special ratio of good, charity is a special virtue."
-/
def thesis_II_II_q23_a4 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ∀ c, S.estCaritas c →
    S.obiectumProprium c = ObiectumVirtutis.bonumDivinumBeatificum ∧
    S.habetPropriamRationemBoni c ∧
    S.estVirtusSpecialis c

/--
@provenance st_id="II-II.q23.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "VirtusUna", "DilectioDei", "DilectioProximi", "RatioFormalis"]
@english_summary "Charity is one single virtue because both God (loved for His own sake) and neighbor (loved because of God) share the same formal ratio of the object."
-/
def thesis_II_II_q23_a5 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  (∀ c, S.estCaritas c →
    S.estVirtusUna c ∧
    S.diligitDeumPropterSe c ∧
    S.diligitProximumPropterDeum c ∧
    S.ratioFormalisDiligendiDeum c = S.ratioFormalisDiligendiProximum c) ∧
  (∀ c1 c2, S.estCaritas c1 → S.estCaritas c2 →
    S.ratioFormalisObiecti c1 = S.ratioFormalisObiecti c2)

/--
@provenance st_id="II-II.q23.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "ExcellentissimaVirtutum", "VirtusTheologica", "InIpsoSistat"]
@english_summary "Charity is the most excellent of all virtues, surpassing moral, intellectual, and the other theological virtues because it attains God so as to rest in Him rather than to obtain something from Him."
-/
def thesis_II_II_q23_a6 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  (∀ c, S.estCaritas c → S.attingitDeumUtInIpsoSistat c) ∧
  (∀ v, S.estVirtus v → ¬ S.estCaritas v → ¬ S.attingitDeumUtInIpsoSistat v) ∧
  (∀ c v, S.estCaritas c → S.estVirtus v → ¬ S.estCaritas v → S.excellentior c v)

/--
@provenance st_id="II-II.q23.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VeraVirtus", "Simpliciter", "SecundumQuid", "VirtusImperfecta", "BonumParticulare", "FinisUltimus"]
@english_summary "No strictly true virtue simpliciter (ordered to the true ultimate end) is possible without charity, though a true yet imperfect virtue ordered to a particular good (not a false evil end) can exist without charity."
-/
def thesis_II_II_q23_a7 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  (∀ v, S.estVeraVirtus.simpliciter v → S.habetCaritatemInAgente v) ∧
  (∃ v, S.estVirtus v ∧
    S.estVeraVirtus.secundumQuid RespectusVirtutis.adBonumParticulare v ∧
    ¬ S.habetCaritatemInAgente v ∧
    ¬ S.ordinataAdFinemMalum v) ∧
  (∀ v, S.ordinataAdFinemMalum v →
    ¬ S.estVeraVirtus.simpliciter v ∧
    ¬ S.estVeraVirtus.secundumQuid RespectusVirtutis.adBonumParticulare v)

/--
@provenance st_id="II-II.q23.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "FormaVirtutum", "Finis", "MaterVirtutum", "RadixVirtutum"]
@english_summary "Charity is the form of the virtues (as well as their mother and root) by ordering their acts to the ultimate end as an extrinsic commanding form, without replacing each virtue's intrinsic species."
-/
def thesis_II_II_q23_a8 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ∀ c, S.estCaritas c →
    S.ordinatActusAdFinemUltimum c ∧
    S.estFormaVirtutum.simpliciter c ∧
    S.estFormaVirtutum.secundumQuid RespectusFormae.formaExtrinsecaImperans c ∧
    S.estMaterEtRadixVirtutum c ∧
    ¬ S.estFormaIntrinsecaSpecieiAliarum c

/--
@provenance st_id="II-II.q24.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Voluntas", "Subiectum", "AppetitusIntellectivus", "BonumDivinum"]
@english_summary "The will alone (the intellective appetite) is the subject of charity, because its object is the divine good apprehended solely by the intellect rather than by the senses."
-/
def thesis_II_II_q24_a1 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ∀ c, S.estCaritas c →
    S.obiectumEstBonumDivinumIntellig c ∧
    S.subiectumPotentia c = PotentiaAnimae.voluntas ∧
    S.subiectumPotentia c ≠ PotentiaAnimae.intellectus ∧
    S.subiectumPotentia c ≠ PotentiaAnimae.appetitusSensitivusConcupiscibilis ∧
    S.subiectumPotentia c ≠ PotentiaAnimae.appetitusSensitivusIrascibilis

/--
@provenance st_id="II-II.q24.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Infusio", "DonumGratuitum", "CommunicatioBeatitudinis", "SpiritusSanctus"]
@english_summary "Because charity exceeds the proportion of human nature, it is caused in us neither by natural powers nor by acquisition through human acts, but solely by divine infusion."
-/
def thesis_II_II_q24_a2 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ∀ c, S.estCaritas c →
    S.superatProportionemNaturae c ∧
    S.causaHabitualis c = CausaHabitualis.infusioDivina ∧
    ¬ S.causaturExNaturalibus c ∧
    ¬ S.causaturPerActusAcquisita c

/--
@provenance st_id="II-II.q24.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "MensuraInfusionis", "CapacitasNaturalis", "VoluntasSpiritusSancti", "Dispositio"]
@english_summary "The quantity of infused charity is not measured simpliciter by natural capacity, but solely by the will of the Holy Spirit, even though recipient disposition prepared by grace may accompany it secundum quid."
-/
def thesis_II_II_q24_a3 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ∀ c, S.estCaritas c →
    S.mensuraInfusionis c = MensuraInfusionis.voluntasSpiritusSancti ∧
    ¬ S.proportionalisCapacitatiNaturali.simpliciter c ∧
    S.proportionalisCapacitatiNaturali.secundumQuid RespectusCapacitatis.dispositioPerGratiamPraeparata c

/--
@provenance st_id="II-II.q24.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Augmentum", "Viator", "StatusViae", "AppropinquatioSpiritualis"]
@english_summary "The charity of a wayfarer in this life can increase by spiritual advancement drawing the soul nearer to God, though this increase is possible rather than absolutely necessary."
-/
def thesis_II_II_q24_a4 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ∀ x c, S.habetCaritatem x c → S.statusViae x = StatusViae.inVia →
    S.modalitas.possibile (S.augetur x c) ∧
    S.appropinquatSpiritualiterAdDeum x c ∧
    ¬ S.modalitas.necessariumAbsolute (S.augetur x c)

/--
@provenance st_id="II-II.q24.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Augmentum", "Additio", "Intensio", "RadicatioInSubiecto"]
@english_summary "Charity does not increase simpliciter by addition of charity to charity as distinct forms, but by intension and deeper radication of the same unified habit in the subject."
-/
def thesis_II_II_q24_a5 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ∀ c, S.estCaritas c →
    S.modusAugmenti c = ModusAugmenti.intensioRadicationis ∧
    S.modusAugmenti c ≠ ModusAugmenti.additioFormarum ∧
    ¬ S.augeturPerAdditionem.simpliciter c ∧
    S.augeturPerAdditionem.secundumQuid RespectusAugmenti.secundumIntensionemEtRadicationem c

/--
@provenance st_id="II-II.q24.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "ActusCaritatis", "DispositioAdAugmentum", "ActusRemissus", "Fervor"]
@english_summary "Every act of charity disposes toward increase, yet only an act equal to or surpassing the existing habit actually increases charity, whereas a remiss act does not immediately effect actual increase."
-/
def thesis_II_II_q24_a6 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  (∀ x c a, S.habetCaritatem x c → S.estActusCaritatis a x c →
    S.disponitAdAugmentum a x c ∧
    ¬ (S.estActusFervidusVelAequalis a x c ∧ S.estActusRemissus a x c)) ∧
  (∀ x c a, S.habetCaritatem x c → S.estActusCaritatis a x c →
    S.estActusFervidusVelAequalis a x c → S.augetActualiter a x c) ∧
  (∃ x c a, S.habetCaritatem x c ∧ S.estActusCaritatis a x c ∧
    S.estActusRemissus a x c ∧ ¬ S.augetActualiter a x c)

/--
@provenance st_id="II-II.q24.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AugmentumInInfinitum", "TerminusFormae", "TerminusAgentis", "CapacitasSubiecti"]
@english_summary "Charity has no fixed upper limit from the form itself or the infinite divine agent; though no creature can possess actually infinite charity, a wayfarer's charity can always increase further to higher finite degrees."
-/
def thesis_II_II_q24_a7 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ∀ x c, S.habetCaritatem x c →
    ¬ S.habetTerminumExParteFormae c ∧
    ¬ S.habetTerminumExParteAgentis c ∧
    ¬ S.potestEsseActuInfinitaInCreatura x c ∧
    (S.statusViae x = StatusViae.inVia →
      ∀ n : Nat, S.modalitas.possibile (S.habetGradumSuperiorem x c n))

/--
@provenance st_id="II-II.q24.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Perfectio", "InVia", "InPatria", "ExclusioContrarii", "ExclusioImpedimenti"]
@english_summary "No creature can love God as infinitely as He is lovable, and continual actual love belongs to the blessed alone; in this life perfection is possible by excluding what is contrary to charity and also what hinders movement toward God."
-/
def thesis_II_II_q24_a8 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  (∀ x, S.estCreatura x →
    ¬ S.modalitas.possibile (S.habetPerfectionem x ModusPerfectionisCaritatis.quantumDiligibilis)) ∧
  (∀ x, S.estCreatura x → S.statusViae x = StatusViae.inVia →
    ¬ S.modalitas.possibile (S.habetPerfectionem x ModusPerfectionisCaritatis.semperActuInDeum) ∧
    S.modalitas.possibile (S.habetPerfectionem x ModusPerfectionisCaritatis.exclusioContrarii) ∧
    S.modalitas.possibile (S.habetPerfectionem x ModusPerfectionisCaritatis.exclusioImpedimenti)) ∧
  (∀ x c, S.estCreatura x → S.habetCaritatem x c →
    S.statusViae x = StatusViae.comprehensorBeatus →
    S.habetPerfectionem x ModusPerfectionisCaritatis.semperActuInDeum)

/--
@provenance st_id="II-II.q24.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Incipientes", "Proficientes", "Perfecti", "Studium", "Convenienter"]
@english_summary "Charity is fittingly divided into three degrees—beginners, proficient, and perfect—distinguished by their dominant pursuits of resisting sin, progressing in good, and adhering to God."
-/
def thesis_II_II_q24_a9 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  S.modalitas.conveniens (S.divisioInTresGradus studiumProGradu) ∧
  studiumProGradu GradusCaritatis.incipientes = StudiumCaritatis.resisterePeccato ∧
  studiumProGradu GradusCaritatis.proficientes = StudiumCaritatis.proficereInBono ∧
  studiumProGradu GradusCaritatis.perfecti = StudiumCaritatis.inhaerereDeoEtFrui ∧
  (∀ g1 g2 : GradusCaritatis, g1 ≠ g2 → studiumProGradu g1 ≠ studiumProGradu g2) ∧
  (∀ x g, S.habetGradumCaritatis x g → S.studiumPraecipuum x (studiumProGradu g))

/--
@provenance st_id="II-II.q24.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Diminutio", "PerSe", "PerAccidens", "Dispositive", "PeccatumVeniale"]
@english_summary "Charity cannot decrease directly (per se or effectively) and is not habitually diminished by venial sin; it can decrease only indirectly and dispositively (per accidens) in this life through venial sins or cessation of acts."
-/
def thesis_II_II_q24_a10 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  (∀ x c, S.habetCaritatem x c →
    ¬ S.modalitas.possibile (S.minuiturSecundumModum x c CausalitasModus.perSe) ∧
    ¬ S.minuiturPerSe.simpliciter c) ∧
  (∀ x c s, S.habetCaritatem x c → S.estPeccatumVeniale s →
    ¬ S.minuitHabitualiter s x c) ∧
  (∀ x c, S.habetCaritatem x c → S.statusViae x = StatusViae.inVia →
    S.modalitas.possibile
      (S.minuiturSecundumModum x c CausalitasModus.perAccidens ∧
        S.minuiturPerSe.secundumQuid RespectusDiminutionis.dispositivePerVenialeVelCessationem c))

/--
@provenance st_id="II-II.q24.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "AmissioCaritatis", "SpiritusSanctus", "StatusViae", "ComprehensorBeatus", "MutabilitasVoluntatis"]
@english_summary "Charity never fails from the Holy Spirit or its own nature; from the mutable free will of the subject, it can be lost by a wayfarer in this life, but cannot be lost by the blessed in heaven."
-/
def thesis_II_II_q24_a11 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  ∀ x c, S.habetCaritatem x c →
    ¬ S.amittiturExParteSpiritusSancti c ∧
    ¬ S.amittiturExParteNaturaeCaritatis c ∧
    (S.statusViae x = StatusViae.inVia →
      S.modalitas.possibile (S.amittiturExParteSubiecti x c)) ∧
    (S.statusViae x = StatusViae.comprehensorBeatus →
      ¬ S.modalitas.possibile (S.amittiturExParteSubiecti x c))

/--
@provenance st_id="II-II.q24.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "PeccatumMortale", "PeccatumVeniale", "Contrarium", "AmissioTotalis", "DirectResp"]
@english_summary "One mortal sin, being directly contrary to charity, destroys infused charity totally without requiring multiple acts, whereas venial sin is not contrary to charity and does not destroy it. Encodes the non-bijective Disputatio map (5 OBJ, 1 SC, 4 RES, DirectResp: OBJ_3)."
-/
def thesis_II_II_q24_a12 {U : Type} (S : SpecII_II_Q23_Q24_DeCaritate U) : Prop :=
  (∀ x c s, S.habetCaritatem x c → S.estPeccatumMortale s →
    S.contrariumCaritati s ∧
    ¬ S.estPeccatumVeniale s ∧
    (S.committit x s → S.tollitTotaliter s x c)) ∧
  (∀ x c s, S.habetCaritatem x c → S.estPeccatumVeniale s →
    ¬ S.contrariumCaritati s ∧
    ¬ S.tollitTotaliter s x c) ∧
  (∀ c, S.estCaritas c → ¬ S.requiritPluraPeccataMortalia c) ∧
  S.q24a12Articulus = ⟨"II-II.q24.a12"⟩ ∧
  S.q24a12Regestum = RegestumLogicum.S3_ACTION_LAW_VIRTUE ∧
  (∀ o : ObjQ24A12, S.q24a12Ledger o = disputatioMapQ24A12 o) ∧
  S.q24a12Ledger ObjQ24A12.obj1 = (some ResQ24A12.res1, ModusResponsionis.distinguishedSecundumQuid) ∧
  S.q24a12Ledger ObjQ24A12.obj2 = (some ResQ24A12.res2, ModusResponsionis.refutedPremise) ∧
  S.q24a12Ledger ObjQ24A12.obj3 = (none, ModusResponsionis.directInRespondeo) ∧
  S.q24a12Ledger ObjQ24A12.obj4 = (some ResQ24A12.res3, ModusResponsionis.refutedPremise) ∧
  S.q24a12Ledger ObjQ24A12.obj5 = (some ResQ24A12.res4, ModusResponsionis.refutedPremise) ∧
  (∀ r : ResQ24A12, (S.q24a12Ledger ObjQ24A12.obj3).1 ≠ some r)

end FormalSumma.BlindA.II_II_Q23_Q24_DeCaritate
