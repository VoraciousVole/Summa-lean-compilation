import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q73_Q74_DeEucharistia

/-!
@cluster "III_Q73_Q74_DeEucharistia"
@part "III"
@articles 14
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Esse", "Simpliciter", "Gratia", "Conveniens", "SanguisChristi", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CorpusChristiVerum", "Ratio", "PerSe"]
@english_summary "Adjudicated formalization of Summa Theologiae III, qq. 73-74 (14 articles): the sacrament of the Eucharist in itself (q. 73: sacramental status as spiritual food, formal-perfective unity across two species, suppositional necessity and reception in voto, threefold temporal signification and multiple names, fitting institution at the Last Supper, and pre-eminence of the Paschal Lamb as comprehensive figure) and its proper matter (q. 74: bread and wine, indeterminate quantity, wheaten bread, unleavened vs. leavened rite, wine of the grape, preceptive mingling of water, non-essentiality of water for validity, and moderate water quantity absorbed into wine's species). Integrates ImplicitPremisesIII_Q73_Q74_DeEucharistia (IP-0731..IP-0735), explicitly models both non-bijective Disputatio articles (III.q73.a4 and III.q73.a6), and remains invariant under PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.III_Q73_Q74_DeEucharistia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q73_Q74_DeEucharistia

/-! ### Support Types & Canonical Article Identifiers -/

/-- Dialectical resolution mode connecting `Respondeo` or `Ad n` replies to objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  deriving DecidableEq, Repr

/-- Target node kind inside an article's *Disputatio* graph (`OBJ_i` or `SC_k`). -/
inductive TargetDisputationis where
  | obj (index : Nat)
  | sc  (index : Nat)
  deriving DecidableEq, Repr

/-- Directed edge in an article's many-to-many *Disputatio* resolution graph. -/
structure NexusDisputationis where
  articulus : ArticulusId
  target    : TargetDisputationis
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

/-- Qualification respects (`secundum quid`) used across `ST III, qq. 73–74` *distinguo* replies. -/
inductive RespectusEucharisticus where
  | quoadPerfectionemIntrinsecam
  | quoadPerfectionemExAlimento
  | quoadVirtutemCorporisChristi
  | quoadSacrumAbsoluteInConsecratione
  | quoadPluralitatemMaterialem
  | quoadUnitatemFormalemEtPerfectivam
  | quoadNecessitatemAdConsummatumFinem
  | quoadRitumEtCongruentiam
  | quoadNecessitatemSacramentiSimpliciter
  | quoadSignificationemEffectusPassionis
  deriving DecidableEq, Repr

/-- Traditional liturgical and theological names of the Eucharist (`III.q73.a4`). -/
inductive NomenEucharistiae where
  | sacrificium
  | hostia
  | communio
  | synaxis
  | viaticum
  | eucharistia
  | metalepsis
  deriving DecidableEq, Repr

/-- Threefold temporal reference underlying the Eucharist's names (`III.q73.a4`). -/
inductive TempusSignificationis where
  | praeteritumPassio
  | praesensUnitasEcclesiae
  | futurumFruitioDivina
  deriving DecidableEq, Repr

/-- Old Testament typological figures compared in `III.q73.a6`. -/
inductive FiguraEucharistiae where
  | agnusPaschalis
  | oblatioMelchisedech
  | sacrificiumExpiationis
  | manna
  deriving DecidableEq, Repr

/-- Bread and grain candidates examined in `III.q74.a3`–`a4`. -/
inductive GenusPanis where
  | triticeusAzymus
  | triticeusFermentatus
  | hordeaceus
  | speltaVelMilium
  | totaliterCorruptus
  deriving DecidableEq, Repr

/-- Liquid candidates examined in `III.q74.a5`–`a8`. -/
inductive GenusLiquoris where
  | vinumDeVite
  | mustum
  | acetum
  | agresta
  | liquorAliusExFructibus
  | aquaNaturalis
  | aquaRosacea
  deriving DecidableEq, Repr

/-- Canonical register tag shared across the cluster (`S4_SACRAMENTAL`). -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Canonical `ArticulusId` constants for `ST III, qq. 73–74` (14 articles). -/
abbrev id_III_q73_a1 : ArticulusId := ⟨"III.q73.a1"⟩
abbrev id_III_q73_a2 : ArticulusId := ⟨"III.q73.a2"⟩
abbrev id_III_q73_a3 : ArticulusId := ⟨"III.q73.a3"⟩
abbrev id_III_q73_a4 : ArticulusId := ⟨"III.q73.a4"⟩
abbrev id_III_q73_a5 : ArticulusId := ⟨"III.q73.a5"⟩
abbrev id_III_q73_a6 : ArticulusId := ⟨"III.q73.a6"⟩
abbrev id_III_q74_a1 : ArticulusId := ⟨"III.q74.a1"⟩
abbrev id_III_q74_a2 : ArticulusId := ⟨"III.q74.a2"⟩
abbrev id_III_q74_a3 : ArticulusId := ⟨"III.q74.a3"⟩
abbrev id_III_q74_a4 : ArticulusId := ⟨"III.q74.a4"⟩
abbrev id_III_q74_a5 : ArticulusId := ⟨"III.q74.a5"⟩
abbrev id_III_q74_a6 : ArticulusId := ⟨"III.q74.a6"⟩
abbrev id_III_q74_a7 : ArticulusId := ⟨"III.q74.a7"⟩
abbrev id_III_q74_a8 : ArticulusId := ⟨"III.q74.a8"⟩

/-! ### Canonical Carrier State (`III_Q73_Q74_DeEucharistiaState`) -/

/--
@provenance st_id="III.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CorpusChristiVerum", "SanguisChristi", "Simpliciter", "SecundumQuid", "PerSe", "Ratio"]
@english_summary "Open canonical carrier state for ST III, qq. 73-74 (14 articles). All substantive doctrinal constraints, implicit bridge premises, and Disputatio soundness laws reside in RespondeoBody so a separate Verifier can instantiate Ω₀ and flip individual fields for counterfeit-satisfiable mutants."
-/
structure III_Q73_Q74_DeEucharistiaState where
  -- Explicit isolated Scholastic/Aristotelian/Patristic bridge premises (`IP-0731`..`IP-0735`)
  ip : ImplicitPremisesIII_Q73_Q74_DeEucharistia
  -- Kernel ontological, modal, distinction, and sacramental anchors
  U                      : Type
  ontologia              : OntologiaPrima U
  ordoModalis            : OrdoModalis
  distinctioConceptualis : DistinctioReEtRatione Ratio
  triplexEucharistia     : TriplexSacramentum Ratio Ratio Ratio
  statusPanis            : StatusConsecrationis U
  statusVini             : StatusConsecrationis U
  -- Designated subjects and concept-locked witnesses
  eucharistia            : U
  baptismus              : U
  confirmatio            : U
  aquaAdmixta            : U
  naturaPanisTriticei    : Natura U
  esseSacramenti         : Esse U
  ratioEucharistiae      : Ratio
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predPerfectioSacramenti : QualifiedPred U RespectusEucharisticus
  predEfficaciaSpecierum  : QualifiedPred U RespectusEucharisticus
  predPerfectioInCons     : QualifiedPred U RespectusEucharisticus
  predUnitasSacramenti    : QualifiedPred U RespectusEucharisticus
  predNecessitasRitus     : QualifiedPred GenusPanis RespectusEucharisticus
  predNecessitasAquae     : QualifiedPred GenusLiquoris RespectusEucharisticus
  -- Question 73, Article 1: Eucharist as sacrament
  eucharistiaEstSacramentum              : Prop
  ordinaturAdAlimentumSpirituale         : Prop
  vitaSpiritualisConformaturCorporali    : Prop
  perficiturInConsecrationeMateriae      : Prop
  perficiturInUsuMateriae                : Prop
  continetChristumSacrumAbsolute         : Prop
  speciesOperanturVirtuteCorporisChristi : Prop
  speciesOperanturExSe                   : Prop
  resEtSacramentumInMateria              : Prop
  resTantumInSuscipiente                 : Prop
  -- Question 73, Article 2: One sacrament formally and perfectively, many materially
  eucharistiaUnumFormaliterEtPerfective  : Prop
  eucharistiaPluraMaterialiter           : Prop
  eucharistiaPluraFormaliter             : Prop
  refectioExCiboEtPotu                   : Prop
  -- Question 73, Article 3: Necessity for salvation
  resSacramentiNecessariaAdSalutem       : Prop
  potestHaberiInVotoAnteReceptionem      : Prop
  baptismusPrincipiumVitaeSpiritualis    : Prop
  eucharistiaConsummatioEtFinis          : Prop
  parvuliBaptizatiOrdinanturAdEucharistiam : Prop
  parvuliNonBaptizatiHabentBaptismumInVoto : Prop
  necessariaEodemModoAcBaptismus         : Prop
  -- Question 73, Article 4 [NON-BIJ]: Threefold signification and multiple names
  habetTriplicemSignificationem          : Prop
  nomenSignificat                        : NomenEucharistiae → TempusSignificationis → Prop
  eademResDiversaeRationes               : NomenEucharistiae → NomenEucharistiae → Prop
  -- Question 73, Article 5: Fitting institution at the Last Supper
  institutaInCenaNovissima               : Prop
  institutioConvenientissima             : Prop
  successitAgnoPaschali                  : Prop
  memorialePassionisInFuturum            : Prop
  ordoIntentionisPraecedit               : Prop
  potuitInstituiAnteIncarnationem        : Prop
  -- Question 73, Article 6 [NON-BIJ]: Chief figure (Paschal Lamb)
  figuraPraecipuaStrati                  : FiguraEucharistiae → Ratio → Prop
  agnusPaschalisRepraesentatOmniaTria    : Prop
  agnusPaschalisEstPraecipuaFigura       : Prop
  figuraConfertVeritatemGratiae          : FiguraEucharistiae → Prop
  -- Question 74, Article 1: Matter is bread and wine
  panisEtVinumPropriaMateria             : Prop
  institutumSubSpeciePanisEtVini         : Prop
  significatSeparationemCorporisEtSanguinis : Prop
  significatUnitatemEcclesiaeExMultis    : Prop
  materiaExCaseoVelSanguineVelAquaSola   : Prop
  -- Question 74, Article 2: Indeterminate quantity of matter
  requiriturDeterminataQuantitasMateriae : Prop
  ordinaturAdUsumFideliumAbsolute        : Prop
  numerusFideliumDeterminatus            : Prop
  intentioPravaTollitConsecrationem      : Prop
  -- Question 74, Article 3: Wheaten bread
  panisValidus                           : GenusPanis → Prop
  admixtioModicaMutatSpeciem             : Prop
  corruptioTotalisTollitValorem          : Prop
  -- Question 74, Article 4: Unleavened vs. leavened bread
  azymumNecessariumAdValoremSacramenti   : Prop
  necessitasPraeceptiRitusEcclesiae      : Prop
  consuetudoAzymorumRationabilior        : Prop
  consuetudoGraecorumRationabilis        : Prop
  -- Question 74, Article 5: Wine of the grape
  vinumValidum                           : GenusLiquoris → Prop
  mustumProhibitumExtraNecessitatem      : Prop
  -- Question 74, Article 6: Water mixed with wine
  aquaAdmiscendaVinoExPraecepto          : Prop
  significatUnionemPopuliCumChristo      : Prop
  significatFluxumExLatereChristi        : Prop
  -- Question 74, Article 7: Mixing water not essential to validity
  admixtioAquaeDeNecessitateSacramenti   : Prop
  aquaInFarinaNecessariaAdPanem          : Prop
  -- Question 74, Article 8: Moderate quantity of water
  aquaApponendaInModicaQuantitate        : Prop
  aquaApponendaInMagnaQuantitate         : Prop
  aquaConvertiturInVinumEtVinumInSanguinem : Prop
  excessusAquaeCorrumpitSpeciem          : Prop
  aquaApponendaInIpsaCelebratione        : Prop
  -- Many-to-many *Disputatio* predicates
  obiectioHold   : ArticulusId → Nat → Prop
  sedContraHold  : ArticulusId → Nat → Prop
  respondeoHold  : ArticulusId → Prop
  responsioHold  : ArticulusId → Nat → Prop
  nexusResolvit  : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness linking every `nexusResolvit` edge (including `absorbedInRespondeo`
and many-to-many multi-target `RES -> OBJ` edges) to the corresponding reply and refutation. -/
def DisputatioSound (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, .obj i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, .obj i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i, M.nexusResolvit ⟨a, .obj i, none, ModusResolutionis.absorbedInRespondeo⟩ →
    M.respondeoHold a ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic, Aristotelian, and Patristic implicit premises
`IP-0731..IP-0735`. -/
def ImplicitPremisesActive (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.ip.ip_0731_perfection_unity_and_christic_containment ∧
  M.ip.ip_0732_suppositional_necessity_and_fitting_institution ∧
  M.ip.ip_0733_tripartite_signification_and_typology ∧
  M.ip.ip_0734_specific_matter_and_indeterminate_quantity ∧
  M.ip.ip_0735_validity_vs_preceptive_congruence

/-- `III.q73.a1`: The Eucharist is a sacrament of the New Law, completed in consecration. -/
def Body_III_q73_a1 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.eucharistiaEstSacramentum ∧
  M.ordinaturAdAlimentumSpirituale ∧
  M.vitaSpiritualisConformaturCorporali ∧
  M.perficiturInConsecrationeMateriae ∧
  ¬ M.perficiturInUsuMateriae ∧
  M.continetChristumSacrumAbsolute ∧
  M.speciesOperanturVirtuteCorporisChristi ∧
  ¬ M.speciesOperanturExSe ∧
  M.resEtSacramentumInMateria ∧
  M.resTantumInSuscipiente ∧
  M.triplexEucharistia.sacramentumTantum ≠ M.triplexEucharistia.resEtSacramentum ∧
  M.triplexEucharistia.resEtSacramentum ≠ M.triplexEucharistia.resTantum ∧
  ¬ M.predPerfectioSacramenti.simpliciter M.eucharistia ∧
  M.predPerfectioSacramenti.secundumQuid RespectusEucharisticus.quoadPerfectionemExAlimento M.eucharistia ∧
  ¬ M.predEfficaciaSpecierum.simpliciter M.eucharistia ∧
  M.predEfficaciaSpecierum.secundumQuid RespectusEucharisticus.quoadVirtutemCorporisChristi M.eucharistia ∧
  M.predPerfectioInCons.secundumQuid RespectusEucharisticus.quoadSacrumAbsoluteInConsecratione M.eucharistia ∧
  M.respondeoHold id_III_q73_a1 ∧
  M.sedContraHold id_III_q73_a1 1 ∧
  M.nexusResolvit ⟨id_III_q73_a1, .obj 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a1, .obj 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a1, .obj 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q73.a2`: The Eucharist is formally and perfectively one sacrament, materially many. -/
def Body_III_q73_a2 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.eucharistiaUnumFormaliterEtPerfective ∧
  M.eucharistiaPluraMaterialiter ∧
  ¬ M.eucharistiaPluraFormaliter ∧
  M.refectioExCiboEtPotu ∧
  M.predUnitasSacramenti.simpliciter M.eucharistia ∧
  M.predUnitasSacramenti.secundumQuid RespectusEucharisticus.quoadPluralitatemMaterialem M.eucharistia ∧
  M.respondeoHold id_III_q73_a2 ∧
  M.sedContraHold id_III_q73_a2 1 ∧
  M.nexusResolvit ⟨id_III_q73_a2, .obj 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a2, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q73.a3`: Suppositional necessity of the Eucharist and sufficiency *in voto*. -/
def Body_III_q73_a3 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.resSacramentiNecessariaAdSalutem ∧
  M.potestHaberiInVotoAnteReceptionem ∧
  M.baptismusPrincipiumVitaeSpiritualis ∧
  M.eucharistiaConsummatioEtFinis ∧
  M.parvuliBaptizatiOrdinanturAdEucharistiam ∧
  ¬ M.parvuliNonBaptizatiHabentBaptismumInVoto ∧
  ¬ M.necessariaEodemModoAcBaptismus ∧
  M.ordoModalis.necessariumExSuppositione M.potestHaberiInVotoAnteReceptionem ∧
  ¬ M.ordoModalis.necessariumAbsolute M.necessariaEodemModoAcBaptismus ∧
  M.respondeoHold id_III_q73_a3 ∧
  M.sedContraHold id_III_q73_a3 1 ∧
  M.nexusResolvit ⟨id_III_q73_a3, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a3, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a3, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q73.a4` [NON-BIJ]: Threefold temporal signification and many-to-many `RES_2 -> OBJ_1..3`. -/
def Body_III_q73_a4 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.habetTriplicemSignificationem ∧
  M.nomenSignificat NomenEucharistiae.sacrificium TempusSignificationis.praeteritumPassio ∧
  M.nomenSignificat NomenEucharistiae.hostia TempusSignificationis.praeteritumPassio ∧
  M.nomenSignificat NomenEucharistiae.communio TempusSignificationis.praesensUnitasEcclesiae ∧
  M.nomenSignificat NomenEucharistiae.synaxis TempusSignificationis.praesensUnitasEcclesiae ∧
  M.nomenSignificat NomenEucharistiae.viaticum TempusSignificationis.futurumFruitioDivina ∧
  M.nomenSignificat NomenEucharistiae.eucharistia TempusSignificationis.futurumFruitioDivina ∧
  M.nomenSignificat NomenEucharistiae.metalepsis TempusSignificationis.futurumFruitioDivina ∧
  M.eademResDiversaeRationes NomenEucharistiae.sacrificium NomenEucharistiae.communio ∧
  M.eademResDiversaeRationes NomenEucharistiae.communio NomenEucharistiae.viaticum ∧
  M.distinctioConceptualis.idemRe M.triplexEucharistia.sacramentumTantum M.triplexEucharistia.sacramentumTantum ∧
  M.distinctioConceptualis.differensRatione M.triplexEucharistia.sacramentumTantum M.triplexEucharistia.resTantum ∧
  M.respondeoHold id_III_q73_a4 ∧
  M.sedContraHold id_III_q73_a4 1 ∧
  M.nexusResolvit ⟨id_III_q73_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a4, .obj 1, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a4, .obj 3, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q73.a5`: Fittingness of Eucharistic institution at the Last Supper. -/
def Body_III_q73_a5 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.institutaInCenaNovissima ∧
  M.institutioConvenientissima ∧
  M.ordoModalis.conveniens M.institutioConvenientissima ∧
  M.successitAgnoPaschali ∧
  M.memorialePassionisInFuturum ∧
  M.ordoIntentionisPraecedit ∧
  ¬ M.potuitInstituiAnteIncarnationem ∧
  M.respondeoHold id_III_q73_a5 ∧
  M.sedContraHold id_III_q73_a5 1 ∧
  M.nexusResolvit ⟨id_III_q73_a5, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a5, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a5, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a5, .obj 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q73.a6` [NON-BIJ]: Paschal Lamb as chief comprehensive figure (`0 RES`, `DirectResp: OBJ_1..3`). -/
def Body_III_q73_a6 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.figuraPraecipuaStrati FiguraEucharistiae.oblatioMelchisedech M.triplexEucharistia.sacramentumTantum ∧
  M.figuraPraecipuaStrati FiguraEucharistiae.sacrificiumExpiationis M.triplexEucharistia.resEtSacramentum ∧
  M.figuraPraecipuaStrati FiguraEucharistiae.manna M.triplexEucharistia.resTantum ∧
  M.agnusPaschalisRepraesentatOmniaTria ∧
  M.agnusPaschalisEstPraecipuaFigura ∧
  ¬ M.figuraConfertVeritatemGratiae FiguraEucharistiae.agnusPaschalis ∧
  M.respondeoHold id_III_q73_a6 ∧
  M.sedContraHold id_III_q73_a6 1 ∧
  (∀ j, ¬ M.responsioHold id_III_q73_a6 j) ∧
  (∀ i j m, ¬ M.nexusResolvit ⟨id_III_q73_a6, .obj i, some j, m⟩) ∧
  M.nexusResolvit ⟨id_III_q73_a6, .obj 1, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a6, .obj 2, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  M.nexusResolvit ⟨id_III_q73_a6, .obj 3, none, ModusResolutionis.absorbedInRespondeo⟩

/-- `III.q74.a1`: Bread and wine as the proper matter of the Eucharist. -/
def Body_III_q74_a1 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.panisEtVinumPropriaMateria ∧
  M.institutumSubSpeciePanisEtVini ∧
  M.significatSeparationemCorporisEtSanguinis ∧
  M.significatUnitatemEcclesiaeExMultis ∧
  ¬ M.materiaExCaseoVelSanguineVelAquaSola ∧
  estTranssubstantiatioVera M.statusPanis ∧
  estTranssubstantiatioVera M.statusVini ∧
  M.respondeoHold id_III_q74_a1 ∧
  M.sedContraHold id_III_q74_a1 1 ∧
  M.nexusResolvit ⟨id_III_q74_a1, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a1, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a1, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q74.a2`: No determinate quantity of bread and wine is required. -/
def Body_III_q74_a2 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  ¬ M.requiriturDeterminataQuantitasMateriae ∧
  M.ordinaturAdUsumFideliumAbsolute ∧
  ¬ M.numerusFideliumDeterminatus ∧
  ¬ M.intentioPravaTollitConsecrationem ∧
  M.respondeoHold id_III_q74_a2 ∧
  M.sedContraHold id_III_q74_a2 1 ∧
  M.nexusResolvit ⟨id_III_q74_a2, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a2, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q74.a3`: Wheaten bread is required as the proper matter. -/
def Body_III_q74_a3 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.panisValidus GenusPanis.triticeusAzymus ∧
  M.panisValidus GenusPanis.triticeusFermentatus ∧
  ¬ M.panisValidus GenusPanis.hordeaceus ∧
  ¬ M.panisValidus GenusPanis.speltaVelMilium ∧
  ¬ M.panisValidus GenusPanis.totaliterCorruptus ∧
  ¬ M.admixtioModicaMutatSpeciem ∧
  M.corruptioTotalisTollitValorem ∧
  M.respondeoHold id_III_q74_a3 ∧
  M.sedContraHold id_III_q74_a3 1 ∧
  M.nexusResolvit ⟨id_III_q74_a3, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a3, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a3, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a3, .obj 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q74.a4`: Unleavened vs. leavened bread (preceptive rite, not essential validity). -/
def Body_III_q74_a4 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  ¬ M.azymumNecessariumAdValoremSacramenti ∧
  M.necessitasPraeceptiRitusEcclesiae ∧
  M.consuetudoAzymorumRationabilior ∧
  M.consuetudoGraecorumRationabilis ∧
  ¬ M.predNecessitasRitus.simpliciter GenusPanis.triticeusAzymus ∧
  M.predNecessitasRitus.secundumQuid RespectusEucharisticus.quoadRitumEtCongruentiam GenusPanis.triticeusAzymus ∧
  M.respondeoHold id_III_q74_a4 ∧
  M.sedContraHold id_III_q74_a4 1 ∧
  M.nexusResolvit ⟨id_III_q74_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a4, .obj 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q74.a5`: Wine from the grape is the sole valid matter for the chalice. -/
def Body_III_q74_a5 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.vinumValidum GenusLiquoris.vinumDeVite ∧
  M.vinumValidum GenusLiquoris.mustum ∧
  M.mustumProhibitumExtraNecessitatem ∧
  ¬ M.vinumValidum GenusLiquoris.acetum ∧
  ¬ M.vinumValidum GenusLiquoris.agresta ∧
  ¬ M.vinumValidum GenusLiquoris.liquorAliusExFructibus ∧
  M.respondeoHold id_III_q74_a5 ∧
  M.sedContraHold id_III_q74_a5 1 ∧
  M.nexusResolvit ⟨id_III_q74_a5, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a5, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a5, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q74.a6`: Water ought to be mixed with the wine in the chalice. -/
def Body_III_q74_a6 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.aquaAdmiscendaVinoExPraecepto ∧
  M.significatUnionemPopuliCumChristo ∧
  M.significatFluxumExLatereChristi ∧
  M.ordoModalis.conveniens M.aquaAdmiscendaVinoExPraecepto ∧
  M.respondeoHold id_III_q74_a6 ∧
  M.sedContraHold id_III_q74_a6 1 ∧
  M.nexusResolvit ⟨id_III_q74_a6, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a6, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a6, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q74.a7`: Mixing water with wine is not essential (*de necessitate sacramenti*). -/
def Body_III_q74_a7 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  ¬ M.admixtioAquaeDeNecessitateSacramenti ∧
  M.aquaInFarinaNecessariaAdPanem ∧
  ¬ M.predNecessitasAquae.simpliciter GenusLiquoris.aquaNaturalis ∧
  M.predNecessitasAquae.secundumQuid RespectusEucharisticus.quoadSignificationemEffectusPassionis GenusLiquoris.aquaNaturalis ∧
  M.predNecessitasAquae.simpliciter GenusLiquoris.vinumDeVite ∧
  M.respondeoHold id_III_q74_a7 ∧
  M.sedContraHold id_III_q74_a7 1 ∧
  M.nexusResolvit ⟨id_III_q74_a7, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a7, .obj 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a7, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q74.a8`: Only a small quantity of water should be added at celebration. -/
def Body_III_q74_a8 (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.aquaApponendaInModicaQuantitate ∧
  ¬ M.aquaApponendaInMagnaQuantitate ∧
  M.aquaConvertiturInVinumEtVinumInSanguinem ∧
  M.excessusAquaeCorrumpitSpeciem ∧
  M.aquaApponendaInIpsaCelebratione ∧
  M.respondeoHold id_III_q74_a8 ∧
  M.sedContraHold id_III_q74_a8 1 ∧
  M.nexusResolvit ⟨id_III_q74_a8, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a8, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q74_a8, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- Restrictive master body conjoining `ImplicitPremisesActive`, `DisputatioSound`, and all 14
article doctrinal bodies for `ST III, qq. 73–74`. -/
def RespondeoBody (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_III_q73_a1 M ∧
  Body_III_q73_a2 M ∧
  Body_III_q73_a3 M ∧
  Body_III_q73_a4 M ∧
  Body_III_q73_a5 M ∧
  Body_III_q73_a6 M ∧
  Body_III_q74_a1 M ∧
  Body_III_q74_a2 M ∧
  Body_III_q74_a3 M ∧
  Body_III_q74_a4 M ∧
  Body_III_q74_a5 M ∧
  Body_III_q74_a6 M ∧
  Body_III_q74_a7 M ∧
  Body_III_q74_a8 M

/-! ### 14 Adjudicated Article Theorems (`III.q73.a1` .. `III.q74.a8`) -/

/--
@provenance st_id="III.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CorpusChristiVerum", "Simpliciter", "SecundumQuid"]
@english_summary "Whether the Eucharist is a sacrament. Proves the Eucharist is a sacrament of the New Law ordained as spiritual food, containing Christ Himself absolutely so that it is completed in consecration rather than use (IP-0731), distinguishing all three objections secundum quid."
-/
theorem thm_III_q73_a1 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0731_perfection_unity_and_christic_containment ∧
    M.eucharistiaEstSacramentum ∧
    M.ordinaturAdAlimentumSpirituale ∧
    M.vitaSpiritualisConformaturCorporali ∧
    M.perficiturInConsecrationeMateriae ∧
    ¬ M.perficiturInUsuMateriae ∧
    M.continetChristumSacrumAbsolute ∧
    M.speciesOperanturVirtuteCorporisChristi ∧
    ¬ M.speciesOperanturExSe ∧
    M.resEtSacramentumInMateria ∧
    M.resTantumInSuscipiente ∧
    (¬ M.predPerfectioSacramenti.simpliciter M.eucharistia ∧
     M.predPerfectioSacramenti.secundumQuid RespectusEucharisticus.quoadPerfectionemExAlimento M.eucharistia) ∧
    (¬ M.predEfficaciaSpecierum.simpliciter M.eucharistia ∧
     M.predEfficaciaSpecierum.secundumQuid RespectusEucharisticus.quoadVirtutemCorporisChristi M.eucharistia) ∧
    M.sedContraHold id_III_q73_a1 1 ∧
    ¬ M.obiectioHold id_III_q73_a1 1 ∧
    ¬ M.obiectioHold id_III_q73_a1 2 ∧
    ¬ M.obiectioHold id_III_q73_a1 3 := by
  rcases hB with ⟨hIP, hDisp, h73_1, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨_, hDist, _⟩
  rcases h73_1 with ⟨hSac, hAlim, hConf, hCons, hNotUsu, hAbs, hVirt, hNotExSe, hInMat, hInSusc, _, _,
    hNS1, hSQ1, hNS2, hSQ2, _, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hSac, hAlim, hConf, hCons, hNotUsu, hAbs, hVirt, hNotExSe, hInMat, hInSusc,
         distinguo_simpliciter_secundumQuid M.predPerfectioSacramenti M.eucharistia
           RespectusEucharisticus.quoadPerfectionemExAlimento hNS1 hSQ1,
         distinguo_simpliciter_secundumQuid M.predEfficaciaSpecierum M.eucharistia
           RespectusEucharisticus.quoadVirtutemCorporisChristi hNS2 hSQ2,
         hSC,
         (hDist id_III_q73_a1 1 1 hE1).2,
         (hDist id_III_q73_a1 2 2 hE2).2,
         (hDist id_III_q73_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q73.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Simpliciter", "SecundumQuid", "Esse", "Ratio"]
@english_summary "Whether the Eucharist is one sacrament or several. Proves via teleological perfection unity (IP-0731) that the Eucharist is formally and perfectively one sacrament of spiritual refreshment though materially twofold in bread and wine, distinguishing OBJ_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q73_a2 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0731_perfection_unity_and_christic_containment ∧
    M.eucharistiaUnumFormaliterEtPerfective ∧
    M.eucharistiaPluraMaterialiter ∧
    ¬ M.eucharistiaPluraFormaliter ∧
    M.refectioExCiboEtPotu ∧
    M.predUnitasSacramenti.simpliciter M.eucharistia ∧
    M.predUnitasSacramenti.secundumQuid RespectusEucharisticus.quoadPluralitatemMaterialem M.eucharistia ∧
    M.sedContraHold id_III_q73_a2 1 ∧
    ¬ M.obiectioHold id_III_q73_a2 1 ∧
    ¬ M.obiectioHold id_III_q73_a2 2 ∧
    ¬ M.obiectioHold id_III_q73_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, h73_2, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h73_2 with ⟨hUn, hPlMat, hNotPlForm, hRefect, hSimp, hSec, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hUn, hPlMat, hNotPlForm, hRefect, hSimp, hSec, hSC,
         (hDist id_III_q73_a2 1 1 hE1).2,
         (hRef id_III_q73_a2 2 2 hE2).2,
         (hRef id_III_q73_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q73.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["ResTantum", "Sacramentum", "Gratia", "Conveniens"]
@english_summary "Whether the Eucharist is necessary for salvation. Proves its res (ecclesial unity in charity) is necessary for salvation and can be possessed in voto prior to actual reception, distinguishing Eucharistic consummation from Baptismal initiation (IP-0732), refuting all three objections."
-/
theorem thm_III_q73_a3 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0732_suppositional_necessity_and_fitting_institution ∧
    M.resSacramentiNecessariaAdSalutem ∧
    M.potestHaberiInVotoAnteReceptionem ∧
    M.baptismusPrincipiumVitaeSpiritualis ∧
    M.eucharistiaConsummatioEtFinis ∧
    M.parvuliBaptizatiOrdinanturAdEucharistiam ∧
    ¬ M.parvuliNonBaptizatiHabentBaptismumInVoto ∧
    ¬ M.necessariaEodemModoAcBaptismus ∧
    M.ordoModalis.possibile M.potestHaberiInVotoAnteReceptionem ∧
    ¬ M.ordoModalis.necessariumAbsolute M.necessariaEodemModoAcBaptismus ∧
    M.sedContraHold id_III_q73_a3 1 ∧
    ¬ M.obiectioHold id_III_q73_a3 1 ∧
    ¬ M.obiectioHold id_III_q73_a3 2 ∧
    ¬ M.obiectioHold id_III_q73_a3 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, h73_3, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h73_3 with ⟨hRes, hVoto, hBap, hCons, hParvB, hNotParvNB, hNotSame, hSupp, hNotAbs, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP2, hRes, hVoto, hBap, hCons, hParvB, hNotParvNB, hNotSame,
         M.ordoModalis.supp_impl_poss _ hSupp, hNotAbs, hSC,
         (hRef id_III_q73_a3 1 1 hE1).2,
         (hRef id_III_q73_a3 2 2 hE2).2,
         (hRef id_III_q73_a3 3 3 hE3).2⟩

/--
@provenance st_id="III.q73.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Ratio", "Simpliciter"]
@english_summary "Whether this sacrament is suitably called by various names. Proves its threefold temporal signification (Sacrificium/Hostia for the past Passion, Communio/Synaxis for present ecclesial unity, Viaticum/Eucharistia/Metalepsis for future glory) under real identity with distinct rationes (IP-0733), explicitly capturing the non-bijective Disputatio where RES_2 resolves OBJ_1, OBJ_2, and OBJ_3."
-/
theorem thm_III_q73_a4 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0733_tripartite_signification_and_typology ∧
    M.habetTriplicemSignificationem ∧
    M.nomenSignificat NomenEucharistiae.sacrificium TempusSignificationis.praeteritumPassio ∧
    M.nomenSignificat NomenEucharistiae.hostia TempusSignificationis.praeteritumPassio ∧
    M.nomenSignificat NomenEucharistiae.communio TempusSignificationis.praesensUnitasEcclesiae ∧
    M.nomenSignificat NomenEucharistiae.synaxis TempusSignificationis.praesensUnitasEcclesiae ∧
    M.nomenSignificat NomenEucharistiae.viaticum TempusSignificationis.futurumFruitioDivina ∧
    M.nomenSignificat NomenEucharistiae.eucharistia TempusSignificationis.futurumFruitioDivina ∧
    M.nomenSignificat NomenEucharistiae.metalepsis TempusSignificationis.futurumFruitioDivina ∧
    M.eademResDiversaeRationes NomenEucharistiae.sacrificium NomenEucharistiae.communio ∧
    M.nexusResolvit ⟨id_III_q73_a4, .obj 1, some 2, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q73_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q73_a4, .obj 3, some 2, ModusResolutionis.refutedPremise⟩ ∧
    M.responsioHold id_III_q73_a4 1 ∧
    M.responsioHold id_III_q73_a4 2 ∧
    M.responsioHold id_III_q73_a4 3 ∧
    M.sedContraHold id_III_q73_a4 1 ∧
    ¬ M.obiectioHold id_III_q73_a4 1 ∧
    ¬ M.obiectioHold id_III_q73_a4 2 ∧
    ¬ M.obiectioHold id_III_q73_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, h73_4, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h73_4 with ⟨hTrip, hSac, hHost, hComm, hSyn, hViat, hEuch, hMet, hIdSC, _, _, _, _, hSC,
    hE11, hE12, hE22, hE32, hE33⟩
  exact ⟨hIP3, hTrip, hSac, hHost, hComm, hSyn, hViat, hEuch, hMet, hIdSC,
         hE12, hE22, hE32,
         (hRef id_III_q73_a4 1 1 hE11).1,
         (hRef id_III_q73_a4 2 2 hE22).1,
         (hRef id_III_q73_a4 3 3 hE33).1,
         hSC,
         (hRef id_III_q73_a4 1 1 hE11).2,
         (hRef id_III_q73_a4 2 2 hE22).2,
         (hRef id_III_q73_a4 3 3 hE33).2⟩

/--
@provenance st_id="III.q73.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Conveniens", "Sacramentum", "CorpusChristiVerum", "SanguisChristi"]
@english_summary "Whether the institution of this sacrament was appropriate. Proves fitting institution at the Last Supper (IP-0732) as memorial of the Passion succeeding the Paschal Lamb and impressing veneration, impossible prior to the Incarnation, refuting all four objections."
-/
theorem thm_III_q73_a5 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0732_suppositional_necessity_and_fitting_institution ∧
    M.institutaInCenaNovissima ∧
    M.institutioConvenientissima ∧
    M.ordoModalis.possibile M.institutioConvenientissima ∧
    M.successitAgnoPaschali ∧
    M.memorialePassionisInFuturum ∧
    M.ordoIntentionisPraecedit ∧
    ¬ M.potuitInstituiAnteIncarnationem ∧
    M.sedContraHold id_III_q73_a5 1 ∧
    ¬ M.obiectioHold id_III_q73_a5 1 ∧
    ¬ M.obiectioHold id_III_q73_a5 2 ∧
    ¬ M.obiectioHold id_III_q73_a5 3 ∧
    ¬ M.obiectioHold id_III_q73_a5 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, h73_5, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h73_5 with ⟨hCena, hConv, hModConv, hSucc, hMem, hOrd, hNotAnte, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hIP2, hCena, hConv, M.ordoModalis.conv_impl_poss _ hModConv, hSucc, hMem, hOrd, hNotAnte, hSC,
         (hRef id_III_q73_a5 1 1 hE1).2,
         (hRef id_III_q73_a5 2 2 hE2).2,
         (hRef id_III_q73_a5 3 3 hE3).2,
         (hRef id_III_q73_a5 4 4 hE4).2⟩

/--
@provenance st_id="III.q73.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SacramentumTantum", "ResEtSacramentum", "ResTantum", "Gratia", "CorpusChristiVerum"]
@english_summary "Whether the Paschal Lamb was the chief figure of this sacrament. Proves the Paschal Lamb is the chief comprehensive figure prefiguring all three Eucharistic strata (IP-0733), explicitly capturing the non-bijective Disputatio (3 OBJ, 1 SC, 0 RES) where all three objections are absorbed directly in Respondeo."
-/
theorem thm_III_q73_a6 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0733_tripartite_signification_and_typology ∧
    M.figuraPraecipuaStrati FiguraEucharistiae.oblatioMelchisedech M.triplexEucharistia.sacramentumTantum ∧
    M.figuraPraecipuaStrati FiguraEucharistiae.sacrificiumExpiationis M.triplexEucharistia.resEtSacramentum ∧
    M.figuraPraecipuaStrati FiguraEucharistiae.manna M.triplexEucharistia.resTantum ∧
    M.agnusPaschalisRepraesentatOmniaTria ∧
    M.agnusPaschalisEstPraecipuaFigura ∧
    ¬ M.figuraConfertVeritatemGratiae FiguraEucharistiae.agnusPaschalis ∧
    M.respondeoHold id_III_q73_a6 ∧
    M.sedContraHold id_III_q73_a6 1 ∧
    (∀ j, ¬ M.responsioHold id_III_q73_a6 j) ∧
    (∀ i j m, ¬ M.nexusResolvit ⟨id_III_q73_a6, .obj i, some j, m⟩) ∧
    ¬ M.obiectioHold id_III_q73_a6 1 ∧
    ¬ M.obiectioHold id_III_q73_a6 2 ∧
    ¬ M.obiectioHold id_III_q73_a6 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, h73_6, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨_, _, hAbs⟩
  rcases h73_6 with ⟨hMel, hExp, hMan, hOm, hPraec, hNotConf, hResp, hSC, hNoRes, hNoEdge, hE1, hE2, hE3⟩
  exact ⟨hIP3, hMel, hExp, hMan, hOm, hPraec, hNotConf, hResp, hSC, hNoRes, hNoEdge,
         (hAbs id_III_q73_a6 1 hE1).2,
         (hAbs id_III_q73_a6 2 hE2).2,
         (hAbs id_III_q73_a6 3 hE3).2⟩

/--
@provenance st_id="III.q74.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CorpusChristiVerum", "SanguisChristi", "Conveniens"]
@english_summary "Whether the matter of this sacrament is bread and wine. Proves bread and wine are the proper matter by Christ's institution, nutritional signification, separation of body and blood in the Passion, and ecclesial unity (IP-0734), refuting all three objections."
-/
theorem thm_III_q74_a1 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0734_specific_matter_and_indeterminate_quantity ∧
    M.panisEtVinumPropriaMateria ∧
    M.institutumSubSpeciePanisEtVini ∧
    M.significatSeparationemCorporisEtSanguinis ∧
    M.significatUnitatemEcclesiaeExMultis ∧
    ¬ M.materiaExCaseoVelSanguineVelAquaSola ∧
    estTranssubstantiatioVera M.statusPanis ∧
    estTranssubstantiatioVera M.statusVini ∧
    M.sedContraHold id_III_q74_a1 1 ∧
    ¬ M.obiectioHold id_III_q74_a1 1 ∧
    ¬ M.obiectioHold id_III_q74_a1 2 ∧
    ¬ M.obiectioHold id_III_q74_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, h74_1, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h74_1 with ⟨hPV, hInst, hSep, hUnit, hNotErr, hTP, hTV, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hPV, hInst, hSep, hUnit, hNotErr, hTP, hTV, hSC,
         (hRef id_III_q74_a1 1 1 hE1).2,
         (hRef id_III_q74_a1 2 2 hE2).2,
         (hRef id_III_q74_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q74.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Ratio", "Esse"]
@english_summary "Whether a determinate quantity of bread and wine is required for the matter of this sacrament. Proves no determinate quantity is required because Eucharistic matter is ordered to the indeterminate number of the faithful (IP-0734), refuting all three objections."
-/
theorem thm_III_q74_a2 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0734_specific_matter_and_indeterminate_quantity ∧
    ¬ M.requiriturDeterminataQuantitasMateriae ∧
    M.ordinaturAdUsumFideliumAbsolute ∧
    ¬ M.numerusFideliumDeterminatus ∧
    ¬ M.intentioPravaTollitConsecrationem ∧
    M.sedContraHold id_III_q74_a2 1 ∧
    ¬ M.obiectioHold id_III_q74_a2 1 ∧
    ¬ M.obiectioHold id_III_q74_a2 2 ∧
    ¬ M.obiectioHold id_III_q74_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, h74_2, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h74_2 with ⟨hNotDet, hOrd, hNotNum, hNotPrav, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hNotDet, hOrd, hNotNum, hNotPrav, hSC,
         (hRef id_III_q74_a2 1 1 hE1).2,
         (hRef id_III_q74_a2 2 2 hE2).2,
         (hRef id_III_q74_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q74.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Ratio", "Esse"]
@english_summary "Whether wheaten bread is required for the matter of this sacrament. Proves only bread of the wheat species is valid Eucharistic matter, excluding barley, spelt, maize, and wholly corrupted bread while tolerating unsubstantial slight admixture (IP-0734), refuting all four objections."
-/
theorem thm_III_q74_a3 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0734_specific_matter_and_indeterminate_quantity ∧
    M.panisValidus GenusPanis.triticeusAzymus ∧
    M.panisValidus GenusPanis.triticeusFermentatus ∧
    ¬ M.panisValidus GenusPanis.hordeaceus ∧
    ¬ M.panisValidus GenusPanis.speltaVelMilium ∧
    ¬ M.panisValidus GenusPanis.totaliterCorruptus ∧
    ¬ M.admixtioModicaMutatSpeciem ∧
    M.corruptioTotalisTollitValorem ∧
    M.sedContraHold id_III_q74_a3 1 ∧
    ¬ M.obiectioHold id_III_q74_a3 1 ∧
    ¬ M.obiectioHold id_III_q74_a3 2 ∧
    ¬ M.obiectioHold id_III_q74_a3 3 ∧
    ¬ M.obiectioHold id_III_q74_a3 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, h74_3, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h74_3 with ⟨hAz, hFerm, hNotHord, hNotSpelt, hNotCorr, hNotMod, hCorr, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hIP4, hAz, hFerm, hNotHord, hNotSpelt, hNotCorr, hNotMod, hCorr, hSC,
         (hRef id_III_q74_a3 1 1 hE1).2,
         (hRef id_III_q74_a3 2 2 hE2).2,
         (hRef id_III_q74_a3 3 3 hE3).2,
         (hRef id_III_q74_a3 4 4 hE4).2⟩

/--
@provenance st_id="III.q74.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Whether this sacrament ought to be made of unleavened bread. Proves unleavened bread is not necessary simpliciter for sacramental validity (valid in either unleavened or leavened wheaten bread) yet binds secundum quid by ecclesiastical rite and greater reasonableness (IP-0734, IP-0735), refuting all four objections."
-/
theorem thm_III_q74_a4 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0734_specific_matter_and_indeterminate_quantity ∧
    M.ip.ip_0735_validity_vs_preceptive_congruence ∧
    ¬ M.azymumNecessariumAdValoremSacramenti ∧
    M.necessitasPraeceptiRitusEcclesiae ∧
    M.consuetudoAzymorumRationabilior ∧
    M.consuetudoGraecorumRationabilis ∧
    (¬ M.predNecessitasRitus.simpliciter GenusPanis.triticeusAzymus ∧
     M.predNecessitasRitus.secundumQuid RespectusEucharisticus.quoadRitumEtCongruentiam GenusPanis.triticeusAzymus) ∧
    M.sedContraHold id_III_q74_a4 1 ∧
    ¬ M.obiectioHold id_III_q74_a4 1 ∧
    ¬ M.obiectioHold id_III_q74_a4 2 ∧
    ¬ M.obiectioHold id_III_q74_a4 3 ∧
    ¬ M.obiectioHold id_III_q74_a4 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, h74_4, _⟩
  rcases hIP with ⟨_, _, _, hIP4, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h74_4 with ⟨hNotAz, hPrae, hRatLat, hRatGr, hNS, hSQ, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hIP4, hIP5, hNotAz, hPrae, hRatLat, hRatGr,
         distinguo_simpliciter_secundumQuid M.predNecessitasRitus GenusPanis.triticeusAzymus
           RespectusEucharisticus.quoadRitumEtCongruentiam hNS hSQ,
         hSC,
         (hRef id_III_q74_a4 1 1 hE1).2,
         (hRef id_III_q74_a4 2 2 hE2).2,
         (hRef id_III_q74_a4 3 3 hE3).2,
         (hRef id_III_q74_a4 4 4 hE4).2⟩

/--
@provenance st_id="III.q74.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "SanguisChristi", "Conveniens"]
@english_summary "Whether wine of the grape is the proper matter of this sacrament. Proves only true wine from the grape (including must, though forbidden outside necessity) is valid Eucharistic matter, excluding vinegar, unripe juice, and other fruit liquors (IP-0734), refuting all three objections."
-/
theorem thm_III_q74_a5 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0734_specific_matter_and_indeterminate_quantity ∧
    M.vinumValidum GenusLiquoris.vinumDeVite ∧
    M.vinumValidum GenusLiquoris.mustum ∧
    M.mustumProhibitumExtraNecessitatem ∧
    ¬ M.vinumValidum GenusLiquoris.acetum ∧
    ¬ M.vinumValidum GenusLiquoris.agresta ∧
    ¬ M.vinumValidum GenusLiquoris.liquorAliusExFructibus ∧
    M.sedContraHold id_III_q74_a5 1 ∧
    ¬ M.obiectioHold id_III_q74_a5 1 ∧
    ¬ M.obiectioHold id_III_q74_a5 2 ∧
    ¬ M.obiectioHold id_III_q74_a5 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, h74_5, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h74_5 with ⟨hVin, hMust, hProh, hNotAc, hNotAg, hNotAli, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hVin, hMust, hProh, hNotAc, hNotAg, hNotAli, hSC,
         (hRef id_III_q74_a5 1 1 hE1).2,
         (hRef id_III_q74_a5 2 2 hE2).2,
         (hRef id_III_q74_a5 3 3 hE3).2⟩

/--
@provenance st_id="III.q74.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "SanguisChristi", "Conveniens"]
@english_summary "Whether water should be mixed with the wine. Proves water ought to be mingled with the wine by precept and fittingness (IP-0735) to represent Christ's Passion, the union of the faithful with Christ, and eternal life, refuting all three objections."
-/
theorem thm_III_q74_a6 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0735_validity_vs_preceptive_congruence ∧
    M.aquaAdmiscendaVinoExPraecepto ∧
    M.significatUnionemPopuliCumChristo ∧
    M.significatFluxumExLatereChristi ∧
    M.ordoModalis.possibile M.aquaAdmiscendaVinoExPraecepto ∧
    M.sedContraHold id_III_q74_a6 1 ∧
    ¬ M.obiectioHold id_III_q74_a6 1 ∧
    ¬ M.obiectioHold id_III_q74_a6 2 ∧
    ¬ M.obiectioHold id_III_q74_a6 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, h74_6, _⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h74_6 with ⟨hAdm, hUn, hFlux, hConv, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hAdm, hUn, hFlux, M.ordoModalis.conv_impl_poss _ hConv, hSC,
         (hRef id_III_q74_a6 1 1 hE1).2,
         (hRef id_III_q74_a6 2 2 hE2).2,
         (hRef id_III_q74_a6 3 3 hE3).2⟩

/--
@provenance st_id="III.q74.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Simpliciter", "SecundumQuid", "SanguisChristi"]
@english_summary "Whether the mixing with water is essential to this sacrament. Proves mingling water with wine is not essential simpliciter for validity because water signifies faithful participation rather than consecration (IP-0735), distinguishing OBJ_2 secundum quid and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q74_a7 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0735_validity_vs_preceptive_congruence ∧
    ¬ M.admixtioAquaeDeNecessitateSacramenti ∧
    M.aquaInFarinaNecessariaAdPanem ∧
    (¬ M.predNecessitasAquae.simpliciter GenusLiquoris.aquaNaturalis ∧
     M.predNecessitasAquae.secundumQuid RespectusEucharisticus.quoadSignificationemEffectusPassionis GenusLiquoris.aquaNaturalis) ∧
    M.predNecessitasAquae.simpliciter GenusLiquoris.vinumDeVite ∧
    M.sedContraHold id_III_q74_a7 1 ∧
    ¬ M.obiectioHold id_III_q74_a7 1 ∧
    ¬ M.obiectioHold id_III_q74_a7 2 ∧
    ¬ M.obiectioHold id_III_q74_a7 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, h74_7, _⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h74_7 with ⟨hNotNec, hFar, hNS, hSQ, hVinS, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hNotNec, hFar,
         distinguo_simpliciter_secundumQuid M.predNecessitasAquae GenusLiquoris.aquaNaturalis
           RespectusEucharisticus.quoadSignificationemEffectusPassionis hNS hSQ,
         hVinS, hSC,
         (hRef id_III_q74_a7 1 1 hE1).2,
         (hDist id_III_q74_a7 2 2 hE2).2,
         (hRef id_III_q74_a7 3 3 hE3).2⟩

/--
@provenance st_id="III.q74.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "SanguisChristi", "PerSe"]
@english_summary "Whether water should be added in great quantity. Proves only a small quantity of water should be added at celebration so it passes into the wine's species without corrupting the wine (IP-0735), refuting all three objections."
-/
theorem thm_III_q74_a8 (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.ip.ip_0735_validity_vs_preceptive_congruence ∧
    M.aquaApponendaInModicaQuantitate ∧
    ¬ M.aquaApponendaInMagnaQuantitate ∧
    M.aquaConvertiturInVinumEtVinumInSanguinem ∧
    M.excessusAquaeCorrumpitSpeciem ∧
    M.aquaApponendaInIpsaCelebratione ∧
    M.sedContraHold id_III_q74_a8 1 ∧
    ¬ M.obiectioHold id_III_q74_a8 1 ∧
    ¬ M.obiectioHold id_III_q74_a8 2 ∧
    ¬ M.obiectioHold id_III_q74_a8 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, h74_8⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h74_8 with ⟨hMod, hNotMag, hConv, hExc, hCel, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hMod, hNotMag, hConv, hExc, hCel, hSC,
         (hRef id_III_q74_a8 1 1 hE1).2,
         (hRef id_III_q74_a8 2 2 hE2).2,
         (hRef id_III_q74_a8 3 3 hE3).2⟩

/-! ### Cluster Synthesis, Non-Bijective Landmark & Cosmology Independence -/

/-- Full-cluster doctrinal synthesis uniting Eucharistic sacramentality (`q. 73`) and proper
Eucharistic matter (`q. 74`) with `ImplicitPremisesActive`. -/
theorem doctrina_III_Q73_Q74_completa (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    M.eucharistiaEstSacramentum ∧
    M.eucharistiaUnumFormaliterEtPerfective ∧
    M.potestHaberiInVotoAnteReceptionem ∧
    M.habetTriplicemSignificationem ∧
    M.institutioConvenientissima ∧
    M.agnusPaschalisEstPraecipuaFigura ∧
    M.panisEtVinumPropriaMateria ∧
    ¬ M.requiriturDeterminataQuantitasMateriae ∧
    M.panisValidus GenusPanis.triticeusAzymus ∧
    ¬ M.azymumNecessariumAdValoremSacramenti ∧
    M.vinumValidum GenusLiquoris.vinumDeVite ∧
    M.aquaAdmiscendaVinoExPraecepto ∧
    ¬ M.admixtioAquaeDeNecessitateSacramenti ∧
    M.aquaApponendaInModicaQuantitate ∧
    ImplicitPremisesActive M :=
  ⟨(thm_III_q73_a1 M hB).2.1,
   (thm_III_q73_a2 M hB).2.1,
   (thm_III_q73_a3 M hB).2.2.1,
   (thm_III_q73_a4 M hB).2.1,
   (thm_III_q73_a5 M hB).2.2.1,
   (thm_III_q73_a6 M hB).2.2.2.2.2.1,
   (thm_III_q74_a1 M hB).2.1,
   (thm_III_q74_a2 M hB).2.1,
   (thm_III_q74_a3 M hB).2.1,
   (thm_III_q74_a4 M hB).2.2.1,
   (thm_III_q74_a5 M hB).2.1,
   (thm_III_q74_a6 M hB).2.1,
   (thm_III_q74_a7 M hB).2.1,
   (thm_III_q74_a8 M hB).2.1,
   hB.1⟩

/-- Explicit landmark witness verifying both non-bijective *Disputatio* articles in the cluster:
`III.q73.a4` (3 OBJ, 3 RES with `RES_2 -> OBJ_1, OBJ_2, OBJ_3`) and `III.q73.a6` (3 OBJ, 0 RES
with `DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
theorem disputatio_non_biectiva_III_Q73_Q74
    (M : III_Q73_Q74_DeEucharistiaState) (hB : RespondeoBody M) :
    (M.nexusResolvit ⟨id_III_q73_a4, .obj 1, some 2, ModusResolutionis.refutedPremise⟩ ∧
     M.nexusResolvit ⟨id_III_q73_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
     M.nexusResolvit ⟨id_III_q73_a4, .obj 3, some 2, ModusResolutionis.refutedPremise⟩ ∧
     M.responsioHold id_III_q73_a4 2 ∧
     ¬ M.obiectioHold id_III_q73_a4 1 ∧
     ¬ M.obiectioHold id_III_q73_a4 2 ∧
     ¬ M.obiectioHold id_III_q73_a4 3) ∧
    ((∀ i j m, ¬ M.nexusResolvit ⟨id_III_q73_a6, .obj i, some j, m⟩) ∧
     (∀ j, ¬ M.responsioHold id_III_q73_a6 j) ∧
     M.respondeoHold id_III_q73_a6 ∧
     ¬ M.obiectioHold id_III_q73_a6 1 ∧
     ¬ M.obiectioHold id_III_q73_a6 2 ∧
     ¬ M.obiectioHold id_III_q73_a6 3) := by
  rcases thm_III_q73_a4 M hB with
    ⟨_, _, _, _, _, _, _, _, _, _, hE12, hE22, hE32, _, hR2, _, _, hNO1, hNO2, hNO3⟩
  rcases thm_III_q73_a6 M hB with
    ⟨_, _, _, _, _, _, _, hResp6, _, hNoRes, hNoEdge, hNO6_1, hNO6_2, hNO6_3⟩
  exact ⟨⟨hE12, hE22, hE32, hR2, hNO1, hNO2, hNO3⟩,
         ⟨hNoEdge, hNoRes, hResp6, hNO6_1, hNO6_2, hNO6_3⟩⟩

/-- **Cosmology-Isolation Witness**: all five core Eucharistic implicit premises (`IP-0731..IP-0735`)
hold under `defaultIP` independently of `PhysicalCosmology`, whereas `IP-PHYS-0731` fails under
`ModernDetachedCosmology`. -/
theorem doctrina_independent_of_physical_cosmology :
    (defaultIP.ip_0731_perfection_unity_and_christic_containment ∧
     defaultIP.ip_0732_suppositional_necessity_and_fitting_institution ∧
     defaultIP.ip_0733_tripartite_signification_and_typology ∧
     defaultIP.ip_0734_specific_matter_and_indeterminate_quantity ∧
     defaultIP.ip_0735_validity_vs_preceptive_congruence) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q73_Q74_DeEucharistia.ip_phys_0731_no_essential_elemental_dependency
      ModernDetachedCosmology detachedPhysIP :=
  eucharistic_ip_independent_of_physical_cosmology

/-! ### Static Cluster *Disputatio* Census -/

/-- Exact 14-article *Disputatio* census matching the packet (2 non-bijective: `III.q73.a4`,
`III.q73.a6`). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q73_a1, 3, 1, 3, true⟩
  , ⟨id_III_q73_a2, 3, 1, 3, true⟩
  , ⟨id_III_q73_a3, 3, 1, 3, true⟩
  , ⟨id_III_q73_a4, 3, 1, 3, false⟩
  , ⟨id_III_q73_a5, 4, 1, 4, true⟩
  , ⟨id_III_q73_a6, 3, 1, 0, false⟩
  , ⟨id_III_q74_a1, 3, 1, 3, true⟩
  , ⟨id_III_q74_a2, 3, 1, 3, true⟩
  , ⟨id_III_q74_a3, 4, 1, 4, true⟩
  , ⟨id_III_q74_a4, 4, 1, 4, true⟩
  , ⟨id_III_q74_a5, 3, 1, 3, true⟩
  , ⟨id_III_q74_a6, 3, 1, 3, true⟩
  , ⟨id_III_q74_a7, 3, 1, 3, true⟩
  , ⟨id_III_q74_a8, 3, 1, 3, true⟩
  ]

/-- Kernel-checked census invariants: 14 articles, 2 non-bijective (`III.q73.a4`, `III.q73.a6`),
45 objections, 14 *sed contra*, 42 explicit replies. -/
theorem census_III_Q73_Q74_verificatus :
    censusCluster.length = 14 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 2 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 45 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 14 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 42 := by
  decide

end FormalSumma.Adjudicated.III_Q73_Q74_DeEucharistia
