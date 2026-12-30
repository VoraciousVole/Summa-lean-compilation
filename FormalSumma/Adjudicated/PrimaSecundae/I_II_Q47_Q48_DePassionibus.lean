import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q47_Q48_DePassionibus

/-!
@provenance st_id="I-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "AnalogiaEntis", "ActusHumanus", "ActusHominis", "Conveniens", "Possibile", "Esse"]
@english_summary "Adjudicated Lean 4 formalization of cluster I_II_Q47_Q48_DePassionibus (8 articles, ST I-II qq. 47-48: De causa effectiva irae et de effectibus irae) over an open carrier state with explicit IP-0471..IP-0474 bridge premises and explicit representation of all three non-bijective Disputatio articles (I-II.q47.a3, I-II.q47.a4, I-II.q48.a4)."
-/

namespace FormalSumma.Adjudicated.I_II_Q47_Q48_DePassionibus

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q47_Q48_DePassionibus

/-! ## Adjudicated Cluster Vocabulary (`ST I-II, qq. 47-48`) -/

/-- Canonical identifiers for all 8 articles in cluster `I_II_Q47_Q48_DePassionibus`. -/
inductive ArticulusCluster where
  | I_II_q47_a1
  | I_II_q47_a2
  | I_II_q47_a3
  | I_II_q47_a4
  | I_II_q48_a1
  | I_II_q48_a2
  | I_II_q48_a3
  | I_II_q48_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_II_q47_a1 => ⟨"I-II.q47.a1"⟩
  | .I_II_q47_a2 => ⟨"I-II.q47.a2"⟩
  | .I_II_q47_a3 => ⟨"I-II.q47.a3"⟩
  | .I_II_q47_a4 => ⟨"I-II.q47.a4"⟩
  | .I_II_q48_a1 => ⟨"I-II.q48.a1"⟩
  | .I_II_q48_a2 => ⟨"I-II.q48.a2"⟩
  | .I_II_q48_a3 => ⟨"I-II.q48.a3"⟩
  | .I_II_q48_a4 => ⟨"I-II.q48.a4"⟩

/-- Structural loci within an article's Scholastic *Disputatio* (including `respondeo` for `DirectResp`). -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | sc1
  | res1
  | res2
  | res3
  | res4
  | respondeo
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each many-to-many *Disputatio* edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeoResolution
  deriving DecidableEq, Repr

/-- Three-objection finite index for non-bijective articles `I-II.q47.a3`, `I-II.q47.a4`, and `I-II.q48.a4`. -/
inductive Obj3 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Two-reply finite index for non-bijective articles `I-II.q47.a3`, `I-II.q47.a4`, and `I-II.q48.a4`. -/
inductive Res2 where
  | res1
  | res2
  deriving DecidableEq, Repr

/-- Canonical non-surjective reply map for `I-II.q47.a3` (`RES_1->OBJ_2`, `RES_2->OBJ_3`, `DirectResp: OBJ_1`). -/
def disputatioTarget_q47_a3 : Res2 → Obj3
  | .res1 => .obj2
  | .res2 => .obj3

/-- Canonical non-surjective reply map for `I-II.q47.a4` (`RES_1->OBJ_2`, `RES_2->OBJ_3`, `DirectResp: OBJ_1`). -/
def disputatioTarget_q47_a4 : Res2 → Obj3
  | .res1 => .obj2
  | .res2 => .obj3

/-- Canonical non-surjective reply map for `I-II.q48.a4` (`RES_1->OBJ_1`, `RES_2->OBJ_3`, `DirectResp: OBJ_2`). -/
def disputatioTarget_q48_a4 : Res2 → Obj3
  | .res1 => .obj1
  | .res2 => .obj3

/-- Structural witness proving all three `[NON-BIJ]` articles (`I-II.q47.a3`, `I-II.q47.a4`, `I-II.q48.a4`) have non-surjective `RES → OBJ` maps. -/
theorem disputatio_non_bijective_witnesses :
    ¬ Function.Surjective disputatioTarget_q47_a3 ∧
    ¬ Function.Surjective disputatioTarget_q47_a4 ∧
    ¬ Function.Surjective disputatioTarget_q48_a4 := by
  refine ⟨?_, ?_, ?_⟩
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj1
    cases r <;> cases hr
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj1
    cases r <;> cases hr
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj2
    cases r <;> cases hr

/-- Respects (`secundumQuid`) under which an injury is done against the angry subject (`ST I-II, q. 47, a. 1`). -/
inductive RespectusIniuriae where
  | directeInIrascentem
  | inConiunctosUtAlterIpse
  | damnumAbsqueIniuria
  deriving DecidableEq, Repr

/-- Aristotle's three species of slight (*parvipensio*) to which all motives of anger reduce (`ST I-II, q. 47, a. 2`). -/
inductive SpeciesParvipensionis where
  | despectus
  | epereasmus
  | contumelia
  deriving DecidableEq, Repr

/-- Twofold consideration of the cause of anger on the part of the angry subject (`ST I-II, q. 47, a. 3`). -/
inductive ModusCausaeIraeInIrascente where
  | exParteMotiviExcellentia
  | exParteSubiectiDefectus
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for the offender's defect increasing or mitigating anger (`ST I-II, q. 47, a. 4`). -/
inductive RespectusDefectusOffendentis where
  | augetIndignamDespectionem
  | excluditParvipensionemMovetMisericordiam
  deriving DecidableEq, Repr

/-- Modes of delight caused by anger (`ST I-II, q. 48, a. 1`). -/
inductive ModusDelectationisIrae where
  | spesEtCogitatioVindictaeMixta
  | vindictaCompletaAbsqueTristitia
  deriving DecidableEq, Repr

/-- Analogical grades of appetite tending vehemently against resistance (`ST I-II, q. 48, a. 2`). -/
inductive GradusAppetitusFervoris where
  | appetitusNaturalis
  | appetitusSensitivusContraObstaculum
  deriving DecidableEq, Repr

/-- Distinction between the intellect's inorganic proper act and its organic sensitive execution (`ST I-II, q. 48, a. 3`). -/
inductive ModusActusRationis where
  | actusPropriusSineOrgano
  | executioPerViresSensitivasOrganicas
  deriving DecidableEq, Repr

/-- Ways anger relates to speech and silence (`ST I-II, q. 48, a. 4`). -/
inductive ModusTaciturnitatisIrae where
  | exIudicioRationisCoercitivo
  | exImpedimentoOrganorumLocutionis
  | effusioInClamoremIncoercita
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State (`I_II_Q47_Q48_DePassionibusState`) -/

/--
@provenance st_id="I-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "ActusHumanus", "ActusHominis", "Conveniens", "Possibile"]
@english_summary "Open, universe-free carrier state for cluster I_II_Q47_Q48_DePassionibus (ST I-II, qq. 47-48, 8 articles). All doctrinal claims are explicit Prop fields alongside ip, modalis, QualifiedPred operators, and non-bijective Disputatio structures so a separate Verifier can instantiate Ω₀ directly and flip individual fields for counterfeit-satisfiable mutants."
-/
structure I_II_Q47_Q48_DePassionibusState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0471`..`IP-0474`). -/
  ip : ImplicitPremisesI_II_Q47_Q48_DePassionibus
  /-- Three-tier Thomistic modality over propositions. -/
  modalis : OrdoModalis
  /-- Conceptual distinction between intellect's proper act and organic sensitive execution. -/
  distinctioActusRationis : DistinctioReEtRatione Ratio
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  /-- Explicit non-bijective reply map and direct-respondeo predicates for `I-II.q47.a3`. -/
  target_q47_a3     : Res2 → Obj3
  directResp_q47_a3 : Obj3 → Prop
  /-- Explicit non-bijective reply map and direct-respondeo predicates for `I-II.q47.a4`. -/
  target_q47_a4     : Res2 → Obj3
  directResp_q47_a4 : Obj3 → Prop
  /-- Explicit non-bijective reply map and direct-respondeo predicates for `I-II.q48.a4`. -/
  target_q48_a4     : Res2 → Obj3
  directResp_q48_a4 : Obj3 → Prop

  /-- QualifiedPred separating direct personal injury from *secundum quid* injury in united persons (`q47.a1`). -/
  iniuriaContraIrascentemQual : QualifiedPred Unit RespectusIniuriae
  /-- QualifiedPred separating *secundum quid* causality of excellence vs. defect in the angry person (`q47.a3`). -/
  causaIraeInIrascenteQual : QualifiedPred Unit ModusCausaeIraeInIrascente
  /-- QualifiedPred separating aggravation via *indigna despectio* from mitigation via helplessness (`q47.a4`). -/
  defectusOffendentisAugmentatQual : QualifiedPred Unit RespectusDefectusOffendentis
  /-- QualifiedPred separating mixed *secundum quid* delight in anger from unmixed delight *simpliciter* (`q48.a1`). -/
  delectatioExIraQual : QualifiedPred Unit ModusDelectationisIrae

  -- Question 47: De causa effectiva irae (`I-II.q47.a1`–`a4`)
  iraEstAppetitusNocendiSubRationeVindictae               : Prop
  vindictaPraesupponitIniuriam                             : Prop
  motivumIraeSemperContraIrascentemVelConiunctos           : Prop
  damnumAbsquePertinentiaAdIrascentemMovetIram             : Prop

  omnesCausaeIraeReducunturAdParvipensionem                : Prop
  speciesParvipensionisReducuntMotivum                     : SpeciesParvipensionis → Prop
  iniuriaExDeliberatoActuHumanoImplicatDespectum           : Prop
  nocumentumPerAccidensVelIgnorantiamSineDespectuExcusat   : Prop
  nocumentumAbsqueParvipensionePerSeProvocatIram           : Prop

  causaIraeInIrascenteDuplex                               : ModusCausaeIraeInIrascente → Prop
  excellentiaFacitAdIramExParteMotivi                      : Prop
  defectusFacitAdIramExParteSubiecti                       : Prop
  excellentiaEstSolaCausaIraeInIrascente                   : Prop

  indignaDespectioMaximeProvocatIram                       : Prop
  defectusInOffendenteAugetIndignamDespectionem            : Prop
  defectusExcludensParvipensionemMitigatIramVelMisericordiam : Prop
  defectusInOffendenteSemperSimpliciterAugetIram           : Prop

  -- Question 48: De effectibus irae (`I-II.q48.a1`–`a4`)
  delectatioEstMedicinaContraTristitiam                    : Prop
  iraCumTristitiaExIniuriaEtSpeVindictae                   : Prop
  spesVindictaeEtCogitatioCausantDelectationemSecundumQuid : Prop
  iraCausatDelectationemPuramSimpliciter                   : Prop

  transmutatioCorporalisProportionaturMotuiAppetitus       : Prop
  appetitusFortiusTenditContraResistens                    : GradusAppetitusFervoris → Prop
  iraMaximeCausatFervoremInCorde                           : Prop
  iraCausatFrigiditatemCordisUtTimor                       : Prop

  mensNonUtiturOrganoCorporaliInActuProprio                : Prop
  ratioIndigetViribusSensitivisOrganisAdExecutionem        : Prop
  perturbatioCorporalisImpeditRationemPerAccidens          : Prop
  iraMaximeImpeditRationisUsum                             : Prop
  ratioImpediturAbIraPerSeSineOrganoSensitivo              : Prop

  iraEtSequensRationemEtImpediensRationem                  : Prop
  taciturnitasExIudicioRationisCoercitivo                  : Prop
  taciturnitasExImpedimentoOrganorumLocutionis             : Prop
  iraIncoercitaEffunditurInClamorem                        : Prop
  iraSemperImpeditOmnemLocutionemSineExceptione            : Prop

/-! ## Shared *Disputatio* & Implicit-Premise Helpers -/

/-- Bundle of all four core Scholastic/Aristotelian/Patristic bridge premises (`IP-0471`..`IP-0474`). -/
def allCoreIP (ip : ImplicitPremisesI_II_Q47_Q48_DePassionibus) : Prop :=
  ip.ip_0471_obiectum_irae_iniuria_et_reductio_ad_parvipensionem ∧
  ip.ip_0472_habitudo_excellentiae_et_defectus_secundum_quid ∧
  ip.ip_0473_delectatio_mixta_et_proportio_transmutationis_corporalis ∧
  ip.ip_0474_organa_sensitiva_impedimentum_rationis_et_taciturnitas

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q47_Q48_DePassionibusState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-! ## Per-Article Doctrinal Clauses (`ST I-II, qq. 47-48`) -/

/-- `I-II.q47.a1`: motive of anger is always something done against the angry subject (directly or *secundum quid* in united persons). -/
def clause_q47_a1 (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  (M.ip.ip_0471_obiectum_irae_iniuria_et_reductio_ad_parvipensionem →
    M.iraEstAppetitusNocendiSubRationeVindictae ∧
    M.vindictaPraesupponitIniuriam ∧
    M.motivumIraeSemperContraIrascentemVelConiunctos) ∧
  M.iniuriaContraIrascentemQual.simpliciter () ∧
  M.iniuriaContraIrascentemQual.secundumQuid .inConiunctosUtAlterIpse () ∧
  ¬ M.damnumAbsquePertinentiaAdIrascentemMovetIram ∧
  M.disputatioEdge ⟨"I-II.q47.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q47.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q47.a1"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q47.a1"⟩ .res4 .obj4 .refutedPremise

/-- `I-II.q47.a2`: every motive of anger reduces to slight (*parvipensio*): *despectus*, *epereasmus*, or *contumelia*. -/
def clause_q47_a2 (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  (M.ip.ip_0471_obiectum_irae_iniuria_et_reductio_ad_parvipensionem →
    M.omnesCausaeIraeReducunturAdParvipensionem ∧
    M.iniuriaExDeliberatoActuHumanoImplicatDespectum ∧
    M.nocumentumPerAccidensVelIgnorantiamSineDespectuExcusat) ∧
  (∀ s : SpeciesParvipensionis, M.speciesParvipensionisReducuntMotivum s) ∧
  ¬ M.nocumentumAbsqueParvipensionePerSeProvocatIram ∧
  M.disputatioEdge ⟨"I-II.q47.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q47.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q47.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q47.a3` [NON-BIJ]: excellence causes anger *ex parte motivi*; defect disposes *ex parte subiecti* (`DirectResp:OBJ_1`). -/
def clause_q47_a3 (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  (M.ip.ip_0472_habitudo_excellentiae_et_defectus_secundum_quid →
    M.excellentiaFacitAdIramExParteMotivi ∧
    M.defectusFacitAdIramExParteSubiecti) ∧
  M.causaIraeInIrascenteDuplex .exParteMotiviExcellentia ∧
  M.causaIraeInIrascenteDuplex .exParteSubiectiDefectus ∧
  ¬ M.causaIraeInIrascenteQual.simpliciter () ∧
  M.causaIraeInIrascenteQual.secundumQuid .exParteMotiviExcellentia () ∧
  M.causaIraeInIrascenteQual.secundumQuid .exParteSubiectiDefectus () ∧
  ¬ M.excellentiaEstSolaCausaIraeInIrascente ∧
  M.target_q47_a3 = disputatioTarget_q47_a3 ∧
  M.directResp_q47_a3 .obj1 ∧
  M.disputatioEdge ⟨"I-II.q47.a3"⟩ .respondeo .obj1 .directRespondeoResolution ∧
  M.disputatioEdge ⟨"I-II.q47.a3"⟩ .res1 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q47.a3"⟩ .res2 .obj3 .refutedPremise

/-- `I-II.q47.a4` [NON-BIJ]: offender's defect increases anger *secundum quid* by heightening *indigna despectio*, yet mitigates when removing slight (`DirectResp:OBJ_1`). -/
def clause_q47_a4 (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  (M.ip.ip_0472_habitudo_excellentiae_et_defectus_secundum_quid →
    M.indignaDespectioMaximeProvocatIram ∧
    M.defectusInOffendenteAugetIndignamDespectionem ∧
    M.defectusExcludensParvipensionemMitigatIramVelMisericordiam) ∧
  ¬ M.defectusOffendentisAugmentatQual.simpliciter () ∧
  M.defectusOffendentisAugmentatQual.secundumQuid .augetIndignamDespectionem () ∧
  ¬ M.defectusOffendentisAugmentatQual.secundumQuid .excluditParvipensionemMovetMisericordiam () ∧
  ¬ M.defectusInOffendenteSemperSimpliciterAugetIram ∧
  M.target_q47_a4 = disputatioTarget_q47_a4 ∧
  M.directResp_q47_a4 .obj1 ∧
  M.disputatioEdge ⟨"I-II.q47.a4"⟩ .respondeo .obj1 .directRespondeoResolution ∧
  M.disputatioEdge ⟨"I-II.q47.a4"⟩ .res1 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q47.a4"⟩ .res2 .obj3 .refutedPremise

/-- `I-II.q48.a1`: anger causes mixed *secundum quid* delight as a remedy against sorrow via the hope and thought of vengeance. -/
def clause_q48_a1 (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  (M.ip.ip_0473_delectatio_mixta_et_proportio_transmutationis_corporalis →
    M.delectatioEstMedicinaContraTristitiam ∧
    M.iraCumTristitiaExIniuriaEtSpeVindictae ∧
    M.spesVindictaeEtCogitatioCausantDelectationemSecundumQuid) ∧
  M.modalis.conveniens M.spesVindictaeEtCogitatioCausantDelectationemSecundumQuid ∧
  ¬ M.delectatioExIraQual.simpliciter () ∧
  M.delectatioExIraQual.secundumQuid .spesEtCogitatioVindictaeMixta () ∧
  ¬ M.iraCausatDelectationemPuramSimpliciter ∧
  disputatio_3obj_refuted M "I-II.q48.a1"

/-- `I-II.q48.a2`: because bodily transmutation is proportionate to appetitive movement, anger above all causes fervor in the heart. -/
def clause_q48_a2 (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  (M.ip.ip_0473_delectatio_mixta_et_proportio_transmutationis_corporalis →
    M.transmutatioCorporalisProportionaturMotuiAppetitus ∧
    M.iraMaximeCausatFervoremInCorde) ∧
  M.appetitusFortiusTenditContraResistens .appetitusNaturalis ∧
  M.appetitusFortiusTenditContraResistens .appetitusSensitivusContraObstaculum ∧
  ¬ M.iraCausatFrigiditatemCordisUtTimor ∧
  disputatio_3obj_refuted M "I-II.q48.a2"

/-- `I-II.q48.a3`: intellect needs no organ for its proper act, yet depends on organic sensitive powers hindered *per accidens* by anger's perturbation. -/
def clause_q48_a3 (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  (M.ip.ip_0474_organa_sensitiva_impedimentum_rationis_et_taciturnitas →
    M.mensNonUtiturOrganoCorporaliInActuProprio ∧
    M.ratioIndigetViribusSensitivisOrganisAdExecutionem ∧
    M.perturbatioCorporalisImpeditRationemPerAccidens ∧
    M.iraMaximeImpeditRationisUsum) ∧
  M.distinctioActusRationis.idemRe ⟨"actusRationisHumanus"⟩ ⟨"operatioCompositi"⟩ ∧
  M.distinctioActusRationis.differensRatione ⟨"actusPropriusSineOrgano"⟩ ⟨"executioSensitivaOrganica"⟩ ∧
  ¬ M.ratioImpediturAbIraPerSeSineOrganoSensitivo ∧
  disputatio_3obj_refuted M "I-II.q48.a3"

/-- `I-II.q48.a4` [NON-BIJ]: anger causes taciturnity either by reason's restraint or by organic impediment of speech (`DirectResp:OBJ_2`). -/
def clause_q48_a4 (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  (M.ip.ip_0474_organa_sensitiva_impedimentum_rationis_et_taciturnitas →
    M.iraEtSequensRationemEtImpediensRationem ∧
    M.taciturnitasExIudicioRationisCoercitivo ∧
    M.taciturnitasExImpedimentoOrganorumLocutionis) ∧
  M.iraIncoercitaEffunditurInClamorem ∧
  ¬ M.iraSemperImpeditOmnemLocutionemSineExceptione ∧
  M.target_q48_a4 = disputatioTarget_q48_a4 ∧
  M.directResp_q48_a4 .obj2 ∧
  M.disputatioEdge ⟨"I-II.q48.a4"⟩ .respondeo .obj2 .directRespondeoResolution ∧
  M.disputatioEdge ⟨"I-II.q48.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q48.a4"⟩ .res2 .obj3 .refutedPremise

/-! ## Question-Level Sub-Bodies & Master `RespondeoBody` -/

/-- Conjunction of `ST I-II, q. 47` (`aa. 1-4`, *De causa effectiva irae*). -/
def BodyQ47 (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  clause_q47_a1 M ∧ clause_q47_a2 M ∧ clause_q47_a3 M ∧ clause_q47_a4 M

/-- Conjunction of `ST I-II, q. 48` (`aa. 1-4`, *De effectibus irae*). -/
def BodyQ48 (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  clause_q48_a1 M ∧ clause_q48_a2 M ∧ clause_q48_a3 M ∧ clause_q48_a4 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 8 articles of
`ST I-II, qq. 47-48`, all three non-bijective *Disputatio* structures (`I-II.q47.a3`,
`I-II.q47.a4`, `I-II.q48.a4`), and explicit `IP-0471`..`IP-0474` bridge premises while
keeping 13th-century `PhysicalCosmology` modularly detached. Flipping any doctrinal
conjunct produces a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  allCoreIP M.ip ∧ BodyQ47 M ∧ BodyQ48 M

/-! ## Question 47: De causa effectiva irae (`I-II.q47.a1` – `I-II.q47.a4`) -/

/--
@provenance st_id="I-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Ratio", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "Because anger is the desire to hurt another under the ratio of just vengeance and vengeance presupposes an antecedent injury (IP-0471), the motive of anger is always something done against the angry subject—either directly in himself (simpliciter) or secundum quid in persons or goods united to him as alter ipse, never unrelated harm. [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q47_a1 (M : I_II_Q47_Q48_DePassionibusState) (hB : RespondeoBody M) :
    M.iraEstAppetitusNocendiSubRationeVindictae ∧
    M.vindictaPraesupponitIniuriam ∧
    M.motivumIraeSemperContraIrascentemVelConiunctos ∧
    M.iniuriaContraIrascentemQual.simpliciter () ∧
    M.iniuriaContraIrascentemQual.secundumQuid .inConiunctosUtAlterIpse () ∧
    ¬ M.damnumAbsquePertinentiaAdIrascentemMovetIram ∧
    M.disputatioEdge ⟨"I-II.q47.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q47.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q47.a1"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q47.a1"⟩ .res4 .obj4 .refutedPremise := by
  have ⟨⟨hIP1, _, _, _⟩, ⟨⟨hBridge, hSimp, hSec, hNotUnrel, hR1, hR2, hR3, hR4⟩, _, _, _⟩, _⟩ := hB
  have ⟨hApp, hVind, hSemper⟩ := hBridge hIP1
  exact ⟨hApp, hVind, hSemper, hSimp, hSec, hNotUnrel, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I-II.q47.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio", "ActusHumanus", "ActusHominis", "PerSe", "PerAccidens", "SecundumQuid"]
@english_summary "All motives of anger reduce to slight (parvipensio) in its three Aristotelian species (despectus, epereasmus, contumelia): deliberate injury (actus humanus) implies contempt (IP-0471), whereas purely accidental or involuntary harm (per accidens / actus hominis) without slight excuses from anger. [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q47_a2 (M : I_II_Q47_Q48_DePassionibusState) (hB : RespondeoBody M) :
    M.omnesCausaeIraeReducunturAdParvipensionem ∧
    (∀ s : SpeciesParvipensionis, M.speciesParvipensionisReducuntMotivum s) ∧
    M.iniuriaExDeliberatoActuHumanoImplicatDespectum ∧
    M.nocumentumPerAccidensVelIgnorantiamSineDespectuExcusat ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    ¬ M.nocumentumAbsqueParvipensionePerSeProvocatIram ∧
    M.disputatioEdge ⟨"I-II.q47.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q47.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q47.a2"⟩ .res3 .obj3 .refutedPremise := by
  have ⟨⟨hIP1, _, _, _⟩, ⟨_, ⟨hBridge, hSpecies, hNotAbsque, hR1, hR2, hR3⟩, _, _⟩, _⟩ := hB
  have ⟨hRed, hDelib, hExc⟩ := hBridge hIP1
  have ⟨hActusNeq, hCausNeq, _⟩ := M.ip.bridge_ip_0471_iniuria_et_parvipensio hIP1
  exact ⟨hRed, hSpecies, hDelib, hExc, hActusNeq, hCausNeq, hNotAbsque, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q47.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "In the angry agent, excellence (excellentia) disposes to ready anger ex parte motivi by magnifying any unmerited slight (IP-0472), whereas defect (defectus) disposes ex parte subiecti by increasing pain and vulnerability. Non-bijective Disputatio: 2 RES (RES_1->OBJ_2:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE), DirectResp:OBJ_1."
-/
theorem thm_I_II_q47_a3 (M : I_II_Q47_Q48_DePassionibusState) (hB : RespondeoBody M) :
    M.excellentiaFacitAdIramExParteMotivi ∧
    M.defectusFacitAdIramExParteSubiecti ∧
    (M.causaIraeInIrascenteDuplex .exParteMotiviExcellentia ∧
      M.causaIraeInIrascenteDuplex .exParteSubiectiDefectus) ∧
    (¬ M.causaIraeInIrascenteQual.simpliciter () ∧
      M.causaIraeInIrascenteQual.secundumQuid .exParteMotiviExcellentia ()) ∧
    M.causaIraeInIrascenteQual.secundumQuid .exParteSubiectiDefectus () ∧
    ¬ M.excellentiaEstSolaCausaIraeInIrascente ∧
    M.target_q47_a3 = disputatioTarget_q47_a3 ∧
    M.directResp_q47_a3 .obj1 ∧
    M.disputatioEdge ⟨"I-II.q47.a3"⟩ .respondeo .obj1 .directRespondeoResolution ∧
    M.disputatioEdge ⟨"I-II.q47.a3"⟩ .res1 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q47.a3"⟩ .res2 .obj3 .refutedPremise := by
  have ⟨⟨_, hIP2, _, _⟩, ⟨_, _, ⟨hBridge, hDupMot, hDupSub, hNotSimp, hSecMot, hSecSub, hNotSola, hTgt, hDR, hE0, hE1, hE2⟩, _⟩, _⟩ := hB
  have ⟨hExc, hDef⟩ := hBridge hIP2
  have hDist := distinguo_simpliciter_secundumQuid M.causaIraeInIrascenteQual () .exParteMotiviExcellentia hNotSimp hSecMot
  exact ⟨hExc, hDef, ⟨hDupMot, hDupSub⟩, hDist, hSecSub, hNotSola, hTgt, hDR, hE0, hE1, hE2⟩

/--
@provenance st_id="I-II.q47.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Defect or littleness in the offender increases anger secundum quid insofar as it heightens indigna despectio (IP-0472), yet when defect excludes slight (as in evident helplessness or death) it diminishes anger and moves toward pity rather than increasing anger simpliciter. Non-bijective Disputatio: 2 RES (RES_1->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_3:REFUTED_PREMISE), DirectResp:OBJ_1."
-/
theorem thm_I_II_q47_a4 (M : I_II_Q47_Q48_DePassionibusState) (hB : RespondeoBody M) :
    M.indignaDespectioMaximeProvocatIram ∧
    M.defectusInOffendenteAugetIndignamDespectionem ∧
    M.defectusExcludensParvipensionemMitigatIramVelMisericordiam ∧
    (¬ M.defectusOffendentisAugmentatQual.simpliciter () ∧
      M.defectusOffendentisAugmentatQual.secundumQuid .augetIndignamDespectionem ()) ∧
    ¬ M.defectusOffendentisAugmentatQual.secundumQuid .excluditParvipensionemMovetMisericordiam () ∧
    ¬ M.defectusInOffendenteSemperSimpliciterAugetIram ∧
    M.target_q47_a4 = disputatioTarget_q47_a4 ∧
    M.directResp_q47_a4 .obj1 ∧
    M.disputatioEdge ⟨"I-II.q47.a4"⟩ .respondeo .obj1 .directRespondeoResolution ∧
    M.disputatioEdge ⟨"I-II.q47.a4"⟩ .res1 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q47.a4"⟩ .res2 .obj3 .refutedPremise := by
  have ⟨⟨_, hIP2, _, _⟩, ⟨_, _, _, ⟨hBridge, hNotSimp, hSecAug, hNotSecMit, hNotSemper, hTgt, hDR, hE0, hE1, hE2⟩⟩, _⟩ := hB
  have ⟨hInd, hAug, hMit⟩ := hBridge hIP2
  have ⟨hDist, _⟩ := M.ip.bridge_ip_0472_excellentia_et_defectus hIP2
  have hQual := hDist M.defectusOffendentisAugmentatQual () .augetIndignamDespectionem hNotSimp hSecAug
  exact ⟨hInd, hAug, hMit, hQual, hNotSecMit, hNotSemper, hTgt, hDR, hE0, hE1, hE2⟩

/-! ## Question 48: De effectibus irae (`I-II.q48.a1` – `I-II.q48.a4`) -/

/--
@provenance st_id="I-II.q48.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Conveniens", "Possibile", "Simpliciter", "SecundumQuid", "Motus"]
@english_summary "Because pleasures are remedies against sorrow (IP-0473), anger causes pleasure secundum quid through the fitting hope and representation of vengeance (spes vindictae), though mixed with sorrow over injury rather than pure delight simpliciter. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q48_a1 (M : I_II_Q47_Q48_DePassionibusState) (hB : RespondeoBody M) :
    M.delectatioEstMedicinaContraTristitiam ∧
    M.iraCumTristitiaExIniuriaEtSpeVindictae ∧
    M.spesVindictaeEtCogitatioCausantDelectationemSecundumQuid ∧
    M.modalis.possibile M.spesVindictaeEtCogitatioCausantDelectationemSecundumQuid ∧
    (¬ M.delectatioExIraQual.simpliciter () ∧
      M.delectatioExIraQual.secundumQuid .spesEtCogitatioVindictaeMixta ()) ∧
    ¬ M.iraCausatDelectationemPuramSimpliciter ∧
    disputatio_3obj_refuted M "I-II.q48.a1" := by
  have ⟨⟨_, _, hIP3, _⟩, _, ⟨⟨hBridge, hConv, hNotSimp, hSec, hNotPura, hDisp⟩, _, _, _⟩⟩ := hB
  have ⟨hMed, hTri, hSpes⟩ := hBridge hIP3
  have ⟨_, hModBridge, hQualBridge⟩ := M.ip.bridge_ip_0473_delectatio_et_fervor hIP3
  have hPoss := hModBridge M.modalis M.spesVindictaeEtCogitatioCausantDelectationemSecundumQuid hConv
  have hQual := hQualBridge M.delectatioExIraQual () .spesEtCogitatioVindictaeMixta hNotSimp hSec
  exact ⟨hMed, hTri, hSpes, hPoss, hQual, hNotPura, hDisp⟩

/--
@provenance st_id="I-II.q48.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "AnalogiaEntis"]
@english_summary "Because bodily transmutation is proportionate to appetitive motion and every appetite (analogically across natural and sensitive grades, IP-0473) strains most vehemently against what resists it, anger above all causes fervor in the heart (remaining valid independently of 13th-century humoral physics). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q48_a2 (M : I_II_Q47_Q48_DePassionibusState) (hB : RespondeoBody M) :
    M.transmutatioCorporalisProportionaturMotuiAppetitus ∧
    M.appetitusFortiusTenditContraResistens .appetitusNaturalis ∧
    M.appetitusFortiusTenditContraResistens .appetitusSensitivusContraObstaculum ∧
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    M.iraMaximeCausatFervoremInCorde ∧
    ¬ M.iraCausatFrigiditatemCordisUtTimor ∧
    disputatio_3obj_refuted M "I-II.q48.a2" := by
  have ⟨⟨_, _, hIP3, _⟩, _, ⟨_, ⟨hBridge, hNat, hSens, hNotFrig, hDisp⟩, _, _⟩⟩ := hB
  have ⟨hProp, hFerv⟩ := hBridge hIP3
  have ⟨hAnal, _, _⟩ := M.ip.bridge_ip_0473_delectatio_et_fervor hIP3
  exact ⟨hProp, hNat, hSens, hAnal, hFerv, hNotFrig, hDisp⟩

/--
@provenance st_id="I-II.q48.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Although intellect uses no bodily organ in its proper act (separating composite rational substance from separated intelligence, IP-0474), in embodied cognition it relies on organic sensitive powers whose perturbation hinders reason per accidens; hence anger above all hinders the use of reason. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q48_a3 (M : I_II_Q47_Q48_DePassionibusState) (hB : RespondeoBody M) :
    M.mensNonUtiturOrganoCorporaliInActuProprio ∧
    M.ratioIndigetViribusSensitivisOrganisAdExecutionem ∧
    M.perturbatioCorporalisImpeditRationemPerAccidens ∧
    M.iraMaximeImpeditRationisUsum ∧
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaSeparataAngelus) ∧
    (CausalitasModus.perAccidens ≠ CausalitasModus.perSe) ∧
    M.distinctioActusRationis.idemRe ⟨"actusRationisHumanus"⟩ ⟨"operatioCompositi"⟩ ∧
    M.distinctioActusRationis.differensRatione ⟨"actusPropriusSineOrgano"⟩ ⟨"executioSensitivaOrganica"⟩ ∧
    ¬ M.ratioImpediturAbIraPerSeSineOrganoSensitivo ∧
    disputatio_3obj_refuted M "I-II.q48.a3" := by
  have ⟨⟨_, _, _, hIP4⟩, _, ⟨_, _, ⟨hBridge, hId, hDiff, hNotPerSe, hDisp⟩, _⟩⟩ := hB
  have ⟨hMens, hInd, hPert, hMax⟩ := hBridge hIP4
  have ⟨hGrad, hCaus⟩ := M.ip.bridge_ip_0474_ratio_et_taciturnitas hIP4
  exact ⟨hMens, hInd, hPert, hMax, hGrad, hCaus .perAccidens rfl, hId, hDiff, hNotPerSe, hDisp⟩

/--
@provenance st_id="I-II.q48.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio", "Motus", "SecundumQuid"]
@english_summary "Because anger both follows reason and hinders reason (IP-0474), it causes taciturnity in two ways: either from reason's prevailing judgment restraining the tongue, or from intense organic perturbation obstructing speech (while overflowing into clamor when unrestrained and moderate). Non-bijective Disputatio: 2 RES (RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE), DirectResp:OBJ_2."
-/
theorem thm_I_II_q48_a4 (M : I_II_Q47_Q48_DePassionibusState) (hB : RespondeoBody M) :
    M.iraEtSequensRationemEtImpediensRationem ∧
    M.taciturnitasExIudicioRationisCoercitivo ∧
    M.taciturnitasExImpedimentoOrganorumLocutionis ∧
    M.iraIncoercitaEffunditurInClamorem ∧
    ¬ M.iraSemperImpeditOmnemLocutionemSineExceptione ∧
    M.target_q48_a4 = disputatioTarget_q48_a4 ∧
    M.directResp_q48_a4 .obj2 ∧
    M.disputatioEdge ⟨"I-II.q48.a4"⟩ .respondeo .obj2 .directRespondeoResolution ∧
    M.disputatioEdge ⟨"I-II.q48.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q48.a4"⟩ .res2 .obj3 .refutedPremise := by
  have ⟨⟨_, _, _, hIP4⟩, _, ⟨_, _, _, ⟨hBridge, hClam, hNotSemper, hTgt, hDR, hE0, hE1, hE2⟩⟩⟩ := hB
  have ⟨hSeqImp, hIud, hOrg⟩ := hBridge hIP4
  exact ⟨hSeqImp, hIud, hOrg, hClam, hNotSemper, hTgt, hDR, hE0, hE1, hE2⟩

/-! ## Landmark Non-Bijective *Disputatio*, Physics-Invariance, & Cluster Summary Theorems -/

/--
Certifies all three non-bijective *Disputatio* structures explicitly documented in the packet:
- `I-II.q47.a3`: 3 OBJ, 1 SC, 2 RES (`RES_1->OBJ_2:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE`), `DirectResp:OBJ_1`
- `I-II.q47.a4`: 3 OBJ, 1 SC, 2 RES (`RES_1->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_3:REFUTED_PREMISE`), `DirectResp:OBJ_1`
- `I-II.q48.a4`: 3 OBJ, 1 SC, 2 RES (`RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE`), `DirectResp:OBJ_2`
-/
theorem disputatio_all_3_non_bijective (M : I_II_Q47_Q48_DePassionibusState) (hB : RespondeoBody M) :
    (¬ Function.Surjective M.target_q47_a3 ∧ M.directResp_q47_a3 .obj1 ∧
      M.disputatioEdge ⟨"I-II.q47.a3"⟩ .respondeo .obj1 .directRespondeoResolution ∧
      M.disputatioEdge ⟨"I-II.q47.a3"⟩ .res1 .obj2 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q47.a3"⟩ .res2 .obj3 .refutedPremise) ∧
    (¬ Function.Surjective M.target_q47_a4 ∧ M.directResp_q47_a4 .obj1 ∧
      M.disputatioEdge ⟨"I-II.q47.a4"⟩ .respondeo .obj1 .directRespondeoResolution ∧
      M.disputatioEdge ⟨"I-II.q47.a4"⟩ .res1 .obj2 .distinguishedSecundumQuid ∧
      M.disputatioEdge ⟨"I-II.q47.a4"⟩ .res2 .obj3 .refutedPremise) ∧
    (¬ Function.Surjective M.target_q48_a4 ∧ M.directResp_q48_a4 .obj2 ∧
      M.disputatioEdge ⟨"I-II.q48.a4"⟩ .respondeo .obj2 .directRespondeoResolution ∧
      M.disputatioEdge ⟨"I-II.q48.a4"⟩ .res1 .obj1 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q48.a4"⟩ .res2 .obj3 .refutedPremise) := by
  obtain ⟨_, _, _, _, _, _, hTgt47_3, hDR47_3, hE0_47_3, hE1_47_3, hE2_47_3⟩ := thm_I_II_q47_a3 M hB
  obtain ⟨_, _, _, _, _, _, hTgt47_4, hDR47_4, hE0_47_4, hE1_47_4, hE2_47_4⟩ := thm_I_II_q47_a4 M hB
  obtain ⟨_, _, _, _, _, hTgt48_4, hDR48_4, hE0_48_4, hE1_48_4, hE2_48_4⟩ := thm_I_II_q48_a4 M hB
  have hSurj := disputatio_non_bijective_witnesses
  refine ⟨⟨?_, hDR47_3, hE0_47_3, hE1_47_3, hE2_47_3⟩,
          ⟨?_, hDR47_4, hE0_47_4, hE1_47_4, hE2_47_4⟩,
          ⟨?_, hDR48_4, hE0_48_4, hE1_48_4, hE2_48_4⟩⟩
  · rw [hTgt47_3]
    exact hSurj.1
  · rw [hTgt47_4]
    exact hSurj.2.1
  · rw [hTgt48_4]
    exact hSurj.2.2

/--
Physics-invariance theorem: `RespondeoBody` and the core Thomistic psychology of anger's
causes and effects remain completely invariant under any `PhysicalCosmology` instance
(including `ModernDetachedCosmology` where `IP-PHYS-0471` fails).
-/
theorem anger_invariant_under_modern_cosmology
    [C : PhysicalCosmology]
    (_Pphys : @PhysicalCosmologyPremisesI_II_Q47_Q48_DePassionibus C)
    (M : I_II_Q47_Q48_DePassionibusState) (hB : RespondeoBody M) :
    M.motivumIraeSemperContraIrascentemVelConiunctos ∧
    M.omnesCausaeIraeReducunturAdParvipensionem ∧
    M.excellentiaFacitAdIramExParteMotivi ∧
    M.defectusExcludensParvipensionemMitigatIramVelMisericordiam ∧
    M.spesVindictaeEtCogitatioCausantDelectationemSecundumQuid ∧
    M.iraMaximeCausatFervoremInCorde ∧
    M.iraMaximeImpeditRationisUsum ∧
    M.taciturnitasExImpedimentoOrganorumLocutionis :=
  ⟨(thm_I_II_q47_a1 M hB).2.2.1,
   (thm_I_II_q47_a2 M hB).1,
   (thm_I_II_q47_a3 M hB).1,
   (thm_I_II_q47_a4 M hB).2.2.1,
   (thm_I_II_q48_a1 M hB).2.2.1,
   (thm_I_II_q48_a2 M hB).2.2.2.2.1,
   (thm_I_II_q48_a3 M hB).2.2.2.1,
   (thm_I_II_q48_a4 M hB).2.2.1⟩

/-- Aggregate certificate tying all 8 article theorems of `I_II_Q47_Q48_DePassionibus` together. -/
theorem thm_cluster_all_8 (M : I_II_Q47_Q48_DePassionibusState) (hB : RespondeoBody M) :
    M.motivumIraeSemperContraIrascentemVelConiunctos ∧
    M.omnesCausaeIraeReducunturAdParvipensionem ∧
    (M.excellentiaFacitAdIramExParteMotivi ∧ M.defectusFacitAdIramExParteSubiecti) ∧
    (M.defectusInOffendenteAugetIndignamDespectionem ∧
      M.defectusExcludensParvipensionemMitigatIramVelMisericordiam) ∧
    (¬ M.delectatioExIraQual.simpliciter () ∧
      M.delectatioExIraQual.secundumQuid .spesEtCogitatioVindictaeMixta ()) ∧
    M.iraMaximeCausatFervoremInCorde ∧
    (M.mensNonUtiturOrganoCorporaliInActuProprio ∧ M.iraMaximeImpeditRationisUsum) ∧
    (M.taciturnitasExIudicioRationisCoercitivo ∧ M.taciturnitasExImpedimentoOrganorumLocutionis) :=
  ⟨(thm_I_II_q47_a1 M hB).2.2.1,
   (thm_I_II_q47_a2 M hB).1,
   ⟨(thm_I_II_q47_a3 M hB).1, (thm_I_II_q47_a3 M hB).2.1⟩,
   ⟨(thm_I_II_q47_a4 M hB).2.1, (thm_I_II_q47_a4 M hB).2.2.1⟩,
   (thm_I_II_q48_a1 M hB).2.2.2.2.1,
   (thm_I_II_q48_a2 M hB).2.2.2.2.1,
   ⟨(thm_I_II_q48_a3 M hB).1, (thm_I_II_q48_a3 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q48_a4 M hB).2.1, (thm_I_II_q48_a4 M hB).2.2.1⟩⟩

end FormalSumma.Adjudicated.I_II_Q47_Q48_DePassionibus
