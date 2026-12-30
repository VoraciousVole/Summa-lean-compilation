import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Trinity

/-!
Specification-only BlindA formalization for `II_II_Q01_Q03_DeFide` (ST II-II, qq. 1-3, 22 articles).
Register: `S3_ACTION_LAW_VIRTUE` | Authorship: `AUTHENTIC_ST`.
Pure Lean 4 specification module covering the object of faith (q. 1), the interior act of faith (q. 2),
and the exterior act of confession of faith (q. 3), including explicit non-bijective Disputatio mappings
for `II-II.q1.a1` and `II-II.q2.a2`.
-/
namespace FormalSumma.BlindA.II_II_Q01_Q03_DeFide

open FormalSumma.Kernel

/-- Structural mode by which Aquinas responds to a Disputatio objection. -/
inductive StatusDisputatioResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Single edge in a many-to-many Disputatio map between objections and replies. -/
structure DisputatioLink where
  objIndex : Nat
  resIndex : Option Nat
  modus    : StatusDisputatioResponsionis
  deriving DecidableEq, Repr

/-- Structural descriptor for a Summa article's Disputatio objection-reply topology. -/
structure DisputatioForma where
  stId          : String
  numObj        : Nat
  numSc         : Nat
  numRes        : Nat
  links         : List DisputatioLink
  directRespObj : List Nat
  deriving DecidableEq, Repr

/-- Predicate identifying non-bijective Disputatio articles (e.g., an objection answered directly in `respondeo`). -/
def DisputatioForma.isNonBijective (d : DisputatioForma) : Prop :=
  d.numObj ≠ d.numRes ∨ d.directRespObj ≠ []

/-- Non-bijective Disputatio topology for `II-II.q1.a1`: 3 OBJ, 1 SC, 2 RES; OBJ 2 answered directly in `respondeo`. -/
def disputatio_II_II_q1_a1 : DisputatioForma :=
  { stId := "II-II.q1.a1"
    numObj := 3
    numSc := 1
    numRes := 2
    links :=
      [ { objIndex := 1, resIndex := some 1, modus := StatusDisputatioResponsionis.refutedPremise }
      , { objIndex := 2, resIndex := none,   modus := StatusDisputatioResponsionis.directRespondeo }
      , { objIndex := 3, resIndex := some 2, modus := StatusDisputatioResponsionis.refutedPremise } ]
    directRespObj := [2] }

/-- Non-bijective Disputatio topology for `II-II.q2.a2`: 4 OBJ, 1 SC, 3 RES; OBJ 2 answered directly in `respondeo`. -/
def disputatio_II_II_q2_a2 : DisputatioForma :=
  { stId := "II-II.q2.a2"
    numObj := 4
    numSc := 1
    numRes := 3
    links :=
      [ { objIndex := 1, resIndex := some 1, modus := StatusDisputatioResponsionis.refutedPremise }
      , { objIndex := 2, resIndex := none,   modus := StatusDisputatioResponsionis.directRespondeo }
      , { objIndex := 3, resIndex := some 2, modus := StatusDisputatioResponsionis.refutedPremise }
      , { objIndex := 4, resIndex := some 3, modus := StatusDisputatioResponsionis.refutedPremise } ]
    directRespObj := [2] }

/-- Cognitive acts of the intellect differentiated by assent, inquiry, and vision (`ST II-II, q. 2, a. 1`). -/
inductive GenusActusIntellectus where
  | dubitatio
  | suspicio
  | opinio
  | credere
  | intellectusPrincipiorum
  | scientia
  | visioBeata
  deriving DecidableEq, Repr

/-- Three senses of *cogitare* distinguished in `ST II-II, q. 2, a. 1`. -/
inductive ModusCogitandi where
  | consideratioGeneralis
  | cogitatioCumInquisitione
  | actusCogitativae
  deriving DecidableEq, Repr

/-- Threefold relational formula of the single interior act of faith (`ST II-II, q. 2, a. 2`). -/
inductive RelatioActusFidei where
  | credereDeo
  | credereDeum
  | credereInDeum
  deriving DecidableEq, Repr

/-- Epochs of salvation history governing explicit unfolding and obligation (`ST II-II, q. 1, a. 7; q. 2, aa. 7-8`). -/
inductive TempusSalvationis where
  | antePeccatum
  | postPeccatumAnteChristum
  | postGratiamRevelatam
  deriving DecidableEq, Repr

/-- Epistemic and pastoral rank among believers (`ST II-II, q. 2, aa. 6-8`). -/
inductive GradusFidelis where
  | maiorPraelatus
  | minorSimplex
  deriving DecidableEq, Repr

/-- Scholastic distinction between necessity of means and necessity of precept (`ST II-II, q. 2, a. 5`). -/
inductive RatioNecessitatis where
  | necessitasMedii
  | necessitasPraecepti
  deriving DecidableEq, Repr

/-- Thematic divisions of the articles of faith (`ST II-II, q. 1, a. 8`). -/
inductive MateriaArticuli where
  | divinitasUnitas
  | divinitasTrinitas
  | opusNaturae
  | opusGratiae
  | opusGloriae
  | christiHumanitas
  | mysteriaNativitatis
  | mysteriaPassionis
  | mysteriaExaltationis
  deriving DecidableEq, Repr

/-- Respects (`secundum quid`) operative in the distinctions across ST II-II, qq. 1-3. -/
inductive RespectusFidei where
  | exParteRei
  | exParteCredentis
  | secundumSubstantiam
  | secundumExplicationem
  | quoadModum
  | secundumIdem
  | inDiversisSubiectis
  | inOrdineAdDeum
  | proLocoEtTempore
  deriving DecidableEq, Repr

/-- Three grounds of fitting necessity for believing *praeambula fidei* (`ST II-II, q. 2, a. 4`). -/
inductive RatioPraeambuli where
  | citius
  | communius
  | certius
  deriving DecidableEq, Repr

/-- Relation of supporting human reason to the will's assent of faith (`ST II-II, q. 2, a. 10`). -/
inductive RelatioRationisHumanae where
  | praecedensAssensum
  | consequensAssensum
  deriving DecidableEq, Repr

/-- Classification of divine precepts governing denial and confession of faith (`ST II-II, q. 3, a. 2`). -/
inductive GenusPraecepti where
  | negativum
  | affirmativum
  deriving DecidableEq, Repr

/-- Specification interface modeling ST II-II, qq. 1-3 (*De Fide*, *De actu fidei interiori et exteriori*). -/
structure SpecII_II_Q01_Q03_DeFide (U : Type) where
  articulusRef                   : ArticulusId
  regestum                       : RegestumLogicum
  ratioFidei                     : Ratio
  naturaHumana                   : Natura U
  ordoModalis                    : OrdoModalis
  lexDivina                      : Lex U
  estPersonaHumana               : U → Prop
  statusViae                     : U → StatusViae
  gradusFidelis                  : U → GradusFidelis
  estHabitusFidei                : U → Prop
  estVeritasPrima                : U → Prop
  estCredibile                   : U → Prop
  estFalsum                      : U → Prop
  revelatumADeo                  : U → Prop
  inOrdineAdDeum                 : U → Prop
  estSubFide                     : U → Prop
  ratioFormalisFidei             : U → Prop
  cognitioFidei                  : U → CognitioMedium U U
  estResIncomplexa               : U → Prop
  estEnuntiabileComplexum        : U → Prop
  repraesentatPropositio         : U → U → Prop
  causalitasFidei                : U → CausalitasModus
  subiectumVisum                 : U → U → Prop
  subiectumScitum                : U → U → Prop
  subiectumCreditum              : U → U → Prop
  assensusPerVoluntatem          : U → U → Prop
  estPerSeNotum                  : U → PerSeNotumStatus
  estDemonstrabileRatione        : U → Prop
  estSupraRationem               : U → Prop
  confertRationePraeambuli       : U → RatioPraeambuli → Prop
  estPrincipiumFidei             : U → Prop
  contineturVirtute              : U → U → Prop
  estArticulusFidei              : U → Prop
  habetSpecialemDifficultatem    : U → Prop
  estDistinctusArticulus         : QualifiedPred U RespectusFidei
  substantiaArticuliInvarians    : U → TempusSalvationis → TempusSalvationis → Prop
  explicatioArticulorum          : TempusSalvationis → Nat
  materiaArticuli                : U → MateriaArticuli
  pertinetAdDivinitatem          : U → Prop
  pertinetAdHumanitatemChristi   : U → Prop
  numArticuliDivinitatis         : Nat
  numArticuliHumanitatis         : Nat
  estSymbolumFidei               : U → Prop
  colligitArticulos              : U → Prop
  conservatUnitatemFidei         : U → Prop
  estSummusPontifex              : U → Prop
  habetAuctoritatemUniversalem   : U → Prop
  potestConstituereSymbolum      : U → U → Prop
  estActusFidei                  : U → Prop
  estActusInterior               : U → Prop
  estActusExterior               : U → Prop
  genusActus                     : U → GenusActus
  genusActusIntellectus          : U → GenusActusIntellectus
  modusCogitandi                 : U → ModusCogitandi
  habetAssensumFirmum            : U → Prop
  habetInquisitionem             : U → Prop
  terminaturAdVisionem           : U → Prop
  habetUnumHabitumFidei          : U → Prop
  distinctioTriplexActus         : DistinctioReEtRatione RelatioActusFidei
  significatRatioFormalis        : RelatioActusFidei → Prop
  significatObiectumMateriale    : RelatioActusFidei → Prop
  significatFinemVoluntatis      : RelatioActusFidei → Prop
  naturaSubordinata              : U → U → Prop
  beatitudoSupernaturalis        : U → Prop
  estNecessariumAdSalutem        : U → RatioNecessitatis → Prop
  creditExplicite                : U → U → TempusSalvationis → Prop
  creditImplicite                : U → U → TempusSalvationis → Prop
  teneturAdExplicitam            : U → U → TempusSalvationis → Prop
  estMysteriumChristi            : U → Prop
  estMysteriumTrinitatis         : U → Prop
  implicatPersonamDivinam        : U → PersonaDivina → Prop
  proceditALiberoArbitrio        : U → Prop
  motumAGratiaDivina             : U → Prop
  estFidesFormataCaritate        : U → Prop
  estMeritorius                  : U → Prop
  estRatioHumana                 : U → Prop
  relatioRationis                : U → U → RelatioRationisHumanae
  estDemonstratioCogens          : U → Prop
  diminuitMeritum                : U → U → Prop
  augetMeritum                   : U → U → Prop
  estConfessioFidei              : U → Prop
  estNegatioFidei                : U → Prop
  ordinaturAdFinemFidei          : U → Prop
  estActusElicitusFidei          : U → Prop
  estActusImperatusAbAliaVirtute : U → Prop
  genusPraecepti                 : U → GenusPraecepti
  obligatSemper                  : U → Prop
  obligatAdSemper                : U → Prop
  estProLocoEtTempore            : U → Prop
  detrahitHonoriDei              : U → Prop
  impeditUtilitatemProximi       : U → Prop
  disputatio_q1_a1               : DisputatioForma
  disputatio_q2_a2               : DisputatioForma

/--
@provenance st_id="II-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "VeritasPrima", "RatioFormalis", "ObiectumMateriale", "InOrdineAdDeum", "Ratio"]
@english_summary "The formal aspect (ratio formalis) of the object of faith is First Truth revealed by God; material realities fall under faith only insofar as ordered to God. Non-bijective Disputatio: 3 OBJ, 1 SC, 2 RES (RES_1->OBJ_1, RES_2->OBJ_3; OBJ_2 answered directly in respondeo)."
-/
def thesis_II_II_q1_a1 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ x : U, S.estSubFide x →
    S.estVeritasPrima (S.cognitioFidei x).quoIntelligitur ∧
    S.revelatumADeo (S.cognitioFidei x).quoIntelligitur ∧
    S.ratioFormalisFidei (S.cognitioFidei x).quoIntelligitur ∧
    (S.estVeritasPrima (S.cognitioFidei x).quodIntelligitur ∨
      S.inOrdineAdDeum (S.cognitioFidei x).quodIntelligitur)) ∧
  S.disputatio_q1_a1 = disputatio_II_II_q1_a1 ∧
  S.disputatio_q1_a1.numObj = 3 ∧
  S.disputatio_q1_a1.numRes = 2 ∧
  2 ∈ S.disputatio_q1_a1.directRespObj ∧
  S.disputatio_q1_a1.isNonBijective

/--
@provenance st_id="II-II.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "Res", "Enuntiabile", "Complexum", "Incomplexum", "SecundumQuid"]
@english_summary "The object of faith is simple (res incomplexa) on the part of the reality believed, and complex by way of a proposition (enuntiabile) on the part of the human knower."
-/
def thesis_II_II_q1_a2 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ x : U, S.estSubFide x →
    ∃ res prop : U,
      res = (S.cognitioFidei x).quodIntelligitur ∧
      S.estResIncomplexa res ∧
      S.estEnuntiabileComplexum prop ∧
      S.repraesentatPropositio prop res

/--
@provenance st_id="II-II.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VeritasPrima", "Falsum", "RatioFormalis", "PerSe", "PerAccidens", "Habitus"]
@english_summary "Nothing false can fall per se under faith, because faith assents solely under the formal aspect of First Truth, which excludes all falsity; error arises only per accidens outside genuine revelation."
-/
def thesis_II_II_q1_a3 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ x : U, S.ratioFormalisFidei x → S.estVeritasPrima x) ∧
  (∀ x : U, S.estVeritasPrima x → ¬ S.estFalsum x) ∧
  (∀ x : U, S.estSubFide x → S.causalitasFidei x = CausalitasModus.perSe → ¬ S.estFalsum x) ∧
  (∀ x : U, S.estSubFide x → S.estFalsum x → S.causalitasFidei x = CausalitasModus.perAccidens)

/--
@provenance st_id="II-II.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "Visum", "Assensus", "Voluntas", "StatusViae", "SecundumQuid"]
@english_summary "Faith gives assent through command of the will rather than sight; hence the same object cannot simultaneously be believed and seen by the same subject in the same respect, though vision belongs to the blessed."
-/
def thesis_II_II_q1_a4 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ s p : U, S.subiectumCreditum s p → S.assensusPerVoluntatem s p ∧ ¬ S.subiectumVisum s p) ∧
  (∀ s p : U, S.statusViae s = StatusViae.comprehensorBeatus →
    S.subiectumVisum s p → ¬ S.subiectumCreditum s p)

/--
@provenance st_id="II-II.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Scientia", "Fides", "PerSeNotum", "QuoadSe", "QuoadNos", "SecundumQuid"]
@english_summary "Science proceeds from self-evident, seen principles; therefore the same person cannot simultaneously know by science and believe by faith the same object, though one person may demonstrate what another believes."
-/
def thesis_II_II_q1_a5 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ s p : U, S.subiectumScitum s p → S.subiectumVisum s p) ∧
  (∀ p : U, (S.estPerSeNotum p).quoadNos → S.estDemonstrabileRatione p) ∧
  (∀ s p : U, ¬ (S.subiectumCreditum s p ∧ S.subiectumScitum s p)) ∧
  (∀ s₁ s₂ p : U, S.subiectumScitum s₁ p → S.subiectumCreditum s₂ p → s₁ ≠ s₂)

/--
@provenance st_id="II-II.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArticulusFidei", "Credibilia", "Simpliciter", "SecundumQuid", "VeritasPrima"]
@english_summary "Credible truths are fittingly distinguished into definite articles wherever a special difficulty demands explicit formulation, while remaining simpliciter unified in First Truth."
-/
def thesis_II_II_q1_a6 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ a : U, S.estArticulusFidei a →
    S.estCredibile a ∧
    S.inOrdineAdDeum a ∧
    S.habetSpecialemDifficultatem a ∧
    ¬ S.estDistinctusArticulus.simpliciter a ∧
    S.estDistinctusArticulus.secundumQuid RespectusFidei.secundumExplicationem a) ∧
  (∀ p : U, S.estCredibile p → S.habetSpecialemDifficultatem p →
    ∃ a : U, S.estArticulusFidei a ∧ S.contineturVirtute a p)

/--
@provenance st_id="II-II.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArticulusFidei", "Substantia", "Explicatio", "SecundumQuid", "Principium"]
@english_summary "As to substance, all articles of faith are implicitly contained in the primary principles of faith across all epochs; as to explicit unfolding, the number of articles increases progressively through divine revelation."
-/
def thesis_II_II_q1_a7 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ (a : U) (t₁ t₂ : TempusSalvationis), S.estArticulusFidei a →
    S.substantiaArticuliInvarians a t₁ t₂) ∧
  (∀ a : U, S.estArticulusFidei a →
    ∃ p : U, S.estPrincipiumFidei p ∧ S.contineturVirtute p a) ∧
  S.explicatioArticulorum TempusSalvationis.antePeccatum ≤
    S.explicatioArticulorum TempusSalvationis.postPeccatumAnteChristum ∧
  S.explicatioArticulorum TempusSalvationis.postPeccatumAnteChristum ≤
    S.explicatioArticulorum TempusSalvationis.postGratiamRevelatam

/--
@provenance st_id="II-II.q1.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ArticulusFidei", "Divinitas", "Trinitas", "HumanitasChristi", "PersonaDivina"]
@english_summary "The articles of faith are suitably enumerated as fourteen: seven pertaining to the majesty of the Godhead (including the Trinity of Divine Persons) and seven pertaining to the mystery of Christ's humanity."
-/
def thesis_II_II_q1_a8 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ a : U, S.estArticulusFidei a →
    S.pertinetAdDivinitatem a ∨ S.pertinetAdHumanitatemChristi a) ∧
  S.numArticuliDivinitatis = 7 ∧
  S.numArticuliHumanitatis = 7 ∧
  (∀ a : U, S.estArticulusFidei a →
    S.materiaArticuli a = MateriaArticuli.divinitasTrinitas →
    ∀ p : PersonaDivina, S.implicatPersonamDivinam a p)

/--
@provenance st_id="II-II.q1.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Symbolum", "ArticulusFidei", "Conveniens", "Possibile", "UnitasFidei"]
@english_summary "It is fitting (conveniens, distinct from absolute necessity) to gather the articles of faith into a symbol so they may be clearly proposed to all and preserve unity of faith."
-/
def thesis_II_II_q1_a9 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ sym : U, S.estSymbolumFidei sym →
    S.ordoModalis.conveniens (S.colligitArticulos sym) ∧
    S.ordoModalis.possibile (S.colligitArticulos sym) ∧
    S.conservatUnitatemFidei sym ∧
    (∀ p : U, S.estPrincipiumFidei p → S.contineturVirtute sym p)

/--
@provenance st_id="II-II.q1.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Symbolum", "SummusPontifex", "AuctoritasUniversalis", "UnitasFidei", "Determinatio"]
@english_summary "Drawing up an authoritative edition of a symbol of faith belongs to the Sovereign Pontiff, who presides over the universal Church, in order to preserve one shared faith against emerging errors."
-/
def thesis_II_II_q1_a10 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ auth sym : U, S.estSymbolumFidei sym →
    (S.potestConstituereSymbolum auth sym →
      S.estSummusPontifex auth ∧
      S.habetAuctoritatemUniversalem auth ∧
      S.conservatUnitatemFidei sym) ∧
    (S.estSummusPontifex auth ∧ S.habetAuctoritatemUniversalem auth →
      S.potestConstituereSymbolum auth sym)

/--
@provenance st_id="II-II.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Credere", "Cogitare", "Assensus", "Dubitatio", "Opinio", "Scientia", "Intellectus"]
@english_summary "To believe is to think with assent: faith shares firm assent with science and understanding (unlike doubt, suspicion, and opinion), yet retains inquiry without terminal vision."
-/
def thesis_II_II_q2_a1 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ a : U, S.genusActusIntellectus a = GenusActusIntellectus.credere →
    S.habetAssensumFirmum a ∧
    S.modusCogitandi a = ModusCogitandi.cogitatioCumInquisitione ∧
    S.habetInquisitionem a ∧
    ¬ S.terminaturAdVisionem a) ∧
  (∀ a : U,
    (S.genusActusIntellectus a = GenusActusIntellectus.dubitatio ∨
     S.genusActusIntellectus a = GenusActusIntellectus.suspicio ∨
     S.genusActusIntellectus a = GenusActusIntellectus.opinio) →
    ¬ S.habetAssensumFirmum a) ∧
  (∀ a : U,
    (S.genusActusIntellectus a = GenusActusIntellectus.intellectusPrincipiorum ∨
     S.genusActusIntellectus a = GenusActusIntellectus.scientia ∨
     S.genusActusIntellectus a = GenusActusIntellectus.visioBeata) →
    S.terminaturAdVisionem a)

/--
@provenance st_id="II-II.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CredereDeo", "CredereDeum", "CredereInDeum", "IdemRe", "DifferensRatione", "Habitus"]
@english_summary "Believing God (formal motive), believing in a God (material object), and believing in God (final end moving the will) are three conceptual relations of one act of one habit of faith. Non-bijective Disputatio: 4 OBJ, 1 SC, 3 RES (RES_1->OBJ_1, RES_2->OBJ_3, RES_3->OBJ_4; OBJ_2 answered directly in respondeo)."
-/
def thesis_II_II_q2_a2 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ act : U, S.estActusFidei act → S.habetUnumHabitumFidei act) ∧
  (∀ r₁ r₂ : RelatioActusFidei,
    S.distinctioTriplexActus.idemRe r₁ r₂ ∧
    (r₁ ≠ r₂ → S.distinctioTriplexActus.differensRatione r₁ r₂)) ∧
  S.significatRatioFormalis RelatioActusFidei.credereDeo ∧
  S.significatObiectumMateriale RelatioActusFidei.credereDeum ∧
  S.significatFinemVoluntatis RelatioActusFidei.credereInDeum ∧
  S.disputatio_q2_a2 = disputatio_II_II_q2_a2 ∧
  S.disputatio_q2_a2.numObj = 4 ∧
  S.disputatio_q2_a2.numRes = 3 ∧
  2 ∈ S.disputatio_q2_a2.directRespObj ∧
  S.disputatio_q2_a2.isNonBijective

/--
@provenance st_id="II-II.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Beatitudo", "Ratio", "NecessariumExSuppositione", "SupraRationem"]
@english_summary "Because human nature is subordinated to supernatural beatitude exceeding natural reason, believing truths above natural reason is suppositionally necessary for salvation."
-/
def thesis_II_II_q2_a3 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ p beat : U,
    S.naturaSubordinata S.naturaHumana.principium beat →
    S.beatitudoSupernaturalis beat →
    S.estSupraRationem p →
    S.estCredibile p →
    S.ordoModalis.necessariumExSuppositione
      (S.estNecessariumAdSalutem p RatioNecessitatis.necessitasMedii)

/--
@provenance st_id="II-II.q2.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["RatioNaturalis", "PraeambulaFidei", "NecessariumExSuppositione", "Citius", "Communius", "Certius"]
@english_summary "It is necessary for salvation to accept by faith even truths provable by natural reason, so that knowledge of God may be attained more quickly (citius), more universally (communius), and more certainly (certius)."
-/
def thesis_II_II_q2_a4 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ p : U, S.estDemonstrabileRatione p → S.estCredibile p →
    S.ordoModalis.necessariumExSuppositione
      (S.estNecessariumAdSalutem p RatioNecessitatis.necessitasMedii) ∧
    S.confertRationePraeambuli p RatioPraeambuli.citius ∧
    S.confertRationePraeambuli p RatioPraeambuli.communius ∧
    S.confertRationePraeambuli p RatioPraeambuli.certius

/--
@provenance st_id="II-II.q2.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["FidesExplicita", "FidesImplicita", "NecessitasMedii", "NecessitasPraecepti", "SecundumQuid"]
@english_summary "Man is bound to believe the primary principles of faith explicitly at all times, while other credible truths may be believed implicitly through virtual containment in those principles."
-/
def thesis_II_II_q2_a5 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  (∀ (s p : U) (t : TempusSalvationis),
    S.estPersonaHumana s → S.statusViae s = StatusViae.inVia →
    S.estPrincipiumFidei p →
    S.estNecessariumAdSalutem p RatioNecessitatis.necessitasMedii ∧
    S.teneturAdExplicitam s p t) ∧
  (∀ (s q : U) (t : TempusSalvationis),
    S.estPersonaHumana s → S.estCredibile q → ¬ S.teneturAdExplicitam s q t →
    (∃ p : U, S.estPrincipiumFidei p ∧ S.creditExplicite s p t ∧ S.contineturVirtute p q) →
    S.creditImplicite s q t)

/--
@provenance st_id="II-II.q2.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["FidesExplicita", "FidesImplicita", "Maiores", "Minores", "RevelatioDivina"]
@english_summary "Not all believers are equally bound to explicit faith: teachers and superiors (maiores) are held to fuller explicit knowledge than the simple (minores), who may hold finer points implicitly."
-/
def thesis_II_II_q2_a6 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ (s₁ s₂ p : U) (t : TempusSalvationis),
    S.estPersonaHumana s₁ → S.estPersonaHumana s₂ →
    S.statusViae s₁ = StatusViae.inVia → S.statusViae s₂ = StatusViae.inVia →
    S.gradusFidelis s₁ = GradusFidelis.maiorPraelatus →
    S.gradusFidelis s₂ = GradusFidelis.minorSimplex →
    (S.teneturAdExplicitam s₂ p t → S.teneturAdExplicitam s₁ p t) ∧
    (S.teneturAdExplicitam s₁ p t →
      S.creditExplicite s₂ p t ∨ S.creditImplicite s₂ p t)

/--
@provenance st_id="II-II.q2.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MysteriumChristi", "FidesExplicita", "FidesImplicita", "NecessitasMedii", "SecundumQuid"]
@english_summary "Faith in the mystery of Christ is necessary for salvation across history; after the revelation of grace all are bound to explicit faith, while before Christ explicit obligation fell on the maiores and implicit faith sufficed for the minores."
-/
def thesis_II_II_q2_a7 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ s c : U, S.estPersonaHumana s → S.statusViae s = StatusViae.inVia →
    S.estMysteriumChristi c →
    S.estNecessariumAdSalutem c RatioNecessitatis.necessitasMedii ∧
    S.teneturAdExplicitam s c TempusSalvationis.postGratiamRevelatam ∧
    (S.gradusFidelis s = GradusFidelis.maiorPraelatus →
      S.teneturAdExplicitam s c TempusSalvationis.postPeccatumAnteChristum) ∧
    (S.gradusFidelis s = GradusFidelis.minorSimplex →
      S.creditExplicite s c TempusSalvationis.postPeccatumAnteChristum ∨
      S.creditImplicite s c TempusSalvationis.postPeccatumAnteChristum)

/--
@provenance st_id="II-II.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Trinitas", "PersonaDivina", "MysteriumChristi", "FidesExplicita", "NecessitasMedii"]
@english_summary "Explicit faith in Christ entails explicit faith in the Trinity of Divine Persons (Father, Son, Holy Spirit); hence explicit Trinitarian faith is necessary for salvation on the same terms as explicit faith in Christ."
-/
def thesis_II_II_q2_a8 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ (s c tr : U) (t : TempusSalvationis),
    S.estPersonaHumana s → S.statusViae s = StatusViae.inVia →
    S.estMysteriumChristi c → S.estMysteriumTrinitatis tr →
    (∀ p : PersonaDivina, S.implicatPersonamDivinam tr p) ∧
    S.estNecessariumAdSalutem tr RatioNecessitatis.necessitasMedii ∧
    (S.teneturAdExplicitam s c t → S.teneturAdExplicitam s tr t) ∧
    S.teneturAdExplicitam s tr TempusSalvationis.postGratiamRevelatam

/--
@provenance st_id="II-II.q2.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Meritum", "LiberumArbitrium", "Gratia", "FidesFormata", "Caritas"]
@english_summary "The interior act of faith is meritorious when, as a deliberate human act, it proceeds from free will moved by divine grace and informed by charity; absent free will or charity, merit does not obtain."
-/
def thesis_II_II_q2_a9 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ a : U, S.estActusFidei a → S.estActusInterior a →
    (S.genusActus a = GenusActus.actusHumanus ∧
      S.proceditALiberoArbitrio a ∧
      S.motumAGratiaDivina a ∧
      S.estFidesFormataCaritate a →
      S.estMeritorius a) ∧
    ((¬ S.proceditALiberoArbitrio a ∨ ¬ S.estFidesFormataCaritate a) →
      ¬ S.estMeritorius a)

/--
@provenance st_id="II-II.q2.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["RatioHumana", "Meritum", "Voluntas", "Praecedens", "Consequens", "Fides"]
@english_summary "Human reasons preceding and compelling the will's assent diminish the merit of faith by supplanting divine authority; reasons sought consequently out of devotion do not diminish merit and may increase it."
-/
def thesis_II_II_q2_a10 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ r a : U, S.estRatioHumana r → S.estActusFidei a →
    (S.relatioRationis r a = RelatioRationisHumanae.praecedensAssensum →
      S.estDemonstratioCogens r → S.diminuitMeritum r a) ∧
    (S.relatioRationis r a = RelatioRationisHumanae.consequensAssensum →
      ¬ S.diminuitMeritum r a ∧ S.augetMeritum r a)

/--
@provenance st_id="II-II.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ConfessioFidei", "ActusExterior", "ActusFidei", "ActusElicitus", "ActusImperatus", "SecundumQuid"]
@english_summary "Outward confession is properly an act of faith because it is ordered to faith's own end, while distinguishing secundum quid whether elicited directly by faith or commanded by another virtue."
-/
def thesis_II_II_q3_a1 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  ∀ c : U, S.estConfessioFidei c →
    S.estActusExterior c ∧
    S.ordinaturAdFinemFidei c ∧
    S.estActusFidei c ∧
    (S.estActusElicitusFidei c ∨ S.estActusImperatusAbAliaVirtute c)

/--
@provenance st_id="II-II.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ConfessioFidei", "LexDivina", "PraeceptumNegativum", "PraeceptumAffirmativum", "ProLocoEtTempore", "BonumCommune"]
@english_summary "Under genuine divine law, negative precepts forbidding denial of faith bind semper et ad semper, whereas affirmative precepts of confession bind semper sed non ad semper: pro loco et tempore when silence would harm God's honor or the neighbor's good."
-/
def thesis_II_II_q3_a2 {U : Type} (S : SpecII_II_Q01_Q03_DeFide U) : Prop :=
  estLexVera S.lexDivina ∧
  (∀ n : U, S.estNegatioFidei n → S.genusPraecepti n = GenusPraecepti.negativum →
    S.obligatSemper n ∧ S.obligatAdSemper n) ∧
  (∀ c : U, S.estConfessioFidei c → S.genusPraecepti c = GenusPraecepti.affirmativum →
    S.obligatSemper c ∧
    ¬ S.obligatAdSemper c ∧
    ((S.detrahitHonoriDei c ∨ S.impeditUtilitatemProximi c) →
      S.estProLocoEtTempore c ∧ S.lexDivina.praecipit c))

end FormalSumma.BlindA.II_II_Q01_Q03_DeFide
