import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q07_Q09_DeIncarnatione

/-!
@cluster "III_Q07_Q09_DeIncarnatione"
@part "III"
@articles 25
@authorship AUTHENTIC_ST
@register S1_METAPHYSICS
@provenance st_id="III.q7.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Virtus", "VirtusTheologica", "Habitus", "Conveniens", "Essentia", "Esse", "Natura", "Persona", "Hypostasis", "Viator", "Motus", "SecundumSe", "SecundumQuid", "Simpliciter", "Possibile", "Ratio", "Ens", "ActusPurus", "QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Adjudicated formalization of Summa Theologiae III, qq. 7-9 (25 articles): Christ's personal habitual grace, virtues (excluding faith and hope in a comprehensor), gifts, filial fear, gratuitous graces, prophecy, fullness, infinity, immutability, priority of the hypostatic union; Christ's capital grace as Head of the Church (men in body and soul, and angels), real identity of personal and capital grace, and contrast with ministers, the devil, and Antichrist; and Christ's created human knowledge (beatific, infused, and acquired) alongside Divine knowledge. Integrates IP-0071..IP-0075 and explicitly formalizes the three non-bijective Disputatio graphs (III.q7.a2, III.q8.a1, III.q8.a7)."
-/

namespace FormalSumma.Adjudicated.III_Q07_Q09_DeIncarnatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q07_Q09_DeIncarnatione

/-! ### Support Types & Canonical Article Identifiers -/

/-- Resolution mode linking a `Respondeo` / `Ad n` reply to a `Videtur quod` objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  deriving DecidableEq, Repr

/-- Qualified (`secundum quid`) respects employed across Scholastic `distinguo` operations
in ST III, qq. 7-9. -/
inductive RespectusChristi where
  | quoadVirtutesSineImperfectione
  | quoadVirtutesCumImperfectione
  | quoadTimoremFilialem
  | quoadTimoremServilem
  | quoadStatusComprehensoris
  | quoadStatusViatorisPassibilis
  | quoadEffectusGratiaeUniversales
  | quoadEsseNaturae
  | quoadRationemGratiae
  | quoadHabitumIpsum
  | quoadManifestationemOperum
  | quoadInfluxumInteriorem
  | quoadGubernationemExteriorem
  | quoadGradusMembrorum
  | quoadDamnatosSeparatos
  | quoadEssentiamEtRationem
  | quoadComprehensionemCreatam
  | quoadInfinitatemDei
  | quoadSpeciesInfusas
  | quoadModumAcquirendiSineIgnorantia
  deriving DecidableEq, Repr

/-- Virtues considered in `III.q7.a2`–`a4`. -/
inductive VirtusChristologica where
  | virtusMoralis
  | virtusIntellectualis
  | caritas
  | fides
  | spes
  | poenitentiaUtDolor
  deriving DecidableEq, Repr

/-- Grades of membership in Christ's mystical body (`III.q8.a3`). -/
inductive GradusMembri where
  | perGloriam
  | perCaritatem
  | perFidem
  | inPotentia
  | damnatusSeparatus
  deriving DecidableEq, Repr

/-- A single directed edge in an article's many-to-many *Disputatio* resolution graph. -/
structure NexusDisputationis where
  articulus : ArticulusId
  objIndex  : Nat
  resIndex  : Option Nat
  modus     : ModusResolutionis
  deriving DecidableEq, Repr

/-- Static census entry summarizing an article's *Disputatio* shape. -/
structure CensusDisputationis where
  articulus       : ArticulusId
  numObiectiones  : Nat
  numSedContra    : Nat
  numResponsiones : Nat
  estBiectiva     : Bool
  deriving DecidableEq, Repr

/-- Canonical register tag shared across all 25 articles of the cluster. -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S1_METAPHYSICS

/-- Canonical `ArticulusId` constants for `ST III, qq. 7-9`. -/
abbrev id_III_q7_a1  : ArticulusId := ⟨"III.q7.a1"⟩
abbrev id_III_q7_a2  : ArticulusId := ⟨"III.q7.a2"⟩
abbrev id_III_q7_a3  : ArticulusId := ⟨"III.q7.a3"⟩
abbrev id_III_q7_a4  : ArticulusId := ⟨"III.q7.a4"⟩
abbrev id_III_q7_a5  : ArticulusId := ⟨"III.q7.a5"⟩
abbrev id_III_q7_a6  : ArticulusId := ⟨"III.q7.a6"⟩
abbrev id_III_q7_a7  : ArticulusId := ⟨"III.q7.a7"⟩
abbrev id_III_q7_a8  : ArticulusId := ⟨"III.q7.a8"⟩
abbrev id_III_q7_a9  : ArticulusId := ⟨"III.q7.a9"⟩
abbrev id_III_q7_a10 : ArticulusId := ⟨"III.q7.a10"⟩
abbrev id_III_q7_a11 : ArticulusId := ⟨"III.q7.a11"⟩
abbrev id_III_q7_a12 : ArticulusId := ⟨"III.q7.a12"⟩
abbrev id_III_q7_a13 : ArticulusId := ⟨"III.q7.a13"⟩
abbrev id_III_q8_a1  : ArticulusId := ⟨"III.q8.a1"⟩
abbrev id_III_q8_a2  : ArticulusId := ⟨"III.q8.a2"⟩
abbrev id_III_q8_a3  : ArticulusId := ⟨"III.q8.a3"⟩
abbrev id_III_q8_a4  : ArticulusId := ⟨"III.q8.a4"⟩
abbrev id_III_q8_a5  : ArticulusId := ⟨"III.q8.a5"⟩
abbrev id_III_q8_a6  : ArticulusId := ⟨"III.q8.a6"⟩
abbrev id_III_q8_a7  : ArticulusId := ⟨"III.q8.a7"⟩
abbrev id_III_q8_a8  : ArticulusId := ⟨"III.q8.a8"⟩
abbrev id_III_q9_a1  : ArticulusId := ⟨"III.q9.a1"⟩
abbrev id_III_q9_a2  : ArticulusId := ⟨"III.q9.a2"⟩
abbrev id_III_q9_a3  : ArticulusId := ⟨"III.q9.a3"⟩
abbrev id_III_q9_a4  : ArticulusId := ⟨"III.q9.a4"⟩

/-! ### Canonical Carrier State (`III_Q07_Q09_DeIncarnationeState`) -/

/-- Canonical Adjudicated carrier state for cluster `III_Q07_Q09_DeIncarnatione`.

All cluster-specific doctrinal laws and dialectical soundness constraints are deliberately
placed in `RespondeoBody` (NOT baked into structure invariants), so that an Adversarial
Verifier can both instantiate `III_Q07_Q09_DeIncarnationeState` directly over `Ω₀` AND flip
individual fields with `{ M₀ with ... }` to build counterfeit-satisfiable mutants witnessing
`Mutant M ∧ ¬ RespondeoBody M`. -/
structure III_Q07_Q09_DeIncarnationeState where
  -- Explicit implicit-premise bundle (IP-0071..IP-0075)
  ip          : FormalSumma.ImplicitPremises.III_Q07_Q09_DeIncarnatione.ImplicitPremisesIII_Q07_Q09_DeIncarnatione
  -- Kernel metaphysical and modal anchors
  U           : Type
  ontologia   : OntologiaPrima U
  ordoModalis : OrdoModalis
  -- Designated Christological and ecclesiological entities
  animaChristi           : U
  verbumDivinum          : U
  naturaHumanaChristi    : U
  gratiaHabitualisChristi : U
  gratiaUnionisChristi   : U
  gratiaCapitisChristi   : U
  ecclesia               : U
  ministerEcclesiae      : U
  diabolus               : U
  antichristus           : U
  angelus                : U
  scientiaDivina         : U
  scientiaBeata          : U
  scientiaInfusa         : U
  scientiaAcquisita      : U
  -- Concept-locked Lexicon & Distinctions witnesses
  esseGratiae            : Esse U
  essentiaAnimae         : Essentia U
  naturaHumana           : Natura U
  suppositumVerbi        : Suppositum U
  ratioGratiaeHabitualis : Ratio
  ratioGratiaeCapitis    : Ratio
  distinctioGratiae      : DistinctioReEtRatione Ratio
  mediumBeatificum       : CognitioMedium Ratio Ratio
  mediumInfusum          : CognitioMedium Ratio Ratio
  mediumAcquisitum       : CognitioMedium Ratio Ratio
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predVirtus            : QualifiedPred U RespectusChristi
  predTimor             : QualifiedPred U RespectusChristi
  predProphetia         : QualifiedPred U RespectusChristi
  predPlenitudo         : QualifiedPred U RespectusChristi
  predInfinitas         : QualifiedPred U RespectusChristi
  predAugmentum         : QualifiedPred U RespectusChristi
  predCaputEcclesiae    : QualifiedPred U RespectusChristi
  predCaputOmnium       : QualifiedPred U RespectusChristi
  predGratiaCapitis     : QualifiedPred U RespectusChristi
  predScientiaBeata     : QualifiedPred U RespectusChristi
  predScientiaInfusa    : QualifiedPred U RespectusChristi
  predScientiaAcquisita : QualifiedPred U RespectusChristi
  -- Core doctrinal predicates: Q7 (Habitual grace of Christ)
  gratiaHabitualisInAnima                    : U → Prop
  conveniensGratiaHabitualis                 : Prop
  proximitasAdFontemGratiae                  : U → Prop
  operatioNobilissimaAnimae                  : U → Prop
  redundantiaInAlios                         : U → Prop
  virtusInChristo                            : VirtusChristologica → Prop
  statusAnimaeChristi                        : StatusViae → Prop
  visioEssentiaeDivinae                      : U → Prop
  donaSpiritusSanctiInChristo                : Prop
  donumTimorisFilialis                       : Prop
  donumTimorisServilis                       : Prop
  gratiaeGratisDataeInChristo                : Prop
  prophetiaInChristoUtPerfectionis           : Prop
  prophetiaCumAenigmate                      : Prop
  plenitudoGratiaeIntensive                  : Prop
  plenitudoGratiaeExtensive                  : Prop
  plenitudoPropriaChristoExParteGratiae      : Prop
  plenitudoParticipataExParteHabentis        : U → Prop
  gratiaUnionisInfinita                      : Prop
  gratiaHabitualisInfinitaSecundumRationem   : Prop
  gratiaHabitualisInfinitaSecundumEsseNaturae : Prop
  gratiaHabitualisPotestAugeri               : Prop
  manifestatioGratiaeInOperibusCrescit       : Prop
  unioPriorNaturaQuamGratiaHabitualis        : Prop
  unioPriorTemporeQuamGratiaHabitualis       : Prop
  -- Core doctrinal predicates: Q8 (Grace of Christ as Head of the Church)
  estCaputEcclesiae                      : U → Prop
  caputPerOrdinemPerfectionemInfluxum    : U → Prop
  caputQuantumAdAnimas                   : U → Prop
  caputQuantumAdCorpora                  : U → Prop
  caputOmniumHominumSecundumGradus       : U → GradusMembri → Prop
  membrumInActuVelPotentia               : GradusMembri → Prop
  caputAngelorum                         : U → Prop
  ecclesiaUnaExHominibusEtAngelis        : Prop
  influxusInteriorGratiae                : U → Prop
  gubernatioExteriorMinisterialis        : U → Prop
  caputMalorumPerSuggestionemExteriorem  : U → Prop
  caputMalorumPerInfluxumInteriorem      : U → Prop
  caputMalorumPerSimilitudinemMalitiae   : U → Prop
  caputOmniumMalorumOmniTempore          : U → Prop
  -- Core doctrinal predicates: Q9 (Christ's knowledge in general)
  habetScientiamCreatam                  : U → Prop
  habetScientiamDivinam                  : U → Prop
  intellectusHumanusFrustra              : Prop
  habetScientiamBeatam                   : U → Prop
  reductioIntellectusAdActum             : Prop
  habetScientiamInfusam                  : U → Prop
  perfectioIntellectusPossibilis         : Prop
  habetScientiamAcquisitam               : U → Prop
  intellectusAgensAbstractioAPhantasmate : Prop
  ignorantiaAnteAcquisitionem            : Prop
  -- Many-to-many *Disputatio* predicates
  obiectioHold   : ArticulusId → Nat → Prop
  sedContraHold  : ArticulusId → Nat → Prop
  respondeoHold  : ArticulusId → Prop
  responsioHold  : ArticulusId → Nat → Prop
  nexusResolvit  : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness clause linking `nexusResolvit` edges to refuted or distinguished objections. -/
def DisputatioSound (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i, M.nexusResolvit ⟨a, i, none, ModusResolutionis.absorbedInRespondeo⟩ →
    M.respondeoHold a ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic/Patristic implicit premises `IP-0071..IP-0075`. -/
def ImplicitPremisesActive (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.ip.ip0071_proximitasFontisEtHabitusOperativi ∧
  M.ip.ip0072_visioBeatificaExcluditIncertitudinem ∧
  M.ip.ip0073_plenitudoIntensiveFinitaEtImmutabilis ∧
  M.ip.ip0074_gratiaCapitisIdemReCumHabituali ∧
  M.ip.ip0075_actusReducitPotentiamEtIntegritasNaturae

/-- `III.q7.a1`: Habitual grace in Christ's soul as a created accidental habit flowing from proximity
to the Word (`IP-0071`). -/
def Body_III_q7_a1 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.gratiaHabitualisInAnima M.animaChristi ∧
  M.ordoModalis.conveniens M.conveniensGratiaHabitualis ∧
  M.proximitasAdFontemGratiae M.animaChristi ∧
  M.operatioNobilissimaAnimae M.animaChristi ∧
  M.redundantiaInAlios M.animaChristi ∧
  M.ontologia.gradus M.gratiaHabitualisChristi = GradusEntis.accidensInhaerens ∧
  M.ontologia.gradus M.verbumDivinum = GradusEntis.actusPurusDeus ∧
  M.respondeoHold id_III_q7_a1 ∧
  M.sedContraHold id_III_q7_a1 1 ∧
  M.nexusResolvit ⟨id_III_q7_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q7.a2` [NON-BIJ]: Virtues in Christ flowing from habitual grace into the soul's powers,
excluding only virtues that imply imperfection; `RES_1` distinguishes `OBJ_1, OBJ_2, OBJ_3`. -/
def Body_III_q7_a2 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.virtusInChristo VirtusChristologica.virtusMoralis ∧
  M.virtusInChristo VirtusChristologica.virtusIntellectualis ∧
  M.virtusInChristo VirtusChristologica.caritas ∧
  ¬ M.virtusInChristo VirtusChristologica.poenitentiaUtDolor ∧
  ¬ M.predVirtus.simpliciter M.animaChristi ∧
  M.predVirtus.secundumQuid RespectusChristi.quoadVirtutesSineImperfectione M.animaChristi ∧
  ¬ M.predVirtus.secundumQuid RespectusChristi.quoadVirtutesCumImperfectione M.animaChristi ∧
  M.respondeoHold id_III_q7_a2 ∧
  M.sedContraHold id_III_q7_a2 1 ∧
  M.nexusResolvit ⟨id_III_q7_a2, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a2, 2, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a2, 3, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q7.a3`: Christ lacked faith because beatific vision excludes the obscurity of things
unseen (`IP-0072`). -/
def Body_III_q7_a3 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  ¬ M.virtusInChristo VirtusChristologica.fides ∧
  M.visioEssentiaeDivinae M.animaChristi ∧
  M.statusAnimaeChristi StatusViae.comprehensorBeatus ∧
  ¬ M.statusAnimaeChristi StatusViae.inVia ∧
  M.respondeoHold id_III_q7_a3 ∧
  M.sedContraHold id_III_q7_a3 1 ∧
  M.nexusResolvit ⟨id_III_q7_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q7.a4`: Christ lacked the theological virtue of hope as expectation of absent beatitude
because He was a comprehensor from conception (`IP-0072`). -/
def Body_III_q7_a4 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  ¬ M.virtusInChristo VirtusChristologica.spes ∧
  M.statusAnimaeChristi StatusViae.comprehensorBeatus ∧
  M.visioEssentiaeDivinae M.animaChristi ∧
  M.respondeoHold id_III_q7_a4 ∧
  M.sedContraHold id_III_q7_a4 1 ∧
  M.nexusResolvit ⟨id_III_q7_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q7.a5`: All seven gifts of the Holy Spirit were most excellently in Christ (`IP-0071`). -/
def Body_III_q7_a5 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.donaSpiritusSanctiInChristo ∧
  M.gratiaHabitualisInAnima M.animaChristi ∧
  M.respondeoHold id_III_q7_a5 ∧
  M.sedContraHold id_III_q7_a5 1 ∧
  M.nexusResolvit ⟨id_III_q7_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q7.a6`: Christ possessed the gift of filial fear (reverence toward the Father), not servile
fear of punishment or own sin. -/
def Body_III_q7_a6 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.donumTimorisFilialis ∧
  ¬ M.donumTimorisServilis ∧
  ¬ M.predTimor.simpliciter M.animaChristi ∧
  M.predTimor.secundumQuid RespectusChristi.quoadTimoremFilialem M.animaChristi ∧
  ¬ M.predTimor.secundumQuid RespectusChristi.quoadTimoremServilem M.animaChristi ∧
  M.respondeoHold id_III_q7_a6 ∧
  M.sedContraHold id_III_q7_a6 1 ∧
  M.nexusResolvit ⟨id_III_q7_a6, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q7.a7`: Christ possessed all gratuitous graces (*gratiae gratis datae*) in the highest
degree as supreme Teacher of faith and grace. -/
def Body_III_q7_a7 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.gratiaeGratisDataeInChristo ∧
  M.redundantiaInAlios M.animaChristi ∧
  M.respondeoHold id_III_q7_a7 ∧
  M.sedContraHold id_III_q7_a7 1 ∧
  M.nexusResolvit ⟨id_III_q7_a7, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a7, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q7.a8`: Christ possessed prophecy *per modum perfectionis* (not enigma) as *viator*
*secundum quid* while remaining a comprehensor *simpliciter* (`IP-0072`). -/
def Body_III_q7_a8 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.prophetiaInChristoUtPerfectionis ∧
  ¬ M.prophetiaCumAenigmate ∧
  ¬ M.predProphetia.simpliciter M.animaChristi ∧
  M.predProphetia.secundumQuid RespectusChristi.quoadStatusViatorisPassibilis M.animaChristi ∧
  M.respondeoHold id_III_q7_a8 ∧
  M.sedContraHold id_III_q7_a8 1 ∧
  M.nexusResolvit ⟨id_III_q7_a8, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a8, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a8, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q7.a9`: Christ possessed both intensive and extensive fullness of grace (`IP-0073`). -/
def Body_III_q7_a9 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.plenitudoGratiaeIntensive ∧
  M.plenitudoGratiaeExtensive ∧
  ¬ M.predPlenitudo.simpliciter M.animaChristi ∧
  M.predPlenitudo.secundumQuid RespectusChristi.quoadEffectusGratiaeUniversales M.animaChristi ∧
  M.respondeoHold id_III_q7_a9 ∧
  M.sedContraHold id_III_q7_a9 1 ∧
  M.nexusResolvit ⟨id_III_q7_a9, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a9, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a9, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q7.a10`: Absolute fullness of grace *ex parte ipsius gratiae* is proper to Christ alone,
whereas saints participate fullness *ex parte habentis* (`IP-0073`). -/
def Body_III_q7_a10 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.plenitudoPropriaChristoExParteGratiae ∧
  M.plenitudoParticipataExParteHabentis M.ecclesia ∧
  M.respondeoHold id_III_q7_a10 ∧
  M.sedContraHold id_III_q7_a10 1 ∧
  M.nexusResolvit ⟨id_III_q7_a10, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a10, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a10, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q7.a11`: Grace of union is infinite *simpliciter*, whereas Christ's created habitual grace
is finite *secundum esse naturae* and infinite *secundum rationem gratiae* (`IP-0073`). -/
def Body_III_q7_a11 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.gratiaUnionisInfinita ∧
  M.gratiaHabitualisInfinitaSecundumRationem ∧
  ¬ M.gratiaHabitualisInfinitaSecundumEsseNaturae ∧
  ¬ M.predInfinitas.simpliciter M.gratiaHabitualisChristi ∧
  M.predInfinitas.secundumQuid RespectusChristi.quoadRationemGratiae M.gratiaHabitualisChristi ∧
  ¬ M.predInfinitas.secundumQuid RespectusChristi.quoadEsseNaturae M.gratiaHabitualisChristi ∧
  M.respondeoHold id_III_q7_a11 ∧
  M.sedContraHold id_III_q7_a11 1 ∧
  M.nexusResolvit ⟨id_III_q7_a11, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a11, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a11, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q7.a12`: Christ's habitual grace could not increase in habit because it attained the
summit of the species, advancing only in outward manifestation (`IP-0073`). -/
def Body_III_q7_a12 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  ¬ M.gratiaHabitualisPotestAugeri ∧
  M.manifestatioGratiaeInOperibusCrescit ∧
  ¬ M.predAugmentum.simpliciter M.gratiaHabitualisChristi ∧
  M.predAugmentum.secundumQuid RespectusChristi.quoadManifestationemOperum M.gratiaHabitualisChristi ∧
  ¬ M.predAugmentum.secundumQuid RespectusChristi.quoadHabitumIpsum M.gratiaHabitualisChristi ∧
  M.respondeoHold id_III_q7_a12 ∧
  M.sedContraHold id_III_q7_a12 1 ∧
  M.nexusResolvit ⟨id_III_q7_a12, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a12, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a12, 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q7.a13`: Christ's habitual grace followed the hypostatic union by priority of nature,
not by priority of time (`IP-0071`). -/
def Body_III_q7_a13 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.unioPriorNaturaQuamGratiaHabitualis ∧
  ¬ M.unioPriorTemporeQuamGratiaHabitualis ∧
  M.respondeoHold id_III_q7_a13 ∧
  M.sedContraHold id_III_q7_a13 1 ∧
  M.nexusResolvit ⟨id_III_q7_a13, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a13, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q7_a13, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q8.a1` [NON-BIJ]: Christ is the Head of the mystical body of the Church by order,
perfection, and spiritual influx (`IP-0074`); `RES_2` distinguishes `OBJ_1, OBJ_2, OBJ_3`. -/
def Body_III_q8_a1 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.estCaputEcclesiae M.ecclesia ∧
  M.caputPerOrdinemPerfectionemInfluxum M.ecclesia ∧
  ¬ M.predCaputEcclesiae.simpliciter M.ecclesia ∧
  M.predCaputEcclesiae.secundumQuid RespectusChristi.quoadInfluxumInteriorem M.ecclesia ∧
  M.respondeoHold id_III_q8_a1 ∧
  M.sedContraHold id_III_q8_a1 1 ∧
  M.nexusResolvit ⟨id_III_q8_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a1, 1, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a1, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a1, 3, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q8.a2`: Christ is the Head of men both as to their souls (principally) and as to their
bodies (overflowing through the soul and Christ's bodily instrumentality). -/
def Body_III_q8_a2 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.caputQuantumAdAnimas M.ecclesia ∧
  M.caputQuantumAdCorpora M.ecclesia ∧
  M.respondeoHold id_III_q8_a2 ∧
  M.sedContraHold id_III_q8_a2 1 ∧
  M.nexusResolvit ⟨id_III_q8_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q8.a3`: Christ is Head of all men according to diverse grades (glory, charity, faith,
potency), excluding the permanently damned. -/
def Body_III_q8_a3 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.caputOmniumHominumSecundumGradus M.ecclesia GradusMembri.perGloriam ∧
  M.caputOmniumHominumSecundumGradus M.ecclesia GradusMembri.perCaritatem ∧
  M.caputOmniumHominumSecundumGradus M.ecclesia GradusMembri.perFidem ∧
  M.caputOmniumHominumSecundumGradus M.ecclesia GradusMembri.inPotentia ∧
  ¬ M.membrumInActuVelPotentia GradusMembri.damnatusSeparatus ∧
  ¬ M.predCaputOmnium.simpliciter M.ecclesia ∧
  M.predCaputOmnium.secundumQuid RespectusChristi.quoadGradusMembrorum M.ecclesia ∧
  ¬ M.predCaputOmnium.secundumQuid RespectusChristi.quoadDamnatosSeparatos M.ecclesia ∧
  M.respondeoHold id_III_q8_a3 ∧
  M.sedContraHold id_III_q8_a3 1 ∧
  M.nexusResolvit ⟨id_III_q8_a3, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a3, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q8.a4`: Christ is the Head of the angels because men and angels form one Church ordered
to the same end of glory. -/
def Body_III_q8_a4 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.caputAngelorum M.angelus ∧
  M.ecclesiaUnaExHominibusEtAngelis ∧
  M.ontologia.gradus M.angelus = GradusEntis.substantiaSeparataAngelus ∧
  M.respondeoHold id_III_q8_a4 ∧
  M.sedContraHold id_III_q8_a4 1 ∧
  M.nexusResolvit ⟨id_III_q8_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q8.a5`: Christ's capital grace (*gratia capitis*) is really identical (`idemRe`) with His
personal habitual grace and distinct only in conceptual aspect (`differensRatione`, `IP-0074`). -/
def Body_III_q8_a5 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.distinctioGratiae.idemRe M.ratioGratiaeHabitualis M.ratioGratiaeCapitis ∧
  M.distinctioGratiae.differensRatione M.ratioGratiaeHabitualis M.ratioGratiaeCapitis ∧
  ¬ M.predGratiaCapitis.simpliciter M.gratiaCapitisChristi ∧
  M.predGratiaCapitis.secundumQuid RespectusChristi.quoadEssentiamEtRationem M.gratiaCapitisChristi ∧
  M.respondeoHold id_III_q8_a5 ∧
  M.sedContraHold id_III_q8_a5 1 ∧
  M.nexusResolvit ⟨id_III_q8_a5, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q8.a6`: Being Head of the Church by interior influx of grace is proper to Christ alone;
ministers exercise only exterior instrumental government (`IP-0074`). -/
def Body_III_q8_a6 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.influxusInteriorGratiae M.gratiaCapitisChristi ∧
  ¬ M.influxusInteriorGratiae M.ministerEcclesiae ∧
  M.gubernatioExteriorMinisterialis M.ministerEcclesiae ∧
  M.respondeoHold id_III_q8_a6 ∧
  M.sedContraHold id_III_q8_a6 1 ∧
  M.nexusResolvit ⟨id_III_q8_a6, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q8.a7` [NON-BIJ]: The devil is head of all the wicked by exterior suggestion and
leadership, not by interior compulsion of the will; `RES_2` refutes `OBJ_1, OBJ_2, OBJ_3`. -/
def Body_III_q8_a7 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.caputMalorumPerSuggestionemExteriorem M.diabolus ∧
  ¬ M.caputMalorumPerInfluxumInteriorem M.diabolus ∧
  M.respondeoHold id_III_q8_a7 ∧
  M.sedContraHold id_III_q8_a7 1 ∧
  M.nexusResolvit ⟨id_III_q8_a7, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a7, 1, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a7, 3, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a7, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q8.a8`: Antichrist is called head of the wicked by likeness of consummate malice, not by
universal influx over all wicked of all times. -/
def Body_III_q8_a8 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.caputMalorumPerSimilitudinemMalitiae M.antichristus ∧
  ¬ M.caputOmniumMalorumOmniTempore M.antichristus ∧
  M.respondeoHold id_III_q8_a8 ∧
  M.sedContraHold id_III_q8_a8 1 ∧
  M.nexusResolvit ⟨id_III_q8_a8, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a8, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q8_a8, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q9.a1`: Besides uncreated Divine knowledge, Christ possessed created human knowledge so
that His assumed human intellect would not be idle (`IP-0075`). -/
def Body_III_q9_a1 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.habetScientiamDivinam M.verbumDivinum ∧
  M.habetScientiamCreatam M.animaChristi ∧
  ¬ M.intellectusHumanusFrustra ∧
  M.respondeoHold id_III_q9_a1 ∧
  M.sedContraHold id_III_q9_a1 1 ∧
  M.nexusResolvit ⟨id_III_q9_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q9_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q9_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q9.a2`: Christ possessed the beatific knowledge of comprehensors, reducing His human
intellect to supreme act (`IP-0075`). -/
def Body_III_q9_a2 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.habetScientiamBeatam M.animaChristi ∧
  M.reductioIntellectusAdActum ∧
  ¬ M.predScientiaBeata.simpliciter M.scientiaBeata ∧
  M.predScientiaBeata.secundumQuid RespectusChristi.quoadComprehensionemCreatam M.scientiaBeata ∧
  ¬ M.predScientiaBeata.secundumQuid RespectusChristi.quoadInfinitatemDei M.scientiaBeata ∧
  M.respondeoHold id_III_q9_a2 ∧
  M.sedContraHold id_III_q9_a2 1 ∧
  M.nexusResolvit ⟨id_III_q9_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q9_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q9_a2, 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q9.a3`: Christ possessed imprinted or infused knowledge perfecting His passive intellect
via intelligible species proportioned to the human mind (`IP-0075`). -/
def Body_III_q9_a3 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.habetScientiamInfusam M.animaChristi ∧
  M.perfectioIntellectusPossibilis ∧
  M.mediumInfusum.quodIntelligitur ≠ M.mediumInfusum.quoIntelligitur ∧
  ¬ M.predScientiaInfusa.simpliciter M.scientiaInfusa ∧
  M.predScientiaInfusa.secundumQuid RespectusChristi.quoadSpeciesInfusas M.scientiaInfusa ∧
  M.respondeoHold id_III_q9_a3 ∧
  M.sedContraHold id_III_q9_a3 1 ∧
  M.nexusResolvit ⟨id_III_q9_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q9_a3, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q9_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q9.a4`: Christ possessed acquired (experimental) knowledge through His active intellect
abstracting species from phantasms, without prior ignorance (`IP-0075`). -/
def Body_III_q9_a4 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.habetScientiamAcquisitam M.animaChristi ∧
  M.intellectusAgensAbstractioAPhantasmate ∧
  ¬ M.ignorantiaAnteAcquisitionem ∧
  M.mediumAcquisitum.quodIntelligitur ≠ M.mediumAcquisitum.quoIntelligitur ∧
  ¬ M.predScientiaAcquisita.simpliciter M.scientiaAcquisita ∧
  M.predScientiaAcquisita.secundumQuid RespectusChristi.quoadModumAcquirendiSineIgnorantia M.scientiaAcquisita ∧
  M.respondeoHold id_III_q9_a4 ∧
  M.sedContraHold id_III_q9_a4 1 ∧
  M.nexusResolvit ⟨id_III_q9_a4, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q9_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q9_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- Conjunction of Question 7 article bodies (`III.q7.a1`..`a13`). -/
def Body_Q7 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  Body_III_q7_a1 M ∧ Body_III_q7_a2 M ∧ Body_III_q7_a3 M ∧ Body_III_q7_a4 M ∧
  Body_III_q7_a5 M ∧ Body_III_q7_a6 M ∧ Body_III_q7_a7 M ∧ Body_III_q7_a8 M ∧
  Body_III_q7_a9 M ∧ Body_III_q7_a10 M ∧ Body_III_q7_a11 M ∧ Body_III_q7_a12 M ∧
  Body_III_q7_a13 M

/-- Conjunction of Question 8 article bodies (`III.q8.a1`..`a8`). -/
def Body_Q8 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  Body_III_q8_a1 M ∧ Body_III_q8_a2 M ∧ Body_III_q8_a3 M ∧ Body_III_q8_a4 M ∧
  Body_III_q8_a5 M ∧ Body_III_q8_a6 M ∧ Body_III_q8_a7 M ∧ Body_III_q8_a8 M

/-- Conjunction of Question 9 article bodies (`III.q9.a1`..`a4`). -/
def Body_Q9 (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  Body_III_q9_a1 M ∧ Body_III_q9_a2 M ∧ Body_III_q9_a3 M ∧ Body_III_q9_a4 M

/-- Master restrictive conjunction encoding the authentic *Respondeo* doctrine of all 25 articles
in `III_Q07_Q09_DeIncarnatione`, explicitly gated on `ImplicitPremisesActive` (`IP-0071..IP-0075`)
and `DisputatioSound`. Negating any individual doctrinal thesis, `IP` field, or dialectical edge
yields a satisfiable counterfeit mutant `Mutant M ∧ ¬ RespondeoBody M`. -/
def RespondeoBody (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_Q7 M ∧
  Body_Q8 M ∧
  Body_Q9 M

/-! ### Twenty-Five Proved Article Theorems (`ST III, qq. 7-9`) -/

/--
@provenance st_id="III.q7.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Habitus", "Conveniens", "Possibile", "Essentia", "ActusPurus"]
@english_summary "Whether in the soul of Christ there was any habitual grace. Proves via IP-0071 and Kernel modality/ontology that Christ's human soul fittingly and possibly received created habitual grace as an inherent accident from its proximity to the Word, refuting all three objections."
-/
theorem thm_III_q7_a1 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0071_proximitasFontisEtHabitusOperativi ∧
    M.gratiaHabitualisInAnima M.animaChristi ∧
    M.ordoModalis.possibile M.conveniensGratiaHabitualis ∧
    M.proximitasAdFontemGratiae M.animaChristi ∧
    M.operatioNobilissimaAnimae M.animaChristi ∧
    M.redundantiaInAlios M.animaChristi ∧
    (M.ontologia.aptitudoAdSubiectum M.gratiaHabitualisChristi ∧
     M.ontologia.inhaerentiaActualis M.gratiaHabitualisChristi) ∧
    (M.ontologia.esseIdemCumEssentia M.verbumDivinum ∧
     ¬ M.ontologia.habetPotentiamPass M.verbumDivinum) ∧
    M.sedContraHold id_III_q7_a1 1 ∧
    ¬ M.obiectioHold id_III_q7_a1 1 ∧
    ¬ M.obiectioHold id_III_q7_a1 2 ∧
    ¬ M.obiectioHold id_III_q7_a1 3 := by
  rcases hB with ⟨hIP, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ7.1 with ⟨hGr, hConv, hProx, hOp, hRed, hDegGr, hDegV, _, hSC, e1, e2, e3⟩
  have hAct := actusPurus_excludit_compositionem M.ontologia M.verbumDivinum hDegV
  exact ⟨hIP.1, hGr, M.ordoModalis.conv_impl_poss _ hConv, hProx, hOp, hRed,
         ⟨M.ontologia.accidens_aptitudo _ (Or.inl hDegGr), M.ontologia.inhaerens_actualis _ hDegGr⟩,
         ⟨hAct.1, hAct.2.1⟩, hSC,
         (hR id_III_q7_a1 1 1 e1).2,
         (hR id_III_q7_a1 2 2 e2).2,
         (hR id_III_q7_a1 3 3 e3).2⟩

/--
@provenance st_id="III.q7.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Gratia", "Habitus", "SecundumQuid", "Simpliciter"]
@english_summary "Whether in Christ there were virtues. Proves Christ possessed all virtues without imperfection flowing from habitual grace (IP-0071), while lacking virtues implying defect, and explicitly captures the non-bijective Disputatio where RES_1 distinguishes OBJ_1, OBJ_2, and OBJ_3 alongside RES_2 and RES_3."
-/
theorem thm_III_q7_a2 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0071_proximitasFontisEtHabitusOperativi ∧
    M.virtusInChristo VirtusChristologica.virtusMoralis ∧
    M.virtusInChristo VirtusChristologica.virtusIntellectualis ∧
    M.virtusInChristo VirtusChristologica.caritas ∧
    ¬ M.virtusInChristo VirtusChristologica.poenitentiaUtDolor ∧
    (¬ M.predVirtus.simpliciter M.animaChristi ∧
     M.predVirtus.secundumQuid RespectusChristi.quoadVirtutesSineImperfectione M.animaChristi) ∧
    ¬ M.predVirtus.secundumQuid RespectusChristi.quoadVirtutesCumImperfectione M.animaChristi ∧
    M.nexusResolvit ⟨id_III_q7_a2, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
    M.nexusResolvit ⟨id_III_q7_a2, 2, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
    M.nexusResolvit ⟨id_III_q7_a2, 3, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
    M.responsioHold id_III_q7_a2 1 ∧
    M.sedContraHold id_III_q7_a2 1 ∧
    ¬ M.obiectioHold id_III_q7_a2 1 ∧
    ¬ M.obiectioHold id_III_q7_a2 2 ∧
    ¬ M.obiectioHold id_III_q7_a2 3 := by
  rcases hB with ⟨hIP, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ7.2.1 with ⟨hVM, hVI, hCar, hPoen, hNS, hSQ, hNSQ, _, hSC, e11, e21, e31, e22, e33⟩
  exact ⟨hIP.1, hVM, hVI, hCar, hPoen,
         distinguo_simpliciter_secundumQuid M.predVirtus M.animaChristi
           RespectusChristi.quoadVirtutesSineImperfectione hNS hSQ,
         hNSQ, e11, e21, e31,
         (hD id_III_q7_a2 1 1 e11).1, hSC,
         (hD id_III_q7_a2 1 1 e11).2,
         (hR id_III_q7_a2 2 2 e22).2,
         (hR id_III_q7_a2 3 3 e33).2⟩

/--
@provenance st_id="III.q7.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["VirtusTheologica", "Viator", "Essentia", "Ratio"]
@english_summary "Whether in Christ there was faith. Proves via IP-0072 that Christ lacked faith because from the first moment of His conception He was a comprehensor enjoying the beatific vision of God's essence, refuting all three objections."
-/
theorem thm_III_q7_a3 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0072_visioBeatificaExcluditIncertitudinem ∧
    ¬ M.virtusInChristo VirtusChristologica.fides ∧
    M.visioEssentiaeDivinae M.animaChristi ∧
    M.statusAnimaeChristi StatusViae.comprehensorBeatus ∧
    ¬ M.statusAnimaeChristi StatusViae.inVia ∧
    M.sedContraHold id_III_q7_a3 1 ∧
    ¬ M.obiectioHold id_III_q7_a3 1 ∧
    ¬ M.obiectioHold id_III_q7_a3 2 ∧
    ¬ M.obiectioHold id_III_q7_a3 3 := by
  rcases hB with ⟨hIP, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ7.2.2.1 with ⟨hNoF, hVis, hComp, hNoVia, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.1, hNoF, hVis, hComp, hNoVia, hSC,
         (hR id_III_q7_a3 1 1 e1).2,
         (hR id_III_q7_a3 2 2 e2).2,
         (hR id_III_q7_a3 3 3 e3).2⟩

/--
@provenance st_id="III.q7.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["VirtusTheologica", "Viator", "Ratio"]
@english_summary "Whether in Christ there was hope. Proves via IP-0072 that Christ lacked the theological virtue of hope because He already possessed beatific fruition as comprehensor from conception, refuting all three objections."
-/
theorem thm_III_q7_a4 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0072_visioBeatificaExcluditIncertitudinem ∧
    ¬ M.virtusInChristo VirtusChristologica.spes ∧
    M.statusAnimaeChristi StatusViae.comprehensorBeatus ∧
    M.visioEssentiaeDivinae M.animaChristi ∧
    M.sedContraHold id_III_q7_a4 1 ∧
    ¬ M.obiectioHold id_III_q7_a4 1 ∧
    ¬ M.obiectioHold id_III_q7_a4 2 ∧
    ¬ M.obiectioHold id_III_q7_a4 3 := by
  rcases hB with ⟨hIP, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ7.2.2.2.1 with ⟨hNoS, hComp, hVis, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.1, hNoS, hComp, hVis, hSC,
         (hR id_III_q7_a4 1 1 e1).2,
         (hR id_III_q7_a4 2 2 e2).2,
         (hR id_III_q7_a4 3 3 e3).2⟩

/--
@provenance st_id="III.q7.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Habitus", "Virtus", "Gratia", "Motus"]
@english_summary "Whether in Christ there were the gifts. Proves via IP-0071 that Christ possessed all seven gifts of the Holy Spirit most excellently, perfecting His soul's powers to follow the Spirit's motion, refuting all three objections."
-/
theorem thm_III_q7_a5 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0071_proximitasFontisEtHabitusOperativi ∧
    M.donaSpiritusSanctiInChristo ∧
    M.gratiaHabitualisInAnima M.animaChristi ∧
    M.sedContraHold id_III_q7_a5 1 ∧
    ¬ M.obiectioHold id_III_q7_a5 1 ∧
    ¬ M.obiectioHold id_III_q7_a5 2 ∧
    ¬ M.obiectioHold id_III_q7_a5 3 := by
  rcases hB with ⟨hIP, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ7.2.2.2.2.1 with ⟨hDona, hGr, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.1, hDona, hGr, hSC,
         (hR id_III_q7_a5 1 1 e1).2,
         (hR id_III_q7_a5 2 2 e2).2,
         (hR id_III_q7_a5 3 3 e3).2⟩

/--
@provenance st_id="III.q7.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Habitus", "SecundumQuid", "Simpliciter", "Ratio"]
@english_summary "Whether in Christ there was the gift of fear. Proves Christ possessed filial fear (reverence toward the Father) while excluding servile fear of punishment or sin, distinguishing OBJ_1 in RES_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q7_a6 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.donumTimorisFilialis ∧
    ¬ M.donumTimorisServilis ∧
    (¬ M.predTimor.simpliciter M.animaChristi ∧
     M.predTimor.secundumQuid RespectusChristi.quoadTimoremFilialem M.animaChristi) ∧
    ¬ M.predTimor.secundumQuid RespectusChristi.quoadTimoremServilem M.animaChristi ∧
    M.sedContraHold id_III_q7_a6 1 ∧
    ¬ M.obiectioHold id_III_q7_a6 1 ∧
    ¬ M.obiectioHold id_III_q7_a6 2 ∧
    ¬ M.obiectioHold id_III_q7_a6 3 := by
  rcases hB with ⟨_, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ7.2.2.2.2.2.1 with ⟨hFil, hServ, hNS, hSQ, hNSQ, _, hSC, e1, e2, e3⟩
  exact ⟨hFil, hServ,
         distinguo_simpliciter_secundumQuid M.predTimor M.animaChristi
           RespectusChristi.quoadTimoremFilialem hNS hSQ,
         hNSQ, hSC,
         (hD id_III_q7_a6 1 1 e1).2,
         (hR id_III_q7_a6 2 2 e2).2,
         (hR id_III_q7_a6 3 3 e3).2⟩

/--
@provenance st_id="III.q7.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Virtus", "Ratio"]
@english_summary "Whether the gratuitous graces were in Christ. Proves Christ possessed all gratuitous graces in the highest degree as first and principal Teacher of faith and grace, refuting all three objections."
-/
theorem thm_III_q7_a7 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.gratiaeGratisDataeInChristo ∧
    M.redundantiaInAlios M.animaChristi ∧
    M.sedContraHold id_III_q7_a7 1 ∧
    ¬ M.obiectioHold id_III_q7_a7 1 ∧
    ¬ M.obiectioHold id_III_q7_a7 2 ∧
    ¬ M.obiectioHold id_III_q7_a7 3 := by
  rcases hB with ⟨_, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ7.2.2.2.2.2.2.1 with ⟨hGGD, hRed, _, hSC, e1, e2, e3⟩
  exact ⟨hGGD, hRed, hSC,
         (hR id_III_q7_a7 1 1 e1).2,
         (hR id_III_q7_a7 2 2 e2).2,
         (hR id_III_q7_a7 3 3 e3).2⟩

/--
@provenance st_id="III.q7.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Viator", "SecundumQuid", "Simpliciter", "Gratia"]
@english_summary "Whether in Christ there was the gift of prophecy. Proves via IP-0072 that Christ possessed prophecy as luminous perfection without enigma, insofar as He was viator secundum quid in passible bodily life, refuting all three objections."
-/
theorem thm_III_q7_a8 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0072_visioBeatificaExcluditIncertitudinem ∧
    M.prophetiaInChristoUtPerfectionis ∧
    ¬ M.prophetiaCumAenigmate ∧
    (¬ M.predProphetia.simpliciter M.animaChristi ∧
     M.predProphetia.secundumQuid RespectusChristi.quoadStatusViatorisPassibilis M.animaChristi) ∧
    M.sedContraHold id_III_q7_a8 1 ∧
    ¬ M.obiectioHold id_III_q7_a8 1 ∧
    ¬ M.obiectioHold id_III_q7_a8 2 ∧
    ¬ M.obiectioHold id_III_q7_a8 3 := by
  rcases hB with ⟨hIP, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ7.2.2.2.2.2.2.2.1 with ⟨hProf, hNoAen, hNS, hSQ, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.1, hProf, hNoAen,
         distinguo_simpliciter_secundumQuid M.predProphetia M.animaChristi
           RespectusChristi.quoadStatusViatorisPassibilis hNS hSQ,
         hSC,
         (hR id_III_q7_a8 1 1 e1).2,
         (hR id_III_q7_a8 2 2 e2).2,
         (hR id_III_q7_a8 3 3 e3).2⟩

/--
@provenance st_id="III.q7.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Virtus", "SecundumQuid", "Simpliciter"]
@english_summary "Whether in Christ there was the fulness of grace. Proves via IP-0073 that Christ possessed both intensive and extensive fullness of grace, distinguishing OBJ_2 in RES_2 and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q7_a9 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0073_plenitudoIntensiveFinitaEtImmutabilis ∧
    M.plenitudoGratiaeIntensive ∧
    M.plenitudoGratiaeExtensive ∧
    (¬ M.predPlenitudo.simpliciter M.animaChristi ∧
     M.predPlenitudo.secundumQuid RespectusChristi.quoadEffectusGratiaeUniversales M.animaChristi) ∧
    M.sedContraHold id_III_q7_a9 1 ∧
    ¬ M.obiectioHold id_III_q7_a9 1 ∧
    ¬ M.obiectioHold id_III_q7_a9 2 ∧
    ¬ M.obiectioHold id_III_q7_a9 3 := by
  rcases hB with ⟨hIP, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ7.2.2.2.2.2.2.2.2.1 with ⟨hInt, hExt, hNS, hSQ, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.2.1, hInt, hExt,
         distinguo_simpliciter_secundumQuid M.predPlenitudo M.animaChristi
           RespectusChristi.quoadEffectusGratiaeUniversales hNS hSQ,
         hSC,
         (hR id_III_q7_a9 1 1 e1).2,
         (hD id_III_q7_a9 2 2 e2).2,
         (hR id_III_q7_a9 3 3 e3).2⟩

/--
@provenance st_id="III.q7.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Ratio", "SecundumSe"]
@english_summary "Whether the fulness of grace is proper to Christ. Proves via IP-0073 that fullness on the part of grace itself is proper to Christ alone, whereas saints share a relative fullness on the part of the recipient, refuting all three objections."
-/
theorem thm_III_q7_a10 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0073_plenitudoIntensiveFinitaEtImmutabilis ∧
    M.plenitudoPropriaChristoExParteGratiae ∧
    M.plenitudoParticipataExParteHabentis M.ecclesia ∧
    M.sedContraHold id_III_q7_a10 1 ∧
    ¬ M.obiectioHold id_III_q7_a10 1 ∧
    ¬ M.obiectioHold id_III_q7_a10 2 ∧
    ¬ M.obiectioHold id_III_q7_a10 3 := by
  rcases hB with ⟨hIP, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ7.2.2.2.2.2.2.2.2.2.1 with ⟨hProp, hPart, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.2.1, hProp, hPart, hSC,
         (hR id_III_q7_a10 1 1 e1).2,
         (hR id_III_q7_a10 2 2 e2).2,
         (hR id_III_q7_a10 3 3 e3).2⟩

/--
@provenance st_id="III.q7.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Esse", "Ratio", "SecundumQuid", "Simpliciter"]
@english_summary "Whether the grace of Christ is infinite. Proves via IP-0073 that the grace of union is infinite simpliciter, whereas created habitual grace is finite in natural entity and infinite only secundum rationem gratiae, distinguishing OBJ_1 in RES_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q7_a11 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0073_plenitudoIntensiveFinitaEtImmutabilis ∧
    M.gratiaUnionisInfinita ∧
    M.gratiaHabitualisInfinitaSecundumRationem ∧
    ¬ M.gratiaHabitualisInfinitaSecundumEsseNaturae ∧
    (¬ M.predInfinitas.simpliciter M.gratiaHabitualisChristi ∧
     M.predInfinitas.secundumQuid RespectusChristi.quoadRationemGratiae M.gratiaHabitualisChristi) ∧
    ¬ M.predInfinitas.secundumQuid RespectusChristi.quoadEsseNaturae M.gratiaHabitualisChristi ∧
    M.sedContraHold id_III_q7_a11 1 ∧
    ¬ M.obiectioHold id_III_q7_a11 1 ∧
    ¬ M.obiectioHold id_III_q7_a11 2 ∧
    ¬ M.obiectioHold id_III_q7_a11 3 := by
  rcases hB with ⟨hIP, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ7.2.2.2.2.2.2.2.2.2.2.1 with ⟨hGU, hGHr, hGHn, hNS, hSQ, hNSQ, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.2.1, hGU, hGHr, hGHn,
         distinguo_simpliciter_secundumQuid M.predInfinitas M.gratiaHabitualisChristi
           RespectusChristi.quoadRationemGratiae hNS hSQ,
         hNSQ, hSC,
         (hD id_III_q7_a11 1 1 e1).2,
         (hR id_III_q7_a11 2 2 e2).2,
         (hR id_III_q7_a11 3 3 e3).2⟩

/--
@provenance st_id="III.q7.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Habitus", "Motus", "SecundumQuid", "Simpliciter"]
@english_summary "Whether the grace of Christ could increase. Proves via IP-0073 that Christ's habitual grace could not increase in habit because it attained the summit of its species, growing only in outward manifestation (distinguishing OBJ_3 in RES_3 and refuting OBJ_1 and OBJ_2)."
-/
theorem thm_III_q7_a12 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0073_plenitudoIntensiveFinitaEtImmutabilis ∧
    ¬ M.gratiaHabitualisPotestAugeri ∧
    M.manifestatioGratiaeInOperibusCrescit ∧
    (¬ M.predAugmentum.simpliciter M.gratiaHabitualisChristi ∧
     M.predAugmentum.secundumQuid RespectusChristi.quoadManifestationemOperum M.gratiaHabitualisChristi) ∧
    ¬ M.predAugmentum.secundumQuid RespectusChristi.quoadHabitumIpsum M.gratiaHabitualisChristi ∧
    M.sedContraHold id_III_q7_a12 1 ∧
    ¬ M.obiectioHold id_III_q7_a12 1 ∧
    ¬ M.obiectioHold id_III_q7_a12 2 ∧
    ¬ M.obiectioHold id_III_q7_a12 3 := by
  rcases hB with ⟨hIP, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ7.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hNoAug, hMan, hNS, hSQ, hNSQ, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.2.1, hNoAug, hMan,
         distinguo_simpliciter_secundumQuid M.predAugmentum M.gratiaHabitualisChristi
           RespectusChristi.quoadManifestationemOperum hNS hSQ,
         hNSQ, hSC,
         (hR id_III_q7_a12 1 1 e1).2,
         (hR id_III_q7_a12 2 2 e2).2,
         (hD id_III_q7_a12 3 3 e3).2⟩

/--
@provenance st_id="III.q7.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Natura", "Persona", "Hypostasis"]
@english_summary "Whether the habitual grace of Christ followed after the union. Proves via IP-0071 that the hypostatic union precedes habitual grace in the order of nature (not in the order of time), refuting all three objections."
-/
theorem thm_III_q7_a13 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0071_proximitasFontisEtHabitusOperativi ∧
    M.unioPriorNaturaQuamGratiaHabitualis ∧
    ¬ M.unioPriorTemporeQuamGratiaHabitualis ∧
    M.sedContraHold id_III_q7_a13 1 ∧
    ¬ M.obiectioHold id_III_q7_a13 1 ∧
    ¬ M.obiectioHold id_III_q7_a13 2 ∧
    ¬ M.obiectioHold id_III_q7_a13 3 := by
  rcases hB with ⟨hIP, hDisp, hQ7, _, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ7.2.2.2.2.2.2.2.2.2.2.2.2 with ⟨hNat, hNoTmp, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.1, hNat, hNoTmp, hSC,
         (hR id_III_q7_a13 1 1 e1).2,
         (hR id_III_q7_a13 2 2 e2).2,
         (hR id_III_q7_a13 3 3 e3).2⟩

/--
@provenance st_id="III.q8.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Virtus", "SecundumQuid", "Simpliciter"]
@english_summary "Whether Christ is the Head of the Church. Proves via IP-0074 that Christ is Head of the mystical body by order, perfection, and spiritual influx, and explicitly formalizes the non-bijective Disputatio where RES_2 distinguishes OBJ_1, OBJ_2, and OBJ_3 alongside RES_1 and RES_3."
-/
theorem thm_III_q8_a1 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0074_gratiaCapitisIdemReCumHabituali ∧
    M.estCaputEcclesiae M.ecclesia ∧
    M.caputPerOrdinemPerfectionemInfluxum M.ecclesia ∧
    (¬ M.predCaputEcclesiae.simpliciter M.ecclesia ∧
     M.predCaputEcclesiae.secundumQuid RespectusChristi.quoadInfluxumInteriorem M.ecclesia) ∧
    M.nexusResolvit ⟨id_III_q8_a1, 1, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
    M.nexusResolvit ⟨id_III_q8_a1, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
    M.nexusResolvit ⟨id_III_q8_a1, 3, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
    M.responsioHold id_III_q8_a1 2 ∧
    M.sedContraHold id_III_q8_a1 1 ∧
    ¬ M.obiectioHold id_III_q8_a1 1 ∧
    ¬ M.obiectioHold id_III_q8_a1 2 ∧
    ¬ M.obiectioHold id_III_q8_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, hQ8, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ8.1 with ⟨hEst, hOrd, hNS, hSQ, _, hSC, e11, e12, e22, e32, e33⟩
  exact ⟨hIP.2.2.2.1, hEst, hOrd,
         distinguo_simpliciter_secundumQuid M.predCaputEcclesiae M.ecclesia
           RespectusChristi.quoadInfluxumInteriorem hNS hSQ,
         e12, e22, e32,
         (hD id_III_q8_a1 2 2 e22).1, hSC,
         (hR id_III_q8_a1 1 1 e11).2,
         (hD id_III_q8_a1 2 2 e22).2,
         (hR id_III_q8_a1 3 3 e33).2⟩

/--
@provenance st_id="III.q8.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Natura", "Virtus"]
@english_summary "Whether Christ is the Head of men as to their bodies or only as to their souls. Proves Christ is Head as to both souls and bodies, since grace flows principally into the soul and through it and Christ's humanity into the body, refuting all three objections."
-/
theorem thm_III_q8_a2 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.caputQuantumAdAnimas M.ecclesia ∧
    M.caputQuantumAdCorpora M.ecclesia ∧
    M.sedContraHold id_III_q8_a2 1 ∧
    ¬ M.obiectioHold id_III_q8_a2 1 ∧
    ¬ M.obiectioHold id_III_q8_a2 2 ∧
    ¬ M.obiectioHold id_III_q8_a2 3 := by
  rcases hB with ⟨_, hDisp, _, hQ8, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ8.2.1 with ⟨hAn, hCorp, _, hSC, e1, e2, e3⟩
  exact ⟨hAn, hCorp, hSC,
         (hR id_III_q8_a2 1 1 e1).2,
         (hR id_III_q8_a2 2 2 e2).2,
         (hR id_III_q8_a2 3 3 e3).2⟩

/--
@provenance st_id="III.q8.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Viator", "SecundumQuid", "Simpliciter"]
@english_summary "Whether Christ is the Head of all men. Proves Christ is Head of all men according to diverse grades (glory, charity, faith, and potency), excluding the damned who are separated, distinguishing OBJ_1 and OBJ_2 and refuting OBJ_3."
-/
theorem thm_III_q8_a3 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.caputOmniumHominumSecundumGradus M.ecclesia GradusMembri.perGloriam ∧
    M.caputOmniumHominumSecundumGradus M.ecclesia GradusMembri.perCaritatem ∧
    M.caputOmniumHominumSecundumGradus M.ecclesia GradusMembri.perFidem ∧
    M.caputOmniumHominumSecundumGradus M.ecclesia GradusMembri.inPotentia ∧
    ¬ M.membrumInActuVelPotentia GradusMembri.damnatusSeparatus ∧
    (¬ M.predCaputOmnium.simpliciter M.ecclesia ∧
     M.predCaputOmnium.secundumQuid RespectusChristi.quoadGradusMembrorum M.ecclesia) ∧
    ¬ M.predCaputOmnium.secundumQuid RespectusChristi.quoadDamnatosSeparatos M.ecclesia ∧
    M.sedContraHold id_III_q8_a3 1 ∧
    ¬ M.obiectioHold id_III_q8_a3 1 ∧
    ¬ M.obiectioHold id_III_q8_a3 2 ∧
    ¬ M.obiectioHold id_III_q8_a3 3 := by
  rcases hB with ⟨_, hDisp, _, hQ8, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ8.2.2.1 with ⟨hGl, hCar, hFid, hPot, hNoDam, hNS, hSQ, hNSQ, _, hSC, e1, e2, e3⟩
  exact ⟨hGl, hCar, hFid, hPot, hNoDam,
         distinguo_simpliciter_secundumQuid M.predCaputOmnium M.ecclesia
           RespectusChristi.quoadGradusMembrorum hNS hSQ,
         hNSQ, hSC,
         (hD id_III_q8_a3 1 1 e1).2,
         (hD id_III_q8_a3 2 2 e2).2,
         (hR id_III_q8_a3 3 3 e3).2⟩

/--
@provenance st_id="III.q8.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Substantia", "Ratio"]
@english_summary "Whether Christ is the Head of the angels. Proves Christ is Head of the angels because men and angels constitute one mystical body ordered to the same beatific end, refuting all three objections."
-/
theorem thm_III_q8_a4 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.caputAngelorum M.angelus ∧
    M.ecclesiaUnaExHominibusEtAngelis ∧
    M.ontologia.gradus M.angelus = GradusEntis.substantiaSeparataAngelus ∧
    M.sedContraHold id_III_q8_a4 1 ∧
    ¬ M.obiectioHold id_III_q8_a4 1 ∧
    ¬ M.obiectioHold id_III_q8_a4 2 ∧
    ¬ M.obiectioHold id_III_q8_a4 3 := by
  rcases hB with ⟨_, hDisp, _, hQ8, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ8.2.2.2.1 with ⟨hAng, hUna, hDeg, _, hSC, e1, e2, e3⟩
  exact ⟨hAng, hUna, hDeg, hSC,
         (hR id_III_q8_a4 1 1 e1).2,
         (hR id_III_q8_a4 2 2 e2).2,
         (hR id_III_q8_a4 3 3 e3).2⟩

/--
@provenance st_id="III.q8.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Habitus", "IdemRe", "DifferensRatione", "Ratio", "Essentia"]
@english_summary "Whether the grace of Christ as Head of the Church is the same as His habitual grace as an individual man. Proves via IP-0074 that personal habitual grace and capital grace are identical in reality (idemRe) and distinct solely in conceptual aspect (differensRatione), distinguishing OBJ_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q8_a5 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0074_gratiaCapitisIdemReCumHabituali ∧
    M.distinctioGratiae.idemRe M.ratioGratiaeHabitualis M.ratioGratiaeCapitis ∧
    M.distinctioGratiae.differensRatione M.ratioGratiaeHabitualis M.ratioGratiaeCapitis ∧
    (¬ M.predGratiaCapitis.simpliciter M.gratiaCapitisChristi ∧
     M.predGratiaCapitis.secundumQuid RespectusChristi.quoadEssentiamEtRationem M.gratiaCapitisChristi) ∧
    M.sedContraHold id_III_q8_a5 1 ∧
    ¬ M.obiectioHold id_III_q8_a5 1 ∧
    ¬ M.obiectioHold id_III_q8_a5 2 ∧
    ¬ M.obiectioHold id_III_q8_a5 3 := by
  rcases hB with ⟨hIP, hDisp, _, hQ8, _⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ8.2.2.2.2.1 with ⟨hIdem, hDiff, hNS, hSQ, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.2.2.1, hIdem, hDiff,
         distinguo_simpliciter_secundumQuid M.predGratiaCapitis M.gratiaCapitisChristi
           RespectusChristi.quoadEssentiamEtRationem hNS hSQ,
         hSC,
         (hD id_III_q8_a5 1 1 e1).2,
         (hR id_III_q8_a5 2 2 e2).2,
         (hR id_III_q8_a5 3 3 e3).2⟩

/--
@provenance st_id="III.q8.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Virtus", "PerSe", "PerAccidens"]
@english_summary "Whether it is proper to Christ to be Head of the Church. Proves via IP-0074 that interior influx of grace belongs properly to Christ alone, whereas prelates exercise only exterior ministerial government, refuting all three objections."
-/
theorem thm_III_q8_a6 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0074_gratiaCapitisIdemReCumHabituali ∧
    M.influxusInteriorGratiae M.gratiaCapitisChristi ∧
    ¬ M.influxusInteriorGratiae M.ministerEcclesiae ∧
    M.gubernatioExteriorMinisterialis M.ministerEcclesiae ∧
    M.sedContraHold id_III_q8_a6 1 ∧
    ¬ M.obiectioHold id_III_q8_a6 1 ∧
    ¬ M.obiectioHold id_III_q8_a6 2 ∧
    ¬ M.obiectioHold id_III_q8_a6 3 := by
  rcases hB with ⟨hIP, hDisp, _, hQ8, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ8.2.2.2.2.2.1 with ⟨hInf, hNoMin, hGov, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.2.2.1, hInf, hNoMin, hGov, hSC,
         (hR id_III_q8_a6 1 1 e1).2,
         (hR id_III_q8_a6 2 2 e2).2,
         (hR id_III_q8_a6 3 3 e3).2⟩

/--
@provenance st_id="III.q8.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Ratio", "PerAccidens"]
@english_summary "Whether the devil is the head of all the wicked. Proves the devil is head of the wicked by exterior suggestion and leadership rather than interior compulsion of the will, and explicitly formalizes the non-bijective Disputatio where RES_2 refutes OBJ_1, OBJ_2, and OBJ_3 alongside RES_1 and RES_3."
-/
theorem thm_III_q8_a7 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.caputMalorumPerSuggestionemExteriorem M.diabolus ∧
    ¬ M.caputMalorumPerInfluxumInteriorem M.diabolus ∧
    M.nexusResolvit ⟨id_III_q8_a7, 1, some 2, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q8_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q8_a7, 3, some 2, ModusResolutionis.refutedPremise⟩ ∧
    M.responsioHold id_III_q8_a7 2 ∧
    M.sedContraHold id_III_q8_a7 1 ∧
    ¬ M.obiectioHold id_III_q8_a7 1 ∧
    ¬ M.obiectioHold id_III_q8_a7 2 ∧
    ¬ M.obiectioHold id_III_q8_a7 3 := by
  rcases hB with ⟨_, hDisp, _, hQ8, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ8.2.2.2.2.2.2.1 with ⟨hSug, hNoInt, _, hSC, e11, e12, e22, e32, e33⟩
  exact ⟨hSug, hNoInt, e12, e22, e32,
         (hR id_III_q8_a7 2 2 e22).1, hSC,
         (hR id_III_q8_a7 1 1 e11).2,
         (hR id_III_q8_a7 2 2 e22).2,
         (hR id_III_q8_a7 3 3 e33).2⟩

/--
@provenance st_id="III.q8.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "PerAccidens", "SecundumQuid"]
@english_summary "Whether Antichrist may be called the head of all the wicked. Proves Antichrist is called head of the wicked by likeness of consummate malice rather than universal influx over all wicked of all times, refuting all three objections."
-/
theorem thm_III_q8_a8 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.caputMalorumPerSimilitudinemMalitiae M.antichristus ∧
    ¬ M.caputOmniumMalorumOmniTempore M.antichristus ∧
    M.sedContraHold id_III_q8_a8 1 ∧
    ¬ M.obiectioHold id_III_q8_a8 1 ∧
    ¬ M.obiectioHold id_III_q8_a8 2 ∧
    ¬ M.obiectioHold id_III_q8_a8 3 := by
  rcases hB with ⟨_, hDisp, _, hQ8, _⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ8.2.2.2.2.2.2.2 with ⟨hSim, hNoOmni, _, hSC, e1, e2, e3⟩
  exact ⟨hSim, hNoOmni, hSC,
         (hR id_III_q8_a8 1 1 e1).2,
         (hR id_III_q8_a8 2 2 e2).2,
         (hR id_III_q8_a8 3 3 e3).2⟩

/--
@provenance st_id="III.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Essentia", "Virtus", "ActusPurus"]
@english_summary "Whether Christ had any knowledge besides the Divine. Proves via IP-0075 that besides Divine knowledge the Son of God possessed created human knowledge so that His assumed human intellect would not be idle, refuting all three objections."
-/
theorem thm_III_q9_a1 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0075_actusReducitPotentiamEtIntegritasNaturae ∧
    M.habetScientiamDivinam M.verbumDivinum ∧
    M.habetScientiamCreatam M.animaChristi ∧
    ¬ M.intellectusHumanusFrustra ∧
    M.sedContraHold id_III_q9_a1 1 ∧
    ¬ M.obiectioHold id_III_q9_a1 1 ∧
    ¬ M.obiectioHold id_III_q9_a1 2 ∧
    ¬ M.obiectioHold id_III_q9_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, hQ9⟩
  rcases hDisp with ⟨hR, _, _⟩
  rcases hQ9.1 with ⟨hDiv, hCre, hNoFr, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.2.2.2, hDiv, hCre, hNoFr, hSC,
         (hR id_III_q9_a1 1 1 e1).2,
         (hR id_III_q9_a1 2 2 e2).2,
         (hR id_III_q9_a1 3 3 e3).2⟩

/--
@provenance st_id="III.q9.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "SecundumQuid", "Simpliciter", "Viator"]
@english_summary "Whether Christ had the knowledge which the blessed or comprehensors have. Proves via IP-0075 that Christ's human intellect was reduced to supreme act by beatific vision, distinguishing created beatific comprehension from infinite divine self-comprehension in RES_3 and refuting OBJ_1 and OBJ_2."
-/
theorem thm_III_q9_a2 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0075_actusReducitPotentiamEtIntegritasNaturae ∧
    M.habetScientiamBeatam M.animaChristi ∧
    M.reductioIntellectusAdActum ∧
    (¬ M.predScientiaBeata.simpliciter M.scientiaBeata ∧
     M.predScientiaBeata.secundumQuid RespectusChristi.quoadComprehensionemCreatam M.scientiaBeata) ∧
    ¬ M.predScientiaBeata.secundumQuid RespectusChristi.quoadInfinitatemDei M.scientiaBeata ∧
    M.sedContraHold id_III_q9_a2 1 ∧
    ¬ M.obiectioHold id_III_q9_a2 1 ∧
    ¬ M.obiectioHold id_III_q9_a2 2 ∧
    ¬ M.obiectioHold id_III_q9_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, hQ9⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ9.2.1 with ⟨hBea, hRed, hNS, hSQ, hNSQ, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.2.2.2, hBea, hRed,
         distinguo_simpliciter_secundumQuid M.predScientiaBeata M.scientiaBeata
           RespectusChristi.quoadComprehensionemCreatam hNS hSQ,
         hNSQ, hSC,
         (hR id_III_q9_a2 1 1 e1).2,
         (hR id_III_q9_a2 2 2 e2).2,
         (hD id_III_q9_a2 3 3 e3).2⟩

/--
@provenance st_id="III.q9.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuodIntelligitur", "QuoIntelligitur", "Natura", "SecundumQuid"]
@english_summary "Whether Christ had an imprinted or infused knowledge. Proves via IP-0075 that Christ's passive intellect was perfected by infused intelligible species distinct from the beatific object, distinguishing OBJ_2 in RES_2 and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q9_a3 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0075_actusReducitPotentiamEtIntegritasNaturae ∧
    M.habetScientiamInfusam M.animaChristi ∧
    M.perfectioIntellectusPossibilis ∧
    M.mediumInfusum.quodIntelligitur ≠ M.mediumInfusum.quoIntelligitur ∧
    (¬ M.predScientiaInfusa.simpliciter M.scientiaInfusa ∧
     M.predScientiaInfusa.secundumQuid RespectusChristi.quoadSpeciesInfusas M.scientiaInfusa) ∧
    M.sedContraHold id_III_q9_a3 1 ∧
    ¬ M.obiectioHold id_III_q9_a3 1 ∧
    ¬ M.obiectioHold id_III_q9_a3 2 ∧
    ¬ M.obiectioHold id_III_q9_a3 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, hQ9⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ9.2.2.1 with ⟨hInf, hPerf, hMed, hNS, hSQ, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.2.2.2, hInf, hPerf, hMed,
         distinguo_simpliciter_secundumQuid M.predScientiaInfusa M.scientiaInfusa
           RespectusChristi.quoadSpeciesInfusas hNS hSQ,
         hSC,
         (hR id_III_q9_a3 1 1 e1).2,
         (hD id_III_q9_a3 2 2 e2).2,
         (hR id_III_q9_a3 3 3 e3).2⟩

/--
@provenance st_id="III.q9.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["QuodIntelligitur", "QuoIntelligitur", "Natura", "SecundumQuid"]
@english_summary "Whether Christ had any acquired knowledge. Proves via IP-0075 that Christ's active intellect abstracted species from phantasms in acquired experimental knowledge without any prior ignorance, distinguishing OBJ_1 in RES_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q9_a4 (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip0075_actusReducitPotentiamEtIntegritasNaturae ∧
    M.habetScientiamAcquisitam M.animaChristi ∧
    M.intellectusAgensAbstractioAPhantasmate ∧
    ¬ M.ignorantiaAnteAcquisitionem ∧
    M.mediumAcquisitum.quodIntelligitur ≠ M.mediumAcquisitum.quoIntelligitur ∧
    (¬ M.predScientiaAcquisita.simpliciter M.scientiaAcquisita ∧
     M.predScientiaAcquisita.secundumQuid RespectusChristi.quoadModumAcquirendiSineIgnorantia M.scientiaAcquisita) ∧
    M.sedContraHold id_III_q9_a4 1 ∧
    ¬ M.obiectioHold id_III_q9_a4 1 ∧
    ¬ M.obiectioHold id_III_q9_a4 2 ∧
    ¬ M.obiectioHold id_III_q9_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, hQ9⟩
  rcases hDisp with ⟨hR, hD, _⟩
  rcases hQ9.2.2.2 with ⟨hAcq, hAbs, hNoIgn, hMed, hNS, hSQ, _, hSC, e1, e2, e3⟩
  exact ⟨hIP.2.2.2.2, hAcq, hAbs, hNoIgn, hMed,
         distinguo_simpliciter_secundumQuid M.predScientiaAcquisita M.scientiaAcquisita
           RespectusChristi.quoadModumAcquirendiSineIgnorantia hNS hSQ,
         hSC,
         (hD id_III_q9_a4 1 1 e1).2,
         (hR id_III_q9_a4 2 2 e2).2,
         (hR id_III_q9_a4 3 3 e3).2⟩

/-! ### Cluster Landmarks, Non-Bijective Disputatio Syntheses & Cosmology Independence -/

/-- **Landmark Theorem 1 (`III.q7.a1–a13`)**: Christ's personal habitual grace follows the
hypostatic union by nature (not time), originates virtues and gifts excluding faith and hope
in a comprehensor, and possesses unique intensive/extensive fullness without increase. -/
theorem landmark_disputatio_III_q7_gratia_personalis
    (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.gratiaHabitualisInAnima M.animaChristi ∧
    ¬ M.virtusInChristo VirtusChristologica.fides ∧
    ¬ M.virtusInChristo VirtusChristologica.spes ∧
    M.donaSpiritusSanctiInChristo ∧
    M.plenitudoGratiaeIntensive ∧
    M.plenitudoGratiaeExtensive ∧
    M.plenitudoPropriaChristoExParteGratiae ∧
    ¬ M.gratiaHabitualisPotestAugeri ∧
    M.unioPriorNaturaQuamGratiaHabitualis ∧
    M.nexusResolvit ⟨id_III_q7_a2, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
    M.nexusResolvit ⟨id_III_q7_a2, 2, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
    M.nexusResolvit ⟨id_III_q7_a2, 3, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ := by
  have h1 := thm_III_q7_a1 M hB
  rcases thm_III_q7_a2 M hB with ⟨_, _, _, _, _, _, _, e7_2_1, e7_2_2, e7_2_3, _⟩
  have h3 := thm_III_q7_a3 M hB
  have h4 := thm_III_q7_a4 M hB
  have h5 := thm_III_q7_a5 M hB
  have h9 := thm_III_q7_a9 M hB
  have h10 := thm_III_q7_a10 M hB
  have h12 := thm_III_q7_a12 M hB
  have h13 := thm_III_q7_a13 M hB
  exact ⟨h1.2.1, h3.2.1, h4.2.1, h5.2.1, h9.2.1, h9.2.2.1, h10.2.1, h12.2.1, h13.2.1,
         e7_2_1, e7_2_2, e7_2_3⟩

/-- **Landmark Theorem 2 (`III.q8.a1–a8`)**: Christ's capital grace as Head of the Church (men
in body and soul, and angels) is really identical with His personal habitual grace (`idemRe`),
distinct from ministerial prelates, the devil, and Antichrist, with non-bijective `a1` and `a7`. -/
theorem landmark_disputatio_III_q8_gratia_capitis
    (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.estCaputEcclesiae M.ecclesia ∧
    M.caputQuantumAdAnimas M.ecclesia ∧
    M.caputQuantumAdCorpora M.ecclesia ∧
    M.caputAngelorum M.angelus ∧
    M.distinctioGratiae.idemRe M.ratioGratiaeHabitualis M.ratioGratiaeCapitis ∧
    M.influxusInteriorGratiae M.gratiaCapitisChristi ∧
    ¬ M.influxusInteriorGratiae M.ministerEcclesiae ∧
    ¬ M.caputMalorumPerInfluxumInteriorem M.diabolus ∧
    M.nexusResolvit ⟨id_III_q8_a1, 1, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
    M.nexusResolvit ⟨id_III_q8_a1, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
    M.nexusResolvit ⟨id_III_q8_a1, 3, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
    M.nexusResolvit ⟨id_III_q8_a7, 1, some 2, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q8_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q8_a7, 3, some 2, ModusResolutionis.refutedPremise⟩ := by
  rcases thm_III_q8_a1 M hB with ⟨_, hEstCap, _, _, e8_1_1, e8_1_2, e8_1_3, _⟩
  have h2 := thm_III_q8_a2 M hB
  have h4 := thm_III_q8_a4 M hB
  have h5 := thm_III_q8_a5 M hB
  have h6 := thm_III_q8_a6 M hB
  rcases thm_III_q8_a7 M hB with ⟨_, hNoInt, e8_7_1, e8_7_2, e8_7_3, _⟩
  exact ⟨hEstCap, h2.1, h2.2.1, h4.1, h5.2.1, h6.2.1, h6.2.2.1, hNoInt,
         e8_1_1, e8_1_2, e8_1_3, e8_7_1, e8_7_2, e8_7_3⟩

/-- **Landmark Theorem 3 (`III.q9.a1–a4`)**: Alongside uncreated Divine knowledge, Christ
possessed the full triad of created human knowledge—beatific, infused, and acquired—without
ignorance or idle faculty. -/
theorem landmark_disputatio_III_q9_scientia_christi
    (M : III_Q07_Q09_DeIncarnationeState) (hB : RespondeoBody M) :
    M.habetScientiamDivinam M.verbumDivinum ∧
    M.habetScientiamCreatam M.animaChristi ∧
    M.habetScientiamBeatam M.animaChristi ∧
    M.habetScientiamInfusam M.animaChristi ∧
    M.habetScientiamAcquisitam M.animaChristi ∧
    ¬ M.ignorantiaAnteAcquisitionem ∧
    ImplicitPremisesActive M := by
  have h1 := thm_III_q9_a1 M hB
  have h2 := thm_III_q9_a2 M hB
  have h3 := thm_III_q9_a3 M hB
  have h4 := thm_III_q9_a4 M hB
  exact ⟨h1.2.1, h1.2.2.1, h2.2.1, h3.2.1, h4.2.1, h4.2.2.2.1, hB.1⟩

/-- **Cosmology-Isolation Witness**: `defaultIP` satisfies all five bridge premises (`IP-0071..IP-0075`)
without depending on `AristotelianPtolemaicCosmology`, whereas `IP-PHYS-0071` fails under
`ModernDetachedCosmology`. -/
theorem doctrina_independent_of_physical_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q07_Q09_DeIncarnatione.ipPhys0071_nullaDependentiaCosmologica
        ModernDetachedCosmology modernDetachedPhysicalIP :=
  defaultIP_independent_of_physical_cosmology

/-! ### Static Cluster *Disputatio* Census -/

/-- Exact 25-article *Disputatio* census matching the packet (3 non-bijective: `III.q7.a2`,
`III.q8.a1`, `III.q8.a7`). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q7_a1,  3, 1, 3, true⟩
  , ⟨id_III_q7_a2,  3, 1, 3, false⟩
  , ⟨id_III_q7_a3,  3, 1, 3, true⟩
  , ⟨id_III_q7_a4,  3, 1, 3, true⟩
  , ⟨id_III_q7_a5,  3, 1, 3, true⟩
  , ⟨id_III_q7_a6,  3, 1, 3, true⟩
  , ⟨id_III_q7_a7,  3, 1, 3, true⟩
  , ⟨id_III_q7_a8,  3, 1, 3, true⟩
  , ⟨id_III_q7_a9,  3, 1, 3, true⟩
  , ⟨id_III_q7_a10, 3, 1, 3, true⟩
  , ⟨id_III_q7_a11, 3, 1, 3, true⟩
  , ⟨id_III_q7_a12, 3, 1, 3, true⟩
  , ⟨id_III_q7_a13, 3, 1, 3, true⟩
  , ⟨id_III_q8_a1,  3, 1, 3, false⟩
  , ⟨id_III_q8_a2,  3, 1, 3, true⟩
  , ⟨id_III_q8_a3,  3, 1, 3, true⟩
  , ⟨id_III_q8_a4,  3, 1, 3, true⟩
  , ⟨id_III_q8_a5,  3, 1, 3, true⟩
  , ⟨id_III_q8_a6,  3, 1, 3, true⟩
  , ⟨id_III_q8_a7,  3, 1, 3, false⟩
  , ⟨id_III_q8_a8,  3, 1, 3, true⟩
  , ⟨id_III_q9_a1,  3, 1, 3, true⟩
  , ⟨id_III_q9_a2,  3, 1, 3, true⟩
  , ⟨id_III_q9_a3,  3, 1, 3, true⟩
  , ⟨id_III_q9_a4,  3, 1, 3, true⟩
  ]

/-- Kernel-checked census invariants: 25 articles, 3 non-bijective (`III.q7.a2`, `III.q8.a1`,
`III.q8.a7`), 75 objections, 25 *sed contra*, 75 explicit replies. -/
theorem census_III_Q07_Q09_verificatus :
    censusCluster.length = 25 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 3 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 75 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 25 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 75 := by
  decide

end FormalSumma.Adjudicated.III_Q07_Q09_DeIncarnatione
