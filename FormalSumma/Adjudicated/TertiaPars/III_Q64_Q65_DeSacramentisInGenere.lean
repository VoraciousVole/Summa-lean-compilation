import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q64_Q65_DeSacramentisInGenere

/-!
@cluster "III_Q64_Q65_DeSacramentisInGenere"
@part "III"
@articles 14
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CausaPrincipalis", "CausaInstrumentalis", "Virtus", "PotestasExcellentiae", "InstrumentumConiunctum", "InstrumentumAnimatum", "Intentio", "CharacterSacramentalis", "Gratia", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "NecessariumExSuppositione", "Conveniens", "PeccatumMortale", "Ordo"]
@english_summary "Adjudicated formalization of Summa Theologiae III, qq. 64-65 (14 articles): the causes and ministers of the sacraments (q. 64: divine interior causality, divine institution, Christ's power of authority and excellence, communicability, evil and unbelieving ministers, sinfulness of wicked administration, angelic ministry, ministerial intention, perverted intention) and the number, order, Eucharistic primacy, and teleological necessity of the seven sacraments (q. 65). Integrates ImplicitPremisesIII_Q64_Q65_DeSacramentisInGenere (IP-0641..IP-0645), explicitly models both non-bijective Disputatio articles (III.q64.a3 and III.q65.a1), and remains invariant under PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.III_Q64_Q65_DeSacramentisInGenere

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q64_Q65_DeSacramentisInGenere

/-! ### Support Types & Canonical Article Identifiers -/

/-- Dialectical resolution mode connecting `Respondeo` or `Ad n` replies to objections or *Sed contra* nodes. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  | qualifiedSedContra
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

/-- The seven sacraments of the New Law (`III.q65.a1`–`a4`). -/
inductive SacramentumSeptenarium where
  | baptismus
  | confirmatio
  | eucharistia
  | poenitentia
  | extremaUnctio
  | ordo
  | matrimonium
  deriving DecidableEq, Repr

/-- Four marks of Christ's human *potestas excellentiae* (`III.q64.a3`–`a4`). -/
inductive NotaPotestatisExcellentiae where
  | meritumEtVirtusPassionis
  | sanctificatioInNomineChristi
  | institutioSacramentorum
  | collatioEffectusSineRitu
  deriving DecidableEq, Repr

/-- Qualification respects (`secundum quid`) for ministerial goodness, sinfulness, and necessity (`III.q64.a5`–`a6`, `III.q65.a2`–`a4`). -/
inductive RespectusSacramentalis where
  | quoadMembrumVivumPerCaritatem
  | quoadMotumInstrumentiInanimati
  | quoadNecessitatemEssentiae
  | quoadCongruentiamCongruam
  | quoadPerplexitatemSimpliciter
  | quoadCasumNecessitatisBaptismi
  | quoadPraeparationemPerAccidens
  | quoadNecessitatemSalutis
  | quoadEssentialemDignitatem
  | quoadNecessitatemAdFinemSimpliciter
  | quoadConvenientiusEsse
  deriving DecidableEq, Repr

/-- Canonical register tag shared across the cluster (`S4_SACRAMENTAL`). -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Canonical `ArticulusId` constants for `ST III, qq. 64–65` (14 articles). -/
abbrev id_III_q64_a1  : ArticulusId := ⟨"III.q64.a1"⟩
abbrev id_III_q64_a2  : ArticulusId := ⟨"III.q64.a2"⟩
abbrev id_III_q64_a3  : ArticulusId := ⟨"III.q64.a3"⟩
abbrev id_III_q64_a4  : ArticulusId := ⟨"III.q64.a4"⟩
abbrev id_III_q64_a5  : ArticulusId := ⟨"III.q64.a5"⟩
abbrev id_III_q64_a6  : ArticulusId := ⟨"III.q64.a6"⟩
abbrev id_III_q64_a7  : ArticulusId := ⟨"III.q64.a7"⟩
abbrev id_III_q64_a8  : ArticulusId := ⟨"III.q64.a8"⟩
abbrev id_III_q64_a9  : ArticulusId := ⟨"III.q64.a9"⟩
abbrev id_III_q64_a10 : ArticulusId := ⟨"III.q64.a10"⟩
abbrev id_III_q65_a1  : ArticulusId := ⟨"III.q65.a1"⟩
abbrev id_III_q65_a2  : ArticulusId := ⟨"III.q65.a2"⟩
abbrev id_III_q65_a3  : ArticulusId := ⟨"III.q65.a3"⟩
abbrev id_III_q65_a4  : ArticulusId := ⟨"III.q65.a4"⟩

/-! ### Canonical Carrier State (`III_Q64_Q65_DeSacramentisInGenereState`) -/

/--
@provenance st_id="III.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CausaPrincipalis", "CausaInstrumentalis", "PotestasExcellentiae", "Intentio", "CharacterSacramentalis", "Gratia", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Open canonical state record for ST III, qq. 64-65 (14 articles). All substantive doctrinal propositions, implicit bridge premises, and Disputatio soundness constraints reside in RespondeoBody so a separate Verifier can instantiate Ω₀ and negate individual fields for counterfeit-satisfiable mutants."
-/
structure III_Q64_Q65_DeSacramentisInGenereState where
  -- Explicit isolated Scholastic/Patristic bridge premises (`IP-0641`..`IP-0645`)
  ip : ImplicitPremisesIII_Q64_Q65_DeSacramentisInGenere
  -- Kernel ontological, modal, distinction, and sacramental backbones
  U                      : Type
  ontologia              : OntologiaPrima U
  ordoModalis            : OrdoModalis
  distinctioConceptualis : DistinctioReEtRatione Ratio
  -- Designated subjects in `U`
  deus                   : U
  christusUtHomo         : U
  ministerMalus          : U
  angelusBonus           : U
  daemon                 : U
  -- Concept-locked Lexicon witnesses
  naturaHumanaChristi    : Natura U
  ratioSacramenti        : Ratio
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predUnioMalorum        : QualifiedPred U RespectusSacramentalis
  predRequisitumBoni     : QualifiedPred U RespectusSacramentalis
  predPerplexitasMali    : QualifiedPred U RespectusSacramentalis
  predPraeparatioPoenit  : QualifiedPred U RespectusSacramentalis
  predDignitasSacramenti : QualifiedPred SacramentumSeptenarium RespectusSacramentalis
  predNecessitasSalutaris : QualifiedPred SacramentumSeptenarium RespectusSacramentalis
  -- Question 64, Article 1: Divine vs. ministerial causality
  solusDeusOperaturInteriusPrincipaliter   : Prop
  solusDeusIllabiturAnimae                 : Prop
  aliquidOperaturImmediateUbiNonEst        : Prop
  gratiaASoloDeo                           : Prop
  characterEstVirtusInstrumentalisADeo     : Prop
  homoOperaturInteriusInstrumentaliter     : Prop
  ministerOperatur                         : ModusCausalitatisSacramentalis → Prop
  effectusSacramentiMeliorExBonoMinistro   : Prop
  -- Question 64, Article 2: Divine institution of sacraments
  virtusSacramentiAbInstituenteNonUtente   : Prop
  solusDeusSacramentorumInstitutor         : Prop
  significatioExInstitutioneDivina         : Prop
  institutionesHumanaeDeNecessitate        : Prop
  apostoliPossuntNovaSacramentaInstituere  : Prop
  -- Question 64, Article 3 [NON-BIJ]: Christ's power as God and as man
  christusDeusHabetPotestatemAuctoritatis  : Prop
  christusHomoHabetPotestatemExcellentiae  : Prop
  humanitasChristiInstrumentumConiunctum   : Prop
  notaExcellentiaeHabet                    : NotaPotestatisExcellentiae → Prop
  -- Question 64, Article 4: Communicability of Christ's sacramental power
  potestasAuctoritatisCommunicabilis       : Prop
  potestasExcellentiaeCommunicabilis       : Prop
  christusCommunicavitPotestatemExcellentiae : Prop
  instrumentumConiunctumDatSeparato        : Prop
  -- Question 64, Article 5: Evil ministers
  instrumentumAgitVirtuteMoventis          : Prop
  formaPropriaInstrumentiEst               : CausalitasModus → Prop
  maliMinistriPossuntConferreSacramenta    : Prop
  christusOperaturPerMalosUtInanimata      : Prop
  -- Question 64, Article 6: Sinfulness of wicked administration
  peccatumEstOperariNonSecundumQuodOportet : Prop
  maliPeccantMortaliterMinistrando         : Prop
  sanctaInSeContaminabilia                 : Prop
  recipiensAMaloToleratoPeccat             : Prop
  recipiensAbExcommunicatoPeccat           : Prop
  -- Question 64, Article 7: Angels as ministers
  adHominesPertinetMinistrareSacramenta    : Prop
  adAngelosPertinetOrdinarieMinistrare     : Prop
  deusAlligavitVirtutemMinistris           : Prop
  ministeriumBonorumAngelorumExDeoRatum    : Prop
  ministeriumDaemonumRatum                 : Prop
  -- Question 64, Article 8: Intention of the minister
  actusSacramentalesAdMultaDeterminandi    : Prop
  intentioMinistriNecessariaAdSacramentum  : Prop
  ministerEstInstrumentumAnimatum          : Prop
  intentioFaciendiQuodFacitEcclesia        : Prop
  intentioHabitualisSufficit               : Prop
  requiriturSemperActualisAttentio         : Prop
  -- Question 64, Article 9: Faith of the minister
  rectaFidesNecessariaInMinistro           : Prop
  infidelisPotestVerumSacramentumConferre  : Prop
  haereticusServansFormamConfertSacramentum : Prop
  characterIndelebilisManetInExcommunicato : Prop
  excommunicatusRetinetLicitumUsum         : Prop
  -- Question 64, Article 10: Right vs. perverted intention
  perversitasIntentioLudusTollitVeritatem  : Prop
  perversitasIntentioFinisPostTollitVeritatem : Prop
  ministerCumIntentionePerversaPeccat      : Prop
  priusDependetAPosteriori                 : Prop
  -- Question 65, Article 1 [NON-BIJ]: Seven sacraments
  septemSacramentaConvenienterPonuntur     : Prop
  paucioraSeptemSacramentis                : Prop
  pluraSeptemSacramentis                   : Prop
  vitaSpiritualisConformaturCorporali      : Prop
  sacramentumVitalisOrdo                   : SacramentumSeptenarium → CausalitasModus → Prop
  sacramentumOrdinaturAdCommunitatem       : SacramentumSeptenarium → Prop
  sacramentaliaConferuntGratiam            : Prop
  -- Question 65, Article 2: Order of the seven sacraments
  ordoSeptemSacramentorumConveniens        : Prop
  individuaPraeceduntCommunitatem          : Prop
  ordoPraeceditMatrimonium                 : Prop
  perSePraeceduntPerAccidens               : Prop
  poenitentiaPraeceditExtremamUnctionem    : Prop
  baptismusConfirmationiEtEucharistiaePraecedit : Prop
  -- Question 65, Article 3: Primacy of the Eucharist
  eucharistiaContinetChristumSubstantialiter : Prop
  ceteraContinentVirtutemParticipatam      : Prop
  perEssentiamPotiusPerParticipationem     : Prop
  ceteraSacramentaOrdinanturAdEucharistiam : Prop
  fereOmniaInEucharistiaConsummantur       : Prop
  -- Question 65, Article 4: Necessity of the sacraments for salvation
  manducatioSpiritualisSufficitAdSalutem   : Prop
  nonSuscipereNonNecessariumEstContemptus  : Prop
  -- Many-to-many *Disputatio* predicates
  obiectioHold   : ArticulusId → Nat → Prop
  sedContraHold  : ArticulusId → Nat → Prop
  respondeoHold  : ArticulusId → Prop
  responsioHold  : ArticulusId → Nat → Prop
  nexusResolvit  : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness linking every `nexusResolvit` edge (including `absorbedInRespondeo`
and `qualifiedSedContra` non-bijective edges) to the corresponding resolution and refutation. -/
def DisputatioSound (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, .obj i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, .obj i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i, M.nexusResolvit ⟨a, .obj i, none, ModusResolutionis.absorbedInRespondeo⟩ →
    M.respondeoHold a ∧ ¬ M.obiectioHold a i) ∧
  (∀ a k j, M.nexusResolvit ⟨a, .sc k, some j, ModusResolutionis.qualifiedSedContra⟩ →
    M.responsioHold a j ∧ M.sedContraHold a k)

/-- Explicit conjunction of the five Scholastic, Aristotelian, and Patristic implicit premises
`IP-0641..IP-0645`. -/
def ImplicitPremisesActive (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.ip.ip_0641_divine_interior_causality_and_institution ∧
  M.ip.ip_0642_hypostatic_instrument_and_human_ministry ∧
  M.ip.ip_0643_instrumental_neutrality_and_ministerial_intention ∧
  M.ip.ip_0644_septenary_vital_conformity_and_order ∧
  M.ip.ip_0645_eucharistic_primacy_and_teleological_necessity

/-- `III.q64.a1`: God alone produces the interior sacramental effect as principal agent; man
cooperates purely instrumentally as minister. -/
def Body_III_q64_a1 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.solusDeusOperaturInteriusPrincipaliter ∧
  M.solusDeusIllabiturAnimae ∧
  ¬ M.aliquidOperaturImmediateUbiNonEst ∧
  M.gratiaASoloDeo ∧
  M.characterEstVirtusInstrumentalisADeo ∧
  M.homoOperaturInteriusInstrumentaliter ∧
  M.ministerOperatur ModusCausalitatisSacramentalis.causaInstrumentalis ∧
  ¬ M.ministerOperatur ModusCausalitatisSacramentalis.causaPrincipalis ∧
  ¬ M.effectusSacramentiMeliorExBonoMinistro ∧
  M.respondeoHold id_III_q64_a1 ∧
  M.sedContraHold id_III_q64_a1 1 ∧
  M.nexusResolvit ⟨id_III_q64_a1, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a1, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a1, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q64.a2`: God alone institutes the sacraments because sacramental power comes from the
institutor, not the user. -/
def Body_III_q64_a2 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.virtusSacramentiAbInstituenteNonUtente ∧
  M.solusDeusSacramentorumInstitutor ∧
  M.significatioExInstitutioneDivina ∧
  ¬ M.institutionesHumanaeDeNecessitate ∧
  ¬ M.apostoliPossuntNovaSacramentaInstituere ∧
  M.respondeoHold id_III_q64_a2 ∧
  M.sedContraHold id_III_q64_a2 1 ∧
  M.nexusResolvit ⟨id_III_q64_a2, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a2, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q64.a3` [NON-BIJ]: Christ works as God by *potestas auctoritatis* and as man by
*potestas excellentiae* (conjoined instrument, 4 marks). 5 OBJ, 1 SC, 0 RES
(`DirectResp: OBJ_1..OBJ_5`). -/
def Body_III_q64_a3 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.christusDeusHabetPotestatemAuctoritatis ∧
  M.christusHomoHabetPotestatemExcellentiae ∧
  M.humanitasChristiInstrumentumConiunctum ∧
  M.notaExcellentiaeHabet NotaPotestatisExcellentiae.meritumEtVirtusPassionis ∧
  M.notaExcellentiaeHabet NotaPotestatisExcellentiae.sanctificatioInNomineChristi ∧
  M.notaExcellentiaeHabet NotaPotestatisExcellentiae.institutioSacramentorum ∧
  M.notaExcellentiaeHabet NotaPotestatisExcellentiae.collatioEffectusSineRitu ∧
  M.respondeoHold id_III_q64_a3 ∧
  M.sedContraHold id_III_q64_a3 1 ∧
  M.nexusResolvit ⟨id_III_q64_a3, .obj 1, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a3, .obj 2, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a3, .obj 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a3, .obj 4, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a3, .obj 5, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  (∀ i j m, ¬ M.nexusResolvit ⟨id_III_q64_a3, .obj i, some j, m⟩) ∧
  (∀ j, ¬ M.responsioHold id_III_q64_a3 j)

/-- `III.q64.a4`: Christ could not communicate *potestas auctoritatis*, could communicate
*potestas excellentiae*, yet refrained for the unity of the Church. -/
def Body_III_q64_a4 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  ¬ M.potestasAuctoritatisCommunicabilis ∧
  M.potestasExcellentiaeCommunicabilis ∧
  ¬ M.christusCommunicavitPotestatemExcellentiae ∧
  M.instrumentumConiunctumDatSeparato ∧
  M.respondeoHold id_III_q64_a4 ∧
  M.sedContraHold id_III_q64_a4 1 ∧
  M.nexusResolvit ⟨id_III_q64_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q64.a5`: Evil ministers validly confer sacraments because an instrument acts by the
mover's power, making the minister's moral state *per accidens* to validity. -/
def Body_III_q64_a5 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.instrumentumAgitVirtuteMoventis ∧
  M.formaPropriaInstrumentiEst CausalitasModus.perAccidens ∧
  M.maliMinistriPossuntConferreSacramenta ∧
  M.christusOperaturPerMalosUtInanimata ∧
  ¬ M.predUnioMalorum.simpliciter M.ministerMalus ∧
  ¬ M.predUnioMalorum.secundumQuid RespectusSacramentalis.quoadMembrumVivumPerCaritatem M.ministerMalus ∧
  M.predUnioMalorum.secundumQuid RespectusSacramentalis.quoadMotumInstrumentiInanimati M.ministerMalus ∧
  ¬ M.predRequisitumBoni.simpliciter M.ministerMalus ∧
  ¬ M.predRequisitumBoni.secundumQuid RespectusSacramentalis.quoadNecessitatemEssentiae M.ministerMalus ∧
  M.predRequisitumBoni.secundumQuid RespectusSacramentalis.quoadCongruentiamCongruam M.ministerMalus ∧
  M.respondeoHold id_III_q64_a5 ∧
  M.sedContraHold id_III_q64_a5 1 ∧
  M.nexusResolvit ⟨id_III_q64_a5, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a5, .obj 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a5, .obj 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q64.a6`: Wicked ministers sin mortally *ex genere suo* by irreverence in conferring
sacraments; recipients sin only if the minister is not tolerated by the Church. -/
def Body_III_q64_a6 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.peccatumEstOperariNonSecundumQuodOportet ∧
  M.maliPeccantMortaliterMinistrando ∧
  ¬ M.sanctaInSeContaminabilia ∧
  ¬ M.recipiensAMaloToleratoPeccat ∧
  M.recipiensAbExcommunicatoPeccat ∧
  ¬ M.predPerplexitasMali.simpliciter M.ministerMalus ∧
  ¬ M.predPerplexitasMali.secundumQuid RespectusSacramentalis.quoadPerplexitatemSimpliciter M.ministerMalus ∧
  M.predPerplexitasMali.secundumQuid RespectusSacramentalis.quoadCasumNecessitatisBaptismi M.ministerMalus ∧
  M.respondeoHold id_III_q64_a6 ∧
  M.sedContraHold id_III_q64_a6 1 ∧
  M.nexusResolvit ⟨id_III_q64_a6, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a6, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a6, .obj 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q64.a7`: Ordinary sacramental ministry belongs to men conformed to Christ's passible
nature, not angels (though God can empower good angels, never demons). -/
def Body_III_q64_a7 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.adHominesPertinetMinistrareSacramenta ∧
  ¬ M.adAngelosPertinetOrdinarieMinistrare ∧
  ¬ M.deusAlligavitVirtutemMinistris ∧
  M.ministeriumBonorumAngelorumExDeoRatum ∧
  ¬ M.ministeriumDaemonumRatum ∧
  M.respondeoHold id_III_q64_a7 ∧
  M.sedContraHold id_III_q64_a7 1 ∧
  M.nexusResolvit ⟨id_III_q64_a7, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a7, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a7, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q64.a8`: Ministerial intention (to do what the Church does, habitually sufficient) is
necessary to determine indifferent sensible acts to the sacramental effect. -/
def Body_III_q64_a8 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.actusSacramentalesAdMultaDeterminandi ∧
  M.intentioMinistriNecessariaAdSacramentum ∧
  M.ministerEstInstrumentumAnimatum ∧
  M.intentioFaciendiQuodFacitEcclesia ∧
  M.intentioHabitualisSufficit ∧
  ¬ M.requiriturSemperActualisAttentio ∧
  M.respondeoHold id_III_q64_a8 ∧
  M.sedContraHold id_III_q64_a8 1 ∧
  M.nexusResolvit ⟨id_III_q64_a8, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a8, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a8, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q64.a9`: True faith is not required of necessity in the minister; even an unbeliever or
excommunicated minister can confer a valid sacrament when essentials are kept. -/
def Body_III_q64_a9 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  ¬ M.rectaFidesNecessariaInMinistro ∧
  M.infidelisPotestVerumSacramentumConferre ∧
  M.haereticusServansFormamConfertSacramentum ∧
  M.characterIndelebilisManetInExcommunicato ∧
  ¬ M.excommunicatusRetinetLicitumUsum ∧
  M.respondeoHold id_III_q64_a9 ∧
  M.sedContraHold id_III_q64_a9 1 ∧
  M.nexusResolvit ⟨id_III_q64_a9, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a9, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a9, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q64.a10`: Mockery destroys validity, whereas a perverse ulterior end leaves validity
intact while rendering the minister gravely guilty. -/
def Body_III_q64_a10 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.perversitasIntentioLudusTollitVeritatem ∧
  ¬ M.perversitasIntentioFinisPostTollitVeritatem ∧
  M.ministerCumIntentionePerversaPeccat ∧
  ¬ M.priusDependetAPosteriori ∧
  M.respondeoHold id_III_q64_a10 ∧
  M.sedContraHold id_III_q64_a10 1 ∧
  M.nexusResolvit ⟨id_III_q64_a10, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a10, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q64_a10, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q65.a1` [NON-BIJ]: Fittingly there are seven sacraments (3 individual *per se*, 2
individual *per accidens*, 2 communal). 5 OBJ, 3 SC, 8 RES (`RES_1..5 -> OBJ_1..5`;
`RES_6 -> SC_1`, `RES_7 -> SC_2`, `RES_8 -> SC_3 : QUALIFIED_SED_CONTRA`). -/
def Body_III_q65_a1 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.septemSacramentaConvenienterPonuntur ∧
  M.ordoModalis.conveniens M.septemSacramentaConvenienterPonuntur ∧
  ¬ M.paucioraSeptemSacramentis ∧
  ¬ M.pluraSeptemSacramentis ∧
  M.vitaSpiritualisConformaturCorporali ∧
  M.sacramentumVitalisOrdo SacramentumSeptenarium.baptismus CausalitasModus.perSe ∧
  M.sacramentumVitalisOrdo SacramentumSeptenarium.confirmatio CausalitasModus.perSe ∧
  M.sacramentumVitalisOrdo SacramentumSeptenarium.eucharistia CausalitasModus.perSe ∧
  M.sacramentumVitalisOrdo SacramentumSeptenarium.poenitentia CausalitasModus.perAccidens ∧
  M.sacramentumVitalisOrdo SacramentumSeptenarium.extremaUnctio CausalitasModus.perAccidens ∧
  M.sacramentumOrdinaturAdCommunitatem SacramentumSeptenarium.ordo ∧
  M.sacramentumOrdinaturAdCommunitatem SacramentumSeptenarium.matrimonium ∧
  ¬ M.sacramentaliaConferuntGratiam ∧
  M.respondeoHold id_III_q65_a1 ∧
  M.sedContraHold id_III_q65_a1 1 ∧
  M.sedContraHold id_III_q65_a1 2 ∧
  M.sedContraHold id_III_q65_a1 3 ∧
  M.nexusResolvit ⟨id_III_q65_a1, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a1, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a1, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a1, .obj 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a1, .obj 5, some 5, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a1, .sc 1, some 6, ModusResolutionis.qualifiedSedContra⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a1, .sc 2, some 7, ModusResolutionis.qualifiedSedContra⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a1, .sc 3, some 8, ModusResolutionis.qualifiedSedContra⟩

/-- `III.q65.a2`: The septenary order is fitting (individual before communal; *per se* before
*per accidens*; Penance as accidental preparation for the Eucharist). -/
def Body_III_q65_a2 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.ordoSeptemSacramentorumConveniens ∧
  M.ordoModalis.conveniens M.ordoSeptemSacramentorumConveniens ∧
  M.individuaPraeceduntCommunitatem ∧
  M.ordoPraeceditMatrimonium ∧
  M.perSePraeceduntPerAccidens ∧
  M.poenitentiaPraeceditExtremamUnctionem ∧
  M.baptismusConfirmationiEtEucharistiaePraecedit ∧
  ¬ M.predPraeparatioPoenit.simpliciter M.deus ∧
  M.predPraeparatioPoenit.secundumQuid RespectusSacramentalis.quoadPraeparationemPerAccidens M.deus ∧
  M.respondeoHold id_III_q65_a2 ∧
  M.sedContraHold id_III_q65_a2 1 ∧
  M.nexusResolvit ⟨id_III_q65_a2, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a2, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a2, .obj 4, some 4, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a2, .obj 5, some 5, ModusResolutionis.refutedPremise⟩

/-- `III.q65.a3`: The Eucharist is *simpliciter* the greatest sacrament (containing Christ
substantially as end of all), while Baptism is greatest *secundum quid* in necessity. -/
def Body_III_q65_a3 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.eucharistiaContinetChristumSubstantialiter ∧
  M.ceteraContinentVirtutemParticipatam ∧
  M.perEssentiamPotiusPerParticipationem ∧
  M.ceteraSacramentaOrdinanturAdEucharistiam ∧
  M.fereOmniaInEucharistiaConsummantur ∧
  M.predDignitasSacramenti.simpliciter SacramentumSeptenarium.eucharistia ∧
  M.predDignitasSacramenti.secundumQuid RespectusSacramentalis.quoadEssentialemDignitatem SacramentumSeptenarium.eucharistia ∧
  ¬ M.predDignitasSacramenti.simpliciter SacramentumSeptenarium.baptismus ∧
  M.predDignitasSacramenti.secundumQuid RespectusSacramentalis.quoadNecessitatemSalutis SacramentumSeptenarium.baptismus ∧
  M.respondeoHold id_III_q65_a3 ∧
  M.sedContraHold id_III_q65_a3 1 ∧
  M.nexusResolvit ⟨id_III_q65_a3, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a3, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a3, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a3, .obj 4, some 4, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q65.a4`: Three sacraments are *simpliciter* necessary for salvation (Baptism for all,
Penance after post-baptismal mortal sin, Order for the Church); three are necessary *ad convenientius esse*. -/
def Body_III_q65_a4 (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  M.predNecessitasSalutaris.simpliciter SacramentumSeptenarium.baptismus ∧
  M.predNecessitasSalutaris.secundumQuid RespectusSacramentalis.quoadNecessitatemAdFinemSimpliciter SacramentumSeptenarium.baptismus ∧
  M.predNecessitasSalutaris.secundumQuid RespectusSacramentalis.quoadNecessitatemAdFinemSimpliciter SacramentumSeptenarium.poenitentia ∧
  M.predNecessitasSalutaris.secundumQuid RespectusSacramentalis.quoadNecessitatemAdFinemSimpliciter SacramentumSeptenarium.ordo ∧
  ¬ M.predNecessitasSalutaris.simpliciter SacramentumSeptenarium.confirmatio ∧
  M.predNecessitasSalutaris.secundumQuid RespectusSacramentalis.quoadConvenientiusEsse SacramentumSeptenarium.confirmatio ∧
  ¬ M.predNecessitasSalutaris.simpliciter SacramentumSeptenarium.extremaUnctio ∧
  M.predNecessitasSalutaris.secundumQuid RespectusSacramentalis.quoadConvenientiusEsse SacramentumSeptenarium.extremaUnctio ∧
  ¬ M.predNecessitasSalutaris.simpliciter SacramentumSeptenarium.matrimonium ∧
  M.predNecessitasSalutaris.secundumQuid RespectusSacramentalis.quoadConvenientiusEsse SacramentumSeptenarium.matrimonium ∧
  M.manducatioSpiritualisSufficitAdSalutem ∧
  ¬ M.nonSuscipereNonNecessariumEstContemptus ∧
  M.respondeoHold id_III_q65_a4 ∧
  M.sedContraHold id_III_q65_a4 1 ∧
  M.nexusResolvit ⟨id_III_q65_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q65_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- Master restrictive conjunction encoding the authentic *Respondeo* doctrine across all 14
articles of `III_Q64_Q65_DeSacramentisInGenere`, explicitly gated on `ImplicitPremisesActive`
(`IP-0641..IP-0645`) and `DisputatioSound`. Negating any thesis, implicit premise, or dialectical
edge yields a counterfeit-satisfiable mutant witnessing `Mutant M ∧ ¬ RespondeoBody M`. -/
def RespondeoBody (M : III_Q64_Q65_DeSacramentisInGenereState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_III_q64_a1 M ∧
  Body_III_q64_a2 M ∧
  Body_III_q64_a3 M ∧
  Body_III_q64_a4 M ∧
  Body_III_q64_a5 M ∧
  Body_III_q64_a6 M ∧
  Body_III_q64_a7 M ∧
  Body_III_q64_a8 M ∧
  Body_III_q64_a9 M ∧
  Body_III_q64_a10 M ∧
  Body_III_q65_a1 M ∧
  Body_III_q65_a2 M ∧
  Body_III_q65_a3 M ∧
  Body_III_q65_a4 M

/-! ### Fourteen Proved Article Theorems (`ST III, qq. 64–65`) -/

/--
@provenance st_id="III.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CausaPrincipalis", "CausaInstrumentalis", "Gratia", "CharacterSacramentalis", "Virtus"]
@english_summary "Whether God alone, or the minister also, works inwardly unto the sacramental effect. Proves God alone produces the interior effect as principal agent (infusing grace and character), while the human minister works instrumentally from without (IP-0641), refuting all three objections."
-/
theorem thm_III_q64_a1 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0641_divine_interior_causality_and_institution ∧
    M.solusDeusOperaturInteriusPrincipaliter ∧
    M.solusDeusIllabiturAnimae ∧
    ¬ M.aliquidOperaturImmediateUbiNonEst ∧
    M.gratiaASoloDeo ∧
    M.characterEstVirtusInstrumentalisADeo ∧
    M.homoOperaturInteriusInstrumentaliter ∧
    M.ministerOperatur ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    ¬ M.ministerOperatur ModusCausalitatisSacramentalis.causaPrincipalis ∧
    ¬ M.effectusSacramentiMeliorExBonoMinistro ∧
    M.sedContraHold id_III_q64_a1 1 ∧
    ¬ M.obiectioHold id_III_q64_a1 1 ∧
    ¬ M.obiectioHold id_III_q64_a1 2 ∧
    ¬ M.obiectioHold id_III_q64_a1 3 := by
  rcases hB with ⟨hIP, hDisp, h64_1, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h64_1 with ⟨hSol, hIll, hNotImm, hGrat, hChar, hHom, hInst, hNotPrin, hNotMel, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hSol, hIll, hNotImm, hGrat, hChar, hHom, hInst, hNotPrin, hNotMel, hSC,
         (hRef id_III_q64_a1 1 1 hE1).2,
         (hRef id_III_q64_a1 2 2 hE2).2,
         (hRef id_III_q64_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q64.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Virtus", "CausaPrincipalis", "CausaInstrumentalis"]
@english_summary "Whether the sacraments are instituted by God alone. Proves God alone institutes the sacraments by imparting instrumental power and fixing sensible signification (IP-0641), excluding human solemnities from necessity and denying apostolic power to institute new sacraments, refuting all three objections."
-/
theorem thm_III_q64_a2 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0641_divine_interior_causality_and_institution ∧
    M.virtusSacramentiAbInstituenteNonUtente ∧
    M.solusDeusSacramentorumInstitutor ∧
    M.significatioExInstitutioneDivina ∧
    ¬ M.institutionesHumanaeDeNecessitate ∧
    ¬ M.apostoliPossuntNovaSacramentaInstituere ∧
    M.sedContraHold id_III_q64_a2 1 ∧
    ¬ M.obiectioHold id_III_q64_a2 1 ∧
    ¬ M.obiectioHold id_III_q64_a2 2 ∧
    ¬ M.obiectioHold id_III_q64_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, h64_2, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h64_2 with ⟨hVirt, hInst, hSig, hNotNec, hNotAp, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hVirt, hInst, hSig, hNotNec, hNotAp, hSC,
         (hRef id_III_q64_a2 1 1 hE1).2,
         (hRef id_III_q64_a2 2 2 hE2).2,
         (hRef id_III_q64_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q64.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PotestasExcellentiae", "InstrumentumConiunctum", "Virtus", "Persona"]
@english_summary "Whether Christ as man had the power of producing the inward sacramental effect. Proves Christ works by power of authority as God and by fourfold power of excellence as man (IP-0642), explicitly representing the non-bijective Disputatio (5 OBJ, 1 SC, 0 RES with DirectResp absorbing OBJ_1..OBJ_5 directly in Respondeo)."
-/
theorem thm_III_q64_a3 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0642_hypostatic_instrument_and_human_ministry ∧
    M.christusDeusHabetPotestatemAuctoritatis ∧
    M.christusHomoHabetPotestatemExcellentiae ∧
    M.humanitasChristiInstrumentumConiunctum ∧
    M.notaExcellentiaeHabet NotaPotestatisExcellentiae.meritumEtVirtusPassionis ∧
    M.notaExcellentiaeHabet NotaPotestatisExcellentiae.sanctificatioInNomineChristi ∧
    M.notaExcellentiaeHabet NotaPotestatisExcellentiae.institutioSacramentorum ∧
    M.notaExcellentiaeHabet NotaPotestatisExcellentiae.collatioEffectusSineRitu ∧
    M.respondeoHold id_III_q64_a3 ∧
    M.sedContraHold id_III_q64_a3 1 ∧
    (∀ i j m, ¬ M.nexusResolvit ⟨id_III_q64_a3, .obj i, some j, m⟩) ∧
    (∀ j, ¬ M.responsioHold id_III_q64_a3 j) ∧
    ¬ M.obiectioHold id_III_q64_a3 1 ∧
    ¬ M.obiectioHold id_III_q64_a3 2 ∧
    ¬ M.obiectioHold id_III_q64_a3 3 ∧
    ¬ M.obiectioHold id_III_q64_a3 4 ∧
    ¬ M.obiectioHold id_III_q64_a3 5 := by
  rcases hB with ⟨hIP, hDisp, _, _, h64_3, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨_, _, hAbs, _⟩
  rcases h64_3 with ⟨hAuct, hExc, hConj, hM1, hM2, hM3, hM4, hResp, hSC, hA1, hA2, hA3, hA4, hA5, hNoSome, hNoRes⟩
  exact ⟨hIP2, hAuct, hExc, hConj, hM1, hM2, hM3, hM4, hResp, hSC, hNoSome, hNoRes,
         (hAbs id_III_q64_a3 1 hA1).2,
         (hAbs id_III_q64_a3 2 hA2).2,
         (hAbs id_III_q64_a3 3 hA3).2,
         (hAbs id_III_q64_a3 4 hA4).2,
         (hAbs id_III_q64_a3 5 hA5).2⟩

/--
@provenance st_id="III.q64.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PotestasExcellentiae", "InstrumentumConiunctum", "Essentia", "Gratia"]
@english_summary "Whether Christ could communicate to ministers the power which He had in the sacraments. Proves power of authority is incommunicable while power of excellence was communicable in principle yet withheld to preserve ecclesial unity (IP-0642), refuting all three objections."
-/
theorem thm_III_q64_a4 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0642_hypostatic_instrument_and_human_ministry ∧
    ¬ M.potestasAuctoritatisCommunicabilis ∧
    M.potestasExcellentiaeCommunicabilis ∧
    ¬ M.christusCommunicavitPotestatemExcellentiae ∧
    M.instrumentumConiunctumDatSeparato ∧
    M.sedContraHold id_III_q64_a4 1 ∧
    ¬ M.obiectioHold id_III_q64_a4 1 ∧
    ¬ M.obiectioHold id_III_q64_a4 2 ∧
    ¬ M.obiectioHold id_III_q64_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, h64_4, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h64_4 with ⟨hNotAuct, hExcComm, hNotGiven, hDat, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP2, hNotAuct, hExcComm, hNotGiven, hDat, hSC,
         (hRef id_III_q64_a4 1 1 hE1).2,
         (hRef id_III_q64_a4 2 2 hE2).2,
         (hRef id_III_q64_a4 3 3 hE3).2⟩

/--
@provenance st_id="III.q64.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CausaInstrumentalis", "PerAccidens", "Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "Whether the sacraments can be conferred by evil ministers. Proves wicked ministers validly confer sacraments as lifeless instruments moved by Christ's power (IP-0643), distinguishing OBJ_2 (union by charity vs. instrumental motion) and OBJ_3 (essential necessity vs. fittingness) secundum quid and refuting OBJ_1."
-/
theorem thm_III_q64_a5 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0643_instrumental_neutrality_and_ministerial_intention ∧
    M.instrumentumAgitVirtuteMoventis ∧
    M.formaPropriaInstrumentiEst CausalitasModus.perAccidens ∧
    M.maliMinistriPossuntConferreSacramenta ∧
    M.christusOperaturPerMalosUtInanimata ∧
    (¬ M.predUnioMalorum.simpliciter M.ministerMalus ∧
     M.predUnioMalorum.secundumQuid RespectusSacramentalis.quoadMotumInstrumentiInanimati M.ministerMalus) ∧
    ¬ M.predUnioMalorum.secundumQuid RespectusSacramentalis.quoadMembrumVivumPerCaritatem M.ministerMalus ∧
    (¬ M.predRequisitumBoni.simpliciter M.ministerMalus ∧
     M.predRequisitumBoni.secundumQuid RespectusSacramentalis.quoadCongruentiamCongruam M.ministerMalus) ∧
    ¬ M.predRequisitumBoni.secundumQuid RespectusSacramentalis.quoadNecessitatemEssentiae M.ministerMalus ∧
    M.sedContraHold id_III_q64_a5 1 ∧
    ¬ M.obiectioHold id_III_q64_a5 1 ∧
    ¬ M.obiectioHold id_III_q64_a5 2 ∧
    ¬ M.obiectioHold id_III_q64_a5 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, h64_5, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h64_5 with ⟨hMov, hPA, hMal, hInan, hNS1, hNotCar, hMot, hNS2, hNotEss, hCong, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hMov, hPA, hMal, hInan,
         distinguo_simpliciter_secundumQuid M.predUnioMalorum M.ministerMalus
           RespectusSacramentalis.quoadMotumInstrumentiInanimati hNS1 hMot,
         hNotCar,
         distinguo_simpliciter_secundumQuid M.predRequisitumBoni M.ministerMalus
           RespectusSacramentalis.quoadCongruentiamCongruam hNS2 hCong,
         hNotEss, hSC,
         (hRef id_III_q64_a5 1 1 hE1).2,
         (hDist id_III_q64_a5 2 2 hE2).2,
         (hDist id_III_q64_a5 3 3 hE3).2⟩

/--
@provenance st_id="III.q64.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PeccatumMortale", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Whether wicked men sin in administering the sacraments. Proves wicked ministers sin mortally ex genere suo by irreverence while recipients sin only if the minister is rejected by the Church (IP-0643), distinguishing OBJ_3 (simple perplexity vs. necessity of baptism) secundum quid and refuting OBJ_1 and OBJ_2."
-/
theorem thm_III_q64_a6 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0643_instrumental_neutrality_and_ministerial_intention ∧
    M.peccatumEstOperariNonSecundumQuodOportet ∧
    M.maliPeccantMortaliterMinistrando ∧
    ¬ M.sanctaInSeContaminabilia ∧
    ¬ M.recipiensAMaloToleratoPeccat ∧
    M.recipiensAbExcommunicatoPeccat ∧
    (¬ M.predPerplexitasMali.simpliciter M.ministerMalus ∧
     M.predPerplexitasMali.secundumQuid RespectusSacramentalis.quoadCasumNecessitatisBaptismi M.ministerMalus) ∧
    ¬ M.predPerplexitasMali.secundumQuid RespectusSacramentalis.quoadPerplexitatemSimpliciter M.ministerMalus ∧
    M.sedContraHold id_III_q64_a6 1 ∧
    ¬ M.obiectioHold id_III_q64_a6 1 ∧
    ¬ M.obiectioHold id_III_q64_a6 2 ∧
    ¬ M.obiectioHold id_III_q64_a6 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, h64_6, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h64_6 with ⟨hOp, hMort, hNotCont, hNotTol, hExcom, hNS, hNotPerp, hNecBap, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hOp, hMort, hNotCont, hNotTol, hExcom,
         distinguo_simpliciter_secundumQuid M.predPerplexitasMali M.ministerMalus
           RespectusSacramentalis.quoadCasumNecessitatisBaptismi hNS hNecBap,
         hNotPerp, hSC,
         (hRef id_III_q64_a6 1 1 hE1).2,
         (hRef id_III_q64_a6 2 2 hE2).2,
         (hDist id_III_q64_a6 3 3 hE3).2⟩

/--
@provenance st_id="III.q64.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Natura", "Virtus", "CharacterSacramentalis"]
@english_summary "Whether angels can administer sacraments. Proves ordinary sacramental ministry belongs to human beings conformed to Christ's passible nature rather than angels, though God can empower good angels while demonic rites remain invalid (IP-0642), refuting all three objections."
-/
theorem thm_III_q64_a7 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0642_hypostatic_instrument_and_human_ministry ∧
    M.adHominesPertinetMinistrareSacramenta ∧
    ¬ M.adAngelosPertinetOrdinarieMinistrare ∧
    ¬ M.deusAlligavitVirtutemMinistris ∧
    M.ministeriumBonorumAngelorumExDeoRatum ∧
    ¬ M.ministeriumDaemonumRatum ∧
    M.sedContraHold id_III_q64_a7 1 ∧
    ¬ M.obiectioHold id_III_q64_a7 1 ∧
    ¬ M.obiectioHold id_III_q64_a7 2 ∧
    ¬ M.obiectioHold id_III_q64_a7 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, h64_7, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h64_7 with ⟨hHom, hNotAng, hNotAll, hBon, hNotDaem, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP2, hHom, hNotAng, hNotAll, hBon, hNotDaem, hSC,
         (hRef id_III_q64_a7 1 1 hE1).2,
         (hRef id_III_q64_a7 2 2 hE2).2,
         (hRef id_III_q64_a7 3 3 hE3).2⟩

/--
@provenance st_id="III.q64.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Intentio", "InstrumentumAnimatum", "Sacramentum"]
@english_summary "Whether the minister's intention is required for the validity of a sacrament. Proves an animate instrument must determine indifferent sensible acts by intending what the Church does, habitual intention sufficing (IP-0643), refuting all three objections."
-/
theorem thm_III_q64_a8 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0643_instrumental_neutrality_and_ministerial_intention ∧
    M.actusSacramentalesAdMultaDeterminandi ∧
    M.intentioMinistriNecessariaAdSacramentum ∧
    M.ministerEstInstrumentumAnimatum ∧
    M.intentioFaciendiQuodFacitEcclesia ∧
    M.intentioHabitualisSufficit ∧
    ¬ M.requiriturSemperActualisAttentio ∧
    M.sedContraHold id_III_q64_a8 1 ∧
    ¬ M.obiectioHold id_III_q64_a8 1 ∧
    ¬ M.obiectioHold id_III_q64_a8 2 ∧
    ¬ M.obiectioHold id_III_q64_a8 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, h64_8, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h64_8 with ⟨hDet, hNec, hAnim, hEccl, hHab, hNotAct, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hDet, hNec, hAnim, hEccl, hHab, hNotAct, hSC,
         (hRef id_III_q64_a8 1 1 hE1).2,
         (hRef id_III_q64_a8 2 2 hE2).2,
         (hRef id_III_q64_a8 3 3 hE3).2⟩

/--
@provenance st_id="III.q64.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "CausaInstrumentalis", "CharacterSacramentalis", "Intentio"]
@english_summary "Whether faith is required of necessity in the minister of a sacrament. Proves orthodox faith is unnecessary for validity because the minister acts in Christ's power and the Church's person, and indelible character endures in excommunicates (IP-0643), refuting all three objections."
-/
theorem thm_III_q64_a9 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0643_instrumental_neutrality_and_ministerial_intention ∧
    ¬ M.rectaFidesNecessariaInMinistro ∧
    M.infidelisPotestVerumSacramentumConferre ∧
    M.haereticusServansFormamConfertSacramentum ∧
    M.characterIndelebilisManetInExcommunicato ∧
    ¬ M.excommunicatusRetinetLicitumUsum ∧
    M.sedContraHold id_III_q64_a9 1 ∧
    ¬ M.obiectioHold id_III_q64_a9 1 ∧
    ¬ M.obiectioHold id_III_q64_a9 2 ∧
    ¬ M.obiectioHold id_III_q64_a9 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, h64_9, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h64_9 with ⟨hNotFid, hInf, hHaer, hChar, hNotLic, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hNotFid, hInf, hHaer, hChar, hNotLic, hSC,
         (hRef id_III_q64_a9 1 1 hE1).2,
         (hRef id_III_q64_a9 2 2 hE2).2,
         (hRef id_III_q64_a9 3 3 hE3).2⟩

/--
@provenance st_id="III.q64.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Intentio", "Sacramentum", "PeccatumMortale"]
@english_summary "Whether the validity of a sacrament requires a good intention in the minister. Proves mockery destroys the sacrament whereas a wicked ulterior end leaves the sacrament valid because what is prior does not depend on what follows (IP-0643), refuting all three objections."
-/
theorem thm_III_q64_a10 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0643_instrumental_neutrality_and_ministerial_intention ∧
    M.perversitasIntentioLudusTollitVeritatem ∧
    ¬ M.perversitasIntentioFinisPostTollitVeritatem ∧
    M.ministerCumIntentionePerversaPeccat ∧
    ¬ M.priusDependetAPosteriori ∧
    M.sedContraHold id_III_q64_a10 1 ∧
    ¬ M.obiectioHold id_III_q64_a10 1 ∧
    ¬ M.obiectioHold id_III_q64_a10 2 ∧
    ¬ M.obiectioHold id_III_q64_a10 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, h64_10, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h64_10 with ⟨hLud, hNotPost, hPecc, hNotDep, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hLud, hNotPost, hPecc, hNotDep, hSC,
         (hRef id_III_q64_a10 1 1 hE1).2,
         (hRef id_III_q64_a10 2 2 hE2).2,
         (hRef id_III_q64_a10 3 3 hE3).2⟩

/--
@provenance st_id="III.q65.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Conveniens", "PerSe", "PerAccidens", "Gratia"]
@english_summary "Whether there should be seven sacraments. Proves the fittingness and possibility of exactly seven sacraments mirroring individual per se, individual per accidens, and communal life (IP-0644), explicitly representing the non-bijective Disputatio (5 OBJ, 3 SC, 8 RES with RES_1..5->OBJ_1..5, RES_6->SC_1, RES_7->SC_2, RES_8->SC_3 qualifiedSedContra)."
-/
theorem thm_III_q65_a1 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0644_septenary_vital_conformity_and_order ∧
    M.septemSacramentaConvenienterPonuntur ∧
    M.ordoModalis.possibile M.septemSacramentaConvenienterPonuntur ∧
    ¬ M.paucioraSeptemSacramentis ∧
    ¬ M.pluraSeptemSacramentis ∧
    M.vitaSpiritualisConformaturCorporali ∧
    M.sacramentumVitalisOrdo SacramentumSeptenarium.baptismus CausalitasModus.perSe ∧
    M.sacramentumVitalisOrdo SacramentumSeptenarium.confirmatio CausalitasModus.perSe ∧
    M.sacramentumVitalisOrdo SacramentumSeptenarium.eucharistia CausalitasModus.perSe ∧
    M.sacramentumVitalisOrdo SacramentumSeptenarium.poenitentia CausalitasModus.perAccidens ∧
    M.sacramentumVitalisOrdo SacramentumSeptenarium.extremaUnctio CausalitasModus.perAccidens ∧
    M.sacramentumOrdinaturAdCommunitatem SacramentumSeptenarium.ordo ∧
    M.sacramentumOrdinaturAdCommunitatem SacramentumSeptenarium.matrimonium ∧
    ¬ M.sacramentaliaConferuntGratiam ∧
    ¬ M.obiectioHold id_III_q65_a1 1 ∧
    ¬ M.obiectioHold id_III_q65_a1 2 ∧
    ¬ M.obiectioHold id_III_q65_a1 3 ∧
    ¬ M.obiectioHold id_III_q65_a1 4 ∧
    ¬ M.obiectioHold id_III_q65_a1 5 ∧
    M.responsioHold id_III_q65_a1 6 ∧
    M.responsioHold id_III_q65_a1 7 ∧
    M.responsioHold id_III_q65_a1 8 ∧
    M.sedContraHold id_III_q65_a1 1 ∧
    M.sedContraHold id_III_q65_a1 2 ∧
    M.sedContraHold id_III_q65_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, h65_1, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _, _, hQSC⟩
  rcases h65_1 with ⟨hSept, hConv, hNotPauc, hNotPlur, hConf, hBap, hConfm, hEuch, hPoen, hExt, hOrd, hMat, hNotSacr, _, _, _, _, hE1, hE2, hE3, hE4, hE5, hS6, hS7, hS8⟩
  exact ⟨hIP4, hSept, M.ordoModalis.conv_impl_poss _ hConv, hNotPauc, hNotPlur, hConf,
         hBap, hConfm, hEuch, hPoen, hExt, hOrd, hMat, hNotSacr,
         (hRef id_III_q65_a1 1 1 hE1).2,
         (hRef id_III_q65_a1 2 2 hE2).2,
         (hRef id_III_q65_a1 3 3 hE3).2,
         (hRef id_III_q65_a1 4 4 hE4).2,
         (hRef id_III_q65_a1 5 5 hE5).2,
         (hQSC id_III_q65_a1 1 6 hS6).1,
         (hQSC id_III_q65_a1 2 7 hS7).1,
         (hQSC id_III_q65_a1 3 8 hS8).1,
         (hQSC id_III_q65_a1 1 6 hS6).2,
         (hQSC id_III_q65_a1 2 7 hS7).2,
         (hQSC id_III_q65_a1 3 8 hS8).2⟩

/--
@provenance st_id="III.q65.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Ordo", "PerSe", "PerAccidens", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Whether the order of the sacraments is becoming. Proves the traditional septenary order follows from priority of individual over communal and per se over per accidens (IP-0644), distinguishing OBJ_4 (Penance as accidental preparation for Eucharist) secundum quid and refuting OBJ_1..3 and OBJ_5."
-/
theorem thm_III_q65_a2 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0644_septenary_vital_conformity_and_order ∧
    M.ordoSeptemSacramentorumConveniens ∧
    M.ordoModalis.possibile M.ordoSeptemSacramentorumConveniens ∧
    M.individuaPraeceduntCommunitatem ∧
    M.ordoPraeceditMatrimonium ∧
    M.perSePraeceduntPerAccidens ∧
    M.poenitentiaPraeceditExtremamUnctionem ∧
    M.baptismusConfirmationiEtEucharistiaePraecedit ∧
    (¬ M.predPraeparatioPoenit.simpliciter M.deus ∧
     M.predPraeparatioPoenit.secundumQuid RespectusSacramentalis.quoadPraeparationemPerAccidens M.deus) ∧
    M.sedContraHold id_III_q65_a2 1 ∧
    ¬ M.obiectioHold id_III_q65_a2 1 ∧
    ¬ M.obiectioHold id_III_q65_a2 2 ∧
    ¬ M.obiectioHold id_III_q65_a2 3 ∧
    ¬ M.obiectioHold id_III_q65_a2 4 ∧
    ¬ M.obiectioHold id_III_q65_a2 5 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, h65_2, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h65_2 with ⟨hOrdConv, hConv, hInd, hOrdMat, hPSPA, hPoenExt, hBapCE, hNS, hSecAcc, _, hSC, hE1, hE2, hE3, hE4, hE5⟩
  exact ⟨hIP4, hOrdConv, M.ordoModalis.conv_impl_poss _ hConv, hInd, hOrdMat, hPSPA, hPoenExt, hBapCE,
         distinguo_simpliciter_secundumQuid M.predPraeparatioPoenit M.deus
           RespectusSacramentalis.quoadPraeparationemPerAccidens hNS hSecAcc,
         hSC,
         (hRef id_III_q65_a2 1 1 hE1).2,
         (hRef id_III_q65_a2 2 2 hE2).2,
         (hRef id_III_q65_a2 3 3 hE3).2,
         (hDist id_III_q65_a2 4 4 hE4).2,
         (hRef id_III_q65_a2 5 5 hE5).2⟩

/--
@provenance st_id="III.q65.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Simpliciter", "SecundumQuid", "Essentia", "Virtus"]
@english_summary "Whether the Eucharist is the greatest of the sacraments. Proves the Eucharist is simpliciter greatest by substantial presence of Christ and teleological finality while Baptism is greatest secundum quid in necessity (IP-0645), distinguishing OBJ_4 secundum quid and refuting OBJ_1..3."
-/
theorem thm_III_q65_a3 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0645_eucharistic_primacy_and_teleological_necessity ∧
    M.eucharistiaContinetChristumSubstantialiter ∧
    M.ceteraContinentVirtutemParticipatam ∧
    M.perEssentiamPotiusPerParticipationem ∧
    M.ceteraSacramentaOrdinanturAdEucharistiam ∧
    M.fereOmniaInEucharistiaConsummantur ∧
    M.predDignitasSacramenti.simpliciter SacramentumSeptenarium.eucharistia ∧
    M.predDignitasSacramenti.secundumQuid RespectusSacramentalis.quoadEssentialemDignitatem SacramentumSeptenarium.eucharistia ∧
    (¬ M.predDignitasSacramenti.simpliciter SacramentumSeptenarium.baptismus ∧
     M.predDignitasSacramenti.secundumQuid RespectusSacramentalis.quoadNecessitatemSalutis SacramentumSeptenarium.baptismus) ∧
    M.sedContraHold id_III_q65_a3 1 ∧
    ¬ M.obiectioHold id_III_q65_a3 1 ∧
    ¬ M.obiectioHold id_III_q65_a3 2 ∧
    ¬ M.obiectioHold id_III_q65_a3 3 ∧
    ¬ M.obiectioHold id_III_q65_a3 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, h65_3, _⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h65_3 with ⟨hSubst, hPart, hEssPot, hOrdEuch, hCons, hSimpE, hSecEss, hNotSimpB, hSecNecB, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hIP5, hSubst, hPart, hEssPot, hOrdEuch, hCons, hSimpE, hSecEss,
         distinguo_simpliciter_secundumQuid M.predDignitasSacramenti SacramentumSeptenarium.baptismus
           RespectusSacramentalis.quoadNecessitatemSalutis hNotSimpB hSecNecB,
         hSC,
         (hRef id_III_q65_a3 1 1 hE1).2,
         (hRef id_III_q65_a3 2 2 hE2).2,
         (hRef id_III_q65_a3 3 3 hE3).2,
         (hDist id_III_q65_a3 4 4 hE4).2⟩

/--
@provenance st_id="III.q65.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Simpliciter", "SecundumQuid", "Conveniens", "NecessariumExSuppositione"]
@english_summary "Whether all the sacraments are necessary for salvation. Proves only Baptism (simply), Penance (supposing post-baptismal mortal sin), and Order (for the Church) are necessary simpliciter ad finem, while Confirmation, Extreme Unction, and Matrimony are necessary ad convenientius esse (IP-0645), refuting all three objections."
-/
theorem thm_III_q65_a4 (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.ip.ip_0645_eucharistic_primacy_and_teleological_necessity ∧
    M.predNecessitasSalutaris.simpliciter SacramentumSeptenarium.baptismus ∧
    M.predNecessitasSalutaris.secundumQuid RespectusSacramentalis.quoadNecessitatemAdFinemSimpliciter SacramentumSeptenarium.baptismus ∧
    M.predNecessitasSalutaris.secundumQuid RespectusSacramentalis.quoadNecessitatemAdFinemSimpliciter SacramentumSeptenarium.poenitentia ∧
    M.predNecessitasSalutaris.secundumQuid RespectusSacramentalis.quoadNecessitatemAdFinemSimpliciter SacramentumSeptenarium.ordo ∧
    (¬ M.predNecessitasSalutaris.simpliciter SacramentumSeptenarium.confirmatio ∧
     M.predNecessitasSalutaris.secundumQuid RespectusSacramentalis.quoadConvenientiusEsse SacramentumSeptenarium.confirmatio) ∧
    (¬ M.predNecessitasSalutaris.simpliciter SacramentumSeptenarium.extremaUnctio ∧
     M.predNecessitasSalutaris.secundumQuid RespectusSacramentalis.quoadConvenientiusEsse SacramentumSeptenarium.extremaUnctio) ∧
    (¬ M.predNecessitasSalutaris.simpliciter SacramentumSeptenarium.matrimonium ∧
     M.predNecessitasSalutaris.secundumQuid RespectusSacramentalis.quoadConvenientiusEsse SacramentumSeptenarium.matrimonium) ∧
    M.manducatioSpiritualisSufficitAdSalutem ∧
    ¬ M.nonSuscipereNonNecessariumEstContemptus ∧
    M.sedContraHold id_III_q65_a4 1 ∧
    ¬ M.obiectioHold id_III_q65_a4 1 ∧
    ¬ M.obiectioHold id_III_q65_a4 2 ∧
    ¬ M.obiectioHold id_III_q65_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, h65_4⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h65_4 with ⟨hBapS, hBapF, hPoenF, hOrdF, hNotConf, hConfC, hNotExt, hExtC, hNotMat, hMatC, hMand, hNotCont, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hBapS, hBapF, hPoenF, hOrdF,
         distinguo_simpliciter_secundumQuid M.predNecessitasSalutaris SacramentumSeptenarium.confirmatio
           RespectusSacramentalis.quoadConvenientiusEsse hNotConf hConfC,
         distinguo_simpliciter_secundumQuid M.predNecessitasSalutaris SacramentumSeptenarium.extremaUnctio
           RespectusSacramentalis.quoadConvenientiusEsse hNotExt hExtC,
         distinguo_simpliciter_secundumQuid M.predNecessitasSalutaris SacramentumSeptenarium.matrimonium
           RespectusSacramentalis.quoadConvenientiusEsse hNotMat hMatC,
         hMand, hNotCont, hSC,
         (hRef id_III_q65_a4 1 1 hE1).2,
         (hRef id_III_q65_a4 2 2 hE2).2,
         (hRef id_III_q65_a4 3 3 hE3).2⟩

/-! ### Cluster Synthesis, Non-Bijective Landmark & Cosmology Independence -/

/-- Full-cluster doctrinal synthesis uniting sacramental causality, ministerial agency, and
the septenary order and hierarchy (`ST III, qq. 64–65`) with `ImplicitPremisesActive`. -/
theorem doctrina_III_Q64_Q65_completa (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    M.solusDeusOperaturInteriusPrincipaliter ∧
    M.solusDeusSacramentorumInstitutor ∧
    M.christusHomoHabetPotestatemExcellentiae ∧
    M.maliMinistriPossuntConferreSacramenta ∧
    M.intentioMinistriNecessariaAdSacramentum ∧
    ¬ M.rectaFidesNecessariaInMinistro ∧
    M.septemSacramentaConvenienterPonuntur ∧
    M.predDignitasSacramenti.simpliciter SacramentumSeptenarium.eucharistia ∧
    M.predNecessitasSalutaris.simpliciter SacramentumSeptenarium.baptismus ∧
    ImplicitPremisesActive M :=
  ⟨(thm_III_q64_a1 M hB).2.1,
   (thm_III_q64_a2 M hB).2.2.1,
   (thm_III_q64_a3 M hB).2.2.1,
   (thm_III_q64_a5 M hB).2.2.2.1,
   (thm_III_q64_a8 M hB).2.2.1,
   (thm_III_q64_a9 M hB).2.1,
   (thm_III_q65_a1 M hB).2.1,
   (thm_III_q65_a3 M hB).2.2.2.2.2.2.1,
   (thm_III_q65_a4 M hB).2.1,
   hB.1⟩

/-- Explicit landmark witness verifying both non-bijective *Disputatio* articles in the cluster
(`III.q64.a3` with 0 explicit replies and `DirectResp: OBJ_1..5`, and `III.q65.a1` with 8 replies
including `RES_6 -> SC_1`, `RES_7 -> SC_2`, `RES_8 -> SC_3 : QUALIFIED_SED_CONTRA`). -/
theorem disputatio_non_biectiva_III_Q64_Q65
    (M : III_Q64_Q65_DeSacramentisInGenereState) (hB : RespondeoBody M) :
    ((∀ i j m, ¬ M.nexusResolvit ⟨id_III_q64_a3, .obj i, some j, m⟩) ∧
     (∀ j, ¬ M.responsioHold id_III_q64_a3 j) ∧
     M.respondeoHold id_III_q64_a3) ∧
    (M.nexusResolvit ⟨id_III_q65_a1, .sc 1, some 6, ModusResolutionis.qualifiedSedContra⟩ ∧
     M.nexusResolvit ⟨id_III_q65_a1, .sc 2, some 7, ModusResolutionis.qualifiedSedContra⟩ ∧
     M.nexusResolvit ⟨id_III_q65_a1, .sc 3, some 8, ModusResolutionis.qualifiedSedContra⟩ ∧
     M.sedContraHold id_III_q65_a1 1 ∧
     M.sedContraHold id_III_q65_a1 2 ∧
     M.sedContraHold id_III_q65_a1 3) := by
  have h64_3 := thm_III_q64_a3 M hB
  have h65_1 := thm_III_q65_a1 M hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hBody65_1, _⟩
  rcases hBody65_1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hS6, hS7, hS8⟩
  exact ⟨⟨h64_3.2.2.2.2.2.2.2.2.2.2.1,
          h64_3.2.2.2.2.2.2.2.2.2.2.2.1,
          h64_3.2.2.2.2.2.2.2.2.1⟩,
         ⟨hS6, hS7, hS8, h65_1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩⟩

/-- **Cosmology-Isolation Witness**: all five core sacramental implicit premises (`IP-0641..IP-0645`)
hold under `defaultIP` independently of `PhysicalCosmology`, whereas `IP-PHYS-0641` fails under
`ModernDetachedCosmology`. -/
theorem doctrina_independent_of_physical_cosmology :
    (defaultIP.ip_0641_divine_interior_causality_and_institution ∧
     defaultIP.ip_0642_hypostatic_instrument_and_human_ministry ∧
     defaultIP.ip_0643_instrumental_neutrality_and_ministerial_intention ∧
     defaultIP.ip_0644_septenary_vital_conformity_and_order ∧
     defaultIP.ip_0645_eucharistic_primacy_and_teleological_necessity) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q64_Q65_DeSacramentisInGenere.ip_phys_0641_no_essential_cosmology_dependency
      ModernDetachedCosmology detachedPhysIP :=
  sacramental_ip_independent_of_physical_cosmology

/-! ### Static Cluster *Disputatio* Census -/

/-- Exact 14-article *Disputatio* census matching the packet (2 non-bijective: `III.q64.a3`,
`III.q65.a1`). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q64_a1,  3, 1, 3, true⟩
  , ⟨id_III_q64_a2,  3, 1, 3, true⟩
  , ⟨id_III_q64_a3,  5, 1, 0, false⟩
  , ⟨id_III_q64_a4,  3, 1, 3, true⟩
  , ⟨id_III_q64_a5,  3, 1, 3, true⟩
  , ⟨id_III_q64_a6,  3, 1, 3, true⟩
  , ⟨id_III_q64_a7,  3, 1, 3, true⟩
  , ⟨id_III_q64_a8,  3, 1, 3, true⟩
  , ⟨id_III_q64_a9,  3, 1, 3, true⟩
  , ⟨id_III_q64_a10, 3, 1, 3, true⟩
  , ⟨id_III_q65_a1,  5, 3, 8, false⟩
  , ⟨id_III_q65_a2,  5, 1, 5, true⟩
  , ⟨id_III_q65_a3,  4, 1, 4, true⟩
  , ⟨id_III_q65_a4,  3, 1, 3, true⟩
  ]

/-- Kernel-checked census invariants: 14 articles, 2 non-bijective (`III.q64.a3`, `III.q65.a1`),
49 objections, 16 *sed contra*, 47 explicit replies. -/
theorem census_III_Q64_Q65_verificatus :
    censusCluster.length = 14 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 2 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 49 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 16 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 47 := by
  decide

end FormalSumma.Adjudicated.III_Q64_Q65_DeSacramentisInGenere
