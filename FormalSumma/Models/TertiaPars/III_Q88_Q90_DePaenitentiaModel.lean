import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q88_Q90_DePaenitentia

/-!
@provenance st_id="III.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Esse", "Simpliciter", "SecundumQuid", "PeccatumMortale", "Gratia", "Motus", "Natura", "Ratio", "Circumstantia", "SanguisChristi", "Sacramentum", "Iustitia", "Virtus", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Conveniens", "Possibile", "MediumRei"]
@english_summary "Canonical witness model instantiating III_Q88_Q90_DePaenitentiaState over the orthogonal Thomistic universe Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving satisfaction of RespondeoBody across all 14 articles of ST III, qq. 88-90."
-/

namespace FormalSumma.Models.III_Q88_Q90_DePaenitentiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q88_Q90_DePaenitentia
open FormalSumma.Adjudicated.III_Q88_Q90_DePaenitentia

/-- Canonical Thomistic universe witness anchored to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- `@non_trivial_witness`: Domain `|D| > 1` witness proving `petrusViator` and `paulusViator`
in `witnessUniverse` are distinct rational agents, alongside distinct ontological grades. -/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.speciesEucharisticaSineSubiecto := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_⟩
  · decide
  · intro h
    cases h
  · intro h
    cases h

private def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

private def petrusPostPeccatum : RationalAgentState :=
  stepActus petrusViator false true

private def petrusPoenitens : RationalAgentState :=
  stepGratia petrusPostPeccatum

private def paulusPostGratia : RationalAgentState :=
  stepGratia paulusViator

/-- Canonical model state instantiating `III_Q88_Q90_DePaenitentiaState`, grounded in
`Ω₀`, `petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`. -/
def witnessState : III_Q88_Q90_DePaenitentiaState where
  ip := defaultIP
  ordoModalis := witnessOrdoModalis
  qualReditusPeccatorum :=
    ⟨fun _ => False, fun m r => m = CausalitasModus.perAccidens ∧ r = ratio_ReditusPeccatorum⟩
  qualIngratitudo :=
    ⟨fun _ => False, fun _ r => r = ratio_IngratitudoPeccatoris⟩
  qualRestitutioDignitatis :=
    ⟨fun _ => False, fun d r => d = SpeciesDignitatis.dignitasGratiaeCoramDeo ∧ r = ratio_RestitutioDignitatis⟩
  distOperaMeritoria :=
    ⟨fun a b => a = b, fun a b => a ≠ b⟩
  triplexPaenitentia :=
    ⟨ratio_MateriaPaenitentiae, ratio_FormaPaenitentiae, ratio_ResTantumPaenitentiae⟩
  mediumIustitiae := MediumVirtutis.mediumRei
  genusActusPaenitentiae := GenusActus.actusHumanus
  modusCausaeAbsolutionis := ModusCausalitatisSacramentalis.causaInstrumentalis

  -- Quaestio 88
  q88_a1_peccataDimissaNonRedeuntSimpliciter :=
    petrusPoenitens.graceAndHabits.sanctifyingGrace = true
  q88_a1_actusPraeteritusNonFitIterumInEsse :=
    omega0Ontologia.gradus (EntitasUniversi.homo petrusViator) = GradusEntis.substantiaCompositaRationalis
  q88_a1_remissioExParteDeiIrrevocabilis :=
    petrusPostPeccatum.characters = petrusViator.characters
  q88_a1_redeuntSecundumQuidPerNovumReatum :=
    petrusPostPeccatum.graceAndHabits.sanctifyingGrace = false
  q88_a1_peccataDimissaRedeuntSimpliciter := False

  q88_a2_redeuntPerIngratitudinemSecundumQuid :=
    petrusPostPeccatum.graceAndHabits.charity = false
  q88_a2_specialiusInQuattuorGeneribusPeccati := fun _ => True
  q88_a2_contemptusBeneficiiJustificationis := True
  q88_a2_nullaIngratitudoInSequentiPeccato := False

  q88_a3_reatusProportionalisGravitatiSequentis := True
  q88_a3_poenaAeternaSecundumDurationem := True
  q88_a3_distinctioIntensivaSecundumSpecies := True
  q88_a3_reatusSemperMechaniceAequalisPrioribus := False

  q88_a4_ingratitudoQuandoqueSpecialePeccatum := True
  q88_a4_ingratitudoQuandoqueCircumstantia := True
  q88_a4_specialisExContemptuDirectoBeneficii := True
  q88_a4_ingratitudoSemperEtSolumSpeciale := False

  -- Quaestio 89
  q89_a1_virtutesInfusaeRestituuntur :=
    paulusPostGratia.graceAndHabits.infusedVirtues = true
  q89_a1_gratiaEtCaritasConnectuntVirtutes :=
    paulusPostGratia.graceAndHabits.sanctifyingGrace = true ∧
    paulusPostGratia.graceAndHabits.charity = true
  q89_a1_sanguisChristiMeritoriusGratiae :=
    omega0Ontologia.gradus EntitasUniversi.deusActusPurus = GradusEntis.actusPurusDeus
  q89_a1_gratiaRestituiturSineVirtutibus := False

  q89_a2_restitutioNonSemperInAequaliQuantitate := True
  q89_a2_mensuraSecundumMotumLiberiArbitrii := fun _ => True
  q89_a2_cooperatioGratiaeEtFervorisCaritatis := True
  q89_a2_virtutesSemperAequaliterRestituuntur := False

  q89_a3_duplexDignitasAmissaPerPeccatum := True
  q89_a3_dignitasGratiaeCoramDeoRestituibilis :=
    petrusPoenitens.graceAndHabits.sanctifyingGrace = true
  q89_a3_dignitasInnocentiaeNonRestituiturSimp := True
  q89_a3_totaDignitasInnocentiaeSemperRedit := False

  q89_a4_operaVirtutumPerPeccatumMortificantur :=
    petrusPostPeccatum.graceAndHabits.charity = false
  q89_a4_amissioCaritatisImpeditFructumVitae := True
  q89_a4_operaManentInAcceptanceDivinaRadiciter := True
  q89_a4_operaInCaritateImpossibiliterMortif := False

  q89_a5_operaMortificataReviviscunt :=
    petrusPoenitens.graceAndHabits.charity = true
  q89_a5_restitutaCaritasTollitImpedimentum := True
  q89_a5_praemiumSecundumMensuramCaritatis := True
  q89_a5_operaMortificataNunquamReviviscunt := False

  q89_a6_operaMortuaNonVivificantur := True
  q89_a6_operaMortuaSineCaritateAbInitio :=
    paulusViator.graceAndHabits.charity = false
  q89_a6_duplexSensumOperisMortui := True
  q89_a6_operaMortuaPerPaenitentiamVivificantur := False

  -- Quaestio 90
  q90_a1_sacramentumPaenitentiaeHabetPartes := Ω₀.agents.length > 1
  q90_a1_actusPaenitentisUtQuasiMateria := True
  q90_a1_virtusHabitusSimplexSinePartibusQuant := True
  q90_a1_paenitentiaNullasPartesHabet := False

  q90_a2_tresPartesConvenienterAssignantur := fun _ => True
  q90_a2_satisfactioOffensaeCordisOrisEtOperis := True
  q90_a2_recompensatioIustitiaeSecundumTriplex := True
  q90_a2_partesAssignataeSuntInconvenientes := False

  q90_a3_triaSuntPartesIntegrales := fun _ => True
  q90_a3_parsIntegralisRequiriturAdPerfectionem := True
  q90_a3_genusPartisIntegralis := GenusPartis.parsIntegralis
  q90_a3_triaSuntPartesSubiectivaeNonIntegrales := False

  q90_a4_divisioVirtutisInPartesSubiectivas := fun _ => True
  q90_a4_distinctioSecundumObiectaPeccatorum := True
  q90_a4_genusPartisSubiectivae := GenusPartis.parsSubiectiva
  q90_a4_divisioInTresSpeciesInconveniens := False

  -- Disputatio topology
  numObiectiones := fun a =>
    if a = id_III_q88_a1 ∨ a = id_III_q90_a2 then 4 else 3
  numSedContra := fun a =>
    if a = id_III_q88_a1 then 2 else 1
  numResponsiones := fun a =>
    if a = id_III_q88_a1 ∨ a = id_III_q89_a2 ∨ a = id_III_q90_a2 then 4
    else if a = id_III_q88_a4 then 0
    else 3
  obiectioHold := fun _ _ => False
  sedContraHold := fun a n =>
    if a = id_III_q88_a1 then (n = 1 ∨ n = 2) else n = 1
  respondeoHold := fun _ => True
  responsioHold := fun a _ => a ≠ id_III_q88_a4
  resolvit := fun a j i m =>
    a ≠ id_III_q88_a4 ∧ j = i ∧
    (m = ModusResolutionis.refutedPremise ∨ m = ModusResolutionis.distinguishedSecundumQuid)
  resolvitDirectResp := fun a i =>
    a = id_III_q88_a4 ∧ (i = 1 ∨ i = 2 ∨ i = 3)
  resolvitSedContra := fun a j k m =>
    a = id_III_q89_a2 ∧ j = 4 ∧ k = 1 ∧ m = ModusResolutionis.qualifiedSedContra
  estArticulusNonBijectivus := fun a =>
    a = id_III_q88_a4 ∨ a = id_III_q89_a2

/-- Semantic soundness theorem proving `witnessState` satisfies `RespondeoBody` across all 14 articles. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioSound
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a j i hR
      exact ⟨hR.1, id⟩
    · intro a j i hR
      exact ⟨hR.1, id⟩
    · intro _ _ _
      exact ⟨trivial, id⟩
    · intro a j k hRSC
      refine ⟨?_, ?_⟩
      · intro hEq
        rw [hRSC.1] at hEq
        exact absurd hEq (by decide)
      · rw [hRSC.1, hRSC.2.2.1]
        dsimp [witnessState]
  · -- clause_q88_a1
    refine ⟨rfl, rfl, rfl, rfl, id, id, ⟨rfl, rfl⟩, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, Or.inl rfl, Or.inr rfl, ?_, ?_, ?_, ?_⟩
    · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inr rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inr rfl⟩
  · -- clause_q88_a2
    refine ⟨rfl, trivial, trivial, trivial, trivial, trivial, id, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, rfl, ?_, ?_, ?_⟩
    · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inr rfl⟩
  · -- clause_q88_a3
    refine ⟨trivial, trivial, trivial, id, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, rfl, ?_, ?_, ?_⟩
    · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inr rfl⟩
  · -- clause_q88_a4
    refine ⟨trivial, trivial, trivial, id, rfl, rfl, id, ?_⟩
    refine ⟨Or.inl rfl, rfl, rfl, rfl, trivial, rfl,
      ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, Or.inr (Or.inr rfl)⟩, ?_⟩
    intro _ _ _ hR
    exact hR.1 rfl
  · -- clause_q89_a1
    refine ⟨rfl, ⟨rfl, rfl⟩, rfl, id, rfl, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, rfl, ?_, ?_, ?_⟩
    · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inr rfl⟩
  · -- clause_q89_a2
    refine ⟨trivial, trivial, trivial, trivial, trivial, id, trivial, ?_⟩
    refine ⟨Or.inr rfl, rfl, rfl, rfl, trivial, rfl, ?_, ?_, ?_, ⟨rfl, rfl, rfl, rfl⟩⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
  · -- clause_q89_a3
    refine ⟨trivial, rfl, trivial, id, id, ⟨rfl, rfl⟩, ?_, ?_⟩
    · intro h
      cases h.1
    · refine ⟨?_, rfl, rfl, rfl, trivial, rfl, ?_, ?_, ?_⟩
      · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
      · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
      · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
      · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
  · -- clause_q89_a4
    refine ⟨rfl, trivial, trivial, id, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, rfl, ?_, ?_, ?_⟩
    · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
  · -- clause_q89_a5
    refine ⟨rfl, trivial, trivial, id, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, rfl, ?_, ?_, ?_⟩
    · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
  · -- clause_q89_a6
    refine ⟨trivial, rfl, trivial, id, rfl, ?_, ?_⟩
    · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
    · refine ⟨?_, rfl, rfl, rfl, trivial, rfl, ?_, ?_, ?_⟩
      · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
      · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
      · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
      · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
  · -- clause_q90_a1
    refine ⟨by dsimp [witnessState, Ω₀]; decide, trivial, trivial, id, rfl, rfl, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, rfl, ?_, ?_, ?_⟩
    · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
  · -- clause_q90_a2
    refine ⟨trivial, trivial, trivial, trivial, trivial, id, rfl, rfl, rfl, rfl, trivial, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, rfl, ?_, ?_, ?_, ?_⟩
    · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
  · -- clause_q90_a3
    refine ⟨trivial, trivial, trivial, trivial, rfl, id, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, rfl, ?_, ?_, ?_⟩
    · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
  · -- clause_q90_a4
    refine ⟨trivial, trivial, trivial, trivial, rfl, id, trivial, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, rfl, ?_, ?_, ?_⟩
    · dsimp [witnessState, ratio_OpusMortificatum, ratio_OpusMortuum]; decide
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩
    · exact ⟨by dsimp [witnessState, Ω₀]; decide, rfl, Or.inl rfl⟩

end FormalSumma.Models.III_Q88_Q90_DePaenitentiaModel
