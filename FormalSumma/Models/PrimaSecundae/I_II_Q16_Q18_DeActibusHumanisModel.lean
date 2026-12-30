import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q16_Q18_DeActibusHumanis

/-!
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "UltimusFinis", "Electio", "Ratio", "Imperium", "Habitus", "Virtus", "Simpliciter", "SecundumQuid", "Ens", "Esse", "Substantia", "Accidens", "Motus", "Conveniens", "PerSe", "PerAccidens", "Natura", "Circumstantia"]
@english_summary "Concrete Ω₀-grounded witness model proving joint satisfiability and non-triviality of RespondeoBody for ST I-II, qq. 16-18 (De usu, De imperio, and De bonitate et malitia humanorum actuum in generali), separating rational agents (petrusViator, paulusViator) from brute/inanimate corporeal substance and modeling exact non-bijective Disputatio structures for q. 17, aa. 6 and 8."
-/

namespace FormalSumma.Models.I_II_Q16_Q18_DeActibusHumanisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q16_Q18_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q16_Q18_DeActibusHumanis

/-- Canonical Thomistic universe witness bound identically to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identity between `witnessUniverse` and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-! ### Concrete Semantic Helpers Grounded in `Ω₀` and `omega0Ontologia` -/

/-- Ordered stages linking choice, referring use, command, and executive use (`ST I-II, q. 16, a. 4` & `q. 17, a. 3`). -/
inductive ActusStage where
  | electio
  | ususReferens
  | imperium
  | ususExecutivus
  deriving DecidableEq, Repr

/-- Temporal/structural priority index distinguishing referring use before command from executive use after both choice and command. -/
def stageRank : ActusStage → Nat
  | .electio        => 0
  | .ususReferens   => 1
  | .imperium       => 2
  | .ususExecutivus => 3

/-- Predicate identifying rational agents belonging to `Ω₀` whose ontological grade in `omega0Ontologia` is rational composite substance. -/
def estAgensRationale (a : RationalAgentState) : Prop :=
  a ∈ witnessUniverse.agents ∧
  omega0Ontologia.gradus (.homo a) = GradusEntis.substantiaCompositaRationalis

/-- Proper *usus* *simpliciter* belongs strictly to rational composite substances. -/
def ususSimpliciter (e : EntitasUniversi) : Prop :=
  omega0Ontologia.gradus e = GradusEntis.substantiaCompositaRationalis

/-- Respect-indexed predicate separating strict *usus* of means from *fruitio* of the *ultimus finis* (`ST I-II, q. 16, a. 3`). -/
def subUsu (r : RespectusUsus) : Prop := r ≠ .secundumFinemUltimumPerSe

/-- *Fruitio* strictly regards the *ultimus finis* *per se*. -/
def subFruitione (r : RespectusUsus) : Prop := r = .secundumFinemUltimumPerSe

/-- Pair pairing an ordering power with a moral-whole identifier (`ST I-II, q. 17, a. 4`, adjudicated with BlindA + `IP-0162`). -/
structure ActusImperiiPair where
  potentia      : FacultasActus
  totumMoraleId : Nat
  deriving DecidableEq, Repr

/-- Ordering act of command situated in `ratio` within moral whole `1`. -/
def actusImperans : ActusImperiiPair := ⟨.ratio, 1⟩

/-- Commanded act situated in `potentiaMotivaExterna` within the same moral whole `1`. -/
def actusImperatus : ActusImperiiPair := ⟨.potentiaMotivaExterna, 1⟩

/-- Distinctness structure separating real faculty plurality (`¬ idemRe`) from conceptual/act distinction (`differensRatione`). -/
def distinctioImperii : DistinctioReEtRatione ActusImperiiPair where
  idemRe x y := x.potentia = y.potentia
  differensRatione x y := x ≠ y

/-- Non-regress chain for `ST I-II, q. 17, a. 5`: step `0` is the uncommanded first natural motion of the will; steps `≥ 1` are commanded. -/
def motusVoluntatisImperatus : Nat → Bool
  | 0     => false
  | _ + 1 => true

/-- Only non-evident assent is subject to voluntary command (`ST I-II, q. 17, a. 6`). -/
def assensusImperabilis (r : RespectusImperii) : Prop :=
  r = .secundumAssensumNonEvidentem

/-- Vegetative acts admit command only *secundum quid* via external dispositions (`ST I-II, q. 17, a. 8`). -/
def imperiumVegetabile (r : RespectusImperii) : Prop :=
  r = .secundumDispositionemExteriorem

/-- External bodily members obey *despotically* unless organically impeded (`ST I-II, q. 17, a. 9`). -/
def imperiumMembrorum (r : RespectusImperii) : Prop :=
  r ≠ .secundumImpedimentumOrgani

/-- Dionysian integral goodness across object, due circumstances, and end (`ST I-II, q. 18, a. 4`). -/
def bonumSimpliciter (bonObj bonCirc bonFin : Prop) : Prop :=
  bonObj ∧ bonCirc ∧ bonFin

/-- Primary moral quality determined by conformity, repugnance, or neutrality of the object to reason (`ST I-II, q. 18, aa. 2, 5, 8`). -/
def qualitasExObiecto : ConditioObiecti → QualitasMoralis
  | .conveniensRationi => .bonum
  | .repugnansRationi  => .malum
  | .neuterAdRationem  => .indifferens

/-- Illustrative moral species witnessing *per se* vs. *per accidens* subordination (`ST I-II, q. 18, a. 7`, adjudicated with BlindA + `IP-0165`). -/
inductive SpeciesMoralis where
  | eleemosynaPropterCaritatem
  | actusCaritatis
  | ambulare
  | vanagloria
  deriving DecidableEq, Repr

/-- Immediate containing genus-species link: almsgiving falls *per se* under charity, whereas walking and vainglory stand *per accidens*. -/
def speciesSuperior : SpeciesMoralis → Option SpeciesMoralis
  | .eleemosynaPropterCaritatem => some .actusCaritatis
  | _                           => none

/-- Individual action distinguishing deliberate `actusHumanus` from non-deliberate `actusHominis` (`ST I-II, q. 18, a. 9`). -/
structure ActusIndividuus where
  genus                   : GenusActus
  obiectum                : ConditioObiecti
  ordinatusAdFinemDebitum : Bool
  deriving DecidableEq, Repr

/-- Every individual deliberate `actusHumanus` is either good or evil (never indifferent), while an `actusHominis` may remain indifferent. -/
def qualitasIndividualis (a : ActusIndividuus) : QualitasMoralis :=
  match a.genus with
  | .actusHumanus =>
    if a.ordinatusAdFinemDebitum && a.obiectum != .repugnansRationi then .bonum
    else .malum
  | .actusHominis => qualitasExObiecto a.obiectum

/-- A circumstance introduces a new moral species iff it introduces a special new order to reason (`ST I-II, q. 18, a. 10`). -/
def mutatSpeciem (c : ConditioCircumstantiae) : Prop :=
  c = .mutatOrdinemRationisSpecialem

/-- Quantitative intensity weight showing a circumstance can augment degree without changing species (`ST I-II, q. 18, a. 11`). -/
def gradusAugmenti : ConditioCircumstantiae → Nat
  | .mutatOrdinemRationisSpecialem => 2
  | .augetQuantitatemTantum        => 1

/-- Predicate indicating a circumstance increases moral goodness or malice in degree. -/
def augetGradum (c : ConditioCircumstantiae) : Prop := 0 < gradusAugmenti c

/-! ### Canonical Witness State Grounded in `Ω₀` -/

/--
@non_trivial_witness
Concrete `I_II_Q16_Q18_DeActibusHumanisState` instantiated over `Ω₀` (`petrusViator`, `paulusViator`,
`omega0Ontologia`, `stepActus`), `defaultIP`, and exact non-bijective Disputatio relations for
`I-II.q17.a6` and `I-II.q17.a8`.
-/
def witnessState : I_II_Q16_Q18_DeActibusHumanisState where
  ip := defaultIP
  -- ST I-II, q. 16 (De usu)
  q16_a1_usus_est_actus_voluntatis :=
    FacultasActus.voluntas ≠ FacultasActus.ratio ∧ estAgensRationale petrusViator
  q16_a1_usus_applicat_ad_operationem :=
    RespectusUsus.secundumPropriamRationem ≠ RespectusUsus.secundumInstinctumNaturalem ∧
    estAgensRationale paulusViator
  q16_a1_usus_praesupponit_rationem :=
    RespectusUsus.secundumOrdinationemRationis ≠ RespectusUsus.secundumInstinctumNaturalem
  q16_a1_usus_movet_potentias_executivas :=
    FacultasActus.voluntas ≠ FacultasActus.potentiaMotivaExterna
  q16_a2_bruta_non_cognoscunt_proportionem :=
    omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCorporeaBruta
  q16_a2_bruta_non_utuntur_simpliciter :=
    ¬ ususSimpliciter .panisSubstantia
  q16_a2_bruta_usus_secundum_instinctum :=
    RespectusUsus.secundumInstinctumNaturalem ≠ RespectusUsus.secundumPropriamRationem
  q16_a2_rationalia_utuntur_simpliciter :=
    ususSimpliciter (.homo petrusViator) ∧ ususSimpliciter (.homo paulusViator)
  q16_a3_ultimus_finis_non_sub_usu_simpliciter :=
    ¬ subUsu .secundumFinemUltimumPerSe
  q16_a3_ultimus_finis_sub_fruitione :=
    subFruitione .secundumFinemUltimumPerSe
  q16_a3_ad_finem_sub_usu_simpliciter :=
    subUsu .secundumPropriamRationem
  q16_a3_finis_intermedius_secundum_quid :=
    subUsu .secundumFinemIntermedium
  q16_a4_electio_proportio_interna :=
    HabitudoVoluntatis.proportioInternaAdRem ≠ HabitudoVoluntatis.realisAssecutioVelExsecutio
  q16_a4_usus_exec_assecutio_realis :=
    HabitudoVoluntatis.realisAssecutioVelExsecutio ≠ HabitudoVoluntatis.proportioInternaAdRem
  q16_a4_electio_praecedit_usum_exec :=
    stageRank .electio < stageRank .ususExecutivus
  q16_a4_usus_exec_non_praecedit_electionem :=
    ¬ (stageRank .ususExecutivus < stageRank .electio)
  -- ST I-II, q. 17 (De imperio)
  q17_a1_imperium_essentialiter_rationis :=
    RespectusImperii.secundumOrdinationemRationis ≠
      RespectusImperii.secundumVirtutemMoventemVoluntatis ∧
    actusImperans.potentia = FacultasActus.ratio
  q17_a1_imperium_ordinat_cum_intimatione :=
    RespectusImperii.secundumOrdinationemRationis ≠
      RespectusImperii.secundumActumNaturalemSineApprehensione
  q17_a1_imperium_praesupponit_voluntatem :=
    FacultasActus.voluntas ≠ FacultasActus.ratio
  q17_a1_imperium_vis_motiva_secundum_quid :=
    RespectusImperii.secundumVirtutemMoventemVoluntatis ≠
      RespectusImperii.secundumImpedimentumOrgani
  q17_a2_bruta_non_habent_rationem_nec_imp :=
    omega0Ontologia.gradus .panisSubstantia ≠ GradusEntis.substantiaCompositaRationalis
  q17_a2_bruta_agunt_impetu_naturali :=
    ModusAppetitus.appetitusNaturalis ≠ ModusAppetitus.appetitusRationalis
  q17_a2_imperare_exigit_rationem_et_volunt :=
    FacultasActus.ratio ≠ FacultasActus.animaVegetabilis ∧
    FacultasActus.voluntas ≠ FacultasActus.animaVegetabilis
  q17_a3_usus_referens_praecedit_imperium :=
    stageRank .ususReferens < stageRank .imperium
  q17_a3_imperium_praecedit_usum_exec :=
    stageRank .imperium < stageRank .ususExecutivus
  q17_a3_imperium_non_praecedit_usus_ref :=
    ¬ (stageRank .imperium < stageRank .ususReferens)
  q17_a4_unum_in_genere_moris_totum :=
    actusImperans.totumMoraleId = actusImperatus.totumMoraleId
  q17_a4_materia_forma_unitas :=
    RespectusUnitatisImperii.secundumFormamEtMateriamActusHumani ≠
      RespectusUnitatisImperii.secundumDiversasPotentias
  q17_a4_non_idem_re_diversae_potentiae :=
    ¬ distinctioImperii.idemRe actusImperans actusImperatus
  q17_a4_differens_ratione :=
    distinctioImperii.differensRatione actusImperans actusImperatus
  q17_a5_voluntas_imperatur_in_potestate :=
    ∀ n : Nat, 1 ≤ n → motusVoluntatisImperatus n = true
  q17_a5_primus_motus_non_imperatur :=
    motusVoluntatisImperatus 0 = false
  q17_a5_existit_primus_motus_uncommanded :=
    ∃ n : Nat, motusVoluntatisImperatus n = false
  q17_a6_ratio_reflectitur_exercitium_imp :=
    actusImperans.potentia = FacultasActus.ratio ∧
    stageRank .ususReferens < stageRank .imperium
  q17_a6_assensus_evidens_non_imperatur :=
    ¬ assensusImperabilis .secundumAssensumEvidentem
  q17_a6_assensus_non_evidens_imperatur :=
    assensusImperabilis .secundumAssensumNonEvidentem
  q17_a6_disputatio_sc_et_directResp :=
    mappaDisputatioQ17A6 .res1 = (.obj1, .refutatioPraemissae) ∧
    mappaDisputatioQ17A6 .res2 = (.obj2, .refutatioPraemissae) ∧
    directRespQ17A6 .obj3 = true
  q17_a7_appetitus_sensitivus_animalis :=
    ModusAppetitus.appetitusAnimalis ≠ ModusAppetitus.appetitusRationalis ∧
    ModusAppetitus.appetitusAnimalis ≠ ModusAppetitus.appetitusNaturalis
  q17_a7_principatus_politicus_et_regalis :=
    ModusPrincipatus.politicusEtRegalis = ModusPrincipatus.politicusEtRegalis ∧
    FacultasActus.ratio ≠ FacultasActus.appetitusSensitivus
  q17_a7_principatus_non_despoticus :=
    ModusPrincipatus.politicusEtRegalis ≠ ModusPrincipatus.despoticus
  q17_a7_resistentia_motus_praevenientis :=
    RespectusImperii.secundumImpedimentumOrgani ≠
      RespectusImperii.secundumOrdinationemRationis ∧
    petrusViator ≠ paulusViator
  q17_a8_vegetabile_appetitus_naturalis :=
    ModusAppetitus.appetitusNaturalis ≠ ModusAppetitus.appetitusAnimalis
  q17_a8_vegetabile_non_imperatur_simpliciter :=
    ¬ imperiumVegetabile .secundumActumNaturalemSineApprehensione
  q17_a8_vegetabile_dispositio_secundum_quid :=
    imperiumVegetabile .secundumDispositionemExteriorem
  q17_a8_disputatio_multi_to_multi :=
    (∃ (r : ResponsioQ17A8) (o1 o2 : ObiectioQ17A8),
      o1 ≠ o2 ∧ (mappaDisputatioQ17A8 r o1).isSome ∧ (mappaDisputatioQ17A8 r o2).isSome) ∧
    (∃ (o : ObiectioQ17A8) (r1 r2 : ResponsioQ17A8),
      r1 ≠ r2 ∧ (mappaDisputatioQ17A8 r1 o).isSome ∧ (mappaDisputatioQ17A8 r2 o).isSome)
  q17_a9_membra_organa_potentiae_motivae :=
    FacultasActus.potentiaMotivaExterna ≠ FacultasActus.animaVegetabilis
  q17_a9_membra_voluntaria_despotice_imp :=
    imperiumMembrorum .secundumExercitiumActus ∧
    ModusPrincipatus.despoticus ≠ ModusPrincipatus.politicusEtRegalis
  q17_a9_membra_impedita_vel_involunt_exempta :=
    ¬ imperiumMembrorum .secundumImpedimentumOrgani
  -- ST I-II, q. 18 (De bonitate et malitia humanorum actuum in generali)
  q18_a1_bonitas_secundum_esse_actuale :=
    omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.substantiaCompositaRationalis ∧
    omega0Ontologia.gradus (.homo paulusViator) = GradusEntis.substantiaCompositaRationalis
  q18_a1_plenitudo_bonum_defectus_malum :=
    ∀ (bonObj bonCirc bonFin : Prop),
      (¬ bonObj ∨ ¬ bonCirc ∨ ¬ bonFin) → ¬ bonumSimpliciter bonObj bonCirc bonFin
  q18_a1_existit_actus_humanus_malus :=
    ∃ a ∈ witnessUniverse.agents,
      (stepActus a false true).graceAndHabits.sanctifyingGrace = false
  q18_a2_bonitas_malitia_ex_obiecto_ratione :=
    qualitasExObiecto .conveniensRationi = .bonum ∧
    qualitasExObiecto .repugnansRationi = .malum
  q18_a3_circumstantia_analoga_accidenti :=
    RespectusBonitatis.secundumCircumstantiam ≠ RespectusBonitatis.secundumObiectum
  q18_a3_defectus_circumstantiae_inducit_malum :=
    ∀ (bonObj bonCirc bonFin : Prop),
      ¬ bonCirc → ¬ bonumSimpliciter bonObj bonCirc bonFin
  q18_a4_bonitas_malitia_ex_fine :=
    RespectusBonitatis.secundumFinem ≠ RespectusBonitatis.secundumEsseActuale
  q18_a4_bonum_ex_integra_causa_iff :=
    ∀ (bonObj bonCirc bonFin : Prop),
      bonumSimpliciter bonObj bonCirc bonFin ↔ (bonObj ∧ bonCirc ∧ bonFin)
  q18_a5_species_ex_obiecto_ratione :=
    qualitasExObiecto .conveniensRationi ≠ qualitasExObiecto .repugnansRationi
  q18_a5_existunt_bona_et_mala_in_specie :=
    ∃ (o1 o2 : ConditioObiecti),
      qualitasExObiecto o1 = .bonum ∧ qualitasExObiecto o2 = .malum
  q18_a6_species_ex_fine_formalis_interior :=
    RespectusBonitatis.secundumFinem ≠ RespectusBonitatis.secundumObiectum
  q18_a6_species_ex_obiecto_materialis_ext :=
    RespectusBonitatis.secundumObiectum ≠ RespectusBonitatis.secundumCircumstantiam
  q18_a7_per_se_obiectum_sub_fine :=
    speciesSuperior .eleemosynaPropterCaritatem = some .actusCaritatis
  q18_a7_per_accidens_neutra_sub_altera :=
    speciesSuperior .ambulare ≠ some .vanagloria ∧
    speciesSuperior .vanagloria ≠ some .ambulare
  q18_a8_existit_indifferens_in_specie :=
    ∃ o : ConditioObiecti, qualitasExObiecto o = .indifferens
  q18_a9_nullus_actus_humanus_indifferens :=
    ∀ a : ActusIndividuus, a.genus = .actusHumanus → qualitasIndividualis a ≠ .indifferens
  q18_a9_actus_hominis_potest_esse_indifferens :=
    ∃ a : ActusIndividuus, a.genus = .actusHominis ∧ qualitasIndividualis a = .indifferens
  q18_a10_circumstantia_speciem_iff_ratio :=
    ∀ c : ConditioCircumstantiae, mutatSpeciem c ↔ c = .mutatOrdinemRationisSpecialem
  q18_a10_existit_circumstantia_specificans :=
    ∃ c : ConditioCircumstantiae, mutatSpeciem c
  q18_a11_existit_augmentum_sine_nova_specie :=
    ∃ c : ConditioCircumstantiae, augetGradum c ∧ ¬ mutatSpeciem c
  q18_a11_non_omne_augmentum_mutat_speciem :=
    ¬ (∀ c : ConditioCircumstantiae, augetGradum c → mutatSpeciem c)

/-! ### Joint Satisfiability & Non-Triviality Theorems -/

/-- Main witness proof establishing joint consistency of all 24 adjudicated articles, both non-bijective Disputatio maps, and `IP-0161`..`IP-0165`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- RespondeoQ16
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨fun h => FacultasActus.noConfusion h, ⟨by simp [witnessUniverse, Ω₀], rfl⟩⟩
    · exact ⟨fun h => RespectusUsus.noConfusion h, ⟨by simp [witnessUniverse, Ω₀], rfl⟩⟩
    · exact fun h => RespectusUsus.noConfusion h
    · exact fun h => FacultasActus.noConfusion h
    · exact rfl
    · exact fun h => GradusEntis.noConfusion h
    · exact fun h => RespectusUsus.noConfusion h
    · exact ⟨rfl, rfl⟩
    · exact fun h => h rfl
    · exact rfl
    · exact fun h => RespectusUsus.noConfusion h
    · exact fun h => RespectusUsus.noConfusion h
    · exact fun h => HabitudoVoluntatis.noConfusion h
    · exact fun h => HabitudoVoluntatis.noConfusion h
    · exact Nat.zero_lt_succ 2
    · exact Nat.not_lt_zero 3
  · -- RespondeoQ17
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨fun h => RespectusImperii.noConfusion h, rfl⟩
    · exact fun h => RespectusImperii.noConfusion h
    · exact fun h => FacultasActus.noConfusion h
    · exact fun h => RespectusImperii.noConfusion h
    · exact fun h => GradusEntis.noConfusion h
    · exact fun h => ModusAppetitus.noConfusion h
    · exact ⟨fun h => FacultasActus.noConfusion h, fun h => FacultasActus.noConfusion h⟩
    · exact Nat.lt_succ_self 1
    · exact Nat.lt_succ_self 2
    · exact Nat.lt_asymm (Nat.lt_succ_self 1)
    · exact rfl
    · exact fun h => RespectusUnitatisImperii.noConfusion h
    · exact fun h => FacultasActus.noConfusion h
    · exact fun h => FacultasActus.noConfusion (congrArg ActusImperiiPair.potentia h)
    · intro n hn
      cases n with
      | zero => exact absurd hn (Nat.not_succ_le_zero 0)
      | succ k => rfl
    · exact rfl
    · exact ⟨0, rfl⟩
    · exact ⟨rfl, Nat.lt_succ_self 1⟩
    · exact fun h => RespectusImperii.noConfusion h
    · exact rfl
    · exact ⟨fun h => ModusAppetitus.noConfusion h, fun h => ModusAppetitus.noConfusion h⟩
    · exact ⟨rfl, fun h => FacultasActus.noConfusion h⟩
    · exact fun h => ModusPrincipatus.noConfusion h
    · exact ⟨fun h => RespectusImperii.noConfusion h, omega0_non_trivial_agents⟩
    · exact fun h => ModusAppetitus.noConfusion h
    · exact fun h => RespectusImperii.noConfusion h
    · exact rfl
    · exact fun h => FacultasActus.noConfusion h
    · exact ⟨fun h => RespectusImperii.noConfusion h, fun h => ModusPrincipatus.noConfusion h⟩
    · exact fun h => h rfl
  · -- RespondeoQ18
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, rfl⟩
    · intro bonObj bonCirc bonFin hDef hInt
      rcases hDef with hO | hC | hF
      · exact hO hInt.1
      · exact hC hInt.2.1
      · exact hF hInt.2.2
    · exact ⟨paulusViator, by simp [witnessUniverse, Ω₀], rfl⟩
    · exact ⟨rfl, rfl⟩
    · exact fun h => RespectusBonitatis.noConfusion h
    · intro bonObj bonCirc bonFin hNC hInt
      exact hNC hInt.2.1
    · exact fun h => RespectusBonitatis.noConfusion h
    · intro bonObj bonCirc bonFin
      exact Iff.rfl
    · exact fun h => QualitasMoralis.noConfusion h
    · exact ⟨.conveniensRationi, .repugnansRationi, rfl, rfl⟩
    · exact fun h => RespectusBonitatis.noConfusion h
    · exact fun h => RespectusBonitatis.noConfusion h
    · exact rfl
    · constructor
      · intro h
        cases h
      · intro h
        cases h
    · exact ⟨.neuterAdRationem, rfl⟩
    · intro a hGen
      cases a with
      | mk g o ord =>
        simp only at hGen
        subst hGen
        cases o <;> cases ord <;> intro h <;> cases h
    · exact ⟨⟨.actusHominis, .neuterAdRationem, false⟩, rfl, rfl⟩
    · intro c
      exact Iff.rfl
    · exact ⟨.mutatOrdinemRationisSpecialem, rfl⟩
    · exact ⟨.augetQuantitatemTantum, Nat.zero_lt_succ 0, fun h => ConditioCircumstantiae.noConfusion h⟩
    · intro hAll
      exact absurd (hAll .augetQuantitatemTantum (Nat.zero_lt_succ 0))
        (fun h => ConditioCircumstantiae.noConfusion h)
  · -- RespondeoDisputatio
    refine ⟨⟨rfl, rfl, rfl⟩, ?_, rfl, ?_, rfl, rfl, rfl, rfl, rfl⟩
    · intro r
      cases r <;> intro h <;> cases h
    · exact ⟨⟨.res2, .obj1, .obj2, fun h => ObiectioQ17A8.noConfusion h, rfl, rfl⟩,
             ⟨.obj1, .res1, .res2, fun h => ResponsioQ17A8.noConfusion h, rfl, rfl⟩⟩
  · -- RespondeoIP
    exact defaultIP_all_hold

/--
@non_trivial_witness
Cardinality witness confirming `|D| > 1` in `witnessUniverse = Ω₀`: `petrusViator` and
`paulusViator` are distinct rational agents, and `omega0Ontologia` separates rational composite
substance from brute corporeal substance.
-/
theorem witness_non_trivial_distinct_agents :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.panisSubstantia := by
  refine ⟨omega0_non_trivial_agents, Nat.lt_succ_self 1, ?_⟩
  intro h
  cases h

end FormalSumma.Models.I_II_Q16_Q18_DeActibusHumanisModel
