import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q16_Q18_DeActibusHumanis

/-!
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "UltimusFinis", "Electio", "Ratio", "Imperium", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Circumstantia"]
@english_summary "Adversarial mutant suite for ST I-II, qq. 16-18 testing 8 distinct objection and historical counter-position mutants (including both BlindA-vs-BlindB adjudication axes at I-II.q17.a4 and I-II.q18.a7), each dual-proven as refuted by RespondeoBody and counterfeit-satisfiable by a single-field Ω₀-grounded counter-state."
-/

namespace FormalSumma.Mutants.I_II_Q16_Q18_DeActibusHumanisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q16_Q18_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q16_Q18_DeActibusHumanis

/-! ### Self-Contained `Ω₀`-Grounded Baseline State (Zero Model Import) -/

private def localStageRank : Nat → Nat := id

private def localUsusSub (r : RespectusUsus) : Prop :=
  r ≠ .secundumFinemUltimumPerSe

private def localFruitioSub (r : RespectusUsus) : Prop :=
  r = .secundumFinemUltimumPerSe

private def localAssensusImperabilis (r : RespectusImperii) : Prop :=
  r = .secundumAssensumNonEvidentem

private def localImperiumVegetabile (r : RespectusImperii) : Prop :=
  r = .secundumDispositionemExteriorem

private def localImperiumMembrorum (r : RespectusImperii) : Prop :=
  r ≠ .secundumImpedimentumOrgani

private def localBonumSimpliciter (bonObj bonCirc bonFin : Prop) : Prop :=
  bonObj ∧ bonCirc ∧ bonFin

private def localQualitas : ConditioObiecti → QualitasMoralis
  | .conveniensRationi => .bonum
  | .repugnansRationi  => .malum
  | .neuterAdRationem  => .indifferens

private def localMutatSpeciem (c : ConditioCircumstantiae) : Prop :=
  c = .mutatOrdinemRationisSpecialem

private def localAugetGradum : ConditioCircumstantiae → Prop
  | .mutatOrdinemRationisSpecialem => 0 < 2
  | .augetQuantitatemTantum        => 0 < 1

private def localBaseState : I_II_Q16_Q18_DeActibusHumanisState where
  ip := defaultIP
  q16_a1_usus_est_actus_voluntatis := FacultasActus.voluntas ≠ FacultasActus.ratio
  q16_a1_usus_applicat_ad_operationem := petrusViator ∈ Ω₀.agents
  q16_a1_usus_praesupponit_rationem :=
    RespectusUsus.secundumOrdinationemRationis ≠ RespectusUsus.secundumInstinctumNaturalem
  q16_a1_usus_movet_potentias_executivas :=
    FacultasActus.voluntas ≠ FacultasActus.potentiaMotivaExterna
  q16_a2_bruta_non_cognoscunt_proportionem :=
    omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCorporeaBruta
  q16_a2_bruta_non_utuntur_simpliciter :=
    omega0Ontologia.gradus .panisSubstantia ≠ GradusEntis.substantiaCompositaRationalis
  q16_a2_bruta_usus_secundum_instinctum :=
    RespectusUsus.secundumInstinctumNaturalem ≠ RespectusUsus.secundumPropriamRationem
  q16_a2_rationalia_utuntur_simpliciter :=
    omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.substantiaCompositaRationalis
  q16_a3_ultimus_finis_non_sub_usu_simpliciter := ¬ localUsusSub .secundumFinemUltimumPerSe
  q16_a3_ultimus_finis_sub_fruitione := localFruitioSub .secundumFinemUltimumPerSe
  q16_a3_ad_finem_sub_usu_simpliciter := localUsusSub .secundumPropriamRationem
  q16_a3_finis_intermedius_secundum_quid := localUsusSub .secundumFinemIntermedium
  q16_a4_electio_proportio_interna :=
    HabitudoVoluntatis.proportioInternaAdRem ≠ HabitudoVoluntatis.realisAssecutioVelExsecutio
  q16_a4_usus_exec_assecutio_realis :=
    HabitudoVoluntatis.realisAssecutioVelExsecutio ≠ HabitudoVoluntatis.proportioInternaAdRem
  q16_a4_electio_praecedit_usum_exec := localStageRank 0 < localStageRank 3
  q16_a4_usus_exec_non_praecedit_electionem := ¬ (localStageRank 3 < localStageRank 0)
  q17_a1_imperium_essentialiter_rationis :=
    RespectusImperii.secundumOrdinationemRationis ≠
      RespectusImperii.secundumVirtutemMoventemVoluntatis
  q17_a1_imperium_ordinat_cum_intimatione :=
    RespectusImperii.secundumOrdinationemRationis ≠
      RespectusImperii.secundumActumNaturalemSineApprehensione
  q17_a1_imperium_praesupponit_voluntatem := FacultasActus.voluntas ≠ FacultasActus.ratio
  q17_a1_imperium_vis_motiva_secundum_quid :=
    RespectusImperii.secundumVirtutemMoventemVoluntatis ≠
      RespectusImperii.secundumImpedimentumOrgani
  q17_a2_bruta_non_habent_rationem_nec_imp :=
    omega0Ontologia.gradus .panisSubstantia ≠ GradusEntis.substantiaCompositaRationalis
  q17_a2_bruta_agunt_impetu_naturali :=
    ModusAppetitus.appetitusNaturalis ≠ ModusAppetitus.appetitusRationalis
  q17_a2_imperare_exigit_rationem_et_volunt :=
    FacultasActus.ratio ≠ FacultasActus.animaVegetabilis
  q17_a3_usus_referens_praecedit_imperium := localStageRank 1 < localStageRank 2
  q17_a3_imperium_praecedit_usum_exec := localStageRank 2 < localStageRank 3
  q17_a3_imperium_non_praecedit_usus_ref := ¬ (localStageRank 2 < localStageRank 1)
  q17_a4_unum_in_genere_moris_totum := petrusViator.statusViae = paulusViator.statusViae
  q17_a4_materia_forma_unitas :=
    RespectusUnitatisImperii.secundumFormamEtMateriamActusHumani ≠
      RespectusUnitatisImperii.secundumDiversasPotentias
  q17_a4_non_idem_re_diversae_potentiae :=
    FacultasActus.ratio ≠ FacultasActus.potentiaMotivaExterna
  q17_a4_differens_ratione := petrusViator ≠ paulusViator
  q17_a5_voluntas_imperatur_in_potestate := ∀ n : Nat, 1 ≤ n → 0 < n
  q17_a5_primus_motus_non_imperatur := ¬ (0 < (0 : Nat))
  q17_a5_existit_primus_motus_uncommanded := ∃ n : Nat, n = 0
  q17_a6_ratio_reflectitur_exercitium_imp := localStageRank 1 < localStageRank 2
  q17_a6_assensus_evidens_non_imperatur :=
    ¬ localAssensusImperabilis .secundumAssensumEvidentem
  q17_a6_assensus_non_evidens_imperatur :=
    localAssensusImperabilis .secundumAssensumNonEvidentem
  q17_a6_disputatio_sc_et_directResp := directRespQ17A6 .obj3 = true
  q17_a7_appetitus_sensitivus_animalis :=
    ModusAppetitus.appetitusAnimalis ≠ ModusAppetitus.appetitusRationalis
  q17_a7_principatus_politicus_et_regalis :=
    FacultasActus.ratio ≠ FacultasActus.appetitusSensitivus
  q17_a7_principatus_non_despoticus :=
    ModusPrincipatus.politicusEtRegalis ≠ ModusPrincipatus.despoticus
  q17_a7_resistentia_motus_praevenientis :=
    RespectusImperii.secundumImpedimentumOrgani ≠
      RespectusImperii.secundumOrdinationemRationis
  q17_a8_vegetabile_appetitus_naturalis :=
    ModusAppetitus.appetitusNaturalis ≠ ModusAppetitus.appetitusAnimalis
  q17_a8_vegetabile_non_imperatur_simpliciter :=
    ¬ localImperiumVegetabile .secundumActumNaturalemSineApprehensione
  q17_a8_vegetabile_dispositio_secundum_quid :=
    localImperiumVegetabile .secundumDispositionemExteriorem
  q17_a8_disputatio_multi_to_multi :=
    mappaDisputatioQ17A8 .res2 .obj1 = some .distinctioSecundumQuid ∧
    mappaDisputatioQ17A8 .res2 .obj2 = some .distinctioSecundumQuid
  q17_a9_membra_organa_potentiae_motivae :=
    FacultasActus.potentiaMotivaExterna ≠ FacultasActus.animaVegetabilis
  q17_a9_membra_voluntaria_despotice_imp := localImperiumMembrorum .secundumExercitiumActus
  q17_a9_membra_impedita_vel_involunt_exempta :=
    ¬ localImperiumMembrorum .secundumImpedimentumOrgani
  q18_a1_bonitas_secundum_esse_actuale :=
    omega0Ontologia.gradus (.homo paulusViator) = GradusEntis.substantiaCompositaRationalis
  q18_a1_plenitudo_bonum_defectus_malum :=
    ∀ (bonObj bonCirc bonFin : Prop),
      (¬ bonObj ∨ ¬ bonCirc ∨ ¬ bonFin) → ¬ localBonumSimpliciter bonObj bonCirc bonFin
  q18_a1_existit_actus_humanus_malus :=
    (stepActus paulusViator false true).graceAndHabits.sanctifyingGrace = false
  q18_a2_bonitas_malitia_ex_obiecto_ratione :=
    localQualitas .conveniensRationi = .bonum ∧ localQualitas .repugnansRationi = .malum
  q18_a3_circumstantia_analoga_accidenti :=
    RespectusBonitatis.secundumCircumstantiam ≠ RespectusBonitatis.secundumObiectum
  q18_a3_defectus_circumstantiae_inducit_malum :=
    ∀ (bonObj bonCirc bonFin : Prop), ¬ bonCirc → ¬ localBonumSimpliciter bonObj bonCirc bonFin
  q18_a4_bonitas_malitia_ex_fine :=
    RespectusBonitatis.secundumFinem ≠ RespectusBonitatis.secundumEsseActuale
  q18_a4_bonum_ex_integra_causa_iff :=
    ∀ (bonObj bonCirc bonFin : Prop),
      localBonumSimpliciter bonObj bonCirc bonFin ↔ (bonObj ∧ bonCirc ∧ bonFin)
  q18_a5_species_ex_obiecto_ratione :=
    ConditioObiecti.conveniensRationi ≠ ConditioObiecti.repugnansRationi
  q18_a5_existunt_bona_et_mala_in_specie :=
    QualitasMoralis.bonum ≠ QualitasMoralis.malum
  q18_a6_species_ex_fine_formalis_interior :=
    RespectusBonitatis.secundumFinem ≠ RespectusBonitatis.secundumObiectum
  q18_a6_species_ex_obiecto_materialis_ext :=
    RespectusBonitatis.secundumObiectum ≠ RespectusBonitatis.secundumCircumstantiam
  q18_a7_per_se_obiectum_sub_fine :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  q18_a7_per_accidens_neutra_sub_altera :=
    CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  q18_a8_existit_indifferens_in_specie :=
    localQualitas .neuterAdRationem = .indifferens
  q18_a9_nullus_actus_humanus_indifferens :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  q18_a9_actus_hominis_potest_esse_indifferens :=
    localQualitas .neuterAdRationem = .indifferens
  q18_a10_circumstantia_speciem_iff_ratio :=
    ∀ c : ConditioCircumstantiae, localMutatSpeciem c ↔ c = .mutatOrdinemRationisSpecialem
  q18_a10_existit_circumstantia_specificans :=
    localMutatSpeciem .mutatOrdinemRationisSpecialem
  q18_a11_existit_augmentum_sine_nova_specie :=
    localAugetGradum .augetQuantitatemTantum ∧ ¬ localMutatSpeciem .augetQuantitatemTantum
  q18_a11_non_omne_augmentum_mutat_speciem :=
    ¬ (∀ c : ConditioCircumstantiae, localAugetGradum c → localMutatSpeciem c)

/-! ### 8 Dual-Proven Objection & Counter-Position Mutants -/

/-- `ST I-II, q. 16, a. 3` objection mutant: treats the ultimate end itself as falling under strict *usus* *simpliciter*. -/
def OBJ_Q16_A3_UsusUltimiFinis (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ¬ M.q16_a3_ultimus_finis_non_sub_usu_simpliciter

theorem OBJ_Q16_A3_UsusUltimiFinis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q16_A3_UsusUltimiFinis M := by
  intro M hB hMut
  exact hMut (thm_I_II_q16_a3 M hB).1

theorem OBJ_Q16_A3_UsusUltimiFinis_counterfeit_sat :
    ∃ M_counter, OBJ_Q16_A3_UsusUltimiFinis M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ localBaseState with
    q16_a3_ultimus_finis_non_sub_usu_simpliciter := localUsusSub .secundumFinemUltimumPerSe }, ?_, ?_⟩
  · intro h
    exact h rfl
  · intro hB
    exact OBJ_Q16_A3_UsusUltimiFinis_refuted _ hB (fun h => h rfl)

/-- `ST I-II, q. 16, a. 4` objection mutant: places executive *usus* prior to *electio*. -/
def OBJ_Q16_A4_UsusAnteElectionem (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ¬ M.q16_a4_electio_praecedit_usum_exec

theorem OBJ_Q16_A4_UsusAnteElectionem_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q16_A4_UsusAnteElectionem M := by
  intro M hB hMut
  exact hMut (thm_I_II_q16_a4 M hB).2.2.1

theorem OBJ_Q16_A4_UsusAnteElectionem_counterfeit_sat :
    ∃ M_counter, OBJ_Q16_A4_UsusAnteElectionem M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ localBaseState with
    q16_a4_electio_praecedit_usum_exec := localStageRank 3 < localStageRank 0 }, ?_, ?_⟩
  · exact Nat.not_lt_zero 3
  · intro hB
    exact OBJ_Q16_A4_UsusAnteElectionem_refuted _ hB (Nat.not_lt_zero 3)

/-- Voluntarist counter-position against `ST I-II, q. 17, a. 1`: denies that *imperium* is essentially an act of reason. -/
def MUT_Q17_A1_ImperiumVoluntatisTantum (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ¬ M.q17_a1_imperium_essentialiter_rationis

theorem MUT_Q17_A1_ImperiumVoluntatisTantum_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q17_A1_ImperiumVoluntatisTantum M := by
  intro M hB hMut
  exact hMut (thm_I_II_q17_a1 M hB).1

theorem MUT_Q17_A1_ImperiumVoluntatisTantum_counterfeit_sat :
    ∃ M_counter, MUT_Q17_A1_ImperiumVoluntatisTantum M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ localBaseState with
    q17_a1_imperium_essentialiter_rationis :=
      RespectusImperii.secundumOrdinationemRationis =
        RespectusImperii.secundumVirtutemMoventemVoluntatis }, ?_, ?_⟩
  · exact fun h => RespectusImperii.noConfusion h
  · intro hB
    exact MUT_Q17_A1_ImperiumVoluntatisTantum_refuted _ hB (fun h => RespectusImperii.noConfusion h)

/-- Adjudication-axis counter-position against `ST I-II, q. 17, a. 4` (and `IP-0162`): collapses command and commanded act into strict real identity (`idemRe`). -/
def MUT_Q17_A4_IdemReImperiumEtActus (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ¬ M.q17_a4_non_idem_re_diversae_potentiae

theorem MUT_Q17_A4_IdemReImperiumEtActus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q17_A4_IdemReImperiumEtActus M := by
  intro M hB hMut
  exact hMut (thm_I_II_q17_a4 M hB).2.2.1

theorem MUT_Q17_A4_IdemReImperiumEtActus_counterfeit_sat :
    ∃ M_counter, MUT_Q17_A4_IdemReImperiumEtActus M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ localBaseState with
    q17_a4_non_idem_re_diversae_potentiae :=
      FacultasActus.ratio = FacultasActus.potentiaMotivaExterna }, ?_, ?_⟩
  · exact fun h => FacultasActus.noConfusion h
  · intro hB
    exact MUT_Q17_A4_IdemReImperiumEtActus_refuted _ hB (fun h => FacultasActus.noConfusion h)

/-- `ST I-II, q. 17, a. 7` objection mutant: asserts despotic rather than politic/royal rule of reason over the sensitive appetite. -/
def OBJ_Q17_A7_PrincipatusDespoticusSensitivus (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ¬ M.q17_a7_principatus_non_despoticus

theorem OBJ_Q17_A7_PrincipatusDespoticusSensitivus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q17_A7_PrincipatusDespoticusSensitivus M := by
  intro M hB hMut
  exact hMut (thm_I_II_q17_a7 M hB).2.2.1

theorem OBJ_Q17_A7_PrincipatusDespoticusSensitivus_counterfeit_sat :
    ∃ M_counter, OBJ_Q17_A7_PrincipatusDespoticusSensitivus M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ localBaseState with
    q17_a7_principatus_non_despoticus :=
      ModusPrincipatus.politicusEtRegalis = ModusPrincipatus.despoticus }, ?_, ?_⟩
  · exact fun h => ModusPrincipatus.noConfusion h
  · intro hB
    exact OBJ_Q17_A7_PrincipatusDespoticusSensitivus_refuted _ hB
      (fun h => ModusPrincipatus.noConfusion h)

/-- Counter-position against `ST I-II, q. 18, a. 4` (and `IP-0164`): denies the Dionysian *bonum ex integra causa* equivalence. -/
def MUT_Q18_A4_BonumNonExIntegraCausa (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ¬ M.q18_a4_bonum_ex_integra_causa_iff

theorem MUT_Q18_A4_BonumNonExIntegraCausa_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q18_A4_BonumNonExIntegraCausa M := by
  intro M hB hMut
  exact hMut (thm_I_II_q18_a4 M hB).2.1

theorem MUT_Q18_A4_BonumNonExIntegraCausa_counterfeit_sat :
    ∃ M_counter, MUT_Q18_A4_BonumNonExIntegraCausa M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ localBaseState with
    q18_a4_bonum_ex_integra_causa_iff := petrusViator = paulusViator }, ?_, ?_⟩
  · exact omega0_non_trivial_agents
  · intro hB
    exact MUT_Q18_A4_BonumNonExIntegraCausa_refuted _ hB omega0_non_trivial_agents

/-- Adjudication-axis counter-position against `ST I-II, q. 18, a. 7` (and `IP-0165`): denies subordination of the object-species under the end-species under *per se* ordination. -/
def MUT_Q18_A7_FinisSubObiectoPerSe (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ¬ M.q18_a7_per_se_obiectum_sub_fine

theorem MUT_Q18_A7_FinisSubObiectoPerSe_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q18_A7_FinisSubObiectoPerSe M := by
  intro M hB hMut
  exact hMut (thm_I_II_q18_a7 M hB).1

theorem MUT_Q18_A7_FinisSubObiectoPerSe_counterfeit_sat :
    ∃ M_counter, MUT_Q18_A7_FinisSubObiectoPerSe M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ localBaseState with
    q18_a7_per_se_obiectum_sub_fine :=
      CausalitasModus.perSe = CausalitasModus.perAccidens }, ?_, ?_⟩
  · exact fun h => CausalitasModus.noConfusion h
  · intro hB
    exact MUT_Q18_A7_FinisSubObiectoPerSe_refuted _ hB (fun h => CausalitasModus.noConfusion h)

/-- `ST I-II, q. 18, a. 9` objection mutant: permits individual deliberate *actus humani* to remain morally indifferent. -/
def OBJ_Q18_A9_ActusHumanusIndifferensInIndividuo (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ¬ M.q18_a9_nullus_actus_humanus_indifferens

theorem OBJ_Q18_A9_ActusHumanusIndifferensInIndividuo_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q18_A9_ActusHumanusIndifferensInIndividuo M := by
  intro M hB hMut
  exact hMut (thm_I_II_q18_a9 M hB).1

theorem OBJ_Q18_A9_ActusHumanusIndifferensInIndividuo_counterfeit_sat :
    ∃ M_counter,
      OBJ_Q18_A9_ActusHumanusIndifferensInIndividuo M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ localBaseState with
    q18_a9_nullus_actus_humanus_indifferens :=
      GenusActus.actusHumanus = GenusActus.actusHominis }, ?_, ?_⟩
  · exact fun h => GenusActus.noConfusion h
  · intro hB
    exact OBJ_Q18_A9_ActusHumanusIndifferensInIndividuo_refuted _ hB
      (fun h => GenusActus.noConfusion h)

end FormalSumma.Mutants.I_II_Q16_Q18_DeActibusHumanisMutants
