import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q110_Q114_DeIustitia

/-!
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Veritas", "Mendacium", "Intentio", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "Amicitia", "DebitumHonestatis", "PeccatumMortale", "PeccatumVeniale", "ActusHumanus", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "MediumRationis"]
@english_summary "Constructive Ω₀ semantic model witness for ST II-II qq. 110-114 (De Iustitia: lying, dissimulation, hypocrisy, boasting, irony, and friendliness/affability), grounding witnessState directly in CanonicalThomisticUniverse Ω₀, omega0OrdoModalis, petrusViator, paulusViator, and omega0Ontologia and proving RespondeoBody witnessState."
-/
namespace FormalSumma.Models.II_II_Q110_Q114_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q110_Q114_DeIustitia
open FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia

/-- Canonical Thomistic universe `Ω₀` instantiating the model domain. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity certifying `witnessUniverse` is `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-triviality of `witnessUniverse` (`|D| > 1`): `petrusViator` and `paulusViator` are distinct
rational agents in `witnessUniverse.agents`, and `omega0Ontologia` separates distinct ontological
grades (`deusActusPurus ≠ panisSubstantia` and natural/habitual entities).
-/
theorem witnessUniverse_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    omega0Ontologia.habetPotentiamPass (.homo petrusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, rfl, ?_⟩
  · decide
  · simp [omega0Ontologia]

private def modelResolvit (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Prop :=
  (aid = id_II_II_q110_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q110_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨ (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q110_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q111_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q111_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q111_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q112_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q112_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q113_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q113_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q114_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q114_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))

/--
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "DebitumHonestatis"]
@english_summary "Constructive II_II_Q110_Q114_DeIustitiaState grounded directly in Ω₀, omega0OrdoModalis, petrusViator, paulusViator, and omega0Ontologia."
-/
def witnessState : II_II_Q110_Q114_DeIustitiaState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  actusManifestationis := .actusHumanus
  distFalsitasMaterialisEtFormalis := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  causalitasMendaciiPerSe := .perSe
  qualGravitasMendacii := {
    simpliciter := fun x => x = .mendaciumPerniciosum
    secundumQuid := fun r x =>
      r = ratio_PerAccidensExScandaloVelFine ∧ x = .mendaciumOfficiosum
  }
  distSimulatioEtHypocrisis := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualGravitasHypocrisis := {
    simpliciter := fun x => x = .hypocrisisUtSpecies
    secundumQuid := fun r x =>
      r = ratio_ExDefectuSanctitatisEtFine ∧ x = .simulatioCommunis
  }
  distIactantiaEtIronia := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  mediumAffabilitatis := .mediumRationis
  lexOrdinationisSocialis := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune := witnessUniverse.agents.length > 1
    aCuraCommunitatis := petrusViator ∈ witnessUniverse.agents
    promulgatio := paulusViator ∈ witnessUniverse.agents
    praecipit := fun x => x = .affabilitasSocialis
  }

  -- Quaestio 110: De Mendacio (aa. 1-4, including Wave-2 a. 3 ad 4 fields)
  mendaciumSemperVeritatiOpponitur := petrusViator.personId ≠ paulusViator.personId
  ratioMendaciiExFalsitateFormaliSumitur := petrusViator.graceAndHabits.synderesis = true
  mendaciumNonOpponiturVeritati := petrusViator = paulusViator
  divisioMendaciiTripartitaSufficiens := witnessUniverse.agents.length = 2
  speciesTeleologicaeDistinctae := fun _ => petrusViator ≠ paulusViator
  speciesEssentialesPerExcessumEtDefectum := fun _ =>
    omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens
  divisioMendaciiInsufficiens := petrusViator = paulusViator
  omneMendaciumEstPeccatum := petrusViator ∈ witnessUniverse.agents
  mendaciumExGenereInIndebitamMateriamFertur :=
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.habitusQualitasInhaerens
  finisBonusExcusatMendaciumAPeccato := paulusViator.graceAndHabits.acquiredJustice = true
  licetMentiriAdLiberandumAPericulo := petrusViator = paulusViator
  licetVeritatemOccultarePrudenter := petrusViator.graceAndHabits.synderesis = true
  mendaciumPerniciosumEstMortalePerSe :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  mendaciumIocosumEtOfficiosumVenialiaPerSe := paulusViator.statusViae = .inVia
  omneMendaciumEstPeccatumMortale := petrusViator.personId = paulusViator.personId

  -- Quaestio 111: De Simulatione et Hypocrisi (aa. 1-4)
  omnisSimulatioEstPeccatum := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  simulatioEstMendaciumInFactis :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator)
  occultatioPrudensSineFalsitateEstSimulatio := petrusViator = paulusViator
  hypocrisisEstSpeciesSimulationis := petrusViator ≠ paulusViator
  hypocritaSimulatPersonamAlterius :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    paulusViator.graceAndHabits.sanctifyingGrace = false
  omnisSimulatioEstHypocrisis := petrusViator = paulusViator
  hypocrisisDirecteOpponiturVeritati :=
    omega0Ontologia.inhaerentiaActualis .habitusQualitasInhaerens
  hypocrisisPerAccidensAdSuperbiamOrdinatur := paulusViator.graceAndHabits.charity = false
  hypocrisisEstVirtutiVeritatisConsona := petrusViator = paulusViator
  hypocrisisSineCuraSanctitatisEstMortalis :=
    paulusViator.graceAndHabits.sanctifyingGrace = false
  simulatioExVanitateSolaPotestEsseVenialis := paulusViator.graceAndHabits.synderesis = true
  omnisHypocrisisSemperEstPeccatumMortale := petrusViator = paulusViator

  -- Quaestio 112: De Iactantia (aa. 1-2)
  iactantiaOpponiturVeritatiPerExcessum := petrusViator.personId < paulusViator.personId
  mensuraVeritatisPrimariaEstSecundumSe :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  iactantiaEstConformisVirtutiVeritatis := petrusViator = paulusViator
  iactantiaContraCaritatemEstMortalis := petrusViator.graceAndHabits.charity = true
  iactantiaExSolaVanitateEstVenialis := paulusViator.statusViae = .inVia
  omnisIactantiaSemperEstPeccatumMortale := petrusViator = paulusViator

  -- Quaestio 113: De Ironia (aa. 1-2)
  ironiaFalsaPerDefectumEstPeccatum := paulusViator ∈ witnessUniverse.agents
  occultatioModestaSalvaVeritateNonEstPeccatum :=
    petrusViator.graceAndHabits.infusedVirtues = true
  ironiaNumquamEstPeccatum := petrusViator = paulusViator
  ironiaEstMinusGravisQuamIactantiaPerSe := petrusViator ≠ paulusViator
  iactantiaExVilioreMotivoProcedit :=
    omega0Ontologia.gradus .corpusNaturaleLapideum = .substantiaCorporeaBruta
  ironiaPerSeEstGraviorQuamIactantia := paulusViator.personId < petrusViator.personId

  -- Quaestio 114: De Affabilitate (aa. 1-2)
  affabilitasEstSpecialisVirtus := petrusViator.graceAndHabits.acquiredJustice = true
  affabilitasOrdinatConvictumHumanum := witnessUniverse.agents.length > 1
  affabilitasNonEstSpecialisVirtus := paulusViator.graceAndHabits.acquiredJustice = true
  affabilitasEstParsPotentialisIustitiae := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  affabilitasRedditDebitumHonestatis := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  affabilitasRedditDebitumLegaleStrictum := paulusViator.characters.confirmation = true

  -- Complete Disputatio topology (12 bijective + 2 non-bijective articles)
  numObiectiones := fun aid =>
    if aid = id_II_II_q110_a3 then 6
    else if aid = id_II_II_q110_a4 then 5
    else if aid = id_II_II_q111_a1 then 4
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q111_a4 then 3
    else 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q110_a3 then 6
    else if aid = id_II_II_q110_a4 then 5
    else if aid = id_II_II_q111_a1 then 4
    else if aid = id_II_II_q110_a2 ∨ aid = id_II_II_q111_a4 then 0
    else 3
  resolvit := modelResolvit
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q110_a2 ∨ aid = id_II_II_q111_a4) ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q110_a2 ∨ aid = id_II_II_q111_a4

/--
@provenance st_id="II-II.q114.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas"]
@english_summary "Proof that the Ω₀-grounded witnessState satisfies the full adjudicated RespondeoBody across ST II-II qq. 110-114."
-/
theorem witness_satisfies_body :
    RespondeoBody witnessState := by
  refine ⟨⟨defaultIP_1101_holds, defaultIP_1102_holds, defaultIP_1103_holds,
           defaultIP_1104_holds, defaultIP_1105_holds⟩, ?_⟩
  simp [body_q110, body_q111, body_q112, body_q113, body_q114, body_disputatio,
        witnessState, modelResolvit, estLexVera, stepActus,
        witnessUniverse, Ω₀, omega0OrdoModalis, petrusViator, paulusViator,
        omega0Ontologia, gradusOf,
        disputatio_q110_a1, disputatio_q110_a2, disputatio_q110_a3, disputatio_q110_a4,
        disputatio_q111_a1, disputatio_q111_a2, disputatio_q111_a3, disputatio_q111_a4,
        disputatio_q112_a1, disputatio_q112_a2,
        disputatio_q113_a1, disputatio_q113_a2,
        disputatio_q114_a1, disputatio_q114_a2,
        id_II_II_q110_a1, id_II_II_q110_a2, id_II_II_q110_a3, id_II_II_q110_a4,
        id_II_II_q111_a1, id_II_II_q111_a2, id_II_II_q111_a3, id_II_II_q111_a4,
        id_II_II_q112_a1, id_II_II_q112_a2,
        id_II_II_q113_a1, id_II_II_q113_a2,
        id_II_II_q114_a1, id_II_II_q114_a2,
        ratio_PerAccidensExScandaloVelFine, ratio_ExDefectuSanctitatisEtFine]

end FormalSumma.Models.II_II_Q110_Q114_DeIustitiaModel
