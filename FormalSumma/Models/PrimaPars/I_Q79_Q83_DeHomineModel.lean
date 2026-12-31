import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.CorridorProjection
import FormalSumma.Adjudicated.PrimaPars.I_Q79_Q83_DeHomine

/-!
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaActiva", "PotentiaPassiva", "Ratio", "Synderesis", "Conscientia", "Appetitus", "Sensualitas", "Voluntas", "LiberumArbitrium", "Electio", "Beatitudo", "Simpliciter", "SecundumQuid", "ActusPurus", "Essentia", "Esse", "Imperium", "Voluntarium", "Habitus", "ActusHumanus"]
@english_summary "Constructive Ω₀ witness model for Wave 5B.1 D3_FIRST_ORDER_DEEP ST I, qq. 79-83 (I_Q79_Q83_DeHomine, 27 articles). Instantiates I_Q79_Q83_DeHomineState directly over EntitasUniversi, omega0Ontologia, omega0OrdoModalis, petrusViator, paulusViator, animalIrrationaleBrutum, corpusNaturaleLapideum, albedoInhaerens, habitusQualitasInhaerens, and CorridorProjection (omega0HabitusCaritas, omega0HabitusIustitiaAcquisitaSineCaritate, omega0ActusDefensioLicita, omega0ActusContraConscientiamErroneam) with rfl unification and full RespondeoBody proof."
-/

namespace FormalSumma.Models.I_Q79_Q83_DeHomineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Models.CorridorProjection
open FormalSumma.ImplicitPremises.I_Q79_Q83_DeHomine
open FormalSumma.Adjudicated.I_Q79_Q83_DeHomine

/-- Canonical universe witness fixed to the orthogonal Thomistic product universe `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Certifies that `witnessUniverse` equals `Ω₀` definitionally. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Exact isomorphism aligning `I_Q79_Q83_DeHomine.FacultasCorridor` with `CorridorProjection.FacultasCorridor`. -/
def toProjectionFacultas :
    FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.FacultasCorridor →
      FormalSumma.Models.CorridorProjection.FacultasCorridor
  | .intellectusSpeculativus => .intellectusSpeculativus
  | .ratioPractica           => .ratioPractica
  | .voluntas                => .voluntas
  | .irascibilis             => .irascibilis
  | .concupiscibilis         => .concupiscibilis

theorem toProjectionFacultas_voluntas_eq :
    toProjectionFacultas .voluntas = omega0HabitusCaritas.facultas := rfl

/--
@non_trivial_witness
Certifies `|D| > 1` for the `Ω₀`-grounded carrier: `petrusViator` and `paulusViator` are distinct
rational agents, inducing distinct `EntitasUniversi.homo` inhabitants alongside `.animalIrrationaleBrutum`
and `.corpusNaturaleLapideum`.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    EntitasUniversi.animalIrrationaleBrutum ≠ EntitasUniversi.corpusNaturaleLapideum ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.habitusQualitasInhaerens ∧
    witnessUniverse.agents.length = 2 := by
  refine ⟨omega0_non_trivial_agents, ?_,
    omega0_non_trivial_natural_entitates.1.symm,
    omega0_non_trivial_natural_entitates.2, rfl⟩
  intro h
  injection h with hEq
  exact omega0_non_trivial_agents hEq

/-- Real-vs-conceptual distinction table over `FaciesPotentiae` matching `ST I, qq. 79-83`. -/
def witnessDistinctioFacierum : DistinctioReEtRatione FaciesPotentiae where
  idemRe := fun a b =>
    a = b ∨
    (a = .memoriaIntellectiva ∧ b = .intellectusPossibilis) ∨
    (a = .intellectusPossibilis ∧ b = .memoriaIntellectiva) ∨
    (a = .ratio ∧ b = .intellectusPossibilis) ∨
    (a = .intellectusPossibilis ∧ b = .ratio) ∨
    (a = .ratioSuperior ∧ b = .ratioInferior) ∨
    (a = .ratioInferior ∧ b = .ratioSuperior) ∨
    (a = .intellectusSpeculativus ∧ b = .intellectusPracticus) ∨
    (a = .intellectusPracticus ∧ b = .intellectusSpeculativus) ∨
    (a = .sensualitas ∧ b = .appetitusSensitivus) ∨
    (a = .appetitusSensitivus ∧ b = .sensualitas) ∨
    (a = .liberumArbitrium ∧ b = .voluntas) ∨
    (a = .voluntas ∧ b = .liberumArbitrium)
  differensRatione := fun a b => a ≠ b

/-- Canonical `Ω₀`-grounded witness state instantiating `I_Q79_Q83_DeHomineState EntitasUniversi`. -/
def witnessState : I_Q79_Q83_DeHomineState EntitasUniversi where
  ip := defaultIP
  ontologia := omega0Ontologia
  ordoModalis := omega0OrdoModalis
  distinctioFacierum := witnessDistinctioFacierum

  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  numResponsiones := canonNumResponsiones
  disputatioEdge  := canonDisputatioEdge
  directRespondeo := canonDirectRespondeo

  deus                          := .deusActusPurus
  animaHumana                   := .homo petrusViator
  animaHumanaAltera             := .homo paulusViator
  animalBrutum                  := .animalIrrationaleBrutum
  resMaterialisLapidea          := .corpusNaturaleLapideum
  accidensPotentiae             := .albedoInhaerens
  accidensHabitus               := .habitusQualitasInhaerens
  obiectumFinisUltimus          := .deusActusPurus
  obiectumParticulareContingens := .corpusNaturaleLapideum

  -- Question 79
  intellectusEstEssentiaIpsius := fun e => omega0Ontologia.esseIdemCumEssentia e
  statusInAnima := fun f =>
    match f with
    | .intelligentia | .conscientia => .actus
    | .synderesis                   => .habitusNaturalis
    | _                             => .potentia
  estPotentiaDistincta := fun a b =>
    (a = .appetitusSensitivus ∧ b = .voluntas) ∨
    (a = .concupiscibilis ∧ b = .irascibilis)
  ratioPotentiae := fun f =>
    match f with
    | .intellectusPossibilis   => ⟨"ratioIntelligendiSimpliciter"⟩
    | .ratio                   => ⟨"ratioDiscurrendi"⟩
    | .ratioSuperior           => ⟨"ratioAeternorum"⟩
    | .ratioInferior           => ⟨"ratioTemporalium"⟩
    | .intellectusSpeculativus => ⟨"ratioVeriContemplativi"⟩
    | .intellectusPracticus    => ⟨"ratioVeriOperabilis"⟩
    | .liberumArbitrium        => ⟨"ratioElectionisMediorum"⟩
    | _                        => ⟨"ratioVoluntatisFinis"⟩
  passivitasIntellectus := {
    simpliciter  := fun _ => False
    secundumQuid := fun r e => r = .receptioPerfectivaSineCorruptione ∧ e ≠ .deusActusPurus
  }
  inPotentiaAdIntelligibilia := fun e => omega0Ontologia.habetPotentiamPass e
  estResMaterialisPotentiaIntellig := fun e => omega0Ontologia.materiaPrima e
  estPhantasmaSensibile := fun e => e = .albedoInhaerens
  estSpeciesIntelligibilisActu := fun e => e = .habitusQualitasInhaerens
  abstrahitSpeciemExPhantasmate := fun ag ph sp =>
    (∃ s, ag = .homo s) ∧ ph = .albedoInhaerens ∧ sp = .habitusQualitasInhaerens
  intellectusAgensIntrinsicus := {
    simpliciter  := fun _ => False
    secundumQuid := fun r e =>
      (r = .causaUniversalisSeparataDeus ∧ e = .deusActusPurus) ∨
      (r = .virtusParticipataInAnima ∧ ∃ s, e = .homo s)
  }
  intellectusAgensProprius := fun e => e
  memoriaInIntellectu := {
    simpliciter  := fun _ => False
    secundumQuid := fun r e => r = .conservatioSpecierumIntelligibilium ∧ ∃ s, e = .homo s
  }
  finisIntellectualis := fun f =>
    match f with
    | .intellectusSpeculativus => .contemplatioVeri
    | .intellectusPracticus    => .ordinatioAdOpus
    | _                        => .nonIntellectivus
  notitiaPrincipiorum := fun f =>
    match f with
    | .synderesis => { quoadSe := petrusViator.graceAndHabits.synderesis = true,
                       quoadNos := paulusViator.graceAndHabits.synderesis = true }
    | _           => { quoadSe := True, quoadNos := False }
  applicatScientiamAdActum := fun f e sc =>
    f = .conscientia ∧ (∃ s, e = .homo s) ∧ sc = .recta

  -- Question 80 & 81
  estPotentiaCognitiva := fun f =>
    match f with
    | .intellectusPossibilis | .intellectusAgens | .memoriaIntellectiva
    | .ratio | .ratioSuperior | .ratioInferior
    | .intellectusSpeculativus | .intellectusPracticus => True
    | _ => False
  sequiturApprehensionemEtTenditInRem := fun f =>
    match f with
    | .appetitusAnimalis | .appetitusSensitivus | .sensualitas
    | .concupiscibilis | .irascibilis | .voluntas | .liberumArbitrium => True
    | _ => False
  obiectumFormaleAppetitus := fun f =>
    match f with
    | .voluntas | .liberumArbitrium               => .bonumUniversaleIntelligibile
    | .appetitusSensitivus | .concupiscibilis     => .bonumSensibileSimpliciter
    | .irascibilis                                => .bonumSensibileArduum
    | _                                           => .nonAppetitivum
  obedientiaSensitivaRationi := {
    simpliciter  := fun f => f = .concupiscibilis ∨ f = .irascibilis
    secundumQuid := fun r f => r = .resistentiaPropria ∧ (f = .concupiscibilis ∨ f = .irascibilis)
  }
  imperiumRationis := fun _ => .politicusEtRegalis
  imperiumSubCosmologia := fun _ _ => .politicusEtRegalis

  -- Question 82 & 83
  necessitasVoluntatis := fun g => g = .naturalisFinis ∨ g = .exSuppositioneFinis
  necessarioConnexumBeatitudini := fun b => b = .deusActusPurus
  voluntasAdhaeretExNecessitate := fun _ b => b = .deusActusPurus
  eminentiaVoluntatisSupraIntellect := {
    simpliciter  := fun _ => False
    secundumQuid := fun r e => r = .comparatioAdObiectumSuperiusUtDeus ∧ ∃ s, e = .homo s
  }
  movetPotentiam := fun a b m =>
    (a = .intellectusPossibilis ∧ b = .voluntas ∧ m = .perModumFinisEtSpecificationis) ∨
    (a = .voluntas ∧ b = .intellectusPossibilis ∧ m = .perModumAgentisEtExercitii)
  divisioIrascConcInVoluntate := {
    simpliciter  := fun _ => False
    secundumQuid := fun r e => r = .metaphoriceDictum ∧ ∃ s, e = .homo s
  }
  modusIudiciiEntis := fun e =>
    match e with
    | .homo _ | .angelusMichael | .deusActusPurus => .iudiciumRationisCollativum
    | .animalIrrationaleBrutum                    => .iudiciumNaturaleInstinctus
    | _                                           => .sineIudicioNatura
  habetLiberumArbitrium := fun e =>
    match e with
    | .homo _ | .angelusMichael | .deusActusPurus => True
    | _                                           => False
  actusPropriusFaciei := fun f =>
    match f with
    | .intellectusPossibilis => .apprehendereSimpliciter
    | .intellectusAgens      => .abstrahereSpecies
    | .ratio                 => .discurrereEtConsiliari
    | .voluntas              => .velleFinemSimpliciter
    | .liberumArbitrium      => .eligereMediaPraesuppositoConsilio
    | .conscientia           => .applicareScientiamConscientiae
    | _                      => .appetereSensibiliter

  -- ActionCorridor projections
  proiectioCorridor := fun f =>
    match f with
    | .intellectusSpeculativus          => some .intellectusSpeculativus
    | .intellectusPracticus | .ratio    => some .ratioPractica
    | .voluntas | .liberumArbitrium     => some .voluntas
    | .irascibilis                      => some .irascibilis
    | .concupiscibilis                  => some .concupiscibilis
    | _                                 => none
  habitusCorridor := fun e f =>
    match e with
    | .homo s =>
        if s.personId == petrusViator.personId then
          { subiectum       := e
            facultas        := f
            ratioFormalis   := omega0HabitusCaritas.ratioFormalis
            origo           := omega0HabitusCaritas.origo
            medium          := omega0HabitusCaritas.medium
            habetCaritatem  := omega0HabitusCaritas.habetCaritatem
            habetPrudentiam := omega0HabitusCaritas.habetPrudentiam }
        else
          { subiectum       := e
            facultas        := f
            ratioFormalis   := omega0HabitusIustitiaAcquisitaSineCaritate.ratioFormalis
            origo           := omega0HabitusIustitiaAcquisitaSineCaritate.origo
            medium          := omega0HabitusIustitiaAcquisitaSineCaritate.medium
            habetCaritatem  := omega0HabitusIustitiaAcquisitaSineCaritate.habetCaritatem
            habetPrudentiam := omega0HabitusIustitiaAcquisitaSineCaritate.habetPrudentiam }
    | _ =>
        { subiectum       := e
          facultas        := f
          ratioFormalis   := ⟨"habitusInanimatus"⟩
          origo           := .acquisitusPerActus
          medium          := .mediumRationis
          habetCaritatem  := false
          habetPrudentiam := false }
  actusElectionisCorridor := fun e sc seq ob =>
    { agens                := e
      genus                := omega0ActusDefensioLicita.genus
      obiectumExterius     := ob
      finisOperantis       := .beatitudoEtRectitudoRationis
      qualObiecti          := match ob with
                              | .opusRectumOrdinatumRationi => omega0ActusDefensioLicita.qualObiecti
                              | .opusMalumExObiecto         => omega0ActusMendaciumOfficiosum.qualObiecti
      qualCircumstantiae   := omega0ActusDefensioLicita.qualCircumstantiae
      qualFinis            := omega0ActusDefensioLicita.qualFinis
      modusEffectus        := omega0ActusContraConscientiamErroneam.modusEffectus
      conscientia          := sc
      sequiturConscientiam := seq
      proportioDebita      := omega0ActusDefensioLicita.proportioDebita }

/-- Grounding lemma: `witnessState` carries `omega0Ontologia` and `omega0OrdoModalis` over `EntitasUniversi`. -/
theorem witnessState_uses_omega0 :
    witnessState.ontologia = omega0Ontologia ∧
    witnessState.ordoModalis = omega0OrdoModalis ∧
    witnessState.animaHumana ≠ witnessState.animaHumanaAltera :=
  ⟨rfl, rfl, witness_non_trivial_domain.2.1⟩

/--
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "Voluntas", "LiberumArbitrium", "Simpliciter", "SecundumQuid", "Conscientia", "Habitus"]
@english_summary "Proves that the Ω₀-grounded witnessState jointly satisfies ImplicitPremisesActive, DisputatioWellFormed (including non-bijective I.q82.a5), ActionCorridor couplings, and all 27 doctrinal theses of ST I, qq. 79-83."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction,
    ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ _ _ => rfl, fun _ _ => rfl⟩,
    ?_, ?_, ?_, ?_, ?_⟩
  · -- CoreQ79_DePotentiisIntellectivis
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, witness_non_trivial_domain.2.1,
        omega0_non_trivial_natural_entitates.2, rfl, (by intro h; cases h), rfl⟩
    · exact ⟨id, id, (by rintro ⟨h, _⟩; cases h), ⟨rfl, by intro h; cases h⟩,
        (by intro h; cases h), (by intro h; exact h rfl)⟩
    · refine ⟨trivial, rfl, ?_⟩
      intro ph hph
      exact ⟨.habitusQualitasInhaerens, rfl, ⟨petrusViator, rfl⟩, hph, rfl⟩
    · exact ⟨id, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, petrusViator, rfl⟩, rfl⟩
    · exact ⟨witness_non_trivial_domain.2.1, by intro h; cases h⟩
    · exact ⟨id, (by rintro ⟨h, _⟩; cases h), ⟨rfl, petrusViator, rfl⟩⟩
    · refine ⟨Or.inr (Or.inl ⟨rfl, rfl⟩), (by intro h; cases h), ?_⟩
      rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h
    · refine ⟨Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))), (by intro h; cases h), ?_, (by decide), rfl, rfl⟩
      rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h
    · refine ⟨Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))))), (by intro h; cases h), ?_, (by decide)⟩
      rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h
    · refine ⟨rfl, (by decide), ?_, rfl⟩
      rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h
    · refine ⟨rfl, rfl, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))))))),
        (by intro h; cases h), ?_, (by decide), rfl, rfl⟩
      rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h
    · exact ⟨rfl, (by decide), rfl, rfl, rfl, trivial, id, rfl, rfl, rfl, rfl⟩
    · refine ⟨rfl, (by decide), (by decide), rfl, rfl, ⟨rfl, ⟨petrusViator, rfl⟩, rfl⟩, ?_⟩
      intro x sc seq ob
      cases ob <;> exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- CoreQ80_DePotentiisAppetitivis
    refine ⟨⟨rfl, trivial, trivial, trivial, id, id⟩,
      ⟨?_, (by intro h; cases h), Or.inl ⟨rfl, rfl⟩, rfl, rfl, rfl⟩⟩
    rintro (h | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩) <;>
      first | (cases h; done) | cases h'
  · -- CoreQ81_DeSensualitate
    refine ⟨⟨trivial, id, rfl,
        Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))))))))⟩,
      ⟨?_, (by intro h; cases h), Or.inr ⟨rfl, rfl⟩, rfl, rfl, rfl, rfl, rfl, rfl⟩,
      ⟨Or.inl rfl, Or.inr rfl, ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩,
        rfl, rfl, fun _ => ⟨rfl, rfl⟩⟩⟩
    rintro (h | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩) <;> cases h
  · -- CoreQ82_DeVoluntate
    refine ⟨⟨?_, Or.inl rfl, Or.inr rfl, rfl, (fun _ => Iff.rfl), rfl⟩,
      ⟨(by intro h; cases h), id⟩,
      ⟨id, (by rintro ⟨h, _⟩; cases h), (by rintro ⟨h, _⟩; cases h), ⟨rfl, petrusViator, rfl⟩⟩,
      ⟨Or.inl ⟨rfl, rfl, rfl⟩, Or.inr ⟨rfl, rfl, rfl⟩, ?_⟩,
      ⟨id, ⟨rfl, petrusViator, rfl⟩⟩⟩
    · rintro (h | h) <;> cases h
    · rintro (⟨h, _⟩ | ⟨_, _, h⟩) <;> cases h
  · -- CoreQ83_DeLiberoArbitrio
    refine ⟨⟨trivial, trivial, rfl, id, rfl, id, rfl⟩,
      ⟨rfl, (by decide), (by decide)⟩,
      ⟨id, rfl, rfl, rfl⟩,
      ⟨Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))))))))))),
        (by intro h; cases h), ?_, (by decide), rfl⟩⟩
    rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h

/-- Corollary: `witnessState` certifies physics invariance of `I.q81.a3` and `ActionCorridor`
    conscience/choice theorems over `Ω₀`. -/
theorem witness_corridor_and_phys_invariance :
    witnessState.imperiumSubCosmologia AristotelianPtolemaicCosmology .irascibilis = .politicusEtRegalis ∧
    witnessState.imperiumSubCosmologia ModernDetachedCosmology .irascibilis = .politicusEtRegalis ∧
    estActusBonusSimpliciter
      (witnessState.actusElectionisCorridor witnessState.animaHumana .recta true .opusRectumOrdinatumRationi) ∧
    estActusMalusSimpliciter
      (witnessState.actusElectionisCorridor witnessState.animaHumanaAltera .erroneaInvincibilis false .opusRectumOrdinatumRationi) := by
  have hPhys := thm_I_q81_a3_phys_invariant witnessState witness_satisfies_body
  have h83 := thm_I_q83_a1 witnessState witness_satisfies_body
  have h79 := thm_I_q79_a13 witnessState witness_satisfies_body
  exact ⟨hPhys.2.2.1, hPhys.2.2.2, h83.2.2.2.2.2.2.2.1, h79.2.2.2.2.2.1.1⟩

end FormalSumma.Models.I_Q79_Q83_DeHomineModel
