import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q79_Q83_DeHomine

/-!
@provenance st_id="I.q79.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaActiva", "Synderesis", "Conscientia", "Irascibilis", "Concupiscibilis", "Imperium", "Voluntas", "LiberumArbitrium", "Simpliciter", "SecundumQuid", "Essentia", "ActusHumanus"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP structural mutant suite for ST I, qq. 79-83 (I_Q79_Q83_DeHomine), grounded directly in Ω₀ (EntitasUniversi, omega0Ontologia, omega0OrdoModalis, petrusViator, paulusViator, animalIrrationaleBrutum, corpusNaturaleLapideum) with zero *Model import and zero single bare-Prop flips. All 9 dual-proven mutants construct genuine structural countermodels overriding DistinctioReEtRatione, OrdoModalis, QualifiedPred, ActusCorridorSpec, FacultasCorridor projections, domain functions/relations, and Option Disputatio maps."
-/

namespace FormalSumma.Mutants.I_Q79_Q83_DeHomineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q79_Q83_DeHomine
open FormalSumma.Adjudicated.I_Q79_Q83_DeHomine

/-- Modal collapse operator equating `necessariumAbsolute` with truth (`I.q82.a1-a2` necessitarian mutant). -/
private def collapsedOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Self-contained `Ω₀`-grounded baseline state for structural countermodel construction (zero `*Model` import). -/
private def counterfeitBaseState : I_Q79_Q83_DeHomineState EntitasUniversi where
  ip := defaultIP
  ontologia := omega0Ontologia
  ordoModalis := omega0OrdoModalis
  distinctioFacierum := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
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

  intellectusEstEssentiaIpsius := fun e => e = .deusActusPurus
  statusInAnima := fun f =>
    match f with
    | .intelligentia | .conscientia => .actus
    | .synderesis                   => .habitusNaturalis
    | _                             => .potentia
  estPotentiaDistincta := fun _ _ => False
  ratioPotentiae := fun _ => ⟨"ratioBase"⟩
  passivitasIntellectus := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  inPotentiaAdIntelligibilia := fun e => e ≠ .deusActusPurus
  estResMaterialisPotentiaIntellig := fun e => omega0Ontologia.materiaPrima e
  estPhantasmaSensibile := fun e => e = .albedoInhaerens
  estSpeciesIntelligibilisActu := fun e => e = .habitusQualitasInhaerens
  abstrahitSpeciemExPhantasmate := fun _ ph sp => ph = .albedoInhaerens ∧ sp = .habitusQualitasInhaerens
  intellectusAgensIntrinsicus := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  intellectusAgensProprius := fun e => e
  memoriaInIntellectu := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  finisIntellectualis := fun f =>
    match f with
    | .intellectusSpeculativus => .contemplatioVeri
    | .intellectusPracticus    => .ordinatioAdOpus
    | _                        => .nonIntellectivus
  notitiaPrincipiorum := fun _ => { quoadSe := True, quoadNos := False }
  applicatScientiamAdActum := fun f _ sc => f = .conscientia ∧ sc = .recta
  estPotentiaCognitiva := fun _ => False
  sequiturApprehensionemEtTenditInRem := fun _ => True
  obiectumFormaleAppetitus := fun _ => .bonumUniversaleIntelligibile
  obedientiaSensitivaRationi := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  imperiumRationis := fun _ => .politicusEtRegalis
  imperiumSubCosmologia := fun _ _ => .politicusEtRegalis
  necessitasVoluntatis := fun g => g = .naturalisFinis
  necessarioConnexumBeatitudini := fun b => b = .deusActusPurus
  voluntasAdhaeretExNecessitate := fun _ b => b = .deusActusPurus
  eminentiaVoluntatisSupraIntellect := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  movetPotentiam := fun _ _ _ => False
  divisioIrascConcInVoluntate := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  modusIudiciiEntis := fun e =>
    match e with
    | .homo _                   => .iudiciumRationisCollativum
    | .animalIrrationaleBrutum  => .iudiciumNaturaleInstinctus
    | _                         => .sineIudicioNatura
  habetLiberumArbitrium := fun e =>
    match e with
    | .homo _ => True
    | _       => False
  actusPropriusFaciei := fun _ => .velleFinemSimpliciter
  proiectioCorridor := fun f =>
    match f with
    | .intellectusSpeculativus       => some .intellectusSpeculativus
    | .intellectusPracticus | .ratio => some .ratioPractica
    | .voluntas | .liberumArbitrium  => some .voluntas
    | .irascibilis                   => some .irascibilis
    | .concupiscibilis               => some .concupiscibilis
    | _                              => none
  habitusCorridor := fun e f =>
    { subiectum       := e
      facultas        := f
      ratioFormalis   := ⟨"ratioBase"⟩
      origo           := .acquisitusPerActus
      medium          := .mediumRationis
      habetCaritatem  := false
      habetPrudentiam := false }
  actusElectionisCorridor := fun e sc seq ob =>
    { agens                := e
      genus                := .actusHumanus
      obiectumExterius     := ob
      finisOperantis       := .beatitudoEtRectitudoRationis
      qualObiecti          := match ob with
                              | .opusRectumOrdinatumRationi => .bonum
                              | .opusMalumExObiecto         => .malum
      qualCircumstantiae   := .bonum
      qualFinis            := .bonum
      modusEffectus        := .perSeIntentum
      conscientia          := sc
      sequiturConscientiam := seq
      proportioDebita      := true }

/-! ## Mutant 1: `OBJ_I_q79_a1_intellectus_est_essentia_animae` (`ST I, q. 79, a. 1`) -/

def OBJ_I_q79_a1_intellectus_est_essentia_animae {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  M.intellectusEstEssentiaIpsius M.animaHumana ∧
  M.statusInAnima .intellectusPossibilis = .essentiaAnimae

theorem OBJ_I_q79_a1_intellectus_est_essentia_animae_refuted :
    ∀ {U : Type} (M : I_Q79_Q83_DeHomineState U), RespondeoBody M →
      ¬ OBJ_I_q79_a1_intellectus_est_essentia_animae M := by
  intro U M hB hMut
  exact (thm_I_q79_a1 M hB).2.2.2.2.2.1 hMut.1

theorem OBJ_I_q79_a1_intellectus_est_essentia_animae_counterfeit_sat :
    ∃ M_counter : I_Q79_Q83_DeHomineState EntitasUniversi,
      OBJ_I_q79_a1_intellectus_est_essentia_animae M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q79_Q83_DeHomineState EntitasUniversi := { counterfeitBaseState with
    intellectusEstEssentiaIpsius := fun e => e = .deusActusPurus ∨ ∃ s, e = .homo s
    statusInAnima := fun _ => .essentiaAnimae
  }
  have hSat : OBJ_I_q79_a1_intellectus_est_essentia_animae M_counter :=
    ⟨Or.inr ⟨petrusViator, rfl⟩, rfl⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_I_q79_a1_intellectus_est_essentia_animae_refuted M_counter hB hSat⟩

/-! ## Mutant 2: `MUT_averroes_monopsychism` (`ST I, q. 79, a. 5`) -/

def MUT_averroes_monopsychism {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  M.intellectusAgensProprius M.animaHumana = M.intellectusAgensProprius M.animaHumanaAltera

theorem MUT_averroes_monopsychism_refuted :
    ∀ {U : Type} (M : I_Q79_Q83_DeHomineState U), RespondeoBody M → ¬ MUT_averroes_monopsychism M := by
  intro U M hB hMut
  exact (thm_I_q79_a5 M hB).2.1 hMut

theorem MUT_averroes_monopsychism_counterfeit_sat :
    ∃ M_counter : I_Q79_Q83_DeHomineState EntitasUniversi,
      MUT_averroes_monopsychism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q79_Q83_DeHomineState EntitasUniversi := { counterfeitBaseState with
    intellectusAgensProprius := fun _ => .angelusMichael
  }
  exact ⟨M_counter, rfl, fun hB => MUT_averroes_monopsychism_refuted M_counter hB rfl⟩

/-! ## Mutant 3: `OBJ_I_q79_a11_speculativus_practicus_potentiae_distinctae` (`ST I, q. 79, a. 11`) -/

def OBJ_I_q79_a11_speculativus_practicus_potentiae_distinctae {U : Type}
    (M : I_Q79_Q83_DeHomineState U) : Prop :=
  ¬ M.distinctioFacierum.idemRe .intellectusSpeculativus .intellectusPracticus ∧
  M.estPotentiaDistincta .intellectusSpeculativus .intellectusPracticus

theorem OBJ_I_q79_a11_speculativus_practicus_potentiae_distinctae_refuted :
    ∀ {U : Type} (M : I_Q79_Q83_DeHomineState U), RespondeoBody M →
      ¬ OBJ_I_q79_a11_speculativus_practicus_potentiae_distinctae M := by
  intro U M hB hMut
  exact hMut.1 (thm_I_q79_a11 M hB).2.2.1

theorem OBJ_I_q79_a11_speculativus_practicus_potentiae_distinctae_counterfeit_sat :
    ∃ M_counter : I_Q79_Q83_DeHomineState EntitasUniversi,
      OBJ_I_q79_a11_speculativus_practicus_potentiae_distinctae M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q79_Q83_DeHomineState EntitasUniversi := { counterfeitBaseState with
    estPotentiaDistincta := fun a b => a = .intellectusSpeculativus ∧ b = .intellectusPracticus
  }
  have hSat : OBJ_I_q79_a11_speculativus_practicus_potentiae_distinctae M_counter :=
    ⟨(by intro h; cases h), ⟨rfl, rfl⟩⟩
  exact ⟨M_counter, hSat,
    fun hB => OBJ_I_q79_a11_speculativus_practicus_potentiae_distinctae_refuted M_counter hB hSat⟩

/-! ## Mutant 4: `OBJ_I_q79_a12_synderesis_est_potentia_corridor` (`ST I, q. 79, a. 12`) -/

def OBJ_I_q79_a12_synderesis_est_potentia_corridor {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  M.statusInAnima .synderesis = .potentia ∧
  M.proiectioCorridor .synderesis = some .ratioPractica

theorem OBJ_I_q79_a12_synderesis_est_potentia_corridor_refuted :
    ∀ {U : Type} (M : I_Q79_Q83_DeHomineState U), RespondeoBody M →
      ¬ OBJ_I_q79_a12_synderesis_est_potentia_corridor M := by
  intro U M hB hMut
  exact (thm_I_q79_a12 M hB).2.1 hMut.1

theorem OBJ_I_q79_a12_synderesis_est_potentia_corridor_counterfeit_sat :
    ∃ M_counter : I_Q79_Q83_DeHomineState EntitasUniversi,
      OBJ_I_q79_a12_synderesis_est_potentia_corridor M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q79_Q83_DeHomineState EntitasUniversi := { counterfeitBaseState with
    statusInAnima := fun _ => .potentia
    proiectioCorridor := fun _ => some .ratioPractica
  }
  have hSat : OBJ_I_q79_a12_synderesis_est_potentia_corridor M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hSat,
    fun hB => OBJ_I_q79_a12_synderesis_est_potentia_corridor_refuted M_counter hB hSat⟩

/-! ## Mutant 5: `OBJ_I_q79_a13_contra_conscientiam_bonus` (`ST I, q. 79, a. 13` + `ActionCorridor`) -/

def OBJ_I_q79_a13_contra_conscientiam_bonus {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  estActusBonusSimpliciter
    (M.actusElectionisCorridor M.animaHumanaAltera .erroneaInvincibilis false .opusRectumOrdinatumRationi)

theorem OBJ_I_q79_a13_contra_conscientiam_bonus_refuted :
    ∀ {U : Type} (M : I_Q79_Q83_DeHomineState U), RespondeoBody M →
      ¬ OBJ_I_q79_a13_contra_conscientiam_bonus M := by
  intro U M hB hMut
  exact (thm_I_q79_a13 M hB).2.2.2.2.2.1.2 hMut

theorem OBJ_I_q79_a13_contra_conscientiam_bonus_counterfeit_sat :
    ∃ M_counter : I_Q79_Q83_DeHomineState EntitasUniversi,
      OBJ_I_q79_a13_contra_conscientiam_bonus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q79_Q83_DeHomineState EntitasUniversi := { counterfeitBaseState with
    actusElectionisCorridor := fun e sc _ ob =>
      { agens                := e
        genus                := .actusHumanus
        obiectumExterius     := ob
        finisOperantis       := .beatitudoEtRectitudoRationis
        qualObiecti          := .bonum
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := sc
        sequiturConscientiam := true
        proportioDebita      := true }
  }
  have hSat : OBJ_I_q79_a13_contra_conscientiam_bonus M_counter :=
    ⟨rfl, by decide, by decide, rfl, rfl, Or.inr rfl⟩
  exact ⟨M_counter, hSat,
    fun hB => OBJ_I_q79_a13_contra_conscientiam_bonus_refuted M_counter hB hSat⟩

/-! ## Mutant 6: `OBJ_I_q81_a3_imperium_despoticum` (`ST I, q. 81, a. 3`) -/

def OBJ_I_q81_a3_imperium_despoticum {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  M.imperiumRationis .irascibilis = .despoticus ∧
  M.imperiumSubCosmologia ModernDetachedCosmology .irascibilis = .despoticus

theorem OBJ_I_q81_a3_imperium_despoticum_refuted :
    ∀ {U : Type} (M : I_Q79_Q83_DeHomineState U), RespondeoBody M →
      ¬ OBJ_I_q81_a3_imperium_despoticum M := by
  intro U M hB hMut
  exact (thm_I_q81_a3 M hB).2.2.2.2.2.2.1 hMut.1

theorem OBJ_I_q81_a3_imperium_despoticum_counterfeit_sat :
    ∃ M_counter : I_Q79_Q83_DeHomineState EntitasUniversi,
      OBJ_I_q81_a3_imperium_despoticum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q79_Q83_DeHomineState EntitasUniversi := { counterfeitBaseState with
    imperiumRationis := fun _ => .despoticus
    imperiumSubCosmologia := fun _ _ => .despoticus
  }
  have hSat : OBJ_I_q81_a3_imperium_despoticum M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_I_q81_a3_imperium_despoticum_refuted M_counter hB hSat⟩

/-! ## Mutant 7: `MUT_necessitarianism_voluntatis_modal_collapse` (`ST I, q. 82, aa. 1-2`) -/

def MUT_necessitarianism_voluntatis_modal_collapse {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens ∧
  M.ordoModalis.necessariumAbsolute
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens)

theorem MUT_necessitarianism_voluntatis_modal_collapse_refuted :
    ∀ {U : Type} (M : I_Q79_Q83_DeHomineState U), RespondeoBody M →
      ¬ MUT_necessitarianism_voluntatis_modal_collapse M := by
  intro U M hB hMut
  exact (thm_I_q82_a2 M hB).2.2.1 hMut.2

theorem MUT_necessitarianism_voluntatis_modal_collapse_counterfeit_sat :
    ∃ M_counter : I_Q79_Q83_DeHomineState EntitasUniversi,
      MUT_necessitarianism_voluntatis_modal_collapse M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q79_Q83_DeHomineState EntitasUniversi := { counterfeitBaseState with
    ordoModalis := collapsedOrdoModalis
    voluntasAdhaeretExNecessitate := fun _ _ => True
  }
  have hSat : MUT_necessitarianism_voluntatis_modal_collapse M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hSat,
    fun hB => MUT_necessitarianism_voluntatis_modal_collapse_refuted M_counter hB hSat⟩

/-! ## Mutant 8: `MUT_voluntarism_eminentia_simpliciter` (`ST I, q. 82, a. 3`) -/

def MUT_voluntarism_eminentia_simpliciter {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  M.eminentiaVoluntatisSupraIntellect.simpliciter M.animaHumana

theorem MUT_voluntarism_eminentia_simpliciter_refuted :
    ∀ {U : Type} (M : I_Q79_Q83_DeHomineState U), RespondeoBody M →
      ¬ MUT_voluntarism_eminentia_simpliciter M := by
  intro U M hB hMut
  exact (thm_I_q82_a3 M hB).1.1 hMut

theorem MUT_voluntarism_eminentia_simpliciter_counterfeit_sat :
    ∃ M_counter : I_Q79_Q83_DeHomineState EntitasUniversi,
      MUT_voluntarism_eminentia_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q79_Q83_DeHomineState EntitasUniversi := { counterfeitBaseState with
    eminentiaVoluntatisSupraIntellect := {
      simpliciter  := fun e => e = .homo petrusViator
      secundumQuid := fun _ _ => False
    }
  }
  exact ⟨M_counter, rfl, fun hB => MUT_voluntarism_eminentia_simpliciter_refuted M_counter hB rfl⟩

/-! ## Mutant 9: `OBJ_I_q82_a5_et_q83_a1_nonBijectiveEtBrutumLiberum` (`ST I, q. 82, a. 5` & `q. 83, a. 1`) -/

def OBJ_I_q82_a5_et_q83_a1_nonBijectiveEtBrutumLiberum {U : Type}
    (M : I_Q79_Q83_DeHomineState U) : Prop :=
  M.disputatioEdge .I_q82_a5 3 3 = some .refutedPremise ∧
  M.habetLiberumArbitrium M.animalBrutum ∧
  M.modusIudiciiEntis M.animalBrutum = .iudiciumRationisCollativum

theorem OBJ_I_q82_a5_et_q83_a1_nonBijectiveEtBrutumLiberum_refuted :
    ∀ {U : Type} (M : I_Q79_Q83_DeHomineState U), RespondeoBody M →
      ¬ OBJ_I_q82_a5_et_q83_a1_nonBijectiveEtBrutumLiberum M := by
  intro U M hB hMut
  have hNone := (thm_I_q82_a5 M hB).2.2.2.2.2.2.2.2.1
  have hEq := hNone.symm.trans hMut.1
  cases hEq

theorem OBJ_I_q82_a5_et_q83_a1_nonBijectiveEtBrutumLiberum_counterfeit_sat :
    ∃ M_counter : I_Q79_Q83_DeHomineState EntitasUniversi,
      OBJ_I_q82_a5_et_q83_a1_nonBijectiveEtBrutumLiberum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q79_Q83_DeHomineState EntitasUniversi := { counterfeitBaseState with
    disputatioEdge := fun a r o =>
      if a == .I_q82_a5 && r == 3 && o == 3 then some .refutedPremise
      else canonDisputatioEdge a r o
    habetLiberumArbitrium := fun _ => True
    modusIudiciiEntis := fun _ => .iudiciumRationisCollativum
  }
  have hSat : OBJ_I_q82_a5_et_q83_a1_nonBijectiveEtBrutumLiberum M_counter := ⟨rfl, trivial, rfl⟩
  exact ⟨M_counter, hSat,
    fun hB => OBJ_I_q82_a5_et_q83_a1_nonBijectiveEtBrutumLiberum_refuted M_counter hB hSat⟩

end FormalSumma.Mutants.I_Q79_Q83_DeHomineMutants
