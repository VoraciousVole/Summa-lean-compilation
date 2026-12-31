import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.ImplicitPremises.III_Q60_Q63_DeSacramentisInGenere

/-!
@cluster "III_Q60_Q63_DeSacramentisInGenere"
@part "III"
@articles 24
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q60.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "UltimusFinis", "Gratia", "Esse", "Virtus", "Substantia", "Intentio", "Ratio", "Conveniens", "Essentia", "SecundumSe", "Natura", "PerSe", "Motus", "CausaEfficiens", "CausaFinalis", "Iustitia", "PotentiaActiva", "PotentiaPassiva", "CharacterSacramentalis", "Participatio"]
@english_summary "Adjudicated formalization of Summa Theologiae Tertia Pars, qq. 60-63 (De sacramentis in genere: essence and signification of sacraments, necessity across salvation history, sacramental causality of grace, and indelible sacramental character). Reconciles BlindA and BlindB across all 24 articles, records zero non-bijective Disputatio articles (with explicit distinguishedSecundumQuid edges for III.q60.a4, III.q61.a3, III.q62.a1, III.q63.a1, and III.q63.a3), integrates ImplicitPremisesIII_Q60_Q63_DeSacramentisInGenere (IP-0601..IP-0605), and exposes an open carrier state for Verifier instantiation and mutant falsification."
-/

namespace FormalSumma.Adjudicated.III_Q60_Q63_DeSacramentisInGenere

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q60_Q63_DeSacramentisInGenere

/-! ### Support Types & Canonical Article Identifiers -/

/-- Resolution mode linking a `Respondeo` / `Ad n` reply to a `Videtur quod` objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  deriving DecidableEq, Repr

/-- Historical economies of salvation relevant to sacramental necessity (`ST III, q. 61`). -/
inductive StatusHistoriaeSalutis where
  | antePeccatum
  | postPeccatumAnteChristum
  | postAdventumChristi
  deriving DecidableEq, Repr

/-- The seven sacraments of the New Law (`ST III, q. 63, a. 6`). -/
inductive SpeciesSacramentiNovaeLegis where
  | baptismus
  | confirmatio
  | eucharistia
  | paenitentia
  | extremaUnctio
  | ordo
  | matrimonium
  deriving DecidableEq, Repr

/-- Threefold temporal signification of a sacrament (`ST III, q. 60, a. 3`). -/
inductive RespectusSignificationis where
  | rememorativumPassionis
  | demonstrativumGratiae
  | prognosticumGloria
  deriving DecidableEq, Repr

/-- Effect of altering sacramental words on the essential/due sense (`ST III, q. 60, a. 8`). -/
inductive EffectusVariationisVerborum where
  | corrumpitSensumDebitum
  | servatSensumDebitum
  deriving DecidableEq, Repr

/-- Modes in which grace is said to be contained in a sacrament (`ST III, q. 62, a. 3`). -/
inductive ModusContinendiGratiam where
  | tanquamInSigno
  | tanquamInCausaInstrumentali
  | tanquamInVaseLocaliter
  deriving DecidableEq, Repr

/-- Distinction between Christ's humanity as conjoined instrument and sacraments as separated instruments (`ST III, q. 62, a. 5`). -/
inductive GenusInstrumenti where
  | coniunctumHumanitasChristi
  | separatumSacramentum
  deriving DecidableEq, Repr

/-- Metaphysical classification of the sacramental character (`ST III, q. 63, a. 2`). -/
inductive GenusCharacteris where
  | potentiaSpiritualisInstrumentalis
  | habitus
  | passio
  | figuraCorporea
  deriving DecidableEq, Repr

/-- Candidate subjects of inherence for the sacramental character vs. grace (`ST III, q. 63, a. 4`). -/
inductive SubiectumCharacteris where
  | essentiaAnimae
  | potentiaIntellectiva
  | potentiaSensitiva
  | corpus
  deriving DecidableEq, Repr

/-- Distinct subject carrier for qualified (`simpliciter` vs. `secundum quid`) predications across `ST III, qq. 60-63`. -/
inductive SubiectumQualificationisSacramentalis where
  | signumSacramentale
  | sacramentumNovaeLegis
  | characterSacramentalis
  | sacerdotiumChristiParticipatum
  deriving DecidableEq, Repr

/-- Qualified (`secundum quid`) respects employed in `distinguo` operations across `ST III, qq. 60-63`. -/
inductive RespectusSacramentalis where
  | signumSensibilePerSe
  | resSpiritualisSignificata
  | protestatioFideiInChristumVenturum
  | causaPrincipalisGratiae
  | causaInstrumentalisGratiae
  | deputatioAdCultumDivinum
  | gratiaSanctificans
  | participatioSacerdotiiChristi
  | plenitudoCapitis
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

/-- Canonical register tag shared across all 24 articles of the cluster. -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Canonical `ArticulusId` constants for `ST III, qq. 60-63`. -/
abbrev id_III_q60_a1 : ArticulusId := ⟨"III.q60.a1"⟩
abbrev id_III_q60_a2 : ArticulusId := ⟨"III.q60.a2"⟩
abbrev id_III_q60_a3 : ArticulusId := ⟨"III.q60.a3"⟩
abbrev id_III_q60_a4 : ArticulusId := ⟨"III.q60.a4"⟩
abbrev id_III_q60_a5 : ArticulusId := ⟨"III.q60.a5"⟩
abbrev id_III_q60_a6 : ArticulusId := ⟨"III.q60.a6"⟩
abbrev id_III_q60_a7 : ArticulusId := ⟨"III.q60.a7"⟩
abbrev id_III_q60_a8 : ArticulusId := ⟨"III.q60.a8"⟩
abbrev id_III_q61_a1 : ArticulusId := ⟨"III.q61.a1"⟩
abbrev id_III_q61_a2 : ArticulusId := ⟨"III.q61.a2"⟩
abbrev id_III_q61_a3 : ArticulusId := ⟨"III.q61.a3"⟩
abbrev id_III_q61_a4 : ArticulusId := ⟨"III.q61.a4"⟩
abbrev id_III_q62_a1 : ArticulusId := ⟨"III.q62.a1"⟩
abbrev id_III_q62_a2 : ArticulusId := ⟨"III.q62.a2"⟩
abbrev id_III_q62_a3 : ArticulusId := ⟨"III.q62.a3"⟩
abbrev id_III_q62_a4 : ArticulusId := ⟨"III.q62.a4"⟩
abbrev id_III_q62_a5 : ArticulusId := ⟨"III.q62.a5"⟩
abbrev id_III_q62_a6 : ArticulusId := ⟨"III.q62.a6"⟩
abbrev id_III_q63_a1 : ArticulusId := ⟨"III.q63.a1"⟩
abbrev id_III_q63_a2 : ArticulusId := ⟨"III.q63.a2"⟩
abbrev id_III_q63_a3 : ArticulusId := ⟨"III.q63.a3"⟩
abbrev id_III_q63_a4 : ArticulusId := ⟨"III.q63.a4"⟩
abbrev id_III_q63_a5 : ArticulusId := ⟨"III.q63.a5"⟩
abbrev id_III_q63_a6 : ArticulusId := ⟨"III.q63.a6"⟩

/-- Static *Disputatio* census matching the packet metadata: 24 bijective articles, 0 non-bijective. -/
def censusCluster : List CensusDisputationis := [
  ⟨id_III_q60_a1, 3, 1, 3, true⟩,
  ⟨id_III_q60_a2, 3, 1, 3, true⟩,
  ⟨id_III_q60_a3, 3, 1, 3, true⟩,
  ⟨id_III_q60_a4, 3, 1, 3, true⟩,
  ⟨id_III_q60_a5, 3, 1, 3, true⟩,
  ⟨id_III_q60_a6, 3, 1, 3, true⟩,
  ⟨id_III_q60_a7, 3, 1, 3, true⟩,
  ⟨id_III_q60_a8, 3, 1, 3, true⟩,
  ⟨id_III_q61_a1, 3, 1, 3, true⟩,
  ⟨id_III_q61_a2, 3, 1, 3, true⟩,
  ⟨id_III_q61_a3, 3, 1, 3, true⟩,
  ⟨id_III_q61_a4, 3, 1, 3, true⟩,
  ⟨id_III_q62_a1, 3, 1, 3, true⟩,
  ⟨id_III_q62_a2, 3, 1, 3, true⟩,
  ⟨id_III_q62_a3, 3, 1, 3, true⟩,
  ⟨id_III_q62_a4, 4, 1, 4, true⟩,
  ⟨id_III_q62_a5, 3, 1, 3, true⟩,
  ⟨id_III_q62_a6, 3, 1, 3, true⟩,
  ⟨id_III_q63_a1, 3, 1, 3, true⟩,
  ⟨id_III_q63_a2, 4, 1, 4, true⟩,
  ⟨id_III_q63_a3, 3, 1, 3, true⟩,
  ⟨id_III_q63_a4, 3, 1, 3, true⟩,
  ⟨id_III_q63_a5, 3, 1, 3, true⟩,
  ⟨id_III_q63_a6, 3, 1, 3, true⟩
]

/-- Every article in `III_Q60_Q63_DeSacramentisInGenere` has a bijective *Disputatio* map. -/
theorem censusCluster_all_bijective :
    ∀ c ∈ censusCluster, c.estBiectiva = true ∧ c.numObiectiones = c.numResponsiones := by
  decide

/-! ### Open Canonical Carrier State (`III_Q60_Q63_DeSacramentisInGenereState`) -/

/-- Open Adjudicated carrier state for cluster `III_Q60_Q63_DeSacramentisInGenere`.

All doctrinal assertions and dialectical soundness laws live in `RespondeoBody` (NOT as
baked-in structure invariants) so a separate Verifier can instantiate this record over `Ω₀`
AND flip individual `Prop` fields with `{ M₀ with ... }` for counterfeit-satisfiable mutants. -/
structure III_Q60_Q63_DeSacramentisInGenereState where
  -- Explicit implicit-premise bundle (IP-0601..IP-0605)
  ip : ImplicitPremisesIII_Q60_Q63_DeSacramentisInGenere
  -- Kernel modal and analogical anchors
  ordoModalis                : OrdoModalis
  modusDenominationisSigni   : AnalogiaEntis

  -- Question 60: Essence and Signification of Sacraments (aa. 1-8)
  sacramentumEstInGenereSigni       : Prop
  signumReiSacraeSanctificans       : Prop
  nonOmneSignumReiSacraeSacramentum : Prop
  significatTripliciter             : RespectusSignificationis → Prop
  estResSensibilis                  : Prop
  cognitioHumanaPerSensibilia       : Prop
  sensibilitasQualificata           : QualifiedPred SubiectumQualificationisSacramentalis RespectusSacramentalis
  requiritRemSensibilemDeterminatam : Prop
  exInstitutioneDivinaMateria       : Prop
  arbitriumHumanumSufficit          : Prop
  verbaRequiruntur                  : Prop
  verbaSuntUtFormaMateriaDeterminat : Prop
  verbaDeterminata                  : Prop
  exInstitutioneDivinaForma         : Prop
  mutatioFormaeValida               : EffectusVariationisVerborum → Prop
  mutatioFormaeIllicitaSineEcclesia : EffectusVariationisVerborum → Prop

  -- Question 61: Necessity of Sacraments Across Salvation History (aa. 1-4)
  adSalutemNecessarium           : StatusHistoriaeSalutis → Prop
  remediumContraPeccatum         : StatusHistoriaeSalutis → Prop
  confertGratiamExOpereOperato   : StatusHistoriaeSalutis → Prop
  fidesInChristumProtestata      : StatusHistoriaeSalutis → Prop
  statusAntePeccatumSineDefectu  : Prop
  necessitasAnteChristumQual     : QualifiedPred StatusHistoriaeSalutis RespectusSacramentalis
  sacramentaNovaeLegisPerfectiora : Prop
  sacramentaNovaeLegisPauciora   : Prop

  -- Question 62: Principal Effect — Grace and Instrumental Causality (aa. 1-6)
  sacramentaNovaeCausantGratiam    : Prop
  modusCausandiSacramentum         : ModusCausalitatisSacramentalis → Prop
  deusSolusCausaPrincipalis        : Prop
  causalitasGratiaeQual            : QualifiedPred SubiectumQualificationisSacramentalis RespectusSacramentalis
  gratiaSacramentalisAdditAuxilium : Prop
  auxiliumAdFinemSacramenti        : Prop
  continetGratiam                  : ModusContinendiGratiam → Prop
  habetVirtutemInstrumentalem      : Prop
  virtusEstFluensEtTransiens       : Prop
  causaSineQuaNonTantum            : Prop
  humanitasChristiConiunctum       : GenusInstrumenti
  sacramentaNovaeSeparatum         : GenusInstrumenti
  virtusDerivaturAPassioneChristi  : Prop
  sacramentaVeterisCausantGratiam  : Prop
  sacramentaVeterisHabentVirtutem  : Prop
  veterisIustificatioExFide        : Prop
  veterisCausalitasModus           : CausalitasModus

  -- Question 63: Secondary Effect — Indelible Sacramental Character (aa. 1-6)
  sacramentaImprimuntCharacterem : Prop
  deputatioAdCultumDivinum       : Prop
  characterQualificatus          : QualifiedPred SubiectumQualificationisSacramentalis RespectusSacramentalis
  genusCharacteris               : GenusCharacteris
  estCharacterChristi            : Prop
  participatSacerdotiumChristi   : Prop
  sacerdotiumChristiAeternum     : Prop
  sacerdotiumQualificatum        : QualifiedPred SubiectumQualificationisSacramentalis RespectusSacramentalis
  subiectumCharacteris           : SubiectumCharacteris
  subiectumGratiaeSanctificantis : SubiectumCharacteris
  characterEstIndelebilis        : Prop
  characterAmissibilisPerPeccatum : Prop
  characterDeleturPerMortem      : Prop
  permanetCharacter              : StatusViae → Prop
  imprimitCharacteremSpeciei     : SpeciesSacramentiNovaeLegis → Prop

  -- Dialectical Disputatio state (open for Verifier instantiation and mutant flipping)
  respondeoHold  : ArticulusId → Prop
  sedContraHold  : ArticulusId → Nat → Prop
  responsioHold  : ArticulusId → Nat → Prop
  obiectioHold   : ArticulusId → Nat → Prop
  nexusResolvit  : NexusDisputationis → Prop

/-! ### Dialectical Soundness & Implicit-Premise Predicates -/

/-- Disputatio soundness: every recorded resolution edge validates its reply/body and refutes
its targeted objection (handling all three resolution modes explicitly, even though this cluster
has zero non-bijective articles). -/
def DisputatioSoundness (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i, M.nexusResolvit ⟨a, i, none, ModusResolutionis.absorbedInRespondeo⟩ →
    M.respondeoHold a ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic/Aristotelian/Patristic bridge premises (`IP-0601`..`IP-0605`). -/
def ImplicitPremisesActive (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.ip.ip_0601_sensible_sign_epistemic_proportionality ∧
  M.ip.ip_0602_sacramental_hylomorphism_and_institution ∧
  M.ip.ip_0603_salvation_history_necessity_proportion ∧
  M.ip.ip_0604_instrumental_causality_and_transient_power ∧
  M.ip.ip_0605_character_faculty_and_indelibility

/-! ### Per-Article Doctrinal & Dialectical Bodies (24 Articles) -/

/-- `III.q60.a1`: A sacrament is in the genus of sign, denominated analogically from sanctification. -/
def Body_III_q60_a1 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.sacramentumEstInGenereSigni ∧
  M.modusDenominationisSigni = AnalogiaEntis.analogiaAttributionis ∧
  M.respondeoHold id_III_q60_a1 ∧
  M.sedContraHold id_III_q60_a1 1 ∧
  M.nexusResolvit ⟨id_III_q60_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q60.a2`: Not every sign of a sacred thing is a sacrament; strictly it signifies human sanctification. -/
def Body_III_q60_a2 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.signumReiSacraeSanctificans ∧
  M.nonOmneSignumReiSacraeSacramentum ∧
  M.respondeoHold id_III_q60_a2 ∧
  M.sedContraHold id_III_q60_a2 1 ∧
  M.nexusResolvit ⟨id_III_q60_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q60.a3`: A sacrament signifies three ordered things: Christ's Passion, present grace, future glory. -/
def Body_III_q60_a3 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.significatTripliciter RespectusSignificationis.rememorativumPassionis ∧
  M.significatTripliciter RespectusSignificationis.demonstrativumGratiae ∧
  M.significatTripliciter RespectusSignificationis.prognosticumGloria ∧
  M.respondeoHold id_III_q60_a3 ∧
  M.sedContraHold id_III_q60_a3 1 ∧
  M.nexusResolvit ⟨id_III_q60_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q60.a4`: A sacrament is always a sensible sign; the spiritual reality is distinguished as signified. -/
def Body_III_q60_a4 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.estResSensibilis ∧
  M.cognitioHumanaPerSensibilia ∧
  ¬ M.sensibilitasQualificata.simpliciter
    SubiectumQualificationisSacramentalis.signumSacramentale ∧
  M.sensibilitasQualificata.secundumQuid
    RespectusSacramentalis.resSpiritualisSignificata
    SubiectumQualificationisSacramentalis.signumSacramentale ∧
  M.respondeoHold id_III_q60_a4 ∧
  M.sedContraHold id_III_q60_a4 1 ∧
  M.nexusResolvit ⟨id_III_q60_a4, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q60.a5`: Determinate sensible things instituted by God (not human choice) are required. -/
def Body_III_q60_a5 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.requiritRemSensibilemDeterminatam ∧
  M.exInstitutioneDivinaMateria ∧
  ¬ M.arbitriumHumanumSufficit ∧
  M.respondeoHold id_III_q60_a5 ∧
  M.sedContraHold id_III_q60_a5 1 ∧
  M.nexusResolvit ⟨id_III_q60_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q60.a6`: Words are required to determine the signification of sensible matter as form determines matter. -/
def Body_III_q60_a6 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.verbaRequiruntur ∧
  M.verbaSuntUtFormaMateriaDeterminat ∧
  M.respondeoHold id_III_q60_a6 ∧
  M.sedContraHold id_III_q60_a6 1 ∧
  M.nexusResolvit ⟨id_III_q60_a6, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q60.a7`: Determinate words instituted by God are required as the specifying sacramental form. -/
def Body_III_q60_a7 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.verbaSuntUtFormaMateriaDeterminat ∧
  M.verbaDeterminata ∧
  M.exInstitutioneDivinaForma ∧
  M.respondeoHold id_III_q60_a7 ∧
  M.sedContraHold id_III_q60_a7 1 ∧
  M.nexusResolvit ⟨id_III_q60_a7, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a7, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q60.a8`: Corrupting the due sense invalidates; preserving sense keeps validity though unauthorized change is illicit. -/
def Body_III_q60_a8 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  ¬ M.mutatioFormaeValida EffectusVariationisVerborum.corrumpitSensumDebitum ∧
  M.mutatioFormaeValida EffectusVariationisVerborum.servatSensumDebitum ∧
  M.mutatioFormaeIllicitaSineEcclesia EffectusVariationisVerborum.servatSensumDebitum ∧
  M.respondeoHold id_III_q60_a8 ∧
  M.sedContraHold id_III_q60_a8 1 ∧
  M.nexusResolvit ⟨id_III_q60_a8, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a8, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q60_a8, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q61.a1`: Sacraments are necessary for salvation ex suppositione and by fittingness, not absolute necessity. -/
def Body_III_q61_a1 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi ∧
  M.ordoModalis.necessariumExSuppositione (M.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi) ∧
  M.ordoModalis.conveniens (M.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi) ∧
  ¬ M.ordoModalis.necessariumAbsolute (M.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi) ∧
  M.respondeoHold id_III_q61_a1 ∧
  M.sedContraHold id_III_q61_a1 1 ∧
  M.nexusResolvit ⟨id_III_q61_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q61_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q61_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q61.a2`: Before sin, in the state of innocence, sacraments were not necessary. -/
def Body_III_q61_a2 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.statusAntePeccatumSineDefectu ∧
  ¬ M.adSalutemNecessarium StatusHistoriaeSalutis.antePeccatum ∧
  ¬ M.remediumContraPeccatum StatusHistoriaeSalutis.antePeccatum ∧
  M.respondeoHold id_III_q61_a2 ∧
  M.sedContraHold id_III_q61_a2 1 ∧
  M.nexusResolvit ⟨id_III_q61_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q61_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q61_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q61.a3`: After sin before Christ, sacraments were necessary as protestations of faith, not causing grace ex opere operato. -/
def Body_III_q61_a3 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.adSalutemNecessarium StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
  M.remediumContraPeccatum StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
  ¬ M.confertGratiamExOpereOperato StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
  M.fidesInChristumProtestata StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
  ¬ M.necessitasAnteChristumQual.simpliciter StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
  M.necessitasAnteChristumQual.secundumQuid
    RespectusSacramentalis.protestatioFideiInChristumVenturum
    StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
  M.respondeoHold id_III_q61_a3 ∧
  M.sedContraHold id_III_q61_a3 1 ∧
  M.nexusResolvit ⟨id_III_q61_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q61_a3, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q61_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q61.a4`: After Christ's coming, fewer, more perfect, grace-conferring sacraments are necessary. -/
def Body_III_q61_a4 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi ∧
  M.confertGratiamExOpereOperato StatusHistoriaeSalutis.postAdventumChristi ∧
  M.fidesInChristumProtestata StatusHistoriaeSalutis.postAdventumChristi ∧
  M.sacramentaNovaeLegisPerfectiora ∧
  M.sacramentaNovaeLegisPauciora ∧
  M.respondeoHold id_III_q61_a4 ∧
  M.sedContraHold id_III_q61_a4 1 ∧
  M.nexusResolvit ⟨id_III_q61_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q61_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q61_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q62.a1`: New Law sacraments cause grace instrumentally; God alone is the principal cause. -/
def Body_III_q62_a1 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.sacramentaNovaeCausantGratiam ∧
  M.modusCausandiSacramentum ModusCausalitatisSacramentalis.causaInstrumentalis ∧
  ¬ M.modusCausandiSacramentum ModusCausalitatisSacramentalis.causaPrincipalis ∧
  M.deusSolusCausaPrincipalis ∧
  ¬ M.causalitasGratiaeQual.simpliciter
    SubiectumQualificationisSacramentalis.sacramentumNovaeLegis ∧
  M.causalitasGratiaeQual.secundumQuid
    RespectusSacramentalis.causaInstrumentalisGratiae
    SubiectumQualificationisSacramentalis.sacramentumNovaeLegis ∧
  M.respondeoHold id_III_q62_a1 ∧
  M.sedContraHold id_III_q62_a1 1 ∧
  M.nexusResolvit ⟨id_III_q62_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a1, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q62.a2`: Sacramental grace adds a special divine assistance directed to each sacrament's end. -/
def Body_III_q62_a2 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.gratiaSacramentalisAdditAuxilium ∧
  M.auxiliumAdFinemSacramenti ∧
  M.respondeoHold id_III_q62_a2 ∧
  M.sedContraHold id_III_q62_a2 1 ∧
  M.nexusResolvit ⟨id_III_q62_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q62.a3`: Sacraments contain grace significatively and instrumentally, not locally as in a vessel. -/
def Body_III_q62_a3 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.continetGratiam ModusContinendiGratiam.tanquamInSigno ∧
  M.continetGratiam ModusContinendiGratiam.tanquamInCausaInstrumentali ∧
  ¬ M.continetGratiam ModusContinendiGratiam.tanquamInVaseLocaliter ∧
  M.respondeoHold id_III_q62_a3 ∧
  M.sedContraHold id_III_q62_a3 1 ∧
  M.nexusResolvit ⟨id_III_q62_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q62.a4`: Sacraments possess a real, fluent/transient instrumental power (4 OBJ / 4 RES). -/
def Body_III_q62_a4 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.habetVirtutemInstrumentalem ∧
  M.virtusEstFluensEtTransiens ∧
  ¬ M.causaSineQuaNonTantum ∧
  M.respondeoHold id_III_q62_a4 ∧
  M.sedContraHold id_III_q62_a4 1 ∧
  M.nexusResolvit ⟨id_III_q62_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a4, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a4, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q62.a5`: Sacraments derive power from Christ's Passion via His humanity as conjoined instrument. -/
def Body_III_q62_a5 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.humanitasChristiConiunctum = GenusInstrumenti.coniunctumHumanitasChristi ∧
  M.sacramentaNovaeSeparatum = GenusInstrumenti.separatumSacramentum ∧
  M.virtusDerivaturAPassioneChristi ∧
  M.habetVirtutemInstrumentalem ∧
  M.respondeoHold id_III_q62_a5 ∧
  M.sedContraHold id_III_q62_a5 1 ∧
  M.nexusResolvit ⟨id_III_q62_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q62.a6`: Sacraments of the Old Law did not cause sanctifying grace ex opere operato or per se. -/
def Body_III_q62_a6 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  ¬ M.sacramentaVeterisCausantGratiam ∧
  ¬ M.sacramentaVeterisHabentVirtutem ∧
  M.veterisIustificatioExFide ∧
  M.veterisCausalitasModus = CausalitasModus.perAccidens ∧
  M.respondeoHold id_III_q62_a6 ∧
  M.sedContraHold id_III_q62_a6 1 ∧
  M.nexusResolvit ⟨id_III_q62_a6, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q62_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q63.a1`: Certain New Law sacraments imprint a spiritual character deputing to divine worship. -/
def Body_III_q63_a1 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.sacramentaImprimuntCharacterem ∧
  M.deputatioAdCultumDivinum ∧
  ¬ M.characterQualificatus.simpliciter
    SubiectumQualificationisSacramentalis.characterSacramentalis ∧
  M.characterQualificatus.secundumQuid
    RespectusSacramentalis.deputatioAdCultumDivinum
    SubiectumQualificationisSacramentalis.characterSacramentalis ∧
  M.respondeoHold id_III_q63_a1 ∧
  M.sedContraHold id_III_q63_a1 1 ∧
  M.nexusResolvit ⟨id_III_q63_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a1, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q63.a2`: A sacramental character is an instrumental spiritual power, not habit, passion, or figure (4 OBJ / 4 RES). -/
def Body_III_q63_a2 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.genusCharacteris = GenusCharacteris.potentiaSpiritualisInstrumentalis ∧
  M.respondeoHold id_III_q63_a2 ∧
  M.sedContraHold id_III_q63_a2 1 ∧
  M.nexusResolvit ⟨id_III_q63_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a2, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a2, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q63.a3`: The sacramental character is the character of Christ, participating in His priesthood. -/
def Body_III_q63_a3 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.estCharacterChristi ∧
  M.participatSacerdotiumChristi ∧
  ¬ M.sacerdotiumQualificatum.simpliciter
    SubiectumQualificationisSacramentalis.sacerdotiumChristiParticipatum ∧
  M.sacerdotiumQualificatum.secundumQuid
    RespectusSacramentalis.participatioSacerdotiiChristi
    SubiectumQualificationisSacramentalis.sacerdotiumChristiParticipatum ∧
  M.respondeoHold id_III_q63_a3 ∧
  M.sedContraHold id_III_q63_a3 1 ∧
  M.nexusResolvit ⟨id_III_q63_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a3, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q63.a4`: The character is subjected in the intellective power, whereas sanctifying grace is in the soul's essence. -/
def Body_III_q63_a4 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.subiectumCharacteris = SubiectumCharacteris.potentiaIntellectiva ∧
  M.subiectumGratiaeSanctificantis = SubiectumCharacteris.essentiaAnimae ∧
  M.respondeoHold id_III_q63_a4 ∧
  M.sedContraHold id_III_q63_a4 1 ∧
  M.nexusResolvit ⟨id_III_q63_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q63.a5`: The character inheres indelibly across life, beatitude, and damnation due to Christ's eternal priesthood. -/
def Body_III_q63_a5 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.sacerdotiumChristiAeternum ∧
  M.characterEstIndelebilis ∧
  ¬ M.characterAmissibilisPerPeccatum ∧
  ¬ M.characterDeleturPerMortem ∧
  M.permanetCharacter StatusViae.inVia ∧
  M.permanetCharacter StatusViae.comprehensorBeatus ∧
  M.permanetCharacter StatusViae.damnatus ∧
  M.respondeoHold id_III_q63_a5 ∧
  M.sedContraHold id_III_q63_a5 1 ∧
  M.nexusResolvit ⟨id_III_q63_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q63.a6`: Among the seven New Law sacraments, only Baptism, Confirmation, and Orders imprint a character. -/
def Body_III_q63_a6 (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  (∀ s : SpeciesSacramentiNovaeLegis,
    M.imprimitCharacteremSpeciei s ↔
      (s = SpeciesSacramentiNovaeLegis.baptismus ∨
       s = SpeciesSacramentiNovaeLegis.confirmatio ∨
       s = SpeciesSacramentiNovaeLegis.ordo)) ∧
  M.respondeoHold id_III_q63_a6 ∧
  M.sedContraHold id_III_q63_a6 1 ∧
  M.nexusResolvit ⟨id_III_q63_a6, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q63_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-! ### Restrictive Conjunction `RespondeoBody` -/

/-- Restrictive cluster-wide `RespondeoBody` conjoining all 24 article bodies, *Disputatio*
soundness, and all five explicit implicit premises (`IP-0601`..`IP-0605`). Never `True`. -/
def RespondeoBody (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  DisputatioSoundness M ∧
  ImplicitPremisesActive M ∧
  Body_III_q60_a1 M ∧ Body_III_q60_a2 M ∧ Body_III_q60_a3 M ∧ Body_III_q60_a4 M ∧
  Body_III_q60_a5 M ∧ Body_III_q60_a6 M ∧ Body_III_q60_a7 M ∧ Body_III_q60_a8 M ∧
  Body_III_q61_a1 M ∧ Body_III_q61_a2 M ∧ Body_III_q61_a3 M ∧ Body_III_q61_a4 M ∧
  Body_III_q62_a1 M ∧ Body_III_q62_a2 M ∧ Body_III_q62_a3 M ∧ Body_III_q62_a4 M ∧
  Body_III_q62_a5 M ∧ Body_III_q62_a6 M ∧
  Body_III_q63_a1 M ∧ Body_III_q63_a2 M ∧ Body_III_q63_a3 M ∧ Body_III_q63_a4 M ∧
  Body_III_q63_a5 M ∧ Body_III_q63_a6 M

/-! ### Formalized Article Theorems (24 / 24) -/

/--
@provenance st_id="III.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "AnalogiaAttributionis", "Ratio", "Sanctificatio"]
@english_summary "A sacrament belongs to the genus of sign by analogy of attribution to human sanctification (neither univocal nor equivocal), with IP-0601 active and all three objections refuted."
-/
theorem thm_III_q60_a1 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.sacramentumEstInGenereSigni ∧
    M.modusDenominationisSigni = AnalogiaEntis.analogiaAttributionis ∧
    M.modusDenominationisSigni ≠ AnalogiaEntis.univocum ∧
    M.modusDenominationisSigni ≠ AnalogiaEntis.aequivocum ∧
    M.ip.ip_0601_sensible_sign_epistemic_proportionality ∧
    ¬ M.obiectioHold id_III_q60_a1 1 ∧
    ¬ M.obiectioHold id_III_q60_a1 2 ∧
    ¬ M.obiectioHold id_III_q60_a1 3 := by
  rcases hB with ⟨hDisp, hIP, hA1, _⟩
  rcases hA1 with ⟨hGen, hAna, _, _, hN1, hN2, hN3⟩
  have hAnaSep := bridge_ip_0601_analogia_signi M.ip M.modusDenominationisSigni
    hIP.1 (fun _ => hAna)
  exact ⟨hGen, hAna, hAnaSep.1, hAnaSep.2, hIP.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q60.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "ResSacra", "Sanctificatio", "Ratio"]
@english_summary "Not every sign of a sacred thing is a sacrament; properly, a sacrament is a sign of a sacred thing insofar as it sanctifies men, with IP-0601 active and all three objections refuted."
-/
theorem thm_III_q60_a2 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.signumReiSacraeSanctificans ∧
    M.nonOmneSignumReiSacraeSacramentum ∧
    M.ip.ip_0601_sensible_sign_epistemic_proportionality ∧
    ¬ M.obiectioHold id_III_q60_a2 1 ∧
    ¬ M.obiectioHold id_III_q60_a2 2 ∧
    ¬ M.obiectioHold id_III_q60_a2 3 := by
  rcases hB with ⟨hDisp, hIP, _, hA2, _⟩
  rcases hA2 with ⟨hSan, hNonOm, _, _, hN1, hN2, hN3⟩
  exact ⟨hSan, hNonOm, hIP.1, (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q60.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "SignumRememorativum", "SignumDemonstrativum", "SignumPrognosticum", "PassioChristi", "Gratia"]
@english_summary "A sacrament signifies a threefold ordered reality: Christ's past Passion (rememorative), present grace (demonstrative), and future glory (prognostic), with all three objections refuted."
-/
theorem thm_III_q60_a3 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.significatTripliciter RespectusSignificationis.rememorativumPassionis ∧
    M.significatTripliciter RespectusSignificationis.demonstrativumGratiae ∧
    M.significatTripliciter RespectusSignificationis.prognosticumGloria ∧
    M.ip.ip_0601_sensible_sign_epistemic_proportionality ∧
    ¬ M.obiectioHold id_III_q60_a3 1 ∧
    ¬ M.obiectioHold id_III_q60_a3 2 ∧
    ¬ M.obiectioHold id_III_q60_a3 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, hA3, _⟩
  rcases hA3 with ⟨hRem, hDem, hProg, _, _, hN1, hN2, hN3⟩
  exact ⟨hRem, hDem, hProg, hIP.1, (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q60.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "ResSensibilis", "Natura", "Conveniens", "SecundumQuid"]
@english_summary "A sacrament is always a sensible thing proportionate to human cognition, applying distinguo_simpliciter_secundumQuid to distinguish the sensible sign from the non-sensible spiritual reality signified (RES_1->OBJ_1 distinguished)."
-/
theorem thm_III_q60_a4 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.estResSensibilis ∧
    M.cognitioHumanaPerSensibilia ∧
    (¬ M.sensibilitasQualificata.simpliciter
        SubiectumQualificationisSacramentalis.signumSacramentale ∧
      M.sensibilitasQualificata.secundumQuid
        RespectusSacramentalis.resSpiritualisSignificata
        SubiectumQualificationisSacramentalis.signumSacramentale) ∧
    M.ip.ip_0601_sensible_sign_epistemic_proportionality ∧
    ¬ M.obiectioHold id_III_q60_a4 1 ∧
    ¬ M.obiectioHold id_III_q60_a4 2 ∧
    ¬ M.obiectioHold id_III_q60_a4 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, hA4, _⟩
  rcases hA4 with ⟨hSens, hCog, hNonSimpRes, hSecRes, _, _, hN1, hN2, hN3⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.sensibilitasQualificata
    SubiectumQualificationisSacramentalis.signumSacramentale
    RespectusSacramentalis.resSpiritualisSignificata
    hNonSimpRes hSecRes
  exact ⟨hSens, hCog, hDist, hIP.1,
    (hDisp.2.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "ResSensibilis", "Determinata", "InstitutioDivina"]
@english_summary "Determinate sensible things instituted by God—not human arbitrariness—are required for a sacrament, grounded in IP-0602 with all three objections refuted."
-/
theorem thm_III_q60_a5 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.requiritRemSensibilemDeterminatam ∧
    M.exInstitutioneDivinaMateria ∧
    ¬ M.arbitriumHumanumSufficit ∧
    M.ip.ip_0602_sacramental_hylomorphism_and_institution ∧
    ¬ M.obiectioHold id_III_q60_a5 1 ∧
    ¬ M.obiectioHold id_III_q60_a5 2 ∧
    ¬ M.obiectioHold id_III_q60_a5 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, hA5, _, hA7, _⟩
  rcases hA5 with ⟨hDet, hDiv, hNoArb, _, _, hN1, hN2, hN3⟩
  rcases hA7 with ⟨_, hVerbaDet, hDivForm, _⟩
  have hBridge0602 := bridge_ip_0602_hylomorphism_and_institution M.ip
    M.exInstitutioneDivinaMateria M.exInstitutioneDivinaForma
    M.verbaDeterminata M.arbitriumHumanumSufficit
    hIP.2.1 (fun _ => ⟨hDiv, hDivForm, hVerbaDet, hNoArb⟩)
  exact ⟨hDet, hBridge0602.1, hBridge0602.2.2.2.1, hIP.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q60.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Verba", "Significatio", "Forma", "Materia"]
@english_summary "Words are required in the sacraments to determine the signification of sensible matter after the manner of form determining matter, grounded in IP-0602."
-/
theorem thm_III_q60_a6 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.verbaRequiruntur ∧
    M.verbaSuntUtFormaMateriaDeterminat ∧
    M.ip.ip_0602_sacramental_hylomorphism_and_institution ∧
    ¬ M.obiectioHold id_III_q60_a6 1 ∧
    ¬ M.obiectioHold id_III_q60_a6 2 ∧
    ¬ M.obiectioHold id_III_q60_a6 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, hA6, _⟩
  rcases hA6 with ⟨hVerba, hForma, _, _, hN1, hN2, hN3⟩
  exact ⟨hVerba, hForma, hIP.2.1, (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q60.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Verba", "Determinata", "Forma", "InstitutioDivina"]
@english_summary "Determinate words instituted by God are required as the specifying sacramental form giving species and determinate signification, grounded in IP-0602."
-/
theorem thm_III_q60_a7 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.verbaSuntUtFormaMateriaDeterminat ∧
    M.verbaDeterminata ∧
    M.exInstitutioneDivinaForma ∧
    M.ip.ip_0602_sacramental_hylomorphism_and_institution ∧
    ¬ M.obiectioHold id_III_q60_a7 1 ∧
    ¬ M.obiectioHold id_III_q60_a7 2 ∧
    ¬ M.obiectioHold id_III_q60_a7 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, hA7, _⟩
  rcases hA7 with ⟨hForma, hDet, hDiv, _, _, hN1, hN2, hN3⟩
  exact ⟨hForma, hDet, hDiv, hIP.2.1, (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q60.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Verba", "Sensus", "Additio", "Subtractio", "Validitas"]
@english_summary "Alterations corrupting the due sense invalidate the sacrament, while variations preserving the due sense leave it valid yet illicit without Church authority."
-/
theorem thm_III_q60_a8 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    ¬ M.mutatioFormaeValida EffectusVariationisVerborum.corrumpitSensumDebitum ∧
    M.mutatioFormaeValida EffectusVariationisVerborum.servatSensumDebitum ∧
    M.mutatioFormaeIllicitaSineEcclesia EffectusVariationisVerborum.servatSensumDebitum ∧
    M.ip.ip_0602_sacramental_hylomorphism_and_institution ∧
    ¬ M.obiectioHold id_III_q60_a8 1 ∧
    ¬ M.obiectioHold id_III_q60_a8 2 ∧
    ¬ M.obiectioHold id_III_q60_a8 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, hA8, _⟩
  rcases hA8 with ⟨hInv, hVal, hIll, _, _, hN1, hN2, hN3⟩
  exact ⟨hInv, hVal, hIll, hIP.2.1, (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q61.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Salus", "NecessariumExSuppositione", "Conveniens", "NecessariumAbsolute"]
@english_summary "Sacraments are necessary for salvation by suppositional necessity and fittingness—which entails possibility via OrdoModalis—without collapsing into absolute necessity restricting God."
-/
theorem thm_III_q61_a1 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi ∧
    M.ordoModalis.necessariumExSuppositione (M.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi) ∧
    M.ordoModalis.conveniens (M.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi) ∧
    M.ordoModalis.possibile (M.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi) ∧
    M.ip.ip_0603_salvation_history_necessity_proportion ∧
    ¬ M.obiectioHold id_III_q61_a1 1 ∧
    ¬ M.obiectioHold id_III_q61_a1 2 ∧
    ¬ M.obiectioHold id_III_q61_a1 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, hB1, _⟩
  rcases hB1 with ⟨hNec, hSupp, hConv, hNoAbs, _, _, hN1, hN2, hN3⟩
  have hBridge0603 := bridge_ip_0603_suppositional_necessity M.ip M.ordoModalis
    (M.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi)
    hIP.2.2.1 (fun _ => ⟨hSupp, hConv, hNoAbs⟩)
  exact ⟨hNec, hBridge0603.1, hBridge0603.2.1, hBridge0603.2.2.1, hBridge0603.2.2.2, hIP.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q61.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "StatusInnocentiae", "AntePeccatum", "Peccatum", "Necessitas"]
@english_summary "Before sin, in the state of innocence, sacraments were not necessary either for salvation or as a remedy against sin, grounded in IP-0603."
-/
theorem thm_III_q61_a2 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.statusAntePeccatumSineDefectu ∧
    ¬ M.adSalutemNecessarium StatusHistoriaeSalutis.antePeccatum ∧
    ¬ M.remediumContraPeccatum StatusHistoriaeSalutis.antePeccatum ∧
    M.ip.ip_0603_salvation_history_necessity_proportion ∧
    ¬ M.obiectioHold id_III_q61_a2 1 ∧
    ¬ M.obiectioHold id_III_q61_a2 2 ∧
    ¬ M.obiectioHold id_III_q61_a2 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, hB2, _⟩
  rcases hB2 with ⟨hSine, hNoNec, hNoRem, _, _, hN1, hN2, hN3⟩
  exact ⟨hSine, hNoNec, hNoRem, hIP.2.2.1, (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q61.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "PostPeccatum", "AnteChristum", "Fides", "SecundumQuid"]
@english_summary "After sin and before Christ, sacraments were necessary as sensible protestations of faith in Christ to come while not conferring grace ex opere operato (distinguished via distinguo_simpliciter_secundumQuid, RES_2->OBJ_2)."
-/
theorem thm_III_q61_a3 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.adSalutemNecessarium StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
    M.remediumContraPeccatum StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
    ¬ M.confertGratiamExOpereOperato StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
    M.fidesInChristumProtestata StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
    (¬ M.necessitasAnteChristumQual.simpliciter StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
      M.necessitasAnteChristumQual.secundumQuid
        RespectusSacramentalis.protestatioFideiInChristumVenturum
        StatusHistoriaeSalutis.postPeccatumAnteChristum) ∧
    M.ip.ip_0603_salvation_history_necessity_proportion ∧
    ¬ M.obiectioHold id_III_q61_a3 1 ∧
    ¬ M.obiectioHold id_III_q61_a3 2 ∧
    ¬ M.obiectioHold id_III_q61_a3 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, hB3, _⟩
  rcases hB3 with ⟨hNec, hRem, hNoExOp, hFid, hNonSimp, hSec, _, _, hN1, hN2, hN3⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.necessitasAnteChristumQual
    StatusHistoriaeSalutis.postPeccatumAnteChristum
    RespectusSacramentalis.protestatioFideiInChristumVenturum
    hNonSimp hSec
  exact ⟨hNec, hRem, hNoExOp, hFid, hDist, hIP.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.2.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q61.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "AdventusChristi", "Fides", "Gratia", "NovaeLegis"]
@english_summary "After Christ's coming, sacraments remain necessary as fewer, more perfect signs of faith in His accomplished Passion that confer grace ex opere operato."
-/
theorem thm_III_q61_a4 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi ∧
    M.confertGratiamExOpereOperato StatusHistoriaeSalutis.postAdventumChristi ∧
    M.fidesInChristumProtestata StatusHistoriaeSalutis.postAdventumChristi ∧
    M.sacramentaNovaeLegisPerfectiora ∧
    M.sacramentaNovaeLegisPauciora ∧
    M.ip.ip_0603_salvation_history_necessity_proportion ∧
    ¬ M.obiectioHold id_III_q61_a4 1 ∧
    ¬ M.obiectioHold id_III_q61_a4 2 ∧
    ¬ M.obiectioHold id_III_q61_a4 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, hB4, _⟩
  rcases hB4 with ⟨hNec, hExOp, hFid, hPerf, hPauc, _, _, hN1, hN2, hN3⟩
  exact ⟨hNec, hExOp, hFid, hPerf, hPauc, hIP.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q62.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CausaPrincipalis", "CausaInstrumentalis", "Gratia", "SecundumQuid"]
@english_summary "The sacraments of the New Law truly cause grace as instrumental causes moved by God, while God alone is principal cause (distinguished via distinguo_simpliciter_secundumQuid, RES_2->OBJ_2)."
-/
theorem thm_III_q62_a1 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.sacramentaNovaeCausantGratiam ∧
    M.modusCausandiSacramentum ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    ¬ M.modusCausandiSacramentum ModusCausalitatisSacramentalis.causaPrincipalis ∧
    M.deusSolusCausaPrincipalis ∧
    (¬ M.causalitasGratiaeQual.simpliciter
        SubiectumQualificationisSacramentalis.sacramentumNovaeLegis ∧
      M.causalitasGratiaeQual.secundumQuid
        RespectusSacramentalis.causaInstrumentalisGratiae
        SubiectumQualificationisSacramentalis.sacramentumNovaeLegis) ∧
    M.ip.ip_0604_instrumental_causality_and_transient_power ∧
    ¬ M.obiectioHold id_III_q62_a1 1 ∧
    ¬ M.obiectioHold id_III_q62_a1 2 ∧
    ¬ M.obiectioHold id_III_q62_a1 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, hC1, _⟩
  rcases hC1 with ⟨hCaus, hInst, hNoPrinc, hDeus, hNonSimp, hSec, _, _, hN1, hN2, hN3⟩
  have hBridge0604 := bridge_ip_0604_instrumental_causality M.ip
    M.causalitasGratiaeQual
    SubiectumQualificationisSacramentalis.sacramentumNovaeLegis
    RespectusSacramentalis.causaInstrumentalisGratiae
    hIP.2.2.2.1 (fun _ => ⟨hNonSimp, hSec⟩)
  exact ⟨hCaus, hInst, hNoPrinc, hDeus, hBridge0604.1, hIP.2.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.2.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q62.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Gratia", "GratiaSacramentalis", "Virtus", "AuxiliumDivinum", "CausaFinalis"]
@english_summary "Sacramental grace adds to the grace of the virtues and gifts a special divine help ordained to attaining the particular end of each sacrament, grounded in IP-0604."
-/
theorem thm_III_q62_a2 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.gratiaSacramentalisAdditAuxilium ∧
    M.auxiliumAdFinemSacramenti ∧
    M.ip.ip_0604_instrumental_causality_and_transient_power ∧
    ¬ M.obiectioHold id_III_q62_a2 1 ∧
    ¬ M.obiectioHold id_III_q62_a2 2 ∧
    ¬ M.obiectioHold id_III_q62_a2 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, hC2, _⟩
  rcases hC2 with ⟨hAdd, hFin, _, _, hN1, hN2, hN3⟩
  exact ⟨hAdd, hFin, hIP.2.2.2.1, (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q62.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Signum", "CausaInstrumentalis"]
@english_summary "New Law sacraments contain grace in two ways: significatively as in a sign and virtually as in an instrumental cause, never locally as liquid in a vessel."
-/
theorem thm_III_q62_a3 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.continetGratiam ModusContinendiGratiam.tanquamInSigno ∧
    M.continetGratiam ModusContinendiGratiam.tanquamInCausaInstrumentali ∧
    ¬ M.continetGratiam ModusContinendiGratiam.tanquamInVaseLocaliter ∧
    M.ip.ip_0604_instrumental_causality_and_transient_power ∧
    ¬ M.obiectioHold id_III_q62_a3 1 ∧
    ¬ M.obiectioHold id_III_q62_a3 2 ∧
    ¬ M.obiectioHold id_III_q62_a3 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hC3, _⟩
  rcases hC3 with ⟨hSign, hInst, hNoVas, _, _, hN1, hN2, hN3⟩
  exact ⟨hSign, hInst, hNoVas, hIP.2.2.2.1, (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q62.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Virtus", "CausaInstrumentalis", "Gratia", "PotentiaActiva"]
@english_summary "A real, fluent, and transient instrumental power to cause grace resides in the sacraments—excluding mere causa sine qua non occasionalism—with all four objections refuted."
-/
theorem thm_III_q62_a4 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.habetVirtutemInstrumentalem ∧
    M.virtusEstFluensEtTransiens ∧
    ¬ M.causaSineQuaNonTantum ∧
    M.ip.ip_0604_instrumental_causality_and_transient_power ∧
    ¬ M.obiectioHold id_III_q62_a4 1 ∧
    ¬ M.obiectioHold id_III_q62_a4 2 ∧
    ¬ M.obiectioHold id_III_q62_a4 3 ∧
    ¬ M.obiectioHold id_III_q62_a4 4 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hC4, _⟩
  rcases hC4 with ⟨hVirt, hFlu, hNoSQN, _, _, hN1, hN2, hN3, hN4⟩
  exact ⟨hVirt, hFlu, hNoSQN, hIP.2.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2, (hDisp.1 _ 4 4 hN4).2⟩

/--
@provenance st_id="III.q62.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "PassioChristi", "Virtus", "CausaInstrumentalis", "CausaEfficiens"]
@english_summary "New Law sacraments derive their instrumental grace-causing power from Christ's Passion, with Christ's humanity as conjoined instrument and the sacraments as distinct separated instruments."
-/
theorem thm_III_q62_a5 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.humanitasChristiConiunctum = GenusInstrumenti.coniunctumHumanitasChristi ∧
    M.sacramentaNovaeSeparatum = GenusInstrumenti.separatumSacramentum ∧
    M.humanitasChristiConiunctum ≠ M.sacramentaNovaeSeparatum ∧
    M.virtusDerivaturAPassioneChristi ∧
    M.habetVirtutemInstrumentalem ∧
    M.ip.ip_0604_instrumental_causality_and_transient_power ∧
    ¬ M.obiectioHold id_III_q62_a5 1 ∧
    ¬ M.obiectioHold id_III_q62_a5 2 ∧
    ¬ M.obiectioHold id_III_q62_a5 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hC5, _⟩
  rcases hC5 with ⟨hConj, hSep, hDer, hVirt, _, _, hN1, hN2, hN3⟩
  refine ⟨hConj, hSep, ?_, hDer, hVirt, hIP.2.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩
  rw [hConj, hSep]; decide

/--
@provenance st_id="III.q62.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "VeterisLegis", "Gratia", "Fides", "PerAccidens"]
@english_summary "The sacraments of the Old Law did not cause sanctifying grace by their own instrumental power or per se; justification came through faith in Christ's future Passion."
-/
theorem thm_III_q62_a6 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    ¬ M.sacramentaVeterisCausantGratiam ∧
    ¬ M.sacramentaVeterisHabentVirtutem ∧
    M.veterisIustificatioExFide ∧
    M.veterisCausalitasModus = CausalitasModus.perAccidens ∧
    M.veterisCausalitasModus ≠ CausalitasModus.perSe ∧
    M.ip.ip_0604_instrumental_causality_and_transient_power ∧
    ¬ M.obiectioHold id_III_q62_a6 1 ∧
    ¬ M.obiectioHold id_III_q62_a6 2 ∧
    ¬ M.obiectioHold id_III_q62_a6 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hC6, _⟩
  rcases hC6 with ⟨hNoCaus, hNoVirt, hFid, hMod, _, _, hN1, hN2, hN3⟩
  refine ⟨hNoCaus, hNoVirt, hFid, hMod, ?_, hIP.2.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩
  rw [hMod]; decide

/--
@provenance st_id="III.q63.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Sacramentum", "CultusDivinus", "SecundumQuid"]
@english_summary "Certain sacraments of the New Law imprint a spiritual character on the soul deputing the faithful to divine worship, distinct from sanctifying grace (RES_2->OBJ_2 distinguished)."
-/
theorem thm_III_q63_a1 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.sacramentaImprimuntCharacterem ∧
    M.deputatioAdCultumDivinum ∧
    (¬ M.characterQualificatus.simpliciter
        SubiectumQualificationisSacramentalis.characterSacramentalis ∧
      M.characterQualificatus.secundumQuid
        RespectusSacramentalis.deputatioAdCultumDivinum
        SubiectumQualificationisSacramentalis.characterSacramentalis) ∧
    M.ip.ip_0605_character_faculty_and_indelibility ∧
    ¬ M.obiectioHold id_III_q63_a1 1 ∧
    ¬ M.obiectioHold id_III_q63_a1 2 ∧
    ¬ M.obiectioHold id_III_q63_a1 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD1, _, _, _, hD5, _⟩
  rcases hD1 with ⟨hImp, hDep, hNonSimp, hSec, _, _, hN1, hN2, hN3⟩
  rcases hD5 with ⟨_, _, _, _, hVia, hBeat, hDamn, _⟩
  have hBridge0605 := bridge_ip_0605_character_faculty_and_indelibility M.ip
    M.characterQualificatus
    SubiectumQualificationisSacramentalis.characterSacramentalis
    RespectusSacramentalis.deputatioAdCultumDivinum
    M.permanetCharacter
    hIP.2.2.2.2 (fun _ => ⟨hNonSimp, hSec, hVia, hBeat, hDamn⟩)
  exact ⟨hImp, hDep, hBridge0605.1, hIP.2.2.2.2,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.2.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q63.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "PotentiaActiva", "PotentiaPassiva", "CultusDivinus", "Habitus"]
@english_summary "The sacramental character is an instrumental spiritual power ordered to divine worship—distinct from habit, passion, and corporeal figure—with all four objections refuted."
-/
theorem thm_III_q63_a2 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.genusCharacteris = GenusCharacteris.potentiaSpiritualisInstrumentalis ∧
    M.genusCharacteris ≠ GenusCharacteris.habitus ∧
    M.genusCharacteris ≠ GenusCharacteris.passio ∧
    M.genusCharacteris ≠ GenusCharacteris.figuraCorporea ∧
    M.ip.ip_0605_character_faculty_and_indelibility ∧
    ¬ M.obiectioHold id_III_q63_a2 1 ∧
    ¬ M.obiectioHold id_III_q63_a2 2 ∧
    ¬ M.obiectioHold id_III_q63_a2 3 ∧
    ¬ M.obiectioHold id_III_q63_a2 4 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD2, _⟩
  rcases hD2 with ⟨hGen, _, _, hN1, hN2, hN3, hN4⟩
  refine ⟨hGen, ?_, ?_, ?_, hIP.2.2.2.2,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2, (hDisp.1 _ 4 4 hN4).2⟩
  · rw [hGen]; decide
  · rw [hGen]; decide
  · rw [hGen]; decide

/--
@provenance st_id="III.q63.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Participatio", "SacerdotiumChristi", "SecundumQuid"]
@english_summary "The sacramental character is properly the character of Christ, configuring the faithful to His priesthood by participation rather than fullness of headship (RES_2->OBJ_2 distinguished)."
-/
theorem thm_III_q63_a3 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.estCharacterChristi ∧
    M.participatSacerdotiumChristi ∧
    (¬ M.sacerdotiumQualificatum.simpliciter
        SubiectumQualificationisSacramentalis.sacerdotiumChristiParticipatum ∧
      M.sacerdotiumQualificatum.secundumQuid
        RespectusSacramentalis.participatioSacerdotiiChristi
        SubiectumQualificationisSacramentalis.sacerdotiumChristiParticipatum) ∧
    M.ip.ip_0605_character_faculty_and_indelibility ∧
    ¬ M.obiectioHold id_III_q63_a3 1 ∧
    ¬ M.obiectioHold id_III_q63_a3 2 ∧
    ¬ M.obiectioHold id_III_q63_a3 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD3, _⟩
  rcases hD3 with ⟨hChr, hPart, hNonSimp, hSec, _, _, hN1, hN2, hN3⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.sacerdotiumQualificatum
    SubiectumQualificationisSacramentalis.sacerdotiumChristiParticipatum
    RespectusSacramentalis.participatioSacerdotiiChristi
    hNonSimp hSec
  exact ⟨hChr, hPart, hDist, hIP.2.2.2.2,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.2.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q63.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Intellectus", "Potentia", "Subiectum", "Essentia"]
@english_summary "The sacramental character is subjected in the intellective power of the soul, distinct from the soul's essence (the subject of sanctifying grace), sensitive powers, and body."
-/
theorem thm_III_q63_a4 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.subiectumCharacteris = SubiectumCharacteris.potentiaIntellectiva ∧
    M.subiectumGratiaeSanctificantis = SubiectumCharacteris.essentiaAnimae ∧
    M.subiectumCharacteris ≠ M.subiectumGratiaeSanctificantis ∧
    M.subiectumCharacteris ≠ SubiectumCharacteris.potentiaSensitiva ∧
    M.subiectumCharacteris ≠ SubiectumCharacteris.corpus ∧
    M.ip.ip_0605_character_faculty_and_indelibility ∧
    ¬ M.obiectioHold id_III_q63_a4 1 ∧
    ¬ M.obiectioHold id_III_q63_a4 2 ∧
    ¬ M.obiectioHold id_III_q63_a4 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD4, _⟩
  rcases hD4 with ⟨hChar, hGrat, _, _, hN1, hN2, hN3⟩
  refine ⟨hChar, hGrat, ?_, ?_, ?_, hIP.2.2.2.2,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩
  · rw [hChar, hGrat]; decide
  · rw [hChar]; decide
  · rw [hChar]; decide

/--
@provenance st_id="III.q63.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Indelebilis", "SacerdotiumChristi", "Peccatum", "StatusViae"]
@english_summary "Because it shares in Christ's eternal priesthood, the sacramental character inheres indelibly—erased neither by sin nor by death—and remains in this life, beatitude, and damnation."
-/
theorem thm_III_q63_a5 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.sacerdotiumChristiAeternum ∧
    M.characterEstIndelebilis ∧
    ¬ M.characterAmissibilisPerPeccatum ∧
    ¬ M.characterDeleturPerMortem ∧
    M.permanetCharacter StatusViae.inVia ∧
    M.permanetCharacter StatusViae.comprehensorBeatus ∧
    M.permanetCharacter StatusViae.damnatus ∧
    M.ip.ip_0605_character_faculty_and_indelibility ∧
    ¬ M.obiectioHold id_III_q63_a5 1 ∧
    ¬ M.obiectioHold id_III_q63_a5 2 ∧
    ¬ M.obiectioHold id_III_q63_a5 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD5, _⟩
  rcases hD5 with ⟨hAet, hInd, hNoPec, hNoMort, hVia, hBeat, hDamn, _, _, hN1, hN2, hN3⟩
  exact ⟨hAet, hInd, hNoPec, hNoMort, hVia, hBeat, hDamn, hIP.2.2.2.2,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q63.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Baptismus", "Confirmatio", "Ordo", "Sacramentum"]
@english_summary "Not every sacrament of the New Law imprints a character: exactly Baptism, Confirmation, and Orders imprint a character, while Eucharist, Penance, Extreme Unction, and Matrimony do not."
-/
theorem thm_III_q63_a6 (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.imprimitCharacteremSpeciei SpeciesSacramentiNovaeLegis.baptismus ∧
    M.imprimitCharacteremSpeciei SpeciesSacramentiNovaeLegis.confirmatio ∧
    M.imprimitCharacteremSpeciei SpeciesSacramentiNovaeLegis.ordo ∧
    ¬ M.imprimitCharacteremSpeciei SpeciesSacramentiNovaeLegis.eucharistia ∧
    ¬ M.imprimitCharacteremSpeciei SpeciesSacramentiNovaeLegis.paenitentia ∧
    ¬ M.imprimitCharacteremSpeciei SpeciesSacramentiNovaeLegis.extremaUnctio ∧
    ¬ M.imprimitCharacteremSpeciei SpeciesSacramentiNovaeLegis.matrimonium ∧
    M.ip.ip_0605_character_faculty_and_indelibility ∧
    ¬ M.obiectioHold id_III_q63_a6 1 ∧
    ¬ M.obiectioHold id_III_q63_a6 2 ∧
    ¬ M.obiectioHold id_III_q63_a6 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD6⟩
  rcases hD6 with ⟨hIff, _, _, hN1, hN2, hN3⟩
  refine ⟨(hIff _).mpr (Or.inl rfl),
          (hIff _).mpr (Or.inr (Or.inl rfl)),
          (hIff _).mpr (Or.inr (Or.inr rfl)),
          ?_, ?_, ?_, ?_,
          hIP.2.2.2.2,
          (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩
  · intro h; rcases (hIff _).mp h with h1 | h1 | h1 <;> cases h1
  · intro h; rcases (hIff _).mp h with h1 | h1 | h1 <;> cases h1
  · intro h; rcases (hIff _).mp h with h1 | h1 | h1 <;> cases h1
  · intro h; rcases (hIff _).mp h with h1 | h1 | h1 <;> cases h1

/--
@provenance st_id="III.q60.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Forma", "Materia", "PerSe", "CharacterSacramentalis", "StatusViae"]
@english_summary "Cluster deductive bridge synthesis directly wiring IP-0602 (sacramental hylomorphism and divine institution) and IP-0605 (character faculty deputation and indelible permanence across StatusViae) to FormalSumma.Kernel invariants."
-/
theorem thm_III_q60_q63_ip_bridges
    (M : III_Q60_Q63_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0602_sacramental_hylomorphism_and_institution ∧
    M.ip.ip_0605_character_faculty_and_indelibility ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.episcopus := by
  rcases hB with ⟨_, hIP, _, _, _, _, hA5, _, hA7, _, _, _, _, _, _, _, _, _, _, _, hD1, _, _, _, hD5, _⟩
  rcases hA5 with ⟨_, hDivMat, hNoArb, _⟩
  rcases hA7 with ⟨_, hVerbaDet, hDivForm, _⟩
  rcases hD1 with ⟨_, _, hNonSimp, hSec, _⟩
  rcases hD5 with ⟨_, _, _, _, hVia, hBeat, hDamn, _⟩
  have hB0602 := bridge_ip_0602_hylomorphism_and_institution M.ip
    M.exInstitutioneDivinaMateria M.exInstitutioneDivinaForma
    M.verbaDeterminata M.arbitriumHumanumSufficit
    hIP.2.1 (fun _ => ⟨hDivMat, hDivForm, hVerbaDet, hNoArb⟩)
  have hB0605 := bridge_ip_0605_character_faculty_and_indelibility M.ip
    M.characterQualificatus
    SubiectumQualificationisSacramentalis.characterSacramentalis
    RespectusSacramentalis.deputatioAdCultumDivinum
    M.permanetCharacter
    hIP.2.2.2.2 (fun _ => ⟨hNonSimp, hSec, hVia, hBeat, hDamn⟩)
  exact ⟨hIP.2.1, hIP.2.2.2.2, hB0602.2.2.2.2, hB0605.2.2.2.2.1, hB0605.2.2.2.2.2⟩

end FormalSumma.Adjudicated.III_Q60_Q63_DeSacramentisInGenere
