import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q55_Q56_DePrudentia

/-!
@provenance st_id="II-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "PrudentiaCarnis", "Astutia", "Dolus", "Fraus", "Sollicitudo", "Avaritia", "UltimusFinis", "PeccatumMortale", "PeccatumVeniale", "Iustitia", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Concrete Thomistic model witness for ST II-II qq. 55-56 grounded in the canonical orthogonal universe Ω₀ (petrusViator, paulusViator, omega0Ontologia), proving RespondeoBody across all 10 articles and IP-0551..IP-0555 without axioms or sorry."
-/
namespace FormalSumma.Models.II_II_Q55_Q56_DePrudentiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q55_Q56_DePrudentia
open FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming `witnessUniverse` equals `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-triviality of domain `D` (`|D| > 1`): `witnessUniverse` (`Ω₀`) contains distinct rational
agents `petrusViator` and `paulusViator` (`petrusViator ≠ paulusViator`, `|agents| = 2 > 1`),
as well as distinct ontological grades in `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 := by
  refine ⟨omega0_non_trivial_agents, ?_⟩
  decide

/-- `Ω₀`-grounded modal order separating `conveniens` from `necessariumAbsolute`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim (omega0_non_trivial_agents h.2)
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h

/-- `Ω₀`-grounded Old Law structure (`estLexVera`) over `ModusExecutionisAstutiae`. -/
def witnessLexVetus : Lex ModusExecutionisAstutiae where
  estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
  adBonumCommune       := witnessUniverse.agents.length = 2
  aCuraCommunitatis    := paulusViator.graceAndHabits.synderesis = true
  promulgatio          := witnessUniverse.eucharistia = true
  praecipit            := fun m => m ≠ .frausInFactisProprie

/--
@provenance st_id="II-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "PrudentiaCarnis", "Astutia", "Dolus", "Fraus", "Sollicitudo", "Avaritia", "Iustitia"]
@english_summary "Canonical model state witnessing II_II_Q55_Q56_DePrudentiaState grounded in Ω₀, petrusViator, paulusViator, omega0Ontologia, and defaultIP."
-/
def witnessState : FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.II_II_Q55_Q56_DePrudentiaState where
  ip                         := defaultIP
  ordoModalis                := witnessOrdoModalis
  lexVetus                   := witnessLexVetus
  qualPrudentiaCarnisMortale :=
    { simpliciter  := fun r => r = ratio_PrudentiaCarnisSimpliciter
      secundumQuid := fun resp r =>
        resp = .finisParticularisSineAversioneADeo ∧ r = ratio_PrudentiaCarnisSecundumQuid }
  distDolusEtFraus           :=
    { idemRe := fun a b =>
        (a = .dolusInVerbisVelFactis ∨ a = .frausInFactisProprie) ∧
        (b = .dolusInVerbisVelFactis ∨ b = .frausInFactisProprie)
      differensRatione := fun a b => a ≠ b }

  -- Quaestio 55, aa. 1-2
  prudentiaCarnisEstPeccatum              := paulusViator.graceAndHabits.sanctifyingGrace = false
  prudentiaCarnisPonitFinemUltimumInCarne := petrusViator.personId ≠ paulusViator.personId
  bonaCarnaliaInSeMala                    := petrusViator = paulusViator
  prudentiaCarnisSimpliciterEstMortale    :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  prudentiaCarnisSecundumQuidEstVeniale   :=
    (stepActus petrusViator false false).graceAndHabits.sanctifyingGrace = true
  omnisPrudentiaCarnisEstMortale          := petrusViator.graceAndHabits.sanctifyingGrace = false

  -- Quaestio 55, aa. 3-5
  prudentiaEstRectaRatioAgibilium         := petrusViator.graceAndHabits.synderesis = true
  astutiaEstPeccatumSpeciale              :=
    omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  astutiaAssumitViasSimulatas             :=
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia
  astutiaOpponiturPrudentiae              := petrusViator ≠ paulusViator
  genusActusAstutiae                      := .actusHumanus
  dolusPertinetAdAstutiam                 := paulusViator.statusViae = .inVia
  dolusConsistitInExecutioneAstutiae      := petrusViator.statusViae = .inVia
  dolusOperaturPerVerbaEtFacta            := witnessUniverse.agents.length = 2
  frausPertinetAdAstutiam                 := paulusViator.personId = 2
  frausConsistitInExecutioneAstutiae      := petrusViator.personId = 1
  frausProprieInFactis                    :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  dolusEtFrausSuntIdemPropriaRatione      := paulusViator = petrusViator

  -- Quaestio 55, aa. 6-7
  sollicitudoTemporalisLicita := fun m =>
    (m = .moderataInstrumentalis ∨ m = .inDebitoTempore) ∧ petrusViator.statusViae = .inVia
  sollicitudoTemporalisUtFinisUltimusIllicita :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  sollicitudoTemporalisSuperfluaIllicita      := paulusViator.graceAndHabits.charity = false
  sollicitudoTemporalisExTimoreIllicita       := paulusViator.graceAndHabits.infusedVirtues = false
  opusVirtuosumExigitDebitasCircumstantias    := petrusViator.graceAndHabits.acquiredJustice = true
  debitumTempusEstCircumstantiaDebita         := petrusViator.graceAndHabits.infusedVirtues = true
  sollicitudoFuturorumInDebitoTemporeLicita   := petrusViator.characters.baptism = true
  sollicitudoFuturorumIntempestivaIllicita    := paulusViator.characters.confirmation = false

  -- Quaestio 55, a. 8
  vitiaSimilitudinemHabentCumPrudentia    := witnessUniverse.dimensioSust = true
  pecuniaEstInstrumentumUniversale        :=
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto
  causaPrincipalisVitiorumExAvaritia      := .perSe
  causaSecundariaExAliisVitiis            := .perAccidens
  vitiaPrudentiaeOriunturPerSeExAvaritia  := petrusViator.ecclesialBonds.jurisdiction = true
  vitiaPrudentiaeSemperEtSolumExAvaritia  := witnessUniverse.agents.length = 1

  -- Quaestio 56, aa. 1-2
  praeceptaDecalogiExiguntRationemDebiti    :=
    (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  iustitiaMaximeRespicitRationemDebiti      := petrusViator.graceAndHabits.charity = true
  praeceptumSpecialeDePrudentiaInDecalogo   := witnessUniverse.eucharistia = false
  prudentiaIncluditurDirectiveInPraeceptis  := petrusViator.graceAndHabits.sanctifyingGrace = true
  omissioPraeceptiPrudentiaeConveniens      :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  praeceptaProhibitivaVetusLexConveniens    :=
    omega0Ontologia.gradus .angelusMichael = .substantiaSeparataAngelus
  praeceptaProhibitivaRespiciuntIniustitiam := paulusViator.ecclesialBonds.matrimony = true
  dolusEtFrausProhibenturQuatenusIniusta     :=
    (stepSacramentum paulusViator none).characters.baptism = true
  astutiaSineIniuriaNonProhibeturUtIniustitia := paulusViator.ecclesialBonds.vows = false

  -- Disputatio topology (all 10 articles bijective)
  numObiectiones  := fun _ => 3
  numSedContra    := fun a =>
    if a = id_II_II_q56_a1 ∨ a = id_II_II_q56_a2 then 0 else 1
  numResponsiones := fun _ => 3
  resolvit := fun a i j m =>
    i = j ∧ (1 ≤ i ∧ i ≤ 3) ∧
    (if i = 1 ∧ (a = id_II_II_q55_a1 ∨ a = id_II_II_q55_a8 ∨ a = id_II_II_q56_a1)
     then m = .distinguishedSecundumQuid
     else m = .refutedPremise)
  estArticulusNonBijectivus := fun _ => False

/--
@provenance st_id="II-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "PrudentiaCarnis", "Astutia", "Dolus", "Fraus", "Sollicitudo", "Avaritia", "Iustitia"]
@english_summary "Proof that witnessState satisfies RespondeoBody across all 10 articles of ST II-II qq. 55-56 and IP-0551..IP-0555."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_⟩
  · -- implicitPremisesBundle
    exact defaultIP_all_hold
  · -- RespondeoBodyQ55
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- clause_q55_a1
      refine ⟨rfl, ?_, omega0_non_trivial_agents, ?_⟩
      · dsimp [witnessState]; decide
      · dsimp [witnessState]
        refine ⟨id, by decide, by decide, by decide, by decide, by decide, by decide⟩
    · -- clause_q55_a2
      refine ⟨rfl, rfl, ?_, rfl, ?_, ⟨rfl, rfl⟩, ?_⟩
      · dsimp [witnessState]; decide
      · dsimp [witnessState]; decide
      · dsimp [witnessState]
        refine ⟨id, by decide, by decide, by decide, by decide, by decide, by decide⟩
    · -- clause_q55_a3
      refine ⟨rfl, rfl, ?_, omega0_non_trivial_agents, rfl, ?_⟩
      · dsimp [witnessState]; decide
      · dsimp [witnessState]
        refine ⟨id, by decide, by decide, by decide, by decide, by decide, by decide⟩
    · -- clause_q55_a4
      refine ⟨rfl, rfl, rfl, ?_⟩
      dsimp [witnessState]
      refine ⟨id, by decide, by decide, by decide, by decide, by decide, by decide⟩
    · -- clause_q55_a5
      refine ⟨rfl, rfl, rfl, ?_, ⟨Or.inl rfl, Or.inr rfl⟩, ?_, ?_⟩
      · dsimp [witnessState]; decide
      · dsimp [witnessState]; decide
      · dsimp [witnessState]
        refine ⟨id, by decide, by decide, by decide, by decide, by decide, by decide⟩
    · -- clause_q55_a6
      refine ⟨⟨Or.inl rfl, rfl⟩, ?_, rfl, rfl, rfl, ?_⟩
      · intro h
        rcases h with ⟨h1 | h1, _⟩ <;> cases h1
      · dsimp [witnessState]
        refine ⟨id, by decide, by decide, by decide, by decide, by decide, by decide⟩
    · -- clause_q55_a7
      refine ⟨rfl, rfl, rfl, rfl, ⟨Or.inr rfl, rfl⟩, ?_, ?_⟩
      · intro h
        rcases h with ⟨h1 | h1, _⟩ <;> cases h1
      · dsimp [witnessState]
        refine ⟨id, by decide, by decide, by decide, by decide, by decide, by decide⟩
    · -- clause_q55_a8
      refine ⟨rfl, ?_, rfl, rfl, rfl, ?_, ?_⟩
      · dsimp [witnessState]; decide
      · dsimp [witnessState]; decide
      · dsimp [witnessState]
        refine ⟨id, by decide, by decide, by decide, by decide, by decide, by decide⟩
  · -- RespondeoBodyQ56
    refine ⟨?_, ?_⟩
    · -- clause_q56_a1
      refine ⟨rfl, rfl, ?_, rfl, rfl, rfl, ?_⟩
      · dsimp [witnessState]; decide
      · dsimp [witnessState]
        refine ⟨id, by decide, by decide, by decide, by decide, by decide, by decide⟩
    · -- clause_q56_a2
      refine ⟨⟨rfl, rfl, rfl, rfl⟩, rfl, rfl, rfl, rfl, rfl, ?_⟩
      dsimp [witnessState]
      refine ⟨id, by decide, by decide, by decide, by decide, by decide, by decide⟩

end FormalSumma.Models.II_II_Q55_Q56_DePrudentiaModel
