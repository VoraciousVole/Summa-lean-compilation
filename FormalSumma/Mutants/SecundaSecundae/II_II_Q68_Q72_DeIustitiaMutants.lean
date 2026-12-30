import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q68_Q72_DeIustitia

/-!
@provenance st_id="II-II.q68.a4" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius", "MediumRei", "PeccatumMortale", "PeccatumVeniale", "Intentio", "Consilium", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant suite for ST II-II qq. 68-72 defining 5 doctrinal objection/counter-position mutants across qq. 68-72 and dual-proving for each that RespondeoBody refutes it and a counterfeit Ω₀-grounded state satisfies it while failing RespondeoBody."
-/
namespace FormalSumma.Mutants.II_II_Q68_Q72_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q68_Q72_DeIustitia
open FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia

/-- Local `Ω₀`-grounded modal order for counterfeit state construction (no Model import). -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim (omega0_non_trivial_agents h.2)
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h

/-- Local `Ω₀`-grounded judicial law structure for counterfeit state construction. -/
private def counterfeitLexIudicialis : Lex LocusIudicialis where
  estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
  adBonumCommune       := Ω₀.agents.length = 2
  aCuraCommunitatis    := paulusViator.graceAndHabits.synderesis = true
  promulgatio          := Ω₀.eucharistia = true
  praecipit            := fun x => x = .accusatioPublica ∨ x = .accusatioInScriptis

/-- Local baseline state in `Mutants` used to construct surgical single-field counterfeit models. -/
private def baselineCounterState :
    FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.II_II_Q68_Q72_DeIustitiaState where
  ip := defaultIP
  ordoModalis := counterfeitOrdoModalis
  lexIudicialis := counterfeitLexIudicialis
  mediumIudicii := .mediumRei
  genusActusIudicialis := .actusHumanus
  speciesIurisTestium := .iusPositivum
  derivatioLegisTestium := .determinatio
  distCelareVsMentiri :=
    { idemRe := fun a b => a = b
      differensRatione := fun a b => a ≠ b }
  qualContumelia :=
    { simpliciter := fun r => r = ratio_ContumeliaSeria
      secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_ContumeliaIocularis }
  causalitasIraeInContumelia := .perSe
  causalitasIocularisInContumelia := .perAccidens

  homoTeneturAccusareCrimenPublicum                    := Ω₀.agents.length = 2
  homoSemperTeneturAccusareOccultumSineCorrectione       := petrusViator = paulusViator
  accusatioOrdinaturAdBonumCommune                       := petrusViator.graceAndHabits.acquiredJustice = true
  accusatioFaciendaEstInScriptis                         := petrusViator.ecclesialBonds.jurisdiction = true
  accusatioVerbalisSolaSufficitInIudicioAccusationis     := Ω₀.agents.length = 1
  accusatioVitiaturPerCalumniamPraevaricationemTergiversationem :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  calumniaInAccusationeEstLicita                         := paulusViator.graceAndHabits.sanctifyingGrace = true
  vitiumAccusationisImpeditBonumCommune                  := fun _ => Ω₀.dimensioSust = true
  calumniatorTeneturAdPoenamTalionis                     :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  deficiensAProbationeBonaFideSemperPuniturTalione       := paulusViator = petrusViator
  poenaTalionisAttenditMediumReiEtIntentionem            := petrusViator.personId ≠ paulusViator.personId

  negareVeritatemLegitimeInterrogatusEstMortale          :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  reusTeneturSemperFateriSineOrdineIuris                 := Ω₀.eucharistia = false
  licetCelareVeritatemNonDebitamSineMendacio             := petrusViator.graceAndHabits.synderesis = true
  licetReoSeCalumnioseDefendere                          := paulusViator.characters.confirmation = true
  celareVeritatemDistinguiturADicereFalsum               :=
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia
  defensioPerMendaciumEstIllicita                        := paulusViator.graceAndHabits.charity = false
  licetAppellarePropterConfidentiamIustaeCausae          := petrusViator.statusViae = .inVia
  licetAppellareAdFrustrandumIudiciumIustum              := paulusViator.graceAndHabits.infusedVirtues = true
  appellatioMoralemSpeciemHabetExIntentione              := paulusViator.personId = 2
  iusteCondemnatusLiciteSeDefenditViolentia              := petrusViator.ecclesialBonds.matrimony = true
  iniusteCondemnatusPotestResistereSineScandalo          := paulusViator.statusViae = .inVia
  iustaCondemnatioExigitSubordinationemBonoCommuni       :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus

  homoTeneturTestimoniumFerreSubPraeceptoIusto           := petrusViator.personId = 1
  homoTeneturTestimoniumFerreContraIustitiam             := paulusViator.ecclesialBonds.vows = true
  testimoniumRequiriturAdLiberandumInnocentem            :=
    (stepSacramentum paulusViator none).characters.baptism = true
  duorumVelTriumTestimoniumSufficitMoraliter             := Ω₀.agents.length = 2
  requiriturCertitudoInfallibilisDemonstrativaInIudicio  := petrusViator.personId = 2
  certitudoProbabilisUtInPluribusSufficit                :=
    omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  testimoniumPotestRepelliAbsqueCulpaTestis              := paulusViator.graceAndHabits.synderesis = true
  omnisRepulsioTestisSupponitPeccatumMortaleTestis       := paulusViator.personId = 1
  repulsioTestisFitIurePositivoPropterInidoneitatem      :=
    omega0Ontologia.gradus .angelusMichael = .substantiaSeparataAngelus
  falsumTestimoniumInIudicioEstSemperPeccatumMortale     :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  falsumTestimoniumInIudicioPotestEsseVenialeTantum      := Ω₀.dimensioSust = false
  triplexDeformitasFalsiTestimonii                       :=
    fun _ => EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto

  advocatusTeneturPauperibusPatrocinariInNecessitate     := petrusViator.graceAndHabits.infusedVirtues = true
  advocatusTeneturOmniPauperiAbsqueCircumstantia         := petrusViator = paulusViator
  patrociniumPauperumPertinetAdMisericordiam             := petrusViator.graceAndHabits.charity = true
  lexConvenienterArcetQuosdamAbOfficioAdvocati           :=
    (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  nullusDebetArceriAbOfficioAdvocati                     := paulusViator.graceAndHabits.acquiredJustice = true
  inidoneitasVelIndecentiaStatusArcetAbAdvocatione       := petrusViator.characters.baptism = true
  advocatusSciensIniustamCausamDefendensPeccat           := petrusViator.characters.confirmation = true
  advocatoLicetScienterDefendereIniustamCausam           := paulusViator.ecclesialBonds.jurisdiction = true
  cooperatioPerConsiliumInIniuriaObligatAdRestitutionem  := paulusViator.ecclesialBonds.matrimony = true
  licetAdvocatoAccipereModeratumStipendiumProLabore      :=
    (stepActus petrusViator false false).graceAndHabits.sanctifyingGrace = true
  semperEstIllicitumAdvocatoAcciperePecuniam             := petrusViator.ecclesialBonds.vows = true
  mercesAdvocatiServatMediumReiCommutativum              := petrusViator.graceAndHabits.sanctifyingGrace = true

  contumeliaProprieConsistitInVerbis                     :=
    omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  contumeliaNulloModoConsistitInVerbis                   := paulusViator = petrusViator
  verbaSignantContemptumEtDeordinationemHonoris          := Ω₀.eucharistia = true
  contumeliaSeriaExContemptuEstPeccatumMortale           :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  omnisContumeliaIocularisEstSemperMortalis              := petrusViator.personId = 2
  contumeliaIocularisSineAnimoDeonorandiEstVenialis      :=
    (stepActus petrusViator false false).characters.baptism = true
  patientiaExigitPraeparationemAnimiNonOmissionemCorrectionis := petrusViator.graceAndHabits.acquiredJustice = true
  numquamLicetContumeliosumReprimere                     := paulusViator.characters.confirmation = true
  repressioContumeliaeOrdinaturAdBonumCommuneVelEmendationem := Ω₀.agents.length = 2
  contumeliaOriturPerSeEtPrincipaliterExIra              := petrusViator.graceAndHabits.synderesis = true
  contumeliaOriturPerSeExSolaInvidiaNonExIra             := petrusViator = paulusViator
  iraAppetitVindictamApertePerVerba                      := paulusViator.graceAndHabits.synderesis = true

  numObiectiones            := fun _ => 3
  numSedContra              := fun _ => 1
  numResponsiones           := fun _ => 3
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
  directeResponsus          := fun _ _ => petrusViator = paulusViator
  estArticulusNonBijectivus := fun _ => petrusViator = paulusViator

/-! ### Mutant 1: `OBJ_q68_a4_DeficiensBonaFidePuniturTalione` (`ST II-II, q. 68, a. 4`) -/

/--
@provenance st_id="II-II.q68.a4" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "Intentio", "Ius"]
@english_summary "Objection claiming even an accuser who fails in proof in good faith must suffer poena talionis, ignoring intentional malice vs. involuntary error."
-/
def OBJ_q68_a4_DeficiensBonaFidePuniturTalione
    (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  M.deficiensAProbationeBonaFideSemperPuniturTalione

theorem OBJ_q68_a4_DeficiensBonaFidePuniturTalione_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.RespondeoBody M →
      ¬ OBJ_q68_a4_DeficiensBonaFidePuniturTalione M := by
  intro M hB hMut
  rcases thm_II_II_q68_a4 M hB with ⟨_, _, hNonTalio, _⟩
  exact hNonTalio hMut

theorem OBJ_q68_a4_DeficiensBonaFidePuniturTalione_counterfeit_sat :
    ∃ M_counter, OBJ_q68_a4_DeficiensBonaFidePuniturTalione M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with
    deficiensAProbationeBonaFideSemperPuniturTalione := petrusViator.personId = 1 }, rfl, ?_⟩
  intro hB
  rcases thm_II_II_q68_a4 _ hB with ⟨_, _, hNonTalio, _⟩
  exact hNonTalio rfl

/-! ### Mutant 2: `OBJ_q69_a2_DefensioCalumniosaLicita` (`ST II-II, q. 69, a. 2`) -/

/--
@provenance st_id="II-II.q69.a2" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IdemRe", "DifferensRatione"]
@english_summary "Objection claiming an accused person may lawfully defend himself using calumnies and falsehoods to preserve life."
-/
def OBJ_q69_a2_DefensioCalumniosaLicita
    (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  M.licetReoSeCalumnioseDefendere

theorem OBJ_q69_a2_DefensioCalumniosaLicita_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.RespondeoBody M →
      ¬ OBJ_q69_a2_DefensioCalumniosaLicita M := by
  intro M hB hMut
  rcases thm_II_II_q69_a2 M hB with ⟨_, hNonCal, _⟩
  exact hNonCal hMut

theorem OBJ_q69_a2_DefensioCalumniosaLicita_counterfeit_sat :
    ∃ M_counter, OBJ_q69_a2_DefensioCalumniosaLicita M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with
    licetReoSeCalumnioseDefendere := paulusViator.personId = 2 }, rfl, ?_⟩
  intro hB
  rcases thm_II_II_q69_a2 _ hB with ⟨_, hNonCal, _⟩
  exact hNonCal rfl

/-! ### Mutant 3: `MUT_q70_a4_FalsumTestimoniumVenialeTantum` (`ST II-II, q. 70, a. 4`) -/

/--
@provenance st_id="II-II.q70.a4" locus="obiectio" authorship=HISTORICAL_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Ius"]
@english_summary "Laxist counter-position claiming false testimony in judgment can be a venial sin only, denying its threefold deformity against God, judge, and neighbor."
-/
def MUT_q70_a4_FalsumTestimoniumVenialeTantum
    (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  M.falsumTestimoniumInIudicioPotestEsseVenialeTantum

theorem MUT_q70_a4_FalsumTestimoniumVenialeTantum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.RespondeoBody M →
      ¬ MUT_q70_a4_FalsumTestimoniumVenialeTantum M := by
  intro M hB hMut
  rcases thm_II_II_q70_a4 M hB with ⟨_, _, hNonVen, _⟩
  exact hNonVen hMut

theorem MUT_q70_a4_FalsumTestimoniumVenialeTantum_counterfeit_sat :
    ∃ M_counter, MUT_q70_a4_FalsumTestimoniumVenialeTantum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with
    falsumTestimoniumInIudicioPotestEsseVenialeTantum := Ω₀.agents.length = 2 }, rfl, ?_⟩
  intro hB
  rcases thm_II_II_q70_a4 _ hB with ⟨_, _, hNonVen, _⟩
  exact hNonVen rfl

/-! ### Mutant 4: `MUT_q71_a3_AdvocatoLicetIniustamDefendere` (`ST II-II, q. 71, a. 3`) -/

/--
@provenance st_id="II-II.q71.a3" locus="obiectio" authorship=HISTORICAL_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "PeccatumMortale", "Ius"]
@english_summary "Counter-position claiming an advocate may knowingly defend an unjust cause without moral complicity or obligation of restitution."
-/
def MUT_q71_a3_AdvocatoLicetIniustamDefendere
    (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  M.advocatoLicetScienterDefendereIniustamCausam

theorem MUT_q71_a3_AdvocatoLicetIniustamDefendere_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.RespondeoBody M →
      ¬ MUT_q71_a3_AdvocatoLicetIniustamDefendere M := by
  intro M hB hMut
  rcases thm_II_II_q71_a3 M hB with ⟨_, _, hNonIniust, _⟩
  exact hNonIniust hMut

theorem MUT_q71_a3_AdvocatoLicetIniustamDefendere_counterfeit_sat :
    ∃ M_counter, MUT_q71_a3_AdvocatoLicetIniustamDefendere M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with
    advocatoLicetScienterDefendereIniustamCausam := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  rcases thm_II_II_q71_a3 _ hB with ⟨_, _, hNonIniust, _⟩
  exact hNonIniust rfl

/-! ### Mutant 5: `OBJ_q72_a2_OmnisContumeliaIocularisMortalis` (`ST II-II, q. 72, a. 2`) -/

/--
@provenance st_id="II-II.q72.a2" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Rigorist objection claiming every playful reviling (contumelia iocularis) is always a mortal sin, collapsing simpliciter vs. secundum quid."
-/
def OBJ_q72_a2_OmnisContumeliaIocularisMortalis
    (M : II_II_Q68_Q72_DeIustitiaState) : Prop :=
  M.omnisContumeliaIocularisEstSemperMortalis

theorem OBJ_q72_a2_OmnisContumeliaIocularisMortalis_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.RespondeoBody M →
      ¬ OBJ_q72_a2_OmnisContumeliaIocularisMortalis M := by
  intro M hB hMut
  rcases thm_II_II_q72_a2 M hB with ⟨_, _, hNonMort, _⟩
  exact hNonMort hMut

theorem OBJ_q72_a2_OmnisContumeliaIocularisMortalis_counterfeit_sat :
    ∃ M_counter, OBJ_q72_a2_OmnisContumeliaIocularisMortalis M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with
    omnisContumeliaIocularisEstSemperMortalis := petrusViator.personId = 1 }, rfl, ?_⟩
  intro hB
  rcases thm_II_II_q72_a2 _ hB with ⟨_, _, hNonMort, _⟩
  exact hNonMort rfl

end FormalSumma.Mutants.II_II_Q68_Q72_DeIustitiaMutants
