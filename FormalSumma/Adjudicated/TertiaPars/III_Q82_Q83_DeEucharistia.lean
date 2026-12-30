import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.ImplicitPremises.III_Q82_Q83_DeEucharistia

/-!
@cluster "III_Q82_Q83_DeEucharistia"
@part "III"
@articles 16
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q82.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Persona", "Sacramentum", "Intentio", "Esse", "Gratia", "Participatio", "OrdoSacramentalis", "CausaPrincipalis", "CausaInstrumentalis", "CharacterSacramentalis", "Sacrificium", "PassioChristi", "CorpusChristiVerum", "Conveniens", "Lex", "AnalogiaAttributionis", "ActusHumanus", "ActusHominis", "Simpliciter", "SecundumQuid"]
@english_summary "Adjudicated formalization of Summa Theologiae III, q. 82 (aa. 1-10) and q. 83 (aa. 1-6): the minister of the Eucharist (priestly consecration and co-consecration, dispensing, priest's obligatory communion, validity of sinful/heretical/schismatic/excommunicate/degraded ministers via indelible character, lawful reception by the faithful, prohibition of total abstention) and the liturgical rite of the Eucharist (sacramental sacrifice, fitting hours, non-bijective III.q83.a3 necessity concessions, non-bijective III.q83.a4 multi-target RES_8 over the canon words, symbolic actions, and Church statutes meeting defects). Explicitly integrates ImplicitPremisesIII_Q82_Q83_DeEucharistia (IP-0821..IP-0825) with zero hidden axioms."
-/

namespace FormalSumma.Adjudicated.III_Q82_Q83_DeEucharistia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q82_Q83_DeEucharistia

/-! ### Support Types & Canonical Article Identifiers -/

/-- Resolution mode linking a `Respondeo` / `Ad n` reply to one or more `Videtur quod` objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  deriving DecidableEq, Repr

/-- Qualified (`secundum quid`) respects used in Scholastic `distinguo` and `concedo`
operations across `ST III, qq. 82-83`. -/
inductive RespectusMinistriEtRitus where
  | quoadSacramentumExOpereOperato
  | quoadDevotionemEtOrationemPrivatam
  | quoadCommunicantesCumSententiaEcclesiae
  | quoadAbstinentiamProTemporisDevotione
  | quoadCasumNecessitatis
  | quoadSignificationemPassionis
  | quoadCircumstantiasRitus
  | quoadDefectumPerAccidens
  deriving DecidableEq, Repr

/-- Canonical liturgical phases of the Mass ordered for salvation (`III.q83.a4`). -/
inductive ParsMissae where
  | praeparatioLaudisEtConfessionis
  | instructioFidelium
  | oblatioSacrificii
  | consecratioCanonis
  | communioSacramentalis
  | gratiarumActio
  deriving DecidableEq, Repr

/-- Mode of remedying defects occurring in the celebration of the Eucharist (`III.q83.a6`). -/
inductive RemediumDefectus where
  | praecautioAnteEventum
  | remediumPostEventum
  | poenitentiaCulpabilis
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

/-- Canonical register tag shared across all 16 articles of the cluster. -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Canonical `ArticulusId` constants for `ST III, qq. 82 and 83`. -/
abbrev id_III_q82_a1  : ArticulusId := ⟨"III.q82.a1"⟩
abbrev id_III_q82_a2  : ArticulusId := ⟨"III.q82.a2"⟩
abbrev id_III_q82_a3  : ArticulusId := ⟨"III.q82.a3"⟩
abbrev id_III_q82_a4  : ArticulusId := ⟨"III.q82.a4"⟩
abbrev id_III_q82_a5  : ArticulusId := ⟨"III.q82.a5"⟩
abbrev id_III_q82_a6  : ArticulusId := ⟨"III.q82.a6"⟩
abbrev id_III_q82_a7  : ArticulusId := ⟨"III.q82.a7"⟩
abbrev id_III_q82_a8  : ArticulusId := ⟨"III.q82.a8"⟩
abbrev id_III_q82_a9  : ArticulusId := ⟨"III.q82.a9"⟩
abbrev id_III_q82_a10 : ArticulusId := ⟨"III.q82.a10"⟩
abbrev id_III_q83_a1  : ArticulusId := ⟨"III.q83.a1"⟩
abbrev id_III_q83_a2  : ArticulusId := ⟨"III.q83.a2"⟩
abbrev id_III_q83_a3  : ArticulusId := ⟨"III.q83.a3"⟩
abbrev id_III_q83_a4  : ArticulusId := ⟨"III.q83.a4"⟩
abbrev id_III_q83_a5  : ArticulusId := ⟨"III.q83.a5"⟩
abbrev id_III_q83_a6  : ArticulusId := ⟨"III.q83.a6"⟩

/-! ### Canonical Carrier State (`III_Q82_Q83_DeEucharistiaState`) -/

/-- Canonical Adjudicated carrier state for cluster `III_Q82_Q83_DeEucharistia`.

All cluster-specific doctrinal laws and dialectical soundness constraints are placed
explicitly in `RespondeoBody` (NOT baked into structure invariants), so that a separate
Verifier can both instantiate `III_Q82_Q83_DeEucharistiaState` directly over `Ω₀` AND flip
individual fields via `{ M₀ with ... }` for counterfeit-satisfiable mutants. -/
structure III_Q82_Q83_DeEucharistiaState where
  -- Explicit implicit-premise bundle (`IP-0821`..`IP-0825`)
  ip          : ImplicitPremisesIII_Q82_Q83_DeEucharistia
  -- Kernel modal, legal, and sacramental anchors
  U           : Type
  ordoModalis : OrdoModalis
  statusEuch  : StatusConsecrationis U
  statutaEccl : Lex U
  distSacrSacrificium : DistinctioReEtRatione Ratio
  -- Designated ministerial, sacramental, and liturgical entities
  christusPrincipalis  : U
  sacerdosBonus        : U
  sacerdosMalus        : U
  sacerdosHaereticus   : U
  sacerdosExcommunicatus : U
  sacerdosDegradatus   : U
  diaconusMinister     : U
  laicusFidelis        : U
  hostiaUna            : U
  ecclesiaLocus        : U
  vasSacrum            : U
  domusPrivata         : U
  defectusCasualis     : U
  -- Concept-locked Lexicon & Kernel sacramental witnesses
  personaChristi       : Suppositum U
  sacramentumEuch      : U
  triplexEucharistiae  : TriplexSacramentum U U U
  intentioConsecrandi  : Ratio
  esseSacramenti       : Esse U
  essentiaSacramenti   : Essentia U
  ratioSacrificii      : Ratio
  -- Qualified predicates for Scholastic `distinguo` and `concedo secundum quid`
  predValorMissae      : QualifiedPred U RespectusMinistriEtRitus
  predCommunioAbIndignis : QualifiedPred U RespectusMinistriEtRitus
  predAbstinentia      : QualifiedPred U RespectusMinistriEtRitus
  predLocusEtVasa      : QualifiedPred U RespectusMinistriEtRitus
  predVerbaCanonis     : QualifiedPred U RespectusMinistriEtRitus
  predActionesRitus    : QualifiedPred U RespectusMinistriEtRitus
  predDefectusRitus    : QualifiedPred U RespectusMinistriEtRitus
  -- Core doctrinal predicates: Q82 (Minister of the Eucharist)
  habetCharacteremSacerdotalem : U → Prop
  characterEstIndelebilis      : U → Prop
  potestConsecrareEucharistiam : U → Prop
  agitInPersonaChristi         : U → Prop
  habetOrdoSacramentalis       : U → OrdoSacramentalis → Prop
  coConsecrantSimulUnaHostia   : U → U → U → Prop
  intentioDirectaInIdemInstans : U → U → Prop
  effectusSacramentalisDuplicatur : Prop
  potestDispensareOrdinario    : U → Prop
  habetManusConsecratas        : U → Prop
  teneturConsecransSumere      : U → Prop
  eucharistiaEstSacrificium    : Prop
  dispenserPriorParticipat     : U → Prop
  exercitiumEstLicitum         : U → Prop
  valorSacramentiAequalis      : U → U → Prop
  meritumPersonaleMinuitur     : U → Prop
  oratioInPersonaEcclesiae     : U → Prop
  debetVitariCommunioExSententia : U → Prop
  licitumRecipereAnteSententiam : U → Prop
  licitumOmninoAbstinere       : U → Prop
  -- Core doctrinal predicates: Q83 (Rite of the Eucharist)
  christusImmolaturSacramentaliter : Prop
  christusIterumCrucifigitur   : Prop
  imagoRepraesentativaPassionis : Prop
  confertParticipationemPassionis : Prop
  tempusCelebrationisConveniens : Prop
  celebratioQuotidianaConveniens : Prop
  horaePassionisCommemorantur  : Prop
  necessariumTemporeAbsoluto   : Prop
  celebratioInEcclesiaEtVasisSacris : Prop
  licitumInDomoNecessitate     : Prop
  verbaCanonisConveniunt       : ParsMissae → Prop
  actionesRitusConveniunt      : Prop
  significatioDuplexVerbisEtFactis : Prop
  statutaEcclesiaeSufficiuntAdDefectus : Prop
  remediumDefectusAdhibetur    : RemediumDefectus → Prop
  -- Many-to-many *Disputatio* predicates
  obiectioHold               : ArticulusId → Nat → Prop
  sedContraHold              : ArticulusId → Nat → Prop
  respondeoHold              : ArticulusId → Prop
  responsioHold              : ArticulusId → Nat → Prop
  estArticulusNonBijectivus  : ArticulusId → Prop
  nexusResolvit              : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness clause linking `nexusResolvit` edges to refuted, distinguished,
and conceded-secundum-quid objections across all 16 articles. -/
def DisputatioSound (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.concededSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic, Aristotelian, and Patristic bridge premises
`IP-0821..IP-0825`. -/
def ImplicitPremisesActive (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.ip.ip_0821_ministerial_representation_and_co_consecration ∧
  M.ip.ip_0822_sacrificial_participation_and_priestly_communion ∧
  M.ip.ip_0823_indelible_character_and_valid_unworthy_ministry ∧
  M.ip.ip_0824_sacramental_image_denomination_and_passion_commemoration ∧
  M.ip.ip_0825_twofold_liturgical_signification_and_defect_remediation

/-- `III.q82.a1`: Consecration belongs properly to a priest acting *in persona Christi*. -/
def Body_III_q82_a1 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.habetOrdoSacramentalis M.sacerdosBonus OrdoSacramentalis.presbyter ∧
  M.habetOrdoSacramentalis M.diaconusMinister OrdoSacramentalis.diaconus ∧
  M.potestConsecrareEucharistiam M.sacerdosBonus ∧
  M.agitInPersonaChristi M.sacerdosBonus ∧
  ¬ M.potestConsecrareEucharistiam M.diaconusMinister ∧
  ¬ M.potestConsecrareEucharistiam M.laicusFidelis ∧
  estTranssubstantiatioVera M.statusEuch ∧
  M.respondeoHold id_III_q82_a1 ∧
  M.sedContraHold id_III_q82_a1 1 ∧
  M.nexusResolvit ⟨id_III_q82_a1, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a1, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a1, 3, some 3, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a1, 4, some 4, .refutedPremise⟩

/-- `III.q82.a2`: Several priests can co-consecrate one host with unified `Intentio` without
duplicating the single sacramental effect. -/
def Body_III_q82_a2 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.coConsecrantSimulUnaHostia M.sacerdosBonus M.sacerdosMalus M.hostiaUna ∧
  M.intentioDirectaInIdemInstans M.sacerdosBonus M.sacerdosMalus ∧
  ¬ M.effectusSacramentalisDuplicatur ∧
  M.ordoModalis.possibile
    (M.coConsecrantSimulUnaHostia M.sacerdosBonus M.sacerdosMalus M.hostiaUna) ∧
  M.respondeoHold id_III_q82_a2 ∧
  M.sedContraHold id_III_q82_a2 1 ∧
  M.nexusResolvit ⟨id_III_q82_a2, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a2, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a2, 3, some 3, .refutedPremise⟩

/-- `III.q82.a3`: Ordinary dispensing of Christ's body belongs to the priest alone with
consecrated hands. -/
def Body_III_q82_a3 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.potestDispensareOrdinario M.sacerdosBonus ∧
  M.habetManusConsecratas M.sacerdosBonus ∧
  ¬ M.potestDispensareOrdinario M.diaconusMinister ∧
  ¬ M.potestDispensareOrdinario M.laicusFidelis ∧
  M.respondeoHold id_III_q82_a3 ∧
  M.sedContraHold id_III_q82_a3 1 ∧
  M.nexusResolvit ⟨id_III_q82_a3, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a3, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a3, 3, some 3, .refutedPremise⟩

/-- `III.q82.a4`: The consecrating priest is bound to receive the sacrament in its integrity
before dispensing it. -/
def Body_III_q82_a4 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.teneturConsecransSumere M.sacerdosBonus ∧
  M.eucharistiaEstSacrificium ∧
  M.dispenserPriorParticipat M.sacerdosBonus ∧
  M.distSacrSacrificium.idemRe ⟨"sacrificium_exterius"⟩ ⟨"signum_sacrificii_interioris"⟩ ∧
  M.distSacrSacrificium.differensRatione ⟨"sacramentum"⟩ ⟨"sacrificium"⟩ ∧
  M.respondeoHold id_III_q82_a4 ∧
  M.sedContraHold id_III_q82_a4 1 ∧
  M.nexusResolvit ⟨id_III_q82_a4, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a4, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a4, 3, some 3, .refutedPremise⟩

/-- `III.q82.a5`: A wicked priest validly consecrates as instrumental minister of Christ, though
sinning by illicit exercise. -/
def Body_III_q82_a5 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.potestConsecrareEucharistiam M.sacerdosMalus ∧
  M.agitInPersonaChristi M.sacerdosMalus ∧
  ¬ M.exercitiumEstLicitum M.sacerdosMalus ∧
  M.exercitiumEstLicitum M.sacerdosBonus ∧
  M.respondeoHold id_III_q82_a5 ∧
  M.sedContraHold id_III_q82_a5 1 ∧
  M.nexusResolvit ⟨id_III_q82_a5, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a5, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a5, 3, some 3, .refutedPremise⟩

/-- `III.q82.a6`: The sacrament of the Mass has equal worth in good and sinful priests, while
personal devotion and private prayer differ. -/
def Body_III_q82_a6 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.valorSacramentiAequalis M.sacerdosMalus M.sacerdosBonus ∧
  M.meritumPersonaleMinuitur M.sacerdosMalus ∧
  M.oratioInPersonaEcclesiae M.sacerdosMalus ∧
  ¬ M.predValorMissae.simpliciter M.sacerdosMalus ∧
  M.predValorMissae.secundumQuid RespectusMinistriEtRitus.quoadSacramentumExOpereOperato M.sacerdosMalus ∧
  ¬ M.predValorMissae.secundumQuid RespectusMinistriEtRitus.quoadDevotionemEtOrationemPrivatam M.sacerdosMalus ∧
  M.respondeoHold id_III_q82_a6 ∧
  M.sedContraHold id_III_q82_a6 1 ∧
  M.nexusResolvit ⟨id_III_q82_a6, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a6, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a6, 3, some 3, .refutedPremise⟩

/-- `III.q82.a7`: Heretics, schismatics, and excommunicated priests retain valid consecrating
power via the indelible character, though exercising it illicitly. -/
def Body_III_q82_a7 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.habetCharacteremSacerdotalem M.sacerdosHaereticus ∧
  M.habetCharacteremSacerdotalem M.sacerdosExcommunicatus ∧
  M.potestConsecrareEucharistiam M.sacerdosHaereticus ∧
  M.potestConsecrareEucharistiam M.sacerdosExcommunicatus ∧
  ¬ M.exercitiumEstLicitum M.sacerdosHaereticus ∧
  ¬ M.exercitiumEstLicitum M.sacerdosExcommunicatus ∧
  M.respondeoHold id_III_q82_a7 ∧
  M.sedContraHold id_III_q82_a7 1 ∧
  M.nexusResolvit ⟨id_III_q82_a7, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a7, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a7, 3, some 3, .refutedPremise⟩

/-- `III.q82.a8`: A degraded priest validly consecrates because the priestly
`CharacterSacramentalis` is indelible. -/
def Body_III_q82_a8 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.habetCharacteremSacerdotalem M.sacerdosDegradatus ∧
  M.characterEstIndelebilis M.sacerdosDegradatus ∧
  M.potestConsecrareEucharistiam M.sacerdosDegradatus ∧
  ¬ M.exercitiumEstLicitum M.sacerdosDegradatus ∧
  M.respondeoHold id_III_q82_a8 ∧
  M.sedContraHold id_III_q82_a8 1 ∧
  M.nexusResolvit ⟨id_III_q82_a8, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a8, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a8, 3, some 3, .refutedPremise⟩

/-- `III.q82.a9`: The faithful must avoid communion with heretical or publicly debarred priests,
but may receive from uncondemned sinful priests (`OBJ_3` distinguished *secundum quid*). -/
def Body_III_q82_a9 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.debetVitariCommunioExSententia M.sacerdosHaereticus ∧
  M.debetVitariCommunioExSententia M.sacerdosExcommunicatus ∧
  M.licitumRecipereAnteSententiam M.sacerdosMalus ∧
  ¬ M.predCommunioAbIndignis.simpliciter M.sacerdosMalus ∧
  M.predCommunioAbIndignis.secundumQuid RespectusMinistriEtRitus.quoadCommunicantesCumSententiaEcclesiae M.sacerdosMalus ∧
  M.respondeoHold id_III_q82_a9 ∧
  M.sedContraHold id_III_q82_a9 1 ∧
  M.nexusResolvit ⟨id_III_q82_a9, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a9, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a9, 3, some 3, .distinguishedSecundumQuid⟩

/-- `III.q82.a10`: A priest may not refrain altogether from consecrating, though temporary
abstention for reverence or devotion is distinguished (`OBJ_2` distinguished *secundum quid*). -/
def Body_III_q82_a10 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  ¬ M.licitumOmninoAbstinere M.sacerdosBonus ∧
  ¬ M.predAbstinentia.simpliciter M.sacerdosBonus ∧
  M.predAbstinentia.secundumQuid RespectusMinistriEtRitus.quoadAbstinentiamProTemporisDevotione M.sacerdosBonus ∧
  M.respondeoHold id_III_q82_a10 ∧
  M.sedContraHold id_III_q82_a10 1 ∧
  M.nexusResolvit ⟨id_III_q82_a10, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a10, 2, some 2, .distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q82_a10, 3, some 3, .refutedPremise⟩

/-- `III.q83.a1`: Christ is truly sacrificed in this sacrament as representative image of His
Passion and conferral of its fruits (`Participatio`), without being crucified anew. -/
def Body_III_q83_a1 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.christusImmolaturSacramentaliter ∧
  ¬ M.christusIterumCrucifigitur ∧
  M.imagoRepraesentativaPassionis ∧
  M.confertParticipationemPassionis ∧
  M.respondeoHold id_III_q83_a1 ∧
  M.sedContraHold id_III_q83_a1 1 ∧
  M.nexusResolvit ⟨id_III_q83_a1, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a1, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a1, 3, some 3, .refutedPremise⟩

/-- `III.q83.a2`: Liturgical time (daily celebration and solemn hours from third to ninth) is
fittingly (`conveniens`) determined to commemorate Christ's Passion, without absolute necessity. -/
def Body_III_q83_a2 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.ordoModalis.conveniens M.tempusCelebrationisConveniens ∧
  M.tempusCelebrationisConveniens ∧
  M.celebratioQuotidianaConveniens ∧
  M.horaePassionisCommemorantur ∧
  ¬ M.ordoModalis.necessariumAbsolute M.necessariumTemporeAbsoluto ∧
  M.respondeoHold id_III_q83_a2 ∧
  M.sedContraHold id_III_q83_a2 1 ∧
  M.nexusResolvit ⟨id_III_q83_a2, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a2, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a2, 3, some 3, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a2, 4, some 4, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a2, 5, some 5, .refutedPremise⟩

/-- `III.q83.a3` [NON-BIJ]: Ordinarily celebrated in a consecrated church and with sacred
vessels, while `OBJ_1` and `OBJ_2` are conceded *secundum quid* for cases of necessity. -/
def Body_III_q83_a3 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.estArticulusNonBijectivus id_III_q83_a3 ∧
  M.celebratioInEcclesiaEtVasisSacris ∧
  M.licitumInDomoNecessitate ∧
  ¬ M.predLocusEtVasa.simpliciter M.domusPrivata ∧
  M.predLocusEtVasa.secundumQuid RespectusMinistriEtRitus.quoadCasumNecessitatis M.domusPrivata ∧
  M.respondeoHold id_III_q83_a3 ∧
  M.sedContraHold id_III_q83_a3 1 ∧
  M.nexusResolvit ⟨id_III_q83_a3, 1, some 1, .concededSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a3, 2, some 2, .concededSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a3, 3, some 3, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a3, 4, some 4, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a3, 5, some 5, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a3, 6, some 6, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a3, 7, some 7, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a3, 8, some 8, .refutedPremise⟩

/-- `III.q83.a4` [NON-BIJ]: The words of the Mass are fittingly framed across all six liturgical
parts, with `RES_4 -> OBJ_4` distinguished *secundum quid* and `RES_8` resolving all nine
objections (`OBJ_1..OBJ_9`) in a many-to-many *Disputatio* fan-out. -/
def Body_III_q83_a4 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.estArticulusNonBijectivus id_III_q83_a4 ∧
  (∀ p : ParsMissae, M.verbaCanonisConveniunt p) ∧
  ¬ M.predVerbaCanonis.simpliciter M.sacramentumEuch ∧
  M.predVerbaCanonis.secundumQuid RespectusMinistriEtRitus.quoadSignificationemPassionis M.sacramentumEuch ∧
  M.respondeoHold id_III_q83_a4 ∧
  M.sedContraHold id_III_q83_a4 1 ∧
  M.nexusResolvit ⟨id_III_q83_a4, 1, some 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a4, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a4, 3, some 3, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a4, 4, some 4, .distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a4, 5, some 5, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a4, 6, some 6, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a4, 7, some 7, .refutedPremise⟩ ∧
  (∀ i : Nat, 1 ≤ i → i ≤ 9 → M.nexusResolvit ⟨id_III_q83_a4, i, some 8, .refutedPremise⟩) ∧
  M.nexusResolvit ⟨id_III_q83_a4, 9, some 9, .refutedPremise⟩

/-- `III.q83.a5`: The liturgical actions performed in the celebration are becoming under twofold
sacramental signification (words and actions), with `OBJ_1` and `OBJ_9` distinguished. -/
def Body_III_q83_a5 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  M.actionesRitusConveniunt ∧
  M.significatioDuplexVerbisEtFactis ∧
  ¬ M.predActionesRitus.simpliciter M.sacramentumEuch ∧
  M.predActionesRitus.secundumQuid RespectusMinistriEtRitus.quoadCircumstantiasRitus M.sacramentumEuch ∧
  M.respondeoHold id_III_q83_a5 ∧
  M.sedContraHold id_III_q83_a5 1 ∧
  M.nexusResolvit ⟨id_III_q83_a5, 1, some 1, .distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a5, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a5, 3, some 3, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a5, 4, some 4, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a5, 5, some 5, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a5, 6, some 6, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a5, 7, some 7, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a5, 8, some 8, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a5, 9, some 9, .distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a5, 10, some 10, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a5, 11, some 11, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a5, 12, some 12, .refutedPremise⟩

/-- `III.q83.a6`: Defects occurring during celebration are sufficiently met by Church statutes
(`estLexVera`) via prevention, remedy, and repentance, distinguishing accidental from culpable. -/
def Body_III_q83_a6 (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  estLexVera M.statutaEccl ∧
  M.statutaEcclesiaeSufficiuntAdDefectus ∧
  M.remediumDefectusAdhibetur RemediumDefectus.praecautioAnteEventum ∧
  M.remediumDefectusAdhibetur RemediumDefectus.remediumPostEventum ∧
  M.remediumDefectusAdhibetur RemediumDefectus.poenitentiaCulpabilis ∧
  ¬ M.predDefectusRitus.simpliciter M.defectusCasualis ∧
  M.predDefectusRitus.secundumQuid RespectusMinistriEtRitus.quoadDefectumPerAccidens M.defectusCasualis ∧
  M.respondeoHold id_III_q83_a6 ∧
  M.sedContraHold id_III_q83_a6 1 ∧
  M.nexusResolvit ⟨id_III_q83_a6, 1, some 1, .distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a6, 2, some 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a6, 3, some 3, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a6, 4, some 4, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a6, 5, some 5, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a6, 6, some 6, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q83_a6, 7, some 7, .refutedPremise⟩

/-- Master restrictive conjunction encoding the authentic *Respondeo* doctrine of all 16 articles
in `III_Q82_Q83_DeEucharistia`, explicitly gated on `ImplicitPremisesActive` (`IP-0821..IP-0825`)
and `DisputatioSound` (including non-bijective `III.q83.a3` and `III.q83.a4`). -/
def RespondeoBody (M : III_Q82_Q83_DeEucharistiaState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_III_q82_a1 M ∧
  Body_III_q82_a2 M ∧
  Body_III_q82_a3 M ∧
  Body_III_q82_a4 M ∧
  Body_III_q82_a5 M ∧
  Body_III_q82_a6 M ∧
  Body_III_q82_a7 M ∧
  Body_III_q82_a8 M ∧
  Body_III_q82_a9 M ∧
  Body_III_q82_a10 M ∧
  Body_III_q83_a1 M ∧
  Body_III_q83_a2 M ∧
  Body_III_q83_a3 M ∧
  Body_III_q83_a4 M ∧
  Body_III_q83_a5 M ∧
  Body_III_q83_a6 M

/-! ### Sixteen Proved Article Theorems (`ST III, qq. 82 and 83`) -/

/--
@provenance st_id="III.q82.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Persona", "Sacramentum", "OrdoSacramentalis", "CausaInstrumentalis", "CausaPrincipalis", "CorpusChristiVerum"]
@english_summary "Whether the consecration of this sacrament belongs to a priest alone. Proves under IP-0821 that priests alone consecrate in persona Christi via true transubstantiation, excluding deacons and laypeople, with all four objections refuted."
-/
theorem thm_III_q82_a1 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0821_ministerial_representation_and_co_consecration ∧
    M.habetOrdoSacramentalis M.sacerdosBonus OrdoSacramentalis.presbyter ∧
    M.potestConsecrareEucharistiam M.sacerdosBonus ∧
    M.agitInPersonaChristi M.sacerdosBonus ∧
    ¬ M.potestConsecrareEucharistiam M.diaconusMinister ∧
    ¬ M.potestConsecrareEucharistiam M.laicusFidelis ∧
    estTranssubstantiatioVera M.statusEuch ∧
    M.sedContraHold id_III_q82_a1 1 ∧
    ¬ M.obiectioHold id_III_q82_a1 1 ∧
    ¬ M.obiectioHold id_III_q82_a1 2 ∧
    ¬ M.obiectioHold id_III_q82_a1 3 ∧
    ¬ M.obiectioHold id_III_q82_a1 4 := by
  rcases hB with ⟨⟨hIP1, _⟩, ⟨hRef, _⟩, h1, _⟩
  rcases h1 with ⟨hOrdP, _, hCons, hPers, hNoD, hNoL, hTr, _, hSC, e1, e2, e3, e4⟩
  exact ⟨hIP1, hOrdP, hCons, hPers, hNoD, hNoL, hTr, hSC,
    (hRef id_III_q82_a1 1 1 e1).2, (hRef id_III_q82_a1 2 2 e2).2,
    (hRef id_III_q82_a1 3 3 e3).2, (hRef id_III_q82_a1 4 4 e4).2⟩

/--
@provenance st_id="III.q82.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Intentio", "Persona", "Sacramentum", "OrdoSacramentalis", "Possibile"]
@english_summary "Whether several priests can consecrate one and the same host. Proves under IP-0821 that multiple priests can co-consecrate simultaneously by directing their unified intention to the same instant without duplicating the sacramental effect, refuting all three objections."
-/
theorem thm_III_q82_a2 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0821_ministerial_representation_and_co_consecration ∧
    M.coConsecrantSimulUnaHostia M.sacerdosBonus M.sacerdosMalus M.hostiaUna ∧
    M.intentioDirectaInIdemInstans M.sacerdosBonus M.sacerdosMalus ∧
    ¬ M.effectusSacramentalisDuplicatur ∧
    M.ordoModalis.possibile
      (M.coConsecrantSimulUnaHostia M.sacerdosBonus M.sacerdosMalus M.hostiaUna) ∧
    M.sedContraHold id_III_q82_a2 1 ∧
    ¬ M.obiectioHold id_III_q82_a2 1 ∧
    ¬ M.obiectioHold id_III_q82_a2 2 ∧
    ¬ M.obiectioHold id_III_q82_a2 3 := by
  rcases hB with ⟨⟨hIP1, _⟩, ⟨hRef, _⟩, _, h2, _⟩
  rcases h2 with ⟨hCo, hInt, hNoDup, hPoss, _, hSC, e1, e2, e3⟩
  exact ⟨hIP1, hCo, hInt, hNoDup, hPoss, hSC,
    (hRef id_III_q82_a2 1 1 e1).2, (hRef id_III_q82_a2 2 2 e2).2,
    (hRef id_III_q82_a2 3 3 e3).2⟩

/--
@provenance st_id="III.q82.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Persona", "Sacramentum", "OrdoSacramentalis", "CorpusChristiVerum"]
@english_summary "Whether dispensing of this sacrament belongs to a priest alone. Proves under IP-0821 that ordinary dispensing belongs to the priest with consecrated hands, excluding deacons and laypeople from ordinary ministry, refuting all three objections."
-/
theorem thm_III_q82_a3 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0821_ministerial_representation_and_co_consecration ∧
    M.potestDispensareOrdinario M.sacerdosBonus ∧
    M.habetManusConsecratas M.sacerdosBonus ∧
    ¬ M.potestDispensareOrdinario M.diaconusMinister ∧
    ¬ M.potestDispensareOrdinario M.laicusFidelis ∧
    M.sedContraHold id_III_q82_a3 1 ∧
    ¬ M.obiectioHold id_III_q82_a3 1 ∧
    ¬ M.obiectioHold id_III_q82_a3 2 ∧
    ¬ M.obiectioHold id_III_q82_a3 3 := by
  rcases hB with ⟨⟨hIP1, _⟩, ⟨hRef, _⟩, _, _, h3, _⟩
  rcases h3 with ⟨hDisp, hMan, hNoD, hNoL, _, hSC, e1, e2, e3⟩
  exact ⟨hIP1, hDisp, hMan, hNoD, hNoL, hSC,
    (hRef id_III_q82_a3 1 1 e1).2, (hRef id_III_q82_a3 2 2 e2).2,
    (hRef id_III_q82_a3 3 3 e3).2⟩

/--
@provenance st_id="III.q82.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Sacrificium", "Participatio", "IdemRe", "DifferensRatione"]
@english_summary "Whether the priest who consecrates is bound to receive this sacrament. Proves under IP-0822 that the consecrating priest must receive the Eucharist in its integrity as both sacrifice and sacrament, distinguishing them conceptually, refuting all three objections."
-/
theorem thm_III_q82_a4 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0822_sacrificial_participation_and_priestly_communion ∧
    M.teneturConsecransSumere M.sacerdosBonus ∧
    M.eucharistiaEstSacrificium ∧
    M.dispenserPriorParticipat M.sacerdosBonus ∧
    M.distSacrSacrificium.differensRatione ⟨"sacramentum"⟩ ⟨"sacrificium"⟩ ∧
    M.sedContraHold id_III_q82_a4 1 ∧
    ¬ M.obiectioHold id_III_q82_a4 1 ∧
    ¬ M.obiectioHold id_III_q82_a4 2 ∧
    ¬ M.obiectioHold id_III_q82_a4 3 := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hRef, _⟩, _, _, _, h4, _⟩
  rcases h4 with ⟨hTen, hSac, hPart, _, hDiff, _, hSC, e1, e2, e3⟩
  exact ⟨hIP2, hTen, hSac, hPart, hDiff, hSC,
    (hRef id_III_q82_a4 1 1 e1).2, (hRef id_III_q82_a4 2 2 e2).2,
    (hRef id_III_q82_a4 3 3 e3).2⟩

/--
@provenance st_id="III.q82.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Persona", "CausaInstrumentalis", "CausaPrincipalis", "Sacramentum"]
@english_summary "Whether a wicked priest can consecrate the Eucharist. Proves under IP-0823 that a sinful priest validly consecrates in persona Christi as instrumental minister despite sinning in illicit exercise, refuting all three objections."
-/
theorem thm_III_q82_a5 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0823_indelible_character_and_valid_unworthy_ministry ∧
    M.potestConsecrareEucharistiam M.sacerdosMalus ∧
    M.agitInPersonaChristi M.sacerdosMalus ∧
    ¬ M.exercitiumEstLicitum M.sacerdosMalus ∧
    M.exercitiumEstLicitum M.sacerdosBonus ∧
    M.sedContraHold id_III_q82_a5 1 ∧
    ¬ M.obiectioHold id_III_q82_a5 1 ∧
    ¬ M.obiectioHold id_III_q82_a5 2 ∧
    ¬ M.obiectioHold id_III_q82_a5 3 := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨hRef, _⟩, _, _, _, _, h5, _⟩
  rcases h5 with ⟨hCons, hPers, hIll, hLic, _, hSC, e1, e2, e3⟩
  exact ⟨hIP3, hCons, hPers, hIll, hLic, hSC,
    (hRef id_III_q82_a5 1 1 e1).2, (hRef id_III_q82_a5 2 2 e2).2,
    (hRef id_III_q82_a5 3 3 e3).2⟩

/--
@provenance st_id="III.q82.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Persona", "Simpliciter", "SecundumQuid", "Gratia"]
@english_summary "Whether the mass of a sinful priest is of less worth than the mass of a good priest. Proves under IP-0823 that the sacrament itself has equal worth ex opere operato while personal devotion differs, refuting all three objections."
-/
theorem thm_III_q82_a6 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0823_indelible_character_and_valid_unworthy_ministry ∧
    M.valorSacramentiAequalis M.sacerdosMalus M.sacerdosBonus ∧
    M.meritumPersonaleMinuitur M.sacerdosMalus ∧
    M.oratioInPersonaEcclesiae M.sacerdosMalus ∧
    (¬ M.predValorMissae.simpliciter M.sacerdosMalus ∧
     M.predValorMissae.secundumQuid RespectusMinistriEtRitus.quoadSacramentumExOpereOperato M.sacerdosMalus) ∧
    M.sedContraHold id_III_q82_a6 1 ∧
    ¬ M.obiectioHold id_III_q82_a6 1 ∧
    ¬ M.obiectioHold id_III_q82_a6 2 ∧
    ¬ M.obiectioHold id_III_q82_a6 3 := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨hRef, _⟩, _, _, _, _, _, h6, _⟩
  rcases h6 with ⟨hEq, hMin, hOr, hNoSimp, hSec, _, _, hSC, e1, e2, e3⟩
  exact ⟨hIP3, hEq, hMin, hOr,
    distinguo_simpliciter_secundumQuid M.predValorMissae M.sacerdosMalus
      RespectusMinistriEtRitus.quoadSacramentumExOpereOperato hNoSimp hSec,
    hSC,
    (hRef id_III_q82_a6 1 1 e1).2, (hRef id_III_q82_a6 2 2 e2).2,
    (hRef id_III_q82_a6 3 3 e3).2⟩

/--
@provenance st_id="III.q82.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "OrdoSacramentalis", "Sacramentum", "CausaInstrumentalis"]
@english_summary "Whether heretics, schismatics, and excommunicated persons can consecrate. Proves under IP-0823 that they retain valid consecrating power from their priestly character though exercising it illicitly, refuting all three objections."
-/
theorem thm_III_q82_a7 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0823_indelible_character_and_valid_unworthy_ministry ∧
    M.habetCharacteremSacerdotalem M.sacerdosHaereticus ∧
    M.habetCharacteremSacerdotalem M.sacerdosExcommunicatus ∧
    M.potestConsecrareEucharistiam M.sacerdosHaereticus ∧
    M.potestConsecrareEucharistiam M.sacerdosExcommunicatus ∧
    ¬ M.exercitiumEstLicitum M.sacerdosHaereticus ∧
    ¬ M.exercitiumEstLicitum M.sacerdosExcommunicatus ∧
    M.sedContraHold id_III_q82_a7 1 ∧
    ¬ M.obiectioHold id_III_q82_a7 1 ∧
    ¬ M.obiectioHold id_III_q82_a7 2 ∧
    ¬ M.obiectioHold id_III_q82_a7 3 := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨hRef, _⟩, _, _, _, _, _, _, h7, _⟩
  rcases h7 with ⟨hChH, hChE, hCoH, hCoE, hIlH, hIlE, _, hSC, e1, e2, e3⟩
  exact ⟨hIP3, hChH, hChE, hCoH, hCoE, hIlH, hIlE, hSC,
    (hRef id_III_q82_a7 1 1 e1).2, (hRef id_III_q82_a7 2 2 e2).2,
    (hRef id_III_q82_a7 3 3 e3).2⟩

/--
@provenance st_id="III.q82.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "OrdoSacramentalis", "Sacramentum", "Esse"]
@english_summary "Whether a degraded priest can consecrate this sacrament. Proves under IP-0823 that degradation removes licit execution but leaves the indelible priestly character and valid consecrating power intact, refuting all three objections."
-/
theorem thm_III_q82_a8 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0823_indelible_character_and_valid_unworthy_ministry ∧
    M.habetCharacteremSacerdotalem M.sacerdosDegradatus ∧
    M.characterEstIndelebilis M.sacerdosDegradatus ∧
    M.potestConsecrareEucharistiam M.sacerdosDegradatus ∧
    ¬ M.exercitiumEstLicitum M.sacerdosDegradatus ∧
    M.sedContraHold id_III_q82_a8 1 ∧
    ¬ M.obiectioHold id_III_q82_a8 1 ∧
    ¬ M.obiectioHold id_III_q82_a8 2 ∧
    ¬ M.obiectioHold id_III_q82_a8 3 := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨hRef, _⟩, _, _, _, _, _, _, _, h8, _⟩
  rcases h8 with ⟨hChD, hInd, hCoD, hIlD, _, hSC, e1, e2, e3⟩
  exact ⟨hIP3, hChD, hInd, hCoD, hIlD, hSC,
    (hRef id_III_q82_a8 1 1 e1).2, (hRef id_III_q82_a8 2 2 e2).2,
    (hRef id_III_q82_a8 3 3 e3).2⟩

/--
@provenance st_id="III.q82.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Simpliciter", "SecundumQuid", "Lex", "Participatio"]
@english_summary "Whether it is permissible to receive communion from heretical, excommunicate, or sinful priests. Proves under IP-0823 that communion with publicly condemned ministers must be avoided while uncondemned sinful ministers remain permissible, distinguishing OBJ_3 secundum quid and refuting OBJ_1 and OBJ_2."
-/
theorem thm_III_q82_a9 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0823_indelible_character_and_valid_unworthy_ministry ∧
    M.debetVitariCommunioExSententia M.sacerdosHaereticus ∧
    M.debetVitariCommunioExSententia M.sacerdosExcommunicatus ∧
    M.licitumRecipereAnteSententiam M.sacerdosMalus ∧
    (¬ M.predCommunioAbIndignis.simpliciter M.sacerdosMalus ∧
     M.predCommunioAbIndignis.secundumQuid RespectusMinistriEtRitus.quoadCommunicantesCumSententiaEcclesiae M.sacerdosMalus) ∧
    M.sedContraHold id_III_q82_a9 1 ∧
    ¬ M.obiectioHold id_III_q82_a9 1 ∧
    ¬ M.obiectioHold id_III_q82_a9 2 ∧
    ¬ M.obiectioHold id_III_q82_a9 3 := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨hRef, hDist, _⟩, _, _, _, _, _, _, _, _, h9, _⟩
  rcases h9 with ⟨hVitH, hVitE, hLicM, hNoSimp, hSec, _, hSC, e1, e2, e3⟩
  exact ⟨hIP3, hVitH, hVitE, hLicM,
    distinguo_simpliciter_secundumQuid M.predCommunioAbIndignis M.sacerdosMalus
      RespectusMinistriEtRitus.quoadCommunicantesCumSententiaEcclesiae hNoSimp hSec,
    hSC,
    (hRef id_III_q82_a9 1 1 e1).2, (hRef id_III_q82_a9 2 2 e2).2,
    (hDist id_III_q82_a9 3 3 e3).2⟩

/--
@provenance st_id="III.q82.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Gratia", "Sacramentum", "Simpliciter", "SecundumQuid", "Intentio"]
@english_summary "Whether it is lawful for a priest to refrain entirely from consecrating the Eucharist. Proves under IP-0823 that total abstention is unlawful while temporary abstention for reverence is distinguished secundum quid in RES_2 -> OBJ_2, refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q82_a10 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0823_indelible_character_and_valid_unworthy_ministry ∧
    ¬ M.licitumOmninoAbstinere M.sacerdosBonus ∧
    (¬ M.predAbstinentia.simpliciter M.sacerdosBonus ∧
     M.predAbstinentia.secundumQuid RespectusMinistriEtRitus.quoadAbstinentiamProTemporisDevotione M.sacerdosBonus) ∧
    M.sedContraHold id_III_q82_a10 1 ∧
    ¬ M.obiectioHold id_III_q82_a10 1 ∧
    ¬ M.obiectioHold id_III_q82_a10 2 ∧
    ¬ M.obiectioHold id_III_q82_a10 3 := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨hRef, hDist, _⟩, _, _, _, _, _, _, _, _, _, h10, _⟩
  rcases h10 with ⟨hNoAbs, hNoSimp, hSec, _, hSC, e1, e2, e3⟩
  exact ⟨hIP3, hNoAbs,
    distinguo_simpliciter_secundumQuid M.predAbstinentia M.sacerdosBonus
      RespectusMinistriEtRitus.quoadAbstinentiamProTemporisDevotione hNoSimp hSec,
    hSC,
    (hRef id_III_q82_a10 1 1 e1).2, (hDist id_III_q82_a10 2 2 e2).2,
    (hRef id_III_q82_a10 3 3 e3).2⟩

/--
@provenance st_id="III.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacrificium", "PassioChristi", "Participatio", "AnalogiaAttributionis", "Sacramentum"]
@english_summary "Whether Christ is sacrificed in this sacrament. Proves under IP-0824 that the Eucharist is truly called the sacrifice of Christ both as representative image of His Passion and as conferring participation in its fruits, without crucifying Christ anew, refuting all three objections."
-/
theorem thm_III_q83_a1 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0824_sacramental_image_denomination_and_passion_commemoration ∧
    M.christusImmolaturSacramentaliter ∧
    ¬ M.christusIterumCrucifigitur ∧
    M.imagoRepraesentativaPassionis ∧
    M.confertParticipationemPassionis ∧
    M.sedContraHold id_III_q83_a1 1 ∧
    ¬ M.obiectioHold id_III_q83_a1 1 ∧
    ¬ M.obiectioHold id_III_q83_a1 2 ∧
    ¬ M.obiectioHold id_III_q83_a1 3 := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, ⟨hRef, _⟩, _, _, _, _, _, _, _, _, _, _, h11, _⟩
  rcases h11 with ⟨hImm, hNoCrux, hImg, hPart, _, hSC, e1, e2, e3⟩
  exact ⟨hIP4, hImm, hNoCrux, hImg, hPart, hSC,
    (hRef id_III_q83_a1 1 1 e1).2, (hRef id_III_q83_a1 2 2 e2).2,
    (hRef id_III_q83_a1 3 3 e3).2⟩

/--
@provenance st_id="III.q83.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Conveniens", "NecessariumAbsolute", "PassioChristi", "Sacramentum"]
@english_summary "Whether the time for celebrating this mystery has been properly determined. Proves under IP-0824 that daily celebration and solemn celebration from the third to ninth hour are fittingly determined to commemorate Christ's Passion without collapsing into absolute necessity, refuting all five objections."
-/
theorem thm_III_q83_a2 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0824_sacramental_image_denomination_and_passion_commemoration ∧
    M.ordoModalis.possibile M.tempusCelebrationisConveniens ∧
    M.tempusCelebrationisConveniens ∧
    M.celebratioQuotidianaConveniens ∧
    M.horaePassionisCommemorantur ∧
    ¬ M.ordoModalis.necessariumAbsolute M.necessariumTemporeAbsoluto ∧
    M.sedContraHold id_III_q83_a2 1 ∧
    ¬ M.obiectioHold id_III_q83_a2 1 ∧
    ¬ M.obiectioHold id_III_q83_a2 2 ∧
    ¬ M.obiectioHold id_III_q83_a2 3 ∧
    ¬ M.obiectioHold id_III_q83_a2 4 ∧
    ¬ M.obiectioHold id_III_q83_a2 5 := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, ⟨hRef, _⟩, _, _, _, _, _, _, _, _, _, _, _, h12, _⟩
  rcases h12 with ⟨hConv, hTmp, hQuot, hHor, hNoAbs, _, hSC, e1, e2, e3, e4, e5⟩
  exact ⟨hIP4, M.ordoModalis.conv_impl_poss _ hConv, hTmp, hQuot, hHor, hNoAbs, hSC,
    (hRef id_III_q83_a2 1 1 e1).2, (hRef id_III_q83_a2 2 2 e2).2,
    (hRef id_III_q83_a2 3 3 e3).2, (hRef id_III_q83_a2 4 4 e4).2,
    (hRef id_III_q83_a2 5 5 e5).2⟩

/--
@provenance st_id="III.q83.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Conveniens", "Lex", "Simpliciter", "SecundumQuid"]
@english_summary "Whether this sacrament ought to be celebrated in a house and with sacred vessels. Proves under IP-0825 ordinary celebration in a consecrated church with sacred vessels while explicitly encoding the non-bijective Disputatio (OBJ_1 and OBJ_2 conceded secundum quid for necessity; OBJ_3..8 refuted)."
-/
theorem thm_III_q83_a3 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0825_twofold_liturgical_signification_and_defect_remediation ∧
    M.estArticulusNonBijectivus id_III_q83_a3 ∧
    M.celebratioInEcclesiaEtVasisSacris ∧
    M.licitumInDomoNecessitate ∧
    (¬ M.predLocusEtVasa.simpliciter M.domusPrivata ∧
     M.predLocusEtVasa.secundumQuid RespectusMinistriEtRitus.quoadCasumNecessitatis M.domusPrivata) ∧
    M.nexusResolvit ⟨id_III_q83_a3, 1, some 1, .concededSecundumQuid⟩ ∧
    M.nexusResolvit ⟨id_III_q83_a3, 2, some 2, .concededSecundumQuid⟩ ∧
    M.sedContraHold id_III_q83_a3 1 ∧
    ¬ M.obiectioHold id_III_q83_a3 1 ∧
    ¬ M.obiectioHold id_III_q83_a3 2 ∧
    ¬ M.obiectioHold id_III_q83_a3 3 ∧
    ¬ M.obiectioHold id_III_q83_a3 4 ∧
    ¬ M.obiectioHold id_III_q83_a3 5 ∧
    ¬ M.obiectioHold id_III_q83_a3 6 ∧
    ¬ M.obiectioHold id_III_q83_a3 7 ∧
    ¬ M.obiectioHold id_III_q83_a3 8 := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, ⟨hRef, _, hConc⟩, _, _, _, _, _, _, _, _, _, _, _, _, h13, _⟩
  rcases h13 with ⟨hNB, hEccl, hDom, hNoSimp, hSec, _, hSC, e1, e2, e3, e4, e5, e6, e7, e8⟩
  exact ⟨hIP5, hNB, hEccl, hDom,
    distinguo_simpliciter_secundumQuid M.predLocusEtVasa M.domusPrivata
      RespectusMinistriEtRitus.quoadCasumNecessitatis hNoSimp hSec,
    e1, e2, hSC,
    (hConc id_III_q83_a3 1 1 e1).2, (hConc id_III_q83_a3 2 2 e2).2,
    (hRef id_III_q83_a3 3 3 e3).2, (hRef id_III_q83_a3 4 4 e4).2,
    (hRef id_III_q83_a3 5 5 e5).2, (hRef id_III_q83_a3 6 6 e6).2,
    (hRef id_III_q83_a3 7 7 e7).2, (hRef id_III_q83_a3 8 8 e8).2⟩

/--
@provenance st_id="III.q83.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Conveniens", "PassioChristi", "Simpliciter", "SecundumQuid"]
@english_summary "Whether the words spoken in this sacrament are properly framed. Proves under IP-0825 that all liturgical parts are fittingly ordered around salvation, capturing the non-bijective Disputatio where RES_4 distinguishes OBJ_4 secundum quid and RES_8 resolves OBJ_1 through OBJ_9 in a many-to-many fan-out."
-/
theorem thm_III_q83_a4 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0825_twofold_liturgical_signification_and_defect_remediation ∧
    M.estArticulusNonBijectivus id_III_q83_a4 ∧
    (∀ p : ParsMissae, M.verbaCanonisConveniunt p) ∧
    (¬ M.predVerbaCanonis.simpliciter M.sacramentumEuch ∧
     M.predVerbaCanonis.secundumQuid RespectusMinistriEtRitus.quoadSignificationemPassionis M.sacramentumEuch) ∧
    (∀ i : Nat, 1 ≤ i → i ≤ 9 → M.nexusResolvit ⟨id_III_q83_a4, i, some 8, .refutedPremise⟩) ∧
    M.responsioHold id_III_q83_a4 8 ∧
    M.sedContraHold id_III_q83_a4 1 ∧
    (∀ i : Nat, 1 ≤ i → i ≤ 9 → ¬ M.obiectioHold id_III_q83_a4 i) := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, ⟨hRef, _⟩, _, _, _, _, _, _, _, _, _, _, _, _, _, h14, _⟩
  rcases h14 with ⟨hNB, hPartes, hNoSimp, hSec, _, hSC, _, _, _, _, _, _, _, hFan8, _⟩
  refine ⟨hIP5, hNB, hPartes,
    distinguo_simpliciter_secundumQuid M.predVerbaCanonis M.sacramentumEuch
      RespectusMinistriEtRitus.quoadSignificationemPassionis hNoSimp hSec,
    hFan8, ?_, hSC, ?_⟩
  · exact (hRef id_III_q83_a4 1 8 (hFan8 1 (by decide) (by decide))).1
  · intro i hi1 hi9
    exact (hRef id_III_q83_a4 i 8 (hFan8 i hi1 hi9)).2

/--
@provenance st_id="III.q83.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "PassioChristi", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Whether the actions performed in celebrating this sacrament are becoming. Proves under IP-0825 twofold liturgical signification by words and actions, distinguishing OBJ_1 and OBJ_9 secundum quid and refuting all remaining ten objections."
-/
theorem thm_III_q83_a5 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0825_twofold_liturgical_signification_and_defect_remediation ∧
    M.actionesRitusConveniunt ∧
    M.significatioDuplexVerbisEtFactis ∧
    (¬ M.predActionesRitus.simpliciter M.sacramentumEuch ∧
     M.predActionesRitus.secundumQuid RespectusMinistriEtRitus.quoadCircumstantiasRitus M.sacramentumEuch) ∧
    M.sedContraHold id_III_q83_a5 1 ∧
    ¬ M.obiectioHold id_III_q83_a5 1 ∧
    ¬ M.obiectioHold id_III_q83_a5 2 ∧
    ¬ M.obiectioHold id_III_q83_a5 3 ∧
    ¬ M.obiectioHold id_III_q83_a5 4 ∧
    ¬ M.obiectioHold id_III_q83_a5 5 ∧
    ¬ M.obiectioHold id_III_q83_a5 6 ∧
    ¬ M.obiectioHold id_III_q83_a5 7 ∧
    ¬ M.obiectioHold id_III_q83_a5 8 ∧
    ¬ M.obiectioHold id_III_q83_a5 9 ∧
    ¬ M.obiectioHold id_III_q83_a5 10 ∧
    ¬ M.obiectioHold id_III_q83_a5 11 ∧
    ¬ M.obiectioHold id_III_q83_a5 12 := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, ⟨hRef, hDist, _⟩, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h15, _⟩
  rcases h15 with ⟨hAct, hDup, hNoSimp, hSec, _, hSC, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12⟩
  exact ⟨hIP5, hAct, hDup,
    distinguo_simpliciter_secundumQuid M.predActionesRitus M.sacramentumEuch
      RespectusMinistriEtRitus.quoadCircumstantiasRitus hNoSimp hSec,
    hSC,
    (hDist id_III_q83_a5 1 1 e1).2,
    (hRef id_III_q83_a5 2 2 e2).2,
    (hRef id_III_q83_a5 3 3 e3).2,
    (hRef id_III_q83_a5 4 4 e4).2,
    (hRef id_III_q83_a5 5 5 e5).2,
    (hRef id_III_q83_a5 6 6 e6).2,
    (hRef id_III_q83_a5 7 7 e7).2,
    (hRef id_III_q83_a5 8 8 e8).2,
    (hDist id_III_q83_a5 9 9 e9).2,
    (hRef id_III_q83_a5 10 10 e10).2,
    (hRef id_III_q83_a5 11 11 e11).2,
    (hRef id_III_q83_a5 12 12 e12).2⟩

/--
@provenance st_id="III.q83.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Lex", "ActusHumanus", "ActusHominis", "Simpliciter", "SecundumQuid", "Sacramentum"]
@english_summary "Whether the defects occurring during the celebration of this sacrament can be sufficiently met by observing the Church's statutes. Proves under IP-0825 and Kernel.estLexVera that ecclesiastical statutes suffice via prevention, remedy, and repentance, distinguishing OBJ_1 secundum quid and refuting OBJ_2..7."
-/
theorem thm_III_q83_a6 (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0825_twofold_liturgical_signification_and_defect_remediation ∧
    estLexVera M.statutaEccl ∧
    M.statutaEcclesiaeSufficiuntAdDefectus ∧
    M.remediumDefectusAdhibetur RemediumDefectus.praecautioAnteEventum ∧
    M.remediumDefectusAdhibetur RemediumDefectus.remediumPostEventum ∧
    M.remediumDefectusAdhibetur RemediumDefectus.poenitentiaCulpabilis ∧
    (¬ M.predDefectusRitus.simpliciter M.defectusCasualis ∧
     M.predDefectusRitus.secundumQuid RespectusMinistriEtRitus.quoadDefectumPerAccidens M.defectusCasualis) ∧
    M.sedContraHold id_III_q83_a6 1 ∧
    ¬ M.obiectioHold id_III_q83_a6 1 ∧
    ¬ M.obiectioHold id_III_q83_a6 2 ∧
    ¬ M.obiectioHold id_III_q83_a6 3 ∧
    ¬ M.obiectioHold id_III_q83_a6 4 ∧
    ¬ M.obiectioHold id_III_q83_a6 5 ∧
    ¬ M.obiectioHold id_III_q83_a6 6 ∧
    ¬ M.obiectioHold id_III_q83_a6 7 := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, ⟨hRef, hDist, _⟩, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h16⟩
  rcases h16 with ⟨hLex, hSuff, hPre, hRem, hPoen, hNoSimp, hSec, _, hSC, e1, e2, e3, e4, e5, e6, e7⟩
  exact ⟨hIP5, hLex, hSuff, hPre, hRem, hPoen,
    distinguo_simpliciter_secundumQuid M.predDefectusRitus M.defectusCasualis
      RespectusMinistriEtRitus.quoadDefectumPerAccidens hNoSimp hSec,
    hSC,
    (hDist id_III_q83_a6 1 1 e1).2,
    (hRef id_III_q83_a6 2 2 e2).2,
    (hRef id_III_q83_a6 3 3 e3).2,
    (hRef id_III_q83_a6 4 4 e4).2,
    (hRef id_III_q83_a6 5 5 e5).2,
    (hRef id_III_q83_a6 6 6 e6).2,
    (hRef id_III_q83_a6 7 7 e7).2⟩

/-! ### Landmark Non-Bijective *Disputatio* & Cluster Synthesis Theorems -/

/-- **Landmark Theorem 1 (`III.q83.a3`, NON-BIJECTIVE)**: Sacred place and vessels are
ordinarily required, while `OBJ_1` and `OBJ_2` are explicitly conceded *secundum quid* for
cases of necessity and `OBJ_3`..`OBJ_8` are refuted. -/
theorem landmark_disputatio_III_q83_a3_conceded_secundum_quid
    (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_III_q83_a3 ∧
    M.celebratioInEcclesiaEtVasisSacris ∧
    M.licitumInDomoNecessitate ∧
    M.nexusResolvit ⟨id_III_q83_a3, 1, some 1, .concededSecundumQuid⟩ ∧
    M.nexusResolvit ⟨id_III_q83_a3, 2, some 2, .concededSecundumQuid⟩ ∧
    M.responsioHold id_III_q83_a3 1 ∧
    M.responsioHold id_III_q83_a3 2 ∧
    ¬ M.obiectioHold id_III_q83_a3 1 ∧
    ¬ M.obiectioHold id_III_q83_a3 2 := by
  have h3 := thm_III_q83_a3 M hB
  rcases hB with ⟨_, ⟨_, _, hConc⟩, _⟩
  exact ⟨h3.2.1, h3.2.2.1, h3.2.2.2.1, h3.2.2.2.2.2.1, h3.2.2.2.2.2.2.1,
    (hConc id_III_q83_a3 1 1 h3.2.2.2.2.2.1).1,
    (hConc id_III_q83_a3 2 2 h3.2.2.2.2.2.2.1).1,
    (hConc id_III_q83_a3 1 1 h3.2.2.2.2.2.1).2,
    (hConc id_III_q83_a3 2 2 h3.2.2.2.2.2.2.1).2⟩

/-- **Landmark Theorem 2 (`III.q83.a4`, NON-BIJECTIVE)**: Many-to-many *Disputatio*
fan-out where `RES_8` resolves all nine objections (`OBJ_1..OBJ_9`) alongside `RES_4 -> OBJ_4`
distinguished *secundum quid* and `RES_9 -> OBJ_9`. -/
theorem landmark_disputatio_III_q83_a4_many_to_many_RES8
    (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_III_q83_a4 ∧
    (∀ p : ParsMissae, M.verbaCanonisConveniunt p) ∧
    M.nexusResolvit ⟨id_III_q83_a4, 4, some 4, .distinguishedSecundumQuid⟩ ∧
    (∀ i : Nat, 1 ≤ i → i ≤ 9 → M.nexusResolvit ⟨id_III_q83_a4, i, some 8, .refutedPremise⟩) ∧
    M.nexusResolvit ⟨id_III_q83_a4, 9, some 9, .refutedPremise⟩ ∧
    M.responsioHold id_III_q83_a4 4 ∧
    M.responsioHold id_III_q83_a4 8 ∧
    M.responsioHold id_III_q83_a4 9 ∧
    (∀ i : Nat, 1 ≤ i → i ≤ 9 → ¬ M.obiectioHold id_III_q83_a4 i) := by
  have h4 := thm_III_q83_a4 M hB
  rcases hB with ⟨_, ⟨hRef, hDist, _⟩, _, _, _, _, _, _, _, _, _, _, _, _, _, h14, _⟩
  rcases h14 with ⟨_, _, _, _, _, _, _, _, _, e4, _, _, _, hFan8, e9⟩
  exact ⟨h4.2.1, h4.2.2.1, e4, hFan8, e9,
    (hDist id_III_q83_a4 4 4 e4).1,
    h4.2.2.2.2.2.1,
    (hRef id_III_q83_a4 9 9 e9).1,
    h4.2.2.2.2.2.2.2⟩

/-- Full-cluster doctrinal synthesis combining all 16 article theorems via `RespondeoBody`. -/
theorem doctrina_III_Q82_Q83_completa (M : III_Q82_Q83_DeEucharistiaState) (hB : RespondeoBody M) :
    M.potestConsecrareEucharistiam M.sacerdosBonus ∧
    ¬ M.potestConsecrareEucharistiam M.diaconusMinister ∧
    M.teneturConsecransSumere M.sacerdosBonus ∧
    M.potestConsecrareEucharistiam M.sacerdosHaereticus ∧
    M.potestConsecrareEucharistiam M.sacerdosDegradatus ∧
    M.christusImmolaturSacramentaliter ∧
    M.estArticulusNonBijectivus id_III_q83_a3 ∧
    M.estArticulusNonBijectivus id_III_q83_a4 ∧
    estLexVera M.statutaEccl ∧
    ImplicitPremisesActive M :=
  ⟨(thm_III_q82_a1 M hB).2.2.1,
   (thm_III_q82_a1 M hB).2.2.2.2.1,
   (thm_III_q82_a4 M hB).2.1,
   (thm_III_q82_a7 M hB).2.2.2.1,
   (thm_III_q82_a8 M hB).2.2.2.1,
   (thm_III_q83_a1 M hB).2.1,
   (thm_III_q83_a3 M hB).2.1,
   (thm_III_q83_a4 M hB).2.1,
   (thm_III_q83_a6 M hB).2.1,
   hB.1⟩

/-! ### Static Cluster *Disputatio* Census -/

/-- Exact 16-article *Disputatio* census matching the packet (2 non-bijective: `III.q83.a3`, `III.q83.a4`). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q82_a1,  4, 1,  4, true⟩
  , ⟨id_III_q82_a2,  3, 1,  3, true⟩
  , ⟨id_III_q82_a3,  3, 1,  3, true⟩
  , ⟨id_III_q82_a4,  3, 1,  3, true⟩
  , ⟨id_III_q82_a5,  3, 1,  3, true⟩
  , ⟨id_III_q82_a6,  3, 1,  3, true⟩
  , ⟨id_III_q82_a7,  3, 1,  3, true⟩
  , ⟨id_III_q82_a8,  3, 1,  3, true⟩
  , ⟨id_III_q82_a9,  3, 1,  3, true⟩
  , ⟨id_III_q82_a10, 3, 1,  3, true⟩
  , ⟨id_III_q83_a1,  3, 1,  3, true⟩
  , ⟨id_III_q83_a2,  5, 1,  5, true⟩
  , ⟨id_III_q83_a3,  8, 1,  8, false⟩
  , ⟨id_III_q83_a4,  9, 1,  9, false⟩
  , ⟨id_III_q83_a5, 12, 1, 12, true⟩
  , ⟨id_III_q83_a6,  7, 1,  7, true⟩
  ]

/-- Kernel-checked census invariants: 16 articles, 2 non-bijective (`III.q83.a3`, `III.q83.a4`),
75 objections, 16 *sed contra*, 75 explicit replies. -/
theorem census_III_Q82_Q83_verificatus :
    censusCluster.length = 16 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 2 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 75 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 16 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 75 := by
  decide

end FormalSumma.Adjudicated.III_Q82_Q83_DeEucharistia
