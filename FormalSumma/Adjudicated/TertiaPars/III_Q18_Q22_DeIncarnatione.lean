import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.ImplicitPremises.III_Q18_Q22_DeIncarnatione

/-!
@cluster "III_Q18_Q22_DeIncarnatione"
@part "III"
@articles 22
@authorship AUTHENTIC_ST
@register S1_METAPHYSICS
@provenance st_id="III.q18.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Suppositum", "Hypostasis", "Persona", "Ratio", "Electio", "Virtus", "Gratia", "Essentia", "Esse", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "Motus", "Sacramentum"]
@english_summary "Adjudicated formalization of Summa Theologiae III, qq. 18-22 (22 articles): Christ's two wills (divine and human, sensuality vs. reason, voluntas ut natura vs. ut ratio, free-will, conformity, non-contrariety), operations and merit (theandric concurrence, human operations, merit for bodily glory and for others as Caput Ecclesiae), subjection to the Father and to Himself, prayer (fittingness, pro sensualitate, pro seipso, universal efficacy of rational prayer), and priesthood (mediation, priest and victim, expiation, eternal consummation, order of Melchisedech). Explicitly models all four non-bijective Disputatio articles (III.q19.a2, III.q20.a2, III.q21.a4, III.q22.a5) and integrates ImplicitPremisesIII_Q18_Q22_DeIncarnatione (IP-0181..IP-0185)."
-/

namespace FormalSumma.Adjudicated.III_Q18_Q22_DeIncarnatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q18_Q22_DeIncarnatione

/-! ### Support Types & Canonical Article Identifiers -/

/-- Resolution mode linking a `Respondeo` or `Ad n` reply to a `Videtur quod` or `Sed contra` locus. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Target locus of a *Disputatio* resolution edge (`OBJ_i` or `SC_k`). -/
inductive LocusDisputationis where
  | obiectio (idx : Nat)
  | sedContra (idx : Nat)
  deriving DecidableEq, Repr

/-- Qualified (`secundum quid`) respects employed across Scholastic `distinguo` resolutions
in `ST III, qq. 18-22`. -/
inductive RespectusChristologicus where
  | secundumDivinamNaturam
  | secundumHumanamNaturam
  | secundumRationemUtNatura
  | secundumRationemUtRatio
  | secundumParticipationemSensualitatis
  | secundumEssentiamVoluntatis
  | secundumActusEtRationes
  | secundumPotentiasDistinctas
  | secundumGloriamCorporisInVia
  | secundumExpiationemAliorum
  | secundumConsummationemAeternam
  deriving DecidableEq, Repr

/-- Modes of operation across divine, properly human, and lower sensitive/vegetative powers (`III.q19.a1-a2`). -/
inductive AspectusOperationis where
  | operatioDivina
  | operatioHumanaPropria
  | operatioSensitivaVelVegetativa
  deriving DecidableEq, Repr

/-- A single directed edge in an article's many-to-many *Disputatio* resolution graph. -/
structure NexusDisputationis where
  articulus : ArticulusId
  target    : LocusDisputationis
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

/-- Canonical register tag shared across all 22 articles of `III_Q18_Q22_DeIncarnatione`. -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S1_METAPHYSICS

/-- Canonical `ArticulusId` constants for `ST III, qq. 18-22`. -/
abbrev id_III_q18_a1 : ArticulusId := ⟨"III.q18.a1"⟩
abbrev id_III_q18_a2 : ArticulusId := ⟨"III.q18.a2"⟩
abbrev id_III_q18_a3 : ArticulusId := ⟨"III.q18.a3"⟩
abbrev id_III_q18_a4 : ArticulusId := ⟨"III.q18.a4"⟩
abbrev id_III_q18_a5 : ArticulusId := ⟨"III.q18.a5"⟩
abbrev id_III_q18_a6 : ArticulusId := ⟨"III.q18.a6"⟩
abbrev id_III_q19_a1 : ArticulusId := ⟨"III.q19.a1"⟩
abbrev id_III_q19_a2 : ArticulusId := ⟨"III.q19.a2"⟩
abbrev id_III_q19_a3 : ArticulusId := ⟨"III.q19.a3"⟩
abbrev id_III_q19_a4 : ArticulusId := ⟨"III.q19.a4"⟩
abbrev id_III_q20_a1 : ArticulusId := ⟨"III.q20.a1"⟩
abbrev id_III_q20_a2 : ArticulusId := ⟨"III.q20.a2"⟩
abbrev id_III_q21_a1 : ArticulusId := ⟨"III.q21.a1"⟩
abbrev id_III_q21_a2 : ArticulusId := ⟨"III.q21.a2"⟩
abbrev id_III_q21_a3 : ArticulusId := ⟨"III.q21.a3"⟩
abbrev id_III_q21_a4 : ArticulusId := ⟨"III.q21.a4"⟩
abbrev id_III_q22_a1 : ArticulusId := ⟨"III.q22.a1"⟩
abbrev id_III_q22_a2 : ArticulusId := ⟨"III.q22.a2"⟩
abbrev id_III_q22_a3 : ArticulusId := ⟨"III.q22.a3"⟩
abbrev id_III_q22_a4 : ArticulusId := ⟨"III.q22.a4"⟩
abbrev id_III_q22_a5 : ArticulusId := ⟨"III.q22.a5"⟩
abbrev id_III_q22_a6 : ArticulusId := ⟨"III.q22.a6"⟩

/-! ### Canonical Carrier State (`III_Q18_Q22_DeIncarnationeState`) -/

/-- Canonical Adjudicated carrier state for cluster `III_Q18_Q22_DeIncarnatione`.

All cluster-specific doctrinal laws and dialectical soundness constraints live exclusively
inside `RespondeoBody` (never baked into structure invariants), so a Verifier can instantiate
`III_Q18_Q22_DeIncarnationeState` over `Ω₀` and flip individual fields via `{ M₀ with ... }`
to witness counterfeit-satisfiable mutants (`Mutant M ∧ ¬ RespondeoBody M`). -/
structure III_Q18_Q22_DeIncarnationeState where
  -- Explicit implicit-premise bundle (`IP-0181`..`IP-0185`)
  ip : ImplicitPremisesIII_Q18_Q22_DeIncarnatione
  -- Kernel metaphysical, modal, and Trinitarian anchors
  U              : Type
  EssentiaDivina : Type
  ontologia      : OntologiaPrima U
  ordoModalis    : OrdoModalis
  trinitas       : SystemaTrinitarium EssentiaDivina
  -- Designated Christological subjects, natures, and wills
  christus              : U
  pater                 : U
  suppositumVerbi       : Suppositum U
  naturaDivina          : Natura U
  naturaHumana          : Natura U
  voluntasDivina        : U
  voluntasHumana        : U
  voluntasSensualitatis : U
  -- Concept-locked Lexicon witnesses
  esseGratiae       : Esse U
  essentiaSacerdotii : Essentia U
  ratioVoluntatis   : Ratio
  ratioMeriti       : Ratio
  ratioSacerdotii   : Ratio
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predSensualitasVoluntas : QualifiedPred U RespectusChristologicus
  predVoluntasPluralis    : QualifiedPred U RespectusChristologicus
  predLiberumArbitrium    : QualifiedPred U RespectusChristologicus
  predConformitasVoliti   : QualifiedPred U RespectusChristologicus
  predContrarietas        : QualifiedPred U RespectusChristologicus
  predSubiectioPatri      : QualifiedPred U RespectusChristologicus
  predSubiectioSibi       : QualifiedPred U RespectusChristologicus
  predOratio              : QualifiedPred U RespectusChristologicus
  predHostia              : QualifiedPred U RespectusChristologicus
  predEffectusSacerdotii  : QualifiedPred U RespectusChristologicus
  -- Q18: Voluntas Christi (aa. 1-6)
  duaeVoluntatesInChristo               : Prop
  unaTantumVoluntasInChristo            : Prop
  voluntasPertinetAdNaturam             : Natura U → U → Prop
  actioPertinetAdSuppositum             : Suppositum U → Prop
  instrumentumConiunctumDivinitatis     : U → ModusCausalitatisSacramentalis → Prop
  voluntasSensualitatisInChristo        : Prop
  voluntasRationisInChristo             : Prop
  sensualitasSubiectaRationi            : Prop
  unaPotentiaVoluntatisRationis         : Prop
  voluntasUtNaturaInChristo             : Prop
  voluntasUtRatioInChristo              : Prop
  liberumArbitriumInChristo             : Prop
  electioInChristo                      : Prop
  impeccabilitasChristi                 : Prop
  impeccabilitasDestruitLibertatem      : Prop
  voluntasUtRatioConformisDivinae       : Prop
  voluntasUtNaturaRefugitPoenam         : Prop
  voluntasSensualitatisRefugitPoenam    : Prop
  deusVoluitNaturalemMotumHumanitatis   : Prop
  contrarietasVoluntatumInChristo       : Prop
  oppositioInEodemEtSecundumIdem        : Prop
  diversitasAbsqueContrarietate         : Prop
  -- Q19: Operatio et Meritum Christi (aa. 1-4)
  duaeOperationesDivinitatisEtHumanitatis      : Prop
  unaTantumOperatioInChristo                   : Prop
  operatioPropriaSecundumNaturam               : AspectusOperationis → Prop
  operatioTheandricaConcurrens                 : Prop
  unaOperatioProprieHumanaExRatione            : Prop
  pluresOperationesSecundumPotentias           : Prop
  imperiumRationisUnitOrdinem                  : Prop
  christusSibiMeruitGloriamCorporis            : Prop
  christusSibiMeruitGratiamVelBeatitudinem     : Prop
  christusSimulViatorEtComprehensor            : Prop
  statusCorporisChristiInPassionisTempore      : StatusViae
  statusAnimaeChristi                          : StatusViae
  christusNobisMeruitSalutem                   : Prop
  gratiaCapitisInChristo                       : Prop
  solidaritasCorporisMystici                   : Prop
  -- Q20: Subiectio Christi (aa. 1-2)
  christusSubiectusPatriSecundumHumanam        : Prop
  christusSubiectusPatriSecundumDivinam        : Prop
  christusSubiectusSibiSecundumHumanamDivinae  : Prop
  subiectioEtDominiumInSuppositoRationeNaturae : Prop
  christusSubiectusSibiSecundumEandemNaturam   : Prop
  -- Q21: Oratio Christi (aa. 1-4)
  convenitChristoOrare                         : Prop
  oratioEstExplicatioVoluntatisApudDeum        : Prop
  christusOratSecundumHumanamNaturam           : Prop
  sensualitasElicitOrationem                   : Prop
  ratioOratProSensualitate                     : Prop
  convenitChristoOrareProSeipso                : Prop
  christusOratProGloriaResurrectionis          : Prop
  christusExprimitAffectumSensualitatisSubord  : Prop
  omnisOratioChristiExaudita                   : Prop
  oratioProprieExprimitVoluntatemUtRatio       : Prop
  voluntasUtRatioSemperConcordatDeo            : Prop
  -- Q22: Sacerdotium Christi (aa. 1-6)
  convenitChristoEsseSacerdotem                : Prop
  sacerdosEstMediatorDeiEtPopuli               : Prop
  christusSacerdosSecundumHumanamNaturam       : Prop
  christusIdemSacerdosEtHostia                 : Prop
  sacrificiumVisibileSignumInvisibilis         : Prop
  hostiaImmaculataSinePeccato                  : Prop
  effectusSacerdotiiExpiatioPeccatorum         : Prop
  deletioMaculaeCulpaePerGratiam               : Prop
  remissioReatusPoenaePerSatisfactionem        : Prop
  effectusSacerdotiiPertinetPrimarioAdAlios    : Prop
  christusNullumHabuitPeccatumExpiandum        : Prop
  sacerdotiumChristiInAeternum                 : Prop
  oblatioSacrificiiSemelTransiens              : Prop
  consummatioSacrificiiAeterna                 : Prop
  sacerdotiumSecundumOrdinemMelchisedech       : Prop
  sacerdotiumLegisVeterisFiguraChristi         : Prop
  melchisedechFiguraEucharistiaeEtAeternitatis : Prop
  -- Many-to-many *Disputatio* predicates
  obiectioHold       : ArticulusId → Nat → Prop
  sedContraHold      : ArticulusId → Nat → Prop
  sedContraQualified : ArticulusId → Nat → Prop
  respondeoHold      : ArticulusId → Prop
  responsioHold      : ArticulusId → Nat → Prop
  nexusResolvit      : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness clause linking `nexusResolvit` edges across all four resolution modes
(`refutedPremise`, `distinguishedSecundumQuid`, `absorbedInRespondeo`, `qualifiedSedContra`). -/
def DisputatioSound (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, LocusDisputationis.obiectio i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, LocusDisputationis.obiectio i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i, M.nexusResolvit ⟨a, LocusDisputationis.obiectio i, none, ModusResolutionis.absorbedInRespondeo⟩ →
    M.respondeoHold a ∧ ¬ M.obiectioHold a i) ∧
  (∀ a k j, M.nexusResolvit ⟨a, LocusDisputationis.sedContra k, some j, ModusResolutionis.qualifiedSedContra⟩ →
    M.responsioHold a j ∧ M.sedContraQualified a k)

/-- Explicit conjunction of the five Scholastic/Patristic bridge premises (`IP-0181`..`IP-0185`). -/
def ImplicitPremisesActive (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.ip.IP_0181_voluntas_et_operatio_sequuntur_naturam ∧
  M.ip.IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio ∧
  M.ip.IP_0183_meritum_et_caput_ecclesiae ∧
  M.ip.IP_0184_subiectio_et_oratio_secundum_naturam_assumptam ∧
  M.ip.IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile

/-- `III.q18.a1`: Two wills (divine and human) in Christ (`4 OBJ, 1 SC, 4 RES`). -/
def Body_III_q18_a1 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.duaeVoluntatesInChristo ∧
  ¬ M.unaTantumVoluntasInChristo ∧
  M.voluntasPertinetAdNaturam M.naturaDivina M.voluntasDivina ∧
  M.voluntasPertinetAdNaturam M.naturaHumana M.voluntasHumana ∧
  M.actioPertinetAdSuppositum M.suppositumVerbi ∧
  M.instrumentumConiunctumDivinitatis M.voluntasHumana ModusCausalitatisSacramentalis.causaInstrumentalis ∧
  M.respondeoHold id_III_q18_a1 ∧
  M.sedContraHold id_III_q18_a1 1 ∧
  M.nexusResolvit ⟨id_III_q18_a1, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a1, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a1, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a1, LocusDisputationis.obiectio 4, some 4, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q18.a2`: Will of sensuality besides will of reason in Christ (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q18_a2 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.voluntasSensualitatisInChristo ∧
  M.voluntasRationisInChristo ∧
  M.sensualitasSubiectaRationi ∧
  ¬ M.predSensualitasVoluntas.simpliciter M.voluntasSensualitatis ∧
  M.predSensualitasVoluntas.secundumQuid RespectusChristologicus.secundumParticipationemSensualitatis M.voluntasSensualitatis ∧
  M.respondeoHold id_III_q18_a2 ∧
  M.sedContraHold id_III_q18_a2 1 ∧
  M.nexusResolvit ⟨id_III_q18_a2, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a2, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a2, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q18.a3`: One rational will faculty with two modes (`ut natura` / `ut ratio`) (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q18_a3 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.unaPotentiaVoluntatisRationis ∧
  M.voluntasUtNaturaInChristo ∧
  M.voluntasUtRatioInChristo ∧
  ¬ M.predVoluntasPluralis.simpliciter M.christus ∧
  M.predVoluntasPluralis.secundumQuid RespectusChristologicus.secundumActusEtRationes M.christus ∧
  M.respondeoHold id_III_q18_a3 ∧
  M.sedContraHold id_III_q18_a3 1 ∧
  M.nexusResolvit ⟨id_III_q18_a3, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a3, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a3, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q18.a4`: Free-will (`liberum arbitrium` / `electio`) in Christ (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q18_a4 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.liberumArbitriumInChristo ∧
  M.electioInChristo ∧
  M.impeccabilitasChristi ∧
  ¬ M.impeccabilitasDestruitLibertatem ∧
  ¬ M.predLiberumArbitrium.simpliciter M.christus ∧
  M.predLiberumArbitrium.secundumQuid RespectusChristologicus.secundumRationemUtRatio M.christus ∧
  M.respondeoHold id_III_q18_a4 ∧
  M.sedContraHold id_III_q18_a4 1 ∧
  M.nexusResolvit ⟨id_III_q18_a4, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a4, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a4, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q18.a5`: Conformity of Christ's human will to the divine will in `volito` (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q18_a5 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.voluntasUtRatioConformisDivinae ∧
  M.voluntasUtNaturaRefugitPoenam ∧
  M.voluntasSensualitatisRefugitPoenam ∧
  M.deusVoluitNaturalemMotumHumanitatis ∧
  ¬ M.predConformitasVoliti.simpliciter M.voluntasSensualitatis ∧
  M.predConformitasVoliti.secundumQuid RespectusChristologicus.secundumRationemUtRatio M.voluntasSensualitatis ∧
  M.respondeoHold id_III_q18_a5 ∧
  M.sedContraHold id_III_q18_a5 1 ∧
  M.nexusResolvit ⟨id_III_q18_a5, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a5, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a5, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q18.a6`: Absence of contrariety of wills in Christ (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q18_a6 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  ¬ M.contrarietasVoluntatumInChristo ∧
  ¬ M.oppositioInEodemEtSecundumIdem ∧
  M.diversitasAbsqueContrarietate ∧
  ¬ M.predContrarietas.simpliciter M.christus ∧
  M.predContrarietas.secundumQuid RespectusChristologicus.secundumActusEtRationes M.christus ∧
  M.respondeoHold id_III_q18_a6 ∧
  M.sedContraHold id_III_q18_a6 1 ∧
  M.nexusResolvit ⟨id_III_q18_a6, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a6, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q18_a6, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- Conjunction of `ST III, q. 18` (`aa. 1-6`). -/
def Body_Q18 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  Body_III_q18_a1 M ∧ Body_III_q18_a2 M ∧ Body_III_q18_a3 M ∧
  Body_III_q18_a4 M ∧ Body_III_q18_a5 M ∧ Body_III_q18_a6 M

/-- `III.q19.a1`: Two operations (divine and human) in Christ (`5 OBJ, 1 SC, 5 RES`). -/
def Body_III_q19_a1 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.duaeOperationesDivinitatisEtHumanitatis ∧
  ¬ M.unaTantumOperatioInChristo ∧
  M.operatioPropriaSecundumNaturam AspectusOperationis.operatioDivina ∧
  M.operatioPropriaSecundumNaturam AspectusOperationis.operatioHumanaPropria ∧
  M.operatioTheandricaConcurrens ∧
  M.respondeoHold id_III_q19_a1 ∧
  M.sedContraHold id_III_q19_a1 1 ∧
  M.nexusResolvit ⟨id_III_q19_a1, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q19_a1, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q19_a1, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q19_a1, LocusDisputationis.obiectio 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q19_a1, LocusDisputationis.obiectio 5, some 5, ModusResolutionis.refutedPremise⟩

/-- `III.q19.a2` [NON-BIJECTIVE]: Human operations unified by reason (`3 OBJ, 1 SC, 2 RES | DirectResp:OBJ_3`). -/
def Body_III_q19_a2 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.unaOperatioProprieHumanaExRatione ∧
  M.pluresOperationesSecundumPotentias ∧
  M.imperiumRationisUnitOrdinem ∧
  M.operatioPropriaSecundumNaturam AspectusOperationis.operatioSensitivaVelVegetativa ∧
  M.respondeoHold id_III_q19_a2 ∧
  M.sedContraHold id_III_q19_a2 1 ∧
  M.nexusResolvit ⟨id_III_q19_a2, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q19_a2, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q19_a2, LocusDisputationis.obiectio 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  (∀ j m, ¬ M.nexusResolvit ⟨id_III_q19_a2, LocusDisputationis.obiectio 3, some j, m⟩)

/-- `III.q19.a3`: Christ merited bodily glory for Himself (`4 OBJ, 1 SC, 4 RES`). -/
def Body_III_q19_a3 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.christusSibiMeruitGloriamCorporis ∧
  ¬ M.christusSibiMeruitGratiamVelBeatitudinem ∧
  M.christusSimulViatorEtComprehensor ∧
  M.statusCorporisChristiInPassionisTempore = StatusViae.inVia ∧
  M.statusAnimaeChristi = StatusViae.comprehensorBeatus ∧
  M.respondeoHold id_III_q19_a3 ∧
  M.sedContraHold id_III_q19_a3 1 ∧
  M.nexusResolvit ⟨id_III_q19_a3, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q19_a3, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q19_a3, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q19_a3, LocusDisputationis.obiectio 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q19.a4`: Christ merited salvation for us as Head of the Church (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q19_a4 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.christusNobisMeruitSalutem ∧
  M.gratiaCapitisInChristo ∧
  M.solidaritasCorporisMystici ∧
  M.respondeoHold id_III_q19_a4 ∧
  M.sedContraHold id_III_q19_a4 1 ∧
  M.nexusResolvit ⟨id_III_q19_a4, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q19_a4, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q19_a4, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩

/-- Conjunction of `ST III, q. 19` (`aa. 1-4`). -/
def Body_Q19 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  Body_III_q19_a1 M ∧ Body_III_q19_a2 M ∧ Body_III_q19_a3 M ∧ Body_III_q19_a4 M

/-- `III.q20.a1`: Christ's subjection to the Father according to human nature (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q20_a1 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.christusSubiectusPatriSecundumHumanam ∧
  ¬ M.christusSubiectusPatriSecundumDivinam ∧
  ¬ M.predSubiectioPatri.simpliciter M.christus ∧
  M.predSubiectioPatri.secundumQuid RespectusChristologicus.secundumHumanamNaturam M.christus ∧
  M.respondeoHold id_III_q20_a1 ∧
  M.sedContraHold id_III_q20_a1 1 ∧
  M.nexusResolvit ⟨id_III_q20_a1, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q20_a1, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q20_a1, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q20.a2` [NON-BIJECTIVE]: Christ's subjection to Himself (`3 OBJ, 3 SC, 4 RES`, `RES_4 -> SC_1`). -/
def Body_III_q20_a2 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.christusSubiectusSibiSecundumHumanamDivinae ∧
  M.subiectioEtDominiumInSuppositoRationeNaturae ∧
  ¬ M.christusSubiectusSibiSecundumEandemNaturam ∧
  ¬ M.predSubiectioSibi.simpliciter M.christus ∧
  M.predSubiectioSibi.secundumQuid RespectusChristologicus.secundumHumanamNaturam M.christus ∧
  M.respondeoHold id_III_q20_a2 ∧
  M.sedContraHold id_III_q20_a2 1 ∧
  M.sedContraHold id_III_q20_a2 2 ∧
  M.sedContraHold id_III_q20_a2 3 ∧
  M.nexusResolvit ⟨id_III_q20_a2, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q20_a2, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q20_a2, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q20_a2, LocusDisputationis.sedContra 1, some 4, ModusResolutionis.qualifiedSedContra⟩

/-- Conjunction of `ST III, q. 20` (`aa. 1-2`). -/
def Body_Q20 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  Body_III_q20_a1 M ∧ Body_III_q20_a2 M

/-- `III.q21.a1`: Fittingness of prayer in Christ (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q21_a1 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.convenitChristoOrare ∧
  M.ordoModalis.conveniens M.convenitChristoOrare ∧
  M.oratioEstExplicatioVoluntatisApudDeum ∧
  M.christusOratSecundumHumanamNaturam ∧
  ¬ M.predOratio.simpliciter M.christus ∧
  M.predOratio.secundumQuid RespectusChristologicus.secundumHumanamNaturam M.christus ∧
  M.respondeoHold id_III_q21_a1 ∧
  M.sedContraHold id_III_q21_a1 1 ∧
  M.nexusResolvit ⟨id_III_q21_a1, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q21_a1, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q21_a1, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q21.a2`: Prayer according to sensuality (reason praying on behalf of sensuality) (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q21_a2 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  ¬ M.sensualitasElicitOrationem ∧
  M.ratioOratProSensualitate ∧
  M.ordoModalis.conveniens M.ratioOratProSensualitate ∧
  M.respondeoHold id_III_q21_a2 ∧
  M.sedContraHold id_III_q21_a2 1 ∧
  M.nexusResolvit ⟨id_III_q21_a2, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q21_a2, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q21_a2, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q21.a3`: Christ praying for Himself (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q21_a3 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.convenitChristoOrareProSeipso ∧
  M.ordoModalis.conveniens M.convenitChristoOrareProSeipso ∧
  M.christusOratProGloriaResurrectionis ∧
  M.christusExprimitAffectumSensualitatisSubord ∧
  M.respondeoHold id_III_q21_a3 ∧
  M.sedContraHold id_III_q21_a3 1 ∧
  M.nexusResolvit ⟨id_III_q21_a3, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q21_a3, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q21_a3, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q21.a4` [NON-BIJECTIVE]: Christ's prayer always heard (`4 OBJ, 1 SC, 3 RES | DirectResp:OBJ_3`, `RES_3 -> OBJ_4`). -/
def Body_III_q21_a4 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.omnisOratioChristiExaudita ∧
  M.oratioProprieExprimitVoluntatemUtRatio ∧
  M.voluntasUtRatioSemperConcordatDeo ∧
  M.respondeoHold id_III_q21_a4 ∧
  M.sedContraHold id_III_q21_a4 1 ∧
  M.nexusResolvit ⟨id_III_q21_a4, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q21_a4, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q21_a4, LocusDisputationis.obiectio 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  M.nexusResolvit ⟨id_III_q21_a4, LocusDisputationis.obiectio 4, some 3, ModusResolutionis.refutedPremise⟩ ∧
  (∀ j m, ¬ M.nexusResolvit ⟨id_III_q21_a4, LocusDisputationis.obiectio 3, some j, m⟩)

/-- Conjunction of `ST III, q. 21` (`aa. 1-4`). -/
def Body_Q21 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  Body_III_q21_a1 M ∧ Body_III_q21_a2 M ∧ Body_III_q21_a3 M ∧ Body_III_q21_a4 M

/-- `III.q22.a1`: Fittingness of Christ's priesthood (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q22_a1 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.convenitChristoEsseSacerdotem ∧
  M.ordoModalis.conveniens M.convenitChristoEsseSacerdotem ∧
  M.sacerdosEstMediatorDeiEtPopuli ∧
  M.christusSacerdosSecundumHumanamNaturam ∧
  M.respondeoHold id_III_q22_a1 ∧
  M.sedContraHold id_III_q22_a1 1 ∧
  M.nexusResolvit ⟨id_III_q22_a1, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q22_a1, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q22_a1, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q22.a2`: Christ Himself both priest and victim (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q22_a2 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.christusIdemSacerdosEtHostia ∧
  M.sacrificiumVisibileSignumInvisibilis ∧
  M.hostiaImmaculataSinePeccato ∧
  ¬ M.predHostia.simpliciter M.christus ∧
  M.predHostia.secundumQuid RespectusChristologicus.secundumHumanamNaturam M.christus ∧
  M.respondeoHold id_III_q22_a2 ∧
  M.sedContraHold id_III_q22_a2 1 ∧
  M.nexusResolvit ⟨id_III_q22_a2, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q22_a2, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q22_a2, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q22.a3`: Expiation of sins as effect of Christ's priesthood (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q22_a3 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.effectusSacerdotiiExpiatioPeccatorum ∧
  M.deletioMaculaeCulpaePerGratiam ∧
  M.remissioReatusPoenaePerSatisfactionem ∧
  M.respondeoHold id_III_q22_a3 ∧
  M.sedContraHold id_III_q22_a3 1 ∧
  M.nexusResolvit ⟨id_III_q22_a3, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q22_a3, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q22_a3, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q22.a4`: Expiatory effect pertains to others, not to Christ (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q22_a4 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.effectusSacerdotiiPertinetPrimarioAdAlios ∧
  M.christusNullumHabuitPeccatumExpiandum ∧
  ¬ M.predEffectusSacerdotii.simpliciter M.christus ∧
  M.predEffectusSacerdotii.secundumQuid RespectusChristologicus.secundumExpiationemAliorum M.christus ∧
  M.respondeoHold id_III_q22_a4 ∧
  M.sedContraHold id_III_q22_a4 1 ∧
  M.nexusResolvit ⟨id_III_q22_a4, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q22_a4, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q22_a4, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q22.a5` [NON-BIJECTIVE]: Eternity of Christ's priesthood (`3 OBJ, 1 SC, 2 RES | DirectResp:OBJ_3`). -/
def Body_III_q22_a5 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.sacerdotiumChristiInAeternum ∧
  M.oblatioSacrificiiSemelTransiens ∧
  M.consummatioSacrificiiAeterna ∧
  M.respondeoHold id_III_q22_a5 ∧
  M.sedContraHold id_III_q22_a5 1 ∧
  M.nexusResolvit ⟨id_III_q22_a5, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q22_a5, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q22_a5, LocusDisputationis.obiectio 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  (∀ j m, ¬ M.nexusResolvit ⟨id_III_q22_a5, LocusDisputationis.obiectio 3, some j, m⟩)

/-- `III.q22.a6`: Priesthood according to the order of Melchisedech (`3 OBJ, 1 SC, 3 RES`). -/
def Body_III_q22_a6 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.sacerdotiumSecundumOrdinemMelchisedech ∧
  M.sacerdotiumLegisVeterisFiguraChristi ∧
  M.melchisedechFiguraEucharistiaeEtAeternitatis ∧
  M.respondeoHold id_III_q22_a6 ∧
  M.sedContraHold id_III_q22_a6 1 ∧
  M.nexusResolvit ⟨id_III_q22_a6, LocusDisputationis.obiectio 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q22_a6, LocusDisputationis.obiectio 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q22_a6, LocusDisputationis.obiectio 3, some 3, ModusResolutionis.refutedPremise⟩

/-- Conjunction of `ST III, q. 22` (`aa. 1-6`). -/
def Body_Q22 (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  Body_III_q22_a1 M ∧ Body_III_q22_a2 M ∧ Body_III_q22_a3 M ∧
  Body_III_q22_a4 M ∧ Body_III_q22_a5 M ∧ Body_III_q22_a6 M

/-- Complete restrictive `RespondeoBody` for `III_Q18_Q22_DeIncarnatione`. -/
def RespondeoBody (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_Q18 M ∧
  Body_Q19 M ∧
  Body_Q20 M ∧
  Body_Q21 M ∧
  Body_Q22 M

/-! ### 22 Article Theorems (`ST III, qq. 18-22`) -/

/--
@provenance st_id="III.q18.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Suppositum", "Hypostasis", "Persona", "CausaInstrumentalis", "CausaPrincipalis", "Simpliciter", "SecundumQuid"]
@english_summary "Whether there are two wills in Christ. Proves via IP-0181 that Christ possesses both a divine will and a human will belonging to His two complete natures while acting in one Suppositum as an animated rational instrument, refuting OBJ_1..3 and distinguishing OBJ_4."
-/
theorem thm_III_q18_a1 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0181_voluntas_et_operatio_sequuntur_naturam ∧
    M.duaeVoluntatesInChristo ∧
    ¬ M.unaTantumVoluntasInChristo ∧
    M.voluntasPertinetAdNaturam M.naturaDivina M.voluntasDivina ∧
    M.voluntasPertinetAdNaturam M.naturaHumana M.voluntasHumana ∧
    M.actioPertinetAdSuppositum M.suppositumVerbi ∧
    M.instrumentumConiunctumDivinitatis M.voluntasHumana ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    (ModusCausalitatisSacramentalis.causaInstrumentalis ≠ ModusCausalitatisSacramentalis.causaPrincipalis) ∧
    M.sedContraHold id_III_q18_a1 1 ∧
    ¬ M.obiectioHold id_III_q18_a1 1 ∧
    ¬ M.obiectioHold id_III_q18_a1 2 ∧
    ¬ M.obiectioHold id_III_q18_a1 3 ∧
    ¬ M.obiectioHold id_III_q18_a1 4 := by
  have hIP1 := hB.1.1
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.1.1
  have hInst := M.ip.bridge_IP_0181_instrumentum_coniunctum hIP1
    ModusCausalitatisSacramentalis.causaInstrumentalis rfl
  exact ⟨hIP1, h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1,
         hInst, h.2.2.2.2.2.2.2.1,
         (hR id_III_q18_a1 1 1 h.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q18_a1 2 2 h.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q18_a1 3 3 h.2.2.2.2.2.2.2.2.2.2.1).2,
         (hD id_III_q18_a1 4 4 h.2.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q18.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Ratio", "Simpliciter", "SecundumQuid", "Motus"]
@english_summary "Whether in Christ there was a will of sensuality besides the will of reason. Proves both sensuality and rational will exist in Christ's human nature with sensuality subject to reason, distinguishing OBJ_2 as will by participation and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q18_a2 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.voluntasSensualitatisInChristo ∧
    M.voluntasRationisInChristo ∧
    M.sensualitasSubiectaRationi ∧
    (¬ M.predSensualitasVoluntas.simpliciter M.voluntasSensualitatis ∧
     M.predSensualitasVoluntas.secundumQuid RespectusChristologicus.secundumParticipationemSensualitatis M.voluntasSensualitatis) ∧
    M.sedContraHold id_III_q18_a2 1 ∧
    ¬ M.obiectioHold id_III_q18_a2 1 ∧
    ¬ M.obiectioHold id_III_q18_a2 2 ∧
    ¬ M.obiectioHold id_III_q18_a2 3 := by
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.1.2.1
  exact ⟨h.1, h.2.1, h.2.2.1,
         distinguo_simpliciter_secundumQuid M.predSensualitasVoluntas M.voluntasSensualitatis
           RespectusChristologicus.secundumParticipationemSensualitatis h.2.2.2.1 h.2.2.2.2.1,
         h.2.2.2.2.2.2.1,
         (hR id_III_q18_a2 1 1 h.2.2.2.2.2.2.2.1).2,
         (hD id_III_q18_a2 2 2 h.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q18_a2 3 3 h.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q18.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Natura", "Electio", "Simpliciter", "SecundumQuid"]
@english_summary "Whether in Christ there were two wills as regards the reason. Proves via IP-0182 a single rational will faculty having two distinct acts or modes (voluntas ut natura and voluntas ut ratio), distinguishing OBJ_3 secundum quid and refuting OBJ_1 and OBJ_2."
-/
theorem thm_III_q18_a3 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio ∧
    M.unaPotentiaVoluntatisRationis ∧
    M.voluntasUtNaturaInChristo ∧
    M.voluntasUtRatioInChristo ∧
    (¬ M.predVoluntasPluralis.simpliciter M.christus ∧
     M.predVoluntasPluralis.secundumQuid RespectusChristologicus.secundumActusEtRationes M.christus) ∧
    M.sedContraHold id_III_q18_a3 1 ∧
    ¬ M.obiectioHold id_III_q18_a3 1 ∧
    ¬ M.obiectioHold id_III_q18_a3 2 ∧
    ¬ M.obiectioHold id_III_q18_a3 3 := by
  have hIP2 := hB.1.2.1
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.1.2.2.1
  exact ⟨hIP2, h.1, h.2.1, h.2.2.1,
         M.ip.bridge_IP_0182_non_contrarietas hIP2 M.predVoluntasPluralis M.christus
           RespectusChristologicus.secundumActusEtRationes h.2.2.2.1 h.2.2.2.2.1,
         h.2.2.2.2.2.2.1,
         (hR id_III_q18_a3 1 1 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q18_a3 2 2 h.2.2.2.2.2.2.2.2.1).2,
         (hD id_III_q18_a3 3 3 h.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q18.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Electio", "Ratio", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Whether there was free-will in Christ. Proves Christ possessed liberum arbitrium and electio through His voluntas ut ratio without impeccability diminishing freedom, distinguishing OBJ_2 secundum quid and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q18_a4 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.liberumArbitriumInChristo ∧
    M.electioInChristo ∧
    M.impeccabilitasChristi ∧
    ¬ M.impeccabilitasDestruitLibertatem ∧
    (¬ M.predLiberumArbitrium.simpliciter M.christus ∧
     M.predLiberumArbitrium.secundumQuid RespectusChristologicus.secundumRationemUtRatio M.christus) ∧
    M.sedContraHold id_III_q18_a4 1 ∧
    ¬ M.obiectioHold id_III_q18_a4 1 ∧
    ¬ M.obiectioHold id_III_q18_a4 2 ∧
    ¬ M.obiectioHold id_III_q18_a4 3 := by
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.1.2.2.2.1
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1,
         distinguo_simpliciter_secundumQuid M.predLiberumArbitrium M.christus
           RespectusChristologicus.secundumRationemUtRatio h.2.2.2.2.1 h.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.1,
         (hR id_III_q18_a4 1 1 h.2.2.2.2.2.2.2.2.1).2,
         (hD id_III_q18_a4 2 2 h.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q18_a4 3 3 h.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q18.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Ratio", "SecundumSe", "Simpliciter", "SecundumQuid"]
@english_summary "Whether the human will of Christ was altogether conformed to the Divine will in the thing willed. Proves voluntas ut ratio was always conformed to the divine will while sensuality and voluntas ut natura naturally shrank from pain as ordered by God, distinguishing OBJ_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q18_a5 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.voluntasUtRatioConformisDivinae ∧
    M.voluntasUtNaturaRefugitPoenam ∧
    M.voluntasSensualitatisRefugitPoenam ∧
    M.deusVoluitNaturalemMotumHumanitatis ∧
    (¬ M.predConformitasVoliti.simpliciter M.voluntasSensualitatis ∧
     M.predConformitasVoliti.secundumQuid RespectusChristologicus.secundumRationemUtRatio M.voluntasSensualitatis) ∧
    M.sedContraHold id_III_q18_a5 1 ∧
    ¬ M.obiectioHold id_III_q18_a5 1 ∧
    ¬ M.obiectioHold id_III_q18_a5 2 ∧
    ¬ M.obiectioHold id_III_q18_a5 3 := by
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.1.2.2.2.2.1
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1,
         distinguo_simpliciter_secundumQuid M.predConformitasVoliti M.voluntasSensualitatis
           RespectusChristologicus.secundumRationemUtRatio h.2.2.2.2.1 h.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.1,
         (hD id_III_q18_a5 1 1 h.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q18_a5 2 2 h.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q18_a5 3 3 h.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q18.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Ratio", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "Whether there was contrariety of wills in Christ. Proves via IP-0182 zero contrariety because opposition is absent in the same power and respect, leaving ordered diversity of desires, distinguishing OBJ_3 secundum quid and refuting OBJ_1 and OBJ_2."
-/
theorem thm_III_q18_a6 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio ∧
    ¬ M.contrarietasVoluntatumInChristo ∧
    ¬ M.oppositioInEodemEtSecundumIdem ∧
    M.diversitasAbsqueContrarietate ∧
    (¬ M.predContrarietas.simpliciter M.christus ∧
     M.predContrarietas.secundumQuid RespectusChristologicus.secundumActusEtRationes M.christus) ∧
    M.sedContraHold id_III_q18_a6 1 ∧
    ¬ M.obiectioHold id_III_q18_a6 1 ∧
    ¬ M.obiectioHold id_III_q18_a6 2 ∧
    ¬ M.obiectioHold id_III_q18_a6 3 := by
  have hIP2 := hB.1.2.1
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.1.2.2.2.2.2
  exact ⟨hIP2, h.1, h.2.1, h.2.2.1,
         M.ip.bridge_IP_0182_non_contrarietas hIP2 M.predContrarietas M.christus
           RespectusChristologicus.secundumActusEtRationes h.2.2.2.1 h.2.2.2.2.1,
         h.2.2.2.2.2.2.1,
         (hR id_III_q18_a6 1 1 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q18_a6 2 2 h.2.2.2.2.2.2.2.2.1).2,
         (hD id_III_q18_a6 3 3 h.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Suppositum", "CausaInstrumentalis", "CausaPrincipalis", "Virtus"]
@english_summary "Whether in Christ there is only one operation of the Godhead and Manhood. Proves via IP-0181 two distinct operations following the two natures with the human nature serving as animated instrumental cause in theandric concurrence, refuting all five objections."
-/
theorem thm_III_q19_a1 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0181_voluntas_et_operatio_sequuntur_naturam ∧
    M.duaeOperationesDivinitatisEtHumanitatis ∧
    ¬ M.unaTantumOperatioInChristo ∧
    M.operatioPropriaSecundumNaturam AspectusOperationis.operatioDivina ∧
    M.operatioPropriaSecundumNaturam AspectusOperationis.operatioHumanaPropria ∧
    M.operatioTheandricaConcurrens ∧
    M.sedContraHold id_III_q19_a1 1 ∧
    ¬ M.obiectioHold id_III_q19_a1 1 ∧
    ¬ M.obiectioHold id_III_q19_a1 2 ∧
    ¬ M.obiectioHold id_III_q19_a1 3 ∧
    ¬ M.obiectioHold id_III_q19_a1 4 ∧
    ¬ M.obiectioHold id_III_q19_a1 5 := by
  have hIP1 := hB.1.1
  have hR := hB.2.1.1
  have h := hB.2.2.2.1.1
  exact ⟨hIP1, h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.2.1,
         (hR id_III_q19_a1 1 1 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q19_a1 2 2 h.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q19_a1 3 3 h.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q19_a1 4 4 h.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q19_a1 5 5 h.2.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q19.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Ratio", "Motus", "Virtus", "PerSe"]
@english_summary "Whether in Christ there are several human operations. Proves properly human operation from reason is unified in order while multiple operations exist across distinct powers, capturing the non-bijective Disputatio (3 OBJ, 1 SC, 2 RES with OBJ_3 absorbed directly in Respondeo)."
-/
theorem thm_III_q19_a2 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.unaOperatioProprieHumanaExRatione ∧
    M.pluresOperationesSecundumPotentias ∧
    M.imperiumRationisUnitOrdinem ∧
    M.operatioPropriaSecundumNaturam AspectusOperationis.operatioSensitivaVelVegetativa ∧
    M.respondeoHold id_III_q19_a2 ∧
    M.sedContraHold id_III_q19_a2 1 ∧
    M.nexusResolvit ⟨id_III_q19_a2, LocusDisputationis.obiectio 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
    (∀ j m, ¬ M.nexusResolvit ⟨id_III_q19_a2, LocusDisputationis.obiectio 3, some j, m⟩) ∧
    ¬ M.obiectioHold id_III_q19_a2 1 ∧
    ¬ M.obiectioHold id_III_q19_a2 2 ∧
    ¬ M.obiectioHold id_III_q19_a2 3 := by
  have hR := hB.2.1.1
  have hA := hB.2.1.2.2.1
  have h := hB.2.2.2.1.2.1
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2,
         (hR id_III_q19_a2 1 1 h.2.2.2.2.2.2.1).2,
         (hR id_III_q19_a2 2 2 h.2.2.2.2.2.2.2.1).2,
         (hA id_III_q19_a2 3 h.2.2.2.2.2.2.2.2.1).2⟩

/--
@provenance st_id="III.q19.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Virtus", "Esse", "Motus"]
@english_summary "Whether the human action of Christ could be meritorious to Him. Proves via IP-0183 that Christ merited bodily glorification and exaltation while in via with respect to passibility, not grace or beatific vision already possessed from conception, refuting all four objections."
-/
theorem thm_III_q19_a3 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0183_meritum_et_caput_ecclesiae ∧
    M.christusSibiMeruitGloriamCorporis ∧
    ¬ M.christusSibiMeruitGratiamVelBeatitudinem ∧
    M.christusSimulViatorEtComprehensor ∧
    M.statusCorporisChristiInPassionisTempore ≠ M.statusAnimaeChristi ∧
    M.sedContraHold id_III_q19_a3 1 ∧
    ¬ M.obiectioHold id_III_q19_a3 1 ∧
    ¬ M.obiectioHold id_III_q19_a3 2 ∧
    ¬ M.obiectioHold id_III_q19_a3 3 ∧
    ¬ M.obiectioHold id_III_q19_a3 4 := by
  have hIP3 := hB.1.2.2.1
  have hR := hB.2.1.1
  have h := hB.2.2.2.1.2.2.1
  have hStatus : M.statusCorporisChristiInPassionisTempore ≠ M.statusAnimaeChristi := by
    rw [h.2.2.2.1, h.2.2.2.2.1]
    exact M.ip.bridge_IP_0183_status_viae hIP3
  exact ⟨hIP3, h.1, h.2.1, h.2.2.1, hStatus, h.2.2.2.2.2.2.1,
         (hR id_III_q19_a3 1 1 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q19_a3 2 2 h.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q19_a3 3 3 h.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q19_a3 4 4 h.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q19.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Persona", "Virtus", "Esse"]
@english_summary "Whether Christ could merit for others. Proves via IP-0183 that Christ's fullness of grace as Head of the Church (Caput Ecclesiae) overflows through mystical-body solidarity to merit grace and salvation for all members, refuting all three objections."
-/
theorem thm_III_q19_a4 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0183_meritum_et_caput_ecclesiae ∧
    M.christusNobisMeruitSalutem ∧
    M.gratiaCapitisInChristo ∧
    M.solidaritasCorporisMystici ∧
    M.sedContraHold id_III_q19_a4 1 ∧
    ¬ M.obiectioHold id_III_q19_a4 1 ∧
    ¬ M.obiectioHold id_III_q19_a4 2 ∧
    ¬ M.obiectioHold id_III_q19_a4 3 := by
  have hIP3 := hB.1.2.2.1
  have hR := hB.2.1.1
  have h := hB.2.2.2.1.2.2.2
  exact ⟨hIP3, h.1, h.2.1, h.2.2.1, h.2.2.2.2.1,
         (hR id_III_q19_a4 1 1 h.2.2.2.2.2.1).2,
         (hR id_III_q19_a4 2 2 h.2.2.2.2.2.2.1).2,
         (hR id_III_q19_a4 3 3 h.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q20.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Essentia", "Persona", "Simpliciter", "SecundumQuid"]
@english_summary "Whether we may say that Christ is subject to the Father. Proves via IP-0184 that Christ is subject to the Father according to His assumed human nature while consubstantial and equal according to His divine nature, distinguishing OBJ_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q20_a1 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0184_subiectio_et_oratio_secundum_naturam_assumptam ∧
    M.christusSubiectusPatriSecundumHumanam ∧
    ¬ M.christusSubiectusPatriSecundumDivinam ∧
    (M.trinitas.essentiaPersonae PersonaDivina.filius = M.trinitas.essentiaUnica ∧
     M.trinitas.relatioConstitutiva PersonaDivina.pater ≠ M.trinitas.relatioConstitutiva PersonaDivina.filius) ∧
    (¬ M.predSubiectioPatri.simpliciter M.christus ∧
     M.predSubiectioPatri.secundumQuid RespectusChristologicus.secundumHumanamNaturam M.christus) ∧
    M.sedContraHold id_III_q20_a1 1 ∧
    ¬ M.obiectioHold id_III_q20_a1 1 ∧
    ¬ M.obiectioHold id_III_q20_a1 2 ∧
    ¬ M.obiectioHold id_III_q20_a1 3 := by
  have hIP4 := hB.1.2.2.2.1
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.2.2.1.1
  exact ⟨hIP4, h.1, h.2.1,
         M.ip.bridge_IP_0184_trinitas_et_subiectio hIP4 M.trinitas,
         distinguo_simpliciter_secundumQuid M.predSubiectioPatri M.christus
           RespectusChristologicus.secundumHumanamNaturam h.2.2.1 h.2.2.2.1,
         h.2.2.2.2.2.1,
         (hD id_III_q20_a1 1 1 h.2.2.2.2.2.2.1).2,
         (hR id_III_q20_a1 2 2 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q20_a1 3 3 h.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q20.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Hypostasis", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Whether Christ is subject to Himself. Proves via IP-0184 that one Suppositum is subject to Himself according to human nature toward divine nature, capturing the non-bijective Disputatio (3 OBJ, 3 SC, 4 RES with RES_1..2 distinguishing OBJ_1..2, RES_3 refuting OBJ_3, and RES_4 qualifying SC_1)."
-/
theorem thm_III_q20_a2 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0184_subiectio_et_oratio_secundum_naturam_assumptam ∧
    M.christusSubiectusSibiSecundumHumanamDivinae ∧
    M.subiectioEtDominiumInSuppositoRationeNaturae ∧
    ¬ M.christusSubiectusSibiSecundumEandemNaturam ∧
    (¬ M.predSubiectioSibi.simpliciter M.christus ∧
     M.predSubiectioSibi.secundumQuid RespectusChristologicus.secundumHumanamNaturam M.christus) ∧
    M.sedContraHold id_III_q20_a2 1 ∧
    M.sedContraHold id_III_q20_a2 2 ∧
    M.sedContraHold id_III_q20_a2 3 ∧
    M.nexusResolvit ⟨id_III_q20_a2, LocusDisputationis.sedContra 1, some 4, ModusResolutionis.qualifiedSedContra⟩ ∧
    M.responsioHold id_III_q20_a2 4 ∧
    M.sedContraQualified id_III_q20_a2 1 ∧
    ¬ M.obiectioHold id_III_q20_a2 1 ∧
    ¬ M.obiectioHold id_III_q20_a2 2 ∧
    ¬ M.obiectioHold id_III_q20_a2 3 := by
  have hIP4 := hB.1.2.2.2.1
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have hQ := hB.2.1.2.2.2
  have h := hB.2.2.2.2.1.2
  have hSC1 := hQ id_III_q20_a2 1 4 h.2.2.2.2.2.2.2.2.2.2.2.2
  exact ⟨hIP4, h.1, h.2.1, h.2.2.1,
         distinguo_simpliciter_secundumQuid M.predSubiectioSibi M.christus
           RespectusChristologicus.secundumHumanamNaturam h.2.2.2.1 h.2.2.2.2.1,
         h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.2.2.2.2.2,
         hSC1.1, hSC1.2,
         (hD id_III_q20_a2 1 1 h.2.2.2.2.2.2.2.2.2.1).2,
         (hD id_III_q20_a2 2 2 h.2.2.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q20_a2 3 3 h.2.2.2.2.2.2.2.2.2.2.2.1).2⟩

/--
@provenance st_id="III.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Ratio", "Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "Whether it is becoming of Christ to pray. Proves via IP-0184 that prayer is fitting and possible for Christ according to His human nature as the unfolding of human will before God, distinguishing OBJ_3 secundum quid and refuting OBJ_1 and OBJ_2."
-/
theorem thm_III_q21_a1 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0184_subiectio_et_oratio_secundum_naturam_assumptam ∧
    M.convenitChristoOrare ∧
    M.ordoModalis.possibile M.convenitChristoOrare ∧
    M.oratioEstExplicatioVoluntatisApudDeum ∧
    M.christusOratSecundumHumanamNaturam ∧
    (¬ M.predOratio.simpliciter M.christus ∧
     M.predOratio.secundumQuid RespectusChristologicus.secundumHumanamNaturam M.christus) ∧
    M.sedContraHold id_III_q21_a1 1 ∧
    ¬ M.obiectioHold id_III_q21_a1 1 ∧
    ¬ M.obiectioHold id_III_q21_a1 2 ∧
    ¬ M.obiectioHold id_III_q21_a1 3 := by
  have hIP4 := hB.1.2.2.2.1
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.2.2.2.1.1
  exact ⟨hIP4, h.1, M.ordoModalis.conv_impl_poss _ h.2.1, h.2.2.1, h.2.2.2.1,
         distinguo_simpliciter_secundumQuid M.predOratio M.christus
           RespectusChristologicus.secundumHumanamNaturam h.2.2.2.2.1 h.2.2.2.2.2.1,
         h.2.2.2.2.2.2.2.1,
         (hR id_III_q21_a1 1 1 h.2.2.2.2.2.2.2.2.1).2,
         (hR id_III_q21_a1 2 2 h.2.2.2.2.2.2.2.2.2.1).2,
         (hD id_III_q21_a1 3 3 h.2.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q21.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Natura", "Motus", "SecundumSe"]
@english_summary "Whether it pertains to Christ to pray according to His sensuality. Proves sensuality cannot elicit prayer itself, whereas reason fittingly prays on behalf of sensuality (pro sensualitate) as interpreter of its natural affect, refuting all three objections."
-/
theorem thm_III_q21_a2 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.sensualitasElicitOrationem ∧
    M.ratioOratProSensualitate ∧
    M.ordoModalis.possibile M.ratioOratProSensualitate ∧
    M.sedContraHold id_III_q21_a2 1 ∧
    ¬ M.obiectioHold id_III_q21_a2 1 ∧
    ¬ M.obiectioHold id_III_q21_a2 2 ∧
    ¬ M.obiectioHold id_III_q21_a2 3 := by
  have hR := hB.2.1.1
  have h := hB.2.2.2.2.2.1.2.1
  exact ⟨h.1, h.2.1, M.ordoModalis.conv_impl_poss _ h.2.2.1, h.2.2.2.2.1,
         (hR id_III_q21_a2 1 1 h.2.2.2.2.2.1).2,
         (hR id_III_q21_a2 2 2 h.2.2.2.2.2.2.1).2,
         (hR id_III_q21_a2 3 3 h.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q21.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Natura", "Gratia", "Virtus"]
@english_summary "Whether it was fitting that Christ should pray for Himself. Proves Christ fittingly prayed for Himself both to express subordinated sensual affect and to ask for the glory of His Resurrection, refuting all three objections."
-/
theorem thm_III_q21_a3 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.convenitChristoOrareProSeipso ∧
    M.ordoModalis.possibile M.convenitChristoOrareProSeipso ∧
    M.christusOratProGloriaResurrectionis ∧
    M.christusExprimitAffectumSensualitatisSubord ∧
    M.sedContraHold id_III_q21_a3 1 ∧
    ¬ M.obiectioHold id_III_q21_a3 1 ∧
    ¬ M.obiectioHold id_III_q21_a3 2 ∧
    ¬ M.obiectioHold id_III_q21_a3 3 := by
  have hR := hB.2.1.1
  have h := hB.2.2.2.2.2.1.2.2.1
  exact ⟨h.1, M.ordoModalis.conv_impl_poss _ h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1,
         (hR id_III_q21_a3 1 1 h.2.2.2.2.2.2.1).2,
         (hR id_III_q21_a3 2 2 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q21_a3 3 3 h.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q21.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Natura", "Virtus", "PerSe"]
@english_summary "Whether Christ's prayer was always heard. Proves via IP-0182 and IP-0184 that every prayer properly expressing voluntas ut ratio was heard, capturing the non-bijective Disputatio (4 OBJ, 1 SC, 3 RES with RES_3 -> OBJ_4 and OBJ_3 absorbed in Respondeo)."
-/
theorem thm_III_q21_a4 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio ∧
    M.ip.IP_0184_subiectio_et_oratio_secundum_naturam_assumptam ∧
    M.omnisOratioChristiExaudita ∧
    M.oratioProprieExprimitVoluntatemUtRatio ∧
    M.voluntasUtRatioSemperConcordatDeo ∧
    M.respondeoHold id_III_q21_a4 ∧
    M.sedContraHold id_III_q21_a4 1 ∧
    M.nexusResolvit ⟨id_III_q21_a4, LocusDisputationis.obiectio 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
    (∀ j m, ¬ M.nexusResolvit ⟨id_III_q21_a4, LocusDisputationis.obiectio 3, some j, m⟩) ∧
    ¬ M.obiectioHold id_III_q21_a4 1 ∧
    ¬ M.obiectioHold id_III_q21_a4 2 ∧
    ¬ M.obiectioHold id_III_q21_a4 3 ∧
    ¬ M.obiectioHold id_III_q21_a4 4 := by
  have hIP2 := hB.1.2.1
  have hIP4 := hB.1.2.2.2.1
  have hR := hB.2.1.1
  have hA := hB.2.1.2.2.1
  have h := hB.2.2.2.2.2.1.2.2.2
  exact ⟨hIP2, hIP4, h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1,
         h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2,
         (hR id_III_q21_a4 1 1 h.2.2.2.2.2.1).2,
         (hR id_III_q21_a4 2 2 h.2.2.2.2.2.2.1).2,
         (hA id_III_q21_a4 3 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q21_a4 4 3 h.2.2.2.2.2.2.2.2.1).2⟩

/--
@provenance st_id="III.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Gratia", "Sacramentum", "Virtus"]
@english_summary "Whether it is fitting that Christ should be a priest. Proves via IP-0185 that it is fitting and possible for Christ as man to be priest and mediator between God and the people, refuting all three objections."
-/
theorem thm_III_q22_a1 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile ∧
    M.convenitChristoEsseSacerdotem ∧
    M.ordoModalis.possibile M.convenitChristoEsseSacerdotem ∧
    M.sacerdosEstMediatorDeiEtPopuli ∧
    M.christusSacerdosSecundumHumanamNaturam ∧
    M.sedContraHold id_III_q22_a1 1 ∧
    ¬ M.obiectioHold id_III_q22_a1 1 ∧
    ¬ M.obiectioHold id_III_q22_a1 2 ∧
    ¬ M.obiectioHold id_III_q22_a1 3 := by
  have hIP5 := hB.1.2.2.2.2
  have hR := hB.2.1.1
  have h := hB.2.2.2.2.2.2.1
  exact ⟨hIP5, h.1,
         M.ip.bridge_IP_0185_convenientia_sacerdotii hIP5 M.ordoModalis _ h.2.1,
         h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1,
         (hR id_III_q22_a1 1 1 h.2.2.2.2.2.2.1).2,
         (hR id_III_q22_a1 2 2 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q22_a1 3 3 h.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q22.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Sacramentum", "Natura", "Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "Whether Christ was Himself both priest and victim. Proves via IP-0185 and Augustine's axiom of visible sacrifice as a sacrament that Christ is both priest and unblemished victim according to His human nature, refuting OBJ_1 and distinguishing OBJ_2 and OBJ_3."
-/
theorem thm_III_q22_a2 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile ∧
    M.christusIdemSacerdosEtHostia ∧
    M.sacrificiumVisibileSignumInvisibilis ∧
    M.hostiaImmaculataSinePeccato ∧
    (¬ M.predHostia.simpliciter M.christus ∧
     M.predHostia.secundumQuid RespectusChristologicus.secundumHumanamNaturam M.christus) ∧
    M.sedContraHold id_III_q22_a2 1 ∧
    ¬ M.obiectioHold id_III_q22_a2 1 ∧
    ¬ M.obiectioHold id_III_q22_a2 2 ∧
    ¬ M.obiectioHold id_III_q22_a2 3 := by
  have hIP5 := hB.1.2.2.2.2
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.2.2.2.2.2.1
  exact ⟨hIP5, h.1, h.2.1, h.2.2.1,
         distinguo_simpliciter_secundumQuid M.predHostia M.christus
           RespectusChristologicus.secundumHumanamNaturam h.2.2.2.1 h.2.2.2.2.1,
         h.2.2.2.2.2.2.1,
         (hR id_III_q22_a2 1 1 h.2.2.2.2.2.2.2.1).2,
         (hD id_III_q22_a2 2 2 h.2.2.2.2.2.2.2.2.1).2,
         (hD id_III_q22_a2 3 3 h.2.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q22.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Virtus", "Sacramentum", "Esse"]
@english_summary "Whether the effect of Christ's priesthood is the expiation of sins. Proves Christ's priesthood effects expiation by blotting out the stain of guilt through grace and removing the debt of punishment through satisfaction, refuting all three objections."
-/
theorem thm_III_q22_a3 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.effectusSacerdotiiExpiatioPeccatorum ∧
    M.deletioMaculaeCulpaePerGratiam ∧
    M.remissioReatusPoenaePerSatisfactionem ∧
    M.sedContraHold id_III_q22_a3 1 ∧
    ¬ M.obiectioHold id_III_q22_a3 1 ∧
    ¬ M.obiectioHold id_III_q22_a3 2 ∧
    ¬ M.obiectioHold id_III_q22_a3 3 := by
  have hR := hB.2.1.1
  have h := hB.2.2.2.2.2.2.2.2.1
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.2.1,
         (hR id_III_q22_a3 1 1 h.2.2.2.2.2.1).2,
         (hR id_III_q22_a3 2 2 h.2.2.2.2.2.2.1).2,
         (hR id_III_q22_a3 3 3 h.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q22.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "Whether the effect of the priesthood of Christ pertained not only to others, but also to Himself. Proves sinless Christ offered expiatory sacrifice primarily for others while meriting bodily glory for Himself, distinguishing OBJ_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q22_a4 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.effectusSacerdotiiPertinetPrimarioAdAlios ∧
    M.christusNullumHabuitPeccatumExpiandum ∧
    (¬ M.predEffectusSacerdotii.simpliciter M.christus ∧
     M.predEffectusSacerdotii.secundumQuid RespectusChristologicus.secundumExpiationemAliorum M.christus) ∧
    M.sedContraHold id_III_q22_a4 1 ∧
    ¬ M.obiectioHold id_III_q22_a4 1 ∧
    ¬ M.obiectioHold id_III_q22_a4 2 ∧
    ¬ M.obiectioHold id_III_q22_a4 3 := by
  have hR := hB.2.1.1
  have hD := hB.2.1.2.1
  have h := hB.2.2.2.2.2.2.2.2.2.1
  exact ⟨h.1, h.2.1,
         distinguo_simpliciter_secundumQuid M.predEffectusSacerdotii M.christus
           RespectusChristologicus.secundumExpiationemAliorum h.2.2.1 h.2.2.2.1,
         h.2.2.2.2.2.1,
         (hD id_III_q22_a4 1 1 h.2.2.2.2.2.2.1).2,
         (hR id_III_q22_a4 2 2 h.2.2.2.2.2.2.2.1).2,
         (hR id_III_q22_a4 3 3 h.2.2.2.2.2.2.2.2).2⟩

/--
@provenance st_id="III.q22.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Sacramentum", "Esse", "Virtus", "Motus"]
@english_summary "Whether the priesthood of Christ endures for ever. Proves via IP-0185 that although the temporal oblation occurred once, Christ's priesthood endures forever through its eternal consummation, capturing the non-bijective Disputatio (3 OBJ, 1 SC, 2 RES with OBJ_3 absorbed in Respondeo)."
-/
theorem thm_III_q22_a5 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile ∧
    M.sacerdotiumChristiInAeternum ∧
    M.oblatioSacrificiiSemelTransiens ∧
    M.consummatioSacrificiiAeterna ∧
    M.respondeoHold id_III_q22_a5 ∧
    M.sedContraHold id_III_q22_a5 1 ∧
    M.nexusResolvit ⟨id_III_q22_a5, LocusDisputationis.obiectio 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
    (∀ j m, ¬ M.nexusResolvit ⟨id_III_q22_a5, LocusDisputationis.obiectio 3, some j, m⟩) ∧
    ¬ M.obiectioHold id_III_q22_a5 1 ∧
    ¬ M.obiectioHold id_III_q22_a5 2 ∧
    ¬ M.obiectioHold id_III_q22_a5 3 := by
  have hIP5 := hB.1.2.2.2.2
  have hR := hB.2.1.1
  have hA := hB.2.1.2.2.1
  have h := hB.2.2.2.2.2.2.2.2.2.2.1
  exact ⟨hIP5, h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1,
         h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2,
         (hR id_III_q22_a5 1 1 h.2.2.2.2.2.1).2,
         (hR id_III_q22_a5 2 2 h.2.2.2.2.2.2.1).2,
         (hA id_III_q22_a5 3 h.2.2.2.2.2.2.2.1).2⟩

/--
@provenance st_id="III.q22.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Sacramentum", "Gratia", "Ratio", "Esse"]
@english_summary "Whether the priesthood of Christ was according to the order of Melchisedech. Proves Christ's priesthood is prefigured by Melchisedech rather than the Aaronic Law in its eternity and bread-and-wine figure of the Eucharist, refuting all three objections."
-/
theorem thm_III_q22_a6 (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.sacerdotiumSecundumOrdinemMelchisedech ∧
    M.sacerdotiumLegisVeterisFiguraChristi ∧
    M.melchisedechFiguraEucharistiaeEtAeternitatis ∧
    M.sedContraHold id_III_q22_a6 1 ∧
    ¬ M.obiectioHold id_III_q22_a6 1 ∧
    ¬ M.obiectioHold id_III_q22_a6 2 ∧
    ¬ M.obiectioHold id_III_q22_a6 3 := by
  have hR := hB.2.1.1
  have h := hB.2.2.2.2.2.2.2.2.2.2.2
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.2.1,
         (hR id_III_q22_a6 1 1 h.2.2.2.2.2.1).2,
         (hR id_III_q22_a6 2 2 h.2.2.2.2.2.2.1).2,
         (hR id_III_q22_a6 3 3 h.2.2.2.2.2.2.2).2⟩

/-! ### Landmark Non-Bijective & Full-Cluster Synthesis Theorems -/

/-- **Landmark Theorem (`III.q18–q22` Non-Bijective Disputatio)**: Captures all four
non-bijective articles (`III.q19.a2`, `III.q20.a2`, `III.q21.a4`, `III.q22.a5`) together
with their exact absorbed `OBJ_3` loci and `RES_4 -> SC_1` qualification. -/
theorem landmark_non_bijective_disputatio_III_Q18_Q22
    (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.nexusResolvit ⟨id_III_q19_a2, LocusDisputationis.obiectio 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
    M.nexusResolvit ⟨id_III_q20_a2, LocusDisputationis.sedContra 1, some 4, ModusResolutionis.qualifiedSedContra⟩ ∧
    M.sedContraQualified id_III_q20_a2 1 ∧
    M.nexusResolvit ⟨id_III_q21_a4, LocusDisputationis.obiectio 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
    M.nexusResolvit ⟨id_III_q22_a5, LocusDisputationis.obiectio 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
    ¬ M.obiectioHold id_III_q19_a2 3 ∧
    ¬ M.obiectioHold id_III_q21_a4 3 ∧
    ¬ M.obiectioHold id_III_q22_a5 3 := by
  have h19 := thm_III_q19_a2 M hB
  have h20 := thm_III_q20_a2 M hB
  have h21 := thm_III_q21_a4 M hB
  have h22 := thm_III_q22_a5 M hB
  exact ⟨h19.2.2.2.2.2.2.1,
         h20.2.2.2.2.2.2.2.2.1,
         h20.2.2.2.2.2.2.2.2.2.2.1,
         h21.2.2.2.2.2.2.2.1,
         h22.2.2.2.2.2.2.1,
         h19.2.2.2.2.2.2.2.2.2.2,
         h21.2.2.2.2.2.2.2.2.2.2.2.1,
         h22.2.2.2.2.2.2.2.2.2.2⟩

/-- Full-cluster synthesis uniting Christ's two wills, operations, merit, subjection, prayer,
and eternal priesthood under `ImplicitPremisesActive M`. -/
theorem doctrina_III_Q18_Q22_completa (M : III_Q18_Q22_DeIncarnationeState) (hB : RespondeoBody M) :
    M.duaeVoluntatesInChristo ∧
    ¬ M.contrarietasVoluntatumInChristo ∧
    M.duaeOperationesDivinitatisEtHumanitatis ∧
    M.christusNobisMeruitSalutem ∧
    M.christusSubiectusPatriSecundumHumanam ∧
    M.omnisOratioChristiExaudita ∧
    M.christusIdemSacerdosEtHostia ∧
    M.sacerdotiumChristiInAeternum ∧
    ImplicitPremisesActive M :=
  ⟨(thm_III_q18_a1 M hB).2.1,
   (thm_III_q18_a6 M hB).2.1,
   (thm_III_q19_a1 M hB).2.1,
   (thm_III_q19_a4 M hB).2.1,
   (thm_III_q20_a1 M hB).2.1,
   (thm_III_q21_a4 M hB).2.2.1,
   (thm_III_q22_a2 M hB).2.1,
   (thm_III_q22_a5 M hB).2.1,
   hB.1⟩

/-- Cosmology-isolation witness: all five bridge premises (`IP-0181`..`IP-0185`) remain intact
when medieval `PhysicalCosmology` is detached. -/
theorem doctrina_independent_of_physical_cosmology :
    (defaultIP.IP_0181_voluntas_et_operatio_sequuntur_naturam ∧
     defaultIP.IP_0182_distinctio_voluntatis_ut_natura_et_ut_ratio ∧
     defaultIP.IP_0183_meritum_et_caput_ecclesiae ∧
     defaultIP.IP_0184_subiectio_et_oratio_secundum_naturam_assumptam ∧
     defaultIP.IP_0185_mediatio_sacerdotalis_et_sacrificium_visibile) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q18_Q22_DeIncarnatione.IP_PHYS_0181_motus_corporalis_et_elementa_naturae
        ModernDetachedCosmology detachedPhysIP :=
  core_ip_independent_of_phys_cosmology

/-! ### Static Cluster *Disputatio* Census -/

/-- Exact 22-article *Disputatio* census matching the packet (4 non-bijective: `III.q19.a2`,
`III.q20.a2`, `III.q21.a4`, `III.q22.a5`). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q18_a1, 4, 1, 4, true⟩
  , ⟨id_III_q18_a2, 3, 1, 3, true⟩
  , ⟨id_III_q18_a3, 3, 1, 3, true⟩
  , ⟨id_III_q18_a4, 3, 1, 3, true⟩
  , ⟨id_III_q18_a5, 3, 1, 3, true⟩
  , ⟨id_III_q18_a6, 3, 1, 3, true⟩
  , ⟨id_III_q19_a1, 5, 1, 5, true⟩
  , ⟨id_III_q19_a2, 3, 1, 2, false⟩
  , ⟨id_III_q19_a3, 4, 1, 4, true⟩
  , ⟨id_III_q19_a4, 3, 1, 3, true⟩
  , ⟨id_III_q20_a1, 3, 1, 3, true⟩
  , ⟨id_III_q20_a2, 3, 3, 4, false⟩
  , ⟨id_III_q21_a1, 3, 1, 3, true⟩
  , ⟨id_III_q21_a2, 3, 1, 3, true⟩
  , ⟨id_III_q21_a3, 3, 1, 3, true⟩
  , ⟨id_III_q21_a4, 4, 1, 3, false⟩
  , ⟨id_III_q22_a1, 3, 1, 3, true⟩
  , ⟨id_III_q22_a2, 3, 1, 3, true⟩
  , ⟨id_III_q22_a3, 3, 1, 3, true⟩
  , ⟨id_III_q22_a4, 3, 1, 3, true⟩
  , ⟨id_III_q22_a5, 3, 1, 2, false⟩
  , ⟨id_III_q22_a6, 3, 1, 3, true⟩
  ]

/-- Kernel-checked census invariants: 22 articles, 4 non-bijective, 71 objections, 24 *sed contra*,
69 explicit replies. -/
theorem census_III_Q18_Q22_verificatus :
    censusCluster.length = 22 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 4 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 71 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 24 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 69 := by
  decide

end FormalSumma.Adjudicated.III_Q18_Q22_DeIncarnatione
