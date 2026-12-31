import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q115_Q119_DeIustitia

/-!
@provenance st_id="II-II.q115.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Vitium", "PeccatumMortale", "PeccatumVeniale", "AnalogiaEntis", "SecundumSe"]
@english_summary "Adversarial mutant suite for ST II-II qq. 115-119 (II_II_Q115_Q119_DeIustitia), dual-proving refutation from RespondeoBody and counterfeit satisfiability over a self-contained Ω₀-grounded base state."
-/
namespace FormalSumma.Mutants.II_II_Q115_Q119_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q115_Q119_DeIustitia
open FormalSumma.Adjudicated.II_II_Q115_Q119_DeIustitia

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

/-- Self-contained `Ω₀`-grounded baseline state for surgical mutant flipping. -/
private def baseCounterState : II_II_Q115_Q119_DeIustitiaState where
  ip := defaultIP
  qualAdulatioMortale := {
    simpliciter := fun r => r = ratio_AdulatioContraCaritatem
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_AdulatioExSoloPlacendiStudio
  }
  qualAdulatioVsLitigium := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_AdulatioGraviusLitigio
  }
  qualLiberalitasMaxima := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_LiberalitasMaximaVirtutum
  }
  qualAvaritiaMortale := {
    simpliciter := fun r => r = ratio_AvaritiaContraIustitiam
    secundumQuid := fun m r =>
      m = .perAccidens ∧
      (r = ratio_AvaritiaContraLiberalitatem ∨ r = ratio_AvaritiaServitusIdolorum)
  }
  distMateriaLiberalitatis := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  mediumAffabilitatis := .mediumRationis
  mediumLiberalitatis := .mediumRationis
  mediumIustitiae := .mediumRei
  analogiaIdololatriae := .analogiaAttributionis
  gradusBeatitudinis := omega0Ontologia.gradus .deusActusPurus
  adulatioEstPeccatum := omega0Pos
  adulatioExceditInDelectando := omega0Pos
  adulatioOpponiturAffabilitati := omega0Pos
  adulatioSemperEstMortale := omega0Neg
  adulatioContraCaritatemMortale := omega0Pos
  adulatioExPlacendiStudioVeniale := omega0Pos
  litigiumConsistitInVerbisContradicendi := omega0Pos
  litigiumOpponiturAffabilitati := omega0Pos
  litigiumDiffertAContentione := omega0Pos
  litigiumGraviusAdulationeSimpliciter := omega0Pos
  adulatioTurpiorLitigio := omega0Pos
  adulatioGraviusLitigioSimpliciter := omega0Neg
  liberalitasEstVirtus := omega0Pos
  liberalitasBeneUtiturExternis := omega0Pos
  liberalitasCircaPecuniamEtPretioAestimabilia := omega0Pos
  passioInteriorProximusMateria := omega0Pos
  ususPecuniaeEstActusProprius := omega0Pos
  acquisitioEtCustodiaSolumDispositiva := omega0Pos
  propriumEstLiberalisMaximeDare := omega0Pos
  liberalitasEstSpeciesIustitiae := omega0Neg
  liberalitasEstParsPotentialisIustitiae := omega0Pos
  liberalitasOrdoAdAlterumDebitoMorali := omega0Pos
  liberalitasEstMaximaVirtutumSimpliciter := omega0Neg
  theologicaeEtIustitiaPraecelluntLiberalitatem := omega0Pos
  liberalitasUtilisExConsequenti := omega0Pos
  avaritiaEstPeccatum := omega0Pos
  bonaUtiliaHabentMensuramExFine := omega0Pos
  avaritiaEstSpecialePeccatum := omega0Pos
  avaritiaHabetSpecialeObiectumPecuniae := omega0Pos
  avaritiaOpponiturIustitiaeEtLiberalitati := omega0Pos
  avaritiaDuplexSpecies := omega0Pos
  avaritiaSemperEstPeccatumMortale := omega0Neg
  avaritiaContraIustitiamExGenereMortale := omega0Pos
  avaritiaInAffectuContraLiberalitatemVenialeNisiPraeferatur := omega0Pos
  avaritiaEstGravissimumPeccatorum := omega0Neg
  gravitasPeccatiExBonoCorrupto := omega0Pos
  avaritiaEstPeccatumSpirituale := omega0Pos
  avaritiaEstPeccatumCarnale := omega0Neg
  avaritiaEstVitiumCapitale := omega0Pos
  pecuniaVirtualiterContinetOmniaTemporalia := omega0Pos
  filiaeAvaritiaeSeptemExRetinendoEtAcquirendo := omega0Pos
  filiaeAvaritiaeDifferuntASpeciebusAristotelis := omega0Pos
  prodigalitasOpponiturAvaritiae := omega0Pos
  prodigalitasExceditInDandoEtDeficitInRetinendo := omega0Pos
  prodigalitasEstPeccatum := omega0Pos
  prodigalitasVirtusEst := omega0Neg
  prodigalitasGraviorAvaritia := omega0Neg
  prodigalitasSecundumSeMinusGravisAvaritia := omega0Pos
  prodigalitasFaciliusSanabilis := omega0Pos
  numObiectiones := fun aid =>
    if aid = id_II_II_q118_a8 then 5
    else if aid = id_II_II_q117_a4 ∨ aid = id_II_II_q118_a5 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q118_a8 then 5
    else if aid = id_II_II_q117_a4 ∨ aid = id_II_II_q118_a5 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q115_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q115_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q116_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q116_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q117_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q117_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q117_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q117_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q117_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q117_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q119_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q119_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q119_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q118_a7

/-- Objection mutant (`II-II.q115.a2` obj. 1-3): asserts that all flattery is a mortal sin without distinguishing charity-contrary flattery from light desire to please. -/
def OBJ_q115_a2_AdulatioSemperMortale (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.adulatioSemperEstMortale

theorem OBJ_q115_a2_AdulatioSemperMortale_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q115_a2_AdulatioSemperMortale M := by
  intro M hB hMut
  exact (thm_II_II_q115_a2 M hB).2.1 hMut

theorem OBJ_q115_a2_AdulatioSemperMortale_counterfeit_sat :
    ∃ M_counter, OBJ_q115_a2_AdulatioSemperMortale M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with adulatioSemperEstMortale := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q115_a2 _ hB).2.1 omega0_non_trivial_agents

/-- Objection mutant (`II-II.q117.a5` obj. 1-3): collapses liberality from a potential part of justice into a strict species of justice. -/
def OBJ_q117_a5_LiberalitasEstSpeciesIustitiae (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.liberalitasEstSpeciesIustitiae

theorem OBJ_q117_a5_LiberalitasEstSpeciesIustitiae_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q117_a5_LiberalitasEstSpeciesIustitiae M := by
  intro M hB hMut
  exact (thm_II_II_q117_a5 M hB).2.2.2.1 hMut

theorem OBJ_q117_a5_LiberalitasEstSpeciesIustitiae_counterfeit_sat :
    ∃ M_counter, OBJ_q117_a5_LiberalitasEstSpeciesIustitiae M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with liberalitasEstSpeciesIustitiae := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q117_a5 _ hB).2.2.2.1 omega0_non_trivial_agents

/-- Historical/objection counter-position (`II-II.q118.a5` obj. 1-4): claims covetousness is the greatest of all sins, overriding the hierarchy of goods corrupted. -/
def MUT_q118_a5_AvaritiaGravissimumPeccatorum (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.avaritiaEstGravissimumPeccatorum

theorem MUT_q118_a5_AvaritiaGravissimumPeccatorum_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q118_a5_AvaritiaGravissimumPeccatorum M := by
  intro M hB hMut
  exact (thm_II_II_q118_a5 M hB).2.1 hMut

theorem MUT_q118_a5_AvaritiaGravissimumPeccatorum_counterfeit_sat :
    ∃ M_counter, MUT_q118_a5_AvaritiaGravissimumPeccatorum M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with avaritiaEstGravissimumPeccatorum := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q118_a5 _ hB).2.1 omega0_non_trivial_agents

/-- Counter-position (`II-II.q118.a6` obj. 1-3): classifies covetousness as a carnal sin rather than a spiritual sin. -/
def MUT_q118_a6_AvaritiaPeccatumCarnale (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.avaritiaEstPeccatumCarnale ∧ ¬ M.avaritiaEstPeccatumSpirituale

theorem MUT_q118_a6_AvaritiaPeccatumCarnale_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q118_a6_AvaritiaPeccatumCarnale M := by
  intro M hB hMut
  exact (thm_II_II_q118_a6 M hB).2.2.1 hMut.1

theorem MUT_q118_a6_AvaritiaPeccatumCarnale_counterfeit_sat :
    ∃ M_counter, MUT_q118_a6_AvaritiaPeccatumCarnale M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            avaritiaEstPeccatumCarnale := petrusViator ≠ paulusViator
            avaritiaEstPeccatumSpirituale := petrusViator = paulusViator },
          ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact (thm_II_II_q118_a6 _ hB).2.2.1 omega0_non_trivial_agents

/-- Structural Disputatio mutant (`II-II.q118.a7`): erases the non-bijective resolution topology of `II-II.q118.a7` (`RES_2` resolving `OBJ_1`, `OBJ_2`, and `OBJ_3`). -/
def OBJ_q118_a7_DisputatioBijectiva (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q118_a7

theorem OBJ_q118_a7_DisputatioBijectiva_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q118_a7_DisputatioBijectiva M := by
  intro M hB hMut
  rcases thm_II_II_q118_a7 M hB with ⟨_, _, _, _, _, hNonBij, _⟩
  exact hMut hNonBij

theorem OBJ_q118_a7_DisputatioBijectiva_counterfeit_sat :
    ∃ M_counter, OBJ_q118_a7_DisputatioBijectiva M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with estArticulusNonBijectivus := fun _ => omega0Neg },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  rcases thm_II_II_q118_a7 _ hB with ⟨_, _, _, _, _, hNonBij, _⟩
  exact omega0_non_trivial_agents hNonBij

/-- Objection mutant (`II-II.q119.a3` obj. 1-3): asserts that prodigality is a more grievous sin than covetousness. -/
def OBJ_q119_a3_ProdigalitasGraviorAvaritia (M : II_II_Q115_Q119_DeIustitiaState) : Prop :=
  M.prodigalitasGraviorAvaritia

theorem OBJ_q119_a3_ProdigalitasGraviorAvaritia_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q119_a3_ProdigalitasGraviorAvaritia M := by
  intro M hB hMut
  exact (thm_II_II_q119_a3 M hB).2.1 hMut

theorem OBJ_q119_a3_ProdigalitasGraviorAvaritia_counterfeit_sat :
    ∃ M_counter, OBJ_q119_a3_ProdigalitasGraviorAvaritia M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with prodigalitasGraviorAvaritia := petrusViator ≠ paulusViator },
          omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q119_a3 _ hB).2.1 omega0_non_trivial_agents

end FormalSumma.Mutants.II_II_Q115_Q119_DeIustitiaMutants
