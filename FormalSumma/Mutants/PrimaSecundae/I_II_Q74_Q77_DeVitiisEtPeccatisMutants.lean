import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q74_Q77_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q74.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "PeccatumMortale", "PeccatumVeniale", "PerSe", "PerAccidens", "Ratio", "Habitualiter"]
@english_summary "Adversarial Verifier for ST I-II, qq. 74-77 (I_II_Q74_Q77_DeVitiisEtPeccatis): defines 6 distinct objection and historical counter-position mutants (OBJ_q74_a2_sola_voluntas, MUT_q74_a4_sensualitas_mortale, MUT_q75_a1_peccatum_causa_per_se, OBJ_q75_a3_causa_exterior_necessitans, OBJ_q76_a2_omnis_ignorantia_peccatum, MUT_q77_a2_socratic_intellectualism), proving both refutation under RespondeoBody and counterfeit satisfiability without importing the Model file."
-/

namespace FormalSumma.Mutants.I_II_Q74_Q77_DeVitiisEtPeccatisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q74_Q77_DeVitiisEtPeccatis
open FormalSumma.Adjudicated.I_II_Q74_Q77_DeVitiisEtPeccatis

/-- Baseline state carrier used locally inside counterfeit-satisfiability proofs (independent of the Model module). -/
def baseCounterState : I_II_Q74_Q77_DeVitiisEtPeccatisState where
  ip := defaultIP
  disputatioEdge := fun _ _ _ _ => True
  voluntasPotestEsseSubiectumPeccati := petrusViator.statusViae = .inVia
  actusMoralisEstImmanensInOperante := petrusViator.personId = 1
  voluntasSolaSubiectum :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .utPrincipiumPrimumEliciens => True
        | .exclusiveAbAliisPotentiisImperatis => False }
  potentiaImperataAVoluntateSubiectumPeccati := True
  sensualitasPotestEsseSubiectumPeccati := True
  motusSensualitatisNatusObedireRationi := True
  peccatumInSensualitate := fun g => match g with
    | .peccatumVeniale => True
    | .peccatumMortale => False
  ordinatioAdFinemUltimumPropriaRationi := True
  ratioPotestEsseSubiectumPeccati := True
  ratioPeccatErrandoEtNonReprimendo := True
  delectatioMorosaInRationeInferiori := True
  consensusInActumInRationeSuperiori := True
  supremumIudicatoriumInRationeSuperiori := True
  peccatumMortaleInRationeInferiori := True
  delectatioCogitationisVsObiecti :=
    { idemRe := fun _ _ => True
      differensRatione := fun a b => a ≠ b }
  peccatumVenialeInRationeSuperioriDirigente := True
  venialeInRationeSuperioriCircaProprium :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .perDeliberatumConsensum => False
        | .perSimplicemIntuitumAnteDeliberationem => True }
  peccatumHabetCausam := fun m => match m with
    | .perAccidens => True
    | .perSe => False
  nonApplicatioRegulaeRationisEtLegis := True
  intentioBoniCommutabilis := True
  peccatumHabetCausamInterioremProximam := True
  peccatumHabetCausamInterioremRemotam := True
  causaExteriorPeccati :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .utSufficiensNecessitans => False
        | .utProponensEtInclinans => True }
  solusDeusMovetVoluntatemInterius := True
  peccatumEstCausaPeccatiPerQuattuorCausas := True
  ignorantiaCausaPeccati := fun m => match m with
    | .perAccidens => True
    | .perSe => False
  ignorantiaOperaturUtRemovensProhibens := True
  ignorantiaEstPeccatum := fun g => match g with
    | .ignorantiaVincibilisObligatoria => True
    | _ => False
  ignorantiaExcusatTotaliter := fun g => match g with
    | .ignorantiaInvincibilis => True
    | _ => False
  ignorantiaDiminuitPeccatum := fun g => match g with
    | .ignorantiaInvincibilis => True
    | _ => False
  ignorantiaAffectataAggravatPeccatum := True
  passioMovetVoluntatem :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .directePerSe => False
        | .indirectePerDistractionemEtApprehensionem => True }
  passioSuperatRationemContraScientiam := fun s => match s with
    | .scientiaHabitualisVelUniversalis => True
    | .consideratioActualisParticularis => False
  scientiaInPassioneDistincta :=
    { idemRe := fun _ _ => True
      differensRatione := fun a b => a ≠ b }
  peccatumExPassioneEstExInfirmitate := True
  amorSuiInordinatusEstCausaOmnisPeccati := True
  triplexConcupiscentiaSufficiensDivisio := True
  passioDiminuitPeccatum := fun o => match o with
    | .antecedensCumUsuRationis => True
    | _ => False
  passioConsequensSignificatMaioremVoluntatem := True
  passioExcusatTotaliter := fun o => match o with
    | .antecedensNonVoluntariaInCausa => True
    | _ => False
  peccatumExPassioneInGravitate := fun o g => match o, g with
    | .nonSubitaCumDeliberatione, .peccatumMortale => True
    | .subitaAnteDeliberationem, .peccatumVeniale => True
    | _, _ => False

/-! ## Mutant 1: `OBJ_q74_a2_sola_voluntas` (`ST I-II, q. 74, a. 2`) -/

/-- Objection claiming the will alone *simpliciter* is the subject of sin, excluding commanded powers. -/
def OBJ_q74_a2_sola_voluntas (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  M.voluntasSolaSubiectum.simpliciter () ∧ ¬ M.potentiaImperataAVoluntateSubiectumPeccati

theorem OBJ_q74_a2_sola_voluntas_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q74_a2_sola_voluntas M := by
  intro M hB hMut
  exact (thm_I_II_q74_a2 M hB).1 hMut.1

theorem OBJ_q74_a2_sola_voluntas_counterfeit_sat :
    ∃ M_counter, OBJ_q74_a2_sola_voluntas M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q74_Q77_DeVitiisEtPeccatisState :=
    { baseCounterState with
      voluntasSolaSubiectum :=
        { simpliciter := fun _ => petrusViator.statusViae = .inVia
          secundumQuid := fun _ _ => False }
      potentiaImperataAVoluntateSubiectumPeccati := False }
  refine ⟨M_counter, ⟨rfl, id⟩, ?_⟩
  intro hB
  exact (thm_I_II_q74_a2 M_counter hB).1 rfl

/-! ## Mutant 2: `MUT_q74_a4_sensualitas_mortale` (`ST I-II, q. 74, a. 4`) -/

/-- Counter-position claiming sensuality itself can be the subject of mortal sin. -/
def MUT_q74_a4_sensualitas_mortale (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  M.peccatumInSensualitate .peccatumMortale

theorem MUT_q74_a4_sensualitas_mortale_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q74_a4_sensualitas_mortale M := by
  intro M hB hMut
  exact (thm_I_II_q74_a4 M hB).2.1 hMut

theorem MUT_q74_a4_sensualitas_mortale_counterfeit_sat :
    ∃ M_counter, MUT_q74_a4_sensualitas_mortale M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q74_Q77_DeVitiisEtPeccatisState :=
    { baseCounterState with
      peccatumInSensualitate := fun _ => paulusViator.statusViae = .inVia }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_I_II_q74_a4 M_counter hB).2.1 rfl

/-! ## Mutant 3: `MUT_q75_a1_peccatum_causa_per_se` (`ST I-II, q. 75, a. 1`) -/

/-- Dualist/Manichean counter-position claiming sin as evil has a positive *per se* cause. -/
def MUT_q75_a1_peccatum_causa_per_se (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  M.peccatumHabetCausam .perSe

theorem MUT_q75_a1_peccatum_causa_per_se_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q75_a1_peccatum_causa_per_se M := by
  intro M hB hMut
  exact (thm_I_II_q75_a1 M hB).2.2.1 hMut

theorem MUT_q75_a1_peccatum_causa_per_se_counterfeit_sat :
    ∃ M_counter, MUT_q75_a1_peccatum_causa_per_se M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q74_Q77_DeVitiisEtPeccatisState :=
    { baseCounterState with
      peccatumHabetCausam := fun _ => omega0Ontologia.habetPotentiamPass (.homo petrusViator) }
  refine ⟨M_counter, fun h => EntitasUniversi.noConfusion h, ?_⟩
  intro hB
  exact (thm_I_II_q75_a1 M_counter hB).2.2.1 (fun h => EntitasUniversi.noConfusion h)

/-! ## Mutant 4: `OBJ_q75_a3_causa_exterior_necessitans` (`ST I-II, q. 75, a. 3`) -/

/-- Objection claiming an external agent (sensible object or demon) necessitates the will to sin *simpliciter*. -/
def OBJ_q75_a3_causa_exterior_necessitans (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  M.causaExteriorPeccati.simpliciter () ∧
  M.causaExteriorPeccati.secundumQuid .utSufficiensNecessitans ()

theorem OBJ_q75_a3_causa_exterior_necessitans_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q75_a3_causa_exterior_necessitans M := by
  intro M hB hMut
  exact (thm_I_II_q75_a3 M hB).2.1 hMut.1

theorem OBJ_q75_a3_causa_exterior_necessitans_counterfeit_sat :
    ∃ M_counter, OBJ_q75_a3_causa_exterior_necessitans M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q74_Q77_DeVitiisEtPeccatisState :=
    { baseCounterState with
      causaExteriorPeccati :=
        { simpliciter := fun _ => True
          secundumQuid := fun _ _ => True } }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_II_q75_a3 M_counter hB).2.1 trivial

/-! ## Mutant 5: `OBJ_q76_a2_omnis_ignorantia_peccatum` (`ST I-II, q. 76, a. 2`) -/

/-- Rigorist objection claiming invincible ignorance and simple nescience are themselves sins. -/
def OBJ_q76_a2_omnis_ignorantia_peccatum (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  M.ignorantiaEstPeccatum .ignorantiaInvincibilis ∧
  M.ignorantiaEstPeccatum .nescientiaSimplex

theorem OBJ_q76_a2_omnis_ignorantia_peccatum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q76_a2_omnis_ignorantia_peccatum M := by
  intro M hB hMut
  exact (thm_I_II_q76_a2 M hB).2.1 hMut.1

theorem OBJ_q76_a2_omnis_ignorantia_peccatum_counterfeit_sat :
    ∃ M_counter, OBJ_q76_a2_omnis_ignorantia_peccatum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q74_Q77_DeVitiisEtPeccatisState :=
    { baseCounterState with
      ignorantiaEstPeccatum := fun _ => True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_II_q76_a2 M_counter hB).2.1 trivial

/-! ## Mutant 6: `MUT_q77_a2_socratic_intellectualism` (`ST I-II, q. 77, a. 2`) -/

/-- Socratic intellectualist counter-position denying that passion can overcome reason possessing habitual/universal knowledge. -/
def MUT_q77_a2_socratic_intellectualism (M : I_II_Q74_Q77_DeVitiisEtPeccatisState) : Prop :=
  ¬ M.passioSuperatRationemContraScientiam .scientiaHabitualisVelUniversalis

theorem MUT_q77_a2_socratic_intellectualism_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q77_a2_socratic_intellectualism M := by
  intro M hB hMut
  exact hMut (thm_I_II_q77_a2 M hB).1

theorem MUT_q77_a2_socratic_intellectualism_counterfeit_sat :
    ∃ M_counter, MUT_q77_a2_socratic_intellectualism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q74_Q77_DeVitiisEtPeccatisState :=
    { baseCounterState with
      passioSuperatRationemContraScientiam := fun _ => False }
  refine ⟨M_counter, id, ?_⟩
  intro hB
  exact (thm_I_II_q77_a2 M_counter hB).1

end FormalSumma.Mutants.I_II_Q74_Q77_DeVitiisEtPeccatisMutants
