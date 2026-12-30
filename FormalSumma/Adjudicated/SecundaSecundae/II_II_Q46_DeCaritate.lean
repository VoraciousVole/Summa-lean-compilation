import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.II_II_Q46_DeCaritate

/-!
@provenance st_id="II-II.q46.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "Fatuitas", "SensusSpiritualis", "Esse", "Peccatum", "Luxuria", "Ira", "ActusHumanus", "ActusHominis", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Possibile", "NecessariumExSuppositione"]
@english_summary "Adjudicated formalization for ST II-II, q. 46 (II_II_Q46_DeCaritate, 3 articles: De stultitia). Integrates ImplicitPremisesII_II_Q46_DeCaritate (IP-0461..IP-0464) without PhysicalCosmology leakage, explicitly models non-bijective Disputatio article II-II.q46.a2, and exposes open Prop fields for Ω₀ instantiation and counterfactual mutant refutation."
-/

namespace FormalSumma.Adjudicated.II_II_Q46_DeCaritate

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q46_DeCaritate

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting `Respondeo ad` replies to objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Twofold source of dullness in judgment concerning the highest cause (`II-II.q46.a2`). -/
inductive OrigoStultitiae where
  | exIndispositioneNaturali
  | voluntariePerImmersionemTerrenam
  deriving DecidableEq, Repr

/-- Candidate capital-vice origins evaluated for folly (`II-II.q46.a3`). -/
inductive VitiumCapitale where
  | luxuria
  | ira
  | inanisGloria
  | acedia
  deriving DecidableEq, Repr

/-- Finite carrier of habits, acts, and cognitive-affective referents across `ST II-II, q. 46`. -/
inductive LocusStultitiaeEtSapientiae where
  | sapientiaDonaSpiritus
  | sapientiaHuiusMundi
  | stultitiaPeccatum
  | stultitiaNaturalis
  | fatuitas
  | sensusSpiritualis
  | potentiaRationalis
  | luxuria
  | ira
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q46_a1 : ArticulusId := ⟨"II-II.q46.a1"⟩
def id_II_II_q46_a2 : ArticulusId := ⟨"II-II.q46.a2"⟩
def id_II_II_q46_a3 : ArticulusId := ⟨"II-II.q46.a3"⟩

def ratio_SecundumQuidSapientiaMundi : Ratio := ⟨"secundum sapientiam huius mundi vel finem temporalem"⟩
def ratio_QuoadHebetationemSensus    : Ratio := ⟨"quoad hebetationem sensus spiritualis secundum quid"⟩

/-! ### Open Adjudicated Domain State (`II_II_Q46_DeCaritateState`) -/

/--
@provenance st_id="II-II.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "Fatuitas", "SensusSpiritualis", "Esse", "Peccatum", "Luxuria", "ActusHumanus", "ActusHominis"]
@english_summary "Open, non-dependent carrier state for ST II-II, q. 46 unifying explicit ImplicitPremises (IP-0461..IP-0464), Kernel modal/legal/distinction interfaces, independent Prop fields for all 3 articles, and the Disputatio resolution graph."
-/
structure II_II_Q46_DeCaritateState where
  /-- Explicit unstated Scholastic, Aristotelian, and Patristic bridge premises (`IP-0461`..`IP-0464`). -/
  ip : FormalSumma.ImplicitPremises.II_II_Q46_DeCaritate.ImplicitPremisesII_II_Q46_DeCaritate

  /-- Kernel structural interfaces. -/
  ordoModalis             : OrdoModalis
  lexDivina               : Lex LocusStultitiaeEtSapientiae
  qualSapientiaEtStultitia : QualifiedPred LocusStultitiaeEtSapientiae Ratio
  qualHebetatioSensus     : QualifiedPred LocusStultitiaeEtSapientiae Ratio
  distSensusEtPotentia    : DistinctioReEtRatione LocusStultitiaeEtSapientiae

  -- II-II.q46.a1: Whether folly is contrary to wisdom
  stultitiaSumiturAStuporeSensus         : Prop
  stultitiaDiffertAFatuitate             : Prop
  stultitiaOpponiturSapientiaeSimpliciter : Prop
  sapientiaMundiEstStultitiaApudDeum     : Prop
  contrarietasCircaCausamAltissimam      : Prop

  -- II-II.q46.a2: Whether folly is a sin [NON-BIJ]
  stultitiaImportatStuporemCircaFinemUltimum : Prop
  stultitiaExIndispositioneNaturaliEstPeccatum : Prop
  stultitiaVoluntariaEstPeccatum             : Prop
  stultitiaVoluntariaInCausa                 : Prop
  stultitiaPeccatumContraPraeceptumDivinum   : Prop
  genusActusStultitiaePeccati                : GenusActus
  genusActusStultitiaeNaturalis              : GenusActus
  sensusSpiritualisHebetaturSecundumQuid     : Prop
  estPeccatumSecundumOriginen                : OrigoStultitiae → Prop

  -- II-II.q46.a3: Whether folly is a daughter of lust
  stultitiaPeccatumExHebetationeSensusSpiritualis : Prop
  luxuriaImmergitSensumInTerrena                  : Prop
  stultitiaEstFiliaLuxuriae                       : Prop
  stultitiaPrincipaliterFiliaIrae                 : Prop
  luxuriaAbsorbetAnimumModus                      : CausalitasModus
  hebetatioAdSpiritualiaModus                     : CausalitasModus
  estFiliaVitiiCapitalis                          : VitiumCapitale → Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Per-Article *Disputatio* Predicates & Doctrinal Clauses -/

/-- Disputatio predicate for `II-II.q46.a1` (4 OBJ, 1 SC, 4 RES). -/
def disputatio_q46_a1 (M : II_II_Q46_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q46_a1 = 4 ∧
  M.numSedContra id_II_II_q46_a1 = 1 ∧
  M.numResponsiones id_II_II_q46_a1 = 4 ∧
  M.resolvit id_II_II_q46_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q46_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q46_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q46_a1 4 4 .distinguishedSecundumQuid

/-- Non-bijective Disputatio predicate for `II-II.q46.a2` (3 OBJ, 1 SC, 2 RES; `RES_1 -> OBJ_2`, `RES_2 -> OBJ_3`, `DirectResp: OBJ_1`). -/
def disputatio_q46_a2 (M : II_II_Q46_DeCaritateState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q46_a2 ∧
  M.numObiectiones id_II_II_q46_a2 = 3 ∧
  M.numSedContra id_II_II_q46_a2 = 1 ∧
  M.numResponsiones id_II_II_q46_a2 = 2 ∧
  M.directeResponsus id_II_II_q46_a2 1 ∧
  M.resolvit id_II_II_q46_a2 1 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q46_a2 2 3 .refutedPremise

/-- Disputatio predicate for `II-II.q46.a3` (3 OBJ, 1 SC, 3 RES). -/
def disputatio_q46_a3 (M : II_II_Q46_DeCaritateState) : Prop :=
  M.numObiectiones id_II_II_q46_a3 = 3 ∧
  M.numSedContra id_II_II_q46_a3 = 1 ∧
  M.numResponsiones id_II_II_q46_a3 = 3 ∧
  M.resolvit id_II_II_q46_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q46_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q46_a3 3 3 .refutedPremise

/-- `II-II.q46.a1` doctrinal clause: folly (*stupor* in judging the highest cause) is directly contrary to wisdom `simpliciter`, distinct from *fatuitas* and worldly `secundum quid` wisdom (`IP-0461`). -/
def clause_q46_a1 (M : II_II_Q46_DeCaritateState) : Prop :=
  (M.ip.ip_0461_oppositio_stultitiae_et_sapientiae →
    M.stultitiaSumiturAStuporeSensus ∧
    M.stultitiaDiffertAFatuitate ∧
    M.stultitiaOpponiturSapientiaeSimpliciter ∧
    M.sapientiaMundiEstStultitiaApudDeum ∧
    M.contrarietasCircaCausamAltissimam ∧
    M.ordoModalis.conveniens M.stultitiaOpponiturSapientiaeSimpliciter ∧
    ¬ M.qualSapientiaEtStultitia.simpliciter .sapientiaHuiusMundi ∧
    M.qualSapientiaEtStultitia.secundumQuid ratio_SecundumQuidSapientiaMundi .sapientiaHuiusMundi) ∧
  disputatio_q46_a1 M

/-- `II-II.q46.a2` doctrinal clause: congenital/natural dullness is not a sin (`ActusHominis`), whereas voluntary dullness contracted by immersing the `SensusSpiritualis` in earthly things is a sin (`ActusHumanus`, `IP-0462`, `IP-0463`). -/
def clause_q46_a2 (M : II_II_Q46_DeCaritateState) : Prop :=
  (M.ip.ip_0462_voluntarium_in_causa_et_indispositio_naturalis →
   M.ip.ip_0463_hebetatio_sensus_spiritualis_et_connaturalitas →
    M.stultitiaImportatStuporemCircaFinemUltimum ∧
    ¬ M.stultitiaExIndispositioneNaturaliEstPeccatum ∧
    M.stultitiaVoluntariaEstPeccatum ∧
    M.stultitiaVoluntariaInCausa ∧
    M.stultitiaPeccatumContraPraeceptumDivinum ∧
    estLexVera M.lexDivina ∧
    M.genusActusStultitiaePeccati = .actusHumanus ∧
    M.genusActusStultitiaeNaturalis = .actusHominis ∧
    M.sensusSpiritualisHebetaturSecundumQuid ∧
    ¬ M.estPeccatumSecundumOriginen .exIndispositioneNaturali ∧
    M.estPeccatumSecundumOriginen .voluntariePerImmersionemTerrenam ∧
    M.ordoModalis.necessariumExSuppositione M.stultitiaVoluntariaInCausa ∧
    ¬ M.qualHebetatioSensus.simpliciter .sensusSpiritualis ∧
    M.qualHebetatioSensus.secundumQuid ratio_QuoadHebetationemSensus .sensusSpiritualis ∧
    M.distSensusEtPotentia.idemRe .sensusSpiritualis .potentiaRationalis ∧
    M.distSensusEtPotentia.differensRatione .sensusSpiritualis .potentiaRationalis) ∧
  disputatio_q46_a2 M

/-- `II-II.q46.a3` doctrinal clause: sinful folly is properly a daughter of lust (`luxuria`), which absorbs attention in bodily pleasures *per se* and dulls the `SensusSpiritualis` *per accidens* (`IP-0463`, `IP-0464`). -/
def clause_q46_a3 (M : II_II_Q46_DeCaritateState) : Prop :=
  (M.ip.ip_0463_hebetatio_sensus_spiritualis_et_connaturalitas →
   M.ip.ip_0464_luxuria_absorbens_animum_et_filia_stultitiae →
    M.stultitiaPeccatumExHebetationeSensusSpiritualis ∧
    M.luxuriaImmergitSensumInTerrena ∧
    M.stultitiaEstFiliaLuxuriae ∧
    ¬ M.stultitiaPrincipaliterFiliaIrae ∧
    M.luxuriaAbsorbetAnimumModus = .perSe ∧
    M.hebetatioAdSpiritualiaModus = .perAccidens ∧
    M.estFiliaVitiiCapitalis .luxuria ∧
    ¬ M.estFiliaVitiiCapitalis .ira ∧
    M.distSensusEtPotentia.idemRe .sensusSpiritualis .potentiaRationalis ∧
    M.distSensusEtPotentia.differensRatione .sensusSpiritualis .potentiaRationalis) ∧
  disputatio_q46_a3 M

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/--
@provenance st_id="II-II.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "SensusSpiritualis", "Peccatum", "Luxuria", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding Aquinas's core doctrines across all 3 articles of ST II-II, q. 46 together with explicit ImplicitPremises (IP-0461..IP-0464) and Disputatio soundness (including non-bijective II-II.q46.a2)."
-/
def RespondeoBody (M : II_II_Q46_DeCaritateState) : Prop :=
  allNonPhysicalIP M.ip ∧
  clause_q46_a1 M ∧
  clause_q46_a2 M ∧
  clause_q46_a3 M

/-! ### Per-Article Adjudicated Theorems (All 3 Articles) -/

/--
@provenance st_id="II-II.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "Fatuitas", "Esse", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "Folly (stultitia, named from stupor in judging the highest cause and ultimate end of Esse, distinct from natural privation fatuitas) is directly contrary to wisdom simpliciter, whereas worldly wisdom is wisdom only secundum quid and folly before God (IP-0461). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_II_II_q46_a1 (M : II_II_Q46_DeCaritateState) (hB : RespondeoBody M) :
    M.stultitiaSumiturAStuporeSensus ∧
    M.stultitiaDiffertAFatuitate ∧
    M.stultitiaOpponiturSapientiaeSimpliciter ∧
    M.sapientiaMundiEstStultitiaApudDeum ∧
    M.contrarietasCircaCausamAltissimam ∧
    M.ordoModalis.possibile M.stultitiaOpponiturSapientiaeSimpliciter ∧
    ¬ M.qualSapientiaEtStultitia.simpliciter .sapientiaHuiusMundi ∧
    M.qualSapientiaEtStultitia.secundumQuid ratio_SecundumQuidSapientiaMundi .sapientiaHuiusMundi ∧
    disputatio_q46_a1 M := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1
  have ⟨hStup, hFat, hOpp, hMund, hCaus, hConv, hNSimp, hSec⟩ := hCore hIP
  have hBridge := M.ip.bridge_ip_0461_simpliciter_et_secundum_quid hIP
  have hQual := hBridge.1 M.qualSapientiaEtStultitia .sapientiaHuiusMundi
    ratio_SecundumQuidSapientiaMundi hNSimp hSec
  have hPoss := hBridge.2 M.ordoModalis M.stultitiaOpponiturSapientiaeSimpliciter hConv
  exact ⟨hStup, hFat, hOpp, hMund, hCaus, hPoss, hQual.1, hQual.2, hDisp⟩

/--
@provenance st_id="II-II.q46.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Peccatum", "SensusSpiritualis", "Esse", "ActusHumanus", "ActusHominis", "IdemRe", "DifferensRatione", "NecessariumExSuppositione", "Possibile"]
@english_summary "Folly arising solely from natural bodily indisposition (ActusHominis) is not a sin, whereas folly contracted voluntarily in its cause by turning away from divine truth and plunging one's SensusSpiritualis into earthly things (ActusHumanus) is a sin against a divine precept without destroying radical rational power simpliciter (IP-0462, IP-0463). Non-bijective Disputatio: 3 OBJ, 1 SC, 2 RES [RES_1->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_3:REFUTED_PREMISE] with DirectResp on OBJ_1."
-/
theorem thm_II_II_q46_a2 (M : II_II_Q46_DeCaritateState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    M.stultitiaImportatStuporemCircaFinemUltimum ∧
    ¬ M.stultitiaExIndispositioneNaturaliEstPeccatum ∧
    M.stultitiaVoluntariaEstPeccatum ∧
    M.stultitiaVoluntariaInCausa ∧
    M.stultitiaPeccatumContraPraeceptumDivinum ∧
    M.lexDivina.estOrdinatioRationis ∧
    M.lexDivina.adBonumCommune ∧
    M.genusActusStultitiaePeccati = .actusHumanus ∧
    M.genusActusStultitiaeNaturalis = .actusHominis ∧
    M.genusActusStultitiaePeccati ≠ M.genusActusStultitiaeNaturalis ∧
    M.sensusSpiritualisHebetaturSecundumQuid ∧
    ¬ M.estPeccatumSecundumOriginen .exIndispositioneNaturali ∧
    M.estPeccatumSecundumOriginen .voluntariePerImmersionemTerrenam ∧
    M.ordoModalis.possibile M.stultitiaVoluntariaInCausa ∧
    M.distSensusEtPotentia.idemRe .sensusSpiritualis .potentiaRationalis ∧
    M.distSensusEtPotentia.differensRatione .sensusSpiritualis .potentiaRationalis ∧
    (∃ (D : DistinctioReEtRatione (Esse RegestumLogicum)),
      D.idemRe ⟨.S3_ACTION_LAW_VIRTUE⟩ ⟨.S3_ACTION_LAW_VIRTUE⟩ ∧
      D.differensRatione ⟨.S3_ACTION_LAW_VIRTUE⟩ ⟨.S1_METAPHYSICS⟩) ∧
    disputatio_q46_a2 M := by
  have hIP2 := hB.1.2.1
  have hIP3 := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1
  have ⟨hFin, hNat, hVol, hInCausa, hPrae, hLex, hGP, hGN, hHeb, hONat, hOVol, hSupp, _, _, hId, hDiff⟩ :=
    hCore hIP2 hIP3
  have hBridge2 := M.ip.bridge_ip_0462_actus_humanus_et_lex hIP2
  have hBridge3 := M.ip.bridge_ip_0463_sensus_spiritualis_et_distinctio hIP3
  have hLexProps := hBridge2.2 M.lexDivina hLex
  have hPoss := hBridge3.2 M.ordoModalis M.stultitiaVoluntariaInCausa hSupp
  refine ⟨hBridge2.1, hFin, hNat, hVol, hInCausa, hPrae, hLexProps.1, hLexProps.2,
          hGP, hGN, ?_, hHeb, hONat, hOVol, hPoss, hId, hDiff, hBridge3.1, hDisp⟩
  rw [hGP, hGN]
  exact hBridge2.1

/--
@provenance st_id="II-II.q46.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Luxuria", "SensusSpiritualis", "Esse", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Sinful folly arises from dulling of the SensusSpiritualis; because lust (luxuria) pursues the greatest bodily pleasures per se and plunges human sense into earthly things, rendering the mind inept for spiritual judgment per accidens, folly is properly a daughter of lust rather than principally of anger (IP-0463, IP-0464). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q46_a3 (M : II_II_Q46_DeCaritateState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.stultitiaPeccatumExHebetationeSensusSpiritualis ∧
    M.luxuriaImmergitSensumInTerrena ∧
    M.stultitiaEstFiliaLuxuriae ∧
    ¬ M.stultitiaPrincipaliterFiliaIrae ∧
    M.luxuriaAbsorbetAnimumModus = .perSe ∧
    M.hebetatioAdSpiritualiaModus = .perAccidens ∧
    M.luxuriaAbsorbetAnimumModus ≠ M.hebetatioAdSpiritualiaModus ∧
    M.estFiliaVitiiCapitalis .luxuria ∧
    ¬ M.estFiliaVitiiCapitalis .ira ∧
    M.distSensusEtPotentia.idemRe .sensusSpiritualis .potentiaRationalis ∧
    M.distSensusEtPotentia.differensRatione .sensusSpiritualis .potentiaRationalis ∧
    disputatio_q46_a3 M := by
  have hIP3 := hB.1.2.2.1
  have hIP4 := hB.1.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2
  have ⟨hHeb, hImm, hFilLux, hNIra, hModLux, hModHeb, hCapLux, hNCapIra, hId, hDiff⟩ :=
    hCore hIP3 hIP4
  have hBridge4 := M.ip.bridge_ip_0464_causalitas_luxuriae hIP4
  have hDist := hBridge4.2 M.distSensusEtPotentia .sensusSpiritualis .potentiaRationalis hId hDiff
  refine ⟨hBridge4.1, hHeb, hImm, hFilLux, hNIra, hModLux, hModHeb, ?_, hCapLux, hNCapIra,
          hDist.1, hDist.2, hDisp⟩
  rw [hModLux, hModHeb]
  exact hBridge4.1

/-! ### Explicit Non-Bijective *Disputatio* Landmark (`II-II.q46.a2`) -/

/--
@provenance st_id="II-II.q46.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Peccatum", "SensusSpiritualis"]
@english_summary "Non-bijective Disputatio theorem for II-II.q46.a2 certifying 3 OBJ, 1 SC, 2 RES (numResponsiones < numObiectiones), RES_1->OBJ_2 (DISTINGUISHED_SECUNDUM_QUID), RES_2->OBJ_3 (REFUTED_PREMISE), and DirectRespondeo addressing OBJ_1."
-/
theorem disputatio_II_II_q46_a2_non_bijective
    (M : II_II_Q46_DeCaritateState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q46_a2 ∧
    M.numObiectiones id_II_II_q46_a2 = 3 ∧
    M.numSedContra id_II_II_q46_a2 = 1 ∧
    M.numResponsiones id_II_II_q46_a2 = 2 ∧
    M.numResponsiones id_II_II_q46_a2 < M.numObiectiones id_II_II_q46_a2 ∧
    M.directeResponsus id_II_II_q46_a2 1 ∧
    M.resolvit id_II_II_q46_a2 1 2 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q46_a2 2 3 .refutedPremise := by
  have hDisp := hB.2.2.1.2
  rcases hDisp with ⟨hNB, hObj, hSC, hRes, hD1, hR12, hR23⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hD1, hR12, hR23⟩
  omega

/-! ### Constructive Consistency & Mutant-Refutation Witnesses -/

private def canonicalWitness : II_II_Q46_DeCaritateState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  lexDivina := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun l => l = .sapientiaDonaSpiritus
  }
  qualSapientiaEtStultitia := {
    simpliciter := fun l => l = .sapientiaDonaSpiritus
    secundumQuid := fun r l => r = ratio_SecundumQuidSapientiaMundi ∧ l = .sapientiaHuiusMundi
  }
  qualHebetatioSensus := {
    simpliciter := fun _ => False
    secundumQuid := fun r l => r = ratio_QuoadHebetationemSensus ∧ l = .sensusSpiritualis
  }
  distSensusEtPotentia := {
    idemRe := fun a b =>
      (a = .sensusSpiritualis ∧ b = .potentiaRationalis) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  stultitiaSumiturAStuporeSensus := True
  stultitiaDiffertAFatuitate := True
  stultitiaOpponiturSapientiaeSimpliciter := True
  sapientiaMundiEstStultitiaApudDeum := True
  contrarietasCircaCausamAltissimam := True
  stultitiaImportatStuporemCircaFinemUltimum := True
  stultitiaExIndispositioneNaturaliEstPeccatum := False
  stultitiaVoluntariaEstPeccatum := True
  stultitiaVoluntariaInCausa := True
  stultitiaPeccatumContraPraeceptumDivinum := True
  genusActusStultitiaePeccati := .actusHumanus
  genusActusStultitiaeNaturalis := .actusHominis
  sensusSpiritualisHebetaturSecundumQuid := True
  estPeccatumSecundumOriginen := fun o => o = .voluntariePerImmersionemTerrenam
  stultitiaPeccatumExHebetationeSensusSpiritualis := True
  luxuriaImmergitSensumInTerrena := True
  stultitiaEstFiliaLuxuriae := True
  stultitiaPrincipaliterFiliaIrae := False
  luxuriaAbsorbetAnimumModus := .perSe
  hebetatioAdSpiritualiaModus := .perAccidens
  estFiliaVitiiCapitalis := fun v => v = .luxuria
  numObiectiones := fun aid => if aid = id_II_II_q46_a1 then 4 else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q46_a1 then 4
    else if aid = id_II_II_q46_a2 then 2
    else 3
  resolvit := fun aid res obj mode =>
    if aid = id_II_II_q46_a1 then
      ((res = 1 ∧ obj = 1) ∨ (res = 2 ∧ obj = 2) ∨ (res = 3 ∧ obj = 3)) ∧ mode = .refutedPremise ∨
      (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid)
    else if aid = id_II_II_q46_a2 then
      (res = 1 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise)
    else
      ((res = 1 ∧ obj = 1) ∨ (res = 2 ∧ obj = 2) ∨ (res = 3 ∧ obj = 3)) ∧ mode = .refutedPremise
  directeResponsus := fun aid obj => aid = id_II_II_q46_a2 ∧ obj = 1
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q46_a2

/--
@provenance st_id="II-II.q46.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "Luxuria", "Peccatum"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q46_DeCaritateState, RespondeoBody M := by
  refine ⟨canonicalWitness, defaultIP_all_hold, ?_⟩
  simp [canonicalWitness, clause_q46_a1, clause_q46_a2, clause_q46_a3,
        disputatio_q46_a1, disputatio_q46_a2, disputatio_q46_a3,
        id_II_II_q46_a1, id_II_II_q46_a2, id_II_II_q46_a3,
        ratio_SecundumQuidSapientiaMundi, ratio_QuoadHebetationemSensus,
        estLexVera]

/--
@provenance st_id="II-II.q46.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "Peccatum", "Luxuria", "Ira"]
@english_summary "Non-vacuity witness demonstrating representative counterfeit mutants (denying folly opposes wisdom, making natural indisposition a sin, or making folly principally a daughter of anger) cleanly violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q46_DeCaritateState, ¬ M.stultitiaOpponiturSapientiaeSimpliciter ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q46_DeCaritateState, M.stultitiaExIndispositioneNaturaliEstPeccatum ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q46_DeCaritateState, ¬ M.stultitiaEstFiliaLuxuriae ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with stultitiaOpponiturSapientiaeSimpliciter := False }, id, ?_⟩,
          ⟨{ canonicalWitness with stultitiaExIndispositioneNaturaliEstPeccatum := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with stultitiaEstFiliaLuxuriae := False }, id, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q46_a1 _ hB).2.2.1
  · intro hB
    exact (thm_II_II_q46_a2 _ hB).2.2.1 trivial
  · intro hB
    exact (thm_II_II_q46_a3 _ hB).2.2.2.1

end FormalSumma.Adjudicated.II_II_Q46_DeCaritate
