import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.ImplicitPremises.I_Q37_Q41_DeDeoTrino

/-!
@provenance st_id="I.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "Essentia", "Suppositum", "Hypostasis", "Natura", "Ratio", "RelatioRealis", "RelatioSubsistens", "RelatioOppositionis", "Paternitas", "Filiatio", "Spiratio", "Simpliciter", "SecundumQuid", "Conveniens", "IdemRe", "DifferensRatione", "ActusPurus"]
@english_summary "Adjudicated formalization of Summa Theologiae Prima Pars, Questions 37-41 (22 articles, De Deo Trino): Love as proper name and notional ablative of the Holy Spirit (q. 37), Gift as personal and proper name (q. 38), Divine Persons in relation to the Essence, predication, supposition, and Patristic appropriations (q. 39), Persons in relation to subsistent constitutive relations and intellectual abstraction (q. 40), and Persons in relation to notional acts, natural necessity, consubstantial origin, essence-grounded generative power, and immaterial uniqueness (q. 41). Imports FormalSumma.Kernel.* and explicit ImplicitPremisesI_Q37_Q41_DeDeoTrino (IP-0371..IP-0411)."
-/

namespace FormalSumma.Adjudicated.I_Q37_Q41_DeDeoTrino

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q37_Q41_DeDeoTrino

/-! ## Auxiliary Structural & Many-to-Many Disputatio Types -/

/-- Canonical identifiers for all 22 articles in cluster `I_Q37_Q41_DeDeoTrino`. -/
inductive ArticulusCluster where
  | I_q37_a1 | I_q37_a2
  | I_q38_a1 | I_q38_a2
  | I_q39_a1 | I_q39_a2 | I_q39_a3 | I_q39_a4 | I_q39_a5 | I_q39_a6 | I_q39_a7 | I_q39_a8
  | I_q40_a1 | I_q40_a2 | I_q40_a3 | I_q40_a4
  | I_q41_a1 | I_q41_a2 | I_q41_a3 | I_q41_a4 | I_q41_a5 | I_q41_a6
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q37_a1 => ⟨"I.q37.a1"⟩
  | .I_q37_a2 => ⟨"I.q37.a2"⟩
  | .I_q38_a1 => ⟨"I.q38.a1"⟩
  | .I_q38_a2 => ⟨"I.q38.a2"⟩
  | .I_q39_a1 => ⟨"I.q39.a1"⟩
  | .I_q39_a2 => ⟨"I.q39.a2"⟩
  | .I_q39_a3 => ⟨"I.q39.a3"⟩
  | .I_q39_a4 => ⟨"I.q39.a4"⟩
  | .I_q39_a5 => ⟨"I.q39.a5"⟩
  | .I_q39_a6 => ⟨"I.q39.a6"⟩
  | .I_q39_a7 => ⟨"I.q39.a7"⟩
  | .I_q39_a8 => ⟨"I.q39.a8"⟩
  | .I_q40_a1 => ⟨"I.q40.a1"⟩
  | .I_q40_a2 => ⟨"I.q40.a2"⟩
  | .I_q40_a3 => ⟨"I.q40.a3"⟩
  | .I_q40_a4 => ⟨"I.q40.a4"⟩
  | .I_q41_a1 => ⟨"I.q41.a1"⟩
  | .I_q41_a2 => ⟨"I.q41.a2"⟩
  | .I_q41_a3 => ⟨"I.q41.a3"⟩
  | .I_q41_a4 => ⟨"I.q41.a4"⟩
  | .I_q41_a5 => ⟨"I.q41.a5"⟩
  | .I_q41_a6 => ⟨"I.q41.a6"⟩

/-- Objection tags up to the maximum objection count in this cluster (6 in `I.q39.a2` and `I.q39.a5`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad sextum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5 | res6
  deriving DecidableEq, Repr

/-- Sed contra tags (at most 1 `Sed contra` in this cluster; 0 in `I.q39.a8`). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- Unified disputatio target node accommodating objections and `Sed contra` entries. -/
inductive DisputatioTarget where
  | obj (tag : ObjectionTag)
  | sc  (tag : SedContraTag)
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster disputatio map (including `concededSecundumQuid` in `I.q41.a6` and `directRespondeo` in `I.q39.a8`). -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Three senses in which something belongs to a giver (`ST I, q. 38, a. 1, ad 1`). -/
inductive ModusPossessionisDoni where
  | perIdentitatem
  | utPossessioCreatura
  | perOriginenTantum
  deriving DecidableEq, Repr

/-- Two modes of intellectual abstraction (`ST I, q. 40, a. 3`). -/
inductive ModusAbstractionis where
  | universaleAParticulari
  | formaAMateria
  deriving DecidableEq, Repr

/-- Four Patristic appropriation schemes analyzed in `ST I, q. 39, a. 8`. -/
inductive SchemaAppropriationis where
  | hilariiEsse        -- aeternitas, species, usus
  | augustiniUnitas    -- unitas, aequalitas, concordia
  | augustiniCausalitas -- potentia, sapientia, bonitas
  | praepositiones     -- ex quo, per quem, in quo
  deriving DecidableEq, Repr

/-- Gerundival readings of `potentia generandi` in `ST I, q. 41, a. 6, ad 1`. -/
inductive SensusPotentiaeGenerandi where
  | verbumActivum
  | verbumPassivum
  | verbumImpersonale
  deriving DecidableEq, Repr

/-- Pure data record describing the many-to-many disputatio structure of one article. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  directRespObjs : List ObjectionTag
  replyMappings  : List (ReplyTag × DisputatioTarget × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded disputatio signature for each of the 22 articles in `I_Q37_Q41_DeDeoTrino`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q37_a1 => ⟨.I_q37_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q37_a2 => ⟨.I_q37_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q38_a1 => ⟨.I_q38_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q38_a2 => ⟨.I_q38_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q39_a1 => ⟨.I_q39_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q39_a2 => ⟨.I_q39_a2, 6, 1, 6, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise),
       (.res6, .obj .obj6, .refutedPremise)]⟩
  | .I_q39_a3 => ⟨.I_q39_a3, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q39_a4 => ⟨.I_q39_a4, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .distinguishedSecundumQuid)]⟩
  | .I_q39_a5 => ⟨.I_q39_a5, 6, 1, 6, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise),
       (.res6, .obj .obj6, .refutedPremise)]⟩
  | .I_q39_a6 => ⟨.I_q39_a6, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .distinguishedSecundumQuid)]⟩
  | .I_q39_a7 => ⟨.I_q39_a7, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q39_a8 => ⟨.I_q39_a8, 5, 0, 1, false, [.obj2, .obj3, .obj4, .obj5],
      [(.res1, .obj .obj1, .refutedPremise)]⟩
  | .I_q40_a1 => ⟨.I_q40_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q40_a2 => ⟨.I_q40_a2, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q40_a3 => ⟨.I_q40_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q40_a4 => ⟨.I_q40_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q41_a1 => ⟨.I_q41_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q41_a2 => ⟨.I_q41_a2, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .distinguishedSecundumQuid)]⟩
  | .I_q41_a3 => ⟨.I_q41_a3, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q41_a4 => ⟨.I_q41_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q41_a5 => ⟨.I_q41_a5, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q41_a6 => ⟨.I_q41_a6, 3, 1, 3, false, [],
      [(.res1, .obj .obj1, .concededSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩

/-- Helper encoding whether an objection index exists in a cluster article. -/
def objTagIndex : ObjectionTag → Nat
  | .obj1 => 1 | .obj2 => 2 | .obj3 => 3 | .obj4 => 4 | .obj5 => 5 | .obj6 => 6

/-- Helper encoding whether a reply index exists in a cluster article. -/
def replyTagIndex : ReplyTag → Nat
  | .res1 => 1 | .res2 => 2 | .res3 => 3 | .res4 => 4 | .res5 => 5 | .res6 => 6

/-- Typed subject propositions for divine loving predication (`ST I, q. 37, a. 2`). -/
inductive SubiectumDilectionisDivinae where
  | paterEtFiliusDiliguntSeSpirituSancto
  | dilectioEssentialisCommunis
  deriving DecidableEq, Repr

/-- Typed qualification respects for divine loving predication (`ST I, q. 37, a. 2`). -/
inductive RespectusDilectionisDivinae where
  | notionaliterUtEffectuFormaliVelArbore
  | essentialiterSecundumVoluntatem
  deriving DecidableEq, Repr

/-! ## Canonical Carrier State (`I_Q37_Q41_DeDeoTrinoState`) -/

/--
@provenance st_id="I.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "RelatioRealis", "Simpliciter", "SecundumQuid", "ActusPurus"]
@english_summary "Open canonical state record for ST I, qq. 37-41 (22 articles). Substantive Thomistic assertions are exposed as open fields and constrained by RespondeoBody so a separate Verifier can instantiate Ω₀ cleanly and flip individual fields for counterfactual OBJ-*/MUT-* mutants."
-/
structure I_Q37_Q41_DeDeoTrinoState where
  -- Explicit isolated bridge assumptions (IP-0371..IP-0411)
  ip                                                       : ImplicitPremisesI_Q37_Q41_DeDeoTrino
  -- Core Kernel backbones
  EssentiaDivina                                           : Type
  sysTrin                                                  : SystemaTrinitarium EssentiaDivina
  ordoModalis                                              : OrdoModalis
  Entitas                                                  : Type
  ontologia                                                : OntologiaPrima Entitas
  deusEntitas                                              : Entitas
  distinctioRatio                                          : DistinctioReEtRatione Ratio
  praedicatioDiligere                                      : QualifiedPred SubiectumDilectionisDivinae RespectusDilectionisDivinae
  -- Many-to-many Disputatio interface
  hasObjection                                             : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                                             : ArticulusCluster → SedContraTag → Prop
  hasReply                                                 : ArticulusCluster → ReplyTag → Prop
  replyResolvesTarget                                      : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  directRespondeoResolves                                  : ArticulusCluster → ObjectionTag → Prop
  -- Question 37: De nomine Amor (aa. 1-2)
  amorInDivinisEssentialiterEtPersonaliter                 : Prop
  amorPersonaliterPropriumSpiritusSancti                   : Prop
  processioVoluntatisInnominataPropterInopiamVocabulorum   : Prop
  amareEssentialiterNonImportatHabitudinemPrincipii        : Prop
  amareNotionaliterEstSpirareAmorem                        : Prop
  spiritusSanctusNexusPatrisEtFilii                        : Prop
  spiritusSanctusDiligitEssentialiterNonNotionaliter       : Prop
  ablativusSignificatEffectumFormalemInNotionali           : Prop
  paterEtFiliusDiliguntSeEssentialiterNonSpirituSancto     : Prop
  paterEtFiliusDiliguntSeNotionaliterSpirituSancto         : Prop
  paterNonEstSapiensFilio                                  : Prop
  paterNonSpiratSpirituSanctoNecGeneratFilio               : Prop
  -- Question 38: De nomine Donum (aa. 1-2)
  donumImportatAptitudinemUtPossitDari                     : Prop
  donumInDivinisEstNomenPersonale                          : Prop
  donumDistinguiturADantePerOriginen                       : Prop
  modusPossessionisDistinguitur                            : ModusPossessionisDoni → Prop
  solaCreaturaRationalisPotestFruiPersonaDivina            : Prop
  donumNonImportatSubiectionemInDivinis                    : Prop
  donumEstDatioIrreddibilisGratuita                        : Prop
  amorHabetRationemPrimiDoni                               : Prop
  donumEstNomenPropriumSpiritusSancti                      : Prop
  filiusDaturExAmorePatrisNonUtPrimumDonum                 : Prop
  donumAnteDationemEstDantisPosteaAccipientis              : Prop
  -- Question 39: De personis in comparatione ad essentiam (aa. 1-8)
  essentiaEtPersonaIdemReInDivinis                         : Prop
  essentiaEtPersonaDifferuntRatione                        : Prop
  relationesInDivinisSuntSubsistentesNonAssistentes        : Prop
  personaeDistinguunturRePerOppositionemEssentiaUna        : Prop
  tresPersonaeSuntUniusEssentiae                           : Prop
  essentiaSignificaturUtFormaPersonarum                    : Prop
  uniusEssentiaeMeliusQuamUniusNaturae                     : Prop
  tresPersonaeNonExEademEssentia                           : Prop
  essentialiaSubstantivaInSingulari                        : Prop
  essentialiaAdiectivaInPlurali                            : Prop
  tresPersonaeNonTresDii                                   : Prop
  hocNomenResTranscendensDistinguendum                     : Prop
  nomenDeusExModoSignificandiSupponitProPersona            : Prop
  nomenDeusPerSeSupponitProNaturaCommuni                   : Prop
  paterNonGenuitSeDeumNecAliumDeum                         : Prop
  nominaEssentialiaAbstractaNonSupponuntProPersona         : Prop
  nonDicendumEssentiaGenuitEssentiam                       : Prop
  substantivaPersonaliaDeEssentiaPraedicantur              : Prop
  naturaDivinaInFilioNonGeneratur                          : Prop
  personaePraedicanturDeEssentiaEtDeo                      : Prop
  praedicatioPersonaeDeDeoPerIdentitatemNonAccidens        : Prop
  deusEstTrinitasVeraProEssentia                           : Prop
  appropriatioAdManifestationemFideiConveniens             : Prop
  appropriatioPerSimilitudinemEtDissimilitudinem           : Prop
  appropriataNonSuntPropriaPersonis                        : Prop
  schemaAppropriationisConveniens                          : SchemaAppropriationis → Prop
  appropriatioHilariiAeternitasSpeciesUsus                 : Prop
  appropriatioAugustiniUnitasAequalitasConcordia           : Prop
  appropriatioPotentiaSapientiaBonitas                     : Prop
  appropriatioExPerInSineCausaFinaliPatri                  : Prop
  veritasLiberVitaeQuiEstAppropriataNonPropria             : Prop
  -- Question 40: De personis in comparatione ad relationes (aa. 1-4)
  relatioEtPersonaIdemReDifferuntRatione                   : Prop
  proprietatesInPersonisUtFormaInSupposito                 : Prop
  duplexIdentitasPropterSimplicitatem                      : Prop
  participiaNotionaliaNonDeProprietatibus                  : Prop
  personaeDistinguunturEtConstituunturRelationibus         : Prop
  origoNonConstituitHypostasim                             : Prop
  relatioMinimaDistinctionum                               : Prop
  relatioSubsistensFertDistinctionemNonPraesupponit        : Prop
  abstractioIntellectusDistinguenda                        : ModusAbstractionis → Prop
  abstractisProprietatibusPersonalibusNonRemanentHypostases : Prop
  abstractisProprietatibusNonPersonalibusRemanentHypostases : Prop
  omnisHypostasisNaturaeRationalisEstPersona               : Prop
  origoPassivaPraeceditProprietatemPersonalem              : Prop
  origoActivaPraeceditRelationemNonPersonalem              : Prop
  actusNotionalisPraesupponitProprietatemConstitutivam     : Prop
  relatioUtRelatioPraesupponitActumNotionalem              : Prop
  -- Question 41: De personis in comparatione ad actus notionales (aa. 1-6)
  actusNotionalesAttribuunturPersonis                      : Prop
  actusNotionalesSineMotuEtPassione                        : Prop
  actusNotionalesIdemReCumRelationibus                     : Prop
  actusNotionalesPerModumNaturaeNonVoluntatisPrincipii     : Prop
  actusNotionalesCumConcomitantiaVoluntatis                : Prop
  spiritusSanctusProceditNaturaliterPerModumVoluntatis     : Prop
  generatioDivinaNecessariaPerSeNonPerAliud                : Prop
  filiusNonDeNihiloSedDeSubstantiaPatris                   : Prop
  praepositioDeDenotatConsubstantialitatemSineDivisione    : Prop
  sapientiaCreataNonAequivaleatFilioGenito                 : Prop
  estInDivinisPotentiaRespectuActuumNotionalium            : Prop
  potentiaNotionalisNonAdFactumSedAdProcedentem            : Prop
  possibileInDivinisSubNecessarioSinePotentiaPassiva       : Prop
  intelligereEtVelleSinePrincipioNonPropriePotentia        : Prop
  potentiaGenerandiSignificatEssentiamInRecto              : Prop
  potentiaGenerandiSignificatRelationemInObliquo           : Prop
  paternitasConstituitPatremNonEstQuoGenerat               : Prop
  naturaQuoGeneransGeneratIdemNumero                       : Prop
  unusTantumPaterUnusFiliusUnusSpiritusSanctus             : Prop
  absqueMateriaNonMultiplicanturFormaeUniusSpeciei         : Prop
  deusIntelligitEtVultUnoActuSimplici                      : Prop
  naturaDeterminaturAdUnum                                 : Prop
  totaFiliatioInUnoFilioPerfecta                           : Prop
  filiusHabetPotentiamGenerandiSecundumSensus              : SensusPotentiaeGenerandi → Prop

/-! ## Modular Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-0371`..`IP-0411`) are engaged in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  M.ip.ip_0371_notional_love_and_ablative_disambiguation ∧
  M.ip.ip_0381_gratuitous_gift_and_rational_possession ∧
  M.ip.ip_0391_suppositum_essence_identity_and_modus_significandi ∧
  M.ip.ip_0401_constitutive_relation_and_twofold_abstraction ∧
  M.ip.ip_0411_natural_notional_power_and_immaterial_uniqueness

/-- Non-bijective *Disputatio* structure of `I.q39.a8` and `I.q41.a6`. -/
def DisputatioNonBijective (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  -- I.q39.a8 [NON-BIJ]: 5 OBJ, 0 SC, 1 RES (res1->obj1), DirectResp resolves obj2..obj5
  (M.hasObjection .I_q39_a8 .obj1 ∧
   M.hasObjection .I_q39_a8 .obj2 ∧
   M.hasObjection .I_q39_a8 .obj3 ∧
   M.hasObjection .I_q39_a8 .obj4 ∧
   M.hasObjection .I_q39_a8 .obj5 ∧
   ¬ M.hasObjection .I_q39_a8 .obj6 ∧
   (∀ s, ¬ M.hasSedContra .I_q39_a8 s) ∧
   M.hasReply .I_q39_a8 .res1 ∧
   (∀ r, r ≠ .res1 → ¬ M.hasReply .I_q39_a8 r) ∧
   M.replyResolvesTarget .I_q39_a8 .res1 (.obj .obj1) .refutedPremise ∧
   ¬ M.directRespondeoResolves .I_q39_a8 .obj1 ∧
   M.directRespondeoResolves .I_q39_a8 .obj2 ∧
   M.directRespondeoResolves .I_q39_a8 .obj3 ∧
   M.directRespondeoResolves .I_q39_a8 .obj4 ∧
   M.directRespondeoResolves .I_q39_a8 .obj5) ∧
  -- I.q41.a6 [NON-BIJ]: 3 OBJ, 1 SC, 3 RES (res1->obj1:concededSecundumQuid, res2->obj2, res3->obj3)
  (M.hasObjection .I_q41_a6 .obj1 ∧
   M.hasObjection .I_q41_a6 .obj2 ∧
   M.hasObjection .I_q41_a6 .obj3 ∧
   M.hasSedContra .I_q41_a6 .sc1 ∧
   M.hasReply .I_q41_a6 .res1 ∧
   M.hasReply .I_q41_a6 .res2 ∧
   M.hasReply .I_q41_a6 .res3 ∧
   M.replyResolvesTarget .I_q41_a6 .res1 (.obj .obj1) .concededSecundumQuid ∧
   M.replyResolvesTarget .I_q41_a6 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a6 .res3 (.obj .obj3) .refutedPremise ∧
   (∀ o, ¬ M.directRespondeoResolves .I_q41_a6 o))

/-- Bijective *Disputatio* resolutions for Question 37 (`I.q37.a1`–`a2`). -/
def DisputatioQ37 (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  (M.replyResolvesTarget .I_q37_a1 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q37_a1 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q37_a1 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q37_a1 .res4 (.obj .obj4) .refutedPremise) ∧
  (M.replyResolvesTarget .I_q37_a2 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q37_a2 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q37_a2 .res3 (.obj .obj3) .refutedPremise)

/-- Bijective *Disputatio* resolutions for Question 38 (`I.q38.a1`–`a2`). -/
def DisputatioQ38 (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  (M.replyResolvesTarget .I_q38_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q38_a1 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q38_a1 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q38_a1 .res4 (.obj .obj4) .refutedPremise) ∧
  (M.replyResolvesTarget .I_q38_a2 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q38_a2 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q38_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid)

/-- Bijective *Disputatio* resolutions for Question 39 (`I.q39.a1`–`a7`). -/
def DisputatioQ39Bij (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  (M.replyResolvesTarget .I_q39_a1 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a1 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a1 .res3 (.obj .obj3) .refutedPremise) ∧
  (M.replyResolvesTarget .I_q39_a2 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a2 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a2 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a2 .res4 (.obj .obj4) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a2 .res5 (.obj .obj5) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a2 .res6 (.obj .obj6) .refutedPremise) ∧
  (M.replyResolvesTarget .I_q39_a3 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a3 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a3 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a3 .res4 (.obj .obj4) .refutedPremise) ∧
  (M.replyResolvesTarget .I_q39_a4 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a4 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a4 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q39_a4 .res4 (.obj .obj4) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a4 .res5 (.obj .obj5) .distinguishedSecundumQuid) ∧
  (M.replyResolvesTarget .I_q39_a5 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a5 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q39_a5 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a5 .res4 (.obj .obj4) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a5 .res5 (.obj .obj5) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a5 .res6 (.obj .obj6) .refutedPremise) ∧
  (M.replyResolvesTarget .I_q39_a6 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q39_a6 .res2 (.obj .obj2) .distinguishedSecundumQuid) ∧
  (M.replyResolvesTarget .I_q39_a7 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q39_a7 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q39_a7 .res3 (.obj .obj3) .refutedPremise)

/-- Bijective *Disputatio* resolutions for Question 40 (`I.q40.a1`–`a4`). -/
def DisputatioQ40 (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  (M.replyResolvesTarget .I_q40_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q40_a1 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q40_a1 .res3 (.obj .obj3) .refutedPremise) ∧
  (M.replyResolvesTarget .I_q40_a2 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q40_a2 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q40_a2 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q40_a2 .res4 (.obj .obj4) .refutedPremise) ∧
  (M.replyResolvesTarget .I_q40_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q40_a3 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q40_a3 .res3 (.obj .obj3) .refutedPremise) ∧
  (M.replyResolvesTarget .I_q40_a4 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q40_a4 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q40_a4 .res3 (.obj .obj3) .refutedPremise)

/-- Bijective *Disputatio* resolutions for Question 41 (`I.q41.a1`–`a5`). -/
def DisputatioQ41Bij (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  (M.replyResolvesTarget .I_q41_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q41_a1 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a1 .res3 (.obj .obj3) .refutedPremise) ∧
  (M.replyResolvesTarget .I_q41_a2 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a2 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a2 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a2 .res4 (.obj .obj4) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a2 .res5 (.obj .obj5) .distinguishedSecundumQuid) ∧
  (M.replyResolvesTarget .I_q41_a3 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a3 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a3 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a3 .res4 (.obj .obj4) .refutedPremise) ∧
  (M.replyResolvesTarget .I_q41_a4 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a4 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a4 .res3 (.obj .obj3) .distinguishedSecundumQuid) ∧
  (M.replyResolvesTarget .I_q41_a5 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a5 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q41_a5 .res3 (.obj .obj3) .refutedPremise)

/-- Full many-to-many *Disputatio* well-formedness across all 22 articles. -/
def DisputatioWellFormed (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolvesTarget a r (.obj o) m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a r t m, M.replyResolvesTarget a r t m → (r, t, m) ∈ (disputatioOf a).replyMappings) ∧
  DisputatioNonBijective M ∧
  DisputatioQ37 M ∧
  DisputatioQ38 M ∧
  DisputatioQ39Bij M ∧
  DisputatioQ40 M ∧
  DisputatioQ41Bij M

/-! ### Per-Question Core Doctrinal Predicates (`CoreQ37` .. `CoreQ41`) -/

/-- Core Thomistic doctrine for Question 37: *De nomine Spiritus Sancti quod est Amor* (`I.q37.a1`–`I.q37.a2`). -/
def CoreQ37_Amor (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  -- a.1: Love taken personally is the proper name of the Holy Spirit
  (M.amorInDivinisEssentialiterEtPersonaliter ∧
   M.amorPersonaliterPropriumSpiritusSancti ∧
   M.processioVoluntatisInnominataPropterInopiamVocabulorum ∧
   M.amareEssentialiterNonImportatHabitudinemPrincipii ∧
   M.amareNotionaliterEstSpirareAmorem ∧
   M.spiritusSanctusNexusPatrisEtFilii ∧
   M.spiritusSanctusDiligitEssentialiterNonNotionaliter ∧
   M.sysTrin.relatioConstitutiva .spiritusSanctus = .spiratioPassiva) ∧
  -- a.2: Father and Son love each other by the Holy Spirit (notional effect, not essential cause)
  (M.ablativusSignificatEffectumFormalemInNotionali ∧
   M.paterEtFiliusDiliguntSeEssentialiterNonSpirituSancto ∧
   M.paterEtFiliusDiliguntSeNotionaliterSpirituSancto ∧
   M.paterNonEstSapiensFilio ∧
   M.paterNonSpiratSpirituSanctoNecGeneratFilio ∧
   ¬ M.praedicatioDiligere.simpliciter .paterEtFiliusDiliguntSeSpirituSancto ∧
   M.praedicatioDiligere.secundumQuid .notionaliterUtEffectuFormaliVelArbore
     .paterEtFiliusDiliguntSeSpirituSancto)

/-- Core Thomistic doctrine for Question 38: *De nomine Spiritus Sancti quod est Donum* (`I.q38.a1`–`I.q38.a2`). -/
def CoreQ38_Donum (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  -- a.1: Gift as a personal name in God
  (M.donumImportatAptitudinemUtPossitDari ∧
   M.donumInDivinisEstNomenPersonale ∧
   M.donumDistinguiturADantePerOriginen ∧
   (∀ k : ModusPossessionisDoni, M.modusPossessionisDistinguitur k) ∧
   M.solaCreaturaRationalisPotestFruiPersonaDivina ∧
   M.donumNonImportatSubiectionemInDivinis) ∧
  -- a.2: Gift as the proper name of the Holy Spirit
  (M.donumEstDatioIrreddibilisGratuita ∧
   M.amorHabetRationemPrimiDoni ∧
   M.donumEstNomenPropriumSpiritusSancti ∧
   M.filiusDaturExAmorePatrisNonUtPrimumDonum ∧
   M.donumAnteDationemEstDantisPosteaAccipientis)

/-- Core Thomistic doctrine for Question 39: *De personis in comparatione ad essentiam* (`I.q39.a1`–`I.q39.a8`). -/
def CoreQ39_EssentiaEtPersonae (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  -- a.1: Essence and person are really identical, differing in concept
  (M.essentiaEtPersonaIdemReInDivinis ∧
   M.essentiaEtPersonaDifferuntRatione ∧
   M.relationesInDivinisSuntSubsistentesNonAssistentes ∧
   M.personaeDistinguunturRePerOppositionemEssentiaUna ∧
   M.distinctioRatio.idemRe ⟨"EssentiaDivina"⟩ ⟨"PersonaDivina"⟩ ∧
   M.distinctioRatio.differensRatione ⟨"EssentiaDivina"⟩ ⟨"PersonaDivina"⟩) ∧
  -- a.2: Three persons of one essence
  (M.tresPersonaeSuntUniusEssentiae ∧
   M.essentiaSignificaturUtFormaPersonarum ∧
   M.uniusEssentiaeMeliusQuamUniusNaturae ∧
   M.tresPersonaeNonExEademEssentia) ∧
  -- a.3: Singular substantive vs. plural adjectival essential predication
  (M.essentialiaSubstantivaInSingulari ∧
   M.essentialiaAdiectivaInPlurali ∧
   M.tresPersonaeNonTresDii ∧
   M.hocNomenResTranscendensDistinguendum) ∧
  -- a.4: Concrete essential names standing for person
  (M.nomenDeusExModoSignificandiSupponitProPersona ∧
   M.nomenDeusPerSeSupponitProNaturaCommuni ∧
   M.paterNonGenuitSeDeumNecAliumDeum) ∧
  -- a.5: Abstract essential names cannot stand for person
  (M.nominaEssentialiaAbstractaNonSupponuntProPersona ∧
   M.nonDicendumEssentiaGenuitEssentiam ∧
   M.substantivaPersonaliaDeEssentiaPraedicantur ∧
   M.naturaDivinaInFilioNonGeneratur) ∧
  -- a.6: Persons predicated of concrete essential terms
  (M.personaePraedicanturDeEssentiaEtDeo ∧
   M.praedicatioPersonaeDeDeoPerIdentitatemNonAccidens ∧
   M.deusEstTrinitasVeraProEssentia) ∧
  -- a.7: Fittingness of appropriating essential attributes
  (M.appropriatioAdManifestationemFideiConveniens ∧
   M.appropriatioPerSimilitudinemEtDissimilitudinem ∧
   M.appropriataNonSuntPropriaPersonis ∧
   M.ordoModalis.conveniens M.appropriatioAdManifestationemFideiConveniens ∧
   ¬ M.ordoModalis.necessariumAbsolute M.appropriatioAdManifestationemFideiConveniens) ∧
  -- a.8: Fittingness of Patristic appropriations
  ((∀ s : SchemaAppropriationis, M.schemaAppropriationisConveniens s) ∧
   M.appropriatioHilariiAeternitasSpeciesUsus ∧
   M.appropriatioAugustiniUnitasAequalitasConcordia ∧
   M.appropriatioPotentiaSapientiaBonitas ∧
   M.appropriatioExPerInSineCausaFinaliPatri ∧
   M.veritasLiberVitaeQuiEstAppropriataNonPropria)

/-- Core Thomistic doctrine for Question 40: *De personis in comparatione ad relationes* (`I.q40.a1`–`I.q40.a4`). -/
def CoreQ40_RelationesEtPersonae (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  -- a.1: Relation is the same as person
  (M.relatioEtPersonaIdemReDifferuntRatione ∧
   M.proprietatesInPersonisUtFormaInSupposito ∧
   M.duplexIdentitasPropterSimplicitatem ∧
   M.participiaNotionaliaNonDeProprietatibus) ∧
  -- a.2: Persons are distinguished and constituted by relations
  (M.personaeDistinguunturEtConstituunturRelationibus ∧
   M.origoNonConstituitHypostasim ∧
   M.relatioMinimaDistinctionum ∧
   M.relatioSubsistensFertDistinctionemNonPraesupponit) ∧
  -- a.3: Mental abstraction of personal relations dissolves distinct hypostases
  ((∀ m : ModusAbstractionis, M.abstractioIntellectusDistinguenda m) ∧
   M.abstractisProprietatibusPersonalibusNonRemanentHypostases ∧
   M.abstractisProprietatibusNonPersonalibusRemanentHypostases ∧
   M.omnisHypostasisNaturaeRationalisEstPersona) ∧
  -- a.4: Order of intelligence between notional acts and constitutive relations
  (M.origoPassivaPraeceditProprietatemPersonalem ∧
   M.origoActivaPraeceditRelationemNonPersonalem ∧
   M.actusNotionalisPraesupponitProprietatemConstitutivam ∧
   M.relatioUtRelatioPraesupponitActumNotionalem)

/-- Core Thomistic doctrine for Question 41: *De personis in comparatione ad actus notionales* (`I.q41.a1`–`I.q41.a6`). -/
def CoreQ41_ActusNotionales (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  -- a.1: Notional acts attributed to persons
  (M.actusNotionalesAttribuunturPersonis ∧
   M.actusNotionalesSineMotuEtPassione ∧
   M.actusNotionalesIdemReCumRelationibus) ∧
  -- a.2: Notional acts are natural (with concomitant will)
  (M.actusNotionalesPerModumNaturaeNonVoluntatisPrincipii ∧
   M.actusNotionalesCumConcomitantiaVoluntatis ∧
   M.spiritusSanctusProceditNaturaliterPerModumVoluntatis ∧
   M.generatioDivinaNecessariaPerSeNonPerAliud) ∧
  -- a.3: Son begotten from the Father's substance, not from nothing
  (M.filiusNonDeNihiloSedDeSubstantiaPatris ∧
   M.praepositioDeDenotatConsubstantialitatemSineDivisione ∧
   M.sapientiaCreataNonAequivaleatFilioGenito) ∧
  -- a.4: Power in respect of notional acts
  (M.estInDivinisPotentiaRespectuActuumNotionalium ∧
   M.potentiaNotionalisNonAdFactumSedAdProcedentem ∧
   M.possibileInDivinisSubNecessarioSinePotentiaPassiva ∧
   M.intelligereEtVelleSinePrincipioNonPropriePotentia) ∧
  -- a.5: Power of begetting signifies essence directly, relation indirectly
  (M.potentiaGenerandiSignificatEssentiamInRecto ∧
   M.potentiaGenerandiSignificatRelationemInObliquo ∧
   M.paternitasConstituitPatremNonEstQuoGenerat ∧
   M.naturaQuoGeneransGeneratIdemNumero) ∧
  -- a.6: Each notional act terminates in strictly one Person
  (M.ontologia.gradus M.deusEntitas = .actusPurusDeus ∧
   M.unusTantumPaterUnusFiliusUnusSpiritusSanctus ∧
   M.absqueMateriaNonMultiplicanturFormaeUniusSpeciei ∧
   M.deusIntelligitEtVultUnoActuSimplici ∧
   M.naturaDeterminaturAdUnum ∧
   M.totaFiliatioInUnoFilioPerfecta ∧
   ¬ M.filiusHabetPotentiamGenerandiSecundumSensus .verbumActivum ∧
   M.filiusHabetPotentiamGenerandiSecundumSensus .verbumPassivum ∧
   M.filiusHabetPotentiamGenerandiSecundumSensus .verbumImpersonale)

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q37_Q41_DeDeoTrino`.
Conjoins the active `ImplicitPremises` (`IP-0371`..`IP-0411`), full packet-faithful
many-to-many *Disputatio* structure (explicitly including the 2 non-bijective articles
`I.q39.a8` and `I.q41.a6`), and all core doctrinal theses of ST I, qq. 37–41.
-/
def RespondeoBody (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ37_Amor M ∧
  CoreQ38_Donum M ∧
  CoreQ39_EssentiaEtPersonae M ∧
  CoreQ40_RelationesEtPersonae M ∧
  CoreQ41_ActusNotionales M

/-! ## Per-Article Proved Theorems (22 Articles) -/

/--
@provenance st_id="I.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "RelatioRealis", "Spiratio", "Ratio"]
@english_summary "In God, Love can be taken both essentially (importing only the relation of lover to beloved) and personally (signifying the proceeding Love spirated by way of will); due to vocabulary poverty regarding volitional procession, Love taken personally is the proper name of the Holy Spirit."
-/
theorem thm_I_q37_a1 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.amorInDivinisEssentialiterEtPersonaliter ∧
    M.amorPersonaliterPropriumSpiritusSancti ∧
    M.processioVoluntatisInnominataPropterInopiamVocabulorum ∧
    M.amareEssentialiterNonImportatHabitudinemPrincipii ∧
    M.amareNotionaliterEstSpirareAmorem ∧
    M.spiritusSanctusNexusPatrisEtFilii ∧
    M.spiritusSanctusDiligitEssentialiterNonNotionaliter ∧
    M.sysTrin.relatioConstitutiva .spiritusSanctus = .spiratioPassiva ∧
    M.replyResolvesTarget .I_q37_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q37_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q37_a1 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q37_a1 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, hQ37, _, _, _, _⟩ := hB
  rcases hQ37.1 with ⟨hEssPers, hProp, hInop, hNonPrin, hSpir, hNex, hDil, hRel⟩
  rcases hDisp.2.2.2.1.1 with ⟨hR1, hR2, hR3, hR4⟩
  exact ⟨hEssPers, hProp, hInop, hNonPrin, hSpir, hNex, hDil, hRel, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q37.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Simpliciter", "SecundumQuid", "EssentiaDivina", "Spiratio", "PersonaDivina"]
@english_summary "Taken essentially, the Father and the Son love each other not by the Holy Spirit (denied simpliciter) but by the divine essence; taken notionally as 'spirating love', the ablative designates the formal proceeding effect (conceded secundum quid, as a tree flowers by its blossoms)."
-/
theorem thm_I_q37_a2 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.ablativusSignificatEffectumFormalemInNotionali ∧
    M.paterEtFiliusDiliguntSeEssentialiterNonSpirituSancto ∧
    M.paterEtFiliusDiliguntSeNotionaliterSpirituSancto ∧
    M.paterNonEstSapiensFilio ∧
    M.paterNonSpiratSpirituSanctoNecGeneratFilio ∧
    ¬ M.praedicatioDiligere.simpliciter .paterEtFiliusDiliguntSeSpirituSancto ∧
    M.praedicatioDiligere.secundumQuid .notionaliterUtEffectuFormaliVelArbore
      .paterEtFiliusDiliguntSeSpirituSancto ∧
    M.ip.ip_0371_notional_love_and_ablative_disambiguation ∧
    M.replyResolvesTarget .I_q37_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q37_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q37_a2 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ37, _, _, _, _⟩ := hB
  rcases hQ37.2 with ⟨hAbl, hNotEss, hNotio, hSap, hSpir, hNonSimp, hSec⟩
  rcases hDisp.2.2.2.1.2 with ⟨hR1, hR2, hR3⟩
  have hDist := distinguo_simpliciter_secundumQuid M.praedicatioDiligere
    .paterEtFiliusDiliguntSeSpirituSancto .notionaliterUtEffectuFormaliVelArbore hNonSimp hSec
  exact ⟨hAbl, hNotEss, hNotio, hSap, hSpir, hDist.1, hDist.2, hIP.1, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q38.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "SecundumQuid", "Ratio"]
@english_summary "'Gift' imports an aptitude to be given, involving origin from the giver and aptitude to be freely possessed and enjoyed by a rational creature; hence in God 'Gift' is a personal name without implying subjection."
-/
theorem thm_I_q38_a1 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.donumImportatAptitudinemUtPossitDari ∧
    M.donumInDivinisEstNomenPersonale ∧
    M.donumDistinguiturADantePerOriginen ∧
    (∀ k : ModusPossessionisDoni, M.modusPossessionisDistinguitur k) ∧
    M.solaCreaturaRationalisPotestFruiPersonaDivina ∧
    M.donumNonImportatSubiectionemInDivinis ∧
    M.replyResolvesTarget .I_q38_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q38_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q38_a1 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q38_a1 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ38, _, _, _⟩ := hB
  rcases hQ38.1 with ⟨hApt, hPers, hOrig, hMod, hRat, hNonSub⟩
  rcases hDisp.2.2.2.2.1.1 with ⟨hR1, hR2, hR3, hR4⟩
  exact ⟨hApt, hPers, hOrig, hMod, hRat, hNonSub, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q38.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Spiratio", "RelatioOppositionis", "Ratio"]
@english_summary "A gift is properly an unreturnable gratuitous giving grounded in benevolent love; because the Holy Spirit proceeds as Love—the first gift through which all free gifts are bestowed—'Gift' is His proper personal name."
-/
theorem thm_I_q38_a2 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.donumEstDatioIrreddibilisGratuita ∧
    M.amorHabetRationemPrimiDoni ∧
    M.donumEstNomenPropriumSpiritusSancti ∧
    M.filiusDaturExAmorePatrisNonUtPrimumDonum ∧
    M.donumAnteDationemEstDantisPosteaAccipientis ∧
    relatioOppositionis RelatioRealis.spiratioActiva RelatioRealis.spiratioPassiva = true ∧
    M.ip.ip_0381_gratuitous_gift_and_rational_possession ∧
    M.replyResolvesTarget .I_q38_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q38_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q38_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, hQ38, _, _, _⟩ := hB
  rcases hQ38.2 with ⟨hGrat, hPrim, hProp, hFil, hAnte⟩
  rcases hDisp.2.2.2.2.1.2 with ⟨hR1, hR2, hR3⟩
  exact ⟨hGrat, hPrim, hProp, hFil, hAnte, rfl, hIP.2.1, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q39.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "Suppositum", "RelatioSubsistens", "IdemRe", "DifferensRatione"]
@english_summary "Divine simplicity identifies essence and suppositum/person in reality (differing only in ratio); because divine relations are subsistent rather than merely adjacent, the three Persons are really distinct from one another by relative opposition while remaining one essence."
-/
theorem thm_I_q39_a1 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.essentiaEtPersonaIdemReInDivinis ∧
    M.essentiaEtPersonaDifferuntRatione ∧
    M.relationesInDivinisSuntSubsistentesNonAssistentes ∧
    M.personaeDistinguunturRePerOppositionemEssentiaUna ∧
    M.distinctioRatio.idemRe ⟨"EssentiaDivina"⟩ ⟨"PersonaDivina"⟩ ∧
    M.distinctioRatio.differensRatione ⟨"EssentiaDivina"⟩ ⟨"PersonaDivina"⟩ ∧
    (∀ p q : PersonaDivina, M.sysTrin.essentiaPersonae p = M.sysTrin.essentiaPersonae q) ∧
    M.replyResolvesTarget .I_q39_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a1 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ39, _, _⟩ := hB
  rcases hQ39.1 with ⟨hId, hDiff, hSub, hDist, hDId, hDDiff⟩
  rcases hDisp.2.2.2.2.2.1.1 with ⟨hR1, hR2, hR3⟩
  refine ⟨hId, hDiff, hSub, hDist, hDId, hDDiff, ?_, hR1, hR2, hR3⟩
  intro p q
  rw [M.sysTrin.idemReCumEssentia p, M.sysTrin.idemReCumEssentia q]

/--
@provenance st_id="I.q39.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "Esse", "Natura", "Suppositum"]
@english_summary "Because our intellect signifies the divine essence as the form of the three Persons, we rightly say the three Persons are 'of one essence' (expressing unity of esse better than 'of one nature'), provided the genitive is construed formally rather than efficiently or materially."
-/
theorem thm_I_q39_a2 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.tresPersonaeSuntUniusEssentiae ∧
    M.essentiaSignificaturUtFormaPersonarum ∧
    M.uniusEssentiaeMeliusQuamUniusNaturae ∧
    M.tresPersonaeNonExEademEssentia ∧
    M.replyResolvesTarget .I_q39_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a2 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a2 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a2 .res5 (.obj .obj5) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a2 .res6 (.obj .obj6) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ39, _, _⟩ := hB
  rcases hQ39.2.1 with ⟨hUn, hForm, hMel, hNonEx⟩
  rcases hDisp.2.2.2.2.2.1.2.1 with ⟨hR1, hR2, hR3, hR4, hR5, hR6⟩
  exact ⟨hUn, hForm, hMel, hNonEx, hR1, hR2, hR3, hR4, hR5, hR6⟩

/--
@provenance st_id="I.q39.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "Substantia", "Suppositum", "PersonaDivina"]
@english_summary "Substantive essential names take their number from the signified form (one simple divine essence) and are predicated of the three Persons strictly in the singular ('one God'), whereas adjectival essential names take number from their supposita and are predicated in the plural."
-/
theorem thm_I_q39_a3 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.essentialiaSubstantivaInSingulari ∧
    M.essentialiaAdiectivaInPlurali ∧
    M.tresPersonaeNonTresDii ∧
    M.hocNomenResTranscendensDistinguendum ∧
    M.replyResolvesTarget .I_q39_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a3 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a3 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ39, _, _⟩ := hB
  rcases hQ39.2.2.1 with ⟨hSing, hPlur, hNonTres, hRes⟩
  rcases hDisp.2.2.2.2.2.1.2.2.1 with ⟨hR1, hR2, hR3, hR4⟩
  exact ⟨hSing, hPlur, hNonTres, hRes, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q39.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "Suppositum", "Natura"]
@english_summary "Because the concrete name 'God' signifies the divine essence as in Him who possesses it, by its mode of signification it stands of itself for the common nature and can be determined by a notional adjunct to stand for one, two, or three Persons."
-/
theorem thm_I_q39_a4 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.nomenDeusExModoSignificandiSupponitProPersona ∧
    M.nomenDeusPerSeSupponitProNaturaCommuni ∧
    M.paterNonGenuitSeDeumNecAliumDeum ∧
    M.ip.ip_0391_suppositum_essence_identity_and_modus_significandi ∧
    M.replyResolvesTarget .I_q39_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a4 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q39_a4 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a4 .res5 (.obj .obj5) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, hQ39, _, _⟩ := hB
  rcases hQ39.2.2.2.1 with ⟨hMod, hPerSe, hNonGen⟩
  rcases hDisp.2.2.2.2.2.1.2.2.2.1 with ⟨hR1, hR2, hR3, hR4, hR5⟩
  exact ⟨hMod, hPerSe, hNonGen, hIP.2.2.1, hR1, hR2, hR3, hR4, hR5⟩

/--
@provenance st_id="I.q39.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "Natura", "Suppositum"]
@english_summary "Contra Abbot Joachim, abstract essential names signify the divine essence as an abstract form and therefore cannot stand for a Person; hence personal or notional distinctions (such as 'Essence begot essence') cannot be predicated of them."
-/
theorem thm_I_q39_a5 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.nominaEssentialiaAbstractaNonSupponuntProPersona ∧
    M.nonDicendumEssentiaGenuitEssentiam ∧
    M.substantivaPersonaliaDeEssentiaPraedicantur ∧
    M.naturaDivinaInFilioNonGeneratur ∧
    M.replyResolvesTarget .I_q39_a5 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a5 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q39_a5 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a5 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a5 .res5 (.obj .obj5) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a5 .res6 (.obj .obj6) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ39, _, _⟩ := hB
  rcases hQ39.2.2.2.2.1 with ⟨hAbs, hNonEss, hSubst, hNonGen⟩
  rcases hDisp.2.2.2.2.2.1.2.2.2.2.1 with ⟨hR1, hR2, hR3, hR4, hR5, hR6⟩
  exact ⟨hAbs, hNonEss, hSubst, hNonGen, hR1, hR2, hR3, hR4, hR5, hR6⟩

/--
@provenance st_id="I.q39.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "PerSe", "IdemRe"]
@english_summary "Because the divine essence is really identical with all three Persons and 'God' can stand for the essence, substantive personal names—one, two, or all three Persons ('God is the Trinity')—are truly predicated of 'God' and 'essence' by per se identity."
-/
theorem thm_I_q39_a6 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.personaePraedicanturDeEssentiaEtDeo ∧
    M.praedicatioPersonaeDeDeoPerIdentitatemNonAccidens ∧
    M.deusEstTrinitasVeraProEssentia ∧
    M.replyResolvesTarget .I_q39_a6 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q39_a6 .res2 (.obj .obj2) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, hQ39, _, _⟩ := hB
  rcases hQ39.2.2.2.2.2.1 with ⟨hPred, hId, hTrin⟩
  rcases hDisp.2.2.2.2.2.1.2.2.2.2.2.1 with ⟨hR1, hR2⟩
  exact ⟨hPred, hId, hTrin, hR1, hR2⟩

/--
@provenance st_id="I.q39.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Conveniens", "NecessariumAbsolute", "EssentiaDivina"]
@english_summary "Because essential attributes are more accessible to natural reason from creatures than personal properties, it is fitting (conveniens) to appropriate essential attributes—by similitude or dissimilitude—to manifest the Persons without making them exclusive properties."
-/
theorem thm_I_q39_a7 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.appropriatioAdManifestationemFideiConveniens ∧
    M.appropriatioPerSimilitudinemEtDissimilitudinem ∧
    M.appropriataNonSuntPropriaPersonis ∧
    M.ordoModalis.conveniens M.appropriatioAdManifestationemFideiConveniens ∧
    ¬ M.ordoModalis.necessariumAbsolute M.appropriatioAdManifestationemFideiConveniens ∧
    M.ordoModalis.possibile M.appropriatioAdManifestationemFideiConveniens ∧
    M.replyResolvesTarget .I_q39_a7 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q39_a7 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q39_a7 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ39, _, _⟩ := hB
  rcases hQ39.2.2.2.2.2.2.1 with ⟨hConv, hSim, hNonProp, hMConv, hMNotNec⟩
  rcases hDisp.2.2.2.2.2.1.2.2.2.2.2.2 with ⟨hR1, hR2, hR3⟩
  exact ⟨hConv, hSim, hNonProp, hMConv, hMNotNec,
    M.ordoModalis.conv_impl_poss M.appropriatioAdManifestationemFideiConveniens hMConv,
    hR1, hR2, hR3⟩

/--
@provenance st_id="I.q39.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "Conveniens", "UltimusFinis"]
@english_summary "The holy doctors fittingly appropriate attributes under four creature-derived considerations: being (Hilary: eternity, species, use), unity (Augustine: unity, equality, concord), causal power (power, wisdom, goodness), and relation to effects (from, by, in Whom), while excluding final-cause appropriation to the Father; non-bijective disputatio with 5 OBJ, 0 SC, 1 RES (res1->obj1), and DirectResp resolving obj2..obj5."
-/
theorem thm_I_q39_a8 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∀ s : SchemaAppropriationis, M.schemaAppropriationisConveniens s) ∧
    M.appropriatioHilariiAeternitasSpeciesUsus ∧
    M.appropriatioAugustiniUnitasAequalitasConcordia ∧
    M.appropriatioPotentiaSapientiaBonitas ∧
    M.appropriatioExPerInSineCausaFinaliPatri ∧
    M.veritasLiberVitaeQuiEstAppropriataNonPropria ∧
    (∀ s, ¬ M.hasSedContra .I_q39_a8 s) ∧
    M.hasReply .I_q39_a8 .res1 ∧
    (∀ r, r ≠ .res1 → ¬ M.hasReply .I_q39_a8 r) ∧
    M.replyResolvesTarget .I_q39_a8 .res1 (.obj .obj1) .refutedPremise ∧
    ¬ M.directRespondeoResolves .I_q39_a8 .obj1 ∧
    M.directRespondeoResolves .I_q39_a8 .obj2 ∧
    M.directRespondeoResolves .I_q39_a8 .obj3 ∧
    M.directRespondeoResolves .I_q39_a8 .obj4 ∧
    M.directRespondeoResolves .I_q39_a8 .obj5 := by
  obtain ⟨_, hDisp, _, _, hQ39, _, _⟩ := hB
  rcases hQ39.2.2.2.2.2.2.2 with ⟨hSch, hHil, hAug, hPot, hPrep, hVer⟩
  rcases hDisp.2.2.1.1 with ⟨_, _, _, _, _, _, hNoSC, hRep1, hOnly1, hR1, hNotD1, hD2, hD3, hD4, hD5⟩
  exact ⟨hSch, hHil, hAug, hPot, hPrep, hVer, hNoSC, hRep1, hOnly1, hR1, hNotD1, hD2, hD3, hD4, hD5⟩

/--
@provenance st_id="I.q40.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "PersonaDivina", "Suppositum", "IdemRe", "DifferensRatione"]
@english_summary "Personal properties/relations are really identical with the divine Persons yet differ in mode of signification as form in a suppositum; hence they are both 'in' the Persons and 'are' the Persons, though notional participles cannot be predicated of abstract properties."
-/
theorem thm_I_q40_a1 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.relatioEtPersonaIdemReDifferuntRatione ∧
    M.proprietatesInPersonisUtFormaInSupposito ∧
    M.duplexIdentitasPropterSimplicitatem ∧
    M.participiaNotionaliaNonDeProprietatibus ∧
    M.replyResolvesTarget .I_q40_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q40_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q40_a1 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ40, _⟩ := hB
  rcases hQ40.1 with ⟨hId, hForm, hDup, hPart⟩
  rcases hDisp.2.2.2.2.2.2.1.1 with ⟨hR1, hR2, hR3⟩
  exact ⟨hId, hForm, hDup, hPart, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q40.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioSubsistens", "PersonaDivina", "Hypostasis", "RelatioOppositionis", "Paternitas", "Filiatio"]
@english_summary "The divine Persons/hypostases are formally distinguished and constituted by subsistent relations of opposition rather than by origin as act, because distinction requires an intrinsic constitutive principle and relation is the minimal distinction compatible with undivided essence."
-/
theorem thm_I_q40_a2 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.personaeDistinguunturEtConstituunturRelationibus ∧
    M.origoNonConstituitHypostasim ∧
    M.relatioMinimaDistinctionum ∧
    M.relatioSubsistensFertDistinctionemNonPraesupponit ∧
    (∀ p q : PersonaDivina, p ≠ q → M.sysTrin.relatioConstitutiva p ≠ M.sysTrin.relatioConstitutiva q) ∧
    relatioOppositionis RelatioRealis.paternitas RelatioRealis.filiatio = true ∧
    M.ip.ip_0401_constitutive_relation_and_twofold_abstraction ∧
    M.replyResolvesTarget .I_q40_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q40_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q40_a2 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q40_a2 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, hQ40, _⟩ := hB
  rcases hQ40.2.1 with ⟨hDist, hOrigo, hMin, hFert⟩
  rcases hDisp.2.2.2.2.2.2.1.2.1 with ⟨hR1, hR2, hR3, hR4⟩
  exact ⟨hDist, hOrigo, hMin, hFert, M.sysTrin.distinctioOppositione,
    filiatio_opponitur_paternitati, hIP.2.2.2.1, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q40.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Hypostasis", "Persona", "RelatioRealis", "Substantia"]
@english_summary "Distinguishing abstraction of universal from particular versus form from matter: if non-personal properties are mentally abstracted, the hypostases remain; if constitutive personal relations are abstracted, distinct hypostases no longer remain in the intellect."
-/
theorem thm_I_q40_a3 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∀ m : ModusAbstractionis, M.abstractioIntellectusDistinguenda m) ∧
    M.abstractisProprietatibusPersonalibusNonRemanentHypostases ∧
    M.abstractisProprietatibusNonPersonalibusRemanentHypostases ∧
    M.omnisHypostasisNaturaeRationalisEstPersona ∧
    M.replyResolvesTarget .I_q40_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q40_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q40_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ40, _⟩ := hB
  rcases hQ40.2.2.1 with ⟨hMod, hNonRem, hRem, hHyp⟩
  rcases hDisp.2.2.2.2.2.2.1.2.2.1 with ⟨hR1, hR2, hR3⟩
  exact ⟨hMod, hNonRem, hRem, hHyp, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q40.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["RelatioRealis", "PersonaDivina", "Paternitas", "Filiatio"]
@english_summary "In our order of understanding, passive origin precedes personal properties of the proceeding Person and active origin precedes non-personal relations; for the Father's paternity, as constitutive of His Person it is presupposed by active generation, while as relation it presupposes generation."
-/
theorem thm_I_q40_a4 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.origoPassivaPraeceditProprietatemPersonalem ∧
    M.origoActivaPraeceditRelationemNonPersonalem ∧
    M.actusNotionalisPraesupponitProprietatemConstitutivam ∧
    M.relatioUtRelatioPraesupponitActumNotionalem ∧
    M.replyResolvesTarget .I_q40_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q40_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q40_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ40, _⟩ := hB
  rcases hQ40.2.2.2 with ⟨hPass, hAct, hConst, hRel⟩
  rcases hDisp.2.2.2.2.2.2.1.2.2.2 with ⟨hR1, hR2, hR3⟩
  exact ⟨hPass, hAct, hConst, hRel, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q41.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "RelatioRealis", "IdemRe"]
@english_summary "Because distinction in God is founded on origin and origin is designated by acts, notional acts are attributed to the divine Persons; removing motion, they are really identical with the personal relations and differ only in mode of signification."
-/
theorem thm_I_q41_a1 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.actusNotionalesAttribuunturPersonis ∧
    M.actusNotionalesSineMotuEtPassione ∧
    M.actusNotionalesIdemReCumRelationibus ∧
    M.replyResolvesTarget .I_q41_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q41_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a1 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, hQ41⟩ := hB
  rcases hQ41.1 with ⟨hAttr, hSine, hIdem⟩
  rcases hDisp.2.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3⟩
  exact ⟨hAttr, hSine, hIdem, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q41.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Natura", "PersonaDivina", "PerSe"]
@english_summary "Contra the Arians, the Father does not beget the Son by will as principle (which operates ad utrumlibet for contingent creatures), but naturally with concomitant will and per se necessity; even the Holy Spirit proceeds naturally though by way of will."
-/
theorem thm_I_q41_a2 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.actusNotionalesPerModumNaturaeNonVoluntatisPrincipii ∧
    M.actusNotionalesCumConcomitantiaVoluntatis ∧
    M.spiritusSanctusProceditNaturaliterPerModumVoluntatis ∧
    M.generatioDivinaNecessariaPerSeNonPerAliud ∧
    M.replyResolvesTarget .I_q41_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a2 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a2 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a2 .res5 (.obj .obj5) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, _, hQ41⟩ := hB
  rcases hQ41.2.1 with ⟨hNat, hCon, hSS, hNec⟩
  rcases hDisp.2.2.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3, hR4, hR5⟩
  exact ⟨hNat, hCon, hSS, hNec, hR1, hR2, hR3, hR4, hR5⟩

/--
@provenance st_id="I.q41.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Substantia", "Natura", "EssentiaDivina", "Filiatio"]
@english_summary "True filiation excludes proceeding from nothing as a creature made ex nihilo; hence the Son is begotten from the Father's substance, where 'of' (de) signifies consubstantial communication of the whole undivided divine nature."
-/
theorem thm_I_q41_a3 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.filiusNonDeNihiloSedDeSubstantiaPatris ∧
    M.praepositioDeDenotatConsubstantialitatemSineDivisione ∧
    M.sapientiaCreataNonAequivaleatFilioGenito ∧
    M.replyResolvesTarget .I_q41_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a3 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a3 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, hQ41⟩ := hB
  rcases hQ41.2.2.1 with ⟨hSubst, hCons, hSap⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3, hR4⟩
  exact ⟨hSubst, hCons, hSap, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q41.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Spiratio", "Ratio"]
@english_summary "Since power signifies the principle of an act proceeding to a distinct term, God has power in respect of notional acts—generating in the Father and spirating in Father and Son—without passive potency or reference to a made creature."
-/
theorem thm_I_q41_a4 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.estInDivinisPotentiaRespectuActuumNotionalium ∧
    M.potentiaNotionalisNonAdFactumSedAdProcedentem ∧
    M.possibileInDivinisSubNecessarioSinePotentiaPassiva ∧
    M.intelligereEtVelleSinePrincipioNonPropriePotentia ∧
    M.replyResolvesTarget .I_q41_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a4 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, _, hQ41⟩ := hB
  rcases hQ41.2.2.2.1 with ⟨hPot, hNonFact, hPoss, hInt⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3⟩
  exact ⟨hPot, hNonFact, hPoss, hInt, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q41.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "Natura", "RelatioRealis", "Paternitas"]
@english_summary "Because every agent acts through its form to produce a likeness in nature, 'power of begetting' signifies the divine essence directly (in recto) as that by which the Father begets, and connotes the notional relation indirectly (in obliquo), whereas paternity constitutes the Father."
-/
theorem thm_I_q41_a5 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.potentiaGenerandiSignificatEssentiamInRecto ∧
    M.potentiaGenerandiSignificatRelationemInObliquo ∧
    M.paternitasConstituitPatremNonEstQuoGenerat ∧
    M.naturaQuoGeneransGeneratIdemNumero ∧
    M.replyResolvesTarget .I_q41_a5 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a5 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a5 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, hQ41⟩ := hB
  rcases hQ41.2.2.2.2.1 with ⟨hRect, hObl, hPat, hNum⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.2.2 with ⟨hR1, hR2, hR3⟩
  exact ⟨hRect, hObl, hPat, hNum, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q41.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ActusPurus", "MateriaPrima", "Esse", "Essentia", "PersonaDivina", "Filiatio", "Natura"]
@english_summary "Each notional act terminates in strictly one Person (one Father, one Son, one Holy Spirit) by four proofs: absence of prime matter in ActusPurus blocking multiplication of subsistent relations, single simple act of intellect and will, natural determination to one, and perfection of filiation; non-bijective disputatio where RES_1 concedes OBJ_1 secundum quid under passive/impersonal gerundive readings."
-/
theorem thm_I_q41_a6 (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.unusTantumPaterUnusFiliusUnusSpiritusSanctus ∧
    M.absqueMateriaNonMultiplicanturFormaeUniusSpeciei ∧
    M.deusIntelligitEtVultUnoActuSimplici ∧
    M.naturaDeterminaturAdUnum ∧
    M.totaFiliatioInUnoFilioPerfecta ∧
    ¬ M.filiusHabetPotentiamGenerandiSecundumSensus .verbumActivum ∧
    M.filiusHabetPotentiamGenerandiSecundumSensus .verbumPassivum ∧
    M.filiusHabetPotentiamGenerandiSecundumSensus .verbumImpersonale ∧
    (M.ontologia.esseIdemCumEssentia M.deusEntitas ∧
     ¬ M.ontologia.habetPotentiamPass M.deusEntitas ∧
     ¬ M.ontologia.materiaPrima M.deusEntitas) ∧
    M.ip.ip_0411_natural_notional_power_and_immaterial_uniqueness ∧
    M.replyResolvesTarget .I_q41_a6 .res1 (.obj .obj1) .concededSecundumQuid ∧
    M.replyResolvesTarget .I_q41_a6 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q41_a6 .res3 (.obj .obj3) .refutedPremise ∧
    (∀ o, ¬ M.directRespondeoResolves .I_q41_a6 o) := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ41⟩ := hB
  rcases hQ41.2.2.2.2.2 with ⟨hActus, hUn, hMat, hInt, hNat, hPerf, hNotAct, hPass, hImp⟩
  rcases hDisp.2.2.1.2 with ⟨_, _, _, _, _, _, _, hR1, hR2, hR3, hNoDirect⟩
  have hPure := actusPurus_excludit_compositionem M.ontologia M.deusEntitas hActus
  exact ⟨hUn, hMat, hInt, hNat, hPerf, hNotAct, hPass, hImp, hPure, hIP.2.2.2.2, hR1, hR2, hR3, hNoDirect⟩

/-! ## Non-Vacuity, Implicit-Premise Coupling, and Consistency Certification -/

/-- Universal disputatio coverage theorem derived from `RespondeoBody`. -/
theorem cluster_disputatio_coverage
    (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M)
    (a : ArticulusCluster) (o : ObjectionTag) (hO : M.hasObjection a o) :
    (∃ r m, M.hasReply a r ∧ M.replyResolvesTarget a r (.obj o) m) ∨
    M.directRespondeoResolves a o :=
  hB.2.1.1 a o hO

/-- `RespondeoBody` actively requires all five isolated bridge premises (`IP-0371`..`IP-0411`). -/
theorem respondeoBody_requires_implicitPremises
    (M : I_Q37_Q41_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.ip.ip_0371_notional_love_and_ablative_disambiguation ∧
    M.ip.ip_0381_gratuitous_gift_and_rational_possession ∧
    M.ip.ip_0391_suppositum_essence_identity_and_modus_significandi ∧
    M.ip.ip_0401_constitutive_relation_and_twofold_abstraction ∧
    M.ip.ip_0411_natural_notional_power_and_immaterial_uniqueness :=
  hB.1

/-- Suspending `ImplicitPremises` (`suspendedIP`) strictly refutes `RespondeoBody`, proving non-vacuity. -/
theorem suspendedIP_refutes_respondeoBody
    (M : I_Q37_Q41_DeDeoTrinoState) (hSusp : M.ip = suspendedIP) :
    ¬ RespondeoBody M := by
  intro hB
  have h0371 : M.ip.ip_0371_notional_love_and_ablative_disambiguation := hB.1.1
  rw [hSusp] at h0371
  exact h0371

/-- Constructive witness certifying that `RespondeoBody` is mutually consistent and non-vacuously satisfiable. -/
theorem respondeoBody_consistent : ∃ M : I_Q37_Q41_DeDeoTrinoState, RespondeoBody M := by
  let sys : SystemaTrinitarium Unit := {
    essentiaUnica := ()
    essentiaPersonae := fun _ => ()
    idemReCumEssentia := fun _ => rfl
    relatioConstitutiva := fun
      | .pater => .paternitas
      | .filius => .filiatio
      | .spiritusSanctus => .spiratioPassiva
    distinctioOppositione := by
      intro p q hpq
      cases p <;> cases q <;> first | exact False.elim (hpq rfl) | decide
  }
  let ordM : OrdoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  let ont : OntologiaPrima GradusEntis := {
    gradus := id
    esseIdemCumEssentia := fun g => g = .actusPurusDeus
    habetPotentiamPass := fun g => g ≠ .actusPurusDeus
    materiaPrima := fun g => g = .substantiaCompositaRationalis ∨ g = .substantiaCorporeaBruta
    formaSubstantialis := fun _ => True
    aptitudoAdSubiectum := fun g => g = .accidensInhaerens ∨ g = .speciesSacramentalisSineSubiecto
    inhaerentiaActualis := fun g => g = .accidensInhaerens
    actusPurus_simplicitas := by
      intro x hx
      subst hx
      exact ⟨rfl, fun h => h rfl, fun h => by rcases h with h | h <;> cases h⟩
    accidens_aptitudo := fun _ h => h
    inhaerens_actualis := fun _ h => h
    species_sine_subiecto := by
      intro x hx hInh
      exact absurd (hx.symm.trans hInh) (by decide)
  }
  let M : I_Q37_Q41_DeDeoTrinoState := {
    ip := defaultIP
    EssentiaDivina := Unit
    sysTrin := sys
    ordoModalis := ordM
    Entitas := GradusEntis
    ontologia := ont
    deusEntitas := .actusPurusDeus
    distinctioRatio := ⟨fun _ _ => True, fun a b => a ≠ b⟩
    praedicatioDiligere := {
      simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .notionaliterUtEffectuFormaliVelArbore
    }
    hasObjection := fun a o => objTagIndex o ≤ (disputatioOf a).objectionCount
    hasSedContra := fun a _ => 0 < (disputatioOf a).sedContraCount
    hasReply := fun a r => replyTagIndex r ≤ (disputatioOf a).replyCount
    replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    amorInDivinisEssentialiterEtPersonaliter := True
    amorPersonaliterPropriumSpiritusSancti := True
    processioVoluntatisInnominataPropterInopiamVocabulorum := True
    amareEssentialiterNonImportatHabitudinemPrincipii := True
    amareNotionaliterEstSpirareAmorem := True
    spiritusSanctusNexusPatrisEtFilii := True
    spiritusSanctusDiligitEssentialiterNonNotionaliter := True
    ablativusSignificatEffectumFormalemInNotionali := True
    paterEtFiliusDiliguntSeEssentialiterNonSpirituSancto := True
    paterEtFiliusDiliguntSeNotionaliterSpirituSancto := True
    paterNonEstSapiensFilio := True
    paterNonSpiratSpirituSanctoNecGeneratFilio := True
    donumImportatAptitudinemUtPossitDari := True
    donumInDivinisEstNomenPersonale := True
    donumDistinguiturADantePerOriginen := True
    modusPossessionisDistinguitur := fun _ => True
    solaCreaturaRationalisPotestFruiPersonaDivina := True
    donumNonImportatSubiectionemInDivinis := True
    donumEstDatioIrreddibilisGratuita := True
    amorHabetRationemPrimiDoni := True
    donumEstNomenPropriumSpiritusSancti := True
    filiusDaturExAmorePatrisNonUtPrimumDonum := True
    donumAnteDationemEstDantisPosteaAccipientis := True
    essentiaEtPersonaIdemReInDivinis := True
    essentiaEtPersonaDifferuntRatione := True
    relationesInDivinisSuntSubsistentesNonAssistentes := True
    personaeDistinguunturRePerOppositionemEssentiaUna := True
    tresPersonaeSuntUniusEssentiae := True
    essentiaSignificaturUtFormaPersonarum := True
    uniusEssentiaeMeliusQuamUniusNaturae := True
    tresPersonaeNonExEademEssentia := True
    essentialiaSubstantivaInSingulari := True
    essentialiaAdiectivaInPlurali := True
    tresPersonaeNonTresDii := True
    hocNomenResTranscendensDistinguendum := True
    nomenDeusExModoSignificandiSupponitProPersona := True
    nomenDeusPerSeSupponitProNaturaCommuni := True
    paterNonGenuitSeDeumNecAliumDeum := True
    nominaEssentialiaAbstractaNonSupponuntProPersona := True
    nonDicendumEssentiaGenuitEssentiam := True
    substantivaPersonaliaDeEssentiaPraedicantur := True
    naturaDivinaInFilioNonGeneratur := True
    personaePraedicanturDeEssentiaEtDeo := True
    praedicatioPersonaeDeDeoPerIdentitatemNonAccidens := True
    deusEstTrinitasVeraProEssentia := True
    appropriatioAdManifestationemFideiConveniens := True
    appropriatioPerSimilitudinemEtDissimilitudinem := True
    appropriataNonSuntPropriaPersonis := True
    schemaAppropriationisConveniens := fun _ => True
    appropriatioHilariiAeternitasSpeciesUsus := True
    appropriatioAugustiniUnitasAequalitasConcordia := True
    appropriatioPotentiaSapientiaBonitas := True
    appropriatioExPerInSineCausaFinaliPatri := True
    veritasLiberVitaeQuiEstAppropriataNonPropria := True
    relatioEtPersonaIdemReDifferuntRatione := True
    proprietatesInPersonisUtFormaInSupposito := True
    duplexIdentitasPropterSimplicitatem := True
    participiaNotionaliaNonDeProprietatibus := True
    personaeDistinguunturEtConstituunturRelationibus := True
    origoNonConstituitHypostasim := True
    relatioMinimaDistinctionum := True
    relatioSubsistensFertDistinctionemNonPraesupponit := True
    abstractioIntellectusDistinguenda := fun _ => True
    abstractisProprietatibusPersonalibusNonRemanentHypostases := True
    abstractisProprietatibusNonPersonalibusRemanentHypostases := True
    omnisHypostasisNaturaeRationalisEstPersona := True
    origoPassivaPraeceditProprietatemPersonalem := True
    origoActivaPraeceditRelationemNonPersonalem := True
    actusNotionalisPraesupponitProprietatemConstitutivam := True
    relatioUtRelatioPraesupponitActumNotionalem := True
    actusNotionalesAttribuunturPersonis := True
    actusNotionalesSineMotuEtPassione := True
    actusNotionalesIdemReCumRelationibus := True
    actusNotionalesPerModumNaturaeNonVoluntatisPrincipii := True
    actusNotionalesCumConcomitantiaVoluntatis := True
    spiritusSanctusProceditNaturaliterPerModumVoluntatis := True
    generatioDivinaNecessariaPerSeNonPerAliud := True
    filiusNonDeNihiloSedDeSubstantiaPatris := True
    praepositioDeDenotatConsubstantialitatemSineDivisione := True
    sapientiaCreataNonAequivaleatFilioGenito := True
    estInDivinisPotentiaRespectuActuumNotionalium := True
    potentiaNotionalisNonAdFactumSedAdProcedentem := True
    possibileInDivinisSubNecessarioSinePotentiaPassiva := True
    intelligereEtVelleSinePrincipioNonPropriePotentia := True
    potentiaGenerandiSignificatEssentiamInRecto := True
    potentiaGenerandiSignificatRelationemInObliquo := True
    paternitasConstituitPatremNonEstQuoGenerat := True
    naturaQuoGeneransGeneratIdemNumero := True
    unusTantumPaterUnusFiliusUnusSpiritusSanctus := True
    absqueMateriaNonMultiplicanturFormaeUniusSpeciei := True
    deusIntelligitEtVultUnoActuSimplici := True
    naturaDeterminaturAdUnum := True
    totaFiliatioInUnoFilioPerfecta := True
    filiusHabetPotentiamGenerandiSecundumSensus := fun
      | .verbumActivum => False
      | .verbumPassivum => True
      | .verbumImpersonale => True
  }
  refine ⟨M, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- ImplicitPremisesActive
    exact defaultIP_all_hold
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [M, disputatioOf, objTagIndex, replyTagIndex] at hO ⊢
    · intro _ _ _ _ h; exact h
    · refine ⟨?_, ?_⟩
      · refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, ?_,
          by decide, ?_, by decide, by decide, by decide, by decide, by decide, by decide⟩
        · intro s hS; cases s; simp [M, disputatioOf] at hS
        · intro r hr hR; cases r <;> simp [M, disputatioOf, replyTagIndex] at hr hR
      · refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide,
          by decide, by decide, by decide, ?_⟩
        intro o hD; cases o <;> simp [M, disputatioOf] at hD
    · exact ⟨⟨by decide, by decide, by decide, by decide⟩, ⟨by decide, by decide, by decide⟩⟩
    · exact ⟨⟨by decide, by decide, by decide, by decide⟩, ⟨by decide, by decide, by decide⟩⟩
    · refine ⟨⟨by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide⟩,
        ⟨by decide, by decide, by decide⟩⟩
    · exact ⟨⟨by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide⟩⟩
    · exact ⟨⟨by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide⟩⟩
  · -- CoreQ37_Amor
    refine ⟨⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, rfl⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, id, rfl⟩⟩
  · -- CoreQ38_Donum
    refine ⟨⟨trivial, trivial, trivial, fun _ => trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, trivial⟩⟩
  · -- CoreQ39_EssentiaEtPersonae
    refine ⟨⟨trivial, trivial, trivial, trivial, trivial, by decide⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, id⟩,
      ⟨fun _ => trivial, trivial, trivial, trivial, trivial, trivial⟩⟩
  · -- CoreQ40_RelationesEtPersonae
    refine ⟨⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨fun _ => trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩⟩
  · -- CoreQ41_ActusNotionales
    refine ⟨⟨trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨rfl, trivial, trivial, trivial, trivial, trivial, id, trivial, trivial⟩⟩

end FormalSumma.Adjudicated.I_Q37_Q41_DeDeoTrino
