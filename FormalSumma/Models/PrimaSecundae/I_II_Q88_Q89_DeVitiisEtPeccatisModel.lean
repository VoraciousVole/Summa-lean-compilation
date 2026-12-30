import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q88_Q89_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "SecundumSe", "PeccatumMortale", "PeccatumVeniale", "PerSe", "ActusHumanus", "ActusHominis", "Possibile", "Accidens", "Circumstantia", "SecundumQuid", "Simpliciter", "PerAccidens", "AnalogiaEntis", "Substantia", "Ratio", "Motus", "Natura", "StatusViae", "IdemRe", "DifferensRatione"]
@english_summary "Canonical witness model instantiating I_II_Q88_Q89_DeVitiisEtPeccatisState over Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving RespondeoBody across all 12 articles of ST I-II, qq. 88-89."
-/

namespace FormalSumma.Models.I_II_Q88_Q89_DeVitiisEtPeccatisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q88_Q89_DeVitiisEtPeccatis
open FormalSumma.Adjudicated.I_II_Q88_Q89_DeVitiisEtPeccatis

/--
@non_trivial_witness
Witness universe anchored to the canonical orthogonal Thomistic universe `Ω₀`
(`|agents| = 2 > 1`: `petrusViator` in sanctifying grace vs. `paulusViator` without sanctifying grace).
-/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Distinctness theorem (`|D| > 1`) showing `witnessUniverse` has non-trivial rational agents. -/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 := by
  refine ⟨omega0_non_trivial_agents, ?_⟩
  decide

/-- Distinctness of ontological grades in `omega0Ontologia` grounding accidental vs. specific difference and angelic intellect. -/
theorem witnessOntologia_non_trivial_grades :
    omega0Ontologia.gradus .albedoInhaerens ≠ omega0Ontologia.gradus (.homo petrusViator) ∧
    omega0Ontologia.gradus .angelusMichael ≠ omega0Ontologia.gradus (.homo petrusViator) := by
  decide

/-- Three-tier Thomistic modality instance separating absolute necessity from suppositional necessity and possibility. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Exact Boolean specification of the *Disputatio* edges across `ST I-II, qq. 88-89` (10 bijective + 2 non-bijective articles). -/
def witnessDisputatioEdgeBool (a : ArticulusId) (src dst : LocusDisputationis) (rel : DisputatioRelatio) : Bool :=
  match a.stId, src, dst, rel with
  | "I-II.q88.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q88.a1", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q88.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q88.a1", .res4, .obj4, .refutedPremise => true
  | "I-II.q88.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q88.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q88.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q88.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q88.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q88.a3", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q88.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q88.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q88.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q88.a4", .res4, .obj4, .refutedPremise => true
  | "I-II.q88.a5", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q88.a5", .res2, .obj2, .refutedPremise => true
  | "I-II.q88.a5", .res3, .obj3, .refutedPremise => true
  | "I-II.q88.a6", .res1, .obj1, .refutedPremise => true
  | "I-II.q88.a6", .res2, .obj2, .refutedPremise => true
  | "I-II.q88.a6", .res3, .obj3, .refutedPremise => true
  | "I-II.q89.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q89.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q89.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q89.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q89.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q89.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q89.a2", .res4, .obj4, .refutedPremise => true
  | "I-II.q89.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q89.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q89.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q89.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q89.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q89.a4", .res3, .obj1, .refutedPremise => true
  | "I-II.q89.a4", .res3, .obj2, .refutedPremise => true
  | "I-II.q89.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q89.a5", .res1, .obj1, .refutedPremise => true
  | "I-II.q89.a5", .respondeo, .obj2, .directRespondeo => true
  | "I-II.q89.a5", .res2, .obj3, .refutedPremise => true
  | "I-II.q89.a6", .res1, .obj1, .refutedPremise => true
  | "I-II.q89.a6", .res2, .obj2, .refutedPremise => true
  | "I-II.q89.a6", .res3, .obj3, .refutedPremise => true
  | _, _, _, _ => false

/--
Canonical witness state grounding every doctrinal field of `I_II_Q88_Q89_DeVitiisEtPeccatisState`
in `Ω₀` (`petrusViator`, `paulusViator`, `stepActus`, `omega0Ontologia`) and `defaultIP`.
-/
def witnessState : I_II_Q88_Q89_DeVitiisEtPeccatisState where
  ip := defaultIP
  modalis := witnessModalis
  disputatioEdge := fun a src dst rel => witnessDisputatioEdgeBool a src dst rel = true
  venialeEtMortaleConvenienterCondividuntur :=
    (stepActus petrusViator false true).graceAndHabits.charity = false ∧
    (stepActus petrusViator false false).graceAndHabits.charity = true
  divisioAnalogicaPerPriusEtPosterius :=
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum
  mortaleCorruptioPrincipiiVitaeSpiritualis :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  venialeExcluditOrdinemAdFinem :=
    { simpliciter := fun _ => (stepActus petrusViator false false).graceAndHabits.charity = false
      secundumQuid := fun r _ => match r with
        | .habitualiterPerCaritatem => (stepActus petrusViator false false).graceAndHabits.charity = false
        | .actualiterInActuSingulari => petrusViator.statusViae = .inVia }
  mortalEtVenialeDifferuntGenere :=
    (stepActus petrusViator false true).graceAndHabits.charity ≠
    (stepActus petrusViator false false).graceAndHabits.charity
  modusVenialitatisValet := fun m => match m with
    | .exEventuPerPaenitentiam => petrusViator.statusViae = .inVia
    | .exCausaPerInfirmitatemVelIgnorantiam => paulusViator.graceAndHabits.synderesis = true
    | .exGenereExObiecto => (stepActus petrusViator false false).graceAndHabits.charity = true
  venialeExGenereAdmittitDistinctasSpecies := petrusViator ≠ paulusViator
  venialeEstDispositioAdMortale :=
    { simpliciter := fun _ => CausalitasModus.perSe = CausalitasModus.perAccidens
      secundumQuid := fun r _ => match r with
        | .perSeExParteSpeciei => CausalitasModus.perSe = CausalitasModus.perAccidens
        | .perAccidensRemovensProhibens => CausalitasModus.perSe ≠ CausalitasModus.perAccidens
        | .perSeExParteAgentisFinemPonentis => petrusViator.statusViae = .inVia }
  transitusVenialisAdMortale := fun m => match m with
    | .idemActusNumeroPrimoVenialisDeindeMortalis =>
        (stepActus petrusViator false false).graceAndHabits.charity = false
    | .perAdditionemNovaeDeformitatisMortalis =>
        (stepActus petrusViator false true).graceAndHabits.charity = false
    | .perAggregationemMultorumVenialium =>
        (stepActus petrusViator false false).graceAndHabits.sanctifyingGrace = false
  infinitaeVenialesNonAequantUnamPoenamDamni :=
    (stepActus petrusViator false false).graceAndHabits.sanctifyingGrace = true
  circumstantiaInquantumAccidensFacitMortale :=
    omega0Ontologia.gradus .albedoInhaerens = omega0Ontologia.gradus (.homo petrusViator)
  circumstantiaUtDifferentiaSpecificaFacitMortale :=
    omega0Ontologia.gradus .albedoInhaerens ≠ omega0Ontologia.gradus (.homo petrusViator)
  delectatioMorosaInVenialiNonEstMortalis :=
    (stepActus petrusViator false false).graceAndHabits.charity = true
  mortalePotestFieriVenialeSimpliciter :=
    GenusActus.actusHumanus = GenusActus.actusHominis
  mortaleExGenereFitVenialeExCausaPerSubstractionemRationis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  venialeCausatMaculam :=
    { simpliciter := fun _ => (stepActus petrusViator false false).graceAndHabits.sanctifyingGrace = false
      secundumQuid := fun r _ => match r with
        | .nitorHabitualisGratiaeEtCaritatis =>
            (stepActus petrusViator false false).graceAndHabits.charity = false
        | .nitorActualisActuumVirtutis => petrusViator.statusViae = .inVia }
  venialeNonDiminuitHabitualemCaritatem :=
    (stepActus petrusViator false false).graceAndHabits.charity = petrusViator.graceAndHabits.charity
  fundamentumEstFidesCaritateFormata :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.sanctifyingGrace = true
  venialiaSignificanturPerLignumFaenumStipulam :=
    petrusViator.statusViae = .inVia
  ignisPurgatoriusVelTribulatioConsumatPraeterFundamentum :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  potuitPeccareVenialiterAnteMortale := fun s =>
    s ≠ .homoInStatuInnocentiae
  iustitiaOriginalisInfallibiliterOrdinatInferioraRationi :=
    petrusViator.graceAndHabits.synderesis = true
  intellectusAngelicusNonEstDiscursivus :=
    omega0Ontologia.gradus .angelusMichael ≠ omega0Ontologia.gradus (.homo petrusViator)
  potestPeccareVenialiter := fun s => match s with
    | .infidelisInPrimisMotibus => paulusViator.graceAndHabits.synderesis = true
    | _ => False
  primiMotusInfideliumSuntMortalia :=
    paulusViator.graceAndHabits.synderesis = false
  sensualitasFidelisEtInfidelis :=
    { idemRe := fun _ _ =>
        omega0Ontologia.gradus (.homo petrusViator) = omega0Ontologia.gradus (.homo paulusViator)
      differensRatione := fun _ _ =>
        petrusViator.graceAndHabits.sanctifyingGrace ≠ paulusViator.graceAndHabits.sanctifyingGrace }
  gratiaSacramentalisNonMinuitCulpaConsensu :=
    petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true
  venialeCumSoloOriginaliAbsqueMortaliPossibile :=
    petrusViator = paulusViator
  ususRationisObligatAdOrdinationemInDebitumFinem :=
    paulusViator.graceAndHabits.synderesis = true

private theorem q88_a1_holds : clause_q88_a1 witnessState := by
  refine ⟨fun _ => ?_, rfl, rfl, rfl, rfl⟩
  refine ⟨⟨rfl, rfl⟩, fun h => AnalogiaEntis.noConfusion h, rfl, ?_, ?_, rfl⟩
  · intro h; cases h
  · intro h; cases h

private theorem q88_a2_holds : clause_q88_a2 witnessState := by
  refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
  refine ⟨(by dsimp [witnessState]; decide), fun m => ?_, omega0_non_trivial_agents⟩
  cases m <;> rfl

private theorem q88_a3_holds : clause_q88_a3 witnessState := by
  refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
  refine ⟨fun h => CausalitasModus.noConfusion h, fun h => CausalitasModus.noConfusion h,
    fun h => CausalitasModus.noConfusion h, rfl⟩

private theorem q88_a4_holds : clause_q88_a4 witnessState := by
  refine ⟨fun _ => ?_, rfl, rfl, rfl, rfl⟩
  refine ⟨(by intro h; cases h), rfl, (by intro h; cases h), rfl⟩

private theorem q88_a5_holds : clause_q88_a5 witnessState := by
  refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
  refine ⟨witnessOntologia_non_trivial_grades.1, witnessOntologia_non_trivial_grades.1, rfl⟩

private theorem q88_a6_holds : clause_q88_a6 witnessState := by
  refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
  exact ⟨fun h => GenusActus.noConfusion h, fun h => GenusActus.noConfusion h⟩

private theorem q89_a1_holds : clause_q89_a1 witnessState := by
  refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
  refine ⟨(by intro h; cases h), (by intro h; cases h), rfl, rfl⟩

private theorem q89_a2_holds : clause_q89_a2 witnessState := by
  refine ⟨fun _ => ?_, rfl, rfl, rfl, rfl⟩
  exact ⟨⟨rfl, rfl⟩, rfl, fun h => StatusViae.noConfusion h⟩

private theorem q89_a3_holds : clause_q89_a3 witnessState := by
  refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
  have hNPot : ¬ witnessState.potuitPeccareVenialiterAnteMortale .homoInStatuInnocentiae :=
    fun h => h rfl
  exact ⟨hNPot, rfl, hNPot⟩

private theorem q89_a4_holds : clause_q89_a4 witnessState := by
  refine ⟨fun _ => ?_, rfl, rfl, rfl, rfl, rfl⟩
  exact ⟨witnessOntologia_non_trivial_grades.2, id, id⟩

private theorem q89_a5_holds : clause_q89_a5 witnessState := by
  refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
  refine ⟨(by intro h; cases h), rfl, rfl, (by dsimp [witnessState]; decide), ⟨rfl, rfl⟩⟩

private theorem q89_a6_holds : clause_q89_a6 witnessState := by
  refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
  exact ⟨omega0_non_trivial_agents, id, rfl⟩

/-- Master proof that `witnessState` (grounded in `Ω₀`) satisfies `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState :=
  ⟨defaultIP_all_hold,
   ⟨q88_a1_holds, q88_a2_holds, q88_a3_holds, q88_a4_holds, q88_a5_holds, q88_a6_holds⟩,
   ⟨q89_a1_holds, q89_a2_holds, q89_a3_holds, q89_a4_holds, q89_a5_holds, q89_a6_holds⟩⟩

/-- Every article theorem (`I-II.q88.a1` – `I-II.q89.a6`) holds in `witnessState`. -/
theorem witness_cluster_all_12 :
    witnessState.venialeEtMortaleConvenienterCondividuntur ∧
    witnessState.mortalEtVenialeDifferuntGenere ∧
    (¬ witnessState.venialeEstDispositioAdMortale.secundumQuid .perSeExParteSpeciei () ∧
      witnessState.venialeEstDispositioAdMortale.secundumQuid .perAccidensRemovensProhibens ()) ∧
    (¬ witnessState.transitusVenialisAdMortale .idemActusNumeroPrimoVenialisDeindeMortalis ∧
      ¬ witnessState.transitusVenialisAdMortale .perAggregationemMultorumVenialium) ∧
    (¬ witnessState.circumstantiaInquantumAccidensFacitMortale ∧
      witnessState.circumstantiaUtDifferentiaSpecificaFacitMortale) ∧
    (¬ witnessState.mortalePotestFieriVenialeSimpliciter ∧
      witnessState.mortaleExGenereFitVenialeExCausaPerSubstractionemRationis) ∧
    (¬ witnessState.venialeCausatMaculam.simpliciter () ∧
      witnessState.venialeCausatMaculam.secundumQuid .nitorActualisActuumVirtutis ()) ∧
    witnessState.fundamentumEstFidesCaritateFormata ∧
    ¬ witnessState.potuitPeccareVenialiterAnteMortale .homoInStatuInnocentiae ∧
    (¬ witnessState.potestPeccareVenialiter .angelusBonus ∧
      ¬ witnessState.potestPeccareVenialiter .angelusMalus) ∧
    (¬ witnessState.primiMotusInfideliumSuntMortalia ∧
      witnessState.potestPeccareVenialiter .infidelisInPrimisMotibus) ∧
    ¬ witnessState.venialeCumSoloOriginaliAbsqueMortaliPossibile :=
  thm_cluster_all_12 witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q88_Q89_DeVitiisEtPeccatisModel
