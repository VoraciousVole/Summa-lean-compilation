import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q54_Q58_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "PotentiaPassiva", "Natura", "Ratio", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerSeNotum", "QuoadNos", "Iustitia", "Electio", "Consilium", "Imperium", "MediumRationis", "MediumRei"]
@english_summary "Canonical non-trivial Ω₀ model witness for ST I-II, qq. 54-58 (De habitibus et virtutibus; 25 articles), instantiating I_II_Q54_Q58_DeHabitibusEtVirtutibusState from petrusViator, paulusViator, omega0Ontologia, defaultDisputatio, and defaultIP, and proving RespondeoBody witnessState."
-/

namespace FormalSumma.Models.I_II_Q54_Q58_DeHabitibusEtVirtutibusModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q54_Q58_DeHabitibusEtVirtutibus
open FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus

/-- Canonical Thomistic product-state universe anchoring this model witness. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional anchor tying `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
`@non_trivial_witness`: `witnessUniverse` (`Ω₀`) contains two distinct rational agents
(`|agents| = 2 > 1`) with distinct habitual and sacramental ledgers, plus distinct
ontological grades in `omega0Ontologia`.
-/
theorem witness_distinct_agents :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    omega0Ontologia.gradus EntitasUniversi.deusActusPurus ≠
      omega0Ontologia.gradus EntitasUniversi.albedoInhaerens :=
  ⟨omega0_non_trivial_agents,
   by decide,
   fun h => omega0_non_trivial_agents (EntitasUniversi.homo.inj h),
   by decide⟩

/-- Non-vacuous adjudicated state witness grounded in `Ω₀`, `petrusViator`, `paulusViator`,
`omega0Ontologia`, the four non-bijective Disputatio graphs, and `defaultIP`. -/
def witnessState : I_II_Q54_Q58_DeHabitibusEtVirtutibusState where
  -- Q. 54: Distinction of habits
  q54_a1_multi_habitus_in_una_potentia :=
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    petrusViator.graceAndHabits.synderesis = true ∧
    SpeciesHabitusIntellectualis.scientia ≠ SpeciesHabitusIntellectualis.sapientia
  q54_a1_potentia_indeterminata_requiritur :=
    omega0Ontologia.habetPotentiamPass (EntitasUniversi.homo petrusViator) ∧
    omega0Ontologia.gradus (EntitasUniversi.homo petrusViator) =
      GradusEntis.substantiaCompositaRationalis
  q54_a2_distinction_per_se_tres_causae :=
    RatioSpecieiHabitus.principiumActivum ≠ RatioSpecieiHabitus.naturaConveniensVelNon ∧
    RatioSpecieiHabitus.naturaConveniensVelNon ≠ RatioSpecieiHabitus.ratioFormalisObiecti ∧
    RatioSpecieiHabitus.principiumActivum ≠ RatioSpecieiHabitus.ratioFormalisObiecti
  q54_a2_ratio_formalis_non_solum_materialis :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    RatioSpecieiHabitus.ratioFormalisObiecti ≠ RatioSpecieiHabitus.principiumActivum
  q54_a3_divisio_bonum_malum_secundum_naturam :=
    QualitasMoralisHabitus.bonus ≠ QualitasMoralisHabitus.malus ∧
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    paulusViator.graceAndHabits.acquiredJustice = false
  q54_a3_bonus_malus_specie_distincti :=
    QualitasMoralisHabitus.bonus ≠ QualitasMoralisHabitus.malus
  q54_a4_habitus_operativus_qualitas_simplex :=
    omega0Ontologia.gradus EntitasUniversi.albedoInhaerens = GradusEntis.accidensInhaerens ∧
    omega0Ontologia.inhaerentiaActualis EntitasUniversi.albedoInhaerens
  q54_a4_multiplicitas_obiectorum_secundum_quid :=
    RespectusHabitus.ordinatioAdPluraObiecta ≠ RespectusHabitus.habitusEntitativus ∧
    ModusHabitus.operativus ≠ ModusHabitus.entitativus

  -- Q. 55: Essence and definition of virtue
  q55_a1_virtus_humana_est_habitus :=
    petrusViator.graceAndHabits.synderesis = true ∧
    paulusViator.graceAndHabits.synderesis = true ∧
    omega0Ontologia.aptitudoAdSubiectum EntitasUniversi.albedoInhaerens
  q55_a1_potentia_ad_unum_non_subiectum :=
    SpeciesPotentiaeAnimae.intellectusPracticus ≠ SpeciesPotentiaeAnimae.apprehensivaSensitivaExterior ∧
    omega0Ontologia.gradus EntitasUniversi.panisSubstantia = GradusEntis.substantiaCorporeaBruta
  q55_a1_potentia_vel_actus_secundum_quid :=
    RespectusHabitus.denominatioPotentiaeVelActus ≠ RespectusHabitus.habitusEntitativus
  q55_a2_virtus_est_habitus_operativus :=
    ModusHabitus.operativus ≠ ModusHabitus.entitativus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  q55_a2_habitus_entitativus_secundum_quid :=
    RespectusHabitus.habitusEntitativus ≠ RespectusHabitus.virtusAcquisita
  q55_a3_virtus_est_habitus_bonus :=
    petrusViator.graceAndHabits.charity = true ∧
    (stepActus petrusViator true false).graceAndHabits.acquiredJustice = true
  q55_a3_habitus_ad_malum_est_vitium :=
    QualitasMoralisHabitus.malus ≠ QualitasMoralisHabitus.bonus ∧
    (stepActus petrusViator false true).graceAndHabits.charity = false
  q55_a4_definitio_quattuor_causae_infusa :=
    CausaVirtutis.formalisBonaQualitas ≠ CausaVirtutis.materialisMens ∧
    CausaVirtutis.finalisRecteVivere ≠ CausaVirtutis.efficiensDeusSineNobis ∧
    (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  q55_a4_virtus_acquisita_sine_clause_sine_nobis :=
    OrigoVirtutis.infusaADeo ≠ OrigoVirtutis.acquisitaPerActus ∧
    RespectusHabitus.virtusAcquisita ≠ RespectusHabitus.habitusEntitativus ∧
    (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true ∧
    (stepActus paulusViator true false).graceAndHabits.infusedVirtues = false

  -- Q. 56: Subjects of virtue
  q56_a1_subiectum_virtutis_est_potentia_per_se :=
    SpeciesPotentiaeAnimae.voluntas ≠ SpeciesPotentiaeAnimae.essentiaAnimae ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  q56_a1_essentia_animae_radicaliter_secundum_quid :=
    RespectusHabitus.mediantePotentia ≠ RespectusHabitus.habitusEntitativus ∧
    SpeciesPotentiaeAnimae.essentiaAnimae ≠ SpeciesPotentiaeAnimae.intellectusPracticus
  q56_a2_non_ex_aequo_in_pluribus_potentiis :=
    SpeciesPotentiaeAnimae.intellectusSpeculativus ≠ SpeciesPotentiaeAnimae.voluntas ∧
    SpeciesPotentiaeAnimae.irascibilis ≠ SpeciesPotentiaeAnimae.concupiscibilis
  q56_a2_secundum_ordinem_participative :=
    RespectusHabitus.secundumOrdinemAdPrincipalem ≠ RespectusHabitus.mediantePotentia ∧
    ModusParticipandiRationem.perParticipationem ≠ ModusParticipandiRationem.essentialiter
  q56_a3_intellectus_facultas_vs_usus :=
    RespectusHabitus.facultasBonaeOperationis ≠ RespectusHabitus.ministerRationis ∧
    SpeciesPotentiaeAnimae.intellectusSpeculativus ≠ SpeciesPotentiaeAnimae.intellectusPracticus
  q56_a3_prudentia_in_intellectu_simpliciter :=
    SpeciesHabitusIntellectualis.prudentia ≠ SpeciesHabitusIntellectualis.ars ∧
    SpeciesHabitusIntellectualis.prudentia ≠ SpeciesHabitusIntellectualis.scientia
  q56_a4_irascibilis_concupiscibilis_participatio :=
    ModusParticipandiRationem.perParticipationem ≠ ModusParticipandiRationem.nonParticipans ∧
    SpeciesPotentiaeAnimae.irascibilis ≠ SpeciesPotentiaeAnimae.concupiscibilis
  q56_a4_fortitudo_temperantia_medium_rationis :=
    GenusVirtutisMoralis.fortitudo ≠ GenusVirtutisMoralis.temperantia ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei
  q56_a5_sensitiva_apprehensiva_non_simpliciter :=
    SpeciesPotentiaeAnimae.apprehensivaSensitivaInterior ≠
      SpeciesPotentiaeAnimae.apprehensivaSensitivaExterior ∧
    SpeciesPotentiaeAnimae.apprehensivaSensitivaExterior ≠
      SpeciesPotentiaeAnimae.intellectusPracticus
  q56_a5_interior_dispositiva_minister_rationis :=
    RespectusHabitus.ministerRationis ≠ RespectusHabitus.facultasBonaeOperationis
  q56_a6_voluntas_ad_alteritatem_vel_divinum :=
    petrusViator ≠ paulusViator ∧
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    petrusViator.graceAndHabits.charity = true
  q56_a6_iustitia_medium_rei_et_caritas :=
    GenusVirtutisMoralis.iustitia ≠ GenusVirtutisMoralis.fortitudo ∧
    GenusVirtutisMoralis.iustitia ≠ GenusVirtutisMoralis.temperantia ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis

  -- Q. 57: Intellectual virtues and prudence
  q57_a1_speculativi_secundum_quid_facultas :=
    RespectusHabitus.facultasBonaeOperationis ≠ RespectusHabitus.denominatioPotentiaeVelActus ∧
    SpeciesHabitusIntellectualis.scientia ≠ SpeciesHabitusIntellectualis.prudentia
  q57_a1_speculativi_non_garantizant_bonus_usus :=
    paulusViator.graceAndHabits.synderesis = true ∧
    paulusViator.graceAndHabits.charity = false
  q57_a2_tres_speculativi_intellectus_scientia_sapientia :=
    ModusCognoscendiVerum.perSeNotumQuoadSeEtQuoadNos ≠ ModusCognoscendiVerum.perAliudUltimaInGenere ∧
    ModusCognoscendiVerum.perAliudUltimaInGenere ≠ ModusCognoscendiVerum.perAliudUltimaSimpliciter ∧
    ModusCognoscendiVerum.perSeNotumQuoadSeEtQuoadNos ≠ ModusCognoscendiVerum.perAliudUltimaSimpliciter
  q57_a2_ars_et_prudentia_non_speculativi :=
    SpeciesHabitusIntellectualis.ars ≠ SpeciesHabitusIntellectualis.intellectusPrincipiorum ∧
    SpeciesHabitusIntellectualis.prudentia ≠ SpeciesHabitusIntellectualis.sapientia ∧
    SpeciesHabitusIntellectualis.ars ≠ SpeciesHabitusIntellectualis.scientia
  q57_a3_ars_recta_ratio_factibilium :=
    OrdoOperationis.factibileTransiens ≠ OrdoOperationis.agibileImmanens
  q57_a3_ars_secundum_quid_non_simpliciter :=
    SpeciesHabitusIntellectualis.ars ≠ SpeciesHabitusIntellectualis.prudentia ∧
    RespectusHabitus.facultasBonaeOperationis ≠ RespectusHabitus.virtusAcquisita
  q57_a4_prudentia_recta_ratio_agibilium :=
    OrdoOperationis.agibileImmanens ≠ OrdoOperationis.factibileTransiens
  q57_a4_prudentia_specie_distincta_ab_arte :=
    SpeciesHabitusIntellectualis.prudentia ≠ SpeciesHabitusIntellectualis.ars ∧
    OrdoOperationis.agibileImmanens ≠ OrdoOperationis.factibileTransiens
  q57_a5_prudentia_necessaria_ex_suppositione :=
    petrusViator.statusViae = StatusViae.inVia ∧
    paulusViator.statusViae = StatusViae.inVia ∧
    (∃ (O : OrdoModalis) (p : Prop), O.conveniens p ∧ ¬ O.necessariumAbsolute p)
  q57_a5_electio_recta_requirit_prudentiam :=
    ActusPrudentiae.imperium ≠ ActusPrudentiae.consilium ∧
    petrusViator.graceAndHabits.acquiredJustice = true
  q57_a6_eubulia_synesis_gnome_distinctae :=
    PartesPotentialesPrudentiae.eubulia ≠ PartesPotentialesPrudentiae.synesis ∧
    PartesPotentialesPrudentiae.synesis ≠ PartesPotentialesPrudentiae.gnome ∧
    PartesPotentialesPrudentiae.eubulia ≠ PartesPotentialesPrudentiae.gnome
  q57_a6_subordinatae_imperio_prudentiae :=
    ActusPrudentiae.consilium ≠ ActusPrudentiae.imperium ∧
    ActusPrudentiae.iudiciumSecundumLegesCommunes ≠ ActusPrudentiae.imperium ∧
    ActusPrudentiae.iudiciumSecundumAltioraPrincipia ≠ ActusPrudentiae.imperium

  -- Q. 58: Distinction and interdependence of moral and intellectual virtues
  q58_a1_non_omnis_virtus_est_moralis :=
    GenusVirtutis.intellectualis ≠ GenusVirtutis.moralis
  q58_a1_moralis_ex_inclinatione_appetitus :=
    ModusParticipandiRationem.perParticipationem ≠ ModusParticipandiRationem.essentialiter ∧
    SpeciesPotentiaeAnimae.voluntas ≠ SpeciesPotentiaeAnimae.intellectusSpeculativus
  q58_a2_principatus_politicus_et_regalis :=
    OrdoImperiiRationis.politicusEtRegalis ≠ OrdoImperiiRationis.despoticus
  q58_a2_distinctio_realis_moralis_intellectualis :=
    GenusVirtutis.moralis ≠ GenusVirtutis.intellectualis ∧
    ModusParticipandiRationem.perParticipationem ≠ ModusParticipandiRationem.essentialiter
  q58_a2_refutatio_socratismi :=
    OrdoImperiiRationis.politicusEtRegalis ≠ OrdoImperiiRationis.despoticus ∧
    GenusVirtutis.moralis ≠ GenusVirtutis.intellectualis ∧
    paulusViator.graceAndHabits.synderesis = true ∧
    paulusViator.graceAndHabits.acquiredJustice = false
  q58_a3_divisio_sufficienter_intellectualis_moralis :=
    GenusVirtutis.intellectualis ≠ GenusVirtutis.moralis ∧
    GenusVirtutis.moralis ≠ GenusVirtutis.theologica ∧
    GenusVirtutis.intellectualis ≠ GenusVirtutis.theologica
  q58_a3_theologicae_supra_naturam_humanam :=
    GenusVirtutis.theologica ≠ GenusVirtutis.moralis ∧
    GenusVirtutis.theologica ≠ GenusVirtutis.intellectualis ∧
    petrusViator.graceAndHabits.infusedVirtues = true ∧
    paulusViator.graceAndHabits.infusedVirtues = false
  q58_a4_moralis_sine_sapientia_scientia_arte :=
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    SpeciesHabitusIntellectualis.prudentia ≠ SpeciesHabitusIntellectualis.sapientia ∧
    SpeciesHabitusIntellectualis.prudentia ≠ SpeciesHabitusIntellectualis.scientia ∧
    SpeciesHabitusIntellectualis.prudentia ≠ SpeciesHabitusIntellectualis.ars
  q58_a4_moralis_requirit_prudentiam_intellectum :=
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    petrusViator.graceAndHabits.synderesis = true ∧
    (∀ (pMoral pPrud : Prop), (pMoral → pPrud) → pMoral → pPrud)
  q58_a5_aliae_intellectuales_sine_morali :=
    paulusViator.graceAndHabits.synderesis = true ∧
    paulusViator.graceAndHabits.acquiredJustice = false ∧
    SpeciesHabitusIntellectualis.intellectusPrincipiorum ≠ SpeciesHabitusIntellectualis.prudentia
  q58_a5_prudentia_requirit_moralem_rectum_appetitum :=
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    petrusViator.graceAndHabits.charity = true ∧
    (∀ (pMoral pPrud : Prop), (pMoral → pPrud) → (pPrud → pMoral) → (pMoral ↔ pPrud))

  -- Non-bijective Disputatio map and IP-0541..IP-0545 bridge premises
  disputatio := defaultDisputatio
  ip := defaultIP

/-- Proof that `witnessState` satisfies the full restrictive `RespondeoBody` across all 25
articles, the four non-bijective Disputatio graphs, and `IP-0541`..`IP-0545`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- RespondeoQ54
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, rfl, fun h => SpeciesHabitusIntellectualis.noConfusion h⟩
    · exact ⟨fun h => EntitasUniversi.noConfusion h, rfl⟩
    · exact ⟨by decide, by decide, by decide⟩
    · exact ⟨fun h => CausalitasModus.noConfusion h, by decide⟩
    · exact ⟨by decide, rfl, rfl⟩
    · exact fun h => QualitasMoralisHabitus.noConfusion h
    · exact ⟨rfl, rfl⟩
    · exact ⟨by decide, by decide⟩
  · -- RespondeoQ55
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, rfl, omega0Ontologia.accidens_aptitudo _ (Or.inl rfl)⟩
    · exact ⟨by decide, rfl⟩
    · exact fun h => RespectusHabitus.noConfusion h
    · exact ⟨by decide, fun h => GenusActus.noConfusion h⟩
    · exact fun h => RespectusHabitus.noConfusion h
    · exact ⟨rfl, rfl⟩
    · exact ⟨by decide, rfl⟩
    · exact ⟨by decide, by decide, rfl⟩
    · exact ⟨by decide, by decide, rfl, rfl⟩
  · -- RespondeoQ56
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨by decide, fun h => CausalitasModus.noConfusion h⟩
    · exact ⟨by decide, by decide⟩
    · exact ⟨by decide, by decide⟩
    · exact ⟨by decide, by decide⟩
    · exact ⟨by decide, by decide⟩
    · exact ⟨by decide, by decide⟩
    · exact ⟨by decide, by decide⟩
    · exact ⟨by decide, fun h => MediumVirtutis.noConfusion h⟩
    · exact ⟨by decide, by decide⟩
    · exact fun h => RespectusHabitus.noConfusion h
    · exact ⟨omega0_non_trivial_agents, rfl, rfl⟩
    · exact ⟨by decide, by decide, fun h => MediumVirtutis.noConfusion h⟩
  · -- RespondeoQ57
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨by decide, by decide⟩
    · exact ⟨rfl, rfl⟩
    · exact ⟨by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide⟩
    · exact fun h => OrdoOperationis.noConfusion h
    · exact ⟨by decide, by decide⟩
    · exact fun h => OrdoOperationis.noConfusion h
    · exact ⟨by decide, by decide⟩
    · exact ⟨rfl, rfl, conveniens_non_est_necessariumAbsolute⟩
    · exact ⟨by decide, rfl⟩
    · exact ⟨by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide⟩
  · -- RespondeoQ58
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact fun h => GenusVirtutis.noConfusion h
    · exact ⟨by decide, by decide⟩
    · exact fun h => OrdoImperiiRationis.noConfusion h
    · exact ⟨by decide, by decide⟩
    · exact ⟨by decide, by decide, rfl, rfl⟩
    · exact ⟨by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, rfl, rfl⟩
    · exact ⟨rfl, by decide, by decide, by decide⟩
    · exact ⟨rfl, rfl, fun _ _ h hm => h hm⟩
    · exact ⟨rfl, rfl, by decide⟩
    · exact ⟨rfl, rfl, fun _ _ hMP hPM => ⟨hMP, hPM⟩⟩
  · -- DisputatioSoundness
    exact ⟨rfl, rfl, rfl, rfl⟩
  · -- ImplicitPremisesHold
    exact defaultIP_all_hold

/-- End-to-end instantiation certifying consistency of the adjudicated habit-and-virtue corpus
with `ModernDetachedCosmology` via `witnessState`. -/
theorem witness_instantiates_physics_invariance :
    witnessState.q54_a1_multi_habitus_in_una_potentia ∧
    witnessState.q58_a5_prudentia_requirit_moralem_rectum_appetitum ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus.ip_phys_0541_elemental_bodily_disposition_analogy
      ModernDetachedCosmology detachedPhysIP :=
  respondeo_independent_of_phys_cosmology witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q54_Q58_DeHabitibusEtVirtutibusModel
