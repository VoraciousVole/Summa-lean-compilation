import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q75.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "FormaSubstantialis", "Substantia", "Corpus", "PotentiaAnimae", "ActusPrimus", "AnimaSeparata", "SensusInterior", "SensusExterior"]
@english_summary "BlindB pure specification module for ST I, qq. 75-78 (De Homine): essence of the soul, union of soul and body, powers of the soul in general, and genera/species of powers including vegetative, exterior senses, and interior senses."
-/
namespace FormalSumma.BlindB.I_Q75_Q78_DeHomine

open FormalSumma.Kernel

/-! ### Auxiliary Taxonomies & Non-Bijective Disputatio Schema -/

/-- Resolution mode for objections in a Scholastic *disputatio* article. -/
inductive ResolutionModus where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Explicit mapping record for non-bijective *disputatio* correspondence. -/
structure DisputatioLink (Obj Res : Type) where
  objectio : Obj
  responsio : Option Res
  modus : ResolutionModus
  deriving Repr

/-- Objections of `I.q76.a1` (`6 OBJ`). -/
inductive Obj_I_q76_a1 where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6
  deriving DecidableEq, Repr

/-- Explicit *ad* responses of `I.q76.a1` (`4 RES`). -/
inductive Res_I_q76_a1 where
  | res1 | res2 | res3 | res4
  deriving DecidableEq, Repr

/-- Non-bijective *disputatio* map of `I.q76.a1` (`6 OBJ, 1 SC, 4 RES; DirectResp: OBJ_2, OBJ_3`). -/
def disputatio_I_q76_a1 : List (DisputatioLink Obj_I_q76_a1 Res_I_q76_a1) :=
  [ ⟨.obj1, some .res1, .refutedPremise⟩
  , ⟨.obj2, none,       .directRespondeo⟩
  , ⟨.obj3, none,       .directRespondeo⟩
  , ⟨.obj4, some .res2, .refutedPremise⟩
  , ⟨.obj5, some .res3, .refutedPremise⟩
  , ⟨.obj6, some .res4, .refutedPremise⟩
  ]

/-- Predicate witnessing that `disputatio_I_q76_a1` is non-bijective: `obj2`/`obj3` are answered directly in the *respondeo*, while `res1..res4` map to `obj1, obj4, obj5, obj6`. -/
def isNonBijective_I_q76_a1 : Prop :=
  disputatio_I_q76_a1.length = 6 ∧
  (∃ l ∈ disputatio_I_q76_a1, l.objectio = .obj1 ∧ l.responsio = some .res1 ∧ l.modus = .refutedPremise) ∧
  (∃ l ∈ disputatio_I_q76_a1, l.objectio = .obj2 ∧ l.responsio = none ∧ l.modus = .directRespondeo) ∧
  (∃ l ∈ disputatio_I_q76_a1, l.objectio = .obj3 ∧ l.responsio = none ∧ l.modus = .directRespondeo) ∧
  (∃ l ∈ disputatio_I_q76_a1, l.objectio = .obj4 ∧ l.responsio = some .res2 ∧ l.modus = .refutedPremise) ∧
  (∃ l ∈ disputatio_I_q76_a1, l.objectio = .obj5 ∧ l.responsio = some .res3 ∧ l.modus = .refutedPremise) ∧
  (∃ l ∈ disputatio_I_q76_a1, l.objectio = .obj6 ∧ l.responsio = some .res4 ∧ l.modus = .refutedPremise)

/-- Objections of `I.q78.a1` (`4 OBJ`). -/
inductive Obj_I_q78_a1 where
  | obj1 | obj2 | obj3 | obj4
  deriving DecidableEq, Repr

/-- Explicit *ad* responses of `I.q78.a1` (`2 RES`). -/
inductive Res_I_q78_a1 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Non-bijective *disputatio* map of `I.q78.a1` (`4 OBJ, 1 SC, 2 RES; DirectResp: OBJ_1, OBJ_2`). -/
def disputatio_I_q78_a1 : List (DisputatioLink Obj_I_q78_a1 Res_I_q78_a1) :=
  [ ⟨.obj1, none,       .directRespondeo⟩
  , ⟨.obj2, none,       .directRespondeo⟩
  , ⟨.obj3, some .res1, .refutedPremise⟩
  , ⟨.obj4, some .res2, .refutedPremise⟩
  ]

/-- Predicate witnessing that `disputatio_I_q78_a1` is non-bijective: `obj1`/`obj2` are answered directly in the *respondeo*, while `res1..res2` map to `obj3, obj4`. -/
def isNonBijective_I_q78_a1 : Prop :=
  disputatio_I_q78_a1.length = 4 ∧
  (∃ l ∈ disputatio_I_q78_a1, l.objectio = .obj1 ∧ l.responsio = none ∧ l.modus = .directRespondeo) ∧
  (∃ l ∈ disputatio_I_q78_a1, l.objectio = .obj2 ∧ l.responsio = none ∧ l.modus = .directRespondeo) ∧
  (∃ l ∈ disputatio_I_q78_a1, l.objectio = .obj3 ∧ l.responsio = some .res1 ∧ l.modus = .refutedPremise) ∧
  (∃ l ∈ disputatio_I_q78_a1, l.objectio = .obj4 ∧ l.responsio = some .res2 ∧ l.modus = .refutedPremise)

/-- Respects qualifying `hoc aliquid`, `movens`, and `tota` predications about the soul. -/
inductive RespectusAnimae where
  | quoadSubsistentiam
  | quoadSpeciemCompletam
  | quoadEssentiam
  | quoadTotalitatemVirtutis
  | quoadPraeparationemMateriae
  | quoadEsseSubstantiale
  | quoadContactumVirtutis
  | quoadContactumQuantitatis
  deriving DecidableEq, Repr

/-- Five genera of powers of the soul (`I.q78.a1`). -/
inductive GenusPotentiae where
  | vegetativum
  | sensitivum
  | appetitivum
  | motivumSecundumLocum
  | intellectivum
  deriving DecidableEq, Repr

/-- Three species of the vegetative power (`I.q78.a2`). -/
inductive SpeciesVegetativa where
  | nutritiva
  | augmentativa
  | generativa
  deriving DecidableEq, Repr

/-- Mode of organ immutation distinguishing the five exterior senses (`I.q78.a3`). -/
inductive ImmutatioModus where
  | tantumSpiritualis
  | spiritualisCumNaturaliMedii
  | spiritualisCumNaturaliOrgani
  | naturalisImmutatioDuplex
  deriving DecidableEq, Repr

/-- Five exterior senses (`I.q78.a3`). -/
inductive SensusExterior where
  | visus
  | auditus
  | olfactus
  | gustus
  | tactus
  deriving DecidableEq, Repr

/-- Four interior senses (`I.q78.a4`). -/
inductive SensusInterior where
  | sensusCommunis
  | imaginatio
  | aestimativaVelCogitativa
  | memoria
  deriving DecidableEq, Repr

/-- Subject of inherence for a power of the soul (`I.q77.a5`). -/
inductive SubiectumPotentiae where
  | animaSola
  | compositum
  deriving DecidableEq, Repr

/-- Order relation perspective among powers (`I.q77.a4`, `I.q77.a7`). -/
inductive OrdoPotentiarum where
  | ordoNaturaeEtPerfectionis
  | ordoGenerationisEtTemporis
  deriving DecidableEq, Repr

/-- Kind of soul for comparative ontology (`I.q75`). -/
inductive SpeciesAnimae where
  | vegetativa
  | sensitivaBruta
  | intellectivaHumana
  deriving DecidableEq, Repr

/-- Core domain structure encoding the primitives for ST I, qq. 75-78 (*De Homine*). -/
structure SpecI_Q75_Q78_DeHomine (U : Type) where
  ontologia                  : OntologiaPrima U
  modalis                    : OrdoModalis
  distinctioAnimae           : DistinctioReEtRatione U
  qualificatioAnimae         : QualifiedPred U RespectusAnimae
  /-- Entities classified as souls, human composites, bodies, angels, and powers. -/
  estAnima                   : U → Prop
  genusAnimae                : U → SpeciesAnimae
  estCorpus                  : U → Prop
  estHomo                    : U → Prop
  estAngelus                 : U → Prop
  estPotentia                : U → Prop
  estActus                   : U → Prop
  estObiectum                : U → Prop
  estRatioObiecti            : U → Ratio
  /-- Principal metaphysical predicates for `I.q75`. -/
  estPrincipiumVitaePrimum   : U → Prop
  estActusPrimus             : U → Prop
  estSubsistens              : U → Prop
  operaturPerSe              : U → Prop
  operaturCumOrganoCorporeo  : U → Prop
  habetEssePerSe             : U → Prop
  compositumExAnimaEtCorpore : U → U → U → Prop
  compositaExMateriaEtForma  : U → Prop
  habetEsseDistinctumEssentia : U → Prop
  incorruptibilisPerSe       : U → Prop
  incorruptibilisPerAccidens : U → Prop
  habetContrarium            : U → Prop
  naturaliterUnitabilisCorpori : U → Prop
  eiusdemSpeciei             : U → U → Prop
  /-- Principal union predicates for `I.q76`. -/
  formaSubstantialisCorporis : U → U → Prop
  hicHomoIntelligit          : U → U → Prop
  estFormaUnicaSubstantialis : U → U → Prop
  animaNumerataPerCorpus     : U → U → Prop
  continetVirtualiter        : U → SpeciesAnimae → Prop
  corpusTemperatum           : U → Prop
  tactusExcellens            : U → Prop
  conveniensUnionem          : U → U → Prop
  unitaImmediate             : U → U → Prop
  unitaPerMediumCorpus       : U → U → U → Prop
  unitaPerMediumAccidens     : U → U → U → Prop
  estParsCorporis            : U → U → Prop
  totaInParte                : U → U → RespectusAnimae → Prop
  /-- Principal powers predicates for `I.q77`. -/
  estEssentiaAnimaeDe        : U → U → Prop
  estPotentiaAnimaeDe        : U → U → Prop
  habetPluresPotentias       : U → Prop
  potentiaAdActum            : U → U → Prop
  actusAdObiectum            : U → U → Prop
  distinguiturPer            : U → U → Prop
  priorInOrdine              : OrdoPotentiarum → U → U → Prop
  subiectumPotentiae         : U → SubiectumPotentiae
  fluitAbEssentia            : U → U → CausalitasModus → Prop
  oriturExPotentia           : OrdoPotentiarum → U → U → Prop
  remanetActualiterSeparata  : U → U → Prop
  remanetVirtualiterSeparata : U → U → Prop
  estAnimaSeparata           : U → Prop
  /-- Principal special-powers predicates for `I.q78`. -/
  genusPotentiae             : U → GenusPotentiae
  habetPotentiamGeneris      : U → GenusPotentiae → Prop
  speciesVegetativa          : U → SpeciesVegetativa
  habetVegetativam           : U → SpeciesVegetativa → Prop
  sensusExterior             : U → SensusExterior
  immutatioSensus            : SensusExterior → ImmutatioModus
  habetSensumExteriorem      : U → SensusExterior → Prop
  sensusInterior             : U → SensusInterior
  habetSensumInteriorem      : U → SensusInterior → Prop
  /-- Domain inhabitants witnessing non-vacuous quantification. -/
  animaHumana                : U
  animaBruta                 : U
  corpusHumanum              : U
  homo                       : U
  angelus                    : U
  potentiaIntellectiva       : U
  potentiaSensitiva          : U
  potentiaVegetativa         : U
  /-- Baseline structural invariants connecting ontological primitives. -/
  hAnimaHumana               : estAnima animaHumana ∧ genusAnimae animaHumana = .intellectivaHumana
  hAnimaBruta                : estAnima animaBruta ∧ genusAnimae animaBruta = .sensitivaBruta
  hCorpusHumanum             : estCorpus corpusHumanum
  hHomo                      : estHomo homo
  hAngelus                   : estAngelus angelus
  hPotIntellectiva           : estPotentia potentiaIntellectiva ∧ genusPotentiae potentiaIntellectiva = .intellectivum
  hPotSensitiva              : estPotentia potentiaSensitiva ∧ genusPotentiae potentiaSensitiva = .sensitivum
  hPotVegetativa             : estPotentia potentiaVegetativa ∧ genusPotentiae potentiaVegetativa = .vegetativum
  /-- `I.q75.a1` — The soul is the first principle of life (`actus primus`), not a body, touching the body by *contactus virtutis* rather than *contactus quantitatis*. -/
  doctrine_I_q75_a1          :
    ∀ a, estAnima a →
      estPrincipiumVitaePrimum a ∧
      estActusPrimus a ∧
      ¬ estCorpus a ∧
      qualificatioAnimae.secundumQuid .quoadContactumVirtutis a ∧
      ¬ qualificatioAnimae.secundumQuid .quoadContactumQuantitatis a
  /-- `I.q75.a2` — The human intellectual soul operates *per se* without a bodily organ and is therefore something subsistent (`esse per se`), while not complete in species (`secundum quid` *hoc aliquid*). -/
  doctrine_I_q75_a2          :
    ∀ a, estAnima a → genusAnimae a = .intellectivaHumana →
      operaturPerSe a ∧
      ¬ operaturCumOrganoCorporeo a ∧
      estSubsistens a ∧
      habetEssePerSe a ∧
      qualificatioAnimae.secundumQuid .quoadSubsistentiam a ∧
      ¬ qualificatioAnimae.secundumQuid .quoadSpeciemCompletam a
  /-- `I.q75.a3` — Brute animal souls operate only through bodily organs and are therefore neither *per se* operative nor subsistent. -/
  doctrine_I_q75_a3          :
    ∀ a, estAnima a → genusAnimae a = .sensitivaBruta →
      operaturCumOrganoCorporeo a ∧
      ¬ operaturPerSe a ∧
      ¬ estSubsistens a ∧
      ¬ habetEssePerSe a
  /-- `I.q75.a4` — The soul alone is not man; man is a composite of soul and body. -/
  doctrine_I_q75_a4          :
    ∀ a c h, estAnima a → genusAnimae a = .intellectivaHumana → estCorpus c → estHomo h →
      ¬ estHomo a ∧
      compositumExAnimaEtCorpore h a c ∧
      ontologia.gradus h = .substantiaCompositaRationalis
  /-- `I.q75.a5` — The intellectual soul is not composed of prime matter and form, yet remains distinct from `ActusPurus` because its *esse* differs from its *essentia*. -/
  doctrine_I_q75_a5          :
    ∀ a, estAnima a → genusAnimae a = .intellectivaHumana →
      ¬ compositaExMateriaEtForma a ∧
      ¬ ontologia.materiaPrima a ∧
      habetEsseDistinctumEssentia a ∧
      ¬ ontologia.esseIdemCumEssentia a ∧
      ontologia.gradus a ≠ .actusPurusDeus
  /-- `I.q75.a6` — Incorruptibility of the human soul grounded metaphysically in subsistence and immaterial form, invariant under `PhysicalCosmology`. -/
  doctrine_I_q75_a6          :
    ∀ (_C : PhysicalCosmology) a, estAnima a → genusAnimae a = .intellectivaHumana →
      estSubsistens a ∧
      ¬ compositaExMateriaEtForma a ∧
      ¬ habetContrarium a ∧
      incorruptibilisPerSe a ∧
      incorruptibilisPerAccidens a
  /-- `I.q75.a7` — The human soul and an angel are not of the same species: the soul is naturally unitable to a body whereas an angel is a separate substance not naturally unitable to a body. -/
  doctrine_I_q75_a7          :
    ∀ a g, estAnima a → genusAnimae a = .intellectivaHumana → estAngelus g →
      ontologia.gradus g = .substantiaSeparataAngelus ∧
      naturaliterUnitabilisCorpori a ∧
      ¬ naturaliterUnitabilisCorpori g ∧
      ¬ eiusdemSpeciei a g
  /-- `I.q76.a1` — The intellectual principle is united to the body as its substantial form (`formaSubstantialis`). -/
  doctrine_I_q76_a1          :
    ∀ a c h, estAnima a → genusAnimae a = .intellectivaHumana → estCorpus c →
      compositumExAnimaEtCorpore h a c →
      formaSubstantialisCorporis a c ∧
      ontologia.formaSubstantialis a ∧
      hicHomoIntelligit h a
  /-- `I.q76.a2` — The intellectual soul is numerically multiplied according to the multiplication of human bodies (rejecting monopsychism). -/
  doctrine_I_q76_a2          :
    ∀ a1 a2 c1 c2, estAnima a1 → estAnima a2 →
      genusAnimae a1 = .intellectivaHumana → genusAnimae a2 = .intellectivaHumana →
      estCorpus c1 → estCorpus c2 →
      animaNumerataPerCorpus a1 c1 → animaNumerataPerCorpus a2 c2 →
      (c1 ≠ c2 → a1 ≠ a2)
  /-- `I.q76.a3` — There is only one soul in man; the intellectual soul virtually contains the sensitive and vegetative souls. -/
  doctrine_I_q76_a3          :
    ∀ a1 a2 c, estAnima a1 → estAnima a2 → estCorpus c →
      formaSubstantialisCorporis a1 c → genusAnimae a1 = .intellectivaHumana →
      formaSubstantialisCorporis a2 c →
      a1 = a2 ∧ continetVirtualiter a1 .sensitivaBruta ∧ continetVirtualiter a1 .vegetativa
  /-- `I.q76.a4` — Unicity of substantial form: besides the intellectual soul there is no other substantial form in the human body. -/
  doctrine_I_q76_a4          :
    ∀ a f c, estAnima a → genusAnimae a = .intellectivaHumana → estCorpus c →
      formaSubstantialisCorporis a c →
      estFormaUnicaSubstantialis a c ∧
      (ontologia.formaSubstantialis f → formaSubstantialisCorporis f c → f = a)
  /-- `I.q76.a5` — It is fitting (`conveniens`) that the intellectual soul be united to a body of balanced complexion and excellent touch. -/
  doctrine_I_q76_a5          :
    ∀ a c, estAnima a → genusAnimae a = .intellectivaHumana → estCorpus c →
      formaSubstantialisCorporis a c →
      modalis.conveniens (conveniensUnionem a c) ∧
      corpusTemperatum c ∧
      tactusExcellens c
  /-- `I.q76.a6` — The intellectual soul is united to the body immediately, without the mediation of any other body (*mediante aliquo alio corpore*). -/
  doctrine_I_q76_a6          :
    ∀ a c, estAnima a → genusAnimae a = .intellectivaHumana → estCorpus c →
      formaSubstantialisCorporis a c →
      unitaImmediate a c ∧
      ∀ b, estCorpus b → ¬ unitaPerMediumCorpus a c b
  /-- `I.q76.a7` — The soul is not united to the body via an accidental medium in the order of substantial *esse*, though accidental dispositions prepare matter *secundum quid*. -/
  doctrine_I_q76_a7          :
    ∀ a c, estAnima a → genusAnimae a = .intellectivaHumana → estCorpus c →
      formaSubstantialisCorporis a c →
      (∀ acc, ontologia.gradus acc = .accidensInhaerens → ¬ unitaPerMediumAccidens a c acc) ∧
      qualificatioAnimae.secundumQuid .quoadPraeparationemMateriae c ∧
      ¬ qualificatioAnimae.secundumQuid .quoadEsseSubstantiale c
  /-- `I.q76.a8` — The soul is wholly in each part of the body according to totality of essence, but not according to totality of power. -/
  doctrine_I_q76_a8          :
    ∀ a c p, estAnima a → genusAnimae a = .intellectivaHumana → estCorpus c →
      formaSubstantialisCorporis a c → estParsCorporis p c →
      totaInParte a p .quoadEssentiam ∧
      ¬ totaInParte a p .quoadTotalitatemVirtutis
  /-- `I.q77.a1` — The essence of the created soul is not identical with its power (`idem re` denied). -/
  doctrine_I_q77_a1          :
    ∀ a p, estAnima a → estPotentia p → estPotentiaAnimaeDe p a →
      ¬ distinctioAnimae.idemRe a p ∧
      ¬ ontologia.esseIdemCumEssentia a
  /-- `I.q77.a2` — The human soul possesses a plurality of distinct powers. -/
  doctrine_I_q77_a2          :
    ∀ a, estAnima a → genusAnimae a = .intellectivaHumana →
      habetPluresPotentias a ∧
      ∃ p1 p2, estPotentia p1 ∧ estPotentia p2 ∧
        estPotentiaAnimaeDe p1 a ∧ estPotentiaAnimaeDe p2 a ∧ p1 ≠ p2
  /-- `I.q77.a3` — Powers of the soul are distinguished by their acts, and acts by the formal *ratio* of their objects. -/
  doctrine_I_q77_a3          :
    ∀ p1 p2 act1 act2 o1 o2,
      estPotentia p1 → estPotentia p2 →
      estActus act1 → estActus act2 →
      estObiectum o1 → estObiectum o2 →
      potentiaAdActum p1 act1 → potentiaAdActum p2 act2 →
      actusAdObiectum act1 o1 → actusAdObiectum act2 o2 →
      distinguiturPer p1 act1 ∧
      distinguiturPer act1 o1 ∧
      (estRatioObiecti o1 ≠ estRatioObiecti o2 → p1 ≠ p2)
  /-- `I.q77.a4` — There is an order among the powers: intellect > sense > vegetative in the order of nature/perfection, and the reverse in the order of generation/time. -/
  doctrine_I_q77_a4          :
    ∀ pi ps pv,
      estPotentia pi → genusPotentiae pi = .intellectivum →
      estPotentia ps → genusPotentiae ps = .sensitivum →
      estPotentia pv → genusPotentiae pv = .vegetativum →
      priorInOrdine .ordoNaturaeEtPerfectionis pi ps ∧
      priorInOrdine .ordoNaturaeEtPerfectionis ps pv ∧
      priorInOrdine .ordoGenerationisEtTemporis pv ps ∧
      priorInOrdine .ordoGenerationisEtTemporis ps pi
  /-- `I.q77.a5` — Intellectual powers have the soul alone as their subject, whereas sensitive and vegetative powers have the composite as their subject. -/
  doctrine_I_q77_a5          :
    ∀ p, estPotentia p →
      (genusPotentiae p = .intellectivum → subiectumPotentiae p = .animaSola) ∧
      ((genusPotentiae p = .sensitivum ∨ genusPotentiae p = .vegetativum) →
        subiectumPotentiae p = .compositum)
  /-- `I.q77.a6` — All powers of the soul flow *per se* from its essence by natural emanation. -/
  doctrine_I_q77_a6          :
    ∀ a p, estAnima a → estPotentia p → estPotentiaAnimaeDe p a →
      fluitAbEssentia p a .perSe
  /-- `I.q77.a7` — In the order of nature, lower powers proceed from the soul through the mediation of higher powers; in the order of generation/receptivity, the order is reversed. -/
  doctrine_I_q77_a7          :
    ∀ pi ps pv,
      estPotentia pi → genusPotentiae pi = .intellectivum →
      estPotentia ps → genusPotentiae ps = .sensitivum →
      estPotentia pv → genusPotentiae pv = .vegetativum →
      oriturExPotentia .ordoNaturaeEtPerfectionis ps pi ∧
      oriturExPotentia .ordoNaturaeEtPerfectionis pv ps ∧
      oriturExPotentia .ordoGenerationisEtTemporis pi ps ∧
      oriturExPotentia .ordoGenerationisEtTemporis ps pv
  /-- `I.q77.a8` — In the separated soul, intellectual powers remain actually, while sensitive and vegetative powers remain only virtually (in root). -/
  doctrine_I_q77_a8          :
    ∀ a p, estAnima a → estAnimaSeparata a → estPotentia p → estPotentiaAnimaeDe p a →
      (genusPotentiae p = .intellectivum → remanetActualiterSeparata p a) ∧
      ((genusPotentiae p = .sensitivum ∨ genusPotentiae p = .vegetativum) →
        ¬ remanetActualiterSeparata p a ∧ remanetVirtualiterSeparata p a)
  /-- `I.q78.a1` — Five distinct genera of powers of the soul exist: vegetative, sensitive, appetitive, locomotive, and intellectual. -/
  doctrine_I_q78_a1          :
    ∀ a, estAnima a → genusAnimae a = .intellectivaHumana →
      ∀ g : GenusPotentiae, habetPotentiamGeneris a g
  /-- `I.q78.a2` — The vegetative soul fittingly comprises exactly the nutritive, augmentative, and generative powers. -/
  doctrine_I_q78_a2          :
    ∀ a, estAnima a → genusAnimae a = .intellectivaHumana →
      modalis.conveniens (∀ v : SpeciesVegetativa, habetVegetativam a v) ∧
      (∀ v : SpeciesVegetativa, habetVegetativam a v)
  /-- `I.q78.a3` — The five exterior senses are distinguished by their mode of spiritual and natural immutation. -/
  doctrine_I_q78_a3          :
    ∀ a, estAnima a → genusAnimae a = .intellectivaHumana →
      (∀ s : SensusExterior, habetSensumExteriorem a s) ∧
      immutatioSensus .visus = .tantumSpiritualis ∧
      immutatioSensus .auditus = .spiritualisCumNaturaliMedii ∧
      immutatioSensus .olfactus = .spiritualisCumNaturaliMedii ∧
      immutatioSensus .gustus = .spiritualisCumNaturaliOrgani ∧
      immutatioSensus .tactus = .naturalisImmutatioDuplex
  /-- `I.q78.a4` — Four interior senses are suitably distinguished: common sense, imagination, estimative/cogitative, and memory. -/
  doctrine_I_q78_a4          :
    ∀ a, estAnima a → genusAnimae a = .intellectivaHumana →
      modalis.conveniens (∀ s : SensusInterior, habetSensumInteriorem a s) ∧
      (∀ s : SensusInterior, habetSensumInteriorem a s)

/-! ### Article-Level Thesis Specifications (27 Articles, ST I qq. 75-78) -/

/--
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "Corpus", "ActusPrimus", "PrincipiumVitae", "ContactusVirtutis", "ContactusQuantitatis"]
@english_summary "The soul is not a body, but the first principle of life (actus primus) in living things; it touches the body by contact of power rather than quantitative contact."
-/
def thesis_I_q75_a1 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a, S.estAnima a →
    S.estPrincipiumVitaePrimum a ∧
    S.estActusPrimus a ∧
    ¬ S.estCorpus a ∧
    S.qualificatioAnimae.secundumQuid .quoadContactumVirtutis a ∧
    ¬ S.qualificatioAnimae.secundumQuid .quoadContactumQuantitatis a

/--
@provenance st_id="I.q75.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaHumana", "Subsistens", "OperariPerSe", "EssePerSe", "HocAliquid"]
@english_summary "The human intellectual soul is incorporeal and subsistent because it operates per se without a bodily organ; it is hoc aliquid as subsistent, not as complete in species."
-/
def thesis_I_q75_a2 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a, S.estAnima a → S.genusAnimae a = .intellectivaHumana →
    S.operaturPerSe a ∧
    ¬ S.operaturCumOrganoCorporeo a ∧
    S.estSubsistens a ∧
    S.habetEssePerSe a ∧
    S.qualificatioAnimae.secundumQuid .quoadSubsistentiam a ∧
    ¬ S.qualificatioAnimae.secundumQuid .quoadSpeciemCompletam a

/--
@provenance st_id="I.q75.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaBrutorum", "Subsistens", "OrganumCorporeum", "Sentire"]
@english_summary "The souls of brute animals are not subsistent because their sensitive operations depend upon bodily organs, so they have neither operation nor esse per se."
-/
def thesis_I_q75_a3 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a, S.estAnima a → S.genusAnimae a = .sensitivaBruta →
    S.operaturCumOrganoCorporeo a ∧
    ¬ S.operaturPerSe a ∧
    ¬ S.estSubsistens a ∧
    ¬ S.habetEssePerSe a

/--
@provenance st_id="I.q75.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "Homo", "CompositumExAnimaEtCorpore", "SubstantiaCompositaRationalis"]
@english_summary "The soul alone is not man; rather, man is a composite substance constituted of soul and body."
-/
def thesis_I_q75_a4 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a c h, S.estAnima a → S.genusAnimae a = .intellectivaHumana → S.estCorpus c → S.estHomo h →
    ¬ S.estHomo a ∧
    S.compositumExAnimaEtCorpore h a c ∧
    S.ontologia.gradus h = .substantiaCompositaRationalis

/--
@provenance st_id="I.q75.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MateriaPrima", "FormaSubstantialis", "Esse", "Essentia", "ActusPurus"]
@english_summary "The soul is not composed of matter and form, yet remains distinct from pure act because its esse is distinct from its essence."
-/
def thesis_I_q75_a5 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a, S.estAnima a → S.genusAnimae a = .intellectivaHumana →
    ¬ S.compositaExMateriaEtForma a ∧
    ¬ S.ontologia.materiaPrima a ∧
    S.habetEsseDistinctumEssentia a ∧
    ¬ S.ontologia.esseIdemCumEssentia a ∧
    S.ontologia.gradus a ≠ .actusPurusDeus

/--
@provenance st_id="I.q75.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaHumana", "Incorruptibilis", "PerSe", "PerAccidens", "Subsistens"]
@english_summary "The human soul is incorruptible both per se (as immaterial form without contrariety) and per accidens (as subsistent), independently of medieval PhysicalCosmology hypotheses."
-/
def thesis_I_q75_a6 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ (C : PhysicalCosmology) a, S.estAnima a → S.genusAnimae a = .intellectivaHumana →
    (C.corpusCaelesteIncorruptibile ∨ ¬ C.corpusCaelesteIncorruptibile) ∧
    S.estSubsistens a ∧
    ¬ S.compositaExMateriaEtForma a ∧
    ¬ S.habetContrarium a ∧
    S.incorruptibilisPerSe a ∧
    S.incorruptibilisPerAccidens a

/--
@provenance st_id="I.q75.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaHumana", "Angelus", "Species", "SubstantiaSeparata"]
@english_summary "The human soul is not of the same species as an angel, because the soul is naturally unitable to a body whereas an angel is a separate substance."
-/
def thesis_I_q75_a7 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a g, S.estAnima a → S.genusAnimae a = .intellectivaHumana → S.estAngelus g →
    S.ontologia.gradus g = .substantiaSeparataAngelus ∧
    S.naturaliterUnitabilisCorpori a ∧
    ¬ S.naturaliterUnitabilisCorpori g ∧
    ¬ S.eiusdemSpeciei a g

/--
@provenance st_id="I.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PrincipiumIntellectivum", "FormaSubstantialis", "Corpus", "HicHomoIntelligit"]
@english_summary "The intellectual principle is united to the body as its substantial form (non-bijective disputatio: 6 OBJ, 1 SC, 4 RES, DirectResp for OBJ_2 and OBJ_3)."
-/
def thesis_I_q76_a1 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  isNonBijective_I_q76_a1 ∧
  ∀ a c h, S.estAnima a → S.genusAnimae a = .intellectivaHumana → S.estCorpus c →
    S.compositumExAnimaEtCorpore h a c →
    S.formaSubstantialisCorporis a c ∧
    S.ontologia.formaSubstantialis a ∧
    S.hicHomoIntelligit h a

/--
@provenance st_id="I.q76.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PrincipiumIntellectivum", "Multiplicatio", "MateriaSignata", "Corpus"]
@english_summary "The intellectual principle is numerically multiplied according to the multiplication of human bodies; distinct human bodies do not share one numeric intellect."
-/
def thesis_I_q76_a2 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a1 a2 c1 c2, S.estAnima a1 → S.estAnima a2 →
    S.genusAnimae a1 = .intellectivaHumana → S.genusAnimae a2 = .intellectivaHumana →
    S.estCorpus c1 → S.estCorpus c2 →
    S.animaNumerataPerCorpus a1 c1 → S.animaNumerataPerCorpus a2 c2 →
    (c1 ≠ c2 → a1 ≠ a2)

/--
@provenance st_id="I.q76.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaIntellectiva", "AnimaSensitiva", "AnimaVegetativa", "ContinetVirtualiter"]
@english_summary "There are not multiple essentially distinct souls in man; the single intellectual soul virtually contains both sensitive and vegetative souls."
-/
def thesis_I_q76_a3 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a1 a2 c, S.estAnima a1 → S.estAnima a2 → S.estCorpus c →
    S.formaSubstantialisCorporis a1 c → S.genusAnimae a1 = .intellectivaHumana →
    S.formaSubstantialisCorporis a2 c →
    a1 = a2 ∧ S.continetVirtualiter a1 .sensitivaBruta ∧ S.continetVirtualiter a1 .vegetativa

/--
@provenance st_id="I.q76.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "UnicitasFormae", "EsseSimpliciter", "Accidens"]
@english_summary "There is no other substantial form in man besides the intellectual soul, since a substantial form confers esse simpliciter."
-/
def thesis_I_q76_a4 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a f c, S.estAnima a → S.genusAnimae a = .intellectivaHumana → S.estCorpus c →
    S.formaSubstantialisCorporis a c →
    S.estFormaUnicaSubstantialis a c ∧
    (S.ontologia.formaSubstantialis f → S.formaSubstantialisCorporis f c → f = a)

/--
@provenance st_id="I.q76.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "CorpusTemperatum", "TactusExcellens", "AnimaIntellectiva"]
@english_summary "It is fitting (conveniens) that the intellectual soul be united to a human body of balanced complexion and refined sense of touch."
-/
def thesis_I_q76_a5 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a c, S.estAnima a → S.genusAnimae a = .intellectivaHumana → S.estCorpus c →
    S.formaSubstantialisCorporis a c →
    S.modalis.conveniens (S.conveniensUnionem a c) ∧
    S.corpusTemperatum c ∧
    S.tactusExcellens c

/--
@provenance st_id="I.q76.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["UnioImmediata", "MediumCorporeum", "FormaSubstantialis", "Corpus"]
@english_summary "Following the Latin question (utrum tali corpori uniatur mediante aliquo alio corpore): the intellectual soul is united to the body immediately, without any intervening corporeal medium."
-/
def thesis_I_q76_a6 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a c, S.estAnima a → S.genusAnimae a = .intellectivaHumana → S.estCorpus c →
    S.formaSubstantialisCorporis a c →
    S.unitaImmediate a c ∧
    ∀ b, S.estCorpus b → ¬ S.unitaPerMediumCorpus a c b

/--
@provenance st_id="I.q76.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Accidens", "MediumAccidentale", "DispositioPraevia", "EsseSubstantiale"]
@english_summary "Following the Latin question (utrum mediante aliquo accidente): no accident mediates between the soul and body in the order of substantial esse, though dispositions prepare matter secundum quid."
-/
def thesis_I_q76_a7 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a c, S.estAnima a → S.genusAnimae a = .intellectivaHumana → S.estCorpus c →
    S.formaSubstantialisCorporis a c →
    (∀ acc, S.ontologia.gradus acc = .accidensInhaerens → ¬ S.unitaPerMediumAccidens a c acc) ∧
    S.qualificatioAnimae.secundumQuid .quoadPraeparationemMateriae c ∧
    ¬ S.qualificatioAnimae.secundumQuid .quoadEsseSubstantiale c

/--
@provenance st_id="I.q76.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["TotaInToto", "TotalitasEssentiae", "TotalitasVirtutis", "ParsCorporis"]
@english_summary "The soul is wholly in each part of the body according to totality of essence, but not according to totality of power."
-/
def thesis_I_q76_a8 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a c p, S.estAnima a → S.genusAnimae a = .intellectivaHumana → S.estCorpus c →
    S.formaSubstantialisCorporis a c → S.estParsCorporis p c →
    S.totaInParte a p .quoadEssentiam ∧
    ¬ S.totaInParte a p .quoadTotalitatemVirtutis

/--
@provenance st_id="I.q77.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["EssentiaAnimae", "PotentiaAnimae", "DistinctioRealis", "ActusPurus"]
@english_summary "The essence of the soul is not really identical with its power, since only in pure act is essence identical with operation and esse."
-/
def thesis_I_q77_a1 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a p, S.estAnima a → S.estPotentia p → S.estPotentiaAnimaeDe p a →
    ¬ S.distinctioAnimae.idemRe a p ∧
    ¬ S.ontologia.esseIdemCumEssentia a

/--
@provenance st_id="I.q77.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PluresPotentiae", "AnimaHumana", "Operatio"]
@english_summary "There are several distinct powers in the human soul, required for its diverse operations toward complete perfection."
-/
def thesis_I_q77_a2 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a, S.estAnima a → S.genusAnimae a = .intellectivaHumana →
    S.habetPluresPotentias a ∧
    ∃ p1 p2, S.estPotentia p1 ∧ S.estPotentia p2 ∧
      S.estPotentiaAnimaeDe p1 a ∧ S.estPotentiaAnimaeDe p2 a ∧ p1 ≠ p2

/--
@provenance st_id="I.q77.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Potentia", "Actus", "Obiectum", "RatioObiecti"]
@english_summary "The powers of the soul are distinguished by their acts, and acts are distinguished by the formal ratio of their proper objects."
-/
def thesis_I_q77_a3 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ p1 p2 act1 act2 o1 o2,
    S.estPotentia p1 → S.estPotentia p2 →
    S.estActus act1 → S.estActus act2 →
    S.estObiectum o1 → S.estObiectum o2 →
    S.potentiaAdActum p1 act1 → S.potentiaAdActum p2 act2 →
    S.actusAdObiectum act1 o1 → S.actusAdObiectum act2 o2 →
    S.distinguiturPer p1 act1 ∧
    S.distinguiturPer act1 o1 ∧
    (S.estRatioObiecti o1 ≠ S.estRatioObiecti o2 → p1 ≠ p2)

/--
@provenance st_id="I.q77.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["OrdoNaturae", "OrdoGenerationis", "PotentiaIntellectiva", "PotentiaSensitiva", "PotentiaVegetativa"]
@english_summary "Among the powers of the soul there is a dual order: in perfection/nature, intellectual precedes sensitive precedes vegetative; in generation/time, the reverse holds."
-/
def thesis_I_q77_a4 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ pi ps pv,
    S.estPotentia pi → S.genusPotentiae pi = .intellectivum →
    S.estPotentia ps → S.genusPotentiae ps = .sensitivum →
    S.estPotentia pv → S.genusPotentiae pv = .vegetativum →
    S.priorInOrdine .ordoNaturaeEtPerfectionis pi ps ∧
    S.priorInOrdine .ordoNaturaeEtPerfectionis ps pv ∧
    S.priorInOrdine .ordoGenerationisEtTemporis pv ps ∧
    S.priorInOrdine .ordoGenerationisEtTemporis ps pi

/--
@provenance st_id="I.q77.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubiectumPotentiae", "AnimaSola", "Compositum", "OrganumCorporeum"]
@english_summary "Not all powers are in the soul alone as subject: intellectual powers are in the soul alone, whereas sensitive and vegetative powers are in the composite."
-/
def thesis_I_q77_a5 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ p, S.estPotentia p →
    (S.genusPotentiae p = .intellectivum → S.subiectumPotentiae p = .animaSola) ∧
    ((S.genusPotentiae p = .sensitivum ∨ S.genusPotentiae p = .vegetativum) →
      S.subiectumPotentiae p = .compositum)

/--
@provenance st_id="I.q77.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["EmanatioNaturalis", "EssentiaAnimae", "Potentia", "PerSe"]
@english_summary "All powers of the soul flow per se from its essence as their principle by natural emanation."
-/
def thesis_I_q77_a6 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a p, S.estAnima a → S.estPotentia p → S.estPotentiaAnimaeDe p a →
    S.fluitAbEssentia p a .perSe

/--
@provenance st_id="I.q77.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["OrigoPotentiarum", "OrdoNaturae", "OrdoGenerationis", "Potentia"]
@english_summary "One power arises from another: in the order of nature, lower powers proceed from the soul via higher powers; in the order of generation, lower powers precede higher."
-/
def thesis_I_q77_a7 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ pi ps pv,
    S.estPotentia pi → S.genusPotentiae pi = .intellectivum →
    S.estPotentia ps → S.genusPotentiae ps = .sensitivum →
    S.estPotentia pv → S.genusPotentiae pv = .vegetativum →
    S.oriturExPotentia .ordoNaturaeEtPerfectionis ps pi ∧
    S.oriturExPotentia .ordoNaturaeEtPerfectionis pv ps ∧
    S.oriturExPotentia .ordoGenerationisEtTemporis pi ps ∧
    S.oriturExPotentia .ordoGenerationisEtTemporis ps pv

/--
@provenance st_id="I.q77.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Actualiter", "Virtualiter", "PotentiaIntellectiva", "PotentiaSensitiva"]
@english_summary "In the separated soul, intellectual powers remain actually, whereas sensitive and vegetative powers remain only virtually (in root)."
-/
def thesis_I_q77_a8 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a p, S.estAnima a → S.estAnimaSeparata a → S.estPotentia p → S.estPotentiaAnimaeDe p a →
    (S.genusPotentiae p = .intellectivum → S.remanetActualiterSeparata p a) ∧
    ((S.genusPotentiae p = .sensitivum ∨ S.genusPotentiae p = .vegetativum) →
      ¬ S.remanetActualiterSeparata p a ∧ S.remanetVirtualiterSeparata p a)

/--
@provenance st_id="I.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Vegetativum", "Sensitivum", "Appetitivum", "MotivumSecundumLocum", "Intellectivum"]
@english_summary "Five genera of powers of the soul are distinguished: vegetative, sensitive, appetitive, locomotive, and intellectual (non-bijective disputatio: 4 OBJ, 1 SC, 2 RES, DirectResp for OBJ_1 and OBJ_2)."
-/
def thesis_I_q78_a1 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  isNonBijective_I_q78_a1 ∧
  ∀ a, S.estAnima a → S.genusAnimae a = .intellectivaHumana →
    ∀ g : GenusPotentiae, S.habetPotentiamGeneris a g

/--
@provenance st_id="I.q78.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaVegetativa", "Nutritiva", "Augmentativa", "Generativa", "Conveniens"]
@english_summary "The parts of the vegetative soul are fittingly assigned as the nutritive, augmentative, and generative powers."
-/
def thesis_I_q78_a2 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a, S.estAnima a → S.genusAnimae a = .intellectivaHumana →
    S.modalis.conveniens (∀ v : SpeciesVegetativa, S.habetVegetativam a v) ∧
    (∀ v : SpeciesVegetativa, S.habetVegetativam a v)

/--
@provenance st_id="I.q78.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SensusExterior", "Visus", "Auditus", "Olfactus", "Gustus", "Tactus", "ImmutatioSpiritualis", "ImmutatioNaturalis"]
@english_summary "The five exterior senses (sight, hearing, smell, taste, touch) are properly distinguished according to their degrees of spiritual and natural immutation."
-/
def thesis_I_q78_a3 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a, S.estAnima a → S.genusAnimae a = .intellectivaHumana →
    (∀ s : SensusExterior, S.habetSensumExteriorem a s) ∧
    S.immutatioSensus .visus = .tantumSpiritualis ∧
    S.immutatioSensus .auditus = .spiritualisCumNaturaliMedii ∧
    S.immutatioSensus .olfactus = .spiritualisCumNaturaliMedii ∧
    S.immutatioSensus .gustus = .spiritualisCumNaturaliOrgani ∧
    S.immutatioSensus .tactus = .naturalisImmutatioDuplex

/--
@provenance st_id="I.q78.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SensusInterior", "SensusCommunis", "Imaginatio", "Aestimativa", "Cogitativa", "Memoria", "Conveniens"]
@english_summary "The four interior senses are suitably distinguished as common sense, imagination, estimative (cogitative in man), and memory."
-/
def thesis_I_q78_a4 {U : Type} (S : SpecI_Q75_Q78_DeHomine U) : Prop :=
  ∀ a, S.estAnima a → S.genusAnimae a = .intellectivaHumana →
    S.modalis.conveniens (∀ s : SensusInterior, S.habetSensumInteriorem a s) ∧
    (∀ s : SensusInterior, S.habetSensumInteriorem a s)

end FormalSumma.BlindB.I_Q75_Q78_DeHomine
