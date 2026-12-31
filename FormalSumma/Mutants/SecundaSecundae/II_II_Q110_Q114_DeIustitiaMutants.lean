import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q110_Q114_DeIustitia

/-!
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "DebitumHonestatis", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Adversarial counterfeit mutants and dual refutation / counterfeit-satisfiability proofs for ST II-II qq. 110-114 (De Iustitia), grounded directly in Ω₀."
-/
namespace FormalSumma.Mutants.II_II_Q110_Q114_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q110_Q114_DeIustitia
open FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

private def baseNumResponsiones (aid : ArticulusId) : Nat :=
  if aid = id_II_II_q110_a3 then 6
  else if aid = id_II_II_q110_a4 then 5
  else if aid = id_II_II_q111_a1 then 4
  else if aid = id_II_II_q110_a2 ∨ aid = id_II_II_q111_a4 then 0
  else 3

private def baseResolvit (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Prop :=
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

/-- Self-contained `Ω₀`-grounded baseline state for surgical mutant flipping. -/
private def baseCounterState : II_II_Q110_Q114_DeIustitiaState where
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
    adBonumCommune := 1 < Ω₀.agents.length
    aCuraCommunitatis := petrusViator ∈ Ω₀.agents
    promulgatio := paulusViator ∈ Ω₀.agents
    praecipit := fun x => x = .affabilitasSocialis
  }
  mendaciumSemperVeritatiOpponitur := omega0Pos
  ratioMendaciiExFalsitateFormaliSumitur := omega0Pos
  mendaciumNonOpponiturVeritati := omega0Neg
  divisioMendaciiTripartitaSufficiens := omega0Pos
  speciesTeleologicaeDistinctae := fun _ => omega0Pos
  speciesEssentialesPerExcessumEtDefectum := fun _ => omega0Pos
  divisioMendaciiInsufficiens := omega0Neg
  omneMendaciumEstPeccatum := omega0Pos
  mendaciumExGenereInIndebitamMateriamFertur := omega0Pos
  finisBonusExcusatMendaciumAPeccato := omega0Neg
  licetMentiriAdLiberandumAPericulo := omega0Neg
  licetVeritatemOccultarePrudenter := omega0Pos
  mendaciumPerniciosumEstMortalePerSe := omega0Pos
  mendaciumIocosumEtOfficiosumVenialiaPerSe := omega0Pos
  omneMendaciumEstPeccatumMortale := omega0Neg
  omnisSimulatioEstPeccatum := omega0Pos
  simulatioEstMendaciumInFactis := omega0Pos
  occultatioPrudensSineFalsitateEstSimulatio := omega0Neg
  hypocrisisEstSpeciesSimulationis := omega0Pos
  hypocritaSimulatPersonamAlterius := omega0Pos
  omnisSimulatioEstHypocrisis := omega0Neg
  hypocrisisDirecteOpponiturVeritati := omega0Pos
  hypocrisisPerAccidensAdSuperbiamOrdinatur := omega0Pos
  hypocrisisEstVirtutiVeritatisConsona := omega0Neg
  hypocrisisSineCuraSanctitatisEstMortalis := omega0Pos
  simulatioExVanitateSolaPotestEsseVenialis := omega0Pos
  omnisHypocrisisSemperEstPeccatumMortale := omega0Neg
  iactantiaOpponiturVeritatiPerExcessum := omega0Pos
  mensuraVeritatisPrimariaEstSecundumSe := omega0Pos
  iactantiaEstConformisVirtutiVeritatis := omega0Neg
  iactantiaContraCaritatemEstMortalis := omega0Pos
  iactantiaExSolaVanitateEstVenialis := omega0Pos
  omnisIactantiaSemperEstPeccatumMortale := omega0Neg
  ironiaFalsaPerDefectumEstPeccatum := omega0Pos
  occultatioModestaSalvaVeritateNonEstPeccatum := omega0Pos
  ironiaNumquamEstPeccatum := omega0Neg
  ironiaEstMinusGravisQuamIactantiaPerSe := omega0Pos
  iactantiaExVilioreMotivoProcedit := omega0Pos
  ironiaPerSeEstGraviorQuamIactantia := omega0Neg
  affabilitasEstSpecialisVirtus := omega0Pos
  affabilitasOrdinatConvictumHumanum := omega0Pos
  affabilitasNonEstSpecialisVirtus := omega0Neg
  affabilitasEstParsPotentialisIustitiae := omega0Pos
  affabilitasRedditDebitumHonestatis := omega0Pos
  affabilitasRedditDebitumLegaleStrictum := omega0Neg
  numObiectiones := fun aid =>
    if aid = id_II_II_q110_a3 then 6
    else if aid = id_II_II_q110_a4 then 5
    else if aid = id_II_II_q111_a1 then 4
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q111_a4 then 3
    else 1
  numResponsiones := baseNumResponsiones
  resolvit := baseResolvit
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q110_a2 ∨ aid = id_II_II_q111_a4) ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q110_a2 ∨ aid = id_II_II_q111_a4

/--
@provenance st_id="II-II.q110.a3" locus="objectio" authorship=OBJECTION_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Intentio", "Peccatum"]
@english_summary "Objection mutant (ST II-II, q. 110, a. 3, obj. 4) asserting that a good end excuses a lie from sin."
-/
def OBJ_q110_a3_GoodEndJustifiesLie (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.finisBonusExcusatMendaciumAPeccato

theorem OBJ_q110_a3_GoodEndJustifiesLie_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q110_a3_GoodEndJustifiesLie M := by
  intro M hB hMut
  exact (thm_II_II_q110_a3 M hB).2.2.2.1 hMut

theorem OBJ_q110_a3_GoodEndJustifiesLie_counterfeit_sat :
    ∃ M_counter, OBJ_q110_a3_GoodEndJustifiesLie M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with finisBonusExcusatMendaciumAPeccato := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q110_a3 _ hB).2.2.2.1 omega0_non_trivial_agents

/--
@provenance st_id="II-II.q110.a3" locus="ad4" authorship=OBJECTION_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Intentio", "Peccatum"]
@english_summary "Objection mutant (ST II-II, q. 110, a. 3, ad 4) asserting it is lawful to lie to rescue another from danger."
-/
def OBJ_q110_a3_LieToRescueFromDanger (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.licetMentiriAdLiberandumAPericulo

theorem OBJ_q110_a3_LieToRescueFromDanger_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q110_a3_LieToRescueFromDanger M := by
  intro M hB hMut
  exact (thm_II_II_q110_a3 M hB).2.2.2.2.2.1 hMut

theorem OBJ_q110_a3_LieToRescueFromDanger_counterfeit_sat :
    ∃ M_counter, OBJ_q110_a3_LieToRescueFromDanger M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with licetMentiriAdLiberandumAPericulo := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q110_a3 _ hB).2.2.2.2.2.1 omega0_non_trivial_agents

/--
@provenance st_id="II-II.q110.a4" locus="objectio" authorship=OBJECTION_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "PeccatumMortale"]
@english_summary "Objection mutant (ST II-II, q. 110, a. 4, obj. 1) asserting that every lie is a mortal sin."
-/
def OBJ_q110_a4_EveryLieIsMortalSin (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.omneMendaciumEstPeccatumMortale

theorem OBJ_q110_a4_EveryLieIsMortalSin_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q110_a4_EveryLieIsMortalSin M := by
  intro M hB hMut
  exact (thm_II_II_q110_a4 M hB).2.2.2.1 hMut

theorem OBJ_q110_a4_EveryLieIsMortalSin_counterfeit_sat :
    ∃ M_counter, OBJ_q110_a4_EveryLieIsMortalSin M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with omneMendaciumEstPeccatumMortale := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q110_a4 _ hB).2.2.2.1 omega0_non_trivial_agents

/--
@provenance st_id="II-II.q111.a2" locus="objectio" authorship=OBJECTION_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simulatio", "Hypocrisis"]
@english_summary "Objection mutant (ST II-II, q. 111, a. 2, obj. 1-3) collapsing all dissimulation into hypocrisy."
-/
def OBJ_q111_a2_AllDissimulationIsHypocrisy (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.omnisSimulatioEstHypocrisis

theorem OBJ_q111_a2_AllDissimulationIsHypocrisy_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q111_a2_AllDissimulationIsHypocrisy M := by
  intro M hB hMut
  exact (thm_II_II_q111_a2 M hB).2.2.2.1 hMut

theorem OBJ_q111_a2_AllDissimulationIsHypocrisy_counterfeit_sat :
    ∃ M_counter, OBJ_q111_a2_AllDissimulationIsHypocrisy M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with omnisSimulatioEstHypocrisis := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q111_a2 _ hB).2.2.2.1 omega0_non_trivial_agents

/--
@provenance st_id="II-II.q113.a2" locus="objectio" authorship=COUNTER_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ironia", "Iactantia", "PerSe"]
@english_summary "Historical counter-position mutant (ST II-II, q. 113, a. 2) asserting irony is per se a graver sin than boasting."
-/
def MUT_q113_a2_IronyGraverThanBoasting (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.ironiaPerSeEstGraviorQuamIactantia

theorem MUT_q113_a2_IronyGraverThanBoasting_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q113_a2_IronyGraverThanBoasting M := by
  intro M hB hMut
  exact (thm_II_II_q113_a2 M hB).2.2.2.1 hMut

theorem MUT_q113_a2_IronyGraverThanBoasting_counterfeit_sat :
    ∃ M_counter, MUT_q113_a2_IronyGraverThanBoasting M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with ironiaPerSeEstGraviorQuamIactantia := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q113_a2 _ hB).2.2.2.1 omega0_non_trivial_agents

/--
@provenance st_id="II-II.q114.a2" locus="objectio" authorship=OBJECTION_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Affabilitas", "Iustitia", "DebitumHonestatis"]
@english_summary "Objection mutant (ST II-II, q. 114, a. 2) asserting friendliness renders strict legal debt rather than a debt of equity."
-/
def OBJ_q114_a2_FriendlinessStrictLegalDebt (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.affabilitasRedditDebitumLegaleStrictum

theorem OBJ_q114_a2_FriendlinessStrictLegalDebt_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q114_a2_FriendlinessStrictLegalDebt M := by
  intro M hB hMut
  exact (thm_II_II_q114_a2 M hB).2.2.2.1 hMut

theorem OBJ_q114_a2_FriendlinessStrictLegalDebt_counterfeit_sat :
    ∃ M_counter, OBJ_q114_a2_FriendlinessStrictLegalDebt M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with affabilitasRedditDebitumLegaleStrictum := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q114_a2 _ hB).2.2.2.1 omega0_non_trivial_agents

/--
@provenance st_id="II-II.q111.a4" locus="objectio" authorship=COUNTER_POSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Hypocrisis", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Disputatio topology mutant collapsing the non-bijective structure of II-II.q111.a4 into a 1-to-1 response count."
-/
def MUT_q111_a4_BijectiveDisputatioCollapse (M : II_II_Q110_Q114_DeIustitiaState) : Prop :=
  M.numResponsiones id_II_II_q111_a4 = M.numObiectiones id_II_II_q111_a4

theorem MUT_q111_a4_BijectiveDisputatioCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q111_a4_BijectiveDisputatioCollapse M := by
  intro M hB hMut
  have hNB := (disputatio_II_II_q111_a4_non_bijective M hB).2.2.2.2.1
  unfold MUT_q111_a4_BijectiveDisputatioCollapse at hMut
  omega

theorem MUT_q111_a4_BijectiveDisputatioCollapse_counterfeit_sat :
    ∃ M_counter, MUT_q111_a4_BijectiveDisputatioCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            numResponsiones := fun aid =>
              if aid = id_II_II_q111_a4 then 3 else baseNumResponsiones aid },
          ?_, ?_⟩
  · simp [MUT_q111_a4_BijectiveDisputatioCollapse, baseCounterState, id_II_II_q111_a4,
          id_II_II_q110_a3, id_II_II_q110_a4, id_II_II_q111_a1]
  · intro hB
    have hNB := (disputatio_II_II_q111_a4_non_bijective _ hB).2.2.2.2.1
    simp [baseCounterState, id_II_II_q111_a4, id_II_II_q110_a3, id_II_II_q110_a4,
          id_II_II_q111_a1] at hNB

end FormalSumma.Mutants.II_II_Q110_Q114_DeIustitiaMutants
