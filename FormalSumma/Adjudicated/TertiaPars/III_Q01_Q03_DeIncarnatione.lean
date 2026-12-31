import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.ImplicitPremises.III_Q01_Q03_DeIncarnatione

/-!
@cluster "III_Q01_Q03_DeIncarnatione"
@part "III"
@articles 26
@authorship AUTHENTIC_ST
@register S1_METAPHYSICS
@provenance st_id="III.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Conveniens", "Esse", "Beatitudo", "Iustitia", "Gratia", "Ratio", "CausaEfficiens", "Motus", "Essentia", "FormaSubstantialis", "Accidens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Suppositum", "Substantia", "Hypostasis", "PersonaDivina", "Virtus"]
@english_summary "Adjudicated formalization of Summa Theologiae Tertia Pars, qq. 1-3 (De Incarnatione: fittingness, suppositional necessity, sin, and timing; mode of the hypostatic union in itself; and mode of union on the part of the assuming Divine Person). Reconciles BlindA and BlindB across all 26 articles, explicitly encodes the 3 non-bijective Disputatio structures (III.q2.a4, III.q2.a10, III.q2.a11), integrates ImplicitPremisesIII_Q01_Q03_DeIncarnatione (IP-0011..IP-0015), and maintains an open carrier state for Verifier instantiation and mutant falsification."
-/

namespace FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q01_Q03_DeIncarnatione

/-! ### Support Types & Canonical Article Identifiers -/

/-- Resolution mode linking a `Respondeo` / `Ad n` reply to a `Videtur quod` objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  deriving DecidableEq, Repr

/-- Qualified (`secundum quid`) respects employed in Scholastic `distinguo` operations across `ST III, qq. 1-3`. -/
inductive RespectusIncarnationis where
  | secundumNaturamDivinam
  | rationeSubsistendiInDuabusNaturis
  | inOrdineUnitatisEssentiae
  | inOrdineUnionisCreaturaeAdDeum
  | secundumPrincipiaNaturaeHumanae
  | exPartePersonaeAbInstanti
  deriving DecidableEq, Repr

/-- Stages of sacred history relevant to the timing of the Incarnation (`ST III, q. 1, aa. 5-6`). -/
inductive AetasMundi where
  | principiumMundi
  | statusLegisNaturae
  | statusLegisScriptae
  | plenitudoTemporis
  | finisMundi
  deriving DecidableEq, Repr

/-- Principal division of sin (`ST III, q. 1, a. 4`): original vs. actual. -/
inductive GenusPeccati where
  | originale
  | actuale
  deriving DecidableEq, Repr

/-- Two-case hypothetical status of humanity (`ST III, q. 1, a. 3`): had man persevered without sin vs. fallen after sin. -/
inductive StatusHypotheticusHominis where
  | antePeccatumSiPermansisset
  | postPeccatumLapsus
  deriving DecidableEq, Repr

/-- Mode of abstraction separating mental consideration from real separation (`ST III, q. 3, a. 3`). -/
inductive ModusAbstractionis where
  | abstractioIntellectus
  | separatioRealis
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

/-- Canonical register tag shared across all 26 articles of the cluster. -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S1_METAPHYSICS

/-- Canonical `ArticulusId` constants for `ST III, qq. 1-3`. -/
abbrev id_III_q1_a1  : ArticulusId := ⟨"III.q1.a1"⟩
abbrev id_III_q1_a2  : ArticulusId := ⟨"III.q1.a2"⟩
abbrev id_III_q1_a3  : ArticulusId := ⟨"III.q1.a3"⟩
abbrev id_III_q1_a4  : ArticulusId := ⟨"III.q1.a4"⟩
abbrev id_III_q1_a5  : ArticulusId := ⟨"III.q1.a5"⟩
abbrev id_III_q1_a6  : ArticulusId := ⟨"III.q1.a6"⟩
abbrev id_III_q2_a1  : ArticulusId := ⟨"III.q2.a1"⟩
abbrev id_III_q2_a2  : ArticulusId := ⟨"III.q2.a2"⟩
abbrev id_III_q2_a3  : ArticulusId := ⟨"III.q2.a3"⟩
abbrev id_III_q2_a4  : ArticulusId := ⟨"III.q2.a4"⟩
abbrev id_III_q2_a5  : ArticulusId := ⟨"III.q2.a5"⟩
abbrev id_III_q2_a6  : ArticulusId := ⟨"III.q2.a6"⟩
abbrev id_III_q2_a7  : ArticulusId := ⟨"III.q2.a7"⟩
abbrev id_III_q2_a8  : ArticulusId := ⟨"III.q2.a8"⟩
abbrev id_III_q2_a9  : ArticulusId := ⟨"III.q2.a9"⟩
abbrev id_III_q2_a10 : ArticulusId := ⟨"III.q2.a10"⟩
abbrev id_III_q2_a11 : ArticulusId := ⟨"III.q2.a11"⟩
abbrev id_III_q2_a12 : ArticulusId := ⟨"III.q2.a12"⟩
abbrev id_III_q3_a1  : ArticulusId := ⟨"III.q3.a1"⟩
abbrev id_III_q3_a2  : ArticulusId := ⟨"III.q3.a2"⟩
abbrev id_III_q3_a3  : ArticulusId := ⟨"III.q3.a3"⟩
abbrev id_III_q3_a4  : ArticulusId := ⟨"III.q3.a4"⟩
abbrev id_III_q3_a5  : ArticulusId := ⟨"III.q3.a5"⟩
abbrev id_III_q3_a6  : ArticulusId := ⟨"III.q3.a6"⟩
abbrev id_III_q3_a7  : ArticulusId := ⟨"III.q3.a7"⟩
abbrev id_III_q3_a8  : ArticulusId := ⟨"III.q3.a8"⟩

/-- Static *Disputatio* census matching the packet metadata, marking the 3 non-bijective articles. -/
def censusCluster : List CensusDisputationis := [
  ⟨id_III_q1_a1,  4, 1, 4, true⟩,
  ⟨id_III_q1_a2,  3, 1, 3, true⟩,
  ⟨id_III_q1_a3,  5, 1, 5, true⟩,
  ⟨id_III_q1_a4,  3, 1, 3, true⟩,
  ⟨id_III_q1_a5,  3, 1, 3, true⟩,
  ⟨id_III_q1_a6,  3, 1, 3, true⟩,
  ⟨id_III_q2_a1,  3, 1, 3, true⟩,
  ⟨id_III_q2_a2,  3, 1, 3, true⟩,
  ⟨id_III_q2_a3,  3, 1, 3, true⟩,
  ⟨id_III_q2_a4,  3, 1, 2, false⟩,
  ⟨id_III_q2_a5,  3, 1, 3, true⟩,
  ⟨id_III_q2_a6,  4, 1, 4, true⟩,
  ⟨id_III_q2_a7,  3, 1, 3, true⟩,
  ⟨id_III_q2_a8,  3, 1, 3, true⟩,
  ⟨id_III_q2_a9,  3, 1, 3, true⟩,
  ⟨id_III_q2_a10, 3, 1, 2, false⟩,
  ⟨id_III_q2_a11, 3, 1, 2, false⟩,
  ⟨id_III_q2_a12, 3, 1, 3, true⟩,
  ⟨id_III_q3_a1,  3, 1, 3, true⟩,
  ⟨id_III_q3_a2,  3, 1, 3, true⟩,
  ⟨id_III_q3_a3,  3, 1, 3, true⟩,
  ⟨id_III_q3_a4,  3, 1, 3, true⟩,
  ⟨id_III_q3_a5,  3, 1, 3, true⟩,
  ⟨id_III_q3_a6,  3, 1, 3, true⟩,
  ⟨id_III_q3_a7,  3, 1, 3, true⟩,
  ⟨id_III_q3_a8,  3, 1, 3, true⟩
]

/-! ### Open Canonical Carrier State (`III_Q01_Q03_DeIncarnationeState`) -/

/-- Open Adjudicated carrier state for cluster `III_Q01_Q03_DeIncarnatione`.

All doctrinal assertions and dialectical soundness laws live in `RespondeoBody` (NOT as
baked-in structure invariants) so a separate Verifier can instantiate this record over `Ω₀`
AND flip individual fields with `{ M₀ with ... }` for counterfeit-satisfiable mutants. -/
structure III_Q01_Q03_DeIncarnationeState where
  -- Explicit implicit-premise bundle (IP-0011..IP-0015)
  ip : ImplicitPremisesIII_Q01_Q03_DeIncarnatione
  -- Kernel metaphysical, modal, and Trinitarian anchors
  U           : Type
  ontologia   : OntologiaPrima U
  ordoModalis : OrdoModalis
  trinitas    : SystemaTrinitarium U
  -- Distinguished Christological entities and Lexicon wrappers
  naturaDivina         : Natura U
  naturaHumana         : Natura U
  naturaHumanaAltera   : Natura U
  animaChristi         : U
  corpusChristi        : U
  suppositumChristi    : Suppositum U
  personaVerbi         : U
  essePersonaleChristi : Esse U
  essentiaUnicaDivina  : Essentia U
  unioHypostatica      : U
  actusAssumptionis    : U
  relatioUnionis       : U
  gratiaUnionis        : U
  gratiaHabitualis     : U
  -- Conceptual `Ratio` tokens
  ratioUnionis      : Ratio
  ratioAssumptionis : Ratio
  -- Lexicon-anchored distinctions and causality modes
  distinctioPersonaHypostasis : DistinctioReEtRatione U
  distinctioUnioAssumptio     : DistinctioReEtRatione U
  modusUnionisHypostaticae    : CausalitasModus
  modusUnionisAccidentalis    : CausalitasModus
  -- Qualified predicates for Scholastic `distinguo` resolutions
  qualComposita       : QualifiedPred U RespectusIncarnationis
  qualMaximaUnionum   : QualifiedPred U RespectusIncarnationis
  qualGratiaNaturalis : QualifiedPred U RespectusIncarnationis
  -- Question 1: Fittingness, necessity, sin, and timing of the Incarnation
  incarnatio                    : Prop
  bonumDiffusivumSui            : Prop
  communicatioSummaCreaturae    : Prop
  reparatioHumaniGeneris        : Prop
  promovetInBonum               : Prop
  removetMalum                  : Prop
  iustitiaReparationis          : Prop
  peccatum                      : Prop
  peccatumOriginale             : Prop
  peccatumActuale               : Prop
  ordinatioScripturae           : Prop
  incarnatioSiNonFuissetPeccatum : Prop
  incarnatioExOrdinationeScripturae : StatusHypotheticusHominis → Prop
  remissioPeccatiOriginalis     : Prop
  remissioPeccatiActualis       : Prop
  ordinatioPrincipalis          : GenusPeccati → Prop
  incarnatioInAetate            : AetasMundi → Prop
  cognitioInfirmitatisHumanae   : AetasMundi → Prop
  ordoHumanaePraeparationis     : Prop
  motusAdPerfectionem           : AetasMundi → AetasMundi → Prop
  perfectioTemporis             : AetasMundi → Prop
  perfectioUniversiAnteFinem    : Prop
  causaEfficiensBeatitudinis    : U → Prop
  -- Question 2: Mode of the hypostatic union in itself
  unioInNatura                : Prop
  duaeNaturaeInconfusae       : Prop
  unioInPersona               : Prop
  unioInSupposito             : Prop
  unioAnimaeEtCorporis        : Prop
  formaSubstantialisCorporis  : U → U → Prop
  unioAccidentaliter          : Prop
  unioPerSeInPersona          : Prop
  estAccidensInhaerens        : U → Prop
  unioEstAliquidCreatum       : Prop
  relatioRealisInCreatura     : U → Prop
  relatioRationisInDeo        : Prop
  idemUnioEtAssumptio         : Prop
  assumptioDirecta            : U → U → Prop
  unioPerGratiam              : U → Prop
  gratiaHabitualisConsequens  : Prop
  gratiaUnionisSuperatNaturam : Prop
  meritaPraecesserunt         : U → Prop
  meritumRequirereSuppositum  : Prop
  -- Question 3: Mode of union on the part of the assuming Divine Person
  assumitPersona               : PersonaDivina → Natura U → Prop
  virtusOperativaDivina        : U → Prop
  principiumActusAssumptionis  : U → Prop
  terminusAssumptionis         : U → Prop
  assumitNaturaQuoadPrincipium : Natura U → Prop
  assumitNaturaQuoadTerminum   : Natura U → Prop
  assumitNaturaAbstracta       : ModusAbstractionis → Natura U → Prop
  infinitaPotentiaDivina       : Prop
  unaPersonaSineAlia           : PersonaDivina → Natura U → Prop
  actioAssumptionisCommunis    : Prop
  pluresPersonaeUnamNaturam    : PersonaDivina → PersonaDivina → Natura U → Prop
  confusioPersonarum           : Prop
  unaPersonaDuasNaturas        : PersonaDivina → Natura U → Natura U → Prop
  magisConveniensPersona       : PersonaDivina → Prop
  verbumExemplarCreationis     : PersonaDivina → Prop
  reparatioPerSapientiam       : PersonaDivina → Prop
  filiatioAdoptivaConformitas  : PersonaDivina → Prop
  -- Many-to-many *Disputatio* predicates
  obiectioHold  : ArticulusId → Nat → Prop
  sedContraHold : ArticulusId → Nat → Prop
  respondeoHold : ArticulusId → Prop
  responsioHold : ArticulusId → Nat → Prop
  nexusResolvit : NexusDisputationis → Prop

/-! ### Restrictive Core Theses & `RespondeoBody` -/

/-- Dialectical soundness clause linking `nexusResolvit` edges to refuted/distinguished/absorbed objections. -/
def DisputatioSound (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i, M.nexusResolvit ⟨a, i, none, ModusResolutionis.absorbedInRespondeo⟩ →
    M.respondeoHold a ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic/Patristic bridge premises (`IP-0011`..`IP-0015`). -/
def ImplicitPremisesActive (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.ip.IP_0011_bonum_diffusivum_sui ∧
  M.ip.IP_0012_necessitas_ex_suppositione_et_radix_peccati ∧
  M.ip.IP_0013_persona_natura_et_unio_non_accidentalis ∧
  M.ip.IP_0014_relatio_mixta_et_gratia_sine_merito ∧
  M.ip.IP_0015_actio_communis_et_terminus_personalis

/-- `III.q1.a1`: Fittingness of the Incarnation (`bonum diffusivum sui`). -/
def Body_III_q1_a1 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.bonumDiffusivumSui ∧
  M.communicatioSummaCreaturae ∧
  M.ordoModalis.conveniens M.incarnatio ∧
  M.unioInPersona ∧
  M.respondeoHold id_III_q1_a1 ∧
  M.sedContraHold id_III_q1_a1 1 ∧
  M.nexusResolvit ⟨id_III_q1_a1, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a1, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a1, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q1.a2`: Suppositional necessity (not absolute necessity) for human restoration. -/
def Body_III_q1_a2 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  ¬ M.ordoModalis.necessariumAbsolute M.incarnatio ∧
  ¬ M.ordoModalis.necessariumAbsolute (M.reparatioHumaniGeneris → M.incarnatio) ∧
  M.ordoModalis.necessariumExSuppositione (M.reparatioHumaniGeneris → M.incarnatio) ∧
  M.ordoModalis.conveniens M.incarnatio ∧
  M.ordoModalis.conveniens M.reparatioHumaniGeneris ∧
  M.promovetInBonum ∧
  M.removetMalum ∧
  M.iustitiaReparationis ∧
  M.respondeoHold id_III_q1_a2 ∧
  M.sedContraHold id_III_q1_a2 1 ∧
  M.nexusResolvit ⟨id_III_q1_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a2, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q1.a3`: Had man not sinned, God would not have become incarnate (according to revelation). -/
def Body_III_q1_a3 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.ordinatioScripturae ∧
  (M.ordinatioScripturae →
    ¬ M.incarnatioExOrdinationeScripturae StatusHypotheticusHominis.antePeccatumSiPermansisset ∧
    M.incarnatioExOrdinationeScripturae StatusHypotheticusHominis.postPeccatumLapsus) ∧
  ¬ M.ordoModalis.necessariumAbsolute
    (¬ M.incarnatioExOrdinationeScripturae StatusHypotheticusHominis.antePeccatumSiPermansisset) ∧
  M.ordoModalis.possibile
    (M.incarnatioExOrdinationeScripturae StatusHypotheticusHominis.antePeccatumSiPermansisset) ∧
  M.respondeoHold id_III_q1_a3 ∧
  M.sedContraHold id_III_q1_a3 1 ∧
  M.nexusResolvit ⟨id_III_q1_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a3, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a3, 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a3, 5, some 5, ModusResolutionis.refutedPremise⟩

/-- `III.q1.a4`: Incarnation ordered principally to original sin while also taking away actual sin. -/
def Body_III_q1_a4 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.ordinatioPrincipalis GenusPeccati.originale ∧
  ¬ M.ordinatioPrincipalis GenusPeccati.actuale ∧
  (M.incarnatio → M.remissioPeccatiOriginalis ∧ M.remissioPeccatiActualis) ∧
  (M.peccatumOriginale → M.reparatioHumaniGeneris) ∧
  M.respondeoHold id_III_q1_a4 ∧
  M.sedContraHold id_III_q1_a4 1 ∧
  M.nexusResolvit ⟨id_III_q1_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q1.a5`: Not fitting to become incarnate from the beginning of the human race. -/
def Body_III_q1_a5 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  ¬ M.ordoModalis.conveniens (M.incarnatioInAetate AetasMundi.principiumMundi) ∧
  M.ordoHumanaePraeparationis ∧
  M.cognitioInfirmitatisHumanae AetasMundi.statusLegisNaturae ∧
  M.cognitioInfirmitatisHumanae AetasMundi.statusLegisScriptae ∧
  M.motusAdPerfectionem AetasMundi.statusLegisNaturae AetasMundi.plenitudoTemporis ∧
  M.respondeoHold id_III_q1_a5 ∧
  M.sedContraHold id_III_q1_a5 1 ∧
  M.nexusResolvit ⟨id_III_q1_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q1.a6`: Incarnation ought not to have been delayed until the end of the world. -/
def Body_III_q1_a6 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  ¬ M.ordoModalis.conveniens (M.incarnatioInAetate AetasMundi.finisMundi) ∧
  M.ordoModalis.conveniens (M.incarnatioInAetate AetasMundi.plenitudoTemporis) ∧
  M.perfectioTemporis AetasMundi.plenitudoTemporis ∧
  M.perfectioUniversiAnteFinem ∧
  M.causaEfficiensBeatitudinis M.suppositumChristi.subiectum ∧
  M.respondeoHold id_III_q1_a6 ∧
  M.sedContraHold id_III_q1_a6 1 ∧
  M.nexusResolvit ⟨id_III_q1_a6, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q1_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q2.a1`: Union did not take place in the nature; two natures remain unconfused. -/
def Body_III_q2_a1 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  ¬ M.unioInNatura ∧
  M.duaeNaturaeInconfusae ∧
  M.naturaDivina.principium ≠ M.naturaHumana.principium ∧
  M.ontologia.gradus M.naturaDivina.principium = GradusEntis.actusPurusDeus ∧
  M.respondeoHold id_III_q2_a1 ∧
  M.sedContraHold id_III_q2_a1 1 ∧
  M.nexusResolvit ⟨id_III_q2_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q2.a2`: Union took place in the Person of the Word. -/
def Body_III_q2_a2 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.unioInPersona ∧
  M.suppositumChristi.subiectum = M.personaVerbi ∧
  M.essePersonaleChristi.actus = M.personaVerbi ∧
  M.respondeoHold id_III_q2_a2 ∧
  M.sedContraHold id_III_q2_a2 1 ∧
  M.nexusResolvit ⟨id_III_q2_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a2, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a2, 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q2.a3`: Union took place in the suppositum/hypostasis (`idem re, differens ratione` with Person). -/
def Body_III_q2_a3 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.unioInSupposito ∧
  M.distinctioPersonaHypostasis.idemRe M.suppositumChristi.subiectum M.personaVerbi ∧
  M.distinctioPersonaHypostasis.differensRatione M.suppositumChristi.subiectum M.personaVerbi ∧
  M.respondeoHold id_III_q2_a3 ∧
  M.sedContraHold id_III_q2_a3 1 ∧
  M.nexusResolvit ⟨id_III_q2_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q2.a4` [NON-BIJ: 3 OBJ, 1 SC, 2 RES; DirectResp OBJ_1]: Person of Christ simple `simpliciter`, composite `secundum quid`. -/
def Body_III_q2_a4 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.ontologia.gradus M.personaVerbi = GradusEntis.actusPurusDeus ∧
  ¬ M.qualComposita.simpliciter M.personaVerbi ∧
  ¬ M.qualComposita.secundumQuid RespectusIncarnationis.secundumNaturamDivinam M.personaVerbi ∧
  M.qualComposita.secundumQuid RespectusIncarnationis.rationeSubsistendiInDuabusNaturis M.personaVerbi ∧
  M.respondeoHold id_III_q2_a4 ∧
  M.sedContraHold id_III_q2_a4 1 ∧
  M.nexusResolvit ⟨id_III_q2_a4, 1, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a4, 2, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a4, 3, some 2, ModusResolutionis.refutedPremise⟩

/-- `III.q2.a5`: True union of rational soul (as substantial form) and body in Christ. -/
def Body_III_q2_a5 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.unioAnimaeEtCorporis ∧
  M.formaSubstantialisCorporis M.animaChristi M.corpusChristi ∧
  M.ontologia.formaSubstantialis M.animaChristi ∧
  M.ontologia.gradus M.naturaHumana.principium = GradusEntis.substantiaCompositaRationalis ∧
  M.respondeoHold id_III_q2_a5 ∧
  M.sedContraHold id_III_q2_a5 1 ∧
  M.nexusResolvit ⟨id_III_q2_a5, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a5, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a5, 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q2.a6`: Human nature is not united accidentally; union is `per se` in the Person. -/
def Body_III_q2_a6 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  ¬ M.unioAccidentaliter ∧
  ¬ M.estAccidensInhaerens M.naturaHumana.principium ∧
  M.ontologia.gradus M.naturaHumana.principium ≠ GradusEntis.accidensInhaerens ∧
  M.unioPerSeInPersona ∧
  M.modusUnionisHypostaticae = CausalitasModus.perSe ∧
  M.modusUnionisAccidentalis = CausalitasModus.perAccidens ∧
  M.respondeoHold id_III_q2_a6 ∧
  M.sedContraHold id_III_q2_a6 1 ∧
  M.nexusResolvit ⟨id_III_q2_a6, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a6, 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a6, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q2.a7`: The union is something created (real relation in the creature, relation of reason in God). -/
def Body_III_q2_a7 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.unioEstAliquidCreatum ∧
  M.relatioRealisInCreatura M.unioHypostatica ∧
  M.relatioRationisInDeo ∧
  M.respondeoHold id_III_q2_a7 ∧
  M.sedContraHold id_III_q2_a7 1 ∧
  M.nexusResolvit ⟨id_III_q2_a7, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a7, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q2.a8`: Union (relation) differs notionally from assumption (directional act). -/
def Body_III_q2_a8 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  ¬ M.idemUnioEtAssumptio ∧
  M.distinctioUnioAssumptio.differensRatione M.relatioUnionis M.actusAssumptionis ∧
  M.ratioUnionis.nomen ≠ M.ratioAssumptionis.nomen ∧
  M.assumptioDirecta M.naturaDivina.principium M.naturaHumana.principium ∧
  ¬ M.assumptioDirecta M.naturaHumana.principium M.naturaDivina.principium ∧
  M.respondeoHold id_III_q2_a8 ∧
  M.sedContraHold id_III_q2_a8 1 ∧
  M.nexusResolvit ⟨id_III_q2_a8, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a8, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a8, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q2.a9`: Greatest of created unions `secundum quid` (by term), not `simpliciter` over essential divine unity. -/
def Body_III_q2_a9 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  ¬ M.qualMaximaUnionum.simpliciter M.unioHypostatica ∧
  ¬ M.qualMaximaUnionum.secundumQuid RespectusIncarnationis.inOrdineUnitatisEssentiae M.unioHypostatica ∧
  M.qualMaximaUnionum.secundumQuid RespectusIncarnationis.inOrdineUnionisCreaturaeAdDeum M.unioHypostatica ∧
  M.respondeoHold id_III_q2_a9 ∧
  M.sedContraHold id_III_q2_a9 1 ∧
  M.nexusResolvit ⟨id_III_q2_a9, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a9, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a9, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q2.a10` [NON-BIJ: 3 OBJ, 1 SC, 2 RES; DirectResp OBJ_3]: Union took place by `gratia unionis`, not `gratia habitualis`. -/
def Body_III_q2_a10 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.unioPerGratiam M.gratiaUnionis ∧
  ¬ M.unioPerGratiam M.gratiaHabitualis ∧
  M.gratiaHabitualisConsequens ∧
  M.gratiaUnionisSuperatNaturam ∧
  M.respondeoHold id_III_q2_a10 ∧
  M.sedContraHold id_III_q2_a10 1 ∧
  M.nexusResolvit ⟨id_III_q2_a10, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a10, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a10, 3, none, ModusResolutionis.absorbedInRespondeo⟩

/-- `III.q2.a11` [NON-BIJ: 3 OBJ, 1 SC, 2 RES; DirectResp OBJ_1]: No merits preceded the union of the Incarnation. -/
def Body_III_q2_a11 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  (∀ x : M.U, ¬ M.meritaPraecesserunt x) ∧
  M.meritumRequirereSuppositum ∧
  M.respondeoHold id_III_q2_a11 ∧
  M.sedContraHold id_III_q2_a11 1 ∧
  M.nexusResolvit ⟨id_III_q2_a11, 1, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a11, 2, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a11, 3, some 2, ModusResolutionis.refutedPremise⟩

/-- `III.q2.a12`: Grace of union not natural `simpliciter`, yet natural `secundum quid` from the instant of conception. -/
def Body_III_q2_a12 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  ¬ M.qualGratiaNaturalis.simpliciter M.gratiaUnionis ∧
  ¬ M.qualGratiaNaturalis.secundumQuid RespectusIncarnationis.secundumPrincipiaNaturaeHumanae M.gratiaUnionis ∧
  M.qualGratiaNaturalis.secundumQuid RespectusIncarnationis.exPartePersonaeAbInstanti M.gratiaUnionis ∧
  M.respondeoHold id_III_q2_a12 ∧
  M.sedContraHold id_III_q2_a12 1 ∧
  M.nexusResolvit ⟨id_III_q2_a12, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a12, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q2_a12, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q3.a1`: Befitting for a Divine Person to assume human nature. -/
def Body_III_q3_a1 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.assumitPersona PersonaDivina.filius M.naturaHumana ∧
  M.virtusOperativaDivina M.naturaDivina.principium ∧
  M.principiumActusAssumptionis M.naturaDivina.principium ∧
  M.terminusAssumptionis M.personaVerbi ∧
  M.respondeoHold id_III_q3_a1 ∧
  M.sedContraHold id_III_q3_a1 1 ∧
  M.nexusResolvit ⟨id_III_q3_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a1, 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q3.a2`: Divine Nature assumes as operative principle, not as personal term. -/
def Body_III_q3_a2 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.assumitNaturaQuoadPrincipium M.naturaDivina ∧
  ¬ M.assumitNaturaQuoadTerminum M.naturaDivina ∧
  M.principiumActusAssumptionis M.trinitas.essentiaUnica ∧
  M.respondeoHold id_III_q3_a2 ∧
  M.sedContraHold id_III_q3_a2 1 ∧
  M.nexusResolvit ⟨id_III_q3_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q3.a3`: Divine Nature abstracted mentally (`abstractio intellectus`) can assume, but not by `separatio realis`. -/
def Body_III_q3_a3 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.assumitNaturaAbstracta ModusAbstractionis.abstractioIntellectus M.naturaDivina ∧
  ¬ M.assumitNaturaAbstracta ModusAbstractionis.separatioRealis M.naturaDivina ∧
  M.infinitaPotentiaDivina ∧
  M.respondeoHold id_III_q3_a3 ∧
  M.sedContraHold id_III_q3_a3 1 ∧
  M.nexusResolvit ⟨id_III_q3_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q3.a4`: One Divine Person can assume without another (common action, personal term). -/
def Body_III_q3_a4 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.unaPersonaSineAlia PersonaDivina.filius M.naturaHumana ∧
  M.actioAssumptionisCommunis ∧
  M.respondeoHold id_III_q3_a4 ∧
  M.sedContraHold id_III_q3_a4 1 ∧
  M.nexusResolvit ⟨id_III_q3_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q3.a5`: Each of the Divine Persons could have assumed human nature. -/
def Body_III_q3_a5 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  (∀ p : PersonaDivina, M.ordoModalis.possibile (M.assumitPersona p M.naturaHumana)) ∧
  M.respondeoHold id_III_q3_a5 ∧
  M.sedContraHold id_III_q3_a5 1 ∧
  M.nexusResolvit ⟨id_III_q3_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q3.a6`: Several Divine Persons can assume one numerically identical human nature without confusion. -/
def Body_III_q3_a6 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  ¬ M.confusioPersonarum ∧
  (∀ p q : PersonaDivina, p ≠ q → M.ordoModalis.possibile (M.pluresPersonaeUnamNaturam p q M.naturaHumana)) ∧
  M.respondeoHold id_III_q3_a6 ∧
  M.sedContraHold id_III_q3_a6 1 ∧
  M.nexusResolvit ⟨id_III_q3_a6, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q3.a7`: One Divine Person can assume two numerically distinct human natures. -/
def Body_III_q3_a7 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.naturaHumana ≠ M.naturaHumanaAltera ∧
  (∀ (p : PersonaDivina) (n₁ n₂ : Natura M.U), n₁ ≠ n₂ →
    M.ordoModalis.possibile (M.unaPersonaDuasNaturas p n₁ n₂)) ∧
  M.respondeoHold id_III_q3_a7 ∧
  M.sedContraHold id_III_q3_a7 1 ∧
  M.nexusResolvit ⟨id_III_q3_a7, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a7, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q3.a8`: Most fitting that the Son (Word) rather than Father or Spirit should assume human nature. -/
def Body_III_q3_a8 (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.magisConveniensPersona PersonaDivina.filius ∧
  ¬ M.magisConveniensPersona PersonaDivina.pater ∧
  ¬ M.magisConveniensPersona PersonaDivina.spiritusSanctus ∧
  M.verbumExemplarCreationis PersonaDivina.filius ∧
  M.reparatioPerSapientiam PersonaDivina.filius ∧
  M.filiatioAdoptivaConformitas PersonaDivina.filius ∧
  M.ordoModalis.conveniens (M.assumitPersona PersonaDivina.filius M.naturaHumana) ∧
  M.respondeoHold id_III_q3_a8 ∧
  M.sedContraHold id_III_q3_a8 1 ∧
  M.nexusResolvit ⟨id_III_q3_a8, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a8, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q3_a8, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- Restrictive doctrinal body conjoining all 26 article theses, non-bijective *Disputatio* soundness,
and explicit implicit premises `IP-0011`..`IP-0015`. -/
def RespondeoBody (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_III_q1_a1 M ∧ Body_III_q1_a2 M ∧ Body_III_q1_a3 M ∧
  Body_III_q1_a4 M ∧ Body_III_q1_a5 M ∧ Body_III_q1_a6 M ∧
  Body_III_q2_a1 M ∧ Body_III_q2_a2 M ∧ Body_III_q2_a3 M ∧
  Body_III_q2_a4 M ∧ Body_III_q2_a5 M ∧ Body_III_q2_a6 M ∧
  Body_III_q2_a7 M ∧ Body_III_q2_a8 M ∧ Body_III_q2_a9 M ∧
  Body_III_q2_a10 M ∧ Body_III_q2_a11 M ∧ Body_III_q2_a12 M ∧
  Body_III_q3_a1 M ∧ Body_III_q3_a2 M ∧ Body_III_q3_a3 M ∧
  Body_III_q3_a4 M ∧ Body_III_q3_a5 M ∧ Body_III_q3_a6 M ∧
  Body_III_q3_a7 M ∧ Body_III_q3_a8 M

/-! ### Projection Helpers for `RespondeoBody` -/

private theorem ipOf (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : ImplicitPremisesActive M := hB.1
private theorem dispOf (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : DisputatioSound M := hB.2.1
private theorem q1a1Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q1_a1 M := hB.2.2.1
private theorem q1a2Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q1_a2 M := hB.2.2.2.1
private theorem q1a3Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q1_a3 M := hB.2.2.2.2.1
private theorem q1a4Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q1_a4 M := hB.2.2.2.2.2.1
private theorem q1a5Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q1_a5 M := hB.2.2.2.2.2.2.1
private theorem q1a6Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q1_a6 M := hB.2.2.2.2.2.2.2.1
private theorem q2a1Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q2_a1 M := hB.2.2.2.2.2.2.2.2.1
private theorem q2a2Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q2_a2 M := hB.2.2.2.2.2.2.2.2.2.1
private theorem q2a3Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q2_a3 M := hB.2.2.2.2.2.2.2.2.2.2.1
private theorem q2a4Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q2_a4 M := hB.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q2a5Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q2_a5 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q2a6Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q2_a6 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q2a7Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q2_a7 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q2a8Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q2_a8 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q2a9Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q2_a9 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q2a10Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q2_a10 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q2a11Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q2_a11 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q2a12Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q2_a12 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q3a1Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q3_a1 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q3a2Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q3_a2 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q3a3Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q3_a3 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q3a4Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q3_a4 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q3a5Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q3_a5 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q3a6Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q3_a6 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q3a7Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q3_a7 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
private theorem q3a8Of (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) : Body_III_q3_a8 M := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2

/-! ### Adjudicated Theorems — Question 1 (`III.q1.a1` .. `III.q1.a6`) -/

/--
@provenance st_id="III.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Natura", "Persona", "Esse", "Ratio"]
@english_summary "It was fitting (conveniens) and therefore possible (via IP-0011) for God to become incarnate, because the highest good communicates itself in the highest mode by personal union; all 4 objections are resolved (OBJ_1 distinguished secundum quid, OBJ_2..4 refuted)."
-/
theorem thm_III_q1_a1 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.bonumDiffusivumSui ∧
    M.communicatioSummaCreaturae ∧
    M.ordoModalis.conveniens M.incarnatio ∧
    M.ordoModalis.possibile M.incarnatio ∧
    M.unioInPersona ∧
    (¬ M.obiectioHold id_III_q1_a1 1 ∧ ¬ M.obiectioHold id_III_q1_a1 2 ∧
     ¬ M.obiectioHold id_III_q1_a1 3 ∧ ¬ M.obiectioHold id_III_q1_a1 4) := by
  have hip := (ipOf M hB).1
  rcases q1a1Of M hB with ⟨hBonum, hComm, hConv, hUnio, _, _, hN1, hN2, hN3, hN4⟩
  have hD := dispOf M hB
  have hPoss := M.ip.bridge_IP_0011_conveniens_impl_possibile hip M.ordoModalis M.incarnatio hConv
  have hObj1 := (hD.2.1 id_III_q1_a1 1 1 hN1).2
  have hObj2 := (hD.1 id_III_q1_a1 2 2 hN2).2
  have hObj3 := (hD.1 id_III_q1_a1 3 3 hN3).2
  have hObj4 := (hD.1 id_III_q1_a1 4 4 hN4).2
  exact ⟨hBonum, hComm, hConv, hPoss, hUnio, ⟨hObj1, hObj2, hObj3, hObj4⟩⟩

/--
@provenance st_id="III.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Iustitia", "Beatitudo", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "The Incarnation was not absolutely necessary for restoring the human race, but was necessary ex suppositione (hence possible via IP-0012) as the better and more fitting way to promote good and remove evil, restoring humanity in justice."
-/
theorem thm_III_q1_a2 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.ordoModalis.necessariumAbsolute M.incarnatio ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.reparatioHumaniGeneris → M.incarnatio) ∧
    M.ordoModalis.necessariumExSuppositione (M.reparatioHumaniGeneris → M.incarnatio) ∧
    M.ordoModalis.possibile (M.reparatioHumaniGeneris → M.incarnatio) ∧
    M.promovetInBonum ∧
    M.removetMalum ∧
    M.iustitiaReparationis ∧
    ¬ M.obiectioHold id_III_q1_a2 2 := by
  have hip := (ipOf M hB).2.1
  rcases q1a2Of M hB with ⟨hNotAbs, hNotAbsImp, hSupp, _, _, hProm, hRem, hIust, _, _, _, hN2, _⟩
  have hD := dispOf M hB
  have hPoss := M.ip.bridge_IP_0012_suppositionalis_impl_possibile hip M.ordoModalis
    (M.reparatioHumaniGeneris → M.incarnatio) hSupp
  have hObj2 := (hD.2.1 id_III_q1_a2 2 2 hN2).2
  exact ⟨hNotAbs, hNotAbsImp, hSupp, hPoss, hProm, hRem, hIust, hObj2⟩

/--
@provenance st_id="III.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Ratio", "Natura", "Simpliciter"]
@english_summary "According to the divine ordination revealed in Scripture, if man had not sinned God would not have become incarnate, without implying absolute necessity or denying divine omnipotence to have done otherwise."
-/
theorem thm_III_q1_a3 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    (¬ M.incarnatioExOrdinationeScripturae StatusHypotheticusHominis.antePeccatumSiPermansisset ∧
     M.incarnatioExOrdinationeScripturae StatusHypotheticusHominis.postPeccatumLapsus) ∧
    ¬ M.ordoModalis.necessariumAbsolute
      (¬ M.incarnatioExOrdinationeScripturae StatusHypotheticusHominis.antePeccatumSiPermansisset) ∧
    M.ordoModalis.possibile
      (M.incarnatioExOrdinationeScripturae StatusHypotheticusHominis.antePeccatumSiPermansisset) ∧
    (¬ M.obiectioHold id_III_q1_a3 1 ∧ ¬ M.obiectioHold id_III_q1_a3 5) := by
  rcases q1a3Of M hB with ⟨hOrd, hImp, hNotAbs, hPoss, _, _, hN1, _, _, _, hN5⟩
  have hD := dispOf M hB
  have hCond := hImp hOrd
  have hObj1 := (hD.1 id_III_q1_a3 1 1 hN1).2
  have hObj5 := (hD.1 id_III_q1_a3 5 5 hN5).2
  exact ⟨hCond, hNotAbs, hPoss, ⟨hObj1, hObj5⟩⟩

/--
@provenance st_id="III.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Ratio", "Simpliciter", "SecundumQuid", "Gratia"]
@english_summary "God became incarnate principally to take away original sin rather than actual sin (since original sin infects human nature as a whole), while also taking away actual sins upon the Incarnation."
-/
theorem thm_III_q1_a4 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ordinatioPrincipalis GenusPeccati.originale ∧
    ¬ M.ordinatioPrincipalis GenusPeccati.actuale ∧
    (M.incarnatio → M.remissioPeccatiOriginalis ∧ M.remissioPeccatiActualis) ∧
    (M.peccatumOriginale → M.reparatioHumaniGeneris) ∧
    ¬ M.obiectioHold id_III_q1_a4 1 := by
  rcases q1a4Of M hB with ⟨hOrig, hNotAct, hBoth, hRep, _, _, hN1, _, _⟩
  have hD := dispOf M hB
  have hObj1 := (hD.1 id_III_q1_a4 1 1 hN1).2
  exact ⟨hOrig, hNotAct, hBoth, hRep, hObj1⟩

/--
@provenance st_id="III.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Motus", "Gratia", "Ratio"]
@english_summary "It was not fitting for God to become incarnate from the beginning of the human race; humanity had first to recognize its infirmity under natural and written law on its movement toward perfection in the fullness of time."
-/
theorem thm_III_q1_a5 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.ordoModalis.conveniens (M.incarnatioInAetate AetasMundi.principiumMundi) ∧
    M.ordoHumanaePraeparationis ∧
    M.cognitioInfirmitatisHumanae AetasMundi.statusLegisNaturae ∧
    M.cognitioInfirmitatisHumanae AetasMundi.statusLegisScriptae ∧
    M.motusAdPerfectionem AetasMundi.statusLegisNaturae AetasMundi.plenitudoTemporis ∧
    ¬ M.obiectioHold id_III_q1_a5 1 := by
  rcases q1a5Of M hB with ⟨hNotConv, hOrdo, hCogNat, hCogScr, hMot, _, _, hN1, _, _⟩
  have hD := dispOf M hB
  have hObj1 := (hD.1 id_III_q1_a5 1 1 hN1).2
  exact ⟨hNotConv, hOrdo, hCogNat, hCogScr, hMot, hObj1⟩

/--
@provenance st_id="III.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Motus", "Beatitudo", "CausaEfficiens"]
@english_summary "The Incarnation ought not to have been put off till the end of the world; it was fitting in the fullness of time, perfecting the universe before the bare end through Christ as efficient cause of beatitude."
-/
theorem thm_III_q1_a6 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.ordoModalis.conveniens (M.incarnatioInAetate AetasMundi.finisMundi) ∧
    M.ordoModalis.conveniens (M.incarnatioInAetate AetasMundi.plenitudoTemporis) ∧
    M.ordoModalis.possibile (M.incarnatioInAetate AetasMundi.plenitudoTemporis) ∧
    M.perfectioTemporis AetasMundi.plenitudoTemporis ∧
    M.perfectioUniversiAnteFinem ∧
    M.causaEfficiensBeatitudinis M.suppositumChristi.subiectum := by
  rcases q1a6Of M hB with ⟨hNotFin, hConvPlen, hPerfTemp, hPerfUniv, hBeat, _, _, _, _, _⟩
  have hPoss := M.ordoModalis.conv_impl_poss _ hConvPlen
  exact ⟨hNotFin, hConvPlen, hPoss, hPerfTemp, hPerfUniv, hBeat⟩

/-! ### Adjudicated Theorems — Question 2 (`III.q2.a1` .. `III.q2.a12`) -/

/--
@provenance st_id="III.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Essentia", "Substantia", "Simpliciter"]
@english_summary "The union of the Incarnate Word did not take place in the nature; divine and human natures remain distinct and unconfused, and the divine nature preserves pure-act simplicity (no passive potency or prime matter)."
-/
theorem thm_III_q2_a1 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.unioInNatura ∧
    M.duaeNaturaeInconfusae ∧
    M.naturaDivina.principium ≠ M.naturaHumana.principium ∧
    (M.ontologia.esseIdemCumEssentia M.naturaDivina.principium ∧
     ¬ M.ontologia.habetPotentiamPass M.naturaDivina.principium ∧
     ¬ M.ontologia.materiaPrima M.naturaDivina.principium) := by
  rcases q2a1Of M hB with ⟨hNotNat, hInconf, hNe, hGrad, _, _, _, _, _⟩
  have hSimp := actusPurus_excludit_compositionem M.ontologia M.naturaDivina.principium hGrad
  exact ⟨hNotNat, hInconf, hNe, hSimp⟩

/--
@provenance st_id="III.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Natura", "Esse", "Suppositum"]
@english_summary "The union of the Incarnate Word took place in the Person of the Word, whose personal esse terminates the assumed human nature; OBJ_2 and OBJ_3 are distinguished secundum quid."
-/
theorem thm_III_q2_a2 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.unioInPersona ∧
    ¬ M.unioInNatura ∧
    ¬ M.unioAccidentaliter ∧
    M.suppositumChristi.subiectum = M.personaVerbi ∧
    M.essePersonaleChristi.actus = M.personaVerbi ∧
    (¬ M.obiectioHold id_III_q2_a2 2 ∧ ¬ M.obiectioHold id_III_q2_a2 3) := by
  have h1 := q2a1Of M hB
  rcases q2a2Of M hB with ⟨hUnioP, hSuppEq, hEsseEq, _, _, _, hN2, hN3⟩
  have h6 := q2a6Of M hB
  have hD := dispOf M hB
  have hObj2 := (hD.2.1 id_III_q2_a2 2 2 hN2).2
  have hObj3 := (hD.2.1 id_III_q2_a2 3 3 hN3).2
  exact ⟨hUnioP, h1.1, h6.1, hSuppEq, hEsseEq, ⟨hObj2, hObj3⟩⟩

/--
@provenance st_id="III.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Hypostasis", "Persona", "Ratio"]
@english_summary "The union took place in the suppositum or hypostasis, really identical (idem re) with the Person of the Word while differing notionally (differens ratione)."
-/
theorem thm_III_q2_a3 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.unioInSupposito ∧
    M.unioInPersona ∧
    M.distinctioPersonaHypostasis.idemRe M.suppositumChristi.subiectum M.personaVerbi ∧
    M.distinctioPersonaHypostasis.differensRatione M.suppositumChristi.subiectum M.personaVerbi := by
  have h2 := q2a2Of M hB
  have h3 := q2a3Of M hB
  exact ⟨h3.1, h2.1, h3.2.1, h3.2.2.1⟩

/--
@provenance st_id="III.q2.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Hypostasis", "Simpliciter", "SecundumQuid", "Natura", "Essentia"]
@english_summary "NON-BIJECTIVE [3 OBJ, 1 SC, 2 RES: DirectResp OBJ_1; RES_1->OBJ_2 refuted; RES_2->OBJ_3 refuted]. After the Incarnation, the Person of Christ is simple simpliciter (pure act, via IP-0013) and not composite by divine nature, yet composite secundum quid ratione subsistendi in two natures."
-/
theorem thm_III_q2_a4 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    (M.ontologia.esseIdemCumEssentia M.personaVerbi ∧
     ¬ M.ontologia.habetPotentiamPass M.personaVerbi ∧
     ¬ M.ontologia.materiaPrima M.personaVerbi) ∧
    (¬ M.qualComposita.simpliciter M.personaVerbi ∧
     M.qualComposita.secundumQuid RespectusIncarnationis.rationeSubsistendiInDuabusNaturis M.personaVerbi) ∧
    ¬ M.qualComposita.secundumQuid RespectusIncarnationis.secundumNaturamDivinam M.personaVerbi ∧
    (M.respondeoHold id_III_q2_a4 ∧ ¬ M.obiectioHold id_III_q2_a4 1 ∧
     ¬ M.obiectioHold id_III_q2_a4 2 ∧ ¬ M.obiectioHold id_III_q2_a4 3) := by
  have hip := (ipOf M hB).2.2.1
  rcases q2a4Of M hB with ⟨hGrad, hNotSimp, hNotSecDiv, hSecTwo, _, _, hN1, hN2, hN3⟩
  have hD := dispOf M hB
  have hBridge := M.ip.bridge_IP_0013_actusPurus_et_distinguo hip M.ontologia M.personaVerbi
    M.qualComposita RespectusIncarnationis.rationeSubsistendiInDuabusNaturis hGrad hNotSimp hSecTwo
  have hAbs1 := hD.2.2 id_III_q2_a4 1 hN1
  have hObj2 := (hD.1 id_III_q2_a4 2 1 hN2).2
  have hObj3 := (hD.1 id_III_q2_a4 3 2 hN3).2
  exact ⟨hBridge.1, hBridge.2, hNotSecDiv, ⟨hAbs1.1, hAbs1.2, hObj2, hObj3⟩⟩

/--
@provenance st_id="III.q2.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Natura", "Substantia", "Esse", "SecundumQuid"]
@english_summary "In Christ there is a true union of rational soul and body, with the soul serving as substantial form completing a composite rational human nature; all 3 objections are distinguished secundum quid."
-/
theorem thm_III_q2_a5 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.unioAnimaeEtCorporis ∧
    M.formaSubstantialisCorporis M.animaChristi M.corpusChristi ∧
    M.ontologia.formaSubstantialis M.animaChristi ∧
    M.ontologia.gradus M.naturaHumana.principium = GradusEntis.substantiaCompositaRationalis ∧
    (¬ M.obiectioHold id_III_q2_a5 1 ∧ ¬ M.obiectioHold id_III_q2_a5 2 ∧ ¬ M.obiectioHold id_III_q2_a5 3) := by
  rcases q2a5Of M hB with ⟨hUnioAC, hFormC, hFormS, hGrad, _, _, hN1, hN2, hN3⟩
  have hD := dispOf M hB
  have hObj1 := (hD.2.1 id_III_q2_a5 1 1 hN1).2
  have hObj2 := (hD.2.1 id_III_q2_a5 2 2 hN2).2
  have hObj3 := (hD.2.1 id_III_q2_a5 3 3 hN3).2
  exact ⟨hUnioAC, hFormC, hFormS, hGrad, ⟨hObj1, hObj2, hObj3⟩⟩

/--
@provenance st_id="III.q2.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Accidens", "Substantia", "PerSe", "PerAccidens", "Natura", "Suppositum"]
@english_summary "Human nature was not united to the Word of God accidentally; it is not an inhering accident, and the hypostatic union is per se in the single suppositum of the Word."
-/
theorem thm_III_q2_a6 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.unioAccidentaliter ∧
    ¬ M.estAccidensInhaerens M.naturaHumana.principium ∧
    M.ontologia.gradus M.naturaHumana.principium ≠ GradusEntis.accidensInhaerens ∧
    M.unioPerSeInPersona ∧
    M.modusUnionisHypostaticae = CausalitasModus.perSe ∧
    M.modusUnionisAccidentalis = CausalitasModus.perAccidens ∧
    M.unioInSupposito := by
  have h3 := q2a3Of M hB
  rcases q2a6Of M hB with ⟨hNotAcc, hNotInh, hGradNe, hPerSe, hModHyp, hModAcc, _, _, _, _, _, _⟩
  exact ⟨hNotAcc, hNotInh, hGradNe, hPerSe, hModHyp, hModAcc, h3.1⟩

/--
@provenance st_id="III.q2.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "Ratio", "Accidens"]
@english_summary "The union of the divine and human natures is something created, being a real relation in the created human nature while in immutable God it is only a relation of reason."
-/
theorem thm_III_q2_a7 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.unioEstAliquidCreatum ∧
    M.relatioRealisInCreatura M.unioHypostatica ∧
    M.relatioRationisInDeo ∧
    ¬ M.obiectioHold id_III_q2_a7 1 := by
  rcases q2a7Of M hB with ⟨hCreat, hRelR, hRelRat, _, _, hN1, _, _⟩
  have hD := dispOf M hB
  have hObj1 := (hD.1 id_III_q2_a7 1 1 hN1).2
  exact ⟨hCreat, hRelR, hRelRat, hObj1⟩

/--
@provenance st_id="III.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Motus", "Natura", "Persona"]
@english_summary "Union (resulting relation) is not notionally identical with assumption (directional act of the Divine Nature taking human nature to the Person), certified via IP-0014."
-/
theorem thm_III_q2_a8 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.idemUnioEtAssumptio ∧
    M.distinctioUnioAssumptio.differensRatione M.relatioUnionis M.actusAssumptionis ∧
    M.ratioUnionis.nomen ≠ M.ratioAssumptionis.nomen ∧
    M.assumptioDirecta M.naturaDivina.principium M.naturaHumana.principium ∧
    ¬ M.assumptioDirecta M.naturaHumana.principium M.naturaDivina.principium := by
  have hip := (ipOf M hB).2.2.2.1
  rcases q2a8Of M hB with ⟨hNotIdem, hDiff0, hNomNe, hDir, hNotRev, _, _, _, _, _⟩
  have hDiff := M.ip.bridge_IP_0014_unio_et_assumptio_distinctae hip
    M.distinctioUnioAssumptio M.relatioUnionis M.actusAssumptionis hDiff0
  exact ⟨hNotIdem, hDiff, hNomNe, hDir, hNotRev⟩

/--
@provenance st_id="III.q2.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Essentia", "Suppositum", "Natura"]
@english_summary "The hypostatic union is not the greatest union simpliciter (compared to the essential unity of the Divine Essence), yet it is the greatest secundum quid among all unions of creature to God in a single suppositum."
-/
theorem thm_III_q2_a9 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    (¬ M.qualMaximaUnionum.simpliciter M.unioHypostatica ∧
     M.qualMaximaUnionum.secundumQuid RespectusIncarnationis.inOrdineUnionisCreaturaeAdDeum M.unioHypostatica) ∧
    ¬ M.qualMaximaUnionum.secundumQuid RespectusIncarnationis.inOrdineUnitatisEssentiae M.unioHypostatica ∧
    ¬ M.obiectioHold id_III_q2_a9 1 := by
  rcases q2a9Of M hB with ⟨hNotSimp, hNotEss, hSecCreat, _, _, hN1, _, _⟩
  have hD := dispOf M hB
  have hDist := distinguo_simpliciter_secundumQuid M.qualMaximaUnionum M.unioHypostatica
    RespectusIncarnationis.inOrdineUnionisCreaturaeAdDeum hNotSimp hSecCreat
  have hObj1 := (hD.2.1 id_III_q2_a9 1 1 hN1).2
  exact ⟨hDist, hNotEss, hObj1⟩

/--
@provenance st_id="III.q2.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Natura", "Persona", "Simpliciter", "SecundumQuid"]
@english_summary "NON-BIJECTIVE [3 OBJ, 1 SC, 2 RES: RES_1->OBJ_1 refuted; RES_2->OBJ_2 distinguished secundum quid; DirectResp OBJ_3]. The union took place by gratia unionis rather than habitual grace (which is a consequent created perfection)."
-/
theorem thm_III_q2_a10 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.unioPerGratiam M.gratiaUnionis ∧
    ¬ M.unioPerGratiam M.gratiaHabitualis ∧
    M.gratiaHabitualisConsequens ∧
    M.gratiaUnionisSuperatNaturam ∧
    (M.respondeoHold id_III_q2_a10 ∧ ¬ M.obiectioHold id_III_q2_a10 1 ∧
     ¬ M.obiectioHold id_III_q2_a10 2 ∧ ¬ M.obiectioHold id_III_q2_a10 3) := by
  rcases q2a10Of M hB with ⟨hGrU, hNotGrH, hGrHCons, hSupNat, _, _, hN1, hN2, hN3⟩
  have hD := dispOf M hB
  have hObj1 := (hD.1 id_III_q2_a10 1 1 hN1).2
  have hObj2 := (hD.2.1 id_III_q2_a10 2 2 hN2).2
  have hAbs3 := hD.2.2 id_III_q2_a10 3 hN3
  exact ⟨hGrU, hNotGrH, hGrHCons, hSupNat, ⟨hAbs3.1, hObj1, hObj2, hAbs3.2⟩⟩

/--
@provenance st_id="III.q2.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Iustitia", "Suppositum", "PerSe"]
@english_summary "NON-BIJECTIVE [3 OBJ, 1 SC, 2 RES: DirectResp OBJ_1; RES_1->OBJ_2 refuted; RES_2->OBJ_3 refuted]. No merits preceded the union of the Incarnation, because merit presupposes a subsisting subject already constituted in grace."
-/
theorem thm_III_q2_a11 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    (∀ x : M.U, ¬ M.meritaPraecesserunt x) ∧
    M.meritumRequirereSuppositum ∧
    M.unioPerGratiam M.gratiaUnionis ∧
    (M.respondeoHold id_III_q2_a11 ∧ ¬ M.obiectioHold id_III_q2_a11 1 ∧
     ¬ M.obiectioHold id_III_q2_a11 2 ∧ ¬ M.obiectioHold id_III_q2_a11 3) := by
  have h10 := q2a10Of M hB
  rcases q2a11Of M hB with ⟨hNoMer, hMerReq, _, _, hN1, hN2, hN3⟩
  have hD := dispOf M hB
  have hAbs1 := hD.2.2 id_III_q2_a11 1 hN1
  have hObj2 := (hD.1 id_III_q2_a11 2 1 hN2).2
  have hObj3 := (hD.1 id_III_q2_a11 3 2 hN3).2
  exact ⟨hNoMer, hMerReq, h10.1, ⟨hAbs1.1, hAbs1.2, hObj2, hObj3⟩⟩

/--
@provenance st_id="III.q2.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Natura", "Simpliciter", "SecundumQuid", "Persona"]
@english_summary "The grace of union was not natural to Christ simpliciter from the principles of human nature, yet natural secundum quid on the part of the Person as possessed from the very instant of conception."
-/
theorem thm_III_q2_a12 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    (¬ M.qualGratiaNaturalis.simpliciter M.gratiaUnionis ∧
     M.qualGratiaNaturalis.secundumQuid RespectusIncarnationis.exPartePersonaeAbInstanti M.gratiaUnionis) ∧
    ¬ M.qualGratiaNaturalis.secundumQuid RespectusIncarnationis.secundumPrincipiaNaturaeHumanae M.gratiaUnionis ∧
    M.gratiaUnionisSuperatNaturam := by
  have h10 := q2a10Of M hB
  rcases q2a12Of M hB with ⟨hNotSimp, hNotHum, hSecInst, _, _, _, _, _⟩
  have hDist := distinguo_simpliciter_secundumQuid M.qualGratiaNaturalis M.gratiaUnionis
    RespectusIncarnationis.exPartePersonaeAbInstanti hNotSimp hSecInst
  exact ⟨hDist, hNotHum, h10.2.2.2.1⟩

/-! ### Adjudicated Theorems — Question 3 (`III.q3.a1` .. `III.q3.a8`) -/

/--
@provenance st_id="III.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Persona", "Virtus", "Suppositum", "CausaEfficiens"]
@english_summary "It is befitting for a Divine Person to assume human nature, uniting divine operative power as principle of action with personal subsistence as term of union; OBJ_3 is distinguished secundum quid."
-/
theorem thm_III_q3_a1 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.assumitPersona PersonaDivina.filius M.naturaHumana ∧
    M.virtusOperativaDivina M.naturaDivina.principium ∧
    M.principiumActusAssumptionis M.naturaDivina.principium ∧
    M.terminusAssumptionis M.personaVerbi ∧
    ¬ M.obiectioHold id_III_q3_a1 3 := by
  rcases q3a1Of M hB with ⟨hAss, hVirt, hPrinc, hTerm, _, _, _, _, hN3⟩
  have hD := dispOf M hB
  have hObj3 := (hD.2.1 id_III_q3_a1 3 3 hN3).2
  exact ⟨hAss, hVirt, hPrinc, hTerm, hObj3⟩

/--
@provenance st_id="III.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Essentia", "Suppositum", "Virtus"]
@english_summary "To assume befits the Divine Nature as efficient operative principle of the act, not as the personal term of union (which must be a Person or suppositum)."
-/
theorem thm_III_q3_a2 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.assumitNaturaQuoadPrincipium M.naturaDivina ∧
    ¬ M.assumitNaturaQuoadTerminum M.naturaDivina ∧
    M.principiumActusAssumptionis M.trinitas.essentiaUnica ∧
    ¬ M.unioInNatura := by
  have h2a1 := q2a1Of M hB
  have h2 := q3a2Of M hB
  exact ⟨h2.1, h2.2.1, h2.2.2.1, h2a1.1⟩

/--
@provenance st_id="III.q3.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Ratio", "Essentia", "Suppositum"]
@english_summary "If personality is abstracted mentally (abstractio intellectus), the subsistent Divine Nature retains infinite power and aptitude to assume; by real separation (separatio realis), it cannot exist apart from the Divine Persons."
-/
theorem thm_III_q3_a3 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.assumitNaturaAbstracta ModusAbstractionis.abstractioIntellectus M.naturaDivina ∧
    ¬ M.assumitNaturaAbstracta ModusAbstractionis.separatioRealis M.naturaDivina ∧
    M.infinitaPotentiaDivina := by
  have h3 := q3a3Of M hB
  exact ⟨h3.1, h3.2.1, h3.2.2.1⟩

/--
@provenance st_id="III.q3.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Natura", "Virtus", "CausaEfficiens", "Essentia"]
@english_summary "One Divine Person can assume a created nature without another Person assuming it: the efficient action flows from the common divine essence while the term is one distinct Person opposed by relation of origin (via IP-0015)."
-/
theorem thm_III_q3_a4 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.unaPersonaSineAlia PersonaDivina.filius M.naturaHumana ∧
    M.actioAssumptionisCommunis ∧
    M.trinitas.essentiaPersonae PersonaDivina.pater = M.trinitas.essentiaPersonae PersonaDivina.filius ∧
    M.trinitas.relatioConstitutiva PersonaDivina.pater ≠
      M.trinitas.relatioConstitutiva PersonaDivina.filius := by
  have hip := (ipOf M hB).2.2.2.2
  have h4 := q3a4Of M hB
  have hNe : PersonaDivina.pater ≠ PersonaDivina.filius := by decide
  have hTri := M.ip.bridge_IP_0015_trinitas_essentia_et_oppositio hip M.trinitas
    PersonaDivina.pater PersonaDivina.filius hNe
  exact ⟨h4.1, h4.2.1, hTri.1, hTri.2⟩

/--
@provenance st_id="III.q3.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Essentia", "Natura", "Virtus"]
@english_summary "Each of the three Divine Persons could have assumed human nature, since every Person possesses the numerically identical divine essence and power."
-/
theorem thm_III_q3_a5 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    ∀ p : PersonaDivina,
      M.trinitas.essentiaPersonae p = M.trinitas.essentiaUnica ∧
      M.ordoModalis.possibile (M.assumitPersona p M.naturaHumana) := by
  intro p
  have h5 := q3a5Of M hB
  exact ⟨M.trinitas.idemReCumEssentia p, h5.1 p⟩

/--
@provenance st_id="III.q3.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Natura", "Suppositum", "Virtus", "SecundumQuid"]
@english_summary "Several Divine Persons can assume one numerically single human nature without confusing the constitutive relative opposition that distinguishes them (via IP-0015); OBJ_1 is distinguished secundum quid."
-/
theorem thm_III_q3_a6 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.confusioPersonarum ∧
    ¬ M.obiectioHold id_III_q3_a6 1 ∧
    ∀ p q : PersonaDivina, p ≠ q →
      M.trinitas.relatioConstitutiva p ≠ M.trinitas.relatioConstitutiva q ∧
      M.ordoModalis.possibile (M.pluresPersonaeUnamNaturam p q M.naturaHumana) := by
  have hip := (ipOf M hB).2.2.2.2
  rcases q3a6Of M hB with ⟨hNoConf, hAll, _, _, hN1, _, _⟩
  have hD := dispOf M hB
  have hObj1 := (hD.2.1 id_III_q3_a6 1 1 hN1).2
  refine ⟨hNoConf, hObj1, ?_⟩
  intro p q hpq
  have hTri := M.ip.bridge_IP_0015_trinitas_essentia_et_oppositio hip M.trinitas p q hpq
  exact ⟨hTri.2, hAll p q hpq⟩

/--
@provenance st_id="III.q3.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Natura", "Hypostasis", "Suppositum", "Virtus"]
@english_summary "One Divine Person can assume two numerically distinct human natures, since the infinite divine power and personal subsistence are not circumscribed or exhausted by a single finite created nature."
-/
theorem thm_III_q3_a7 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.infinitaPotentiaDivina ∧
    M.naturaHumana ≠ M.naturaHumanaAltera ∧
    M.ordoModalis.possibile (M.unaPersonaDuasNaturas PersonaDivina.filius M.naturaHumana M.naturaHumanaAltera) ∧
    (∀ (p : PersonaDivina) (n₁ n₂ : Natura M.U), n₁ ≠ n₂ →
      M.ordoModalis.possibile (M.unaPersonaDuasNaturas p n₁ n₂)) := by
  have h3 := q3a3Of M hB
  have h7 := q3a7Of M hB
  exact ⟨h3.2.2.1, h7.1, h7.2.1 PersonaDivina.filius M.naturaHumana M.naturaHumanaAltera h7.1, h7.2.1⟩

/--
@provenance st_id="III.q3.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Conveniens", "Ratio", "Beatitudo"]
@english_summary "It was most fitting for the Person of the Son (Word) rather than the Father or Holy Spirit to assume human nature, by exemplar-Word congruence, restoration in wisdom, and adoptive filiation."
-/
theorem thm_III_q3_a8 (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    M.magisConveniensPersona PersonaDivina.filius ∧
    ¬ M.magisConveniensPersona PersonaDivina.pater ∧
    ¬ M.magisConveniensPersona PersonaDivina.spiritusSanctus ∧
    M.verbumExemplarCreationis PersonaDivina.filius ∧
    M.reparatioPerSapientiam PersonaDivina.filius ∧
    M.filiatioAdoptivaConformitas PersonaDivina.filius ∧
    M.ordoModalis.possibile (M.assumitPersona PersonaDivina.filius M.naturaHumana) := by
  rcases q3a8Of M hB with ⟨hFil, hNotPat, hNotSp, hEx, hSap, hAdopt, hConv, _, _, _, _, _⟩
  have hPoss := M.ordoModalis.conv_impl_poss _ hConv
  exact ⟨hFil, hNotPat, hNotSp, hEx, hSap, hAdopt, hPoss⟩

/-! ### Cluster Census & Non-Bijective Disputatio Verification -/

/-- The static census of `III_Q01_Q03_DeIncarnatione` contains 26 articles, of which exactly 3 are non-bijective. -/
theorem census_counts :
    censusCluster.length = 26 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).map (fun c => c.articulus) =
      [id_III_q2_a4, id_III_q2_a10, id_III_q2_a11] := by
  decide

/-- Summary theorem certifying the three non-bijective *Disputatio* absorptions (`III.q2.a4`, `III.q2.a10`, `III.q2.a11`). -/
theorem non_bijective_disputatio_sound (M : III_Q01_Q03_DeIncarnationeState) (hB : RespondeoBody M) :
    (M.respondeoHold id_III_q2_a4 ∧ ¬ M.obiectioHold id_III_q2_a4 1) ∧
    (M.respondeoHold id_III_q2_a10 ∧ ¬ M.obiectioHold id_III_q2_a10 3) ∧
    (M.respondeoHold id_III_q2_a11 ∧ ¬ M.obiectioHold id_III_q2_a11 1) := by
  rcases q2a4Of M hB with ⟨_, _, _, _, _, _, hN4, _, _⟩
  rcases q2a10Of M hB with ⟨_, _, _, _, _, _, _, _, hN10⟩
  rcases q2a11Of M hB with ⟨_, _, _, _, hN11, _, _⟩
  have hD := dispOf M hB
  exact ⟨
    hD.2.2 id_III_q2_a4 1 hN4,
    hD.2.2 id_III_q2_a10 3 hN10,
    hD.2.2 id_III_q2_a11 1 hN11
  ⟩

end FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione
