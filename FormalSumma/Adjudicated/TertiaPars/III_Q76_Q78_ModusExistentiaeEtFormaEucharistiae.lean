import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae

/-!
@cluster "III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae"
@part "III"
@articles 14
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q76.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Esse", "Substantia", "Concomitantia", "Sacramentum", "SanguisChristi", "Natura", "Accidens", "SecundumSe", "PerSe", "PerAccidens", "Persona", "Conveniens", "Intentio", "Virtus"]
@english_summary "Adjudicated formalization of Summa Theologiae III, qq. 76 and 78 (14 articles): the mode of Christ's existence in the Eucharist (q. 76: whole Christ under the sacrament and under each species via real concomitance, whole Christ under every part of the species, whole dimensive quantity per modum substantiae, non-local existence, immobility per se with per accidens motion of the species, invisibility to bodily and glorified eyes, and preservation of Christ's true body during miraculous apparitions) and the sacramental form of the Eucharist (q. 78: consecratory words for bread and wine, created transient instrumental power of the words, factitive truth of the locutions at the final instant, and independent instantaneous efficacy of the bread form prior to the wine form). Integrates ImplicitPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae (IP-0761..IP-0765) with zero dependence on PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae

/-! ### Support Types & Canonical Article Identifiers -/

/-- Resolution mode connecting an explicit `Ad n` reply to a `Videtur quod` objection
(all 14 articles in `III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae` have bijective Disputatio maps). -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- The two sacramental species of the Eucharist (`III.q76.a2`–`a3`). -/
inductive SpeciesEucharistica where
  | speciesPanis
  | speciesVini
  deriving DecidableEq, Repr

/-- Mode of presence attributed to Christ's body, blood, soul, divinity, and dimensions (`III.q76.a1`–`a5`). -/
inductive ModusExistentiaeInSacramento where
  | exViSacramenti
  | exNaturaliConcomitantia
  | perModumSubstantiae
  | circumscriptiveLocaliter
  deriving DecidableEq, Repr

/-- Explanatory modes for miraculous Eucharistic apparitions of flesh or a child (`III.q76.a8`). -/
inductive ModusApparitionisMiraculosae where
  | immutatioOculiVidentis
  | formatioSpecieiExteriorisMiraculosa
  | conversioSubstantiaeChristiInCarnem
  deriving DecidableEq, Repr

/-- Semantic truth-mode of the consecratory locution (`III.q78.a5`). -/
inductive ModusLocutionisVeritatis where
  | enuntiatioFactivaVeritatis
  | figuraAutTropusTantum
  | falsaVelSineSensu
  deriving DecidableEq, Repr

/-- Qualified (`secundum quid`) respects employed across Scholastic `distinguo` resolutions
in `ST III, qq. 76 and 78`. -/
inductive RespectusQ76Q78 where
  | quoadVimSacramenti
  | quoadRealemConcomitantiam
  | quoadModumSubstantiae
  | quoadCommensurationemDimensivam
  | quoadMotumPerSe
  | quoadMotumSpecierumPerAccidens
  | quoadSpeciemMiraculosamExteriorem
  | quoadPropriamSpeciemGloriosam
  | quoadContinensProContento
  | quoadExpositionemEffectusEtPassionis
  | quoadEffectumPropriumInstantaneum
  | quoadIntegritatemSacramenti
  deriving DecidableEq, Repr

/-- Directed edge in an article's *Disputatio* resolution graph. -/
structure NexusDisputationis where
  articulus : ArticulusId
  objIndex  : Nat
  resIndex  : Nat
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

/-- Canonical register tag shared across all 14 articles of the cluster (`S4_SACRAMENTAL`). -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Canonical `ArticulusId` constants for `ST III, qq. 76 and 78` (14 articles). -/
abbrev id_III_q76_a1 : ArticulusId := ⟨"III.q76.a1"⟩
abbrev id_III_q76_a2 : ArticulusId := ⟨"III.q76.a2"⟩
abbrev id_III_q76_a3 : ArticulusId := ⟨"III.q76.a3"⟩
abbrev id_III_q76_a4 : ArticulusId := ⟨"III.q76.a4"⟩
abbrev id_III_q76_a5 : ArticulusId := ⟨"III.q76.a5"⟩
abbrev id_III_q76_a6 : ArticulusId := ⟨"III.q76.a6"⟩
abbrev id_III_q76_a7 : ArticulusId := ⟨"III.q76.a7"⟩
abbrev id_III_q76_a8 : ArticulusId := ⟨"III.q76.a8"⟩
abbrev id_III_q78_a1 : ArticulusId := ⟨"III.q78.a1"⟩
abbrev id_III_q78_a2 : ArticulusId := ⟨"III.q78.a2"⟩
abbrev id_III_q78_a3 : ArticulusId := ⟨"III.q78.a3"⟩
abbrev id_III_q78_a4 : ArticulusId := ⟨"III.q78.a4"⟩
abbrev id_III_q78_a5 : ArticulusId := ⟨"III.q78.a5"⟩
abbrev id_III_q78_a6 : ArticulusId := ⟨"III.q78.a6"⟩

/-! ### Canonical Carrier State (`III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState`) -/

/--
@provenance st_id="III.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "Concomitantia", "Sacramentum", "SanguisChristi", "Accidens", "PerSe", "PerAccidens", "Persona", "Virtus"]
@english_summary "Open canonical state record for ST III, qq. 76 and 78 (14 articles). All doctrinal laws, implicit premises (IP-0761..IP-0765), and Disputatio soundness constraints reside in RespondeoBody so a separate Verifier can instantiate Ω₀ and negate individual fields for counterfeit-satisfiable mutants."
-/
structure III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState where
  -- Explicit implicit-premise bundle (`IP-0761`..`IP-0765`)
  ip : FormalSumma.ImplicitPremises.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.ImplicitPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae
  -- Kernel ontological, modal, cognitive, and sacramental anchors
  U                : Type
  ontologia        : OntologiaPrima U
  ordoModalis      : OrdoModalis
  statusPanis      : StatusConsecrationis U
  statusVini       : StatusConsecrationis U
  mediumCognitivum : CognitioMedium U U
  -- Designated Eucharistic entities in `U`
  corpusChristiVerum      : U
  sanguisChristi          : U
  animaChristi            : U
  divinitasChristi        : U
  dimensioCorporisChristi : U
  speciesPanis            : U
  speciesVini             : U
  formaPanis              : U
  formaVini               : U
  sacramentum             : U
  -- Concept-locked Lexicon witnesses
  esseChristi        : Esse U
  naturaHumanaChristi : Natura U
  suppositumChristi  : Suppositum U
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predConcomitantiaSanguinis : QualifiedPred U RespectusQ76Q78
  predDimensioChristi        : QualifiedPred U RespectusQ76Q78
  predMotusChristi           : QualifiedPred U RespectusQ76Q78
  predApparitioMiraculosa    : QualifiedPred U RespectusQ76Q78
  predFormaCalicis           : QualifiedPred U RespectusQ76Q78
  predClausulaeVini          : QualifiedPred U RespectusQ76Q78
  predEffectusPriorPanis     : QualifiedPred U RespectusQ76Q78
  -- Domain classifiers
  parsSpecieiConsecrata : U → Prop
  -- Question 76, Article 1: Whole Christ under the sacrament
  totusChristusSubSacramento   : Prop
  unioHypostaticaInseparabilis : Prop
  praesentiaSubSpecie          : SpeciesEucharistica → U → ModusExistentiaeInSacramento → Prop
  -- Question 76, Article 2: Whole Christ under each species
  totusChristusSubUtraqueSpecie : SpeciesEucharistica → Prop
  distinctioViEtConcomitantia   : Prop
  -- Question 76, Article 3: Whole Christ under every part of the species
  totusChristusSubQualibetParteSpecierum     : Prop
  totusChristusInParte                        : U → Prop
  conversionisTerminusEstSubstantiaNonDimensio : Prop
  corpusChristiInPartibusPerModumQuantitatis   : Prop
  anteFractionemInPartibusPotentiaNonActu      : Prop
  -- Question 76, Article 4: Whole dimensive quantity of Christ's body
  dimensioCorporisChristiTotaInSacramento : Prop
  praesentiaDimensionisChristi            : ModusExistentiaeInSacramento → Prop
  -- Question 76, Article 5: Non-local mode of presence
  corpusChristiInSacramentoLocaliter           : Prop
  corpusChristiInSacramentoPerModumSubstantiae : Prop
  commensuratioLociEtDimensionumChristi        : Prop
  corpusChristiInCaeloLocaliter                : Prop
  pluraLocaCircumscriptiveSimul                : U → Prop
  -- Question 76, Article 6: Immobile per se, moved per accidens with species
  corpusChristiMoveturPerSe                   : Prop
  corpusChristiMoveturPerAccidensSecundumSpecies : Prop
  modusMotusSacramentalis                     : CausalitasModus
  corpusChristiImmobileInCaelo                : Prop
  -- Question 76, Article 7: Invisibility to bodily and glorified eyes
  corpusChristiSubSacramentoVideturOculoCorporali   : Prop
  corpusChristiSubSacramentoVideturOculoGlorificato : Prop
  corpusChristiSubSacramentoVideturOculoIntellectivo : Prop
  oculusCorporalisVidetTantumAccidentiaExteriora    : Prop
  -- Question 76, Article 8: Miraculous apparition of flesh or child
  verumCorpusChristiRemanetInApparitioneMiraculosa : Prop
  modusApparitionisValet                           : ModusApparitionisMiraculosae → Prop
  speciesSacramentalesPropriaeTollunturInApparitione : Prop
  -- Question 78, Article 1: Form of the Eucharist
  formaEucharistiaeEstVerbaConsecrationis             : Prop
  formaConsecrationisPanisEstHocEstCorpusMeum         : Prop
  formaConsecrationisViniEstHicEstCalixSanguinisMei   : Prop
  sacramentumPerficiturInConsecrationeNonTantumInUsu  : Prop
  verbaProferunturExPersonaChristi                    : Prop
  -- Question 78, Article 2: Proper form of bread consecration
  formaPanisConveniens                     : Prop
  significatioConversionisPanisCompleta    : Prop
  particulaEnimDeEssentiaFormaePanis       : Prop
  verbumSubstantivumEstSignificatPraesens : Prop
  -- Question 78, Article 3: Proper form of wine consecration
  formaViniConveniens                       : Prop
  calixSignificatContentumPerMetonymiam     : Prop
  parsEssentialisFormaeVini                 : Prop
  clausulaeAdditaeExplicantEffectumPassionis : Prop
  -- Question 78, Article 4: Created instrumental power of the words
  virtusCreataInstrumentalisInVerbisFormae : Prop
  virtusVerborumModus                      : ModusCausalitatisSacramentalis
  virtusInVerbisDerivaturADivinitateChristi : Prop
  verbaSuntTantumSignaNudaSineVirtute      : Prop
  virtusInVerbisTransitCumProlatione       : Prop
  -- Question 78, Article 5: Truth of the consecratory locutions
  locutionesConsecrationisSuntVerae             : Prop
  modusLocutionisEst                            : ModusLocutionisVeritatis → Prop
  pronomenHocDemonstratSubstantiamIndeterminate : Prop
  veritasLocutionisPraeceditUltimumInstans      : Prop
  veritasEfficiturInUltimoInstantiProlationis   : Prop
  -- Question 78, Article 6: Bread form achieves effect before wine form
  formaPanisConsecratAnteFormamVini            : Prop
  unaquaequeFormaHabetPropriamVirtutemInstantaneam : Prop
  formaPanisExpectatFormamViniAdSuumEffectum   : Prop
  ambaeFormaePertinentAdIntegritatemSacrificii : Prop
  -- *Disputatio* predicates
  obiectioHold   : ArticulusId → Nat → Prop
  sedContraHold  : ArticulusId → Nat → Prop
  respondeoHold  : ArticulusId → Prop
  responsioHold  : ArticulusId → Nat → Prop
  nexusResolvit  : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness clause linking every `nexusResolvit` edge to the corresponding
explicit reply and refuted objection. -/
def DisputatioSound (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, i, j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, i, j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic, Aristotelian, and Patristic bridge premises
`IP-0761`..`IP-0765`. -/
def ImplicitPremisesActive (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  M.ip.ip_0761_concomitantia_realis_vs_vis_sacramenti ∧
  M.ip.ip_0762_modus_substantiae_vs_quantitatis ∧
  M.ip.ip_0763_obiectum_visus_et_species_sine_subiecto ∧
  M.ip.ip_0764_virtus_instrumentalis_verborum ∧
  M.ip.ip_0765_enuntiatio_factiva_et_instantaneitas

/-- `III.q76.a1`: The whole Christ (body, blood, soul, divinity) is contained under this
sacrament—body and blood *ex vi sacramenti* under their respective species, soul and divinity
*ex naturali concomitantia*. -/
def Body_III_q76_a1 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  M.totusChristusSubSacramento ∧
  M.unioHypostaticaInseparabilis ∧
  M.statusPanis.corpusChristiVerumPost ∧
  M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.corpusChristiVerum
    ModusExistentiaeInSacramento.exViSacramenti ∧
  M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.animaChristi
    ModusExistentiaeInSacramento.exNaturaliConcomitantia ∧
  M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.divinitasChristi
    ModusExistentiaeInSacramento.exNaturaliConcomitantia ∧
  ¬ M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.animaChristi
    ModusExistentiaeInSacramento.exViSacramenti ∧
  ¬ M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.divinitasChristi
    ModusExistentiaeInSacramento.exViSacramenti ∧
  M.respondeoHold id_III_q76_a1 ∧
  M.sedContraHold id_III_q76_a1 1 ∧
  M.nexusResolvit ⟨id_III_q76_a1, 1, 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a1, 2, 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a1, 3, 3, ModusResolutionis.refutedPremise⟩

/-- `III.q76.a2`: The whole Christ is contained under each species; under bread, blood is
present *ex naturali concomitantia* (not *ex vi sacramenti*), and under wine, body is present
*ex naturali concomitantia* (distinguishing `OBJ_3` in `RES_3`). -/
def Body_III_q76_a2 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  M.totusChristusSubUtraqueSpecie SpeciesEucharistica.speciesPanis ∧
  M.totusChristusSubUtraqueSpecie SpeciesEucharistica.speciesVini ∧
  M.distinctioViEtConcomitantia ∧
  M.praesentiaSubSpecie SpeciesEucharistica.speciesVini M.sanguisChristi
    ModusExistentiaeInSacramento.exViSacramenti ∧
  M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.sanguisChristi
    ModusExistentiaeInSacramento.exNaturaliConcomitantia ∧
  ¬ M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.sanguisChristi
    ModusExistentiaeInSacramento.exViSacramenti ∧
  M.praesentiaSubSpecie SpeciesEucharistica.speciesVini M.corpusChristiVerum
    ModusExistentiaeInSacramento.exNaturaliConcomitantia ∧
  ¬ M.praesentiaSubSpecie SpeciesEucharistica.speciesVini M.corpusChristiVerum
    ModusExistentiaeInSacramento.exViSacramenti ∧
  ¬ M.predConcomitantiaSanguinis.simpliciter M.sanguisChristi ∧
  M.predConcomitantiaSanguinis.secundumQuid RespectusQ76Q78.quoadRealemConcomitantiam M.sanguisChristi ∧
  ¬ M.predConcomitantiaSanguinis.secundumQuid RespectusQ76Q78.quoadVimSacramenti M.sanguisChristi ∧
  M.respondeoHold id_III_q76_a2 ∧
  M.sedContraHold id_III_q76_a2 1 ∧
  M.nexusResolvit ⟨id_III_q76_a2, 1, 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a2, 2, 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a2, 3, 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q76.a3`: The whole Christ is under every part of the species of bread and wine,
because substance (the direct term of conversion) is whole under every part. -/
def Body_III_q76_a3 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  M.totusChristusSubQualibetParteSpecierum ∧
  (∀ p : M.U, M.parsSpecieiConsecrata p → M.totusChristusInParte p) ∧
  M.conversionisTerminusEstSubstantiaNonDimensio ∧
  ¬ M.corpusChristiInPartibusPerModumQuantitatis ∧
  M.anteFractionemInPartibusPotentiaNonActu ∧
  M.ordoModalis.possibile (∀ p : M.U, M.parsSpecieiConsecrata p → M.totusChristusInParte p) ∧
  M.respondeoHold id_III_q76_a3 ∧
  M.sedContraHold id_III_q76_a3 1 ∧
  M.nexusResolvit ⟨id_III_q76_a3, 1, 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a3, 2, 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a3, 3, 3, ModusResolutionis.refutedPremise⟩

/-- `III.q76.a4`: The whole dimensive quantity of Christ's body is in this sacrament *ex
naturali concomitantia* and *per modum substantiae*, not by spatial commensuration
(distinguishing `OBJ_1` in `RES_1`). -/
def Body_III_q76_a4 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  M.dimensioCorporisChristiTotaInSacramento ∧
  M.praesentiaDimensionisChristi ModusExistentiaeInSacramento.exNaturaliConcomitantia ∧
  ¬ M.praesentiaDimensionisChristi ModusExistentiaeInSacramento.exViSacramenti ∧
  M.praesentiaDimensionisChristi ModusExistentiaeInSacramento.perModumSubstantiae ∧
  ¬ M.praesentiaDimensionisChristi ModusExistentiaeInSacramento.circumscriptiveLocaliter ∧
  ¬ M.predDimensioChristi.simpliciter M.dimensioCorporisChristi ∧
  M.predDimensioChristi.secundumQuid RespectusQ76Q78.quoadModumSubstantiae M.dimensioCorporisChristi ∧
  ¬ M.predDimensioChristi.secundumQuid RespectusQ76Q78.quoadCommensurationemDimensivam M.dimensioCorporisChristi ∧
  M.respondeoHold id_III_q76_a4 ∧
  M.sedContraHold id_III_q76_a4 1 ∧
  M.nexusResolvit ⟨id_III_q76_a4, 1, 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a4, 2, 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a4, 3, 3, ModusResolutionis.refutedPremise⟩

/-- `III.q76.a5`: Christ's body is not in this sacrament *localiter* (by dimensive
commensuration to place), but sacramentally *per modum substantiae*, while remaining
circumscriptively in heaven. -/
def Body_III_q76_a5 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  ¬ M.corpusChristiInSacramentoLocaliter ∧
  M.corpusChristiInSacramentoPerModumSubstantiae ∧
  ¬ M.commensuratioLociEtDimensionumChristi ∧
  M.corpusChristiInCaeloLocaliter ∧
  ¬ M.pluraLocaCircumscriptiveSimul M.corpusChristiVerum ∧
  M.respondeoHold id_III_q76_a5 ∧
  M.sedContraHold id_III_q76_a5 1 ∧
  M.nexusResolvit ⟨id_III_q76_a5, 1, 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a5, 2, 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a5, 3, 3, ModusResolutionis.refutedPremise⟩

/-- `III.q76.a6`: Christ's body is not moved *per se* when the host or chalice is moved, but
only *per accidens* according to the motion of the sacramental species, remaining immobile
in heaven (distinguishing `OBJ_1` in `RES_1`). -/
def Body_III_q76_a6 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  ¬ M.corpusChristiMoveturPerSe ∧
  M.corpusChristiMoveturPerAccidensSecundumSpecies ∧
  M.modusMotusSacramentalis = CausalitasModus.perAccidens ∧
  M.modusMotusSacramentalis ≠ CausalitasModus.perSe ∧
  M.corpusChristiImmobileInCaelo ∧
  ¬ M.predMotusChristi.simpliciter M.corpusChristiVerum ∧
  M.predMotusChristi.secundumQuid RespectusQ76Q78.quoadMotumSpecierumPerAccidens M.corpusChristiVerum ∧
  ¬ M.predMotusChristi.secundumQuid RespectusQ76Q78.quoadMotumPerSe M.corpusChristiVerum ∧
  M.respondeoHold id_III_q76_a6 ∧
  M.sedContraHold id_III_q76_a6 1 ∧
  M.nexusResolvit ⟨id_III_q76_a6, 1, 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a6, 2, 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a6, 3, 3, ModusResolutionis.refutedPremise⟩

/-- `III.q76.a7`: Christ's body as present in this sacrament cannot be seen by any bodily eye
(even glorified), but solely by the intellectual eye. -/
def Body_III_q76_a7 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  ¬ M.corpusChristiSubSacramentoVideturOculoCorporali ∧
  ¬ M.corpusChristiSubSacramentoVideturOculoGlorificato ∧
  M.corpusChristiSubSacramentoVideturOculoIntellectivo ∧
  M.oculusCorporalisVidetTantumAccidentiaExteriora ∧
  M.mediumCognitivum.quodIntelligitur ≠ M.mediumCognitivum.quoIntelligitur ∧
  M.respondeoHold id_III_q76_a7 ∧
  M.sedContraHold id_III_q76_a7 1 ∧
  M.nexusResolvit ⟨id_III_q76_a7, 1, 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a7, 2, 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a7, 3, 3, ModusResolutionis.refutedPremise⟩

/-- `III.q76.a8`: Christ's true body remains present when flesh or a child appears miraculously
in this sacrament (either by ocular immutation or by miraculously formed exterior species,
distinguishing `OBJ_2` in `RES_2`). -/
def Body_III_q76_a8 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  M.verumCorpusChristiRemanetInApparitioneMiraculosa ∧
  (M.modusApparitionisValet ModusApparitionisMiraculosae.immutatioOculiVidentis ∨
   M.modusApparitionisValet ModusApparitionisMiraculosae.formatioSpecieiExteriorisMiraculosa) ∧
  ¬ M.modusApparitionisValet ModusApparitionisMiraculosae.conversioSubstantiaeChristiInCarnem ∧
  ¬ M.speciesSacramentalesPropriaeTollunturInApparitione ∧
  ¬ M.predApparitioMiraculosa.simpliciter M.corpusChristiVerum ∧
  M.predApparitioMiraculosa.secundumQuid RespectusQ76Q78.quoadSpeciemMiraculosamExteriorem M.corpusChristiVerum ∧
  ¬ M.predApparitioMiraculosa.secundumQuid RespectusQ76Q78.quoadPropriamSpeciemGloriosam M.corpusChristiVerum ∧
  M.respondeoHold id_III_q76_a8 ∧
  M.sedContraHold id_III_q76_a8 1 ∧
  M.nexusResolvit ⟨id_III_q76_a8, 1, 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a8, 2, 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q76_a8, 3, 3, ModusResolutionis.refutedPremise⟩

/-- `III.q78.a1`: The form of this sacrament consists in the consecratory words spoken *ex
persona Christi*: "This is My body" and "This is the chalice of My blood." -/
def Body_III_q78_a1 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  M.formaEucharistiaeEstVerbaConsecrationis ∧
  M.formaConsecrationisPanisEstHocEstCorpusMeum ∧
  M.formaConsecrationisViniEstHicEstCalixSanguinisMei ∧
  M.sacramentumPerficiturInConsecrationeNonTantumInUsu ∧
  M.verbaProferunturExPersonaChristi ∧
  M.respondeoHold id_III_q78_a1 ∧
  M.sedContraHold id_III_q78_a1 1 ∧
  M.nexusResolvit ⟨id_III_q78_a1, 1, 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a1, 2, 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a1, 3, 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a1, 4, 4, ModusResolutionis.refutedPremise⟩

/-- `III.q78.a2`: "This is My body" is the proper and fitting form for the consecration of
the bread, completely signifying the conversion of bread into Christ's body. -/
def Body_III_q78_a2 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  M.formaPanisConveniens ∧
  M.ordoModalis.conveniens M.formaPanisConveniens ∧
  M.significatioConversionisPanisCompleta ∧
  ¬ M.particulaEnimDeEssentiaFormaePanis ∧
  M.verbumSubstantivumEstSignificatPraesens ∧
  M.respondeoHold id_III_q78_a2 ∧
  M.sedContraHold id_III_q78_a2 1 ∧
  M.nexusResolvit ⟨id_III_q78_a2, 1, 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a2, 2, 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a2, 3, 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a2, 4, 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a2, 5, 5, ModusResolutionis.refutedPremise⟩

/-- `III.q78.a3`: "This is the chalice of My blood..." is the proper and fitting form for the
consecration of the wine, distinguishing metonymic *calix* (`RES_1 -> OBJ_1`) and the
explanatory Passion clauses (`RES_3 -> OBJ_3`), while refuting `OBJ_2` and `OBJ_4..9`. -/
def Body_III_q78_a3 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  M.formaViniConveniens ∧
  M.ordoModalis.conveniens M.formaViniConveniens ∧
  M.calixSignificatContentumPerMetonymiam ∧
  M.parsEssentialisFormaeVini ∧
  M.clausulaeAdditaeExplicantEffectumPassionis ∧
  ¬ M.predFormaCalicis.simpliciter M.formaVini ∧
  M.predFormaCalicis.secundumQuid RespectusQ76Q78.quoadContinensProContento M.formaVini ∧
  ¬ M.predClausulaeVini.simpliciter M.formaVini ∧
  M.predClausulaeVini.secundumQuid RespectusQ76Q78.quoadExpositionemEffectusEtPassionis M.formaVini ∧
  M.respondeoHold id_III_q78_a3 ∧
  M.sedContraHold id_III_q78_a3 1 ∧
  M.nexusResolvit ⟨id_III_q78_a3, 1, 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a3, 2, 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a3, 3, 3, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a3, 4, 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a3, 5, 5, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a3, 6, 6, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a3, 7, 7, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a3, 8, 8, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a3, 9, 9, ModusResolutionis.refutedPremise⟩

/-- `III.q78.a4`: The consecratory words possess a real, created, transient *virtus
instrumentalis* derived from Christ's divinity, effecting conversion rather than acting as bare
signs. -/
def Body_III_q78_a4 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  M.virtusCreataInstrumentalisInVerbisFormae ∧
  M.virtusVerborumModus = ModusCausalitatisSacramentalis.causaInstrumentalis ∧
  M.virtusVerborumModus ≠ ModusCausalitatisSacramentalis.causaPrincipalis ∧
  M.virtusInVerbisDerivaturADivinitateChristi ∧
  ¬ M.verbaSuntTantumSignaNudaSineVirtute ∧
  M.virtusInVerbisTransitCumProlatione ∧
  M.respondeoHold id_III_q78_a4 ∧
  M.sedContraHold id_III_q78_a4 1 ∧
  M.nexusResolvit ⟨id_III_q78_a4, 1, 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a4, 2, 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a4, 3, 3, ModusResolutionis.refutedPremise⟩

/-- `III.q78.a5`: The consecratory locutions are true as *enuntiationes factivae*, causing what
they signify at the final instant of utterance, with *hoc* demonstrating the indeterminate
substance beneath the species. -/
def Body_III_q78_a5 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  M.locutionesConsecrationisSuntVerae ∧
  M.modusLocutionisEst ModusLocutionisVeritatis.enuntiatioFactivaVeritatis ∧
  ¬ M.modusLocutionisEst ModusLocutionisVeritatis.figuraAutTropusTantum ∧
  ¬ M.modusLocutionisEst ModusLocutionisVeritatis.falsaVelSineSensu ∧
  M.pronomenHocDemonstratSubstantiamIndeterminate ∧
  ¬ M.veritasLocutionisPraeceditUltimumInstans ∧
  M.veritasEfficiturInUltimoInstantiProlationis ∧
  M.respondeoHold id_III_q78_a5 ∧
  M.sedContraHold id_III_q78_a5 1 ∧
  M.nexusResolvit ⟨id_III_q78_a5, 1, 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a5, 2, 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a5, 3, 3, ModusResolutionis.refutedPremise⟩

/-- `III.q78.a6`: The form for consecrating the bread accomplishes its effect instantaneously
before the form for consecrating the wine (distinguishing `OBJ_2` in `RES_2` between
instantaneous proper effect and integral perfection of the sacrifice). -/
def Body_III_q78_a6 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  M.formaPanisConsecratAnteFormamVini ∧
  M.unaquaequeFormaHabetPropriamVirtutemInstantaneam ∧
  ¬ M.formaPanisExpectatFormamViniAdSuumEffectum ∧
  M.ambaeFormaePertinentAdIntegritatemSacrificii ∧
  ¬ M.predEffectusPriorPanis.simpliciter M.formaPanis ∧
  M.predEffectusPriorPanis.secundumQuid RespectusQ76Q78.quoadEffectumPropriumInstantaneum M.formaPanis ∧
  ¬ M.predEffectusPriorPanis.secundumQuid RespectusQ76Q78.quoadIntegritatemSacramenti M.formaPanis ∧
  M.respondeoHold id_III_q78_a6 ∧
  M.sedContraHold id_III_q78_a6 1 ∧
  M.nexusResolvit ⟨id_III_q78_a6, 1, 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a6, 2, 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q78_a6, 3, 3, ModusResolutionis.refutedPremise⟩

/-- Complete restrictive cluster body `RespondeoBody` for
`III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae`: conjoins the five isolated implicit
premises (`IP-0761`..`IP-0765`), dialectical *Disputatio* soundness, and all 14 article bodies. -/
def RespondeoBody (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_III_q76_a1 M ∧
  Body_III_q76_a2 M ∧
  Body_III_q76_a3 M ∧
  Body_III_q76_a4 M ∧
  Body_III_q76_a5 M ∧
  Body_III_q76_a6 M ∧
  Body_III_q76_a7 M ∧
  Body_III_q76_a8 M ∧
  Body_III_q78_a1 M ∧
  Body_III_q78_a2 M ∧
  Body_III_q78_a3 M ∧
  Body_III_q78_a4 M ∧
  Body_III_q78_a5 M ∧
  Body_III_q78_a6 M

/-! ### Per-Article Adjudicated Theorems (14 Articles) -/

/--
@provenance st_id="III.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "Concomitantia", "Persona", "Sacramentum", "SanguisChristi"]
@english_summary "Whether the whole Christ is contained under this sacrament. Proves via IP-0761 that the whole Christ is present: Christ's body under bread ex vi sacramenti, with soul and divinity ex naturali concomitantia, refuting all three objections."
-/
theorem thm_III_q76_a1 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0761_concomitantia_realis_vs_vis_sacramenti ∧
    M.totusChristusSubSacramento ∧
    M.unioHypostaticaInseparabilis ∧
    M.statusPanis.corpusChristiVerumPost ∧
    M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.corpusChristiVerum
      ModusExistentiaeInSacramento.exViSacramenti ∧
    M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.animaChristi
      ModusExistentiaeInSacramento.exNaturaliConcomitantia ∧
    M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.divinitasChristi
      ModusExistentiaeInSacramento.exNaturaliConcomitantia ∧
    ¬ M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.animaChristi
      ModusExistentiaeInSacramento.exViSacramenti ∧
    ¬ M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.divinitasChristi
      ModusExistentiaeInSacramento.exViSacramenti ∧
    M.sedContraHold id_III_q76_a1 1 ∧
    ¬ M.obiectioHold id_III_q76_a1 1 ∧
    ¬ M.obiectioHold id_III_q76_a1 2 ∧
    ¬ M.obiectioHold id_III_q76_a1 3 := by
  rcases hB with ⟨⟨hIP1, _⟩, ⟨hR, _⟩, h1, _⟩
  rcases h1 with ⟨hTot, hUnio, hPost, hCorp, hAnim, hDiv, hNotAnim, hNotDiv, _hResp, hSC, e1, e2, e3⟩
  exact ⟨hIP1, hTot, hUnio, hPost, hCorp, hAnim, hDiv, hNotAnim, hNotDiv, hSC,
         (hR id_III_q76_a1 1 1 e1).2,
         (hR id_III_q76_a1 2 2 e2).2,
         (hR id_III_q76_a1 3 3 e3).2⟩

/--
@provenance st_id="III.q76.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Concomitantia", "SanguisChristi", "Sacramentum", "SecundumSe", "Substantia"]
@english_summary "Whether the whole Christ is contained under each species of this sacrament. Proves via IP-0761 that Christ is entire under both bread and wine, with blood under bread and body under wine ex naturali concomitantia rather than ex vi sacramenti, distinguishing OBJ_3 in RES_3 and refuting OBJ_1 and OBJ_2."
-/
theorem thm_III_q76_a2 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0761_concomitantia_realis_vs_vis_sacramenti ∧
    M.totusChristusSubUtraqueSpecie SpeciesEucharistica.speciesPanis ∧
    M.totusChristusSubUtraqueSpecie SpeciesEucharistica.speciesVini ∧
    M.distinctioViEtConcomitantia ∧
    M.praesentiaSubSpecie SpeciesEucharistica.speciesVini M.sanguisChristi
      ModusExistentiaeInSacramento.exViSacramenti ∧
    M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.sanguisChristi
      ModusExistentiaeInSacramento.exNaturaliConcomitantia ∧
    ¬ M.praesentiaSubSpecie SpeciesEucharistica.speciesPanis M.sanguisChristi
      ModusExistentiaeInSacramento.exViSacramenti ∧
    M.praesentiaSubSpecie SpeciesEucharistica.speciesVini M.corpusChristiVerum
      ModusExistentiaeInSacramento.exNaturaliConcomitantia ∧
    ¬ M.praesentiaSubSpecie SpeciesEucharistica.speciesVini M.corpusChristiVerum
      ModusExistentiaeInSacramento.exViSacramenti ∧
    (¬ M.predConcomitantiaSanguinis.simpliciter M.sanguisChristi ∧
     M.predConcomitantiaSanguinis.secundumQuid RespectusQ76Q78.quoadRealemConcomitantiam M.sanguisChristi) ∧
    ¬ M.predConcomitantiaSanguinis.secundumQuid RespectusQ76Q78.quoadVimSacramenti M.sanguisChristi ∧
    M.sedContraHold id_III_q76_a2 1 ∧
    ¬ M.obiectioHold id_III_q76_a2 1 ∧
    ¬ M.obiectioHold id_III_q76_a2 2 ∧
    ¬ M.obiectioHold id_III_q76_a2 3 := by
  rcases hB with ⟨⟨hIP1, _⟩, ⟨hR, hD⟩, _, h2, _⟩
  rcases h2 with ⟨hPan, hVin, hDist, hSangVin, hSangPan, hNotSangPan, hCorpVin, hNotCorpVin,
                  hNotSimp, hSecCon, hNotSecVi, _hResp, hSC, e1, e2, e3⟩
  exact ⟨hIP1, hPan, hVin, hDist, hSangVin, hSangPan, hNotSangPan, hCorpVin, hNotCorpVin,
         distinguo_simpliciter_secundumQuid M.predConcomitantiaSanguinis M.sanguisChristi
           RespectusQ76Q78.quoadRealemConcomitantiam hNotSimp hSecCon,
         hNotSecVi, hSC,
         (hR id_III_q76_a2 1 1 e1).2,
         (hR id_III_q76_a2 2 2 e2).2,
         (hD id_III_q76_a2 3 3 e3).2⟩

/--
@provenance st_id="III.q76.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "Accidens", "SecundumSe", "Sacramentum"]
@english_summary "Whether Christ is entire under every part of the species of the bread and wine. Proves via IP-0762 that because conversion terminates in substance rather than dimensive quantity, the whole Christ is under every part (potentially before division, actually after division), refuting all three objections."
-/
theorem thm_III_q76_a3 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0762_modus_substantiae_vs_quantitatis ∧
    M.totusChristusSubQualibetParteSpecierum ∧
    (∀ p : M.U, M.parsSpecieiConsecrata p → M.totusChristusInParte p) ∧
    M.conversionisTerminusEstSubstantiaNonDimensio ∧
    ¬ M.corpusChristiInPartibusPerModumQuantitatis ∧
    M.anteFractionemInPartibusPotentiaNonActu ∧
    M.ordoModalis.possibile (∀ p : M.U, M.parsSpecieiConsecrata p → M.totusChristusInParte p) ∧
    M.sedContraHold id_III_q76_a3 1 ∧
    ¬ M.obiectioHold id_III_q76_a3 1 ∧
    ¬ M.obiectioHold id_III_q76_a3 2 ∧
    ¬ M.obiectioHold id_III_q76_a3 3 := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hR, _⟩, _, _, h3, _⟩
  rcases h3 with ⟨hTot, hPart, hTerm, hNotQuant, hPot, hPoss, _hResp, hSC, e1, e2, e3⟩
  exact ⟨hIP2, hTot, hPart, hTerm, hNotQuant, hPot, hPoss, hSC,
         (hR id_III_q76_a3 1 1 e1).2,
         (hR id_III_q76_a3 2 2 e2).2,
         (hR id_III_q76_a3 3 3 e3).2⟩

/--
@provenance st_id="III.q76.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "Concomitantia", "Accidens", "PerAccidens"]
@english_summary "Whether the whole dimensive quantity of Christ's body is in this sacrament. Proves via IP-0762 that Christ's whole dimensive quantity is present by concomitance per modum substantiae without spatial commensuration, distinguishing OBJ_1 in RES_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q76_a4 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0762_modus_substantiae_vs_quantitatis ∧
    M.dimensioCorporisChristiTotaInSacramento ∧
    M.praesentiaDimensionisChristi ModusExistentiaeInSacramento.exNaturaliConcomitantia ∧
    ¬ M.praesentiaDimensionisChristi ModusExistentiaeInSacramento.exViSacramenti ∧
    M.praesentiaDimensionisChristi ModusExistentiaeInSacramento.perModumSubstantiae ∧
    ¬ M.praesentiaDimensionisChristi ModusExistentiaeInSacramento.circumscriptiveLocaliter ∧
    (¬ M.predDimensioChristi.simpliciter M.dimensioCorporisChristi ∧
     M.predDimensioChristi.secundumQuid RespectusQ76Q78.quoadModumSubstantiae M.dimensioCorporisChristi) ∧
    ¬ M.predDimensioChristi.secundumQuid RespectusQ76Q78.quoadCommensurationemDimensivam M.dimensioCorporisChristi ∧
    M.sedContraHold id_III_q76_a4 1 ∧
    ¬ M.obiectioHold id_III_q76_a4 1 ∧
    ¬ M.obiectioHold id_III_q76_a4 2 ∧
    ¬ M.obiectioHold id_III_q76_a4 3 := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hR, hD⟩, _, _, _, h4, _⟩
  rcases h4 with ⟨hDim, hCon, hNotVi, hSub, hNotCirc, hNotSimp, hSecSub, hNotSecDim, _hResp, hSC, e1, e2, e3⟩
  exact ⟨hIP2, hDim, hCon, hNotVi, hSub, hNotCirc,
         distinguo_simpliciter_secundumQuid M.predDimensioChristi M.dimensioCorporisChristi
           RespectusQ76Q78.quoadModumSubstantiae hNotSimp hSecSub,
         hNotSecDim, hSC,
         (hD id_III_q76_a4 1 1 e1).2,
         (hR id_III_q76_a4 2 2 e2).2,
         (hR id_III_q76_a4 3 3 e3).2⟩

/--
@provenance st_id="III.q76.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "Sacramentum", "SecundumSe", "PerSe"]
@english_summary "Whether Christ's body is in this sacrament as in a place. Proves via IP-0762 that Christ's body is not localiter in the sacrament, since its dimensions are not commensurated to the place of the species, while remaining circumscriptively in heaven, refuting all three objections."
-/
theorem thm_III_q76_a5 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0762_modus_substantiae_vs_quantitatis ∧
    ¬ M.corpusChristiInSacramentoLocaliter ∧
    M.corpusChristiInSacramentoPerModumSubstantiae ∧
    ¬ M.commensuratioLociEtDimensionumChristi ∧
    M.corpusChristiInCaeloLocaliter ∧
    ¬ M.pluraLocaCircumscriptiveSimul M.corpusChristiVerum ∧
    M.sedContraHold id_III_q76_a5 1 ∧
    ¬ M.obiectioHold id_III_q76_a5 1 ∧
    ¬ M.obiectioHold id_III_q76_a5 2 ∧
    ¬ M.obiectioHold id_III_q76_a5 3 := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hR, _⟩, _, _, _, _, h5, _⟩
  rcases h5 with ⟨hNotLoc, hModSub, hNotComm, hCaelo, hNotMult, _hResp, hSC, e1, e2, e3⟩
  exact ⟨hIP2, hNotLoc, hModSub, hNotComm, hCaelo, hNotMult, hSC,
         (hR id_III_q76_a5 1 1 e1).2,
         (hR id_III_q76_a5 2 2 e2).2,
         (hR id_III_q76_a5 3 3 e3).2⟩

/--
@provenance st_id="III.q76.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Esse", "PerSe", "PerAccidens", "Accidens", "Sacramentum"]
@english_summary "Whether Christ's body is in this sacrament movably. Proves via IP-0762 that Christ's body is not moved per se but only per accidens according to the motion of the sacramental species while remaining immobile in heaven, distinguishing OBJ_1 in RES_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q76_a6 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0762_modus_substantiae_vs_quantitatis ∧
    ¬ M.corpusChristiMoveturPerSe ∧
    M.corpusChristiMoveturPerAccidensSecundumSpecies ∧
    (M.modusMotusSacramentalis = CausalitasModus.perAccidens ∧
     M.modusMotusSacramentalis ≠ CausalitasModus.perSe) ∧
    M.corpusChristiImmobileInCaelo ∧
    (¬ M.predMotusChristi.simpliciter M.corpusChristiVerum ∧
     M.predMotusChristi.secundumQuid RespectusQ76Q78.quoadMotumSpecierumPerAccidens M.corpusChristiVerum) ∧
    ¬ M.predMotusChristi.secundumQuid RespectusQ76Q78.quoadMotumPerSe M.corpusChristiVerum ∧
    M.sedContraHold id_III_q76_a6 1 ∧
    ¬ M.obiectioHold id_III_q76_a6 1 ∧
    ¬ M.obiectioHold id_III_q76_a6 2 ∧
    ¬ M.obiectioHold id_III_q76_a6 3 := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hR, hD⟩, _, _, _, _, _, h6, _⟩
  rcases h6 with ⟨hNotPerSe, hPerAcc, hModEq, hModNe, hImmob, hNotSimp, hSecAcc, hNotSecPerSe, _hResp, hSC, e1, e2, e3⟩
  exact ⟨hIP2, hNotPerSe, hPerAcc, ⟨hModEq, hModNe⟩, hImmob,
         distinguo_simpliciter_secundumQuid M.predMotusChristi M.corpusChristiVerum
           RespectusQ76Q78.quoadMotumSpecierumPerAccidens hNotSimp hSecAcc,
         hNotSecPerSe, hSC,
         (hD id_III_q76_a6 1 1 e1).2,
         (hR id_III_q76_a6 2 2 e2).2,
         (hR id_III_q76_a6 3 3 e3).2⟩

/--
@provenance st_id="III.q76.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "Substantia", "Natura", "Sacramentum"]
@english_summary "Whether the body of Christ, as it is in this sacrament, can be seen by any eye, at least by a glorified one. Proves via IP-0763 that no bodily eye, even glorified, can perceive Christ's body present per modum substantiae; it is seen solely by the intellectual eye, refuting all three objections."
-/
theorem thm_III_q76_a7 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0763_obiectum_visus_et_species_sine_subiecto ∧
    ¬ M.corpusChristiSubSacramentoVideturOculoCorporali ∧
    ¬ M.corpusChristiSubSacramentoVideturOculoGlorificato ∧
    M.corpusChristiSubSacramentoVideturOculoIntellectivo ∧
    M.oculusCorporalisVidetTantumAccidentiaExteriora ∧
    M.mediumCognitivum.quodIntelligitur ≠ M.mediumCognitivum.quoIntelligitur ∧
    M.sedContraHold id_III_q76_a7 1 ∧
    ¬ M.obiectioHold id_III_q76_a7 1 ∧
    ¬ M.obiectioHold id_III_q76_a7 2 ∧
    ¬ M.obiectioHold id_III_q76_a7 3 := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨hR, _⟩, _, _, _, _, _, _, h7, _⟩
  rcases h7 with ⟨hNotCorp, hNotGlor, hIntel, hAccExt, hMed, _hResp, hSC, e1, e2, e3⟩
  exact ⟨hIP3, hNotCorp, hNotGlor, hIntel, hAccExt, hMed, hSC,
         (hR id_III_q76_a7 1 1 e1).2,
         (hR id_III_q76_a7 2 2 e2).2,
         (hR id_III_q76_a7 3 3 e3).2⟩

/--
@provenance st_id="III.q76.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "Accidens", "Sacramentum", "PerAccidens"]
@english_summary "Whether Christ's body is truly there when flesh or a child appears miraculously in this sacrament. Proves via IP-0763 that Christ's true body remains present while the apparition occurs either by ocular immutation or miraculously formed exterior species, distinguishing OBJ_2 in RES_2 and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q76_a8 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0763_obiectum_visus_et_species_sine_subiecto ∧
    M.verumCorpusChristiRemanetInApparitioneMiraculosa ∧
    (M.modusApparitionisValet ModusApparitionisMiraculosae.immutatioOculiVidentis ∨
     M.modusApparitionisValet ModusApparitionisMiraculosae.formatioSpecieiExteriorisMiraculosa) ∧
    ¬ M.modusApparitionisValet ModusApparitionisMiraculosae.conversioSubstantiaeChristiInCarnem ∧
    ¬ M.speciesSacramentalesPropriaeTollunturInApparitione ∧
    (¬ M.predApparitioMiraculosa.simpliciter M.corpusChristiVerum ∧
     M.predApparitioMiraculosa.secundumQuid RespectusQ76Q78.quoadSpeciemMiraculosamExteriorem M.corpusChristiVerum) ∧
    M.sedContraHold id_III_q76_a8 1 ∧
    ¬ M.obiectioHold id_III_q76_a8 1 ∧
    ¬ M.obiectioHold id_III_q76_a8 2 ∧
    ¬ M.obiectioHold id_III_q76_a8 3 := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨hR, hD⟩, _, _, _, _, _, _, _, h8, _⟩
  rcases h8 with ⟨hRem, hMod, hNotConv, hNotToll, hNotSimp, hSecMir, _hNotSecProp, _hResp, hSC, e1, e2, e3⟩
  exact ⟨hIP3, hRem, hMod, hNotConv, hNotToll,
         distinguo_simpliciter_secundumQuid M.predApparitioMiraculosa M.corpusChristiVerum
           RespectusQ76Q78.quoadSpeciemMiraculosamExteriorem hNotSimp hSecMir,
         hSC,
         (hR id_III_q76_a8 1 1 e1).2,
         (hD id_III_q76_a8 2 2 e2).2,
         (hR id_III_q76_a8 3 3 e3).2⟩

/--
@provenance st_id="III.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Persona", "SanguisChristi", "Virtus"]
@english_summary "Whether this is the form of this sacrament: 'This is My body,' and 'This is the chalice of My blood'. Proves via IP-0764 that unlike sacraments perfected in use, the Eucharist is perfected in the consecration of matter by Christ's words spoken ex persona Christi, refuting all four objections."
-/
theorem thm_III_q78_a1 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0764_virtus_instrumentalis_verborum ∧
    M.formaEucharistiaeEstVerbaConsecrationis ∧
    M.formaConsecrationisPanisEstHocEstCorpusMeum ∧
    M.formaConsecrationisViniEstHicEstCalixSanguinisMei ∧
    M.sacramentumPerficiturInConsecrationeNonTantumInUsu ∧
    M.verbaProferunturExPersonaChristi ∧
    M.sedContraHold id_III_q78_a1 1 ∧
    ¬ M.obiectioHold id_III_q78_a1 1 ∧
    ¬ M.obiectioHold id_III_q78_a1 2 ∧
    ¬ M.obiectioHold id_III_q78_a1 3 ∧
    ¬ M.obiectioHold id_III_q78_a1 4 := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, ⟨hR, _⟩, _, _, _, _, _, _, _, _, h9, _⟩
  rcases h9 with ⟨hForm, hPan, hVin, hPerf, hPers, _hResp, hSC, e1, e2, e3, e4⟩
  exact ⟨hIP4, hForm, hPan, hVin, hPerf, hPers, hSC,
         (hR id_III_q78_a1 1 1 e1).2,
         (hR id_III_q78_a1 2 2 e2).2,
         (hR id_III_q78_a1 3 3 e3).2,
         (hR id_III_q78_a1 4 4 e4).2⟩

/--
@provenance st_id="III.q78.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Conveniens", "Substantia", "Sacramentum", "Esse"]
@english_summary "Whether this is the proper form for the consecration of the bread: 'This is My body'. Proves via IP-0765 that this form fittingly and completely signifies the conversion of bread into Christ's body in the present tense, refuting all five objections."
-/
theorem thm_III_q78_a2 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0765_enuntiatio_factiva_et_instantaneitas ∧
    M.formaPanisConveniens ∧
    M.ordoModalis.conveniens M.formaPanisConveniens ∧
    M.significatioConversionisPanisCompleta ∧
    ¬ M.particulaEnimDeEssentiaFormaePanis ∧
    M.verbumSubstantivumEstSignificatPraesens ∧
    M.sedContraHold id_III_q78_a2 1 ∧
    ¬ M.obiectioHold id_III_q78_a2 1 ∧
    ¬ M.obiectioHold id_III_q78_a2 2 ∧
    ¬ M.obiectioHold id_III_q78_a2 3 ∧
    ¬ M.obiectioHold id_III_q78_a2 4 ∧
    ¬ M.obiectioHold id_III_q78_a2 5 := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, ⟨hR, _⟩, _, _, _, _, _, _, _, _, _, h10, _⟩
  rcases h10 with ⟨hConv, hModConv, hComp, hNotEnim, hPraes, _hResp, hSC, e1, e2, e3, e4, e5⟩
  exact ⟨hIP5, hConv, hModConv, hComp, hNotEnim, hPraes, hSC,
         (hR id_III_q78_a2 1 1 e1).2,
         (hR id_III_q78_a2 2 2 e2).2,
         (hR id_III_q78_a2 3 3 e3).2,
         (hR id_III_q78_a2 4 4 e4).2,
         (hR id_III_q78_a2 5 5 e5).2⟩

/--
@provenance st_id="III.q78.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Conveniens", "SanguisChristi", "Sacramentum", "Virtus"]
@english_summary "Whether this is the proper form for the consecration of the wine: 'This is the chalice of My blood,' etc. Proves via IP-0765 that the form is fitting, distinguishing metonymic calix (RES_1 -> OBJ_1) and Passion-effect clauses (RES_3 -> OBJ_3) and refuting OBJ_2 and OBJ_4..9."
-/
theorem thm_III_q78_a3 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0765_enuntiatio_factiva_et_instantaneitas ∧
    M.formaViniConveniens ∧
    M.ordoModalis.conveniens M.formaViniConveniens ∧
    M.calixSignificatContentumPerMetonymiam ∧
    M.parsEssentialisFormaeVini ∧
    M.clausulaeAdditaeExplicantEffectumPassionis ∧
    (¬ M.predFormaCalicis.simpliciter M.formaVini ∧
     M.predFormaCalicis.secundumQuid RespectusQ76Q78.quoadContinensProContento M.formaVini) ∧
    (¬ M.predClausulaeVini.simpliciter M.formaVini ∧
     M.predClausulaeVini.secundumQuid RespectusQ76Q78.quoadExpositionemEffectusEtPassionis M.formaVini) ∧
    M.sedContraHold id_III_q78_a3 1 ∧
    ¬ M.obiectioHold id_III_q78_a3 1 ∧
    ¬ M.obiectioHold id_III_q78_a3 2 ∧
    ¬ M.obiectioHold id_III_q78_a3 3 ∧
    ¬ M.obiectioHold id_III_q78_a3 4 ∧
    ¬ M.obiectioHold id_III_q78_a3 5 ∧
    ¬ M.obiectioHold id_III_q78_a3 6 ∧
    ¬ M.obiectioHold id_III_q78_a3 7 ∧
    ¬ M.obiectioHold id_III_q78_a3 8 ∧
    ¬ M.obiectioHold id_III_q78_a3 9 := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, ⟨hR, hD⟩, _, _, _, _, _, _, _, _, _, _, h11, _⟩
  rcases h11 with ⟨hConv, hModConv, hMet, hEss, hClaus, hNotSimpCal, hSecCal, hNotSimpCl, hSecCl,
                   _hResp, hSC, e1, e2, e3, e4, e5, e6, e7, e8, e9⟩
  exact ⟨hIP5, hConv, hModConv, hMet, hEss, hClaus,
         distinguo_simpliciter_secundumQuid M.predFormaCalicis M.formaVini
           RespectusQ76Q78.quoadContinensProContento hNotSimpCal hSecCal,
         distinguo_simpliciter_secundumQuid M.predClausulaeVini M.formaVini
           RespectusQ76Q78.quoadExpositionemEffectusEtPassionis hNotSimpCl hSecCl,
         hSC,
         (hD id_III_q78_a3 1 1 e1).2,
         (hR id_III_q78_a3 2 2 e2).2,
         (hD id_III_q78_a3 3 3 e3).2,
         (hR id_III_q78_a3 4 4 e4).2,
         (hR id_III_q78_a3 5 5 e5).2,
         (hR id_III_q78_a3 6 6 e6).2,
         (hR id_III_q78_a3 7 7 e7).2,
         (hR id_III_q78_a3 8 8 e8).2,
         (hR id_III_q78_a3 9 9 e9).2⟩

/--
@provenance st_id="III.q78.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Sacramentum", "Persona", "PerSe"]
@english_summary "Whether in the aforesaid words of the forms there be any created power which causes the consecration. Proves via IP-0764 that the words spoken ex persona Christi possess a real, created, transient instrumental power derived from Christ's divinity, refuting all three objections."
-/
theorem thm_III_q78_a4 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0764_virtus_instrumentalis_verborum ∧
    M.virtusCreataInstrumentalisInVerbisFormae ∧
    (M.virtusVerborumModus = ModusCausalitatisSacramentalis.causaInstrumentalis ∧
     M.virtusVerborumModus ≠ ModusCausalitatisSacramentalis.causaPrincipalis) ∧
    M.virtusInVerbisDerivaturADivinitateChristi ∧
    ¬ M.verbaSuntTantumSignaNudaSineVirtute ∧
    M.virtusInVerbisTransitCumProlatione ∧
    M.sedContraHold id_III_q78_a4 1 ∧
    ¬ M.obiectioHold id_III_q78_a4 1 ∧
    ¬ M.obiectioHold id_III_q78_a4 2 ∧
    ¬ M.obiectioHold id_III_q78_a4 3 := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, ⟨hR, _⟩, _, _, _, _, _, _, _, _, _, _, _, h12, _⟩
  rcases h12 with ⟨hVirt, hModEq, hModNe, hDiv, hNotNuda, hTrans, _hResp, hSC, e1, e2, e3⟩
  exact ⟨hIP4, hVirt, ⟨hModEq, hModNe⟩, hDiv, hNotNuda, hTrans, hSC,
         (hR id_III_q78_a4 1 1 e1).2,
         (hR id_III_q78_a4 2 2 e2).2,
         (hR id_III_q78_a4 3 3 e3).2⟩

/--
@provenance st_id="III.q78.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "Sacramentum", "Esse", "SecundumSe"]
@english_summary "Whether the aforesaid expressions are true. Proves via IP-0765 that the consecratory locutions are true as enuntiationes factivae causing what they signify at the final instant of utterance, with hoc demonstrating the indeterminate substance beneath the species, refuting all three objections."
-/
theorem thm_III_q78_a5 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0765_enuntiatio_factiva_et_instantaneitas ∧
    M.locutionesConsecrationisSuntVerae ∧
    M.modusLocutionisEst ModusLocutionisVeritatis.enuntiatioFactivaVeritatis ∧
    ¬ M.modusLocutionisEst ModusLocutionisVeritatis.figuraAutTropusTantum ∧
    ¬ M.modusLocutionisEst ModusLocutionisVeritatis.falsaVelSineSensu ∧
    M.pronomenHocDemonstratSubstantiamIndeterminate ∧
    ¬ M.veritasLocutionisPraeceditUltimumInstans ∧
    M.veritasEfficiturInUltimoInstantiProlationis ∧
    M.sedContraHold id_III_q78_a5 1 ∧
    ¬ M.obiectioHold id_III_q78_a5 1 ∧
    ¬ M.obiectioHold id_III_q78_a5 2 ∧
    ¬ M.obiectioHold id_III_q78_a5 3 := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, ⟨hR, _⟩, _, _, _, _, _, _, _, _, _, _, _, _, h13, _⟩
  rcases h13 with ⟨hVerae, hFact, hNotFig, hNotFals, hHoc, hNotPraec, hUlt, _hResp, hSC, e1, e2, e3⟩
  exact ⟨hIP5, hVerae, hFact, hNotFig, hNotFals, hHoc, hNotPraec, hUlt, hSC,
         (hR id_III_q78_a5 1 1 e1).2,
         (hR id_III_q78_a5 2 2 e2).2,
         (hR id_III_q78_a5 3 3 e3).2⟩

/--
@provenance st_id="III.q78.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Sacramentum", "Intentio", "SecundumSe"]
@english_summary "Whether the form of the consecration of the bread accomplishes its effect before the form of the consecration of the wine. Proves via IP-0765 that each form achieves its own instantaneous conversion upon completion without awaiting the other, distinguishing OBJ_2 in RES_2 and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q78_a6 (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState)
    (hB : RespondeoBody M) :
    M.ip.ip_0765_enuntiatio_factiva_et_instantaneitas ∧
    M.formaPanisConsecratAnteFormamVini ∧
    M.unaquaequeFormaHabetPropriamVirtutemInstantaneam ∧
    ¬ M.formaPanisExpectatFormamViniAdSuumEffectum ∧
    M.ambaeFormaePertinentAdIntegritatemSacrificii ∧
    (¬ M.predEffectusPriorPanis.simpliciter M.formaPanis ∧
     M.predEffectusPriorPanis.secundumQuid RespectusQ76Q78.quoadEffectumPropriumInstantaneum M.formaPanis) ∧
    ¬ M.predEffectusPriorPanis.secundumQuid RespectusQ76Q78.quoadIntegritatemSacramenti M.formaPanis ∧
    M.sedContraHold id_III_q78_a6 1 ∧
    ¬ M.obiectioHold id_III_q78_a6 1 ∧
    ¬ M.obiectioHold id_III_q78_a6 2 ∧
    ¬ M.obiectioHold id_III_q78_a6 3 := by
  rcases hB with ⟨⟨_, _, _, _, hIP5⟩, ⟨hR, hD⟩, _, _, _, _, _, _, _, _, _, _, _, _, _, h14⟩
  rcases h14 with ⟨hAnte, hProp, hNotExp, hInteg, hNotSimp, hSecEff, hNotSecInt, _hResp, hSC, e1, e2, e3⟩
  exact ⟨hIP5, hAnte, hProp, hNotExp, hInteg,
         distinguo_simpliciter_secundumQuid M.predEffectusPriorPanis M.formaPanis
           RespectusQ76Q78.quoadEffectumPropriumInstantaneum hNotSimp hSecEff,
         hNotSecInt, hSC,
         (hR id_III_q78_a6 1 1 e1).2,
         (hD id_III_q78_a6 2 2 e2).2,
         (hR id_III_q78_a6 3 3 e3).2⟩

/-! ### Cluster-Level Doctrinal Synthesis & Cosmology-Isolation Theorems -/

/-- **Doctrinal Synthesis (`III.q76`)**: Unites real concomitance (`IP-0761`), presence *per
modum substantiae* (`IP-0762`), non-local immobility, and bodily invisibility (`IP-0763`)
across all 8 articles of Question 76. -/
theorem doctrina_III_q76_modus_existentiae
    (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) (hB : RespondeoBody M) :
    M.totusChristusSubSacramento ∧
    M.totusChristusSubUtraqueSpecie SpeciesEucharistica.speciesPanis ∧
    M.totusChristusSubUtraqueSpecie SpeciesEucharistica.speciesVini ∧
    M.totusChristusSubQualibetParteSpecierum ∧
    M.dimensioCorporisChristiTotaInSacramento ∧
    ¬ M.corpusChristiInSacramentoLocaliter ∧
    ¬ M.corpusChristiMoveturPerSe ∧
    ¬ M.corpusChristiSubSacramentoVideturOculoCorporali ∧
    M.verumCorpusChristiRemanetInApparitioneMiraculosa := by
  have h1 := thm_III_q76_a1 M hB
  have h2 := thm_III_q76_a2 M hB
  have h3 := thm_III_q76_a3 M hB
  have h4 := thm_III_q76_a4 M hB
  have h5 := thm_III_q76_a5 M hB
  have h6 := thm_III_q76_a6 M hB
  have h7 := thm_III_q76_a7 M hB
  have h8 := thm_III_q76_a8 M hB
  exact ⟨h1.2.1, h2.2.1, h2.2.2.1, h3.2.1, h4.2.1, h5.2.1, h6.2.1, h7.2.1, h8.2.1⟩

/-- **Doctrinal Synthesis (`III.q78`)**: Unites the sacramental words of consecration,
created instrumental verbal power (`IP-0764`), factitive truth at the final instant, and
independent bread-first efficacy (`IP-0765`) across all 6 articles of Question 78. -/
theorem doctrina_III_q78_forma_eucharistiae
    (M : III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState) (hB : RespondeoBody M) :
    M.formaEucharistiaeEstVerbaConsecrationis ∧
    M.formaPanisConveniens ∧
    M.formaViniConveniens ∧
    M.virtusCreataInstrumentalisInVerbisFormae ∧
    M.locutionesConsecrationisSuntVerae ∧
    M.formaPanisConsecratAnteFormamVini := by
  have h1 := thm_III_q78_a1 M hB
  have h2 := thm_III_q78_a2 M hB
  have h3 := thm_III_q78_a3 M hB
  have h4 := thm_III_q78_a4 M hB
  have h5 := thm_III_q78_a5 M hB
  have h6 := thm_III_q78_a6 M hB
  exact ⟨h1.2.1, h2.2.1, h3.2.1, h4.2.1, h5.2.1, h6.2.1⟩

/-- **Cosmology-Isolation Witness**: `defaultIP` satisfies all five core bridge premises
(`IP-0761`..`IP-0765`) without `PhysicalCosmology`, whereas `IP-PHYS-0761` holds under
`AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem doctrina_independent_of_physical_cosmology :
    (defaultIP.ip_0761_concomitantia_realis_vs_vis_sacramenti ∧
     defaultIP.ip_0762_modus_substantiae_vs_quantitatis ∧
     defaultIP.ip_0763_obiectum_visus_et_species_sine_subiecto ∧
     defaultIP.ip_0764_virtus_instrumentalis_verborum ∧
     defaultIP.ip_0765_enuntiatio_factiva_et_instantaneitas) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.ip_phys_0761_no_essential_cosmology_dependency
        ModernDetachedCosmology detachedPhysIP :=
  eucharistic_ip_independent_of_physical_cosmology

/-! ### Static Cluster *Disputatio* Census -/

/-- Exact 14-article *Disputatio* census matching the packet (0 non-bijective articles). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q76_a1, 3, 1, 3, true⟩
  , ⟨id_III_q76_a2, 3, 1, 3, true⟩
  , ⟨id_III_q76_a3, 3, 1, 3, true⟩
  , ⟨id_III_q76_a4, 3, 1, 3, true⟩
  , ⟨id_III_q76_a5, 3, 1, 3, true⟩
  , ⟨id_III_q76_a6, 3, 1, 3, true⟩
  , ⟨id_III_q76_a7, 3, 1, 3, true⟩
  , ⟨id_III_q76_a8, 3, 1, 3, true⟩
  , ⟨id_III_q78_a1, 4, 1, 4, true⟩
  , ⟨id_III_q78_a2, 5, 1, 5, true⟩
  , ⟨id_III_q78_a3, 9, 1, 9, true⟩
  , ⟨id_III_q78_a4, 3, 1, 3, true⟩
  , ⟨id_III_q78_a5, 3, 1, 3, true⟩
  , ⟨id_III_q78_a6, 3, 1, 3, true⟩
  ]

/-- Kernel-checked census invariants: 14 articles, 0 non-bijective, 51 objections,
14 *sed contra*, and 51 explicit replies. -/
theorem census_III_Q76_Q78_verificatus :
    censusCluster.length = 14 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 0 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 51 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 14 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 51 := by
  decide

end FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae
