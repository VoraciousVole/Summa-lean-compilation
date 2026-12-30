import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q74_Q77_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q74.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Esse", "Habitus", "Ratio", "PeccatumMortale", "SecundumSe", "Consensus", "PeccatumVeniale", "Lex", "Accidens", "PerSe", "PerAccidens", "ActusHumanus", "Electio", "Voluntarium", "Circumstantia", "Essentia", "Intentio", "Virtus", "Simpliciter", "Habitualiter", "Natura", "SecundumQuid"]
@english_summary "Canonical Model Prover for ST I-II, qq. 74-77 (I_II_Q74_Q77_DeVitiisEtPeccatis), instantiating I_II_Q74_Q77_DeVitiisEtPeccatisState in the orthogonal Thomistic universe Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving RespondeoBody witnessState across all 26 articles with explicit non-triviality witnesses."
-/

namespace FormalSumma.Models.I_II_Q74_Q77_DeVitiisEtPeccatisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q74_Q77_DeVitiisEtPeccatis
open FormalSumma.Adjudicated.I_II_Q74_Q77_DeVitiisEtPeccatis

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) has strictly more than one distinct rational agent (`|D| > 1`),
witnessed by `petrusViator ≠ paulusViator` and `witnessUniverse.agents.length > 1`, plus distinct
ontological grades in `omega0Ontologia`.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus (.homo petrusViator) ≠ omega0Ontologia.gradus .deusActusPurus := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · dsimp only [witnessUniverse]
    decide
  · dsimp only [omega0Ontologia, gradusOf]
    decide

/-- Decidable edge table encoding every bijective and non-bijective *Disputatio* edge in `ST I-II, qq. 74-77`. -/
def witnessDisputatioEdgeBool (art : ArticulusId) (src dst : LocusDisputationis)
    (rel : DisputatioRelatio) : Bool :=
  match art.stId, src, dst, rel with
  | "I-II.q74.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q74.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q74.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q74.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q74.a2", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q74.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q74.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q74.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q74.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q74.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q74.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q74.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q74.a5", .res1, .obj1, .refutedPremise => true
  | "I-II.q74.a5", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q74.a5", .res3, .obj3, .refutedPremise => true
  | "I-II.q74.a6", .res1, .obj1, .refutedPremise => true
  | "I-II.q74.a6", .res2, .obj2, .refutedPremise => true
  | "I-II.q74.a6", .res3, .obj3, .refutedPremise => true
  | "I-II.q74.a7", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q74.a7", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q74.a7", .res3, .obj3, .refutedPremise => true
  | "I-II.q74.a7", .res4, .obj4, .refutedPremise => true
  | "I-II.q74.a8", .res1, .obj1, .refutedPremise => true
  | "I-II.q74.a8", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q74.a8", .res3, .obj3, .refutedPremise => true
  | "I-II.q74.a8", .res4, .obj4, .refutedPremise => true
  | "I-II.q74.a8", .res5, .obj5, .refutedPremise => true
  | "I-II.q74.a8", .res6, .obj6, .refutedPremise => true
  | "I-II.q74.a9", .respondeo, .obj1, .directRespondeo => true
  | "I-II.q74.a9", .res1, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q74.a9", .res2, .obj3, .refutedPremise => true
  | "I-II.q74.a10", .res1, .obj1, .refutedPremise => true
  | "I-II.q74.a10", .res2, .obj2, .refutedPremise => true
  | "I-II.q74.a10", .res3, .obj3, .refutedPremise => true
  | "I-II.q75.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q75.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q75.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q75.a2", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q75.a2", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q75.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q75.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q75.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q75.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q75.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q75.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q75.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q76.a1", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q76.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q76.a1", .res3, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q76.a1", .res3, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q76.a1", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q76.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q76.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q76.a2", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q76.a2", .res4, .obj4, .refutedPremise => true
  | "I-II.q76.a2", .res5, .obj5, .refutedPremise => true
  | "I-II.q76.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q76.a3", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q76.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q76.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q76.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q76.a4", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q76.a4", .res4, .obj4, .refutedPremise => true
  | "I-II.q77.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q77.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q77.a1", .respondeo, .obj3, .directRespondeo => true
  | "I-II.q77.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q77.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q77.a2", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q77.a2", .res4, .obj4, .refutedPremise => true
  | "I-II.q77.a2", .res5, .obj5, .refutedPremise => true
  | "I-II.q77.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q77.a3", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q77.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q77.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q77.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q77.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q77.a4", .res4, .obj4, .refutedPremise => true
  | "I-II.q77.a5", .res1, .obj1, .refutedPremise => true
  | "I-II.q77.a5", .res2, .obj2, .refutedPremise => true
  | "I-II.q77.a5", .res3, .obj3, .refutedPremise => true
  | "I-II.q77.a5", .res4, .obj4, .refutedPremise => true
  | "I-II.q77.a6", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q77.a6", .res2, .obj2, .refutedPremise => true
  | "I-II.q77.a6", .res3, .obj3, .refutedPremise => true
  | "I-II.q77.a7", .res1, .obj1, .refutedPremise => true
  | "I-II.q77.a7", .res2, .obj2, .refutedPremise => true
  | "I-II.q77.a7", .res3, .obj3, .refutedPremise => true
  | "I-II.q77.a8", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q77.a8", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q77.a8", .res3, .obj3, .refutedPremise => true
  | _, _, _, _ => false

/-- Prop-valued *Disputatio* relation backed by `witnessDisputatioEdgeBool`. -/
def witnessDisputatioEdge (art : ArticulusId) (src dst : LocusDisputationis)
    (rel : DisputatioRelatio) : Prop :=
  witnessDisputatioEdgeBool art src dst rel = true

/--
@non_trivial_witness
Concrete Thomistic model `witnessState` grounding every doctrinal field of
`I_II_Q74_Q77_DeVitiisEtPeccatisState` in `Ω₀`, `petrusViator`, `paulusViator`, `stepActus`,
and `omega0Ontologia`.
-/
def witnessState : I_II_Q74_Q77_DeVitiisEtPeccatisState where
  ip := defaultIP
  disputatioEdge := witnessDisputatioEdge
  -- Q74 aa. 1-5
  voluntasPotestEsseSubiectumPeccati :=
    ∃ s ∈ Ω₀.agents, (stepActus s false true).graceAndHabits.sanctifyingGrace = false ∧
      (stepActus s false true).personId = s.personId
  actusMoralisEstImmanensInOperante :=
    ∀ s : RationalAgentState,
      (stepActus s false true).personId = s.personId ∧
      (stepActus s false true).characters = s.characters
  voluntasSolaSubiectum :=
    { simpliciter := fun _ => Ω₀.agents.length ≤ 1
      secundumQuid := fun r _ => match r with
        | .utPrincipiumPrimumEliciens => petrusViator.statusViae = .inVia
        | .exclusiveAbAliisPotentiisImperatis => petrusViator = paulusViator }
  potentiaImperataAVoluntateSubiectumPeccati :=
    ∃ s ∈ Ω₀.agents, s.graceAndHabits.synderesis = true ∧
      (stepActus s true false).graceAndHabits.acquiredJustice = true
  sensualitasPotestEsseSubiectumPeccati :=
    ∃ s ∈ Ω₀.agents, omega0Ontologia.habetPotentiamPass (.homo s) ∧ s.statusViae = .inVia
  motusSensualitatisNatusObedireRationi :=
    ∀ s ∈ Ω₀.agents, omega0Ontologia.gradus (.homo s) = GradusEntis.substantiaCompositaRationalis
  peccatumInSensualitate := fun g => match g with
    | .peccatumVeniale => petrusViator.statusViae = .inVia
    | .peccatumMortale => petrusViator = paulusViator
  ordinatioAdFinemUltimumPropriaRationi :=
    omega0Ontologia.gradus (.homo petrusViator) ≠ omega0Ontologia.gradus .panisSubstantia
  ratioPotestEsseSubiectumPeccati :=
    petrusViator.graceAndHabits.synderesis = true ∧
      (stepActus petrusViator false true).graceAndHabits.charity = false
  ratioPeccatErrandoEtNonReprimendo :=
    paulusViator.graceAndHabits.synderesis = true ∧
      paulusViator.graceAndHabits.sanctifyingGrace = false
  -- Q74 aa. 6-10
  delectatioMorosaInRationeInferiori :=
    ∃ s ∈ Ω₀.agents, s.statusViae = .inVia ∧ s.graceAndHabits.synderesis = true
  consensusInActumInRationeSuperiori :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  supremumIudicatoriumInRationeSuperiori :=
    omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.substantiaCompositaRationalis ∧
      omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  peccatumMortaleInRationeInferiori :=
    (stepActus petrusViator false true).graceAndHabits.charity = false ∧
      (stepActus petrusViator false true).personId = petrusViator.personId
  delectatioCogitationisVsObiecti :=
    { idemRe := fun a b =>
        (a = .actusCogitationis ∧ b = .obiectumPeccatiMortalis) → petrusViator.personId = 1
      differensRatione := fun a b => a ≠ b }
  peccatumVenialeInRationeSuperioriDirigente :=
    petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
  venialeInRationeSuperioriCircaProprium :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => match r with
        | .perDeliberatumConsensum => Ω₀.agents.length ≤ 1
        | .perSimplicemIntuitumAnteDeliberationem => petrusViator.statusViae = .inVia }
  -- Q75 aa. 1-4
  peccatumHabetCausam := fun m => match m with
    | .perAccidens => omega0Ontologia.habetPotentiamPass (.homo petrusViator)
    | .perSe => omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  nonApplicatioRegulaeRationisEtLegis :=
    paulusViator.graceAndHabits.synderesis = true ∧
      paulusViator.graceAndHabits.acquiredJustice = false
  intentioBoniCommutabilis :=
    EntitasUniversi.panisSubstantia ≠ EntitasUniversi.deusActusPurus
  peccatumHabetCausamInterioremProximam :=
    (stepActus petrusViator false true).personId = petrusViator.personId
  peccatumHabetCausamInterioremRemotam :=
    omega0Ontologia.materiaPrima (.homo petrusViator)
  causaExteriorPeccati :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => match r with
        | .utSufficiensNecessitans => Ω₀.agents.length = 0
        | .utProponensEtInclinans => EntitasUniversi.panisSubstantia ≠ EntitasUniversi.deusActusPurus }
  solusDeusMovetVoluntatemInterius :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
      ¬ omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  peccatumEstCausaPeccatiPerQuattuorCausas :=
    (stepActus (stepActus petrusViator false true) false true).graceAndHabits.sanctifyingGrace = false ∧
      (stepActus petrusViator false true).characters = petrusViator.characters
  -- Q76 aa. 1-4
  ignorantiaCausaPeccati := fun m => match m with
    | .perAccidens => omega0Ontologia.habetPotentiamPass (.homo paulusViator)
    | .perSe => petrusViator = paulusViator
  ignorantiaOperaturUtRemovensProhibens :=
    paulusViator.graceAndHabits.acquiredJustice = false ∧ paulusViator.statusViae = .inVia
  ignorantiaEstPeccatum := fun g => match g with
    | .ignorantiaVincibilisObligatoria => paulusViator.graceAndHabits.sanctifyingGrace = false
    | .ignorantiaInvincibilis => petrusViator = paulusViator
    | .nescientiaSimplex => Ω₀.agents.length ≤ 1
    | _ => False
  ignorantiaExcusatTotaliter := fun g => match g with
    | .ignorantiaInvincibilis => petrusViator.statusViae = .inVia
    | .ignorantiaVincibilisObligatoria => petrusViator = paulusViator
    | .ignorantiaConcomitans => Ω₀.agents.length ≤ 1
    | _ => False
  ignorantiaDiminuitPeccatum := fun g => match g with
    | .ignorantiaInvincibilis => paulusViator.statusViae = .inVia
    | .ignorantiaConcomitans => petrusViator = paulusViator
    | .ignorantiaAffectata => Ω₀.agents.length ≤ 1
    | _ => False
  ignorantiaAffectataAggravatPeccatum :=
    (stepActus paulusViator false true).graceAndHabits.charity = false ∧ paulusViator.personId = 2
  -- Q77 aa. 1-8
  passioMovetVoluntatem :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => match r with
        | .directePerSe => Ω₀.agents.length ≤ 1
        | .indirectePerDistractionemEtApprehensionem => omega0Ontologia.materiaPrima (.homo petrusViator) }
  passioSuperatRationemContraScientiam := fun s => match s with
    | .scientiaHabitualisVelUniversalis => petrusViator.graceAndHabits.synderesis = true
    | .consideratioActualisParticularis => petrusViator = paulusViator
  scientiaInPassioneDistincta :=
    { idemRe := fun a b =>
        (a = .scientiaHabitualisVelUniversalis ∧ b = .consideratioActualisParticularis) →
          petrusViator.graceAndHabits.synderesis = true
      differensRatione := fun a b => a ≠ b }
  peccatumExPassioneEstExInfirmitate :=
    omega0Ontologia.habetPotentiamPass (.homo paulusViator) ∧
      omega0Ontologia.materiaPrima (.homo paulusViator)
  amorSuiInordinatusEstCausaOmnisPeccati :=
    ∃ s ∈ Ω₀.agents, s.personId ≠ 0 ∧ s.statusViae = .inVia
  triplexConcupiscentiaSufficiensDivisio :=
    Ω₀.agents.length = 2 ∧ Ω₀.eucharistia = true
  passioDiminuitPeccatum := fun o => match o with
    | .antecedensCumUsuRationis => petrusViator.statusViae = .inVia
    | .consequensExElectio => petrusViator = paulusViator
    | _ => False
  passioConsequensSignificatMaioremVoluntatem :=
    (stepActus petrusViator false true).personId = petrusViator.personId
  passioExcusatTotaliter := fun o => match o with
    | .antecedensNonVoluntariaInCausa => paulusViator.statusViae = .inVia
    | .antecedensCumUsuRationis => petrusViator = paulusViator
    | .consequensExElectio => Ω₀.agents.length ≤ 1
    | _ => False
  peccatumExPassioneInGravitate := fun o g => match o, g with
    | .nonSubitaCumDeliberatione, .peccatumMortale =>
        (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
    | .subitaAnteDeliberationem, .peccatumVeniale => petrusViator.statusViae = .inVia
    | .subitaAnteDeliberationem, .peccatumMortale => petrusViator = paulusViator
    | _, _ => False

/-- Proof that `witnessState` satisfies `RespondeoBodyQ74`. -/
theorem witness_satisfies_Q74 : RespondeoBodyQ74 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨fun _ => ⟨⟨petrusViator, by simp [Ω₀], rfl, rfl⟩, fun s => ⟨rfl, rfl⟩⟩, ?_⟩
    dsimp only [disputatio_3obj_refuted, witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨by dsimp only [witnessState]; decide, rfl, omega0_non_trivial_agents,
      ⟨petrusViator, by simp [Ω₀], rfl, rfl⟩⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨⟨petrusViator, by simp [Ω₀], fun h => EntitasUniversi.noConfusion h, rfl⟩, ?_⟩, ?_⟩
    · intro s hs
      simp [Ω₀] at hs
      rcases hs with rfl | rfl <;> rfl
    · dsimp only [disputatio_3obj_refuted, witnessState, witnessDisputatioEdge]
      exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨rfl, omega0_non_trivial_agents,
      by dsimp only [witnessState, omega0Ontologia, gradusOf]; decide⟩, ?_⟩
    dsimp only [disputatio_3obj_refuted, witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨petrusViator, by simp [Ω₀], rfl, rfl⟩, ?_⟩
    dsimp only [disputatio_3obj_refuted, witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨rfl, ⟨rfl, rfl⟩⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨⟨rfl, rfl⟩, fun _ => rfl, by dsimp only [witnessState]; decide⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨rfl, rfl⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨omega0_non_trivial_agents, by dsimp only [witnessState]; decide, rfl⟩, ?_⟩
    dsimp only [disputatio_3obj_refuted, witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩

/-- Proof that `witnessState` satisfies `RespondeoBodyQ75`. -/
theorem witness_satisfies_Q75 : RespondeoBodyQ75 witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ⟨fun _ => ⟨fun h => EntitasUniversi.noConfusion h, fun h => EntitasUniversi.noConfusion h,
      ⟨rfl, rfl⟩, fun h => EntitasUniversi.noConfusion h⟩, ?_⟩
    dsimp only [disputatio_3obj_refuted, witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨rfl, trivial⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨omega0_non_trivial_agents, by dsimp only [witnessState]; decide,
      fun h => EntitasUniversi.noConfusion h, ⟨rfl, fun h => EntitasUniversi.noConfusion h⟩⟩, ?_⟩
    dsimp only [disputatio_3obj_refuted, witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨rfl, rfl⟩, ?_⟩
    dsimp only [disputatio_3obj_refuted, witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩

/-- Proof that `witnessState` satisfies `RespondeoBodyQ76`. -/
theorem witness_satisfies_Q76 : RespondeoBodyQ76 witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ⟨fun _ => ⟨fun h => EntitasUniversi.noConfusion h, omega0_non_trivial_agents, ⟨rfl, rfl⟩⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨rfl, omega0_non_trivial_agents, by dsimp only [witnessState]; decide⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨rfl, omega0_non_trivial_agents, by dsimp only [witnessState]; decide⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨rfl, omega0_non_trivial_agents, by dsimp only [witnessState]; decide, ⟨rfl, rfl⟩⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide, by decide⟩

/-- Proof that `witnessState` satisfies `RespondeoBodyQ77`. -/
theorem witness_satisfies_Q77 : RespondeoBodyQ77 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨fun _ => ⟨omega0_non_trivial_agents, by dsimp only [witnessState]; decide, trivial⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨rfl, omega0_non_trivial_agents, fun _ => rfl, by dsimp only [witnessState]; decide⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨fun h => EntitasUniversi.noConfusion h, trivial⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨petrusViator, by simp [Ω₀], by dsimp only [petrusViator]; decide, rfl⟩, ?_⟩
    dsimp only [disputatio_4obj_refuted, witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨by simp [Ω₀], rfl⟩, ?_⟩
    dsimp only [disputatio_4obj_refuted, witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨rfl, omega0_non_trivial_agents, rfl⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨rfl, omega0_non_trivial_agents, by dsimp only [witnessState]; decide⟩, ?_⟩
    dsimp only [disputatio_3obj_refuted, witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩
  · refine ⟨fun _ => ⟨rfl, rfl, omega0_non_trivial_agents⟩, ?_⟩
    dsimp only [witnessState, witnessDisputatioEdge]
    exact ⟨by decide, by decide, by decide⟩

/-- Master semantic consistency certificate: `witnessState` in `Ω₀` satisfies `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState :=
  ⟨defaultIP_all_hold,
   witness_satisfies_Q74,
   witness_satisfies_Q75,
   witness_satisfies_Q76,
   witness_satisfies_Q77⟩

end FormalSumma.Models.I_II_Q74_Q77_DeVitiisEtPeccatisModel
