import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q68_Q72_DeIustitia

/-!
@provenance st_id="II-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius", "Ratio", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Consilium", "Intentio", "MediumRei", "LexHumana", "IusPositivum", "IdemRe", "DifferensRatione", "Possibile", "Conveniens"]
@english_summary "Adjudicated Stage 1b formalization for ST II-II qq. 68-72 (De Iustitia: unjust accusation, judicial defense by the accused, false testimony, advocacy, and reviling/contumely), covering all 20 bijective articles, explicit ImplicitPremises (IP-0681..IP-0685) integration without PhysicalCosmology dependence, and full Disputatio resolution soundness."
-/
namespace FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q68_Q72_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to objections or Sed Contra. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Three ways an accusation becomes unjust (`II-II.q68.a3`): calumny, collusion, and evasion. -/
inductive VitiumAccusationis where
  | calumnia
  | praevaricatio
  | tergiversatio
  deriving DecidableEq, Repr

/-- Threefold deformity of false testimony in judgment (`II-II.q70.a4`). -/
inductive DeformitasFalsiTestimonii where
  | periuriumContraDeum
  | iniuriaContraIudicem
  | nocumentumContraProximum
  deriving DecidableEq, Repr

/-- Canonical locus carrier for judicial and verbal justice acts across `ST II-II, qq. 68-72`. -/
inductive LocusIudicialis where
  | accusatioPublica
  | accusatioInScriptis
  | defensioLicita
  | defensioCalumniosa
  | appellatioIusta
  | testimoniumVerum
  | testimoniumFalsum
  | patrociniumIustum
  | contumeliaVerborum
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q68_a1 : ArticulusId := ⟨"II-II.q68.a1"⟩
def id_II_II_q68_a2 : ArticulusId := ⟨"II-II.q68.a2"⟩
def id_II_II_q68_a3 : ArticulusId := ⟨"II-II.q68.a3"⟩
def id_II_II_q68_a4 : ArticulusId := ⟨"II-II.q68.a4"⟩

def id_II_II_q69_a1 : ArticulusId := ⟨"II-II.q69.a1"⟩
def id_II_II_q69_a2 : ArticulusId := ⟨"II-II.q69.a2"⟩
def id_II_II_q69_a3 : ArticulusId := ⟨"II-II.q69.a3"⟩
def id_II_II_q69_a4 : ArticulusId := ⟨"II-II.q69.a4"⟩

def id_II_II_q70_a1 : ArticulusId := ⟨"II-II.q70.a1"⟩
def id_II_II_q70_a2 : ArticulusId := ⟨"II-II.q70.a2"⟩
def id_II_II_q70_a3 : ArticulusId := ⟨"II-II.q70.a3"⟩
def id_II_II_q70_a4 : ArticulusId := ⟨"II-II.q70.a4"⟩

def id_II_II_q71_a1 : ArticulusId := ⟨"II-II.q71.a1"⟩
def id_II_II_q71_a2 : ArticulusId := ⟨"II-II.q71.a2"⟩
def id_II_II_q71_a3 : ArticulusId := ⟨"II-II.q71.a3"⟩
def id_II_II_q71_a4 : ArticulusId := ⟨"II-II.q71.a4"⟩

def id_II_II_q72_a1 : ArticulusId := ⟨"II-II.q72.a1"⟩
def id_II_II_q72_a2 : ArticulusId := ⟨"II-II.q72.a2"⟩
def id_II_II_q72_a3 : ArticulusId := ⟨"II-II.q72.a3"⟩
def id_II_II_q72_a4 : ArticulusId := ⟨"II-II.q72.a4"⟩

def ratio_Defensio           : Ratio := ⟨"defensio"⟩
def ratio_CelareVeritatem    : Ratio := ⟨"celareVeritatem"⟩
def ratio_DicereFalsum       : Ratio := ⟨"dicereFalsum"⟩
def ratio_ContumeliaIocularis : Ratio := ⟨"contumelia_iocularis"⟩
def ratio_ContumeliaSeria    : Ratio := ⟨"contumelia_seria"⟩

/-! ### Canonical Domain State (`II_II_Q68_Q72_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius", "MediumRei", "PeccatumMortale", "PeccatumVeniale", "Intentio", "Consilium", "PerSe", "PerAccidens"]
@english_summary "Open record state for ST II-II qq. 68-72 unifying explicit ImplicitPremises (IP-0681..IP-0685), Kernel contracts, doctrinal propositions for all 20 articles, and the Disputatio resolution graph. Intentionally free of PhysicalCosmology."
-/
structure II_II_Q68_Q72_DeIustitiaState where
  -- Explicit unstated bridge premises (IP-0681..IP-0685; zero hidden axioms)
  ip : ImplicitPremisesII_II_Q68_Q72_DeIustitia

  -- Kernel structural interfaces
  ordoModalis                  : OrdoModalis
  lexIudicialis                : Lex LocusIudicialis
  mediumIudicii                : MediumVirtutis
  genusActusIudicialis         : GenusActus
  speciesIurisTestium          : SpeciesIuris
  derivatioLegisTestium        : DerivatioLegis
  distCelareVsMentiri          : DistinctioReEtRatione Ratio
  qualContumelia               : QualifiedPred Ratio CausalitasModus
  causalitasIraeInContumelia   : CausalitasModus
  causalitasIocularisInContumelia : CausalitasModus

  -- Core doctrinal state: Quaestio 68 (De iniustitia ex parte accusatoris)
  -- a1: Obligation to accuse public crimes detrimental to the common good
  homoTeneturAccusareCrimenPublicum                    : Prop
  homoSemperTeneturAccusareOccultumSineCorrectione       : Prop
  accusatioOrdinaturAdBonumCommune                       : Prop
  -- a2: Accusation must be made in writing for judicial stability
  accusatioFaciendaEstInScriptis                         : Prop
  accusatioVerbalisSolaSufficitInIudicioAccusationis     : Prop
  -- a3: Accusation corrupted by calumny, collusion, and evasion
  accusatioVitiaturPerCalumniamPraevaricationemTergiversationem : Prop
  calumniaInAccusationeEstLicita                         : Prop
  vitiumAccusationisImpeditBonumCommune                  : VitiumAccusationis → Prop
  -- a4: Retaliation (poena talionis) for malicious calumny, not good-faith failure of proof
  calumniatorTeneturAdPoenamTalionis                     : Prop
  deficiensAProbationeBonaFideSemperPuniturTalione       : Prop
  poenaTalionisAttenditMediumReiEtIntentionem            : Prop

  -- Core doctrinal state: Quaestio 69 (De peccatis rei qui accusatur)
  -- a1: Denying truth when lawfully questioned is mortal sin; withholding unowed truth is distinct
  negareVeritatemLegitimeInterrogatusEstMortale          : Prop
  reusTeneturSemperFateriSineOrdineIuris                 : Prop
  licetCelareVeritatemNonDebitamSineMendacio             : Prop
  -- a2: Unlawful to defend oneself with calumnies or lies
  licetReoSeCalumnioseDefendere                          : Prop
  celareVeritatemDistinguiturADicereFalsum               : Prop
  defensioPerMendaciumEstIllicita                        : Prop
  -- a3: Appealing lawful to escape unjust sentence, unlawful to delay just judgment
  licetAppellarePropterConfidentiamIustaeCausae          : Prop
  licetAppellareAdFrustrandumIudiciumIustum              : Prop
  appellatioMoralemSpeciemHabetExIntentione              : Prop
  -- a4: Violent resistance unlawful against just death sentence; permissible against unjust sentence absent scandal
  iusteCondemnatusLiciteSeDefenditViolentia              : Prop
  iniusteCondemnatusPotestResistereSineScandalo          : Prop
  iustaCondemnatioExigitSubordinationemBonoCommuni       : Prop

  -- Core doctrinal state: Quaestio 70 (De iniustitia ex parte testis)
  -- a1: Obligation to give evidence under legitimate order or necessity of innocence
  homoTeneturTestimoniumFerreSubPraeceptoIusto           : Prop
  homoTeneturTestimoniumFerreContraIustitiam             : Prop
  testimoniumRequiriturAdLiberandumInnocentem            : Prop
  -- a2: Moral certitude of two or three witnesses suffices in contingent human judgments
  duorumVelTriumTestimoniumSufficitMoraliter             : Prop
  requiriturCertitudoInfallibilisDemonstrativaInIudicio  : Prop
  certitudoProbabilisUtInPluribusSufficit                : Prop
  -- a3: Witness testimony may be rejected without personal sin by positive law presumptions
  testimoniumPotestRepelliAbsqueCulpaTestis              : Prop
  omnisRepulsioTestisSupponitPeccatumMortaleTestis       : Prop
  repulsioTestisFitIurePositivoPropterInidoneitatem      : Prop
  -- a4: Giving false evidence in judgment is always a mortal sin (threefold deformity)
  falsumTestimoniumInIudicioEstSemperPeccatumMortale     : Prop
  falsumTestimoniumInIudicioPotestEsseVenialeTantum      : Prop
  triplexDeformitasFalsiTestimonii                       : DeformitasFalsiTestimonii → Prop

  -- Core doctrinal state: Quaestio 71 (De iniustitia ex parte advocati)
  -- a1: Advocate bound to defend poor in circumstantial necessity as a work of mercy
  advocatusTeneturPauperibusPatrocinariInNecessitate     : Prop
  advocatusTeneturOmniPauperiAbsqueCircumstantia         : Prop
  patrociniumPauperumPertinetAdMisericordiam             : Prop
  -- a2: Law fittingly debars certain persons from advocacy for defect or status incompatibility
  lexConvenienterArcetQuosdamAbOfficioAdvocati           : Prop
  nullusDebetArceriAbOfficioAdvocati                     : Prop
  inidoneitasVelIndecentiaStatusArcetAbAdvocatione       : Prop
  -- a3: Advocate sins by knowingly defending an unjust cause and owes restitution
  advocatusSciensIniustamCausamDefendensPeccat           : Prop
  advocatoLicetScienterDefendereIniustamCausam           : Prop
  cooperatioPerConsiliumInIniuriaObligatAdRestitutionem  : Prop
  -- a4: Lawful for advocate to accept moderate fee for unowed labor
  licetAdvocatoAccipereModeratumStipendiumProLabore      : Prop
  semperEstIllicitumAdvocatoAcciperePecuniam             : Prop
  mercesAdvocatiServatMediumReiCommutativum              : Prop

  -- Core doctrinal state: Quaestio 72 (De contumelia)
  -- a1: Reviling properly consists in words as signs of dishonoring contempt
  contumeliaProprieConsistitInVerbis                     : Prop
  contumeliaNulloModoConsistitInVerbis                   : Prop
  verbaSignantContemptumEtDeordinationemHonoris          : Prop
  -- a2: Serious reviling is mortal sin simpliciter; light jesting without malice is venial
  contumeliaSeriaExContemptuEstPeccatumMortale           : Prop
  omnisContumeliaIocularisEstSemperMortalis              : Prop
  contumeliaIocularisSineAnimoDeonorandiEstVenialis      : Prop
  -- a3: Patience requires interior readiness; one may check revilers for common good or amendment
  patientiaExigitPraeparationemAnimiNonOmissionemCorrectionis : Prop
  numquamLicetContumeliosumReprimere                     : Prop
  repressioContumeliaeOrdinaturAdBonumCommuneVelEmendationem : Prop
  -- a4: Reviling arises per se and principally from anger (ira)
  contumeliaOriturPerSeEtPrincipaliterExIra              : Prop
  contumeliaOriturPerSeExSolaInvidiaNonExIra             : Prop
  iraAppetitVindictamApertePerVerba                      : Prop

  -- Disputatio resolution topology (all 20 articles are 3 OBJ, 1 SC, 3 RES bijective)
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Restrictive Disputatio Predicates (All 20 Bijective Articles) -/

def disputatio_q68_a1 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q68_a1 ∧
  M.numObiectiones id_II_II_q68_a1 = 3 ∧
  M.numSedContra id_II_II_q68_a1 = 1 ∧
  M.numResponsiones id_II_II_q68_a1 = 3 ∧
  M.resolvit id_II_II_q68_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q68_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q68_a1 3 3 .refutedPremise

def disputatio_q68_a2 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q68_a2 ∧
  M.numObiectiones id_II_II_q68_a2 = 3 ∧
  M.numSedContra id_II_II_q68_a2 = 1 ∧
  M.numResponsiones id_II_II_q68_a2 = 3 ∧
  M.resolvit id_II_II_q68_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q68_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q68_a2 3 3 .refutedPremise

def disputatio_q68_a3 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q68_a3 ∧
  M.numObiectiones id_II_II_q68_a3 = 3 ∧
  M.numSedContra id_II_II_q68_a3 = 1 ∧
  M.numResponsiones id_II_II_q68_a3 = 3 ∧
  M.resolvit id_II_II_q68_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q68_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q68_a3 3 3 .distinguishedSecundumQuid

def disputatio_q68_a4 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q68_a4 ∧
  M.numObiectiones id_II_II_q68_a4 = 3 ∧
  M.numSedContra id_II_II_q68_a4 = 1 ∧
  M.numResponsiones id_II_II_q68_a4 = 3 ∧
  M.resolvit id_II_II_q68_a4 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q68_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q68_a4 3 3 .refutedPremise

def disputatio_q69_a1 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q69_a1 ∧
  M.numObiectiones id_II_II_q69_a1 = 3 ∧
  M.numSedContra id_II_II_q69_a1 = 1 ∧
  M.numResponsiones id_II_II_q69_a1 = 3 ∧
  M.resolvit id_II_II_q69_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q69_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q69_a1 3 3 .refutedPremise

def disputatio_q69_a2 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q69_a2 ∧
  M.numObiectiones id_II_II_q69_a2 = 3 ∧
  M.numSedContra id_II_II_q69_a2 = 1 ∧
  M.numResponsiones id_II_II_q69_a2 = 3 ∧
  M.resolvit id_II_II_q69_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q69_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q69_a2 3 3 .refutedPremise

def disputatio_q69_a3 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q69_a3 ∧
  M.numObiectiones id_II_II_q69_a3 = 3 ∧
  M.numSedContra id_II_II_q69_a3 = 1 ∧
  M.numResponsiones id_II_II_q69_a3 = 3 ∧
  M.resolvit id_II_II_q69_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q69_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q69_a3 3 3 .refutedPremise

def disputatio_q69_a4 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q69_a4 ∧
  M.numObiectiones id_II_II_q69_a4 = 3 ∧
  M.numSedContra id_II_II_q69_a4 = 1 ∧
  M.numResponsiones id_II_II_q69_a4 = 3 ∧
  M.resolvit id_II_II_q69_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q69_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q69_a4 3 3 .refutedPremise

def disputatio_q70_a1 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q70_a1 ∧
  M.numObiectiones id_II_II_q70_a1 = 3 ∧
  M.numSedContra id_II_II_q70_a1 = 1 ∧
  M.numResponsiones id_II_II_q70_a1 = 3 ∧
  M.resolvit id_II_II_q70_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q70_a1 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q70_a1 3 3 .refutedPremise

def disputatio_q70_a2 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q70_a2 ∧
  M.numObiectiones id_II_II_q70_a2 = 3 ∧
  M.numSedContra id_II_II_q70_a2 = 1 ∧
  M.numResponsiones id_II_II_q70_a2 = 3 ∧
  M.resolvit id_II_II_q70_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q70_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q70_a2 3 3 .refutedPremise

def disputatio_q70_a3 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q70_a3 ∧
  M.numObiectiones id_II_II_q70_a3 = 3 ∧
  M.numSedContra id_II_II_q70_a3 = 1 ∧
  M.numResponsiones id_II_II_q70_a3 = 3 ∧
  M.resolvit id_II_II_q70_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q70_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q70_a3 3 3 .refutedPremise

def disputatio_q70_a4 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q70_a4 ∧
  M.numObiectiones id_II_II_q70_a4 = 3 ∧
  M.numSedContra id_II_II_q70_a4 = 1 ∧
  M.numResponsiones id_II_II_q70_a4 = 3 ∧
  M.resolvit id_II_II_q70_a4 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q70_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q70_a4 3 3 .refutedPremise

def disputatio_q71_a1 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q71_a1 ∧
  M.numObiectiones id_II_II_q71_a1 = 3 ∧
  M.numSedContra id_II_II_q71_a1 = 1 ∧
  M.numResponsiones id_II_II_q71_a1 = 3 ∧
  M.resolvit id_II_II_q71_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q71_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q71_a1 3 3 .refutedPremise

def disputatio_q71_a2 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q71_a2 ∧
  M.numObiectiones id_II_II_q71_a2 = 3 ∧
  M.numSedContra id_II_II_q71_a2 = 1 ∧
  M.numResponsiones id_II_II_q71_a2 = 3 ∧
  M.resolvit id_II_II_q71_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q71_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q71_a2 3 3 .refutedPremise

def disputatio_q71_a3 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q71_a3 ∧
  M.numObiectiones id_II_II_q71_a3 = 3 ∧
  M.numSedContra id_II_II_q71_a3 = 1 ∧
  M.numResponsiones id_II_II_q71_a3 = 3 ∧
  M.resolvit id_II_II_q71_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q71_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q71_a3 3 3 .refutedPremise

def disputatio_q71_a4 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q71_a4 ∧
  M.numObiectiones id_II_II_q71_a4 = 3 ∧
  M.numSedContra id_II_II_q71_a4 = 1 ∧
  M.numResponsiones id_II_II_q71_a4 = 3 ∧
  M.resolvit id_II_II_q71_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q71_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q71_a4 3 3 .refutedPremise

def disputatio_q72_a1 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q72_a1 ∧
  M.numObiectiones id_II_II_q72_a1 = 3 ∧
  M.numSedContra id_II_II_q72_a1 = 1 ∧
  M.numResponsiones id_II_II_q72_a1 = 3 ∧
  M.resolvit id_II_II_q72_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q72_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q72_a1 3 3 .refutedPremise

def disputatio_q72_a2 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q72_a2 ∧
  M.numObiectiones id_II_II_q72_a2 = 3 ∧
  M.numSedContra id_II_II_q72_a2 = 1 ∧
  M.numResponsiones id_II_II_q72_a2 = 3 ∧
  M.resolvit id_II_II_q72_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q72_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q72_a2 3 3 .refutedPremise

def disputatio_q72_a3 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q72_a3 ∧
  M.numObiectiones id_II_II_q72_a3 = 3 ∧
  M.numSedContra id_II_II_q72_a3 = 1 ∧
  M.numResponsiones id_II_II_q72_a3 = 3 ∧
  M.resolvit id_II_II_q72_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q72_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q72_a3 3 3 .refutedPremise

def disputatio_q72_a4 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q72_a4 ∧
  M.numObiectiones id_II_II_q72_a4 = 3 ∧
  M.numSedContra id_II_II_q72_a4 = 1 ∧
  M.numResponsiones id_II_II_q72_a4 = 3 ∧
  M.resolvit id_II_II_q72_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q72_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q72_a4 3 3 .refutedPremise

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Explicit IP-0681..IP-0685 conjunction for `II_II_Q68_Q72_DeIustitia`. -/
def body_implicit_premises (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  M.ip.ip_0681_subordinatio_bono_communi_et_retributio_iudicii ∧
  M.ip.ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri ∧
  M.ip.ip_0683_cooperatio_in_iniuria_et_commutatio_patrocinii ∧
  M.ip.ip_0684_honor_debitus_significatio_verborum_et_patientia ∧
  M.ip.ip_0685_psychologia_irae_origo_contumeliae

/-- Core doctrinal conjunction for `ST II-II, q. 68` (aa. 1-4: De iniustitia ex parte accusatoris). -/
def body_q68 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  -- q68.a1: Obligation to accuse public crimes detrimental to the common good
  (M.homoTeneturAccusareCrimenPublicum ∧
   ¬ M.homoSemperTeneturAccusareOccultumSineCorrectione ∧
   M.accusatioOrdinaturAdBonumCommune ∧
   estLexVera M.lexIudicialis ∧
   M.lexIudicialis.praecipit .accusatioPublica) ∧
  -- q68.a2: Written accusation required for judicial stability
  (M.accusatioFaciendaEstInScriptis ∧
   ¬ M.accusatioVerbalisSolaSufficitInIudicioAccusationis ∧
   M.lexIudicialis.praecipit .accusatioInScriptis) ∧
  -- q68.a3: Accusation rendered unjust by calumny, collusion, and evasion
  (M.accusatioVitiaturPerCalumniamPraevaricationemTergiversationem ∧
   ¬ M.calumniaInAccusationeEstLicita ∧
   M.vitiumAccusationisImpeditBonumCommune .calumnia ∧
   M.vitiumAccusationisImpeditBonumCommune .praevaricatio ∧
   M.vitiumAccusationisImpeditBonumCommune .tergiversatio) ∧
  -- q68.a4: Poena talionis tracks malice vs. good-faith failure of proof
  (M.calumniatorTeneturAdPoenamTalionis ∧
   ¬ M.deficiensAProbationeBonaFideSemperPuniturTalione ∧
   M.poenaTalionisAttenditMediumReiEtIntentionem ∧
   M.mediumIudicii = .mediumRei)

/-- Core doctrinal conjunction for `ST II-II, q. 69` (aa. 1-4: De peccatis rei qui accusatur). -/
def body_q69 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  -- q69.a1: Mortal sin to deny truth when lawfully questioned; lawful to withhold unowed truth
  (M.negareVeritatemLegitimeInterrogatusEstMortale ∧
   ¬ M.reusTeneturSemperFateriSineOrdineIuris ∧
   M.licetCelareVeritatemNonDebitamSineMendacio) ∧
  -- q69.a2: Unlawful to defend with calumnies; withholding truth differs conceptually from lying
  (¬ M.licetReoSeCalumnioseDefendere ∧
   M.celareVeritatemDistinguiturADicereFalsum ∧
   M.defensioPerMendaciumEstIllicita ∧
   M.distCelareVsMentiri.idemRe ratio_Defensio ratio_Defensio ∧
   M.distCelareVsMentiri.differensRatione ratio_CelareVeritatem ratio_DicereFalsum) ∧
  -- q69.a3: Appealing specified by intention (escape unjust sentence vs. delay just judgment)
  (M.licetAppellarePropterConfidentiamIustaeCausae ∧
   ¬ M.licetAppellareAdFrustrandumIudiciumIustum ∧
   M.appellatioMoralemSpeciemHabetExIntentione ∧
   M.ordoModalis.possibile M.licetAppellarePropterConfidentiamIustaeCausae) ∧
  -- q69.a4: Justly condemned may not violently resist; unjustly condemned may resist absent scandal
  (¬ M.iusteCondemnatusLiciteSeDefenditViolentia ∧
   M.iniusteCondemnatusPotestResistereSineScandalo ∧
   M.iustaCondemnatioExigitSubordinationemBonoCommuni)

/-- Core doctrinal conjunction for `ST II-II, q. 70` (aa. 1-4: De iniustitia ex parte testis). -/
def body_q70 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  -- q70.a1: Obligation to testify under just precept or to rescue an innocent person
  (M.homoTeneturTestimoniumFerreSubPraeceptoIusto ∧
   ¬ M.homoTeneturTestimoniumFerreContraIustitiam ∧
   M.testimoniumRequiriturAdLiberandumInnocentem) ∧
  -- q70.a2: Two or three witnesses suffice with probable moral certitude
  (M.duorumVelTriumTestimoniumSufficitMoraliter ∧
   ¬ M.requiriturCertitudoInfallibilisDemonstrativaInIudicio ∧
   M.certitudoProbabilisUtInPluribusSufficit) ∧
  -- q70.a3: Testimony may be rejected without personal sin via positive law
  (M.testimoniumPotestRepelliAbsqueCulpaTestis ∧
   ¬ M.omnisRepulsioTestisSupponitPeccatumMortaleTestis ∧
   M.repulsioTestisFitIurePositivoPropterInidoneitatem ∧
   M.speciesIurisTestium = .iusPositivum ∧
   M.derivatioLegisTestium = .determinatio) ∧
  -- q70.a4: False evidence in judgment is always mortal sin with threefold deformity
  (M.falsumTestimoniumInIudicioEstSemperPeccatumMortale ∧
   ¬ M.falsumTestimoniumInIudicioPotestEsseVenialeTantum ∧
   M.triplexDeformitasFalsiTestimonii .periuriumContraDeum ∧
   M.triplexDeformitasFalsiTestimonii .iniuriaContraIudicem ∧
   M.triplexDeformitasFalsiTestimonii .nocumentumContraProximum ∧
   M.genusActusIudicialis = .actusHumanus)

/-- Core doctrinal conjunction for `ST II-II, q. 71` (aa. 1-4: De iniustitia ex parte advocati). -/
def body_q71 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  -- q71.a1: Defense of the poor binds as mercy in circumstantial necessity
  (M.advocatusTeneturPauperibusPatrocinariInNecessitate ∧
   ¬ M.advocatusTeneturOmniPauperiAbsqueCircumstantia ∧
   M.patrociniumPauperumPertinetAdMisericordiam) ∧
  -- q71.a2: Law fittingly debars unfit or status-incompatible persons from advocacy
  (M.ordoModalis.conveniens M.lexConvenienterArcetQuosdamAbOfficioAdvocati ∧
   M.lexConvenienterArcetQuosdamAbOfficioAdvocati ∧
   ¬ M.nullusDebetArceriAbOfficioAdvocati ∧
   M.inidoneitasVelIndecentiaStatusArcetAbAdvocatione) ∧
  -- q71.a3: Advocate sins by knowingly defending an unjust cause and owes restitution
  (M.advocatusSciensIniustamCausamDefendensPeccat ∧
   ¬ M.advocatoLicetScienterDefendereIniustamCausam ∧
   M.cooperatioPerConsiliumInIniuriaObligatAdRestitutionem) ∧
  -- q71.a4: Advocate may justly accept a moderate fee for unowed labor
  (M.licetAdvocatoAccipereModeratumStipendiumProLabore ∧
   ¬ M.semperEstIllicitumAdvocatoAcciperePecuniam ∧
   M.mercesAdvocatiServatMediumReiCommutativum)

/-- Core doctrinal conjunction for `ST II-II, q. 72` (aa. 1-4: De contumelia). -/
def body_q72 (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  -- q72.a1: Reviling properly consists in words signifying dishonor
  (M.contumeliaProprieConsistitInVerbis ∧
   ¬ M.contumeliaNulloModoConsistitInVerbis ∧
   M.verbaSignantContemptumEtDeordinationemHonoris) ∧
  -- q72.a2: Serious reviling is mortal sin simpliciter; light jesting is venial secundum quid
  (M.contumeliaSeriaExContemptuEstPeccatumMortale ∧
   ¬ M.omnisContumeliaIocularisEstSemperMortalis ∧
   M.contumeliaIocularisSineAnimoDeonorandiEstVenialis ∧
   M.qualContumelia.simpliciter ratio_ContumeliaSeria ∧
   ¬ M.qualContumelia.simpliciter ratio_ContumeliaIocularis ∧
   M.qualContumelia.secundumQuid .perAccidens ratio_ContumeliaIocularis ∧
   M.causalitasIocularisInContumelia = .perAccidens) ∧
  -- q72.a3: Patience requires interior readiness; checking revilers may serve the common good
  (M.patientiaExigitPraeparationemAnimiNonOmissionemCorrectionis ∧
   ¬ M.numquamLicetContumeliosumReprimere ∧
   M.repressioContumeliaeOrdinaturAdBonumCommuneVelEmendationem) ∧
  -- q72.a4: Reviling arises per se and principally from anger
  (M.contumeliaOriturPerSeEtPrincipaliterExIra ∧
   ¬ M.contumeliaOriturPerSeExSolaInvidiaNonExIra ∧
   M.iraAppetitVindictamApertePerVerba ∧
   M.causalitasIraeInContumelia = .perSe)

/-- Conjunction of all 20 bijective Disputatio resolution topologies (0 non-bijective articles). -/
def body_disputatio (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  (disputatio_q68_a1 M ∧ disputatio_q68_a2 M ∧ disputatio_q68_a3 M ∧ disputatio_q68_a4 M) ∧
  (disputatio_q69_a1 M ∧ disputatio_q69_a2 M ∧ disputatio_q69_a3 M ∧ disputatio_q69_a4 M) ∧
  (disputatio_q70_a1 M ∧ disputatio_q70_a2 M ∧ disputatio_q70_a3 M ∧ disputatio_q70_a4 M) ∧
  (disputatio_q71_a1 M ∧ disputatio_q71_a2 M ∧ disputatio_q71_a3 M ∧ disputatio_q71_a4 M) ∧
  (disputatio_q72_a1 M ∧ disputatio_q72_a2 M ∧ disputatio_q72_a3 M ∧ disputatio_q72_a4 M)

/--
@provenance st_id="II-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius", "MediumRei", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 68-72, explicitly integrating ImplicitPremises IP-0681..IP-0685 and all 20 bijective Disputatio graphs so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  body_implicit_premises M ∧
  body_q68 M ∧
  body_q69 M ∧
  body_q70 M ∧
  body_q71 M ∧
  body_q72 M ∧
  body_disputatio M

/-! ### Per-Article Adjudicated Theorems (All 20 Articles) -/

/--
@provenance st_id="II-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius", "Lex"]
@english_summary "A person is bound to accuse public crimes detrimental to the common good (IP-0681), whereas secret faults amenable to private fraternal correction need not be publicly accused."
-/
theorem thm_II_II_q68_a1 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0681_subordinatio_bono_communi_et_retributio_iudicii ∧
    M.homoTeneturAccusareCrimenPublicum ∧
    ¬ M.homoSemperTeneturAccusareOccultumSineCorrectione ∧
    M.accusatioOrdinaturAdBonumCommune ∧
    M.lexIudicialis.adBonumCommune ∧
    M.lexIudicialis.aCuraCommunitatis ∧
    M.lexIudicialis.praecipit .accusatioPublica := by
  rcases hB with ⟨hIP, hQ68, _⟩
  rcases hIP with ⟨h0681, _⟩
  rcases hQ68 with ⟨⟨h1, h2, h3, hLex, hPraec⟩, _⟩
  have hComm := (M.ip.bridge_ip_0681_bonum_commune_et_medium_rei h0681).1 M.lexIudicialis hLex
  exact ⟨h0681, h1, h2, h3, hComm.1, hComm.2, hPraec⟩

/--
@provenance st_id="II-II.q68.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusPositivum", "LexHumana", "Possibile"]
@english_summary "In judicial proceedings by way of accusation, the indictment must be made in writing to ensure procedural certainty and guard against rash charges in contingent matters (IP-0682)."
-/
theorem thm_II_II_q68_a2 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri ∧
    M.accusatioFaciendaEstInScriptis ∧
    ¬ M.accusatioVerbalisSolaSufficitInIudicioAccusationis ∧
    M.lexIudicialis.praecipit .accusatioInScriptis := by
  rcases hB with ⟨hIP, hQ68, _⟩
  rcases hIP with ⟨_, h0682, _⟩
  rcases hQ68 with ⟨_, ⟨h1, h2, h3⟩, _⟩
  exact ⟨h0682, h1, h2, h3⟩

/--
@provenance st_id="II-II.q68.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius", "Intentio"]
@english_summary "Because accusation is ordered to the common good, it is rendered unjust by calumny (false charges), collusion (concealing truth), and evasion (unjust abandonment) (IP-0681)."
-/
theorem thm_II_II_q68_a3 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0681_subordinatio_bono_communi_et_retributio_iudicii ∧
    M.accusatioVitiaturPerCalumniamPraevaricationemTergiversationem ∧
    ¬ M.calumniaInAccusationeEstLicita ∧
    M.vitiumAccusationisImpeditBonumCommune .calumnia ∧
    M.vitiumAccusationisImpeditBonumCommune .praevaricatio ∧
    M.vitiumAccusationisImpeditBonumCommune .tergiversatio := by
  rcases hB with ⟨hIP, hQ68, _⟩
  rcases hIP with ⟨h0681, _⟩
  rcases hQ68 with ⟨_, _, ⟨h1, h2, h3, h4, h5⟩, _⟩
  exact ⟨h0681, h1, h2, h3, h4, h5⟩

/--
@provenance st_id="II-II.q68.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "Intentio", "Ius"]
@english_summary "An accuser who calumniates maliciously is bound to the punishment of retaliation (poena talionis) by objective equality of justice (medium rei), unlike one who fails in proof in good faith (IP-0681)."
-/
theorem thm_II_II_q68_a4 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0681_subordinatio_bono_communi_et_retributio_iudicii ∧
    M.calumniatorTeneturAdPoenamTalionis ∧
    ¬ M.deficiensAProbationeBonaFideSemperPuniturTalione ∧
    M.poenaTalionisAttenditMediumReiEtIntentionem ∧
    M.mediumIudicii = .mediumRei ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) := by
  rcases hB with ⟨hIP, hQ68, _⟩
  rcases hIP with ⟨h0681, _⟩
  rcases hQ68 with ⟨_, _, _, ⟨h1, h2, h3, h4⟩⟩
  have hMed := (M.ip.bridge_ip_0681_bonum_commune_et_medium_rei h0681).2
  exact ⟨h0681, h1, h2, h3, h4, hMed⟩

/--
@provenance st_id="II-II.q69.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Ius", "Simpliciter", "SecundumQuid"]
@english_summary "Denying the truth when lawfully interrogated according to judicial order is a mortal sin, whereas when legal order is lacking one may withhold unowed truth without lying (IP-0682)."
-/
theorem thm_II_II_q69_a1 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri ∧
    M.negareVeritatemLegitimeInterrogatusEstMortale ∧
    ¬ M.reusTeneturSemperFateriSineOrdineIuris ∧
    M.licetCelareVeritatemNonDebitamSineMendacio := by
  rcases hB with ⟨hIP, _, hQ69, _⟩
  rcases hIP with ⟨_, h0682, _⟩
  rcases hQ69 with ⟨⟨h1, h2, h3⟩, _⟩
  exact ⟨h0682, h1, h2, h3⟩

/--
@provenance st_id="II-II.q69.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Ratio"]
@english_summary "It is never lawful for the accused to defend himself with calumnies or falsehoods; prudent concealment of unowed truth differs conceptually (differens ratione) from uttering falsehood (IP-0682)."
-/
theorem thm_II_II_q69_a2 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri ∧
    ¬ M.licetReoSeCalumnioseDefendere ∧
    M.celareVeritatemDistinguiturADicereFalsum ∧
    M.defensioPerMendaciumEstIllicita ∧
    M.distCelareVsMentiri.idemRe ratio_Defensio ratio_Defensio ∧
    M.distCelareVsMentiri.differensRatione ratio_CelareVeritatem ratio_DicereFalsum ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe ratio_Defensio ratio_Defensio ∧
      D.differensRatione ratio_CelareVeritatem ratio_DicereFalsum) := by
  rcases hB with ⟨hIP, _, hQ69, _⟩
  rcases hIP with ⟨_, h0682, _⟩
  rcases hQ69 with ⟨_, ⟨h1, h2, h3, h4, h5⟩, _⟩
  have hDist := (M.ip.bridge_ip_0682_certitudo_et_celatio h0682).2.2
  exact ⟨h0682, h1, h2, h3, h4, h5, hDist⟩

/--
@provenance st_id="II-II.q69.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Ius", "Possibile"]
@english_summary "Appealing from judgment is morally specified by intention: lawful when done out of confidence in a just cause to escape an unjust sentence, unlawful when intended to frustrate justice (IP-0682)."
-/
theorem thm_II_II_q69_a3 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri ∧
    M.licetAppellarePropterConfidentiamIustaeCausae ∧
    ¬ M.licetAppellareAdFrustrandumIudiciumIustum ∧
    M.appellatioMoralemSpeciemHabetExIntentione ∧
    M.ordoModalis.possibile M.licetAppellarePropterConfidentiamIustaeCausae := by
  rcases hB with ⟨hIP, _, hQ69, _⟩
  rcases hIP with ⟨_, h0682, _⟩
  rcases hQ69 with ⟨_, _, ⟨h1, h2, h3, h4⟩, _⟩
  exact ⟨h0682, h1, h2, h3, h4⟩

/--
@provenance st_id="II-II.q69.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius"]
@english_summary "A person justly condemned to death may not violently resist public execution ordered to the common good, whereas one condemned unjustly may resist unless scandal forbids it (IP-0681)."
-/
theorem thm_II_II_q69_a4 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0681_subordinatio_bono_communi_et_retributio_iudicii ∧
    ¬ M.iusteCondemnatusLiciteSeDefenditViolentia ∧
    M.iniusteCondemnatusPotestResistereSineScandalo ∧
    M.iustaCondemnatioExigitSubordinationemBonoCommuni := by
  rcases hB with ⟨hIP, _, hQ69, _⟩
  rcases hIP with ⟨h0681, _⟩
  rcases hQ69 with ⟨_, _, _, ⟨h1, h2, h3⟩⟩
  exact ⟨h0681, h1, h2, h3⟩

/--
@provenance st_id="II-II.q70.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius"]
@english_summary "A person is bound to give testimony when commanded by a legitimate superior in accordance with justice or when necessary to rescue an innocent person (IP-0681)."
-/
theorem thm_II_II_q70_a1 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0681_subordinatio_bono_communi_et_retributio_iudicii ∧
    M.homoTeneturTestimoniumFerreSubPraeceptoIusto ∧
    ¬ M.homoTeneturTestimoniumFerreContraIustitiam ∧
    M.testimoniumRequiriturAdLiberandumInnocentem := by
  rcases hB with ⟨hIP, _, _, hQ70, _⟩
  rcases hIP with ⟨h0681, _⟩
  rcases hQ70 with ⟨⟨h1, h2, h3⟩, _⟩
  exact ⟨h0681, h1, h2, h3⟩

/--
@provenance st_id="II-II.q70.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Possibile", "Ratio"]
@english_summary "In contingent human judgments where demonstrative infallibility cannot be demanded, the concordant testimony of two or three witnesses provides sufficient moral certitude ut in pluribus (IP-0682)."
-/
theorem thm_II_II_q70_a2 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri ∧
    M.duorumVelTriumTestimoniumSufficitMoraliter ∧
    ¬ M.requiriturCertitudoInfallibilisDemonstrativaInIudicio ∧
    M.certitudoProbabilisUtInPluribusSufficit := by
  rcases hB with ⟨hIP, _, _, hQ70, _⟩
  rcases hIP with ⟨_, h0682, _⟩
  rcases hQ70 with ⟨_, ⟨h1, h2, h3⟩, _⟩
  exact ⟨h0682, h1, h2, h3⟩

/--
@provenance st_id="II-II.q70.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusPositivum", "LexHumana"]
@english_summary "Human positive law (determinationes) rightly rejects the testimony of certain persons without personal fault or mortal sin due to legal presumption or incapacity (IP-0682)."
-/
theorem thm_II_II_q70_a3 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0682_certitudo_moralis_et_distinguo_celare_vs_mentiri ∧
    M.testimoniumPotestRepelliAbsqueCulpaTestis ∧
    ¬ M.omnisRepulsioTestisSupponitPeccatumMortaleTestis ∧
    M.repulsioTestisFitIurePositivoPropterInidoneitatem ∧
    M.speciesIurisTestium = .iusPositivum ∧
    M.derivatioLegisTestium = .determinatio ∧
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum) ∧
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) := by
  rcases hB with ⟨hIP, _, _, hQ70, _⟩
  rcases hIP with ⟨_, h0682, _⟩
  rcases hQ70 with ⟨_, _, ⟨h1, h2, h3, h4, h5⟩, _⟩
  have hBridge := M.ip.bridge_ip_0682_certitudo_et_celatio h0682
  exact ⟨h0682, h1, h2, h3, h4, h5, hBridge.1, hBridge.2.1⟩

/--
@provenance st_id="II-II.q70.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PerSe"]
@english_summary "Giving false evidence in judgment is always a mortal sin by its threefold deformity: perjury against God, injustice toward the judge, and injury against one's neighbor (IP-0683)."
-/
theorem thm_II_II_q70_a4 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0683_cooperatio_in_iniuria_et_commutatio_patrocinii ∧
    M.falsumTestimoniumInIudicioEstSemperPeccatumMortale ∧
    ¬ M.falsumTestimoniumInIudicioPotestEsseVenialeTantum ∧
    M.triplexDeformitasFalsiTestimonii .periuriumContraDeum ∧
    M.triplexDeformitasFalsiTestimonii .iniuriaContraIudicem ∧
    M.triplexDeformitasFalsiTestimonii .nocumentumContraProximum ∧
    M.genusActusIudicialis = .actusHumanus ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) := by
  rcases hB with ⟨hIP, _, _, hQ70, _⟩
  rcases hIP with ⟨_, _, h0683, _⟩
  rcases hQ70 with ⟨_, _, _, ⟨h1, h2, h3, h4, h5, h6⟩⟩
  have hAct := (M.ip.bridge_ip_0683_actus_et_commutatio h0683).1
  exact ⟨h0683, h1, h2, h3, h4, h5, h6, hAct⟩

/--
@provenance st_id="II-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "SecundumQuid"]
@english_summary "Defending the suits of the poor belongs to works of mercy and binds an advocate under circumstantial necessity rather than unconditionally without regard to time or duties (IP-0683)."
-/
theorem thm_II_II_q71_a1 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0683_cooperatio_in_iniuria_et_commutatio_patrocinii ∧
    M.advocatusTeneturPauperibusPatrocinariInNecessitate ∧
    ¬ M.advocatusTeneturOmniPauperiAbsqueCircumstantia ∧
    M.patrociniumPauperumPertinetAdMisericordiam := by
  rcases hB with ⟨hIP, _, _, _, hQ71, _⟩
  rcases hIP with ⟨_, _, h0683, _⟩
  rcases hQ71 with ⟨⟨h1, h2, h3⟩, _⟩
  exact ⟨h0683, h1, h2, h3⟩

/--
@provenance st_id="II-II.q71.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Possibile", "LexHumana"]
@english_summary "It is fitting (conveniens) and possible for human law to debar certain persons from the office of advocate due to personal inability or unseemliness of state (IP-0684)."
-/
theorem thm_II_II_q71_a2 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0684_honor_debitus_significatio_verborum_et_patientia ∧
    M.ordoModalis.conveniens M.lexConvenienterArcetQuosdamAbOfficioAdvocati ∧
    M.ordoModalis.possibile M.lexConvenienterArcetQuosdamAbOfficioAdvocati ∧
    M.lexConvenienterArcetQuosdamAbOfficioAdvocati ∧
    ¬ M.nullusDebetArceriAbOfficioAdvocati ∧
    M.inidoneitasVelIndecentiaStatusArcetAbAdvocatione := by
  rcases hB with ⟨hIP, _, _, _, hQ71, _⟩
  rcases hIP with ⟨_, _, h0683, h0684, _⟩
  rcases hQ71 with ⟨_, ⟨h1, h2, h3, h4⟩, _⟩
  have hPoss := (M.ip.bridge_ip_0683_actus_et_commutatio h0683).2 M.ordoModalis
    M.lexConvenienterArcetQuosdamAbOfficioAdvocati h1
  exact ⟨h0684, h1, hPoss, h2, h3, h4⟩

/--
@provenance st_id="II-II.q71.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "PeccatumMortale", "Ius"]
@english_summary "An advocate who knowingly defends an unjust cause sins by cooperating via counsel and assistance in injury and is bound to restitution (IP-0683)."
-/
theorem thm_II_II_q71_a3 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0683_cooperatio_in_iniuria_et_commutatio_patrocinii ∧
    M.advocatusSciensIniustamCausamDefendensPeccat ∧
    ¬ M.advocatoLicetScienterDefendereIniustamCausam ∧
    M.cooperatioPerConsiliumInIniuriaObligatAdRestitutionem := by
  rcases hB with ⟨hIP, _, _, _, hQ71, _⟩
  rcases hIP with ⟨_, _, h0683, _⟩
  rcases hQ71 with ⟨_, _, ⟨h1, h2, h3⟩, _⟩
  exact ⟨h0683, h1, h2, h3⟩

/--
@provenance st_id="II-II.q71.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "Ius"]
@english_summary "An advocate may justly receive a moderate fee according to commutative equivalence (medium rei) for professional skill and labor not owed gratuitously (IP-0683)."
-/
theorem thm_II_II_q71_a4 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0683_cooperatio_in_iniuria_et_commutatio_patrocinii ∧
    M.licetAdvocatoAccipereModeratumStipendiumProLabore ∧
    ¬ M.semperEstIllicitumAdvocatoAcciperePecuniam ∧
    M.mercesAdvocatiServatMediumReiCommutativum := by
  rcases hB with ⟨hIP, _, _, _, hQ71, _⟩
  rcases hIP with ⟨_, _, h0683, _⟩
  rcases hQ71 with ⟨_, _, _, ⟨h1, h2, h3⟩⟩
  exact ⟨h0683, h1, h2, h3⟩

/--
@provenance st_id="II-II.q72.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "PerSe"]
@english_summary "Reviling (contumelia) denotes dishonoring another and properly consists in words, which function per se as conventional signs of contempt (IP-0684)."
-/
theorem thm_II_II_q72_a1 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0684_honor_debitus_significatio_verborum_et_patientia ∧
    M.contumeliaProprieConsistitInVerbis ∧
    ¬ M.contumeliaNulloModoConsistitInVerbis ∧
    M.verbaSignantContemptumEtDeordinationemHonoris := by
  rcases hB with ⟨hIP, _, _, _, _, hQ72, _⟩
  rcases hIP with ⟨_, _, _, h0684, _⟩
  rcases hQ72 with ⟨⟨h1, h2, h3⟩, _⟩
  exact ⟨h0684, h1, h2, h3⟩

/--
@provenance st_id="II-II.q72.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "Serious intentional reviling is a mortal sin simpliciter as robbing another of due honor, whereas light jesting without malice is a venial sin secundum quid and per accidens (IP-0684)."
-/
theorem thm_II_II_q72_a2 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0684_honor_debitus_significatio_verborum_et_patientia ∧
    M.contumeliaSeriaExContemptuEstPeccatumMortale ∧
    ¬ M.omnisContumeliaIocularisEstSemperMortalis ∧
    M.contumeliaIocularisSineAnimoDeonorandiEstVenialis ∧
    M.qualContumelia.simpliciter ratio_ContumeliaSeria ∧
    ¬ M.qualContumelia.simpliciter ratio_ContumeliaIocularis ∧
    M.qualContumelia.secundumQuid .perAccidens ratio_ContumeliaIocularis ∧
    M.causalitasIocularisInContumelia = .perAccidens ∧
    (∃ P : QualifiedPred Ratio CausalitasModus,
      ¬ P.simpliciter ratio_ContumeliaIocularis ∧
      P.secundumQuid .perAccidens ratio_ContumeliaIocularis) := by
  rcases hB with ⟨hIP, _, _, _, _, hQ72, _⟩
  rcases hIP with ⟨_, _, _, h0684, _⟩
  rcases hQ72 with ⟨_, ⟨h1, h2, h3, h4, h5, h6, h7⟩, _⟩
  have hQual := M.ip.bridge_ip_0684_honor_et_gravitas h0684
  exact ⟨h0684, h1, h2, h3, h4, h5, h6, h7, hQual⟩

/--
@provenance st_id="II-II.q72.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Intentio"]
@english_summary "Patience requires interior readiness of mind (praeparatio animi) to bear reviling, yet allows checking revilers when required for their amendment or the common good (IP-0684)."
-/
theorem thm_II_II_q72_a3 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0684_honor_debitus_significatio_verborum_et_patientia ∧
    M.patientiaExigitPraeparationemAnimiNonOmissionemCorrectionis ∧
    ¬ M.numquamLicetContumeliosumReprimere ∧
    M.repressioContumeliaeOrdinaturAdBonumCommuneVelEmendationem := by
  rcases hB with ⟨hIP, _, _, _, _, hQ72, _⟩
  rcases hIP with ⟨_, _, _, h0684, _⟩
  rcases hQ72 with ⟨_, _, ⟨h1, h2, h3⟩, _⟩
  exact ⟨h0684, h1, h2, h3⟩

/--
@provenance st_id="II-II.q72.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens"]
@english_summary "Reviling arises per se and principally from anger (ira), which openly and impulsively seeks immediate vengeance for a slight, rather than from hidden envy or sloth (IP-0685)."
-/
theorem thm_II_II_q72_a4 (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0685_psychologia_irae_origo_contumeliae ∧
    M.contumeliaOriturPerSeEtPrincipaliterExIra ∧
    ¬ M.contumeliaOriturPerSeExSolaInvidiaNonExIra ∧
    M.iraAppetitVindictamApertePerVerba ∧
    M.causalitasIraeInContumelia = .perSe ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) := by
  rcases hB with ⟨hIP, _, _, _, _, hQ72, _⟩
  rcases hIP with ⟨_, _, _, _, h0685⟩
  rcases hQ72 with ⟨_, _, _, ⟨h1, h2, h3, h4⟩⟩
  have hCaus := M.ip.bridge_ip_0685_causa_per_se_irae h0685
  exact ⟨h0685, h1, h2, h3, h4, hCaus⟩

/-! ### Explicit Disputatio Soundness Theorem (0 Non-Bijective Articles) -/

/--
@provenance st_id="II-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Certifies all 20 articles across ST II-II qq. 68-72 follow a bijective 3-OBJ / 1-SC / 3-RES Disputatio topology with zero non-bijective articles."
-/
theorem disputatio_all_twenty_bijective
    (M : II_II_Q68_Q72_DeIustitiaState) (hB : RespondeoBody M) :
    (¬ M.estArticulusNonBijectivus id_II_II_q68_a1 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q68_a2 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q68_a3 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q68_a4) ∧
    (¬ M.estArticulusNonBijectivus id_II_II_q69_a1 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q69_a2 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q69_a3 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q69_a4) ∧
    (¬ M.estArticulusNonBijectivus id_II_II_q70_a1 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q70_a2 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q70_a3 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q70_a4) ∧
    (¬ M.estArticulusNonBijectivus id_II_II_q71_a1 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q71_a2 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q71_a3 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q71_a4) ∧
    (¬ M.estArticulusNonBijectivus id_II_II_q72_a1 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q72_a2 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q72_a3 ∧
     ¬ M.estArticulusNonBijectivus id_II_II_q72_a4) := by
  rcases hB with ⟨_, _, _, _, _, _, hD⟩
  rcases hD with ⟨⟨h68_1, h68_2, h68_3, h68_4⟩,
                  ⟨h69_1, h69_2, h69_3, h69_4⟩,
                  ⟨h70_1, h70_2, h70_3, h70_4⟩,
                  ⟨h71_1, h71_2, h71_3, h71_4⟩,
                  ⟨h72_1, h72_2, h72_3, h72_4⟩⟩
  exact ⟨⟨h68_1.1, h68_2.1, h68_3.1, h68_4.1⟩,
         ⟨h69_1.1, h69_2.1, h69_3.1, h69_4.1⟩,
         ⟨h70_1.1, h70_2.1, h70_3.1, h70_4.1⟩,
         ⟨h71_1.1, h71_2.1, h71_3.1, h71_4.1⟩,
         ⟨h72_1.1, h72_2.1, h72_3.1, h72_4.1⟩⟩

/-! ### Constructive Consistency, Non-Vacuity, and Physics-Invariance Checks -/

/-- Canonical Ω₀ witness satisfying `RespondeoBody` for Verifier instantiation and mutant flipping. -/
def canonicalWitness : II_II_Q68_Q72_DeIustitiaState where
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
  lexIudicialis := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun x => x = .accusatioPublica ∨ x = .accusatioInScriptis
  }
  mediumIudicii := .mediumRei
  genusActusIudicialis := .actusHumanus
  speciesIurisTestium := .iusPositivum
  derivatioLegisTestium := .determinatio
  distCelareVsMentiri := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualContumelia := {
    simpliciter := fun r => r = ratio_ContumeliaSeria
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_ContumeliaIocularis
  }
  causalitasIraeInContumelia := .perSe
  causalitasIocularisInContumelia := .perAccidens
  homoTeneturAccusareCrimenPublicum := True
  homoSemperTeneturAccusareOccultumSineCorrectione := False
  accusatioOrdinaturAdBonumCommune := True
  accusatioFaciendaEstInScriptis := True
  accusatioVerbalisSolaSufficitInIudicioAccusationis := False
  accusatioVitiaturPerCalumniamPraevaricationemTergiversationem := True
  calumniaInAccusationeEstLicita := False
  vitiumAccusationisImpeditBonumCommune := fun _ => True
  calumniatorTeneturAdPoenamTalionis := True
  deficiensAProbationeBonaFideSemperPuniturTalione := False
  poenaTalionisAttenditMediumReiEtIntentionem := True
  negareVeritatemLegitimeInterrogatusEstMortale := True
  reusTeneturSemperFateriSineOrdineIuris := False
  licetCelareVeritatemNonDebitamSineMendacio := True
  licetReoSeCalumnioseDefendere := False
  celareVeritatemDistinguiturADicereFalsum := True
  defensioPerMendaciumEstIllicita := True
  licetAppellarePropterConfidentiamIustaeCausae := True
  licetAppellareAdFrustrandumIudiciumIustum := False
  appellatioMoralemSpeciemHabetExIntentione := True
  iusteCondemnatusLiciteSeDefenditViolentia := False
  iniusteCondemnatusPotestResistereSineScandalo := True
  iustaCondemnatioExigitSubordinationemBonoCommuni := True
  homoTeneturTestimoniumFerreSubPraeceptoIusto := True
  homoTeneturTestimoniumFerreContraIustitiam := False
  testimoniumRequiriturAdLiberandumInnocentem := True
  duorumVelTriumTestimoniumSufficitMoraliter := True
  requiriturCertitudoInfallibilisDemonstrativaInIudicio := False
  certitudoProbabilisUtInPluribusSufficit := True
  testimoniumPotestRepelliAbsqueCulpaTestis := True
  omnisRepulsioTestisSupponitPeccatumMortaleTestis := False
  repulsioTestisFitIurePositivoPropterInidoneitatem := True
  falsumTestimoniumInIudicioEstSemperPeccatumMortale := True
  falsumTestimoniumInIudicioPotestEsseVenialeTantum := False
  triplexDeformitasFalsiTestimonii := fun _ => True
  advocatusTeneturPauperibusPatrocinariInNecessitate := True
  advocatusTeneturOmniPauperiAbsqueCircumstantia := False
  patrociniumPauperumPertinetAdMisericordiam := True
  lexConvenienterArcetQuosdamAbOfficioAdvocati := True
  nullusDebetArceriAbOfficioAdvocati := False
  inidoneitasVelIndecentiaStatusArcetAbAdvocatione := True
  advocatusSciensIniustamCausamDefendensPeccat := True
  advocatoLicetScienterDefendereIniustamCausam := False
  cooperatioPerConsiliumInIniuriaObligatAdRestitutionem := True
  licetAdvocatoAccipereModeratumStipendiumProLabore := True
  semperEstIllicitumAdvocatoAcciperePecuniam := False
  mercesAdvocatiServatMediumReiCommutativum := True
  contumeliaProprieConsistitInVerbis := True
  contumeliaNulloModoConsistitInVerbis := False
  verbaSignantContemptumEtDeordinationemHonoris := True
  contumeliaSeriaExContemptuEstPeccatumMortale := True
  omnisContumeliaIocularisEstSemperMortalis := False
  contumeliaIocularisSineAnimoDeonorandiEstVenialis := True
  patientiaExigitPraeparationemAnimiNonOmissionemCorrectionis := True
  numquamLicetContumeliosumReprimere := False
  repressioContumeliaeOrdinaturAdBonumCommuneVelEmendationem := True
  contumeliaOriturPerSeEtPrincipaliterExIra := True
  contumeliaOriturPerSeExSolaInvidiaNonExIra := False
  iraAppetitVindictamApertePerVerba := True
  numObiectiones := fun _ => 3
  numSedContra := fun _ => 1
  numResponsiones := fun _ => 3
  resolvit := fun aid res obj mode =>
    (res = 1 ∧ obj = 1 ∧
      if aid = id_II_II_q68_a4 ∨ aid = id_II_II_q70_a4 then mode = .distinguishedSecundumQuid
      else mode = .refutedPremise) ∨
    (res = 2 ∧ obj = 2 ∧
      if aid = id_II_II_q69_a1 ∨ aid = id_II_II_q70_a1 then mode = .distinguishedSecundumQuid
      else mode = .refutedPremise) ∨
    (res = 3 ∧ obj = 3 ∧
      if aid = id_II_II_q68_a3 then mode = .distinguishedSecundumQuid
      else mode = .refutedPremise)
  directeResponsus := fun _ _ => False
  estArticulusNonBijectivus := fun _ => False

/--
@provenance st_id="II-II.q72.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius", "PeccatumMortale"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q68_Q72_DeIustitiaState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_0681_holds, defaultIP_0682_holds, defaultIP_0683_holds,
           defaultIP_0684_holds, defaultIP_0685_holds⟩, ?_⟩
  simp [body_q68, body_q69, body_q70, body_q71, body_q72, body_disputatio,
        canonicalWitness, estLexVera,
        ratio_Defensio, ratio_CelareVeritatem, ratio_DicereFalsum,
        ratio_ContumeliaIocularis, ratio_ContumeliaSeria,
        disputatio_q68_a1, disputatio_q68_a2, disputatio_q68_a3, disputatio_q68_a4,
        disputatio_q69_a1, disputatio_q69_a2, disputatio_q69_a3, disputatio_q69_a4,
        disputatio_q70_a1, disputatio_q70_a2, disputatio_q70_a3, disputatio_q70_a4,
        disputatio_q71_a1, disputatio_q71_a2, disputatio_q71_a3, disputatio_q71_a4,
        disputatio_q72_a1, disputatio_q72_a2, disputatio_q72_a3, disputatio_q72_a4,
        id_II_II_q68_a1, id_II_II_q68_a2, id_II_II_q68_a3, id_II_II_q68_a4,
        id_II_II_q69_a1, id_II_II_q69_a2, id_II_II_q69_a3, id_II_II_q69_a4,
        id_II_II_q70_a1, id_II_II_q70_a2, id_II_II_q70_a3, id_II_II_q70_a4,
        id_II_II_q71_a1, id_II_II_q71_a2, id_II_II_q71_a3, id_II_II_q71_a4,
        id_II_II_q72_a1, id_II_II_q72_a2, id_II_II_q72_a3, id_II_II_q72_a4]

/--
@provenance st_id="II-II.q69.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Non-vacuity proof demonstrating representative counterfeit mutant states (lawful calumnious defense, non-mortal false judicial witness, or always-mortal playful reviling) violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q68_Q72_DeIustitiaState, M.licetReoSeCalumnioseDefendere ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q68_Q72_DeIustitiaState, M.falsumTestimoniumInIudicioPotestEsseVenialeTantum ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q68_Q72_DeIustitiaState, M.omnisContumeliaIocularisEstSemperMortalis ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with licetReoSeCalumnioseDefendere := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with falsumTestimoniumInIudicioPotestEsseVenialeTantum := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with omnisContumeliaIocularisEstSemperMortalis := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q69_a2 _ hB).2.1 trivial
  · intro hB
    exact (thm_II_II_q70_a4 _ hB).2.2.1 trivial
  · intro hB
    exact (thm_II_II_q72_a2 _ hB).2.2.1 trivial

/--
@provenance st_id="II-II.q69.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Esse"]
@english_summary "Physics-invariance witness certifying RespondeoBody remains satisfiable even when 13th-century PhysicalCosmology (IP-PHYS-0681) fails under ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q68_Q72_DeIustitiaState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q68_Q72_DeIustitia.ip_phys_0681_incidental_natural_impulse_and_humoral_framing
        ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_satisfiable, ip_phys_0681_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia
