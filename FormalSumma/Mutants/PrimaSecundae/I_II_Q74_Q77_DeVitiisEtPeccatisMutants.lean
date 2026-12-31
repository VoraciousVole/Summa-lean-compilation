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

private def baseDisputatioEdge
    (art : ArticulusId) (src dst : LocusDisputationis) (rel : DisputatioRelatio) : Prop :=
  match art.stId, src, dst, rel with
  | "I-II.q74.a1", .res1, .obj1, .refutedPremise => True
  | "I-II.q74.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q74.a1", .res3, .obj3, .refutedPremise => True
  | "I-II.q74.a2", .res1, .obj1, .refutedPremise => True
  | "I-II.q74.a2", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q74.a2", .res3, .obj3, .refutedPremise => True
  | "I-II.q74.a3", .res1, .obj1, .refutedPremise => True
  | "I-II.q74.a3", .res2, .obj2, .refutedPremise => True
  | "I-II.q74.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q74.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q74.a4", .res2, .obj2, .refutedPremise => True
  | "I-II.q74.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q74.a5", .res1, .obj1, .refutedPremise => True
  | "I-II.q74.a5", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q74.a5", .res3, .obj3, .refutedPremise => True
  | "I-II.q74.a6", .res1, .obj1, .refutedPremise => True
  | "I-II.q74.a6", .res2, .obj2, .refutedPremise => True
  | "I-II.q74.a6", .res3, .obj3, .refutedPremise => True
  | "I-II.q74.a7", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q74.a7", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q74.a7", .res3, .obj3, .refutedPremise => True
  | "I-II.q74.a7", .res4, .obj4, .refutedPremise => True
  | "I-II.q74.a8", .res1, .obj1, .refutedPremise => True
  | "I-II.q74.a8", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q74.a8", .res3, .obj3, .refutedPremise => True
  | "I-II.q74.a8", .res4, .obj4, .refutedPremise => True
  | "I-II.q74.a8", .res5, .obj5, .refutedPremise => True
  | "I-II.q74.a8", .res6, .obj6, .refutedPremise => True
  | "I-II.q74.a9", .respondeo, .obj1, .directRespondeo => True
  | "I-II.q74.a9", .res1, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q74.a9", .res2, .obj3, .refutedPremise => True
  | "I-II.q74.a10", .res1, .obj1, .refutedPremise => True
  | "I-II.q74.a10", .res2, .obj2, .refutedPremise => True
  | "I-II.q74.a10", .res3, .obj3, .refutedPremise => True
  | "I-II.q75.a1", .res1, .obj1, .refutedPremise => True
  | "I-II.q75.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q75.a1", .res3, .obj3, .refutedPremise => True
  | "I-II.q75.a2", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q75.a2", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q75.a2", .res3, .obj3, .refutedPremise => True
  | "I-II.q75.a3", .res1, .obj1, .refutedPremise => True
  | "I-II.q75.a3", .res2, .obj2, .refutedPremise => True
  | "I-II.q75.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q75.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q75.a4", .res2, .obj2, .refutedPremise => True
  | "I-II.q75.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q76.a1", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q76.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q76.a1", .res3, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q76.a1", .res3, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q76.a1", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q76.a2", .res1, .obj1, .refutedPremise => True
  | "I-II.q76.a2", .res2, .obj2, .refutedPremise => True
  | "I-II.q76.a2", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q76.a2", .res4, .obj4, .refutedPremise => True
  | "I-II.q76.a2", .res5, .obj5, .refutedPremise => True
  | "I-II.q76.a3", .res1, .obj1, .refutedPremise => True
  | "I-II.q76.a3", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q76.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q76.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q76.a4", .res2, .obj2, .refutedPremise => True
  | "I-II.q76.a4", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q76.a4", .res4, .obj4, .refutedPremise => True
  | "I-II.q77.a1", .res1, .obj1, .refutedPremise => True
  | "I-II.q77.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q77.a1", .respondeo, .obj3, .directRespondeo => True
  | "I-II.q77.a2", .res1, .obj1, .refutedPremise => True
  | "I-II.q77.a2", .res2, .obj2, .refutedPremise => True
  | "I-II.q77.a2", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q77.a2", .res4, .obj4, .refutedPremise => True
  | "I-II.q77.a2", .res5, .obj5, .refutedPremise => True
  | "I-II.q77.a3", .res1, .obj1, .refutedPremise => True
  | "I-II.q77.a3", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q77.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q77.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q77.a4", .res2, .obj2, .refutedPremise => True
  | "I-II.q77.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q77.a4", .res4, .obj4, .refutedPremise => True
  | "I-II.q77.a5", .res1, .obj1, .refutedPremise => True
  | "I-II.q77.a5", .res2, .obj2, .refutedPremise => True
  | "I-II.q77.a5", .res3, .obj3, .refutedPremise => True
  | "I-II.q77.a5", .res4, .obj4, .refutedPremise => True
  | "I-II.q77.a6", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q77.a6", .res2, .obj2, .refutedPremise => True
  | "I-II.q77.a6", .res3, .obj3, .refutedPremise => True
  | "I-II.q77.a7", .res1, .obj1, .refutedPremise => True
  | "I-II.q77.a7", .res2, .obj2, .refutedPremise => True
  | "I-II.q77.a7", .res3, .obj3, .refutedPremise => True
  | "I-II.q77.a8", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q77.a8", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q77.a8", .res3, .obj3, .refutedPremise => True
  | _, _, _, _ => False

/-- Baseline state carrier used locally inside counterfeit-satisfiability proofs (independent of the Model module). -/
def baseCounterState : I_II_Q74_Q77_DeVitiisEtPeccatisState where
  ip := defaultIP
  disputatioEdge := baseDisputatioEdge
  voluntasPotestEsseSubiectumPeccati := petrusViator.statusViae = .inVia
  actusMoralisEstImmanensInOperante := petrusViator.personId = 1
  voluntasSolaSubiectum :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .utPrincipiumPrimumEliciens }
  potentiaImperataAVoluntateSubiectumPeccati := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  sensualitasPotestEsseSubiectumPeccati := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta
  motusSensualitatisNatusObedireRationi := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  peccatumInSensualitate := fun g => g = .peccatumVeniale
  ordinatioAdFinemUltimumPropriaRationi := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  ratioPotestEsseSubiectumPeccati := petrusViator.graceAndHabits.synderesis = true
  ratioPeccatErrandoEtNonReprimendo := (stepActus petrusViator false true).graceAndHabits.charity = false
  delectatioMorosaInRationeInferiori := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  consensusInActumInRationeSuperiori := omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  supremumIudicatoriumInRationeSuperiori := paulusViator.graceAndHabits.synderesis = true
  peccatumMortaleInRationeInferiori := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  delectatioCogitationisVsObiecti :=
    { idemRe := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      differensRatione := fun a b => a ≠ b }
  peccatumVenialeInRationeSuperioriDirigente := paulusViator.statusViae = .inVia
  venialeInRationeSuperioriCircaProprium :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .perSimplicemIntuitumAnteDeliberationem }
  peccatumHabetCausam := fun m => m = .perAccidens
  nonApplicatioRegulaeRationisEtLegis := (stepActus petrusViator false true).graceAndHabits.charity = false
  intentioBoniCommutabilis := paulusViator ∈ Ω₀.agents
  peccatumHabetCausamInterioremProximam := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  peccatumHabetCausamInterioremRemotam := omega0Ontologia.materiaPrima (.homo paulusViator)
  causaExteriorPeccati :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .utProponensEtInclinans }
  solusDeusMovetVoluntatemInterius := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  peccatumEstCausaPeccatiPerQuattuorCausas := petrusViator ≠ paulusViator
  ignorantiaCausaPeccati := fun m => m = .perAccidens
  ignorantiaOperaturUtRemovensProhibens := CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  ignorantiaEstPeccatum := fun g => g = .ignorantiaVincibilisObligatoria
  ignorantiaExcusatTotaliter := fun g => g = .ignorantiaInvincibilis
  ignorantiaDiminuitPeccatum := fun g => g = .ignorantiaInvincibilis
  ignorantiaAffectataAggravatPeccatum := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  passioMovetVoluntatem :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .indirectePerDistractionemEtApprehensionem }
  passioSuperatRationemContraScientiam := fun s => s = .scientiaHabitualisVelUniversalis
  scientiaInPassioneDistincta :=
    { idemRe := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      differensRatione := fun a b => a ≠ b }
  peccatumExPassioneEstExInfirmitate := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  amorSuiInordinatusEstCausaOmnisPeccati := paulusViator.graceAndHabits.charity = false
  triplexConcupiscentiaSufficiensDivisio := Ω₀.agents.length > 1
  passioDiminuitPeccatum := fun o => o = .antecedensCumUsuRationis
  passioConsequensSignificatMaioremVoluntatem := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  passioExcusatTotaliter := fun o => o = .antecedensNonVoluntariaInCausa
  peccatumExPassioneInGravitate := fun o g =>
    (o = .nonSubitaCumDeliberatione ∧ g = .peccatumMortale) ∨
    (o = .subitaAnteDeliberationem ∧ g = .peccatumVeniale)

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
          secundumQuid := fun _ _ => petrusViator = paulusViator }
      potentiaImperataAVoluntateSubiectumPeccati :=
        paulusViator.graceAndHabits.sanctifyingGrace = true }
  refine ⟨M_counter, ⟨rfl, fun h => Bool.noConfusion h⟩, ?_⟩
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
        { simpliciter := fun _ => omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
          secundumQuid := fun _ _ =>
            omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens } }
  refine ⟨M_counter, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_I_II_q75_a3 M_counter hB).2.1 rfl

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
      ignorantiaEstPeccatum := fun _ =>
        (stepActus petrusViator false true).graceAndHabits.charity = false }
  refine ⟨M_counter, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_I_II_q76_a2 M_counter hB).2.1 rfl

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
      passioSuperatRationemContraScientiam := fun _ =>
        paulusViator.graceAndHabits.sanctifyingGrace = true }
  refine ⟨M_counter, fun h => Bool.noConfusion h, ?_⟩
  intro hB
  exact Bool.noConfusion (thm_I_II_q77_a2 M_counter hB).1

end FormalSumma.Mutants.I_II_Q74_Q77_DeVitiisEtPeccatisMutants
