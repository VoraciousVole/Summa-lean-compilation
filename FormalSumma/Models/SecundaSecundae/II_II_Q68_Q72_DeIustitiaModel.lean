import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q68_Q72_DeIustitia

/-!
@provenance st_id="II-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius", "Ratio", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Consilium", "Intentio", "MediumRei", "LexHumana", "IusPositivum", "IdemRe", "DifferensRatione", "Possibile", "Conveniens"]
@english_summary "Concrete Thomistic model witness for ST II-II qq. 68-72 grounded in the canonical orthogonal universe Ω₀ (petrusViator, paulusViator, omega0Ontologia), proving RespondeoBody across all 20 articles and IP-0681..IP-0685 without axioms or sorry."
-/
namespace FormalSumma.Models.II_II_Q68_Q72_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q68_Q72_DeIustitia
open FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming `witnessUniverse` equals `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-triviality of domain `D` (`|D| > 1`): `witnessUniverse` (`Ω₀`) contains distinct rational
agents `petrusViator` and `paulusViator` (`petrusViator ≠ paulusViator`, `|agents| = 2 > 1`),
as well as distinct ontological grades in `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 := by
  refine ⟨omega0_non_trivial_agents, ?_⟩
  decide

/-- `Ω₀`-grounded modal order separating `conveniens` from `necessariumAbsolute`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim (omega0_non_trivial_agents h.2)
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h

/-- `Ω₀`-grounded judicial law structure (`estLexVera`) over `LocusIudicialis`. -/
def witnessLexIudicialis : Lex LocusIudicialis where
  estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
  adBonumCommune       := witnessUniverse.agents.length = 2
  aCuraCommunitatis    := paulusViator.graceAndHabits.synderesis = true
  promulgatio          := witnessUniverse.eucharistia = true
  praecipit            := fun x => x = .accusatioPublica ∨ x = .accusatioInScriptis

/--
@provenance st_id="II-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius", "MediumRei", "PeccatumMortale", "PeccatumVeniale", "Intentio", "Consilium", "PerSe", "PerAccidens"]
@english_summary "Canonical model state witnessing II_II_Q68_Q72_DeIustitiaState grounded in Ω₀, petrusViator, paulusViator, omega0Ontologia, and defaultIP."
-/
def witnessState :
    FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.II_II_Q68_Q72_DeIustitiaState where
  ip := defaultIP
  ordoModalis := witnessOrdoModalis
  lexIudicialis := witnessLexIudicialis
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

  -- Quaestio 68: De iniustitia ex parte accusatoris
  homoTeneturAccusareCrimenPublicum                    := witnessUniverse.agents.length = 2
  homoSemperTeneturAccusareOccultumSineCorrectione       := petrusViator = paulusViator
  accusatioOrdinaturAdBonumCommune                       := petrusViator.graceAndHabits.acquiredJustice = true
  accusatioFaciendaEstInScriptis                         := petrusViator.ecclesialBonds.jurisdiction = true
  accusatioVerbalisSolaSufficitInIudicioAccusationis     := witnessUniverse.agents.length = 1
  accusatioVitiaturPerCalumniamPraevaricationemTergiversationem :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  calumniaInAccusationeEstLicita                         := paulusViator.graceAndHabits.sanctifyingGrace = true
  vitiumAccusationisImpeditBonumCommune                  := fun _ => witnessUniverse.dimensioSust = true
  calumniatorTeneturAdPoenamTalionis                     :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  deficiensAProbationeBonaFideSemperPuniturTalione       := paulusViator = petrusViator
  poenaTalionisAttenditMediumReiEtIntentionem            := petrusViator.personId ≠ paulusViator.personId

  -- Quaestio 69: De peccatis rei qui accusatur
  negareVeritatemLegitimeInterrogatusEstMortale          :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  reusTeneturSemperFateriSineOrdineIuris                 := witnessUniverse.eucharistia = false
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

  -- Quaestio 70: De iniustitia ex parte testis
  homoTeneturTestimoniumFerreSubPraeceptoIusto           := petrusViator.personId = 1
  homoTeneturTestimoniumFerreContraIustitiam             := paulusViator.ecclesialBonds.vows = true
  testimoniumRequiriturAdLiberandumInnocentem            :=
    (stepSacramentum paulusViator none).characters.baptism = true
  duorumVelTriumTestimoniumSufficitMoraliter             := witnessUniverse.agents.length = 2
  requiriturCertitudoInfallibilisDemonstrativaInIudicio  := petrusViator.personId = 2
  certitudoProbabilisUtInPluribusSufficit                :=
    omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  testimoniumPotestRepelliAbsqueCulpaTestis              := paulusViator.graceAndHabits.synderesis = true
  omnisRepulsioTestisSupponitPeccatumMortaleTestis       := paulusViator.personId = 1
  repulsioTestisFitIurePositivoPropterInidoneitatem      :=
    omega0Ontologia.gradus .angelusMichael = .substantiaSeparataAngelus
  falsumTestimoniumInIudicioEstSemperPeccatumMortale     :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  falsumTestimoniumInIudicioPotestEsseVenialeTantum      := witnessUniverse.dimensioSust = false
  triplexDeformitasFalsiTestimonii                       :=
    fun _ => EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto

  -- Quaestio 71: De iniustitia ex parte advocati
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
  semperEstIllicitumAdvocatoAcciperePecuniam             := paulusViator.ecclesialBonds.vows = true
  mercesAdvocatiServatMediumReiCommutativum              := petrusViator.graceAndHabits.sanctifyingGrace = true

  -- Quaestio 72: De contumelia
  contumeliaProprieConsistitInVerbis                     :=
    omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  contumeliaNulloModoConsistitInVerbis                   := paulusViator = petrusViator
  verbaSignantContemptumEtDeordinationemHonoris          := witnessUniverse.eucharistia = true
  contumeliaSeriaExContemptuEstPeccatumMortale           :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  omnisContumeliaIocularisEstSemperMortalis              := petrusViator.personId = 2
  contumeliaIocularisSineAnimoDeonorandiEstVenialis      :=
    (stepActus petrusViator false false).characters.baptism = true
  patientiaExigitPraeparationemAnimiNonOmissionemCorrectionis := petrusViator.graceAndHabits.acquiredJustice = true
  numquamLicetContumeliosumReprimere                     := paulusViator.characters.confirmation = true
  repressioContumeliaeOrdinaturAdBonumCommuneVelEmendationem := witnessUniverse.agents.length = 2
  contumeliaOriturPerSeEtPrincipaliterExIra              := petrusViator.graceAndHabits.synderesis = true
  contumeliaOriturPerSeExSolaInvidiaNonExIra             := petrusViator = paulusViator
  iraAppetitVindictamApertePerVerba                      := paulusViator.graceAndHabits.synderesis = true

  -- Disputatio topology (all 20 articles bijective)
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

/--
@provenance st_id="II-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Ius", "MediumRei", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Proof that witnessState satisfies RespondeoBody across all 20 articles of ST II-II qq. 68-72 and IP-0681..IP-0685."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q68_Q72_DeIustitia.RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- body_implicit_premises
    exact ⟨defaultIP_0681_holds, defaultIP_0682_holds, defaultIP_0683_holds,
           defaultIP_0684_holds, defaultIP_0685_holds⟩
  · -- body_q68
    dsimp [body_q68, witnessState, witnessLexIudicialis, estLexVera]
    refine ⟨⟨by decide, omega0_non_trivial_agents, rfl,
             ⟨by decide, by decide, by decide, by decide⟩, Or.inl rfl⟩,
            ⟨rfl, by decide, Or.inr rfl⟩,
            ⟨rfl, by decide, rfl, rfl, rfl⟩,
            ⟨rfl, by decide, by decide, rfl⟩⟩
  · -- body_q69
    dsimp [body_q69, witnessState, witnessOrdoModalis]
    refine ⟨⟨rfl, by decide, rfl⟩,
            ⟨by decide, by decide, rfl, rfl, by decide⟩,
            ⟨rfl, by decide, rfl, rfl⟩,
            ⟨by decide, rfl, rfl⟩⟩
  · -- body_q70
    dsimp [body_q70, witnessState]
    refine ⟨⟨rfl, by decide, rfl⟩,
            ⟨rfl, by decide, rfl⟩,
            ⟨rfl, by decide, rfl, rfl, rfl⟩,
            ⟨rfl, by decide, by decide, by decide, by decide, rfl⟩⟩
  · -- body_q71
    dsimp [body_q71, witnessState, witnessOrdoModalis]
    refine ⟨⟨rfl, omega0_non_trivial_agents, rfl⟩,
            ⟨rfl, rfl, by decide, rfl⟩,
            ⟨rfl, by decide, rfl⟩,
            ⟨rfl, by decide, rfl⟩⟩
  · -- body_q72
    dsimp [body_q72, witnessState]
    refine ⟨⟨rfl, by decide, rfl⟩,
            ⟨rfl, by decide, rfl, rfl, by decide, ⟨rfl, rfl⟩, rfl⟩,
            ⟨rfl, by decide, rfl⟩,
            ⟨rfl, omega0_non_trivial_agents, rfl, rfl⟩⟩
  · -- body_disputatio
    simp [body_disputatio, witnessState,
          disputatio_q68_a1, disputatio_q68_a2, disputatio_q68_a3, disputatio_q68_a4,
          disputatio_q69_a1, disputatio_q69_a2, disputatio_q69_a3, disputatio_q69_a4,
          disputatio_q70_a1, disputatio_q70_a2, disputatio_q70_a3, disputatio_q70_a4,
          disputatio_q71_a1, disputatio_q71_a2, disputatio_q71_a3, disputatio_q71_a4,
          disputatio_q72_a1, disputatio_q72_a2, disputatio_q72_a3, disputatio_q72_a4,
          id_II_II_q68_a1, id_II_II_q68_a2, id_II_II_q68_a3, id_II_II_q68_a4,
          id_II_II_q69_a1, id_II_II_q69_a2, id_II_II_q69_a3, id_II_II_q69_a4,
          id_II_II_q70_a1, id_II_II_q70_a2, id_II_II_q70_a3, id_II_II_q70_a4,
          id_II_II_q71_a1, id_II_II_q71_a2, id_II_II_q71_a3, id_II_II_q71_a4,
          id_II_II_q72_a1, id_II_II_q72_a2, id_II_II_q72_a3, id_II_II_q72_a4,
          omega0_non_trivial_agents]

end FormalSumma.Models.II_II_Q68_Q72_DeIustitiaModel
