import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q79_Q83_DeHomine

/-!
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaActiva", "Synderesis", "Irascibilis", "Concupiscibilis", "Imperium", "Voluntas", "LiberumArbitrium", "Simpliciter", "SecundumQuid", "Essentia"]
@english_summary "Adversarial objection and historical counter-position mutants for ST I, qq. 79-83 (I_Q79_Q83_DeHomine), covering I.q79.a1, I.q79.a5 (Averroistic monopsychism), I.q79.a12 (synderesis), I.q81.a3 (despotic rule), I.q82.a2 (necessitarianism), I.q82.a3 (voluntarism), I.q82.a5 (non-bijective Disputatio collapse), and I.q83.a1 (denial of free-will). Each mutant is proved refuted by RespondeoBody and counterfeit-satisfiable against ¬RespondeoBody without importing any model witness."
-/

namespace FormalSumma.Mutants.I_Q79_Q83_DeHomineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q79_Q83_DeHomine
open FormalSumma.Adjudicated.I_Q79_Q83_DeHomine

/-- Minimal baseline modal order for constructing counterfeit mutant witnesses over `Ω₀`. -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Minimal baseline real/conceptual distinction relation for counterfeit mutant states. -/
private def counterfeitDistinctio : DistinctioReEtRatione FaciesPotentiae where
  idemRe          := fun a b => a = b
  differensRatione := fun a b => a ≠ b

/-- Minimal `Ω₀`-grounded carrier record from which each mutant flips its targeted field(s). -/
private def counterfeitBaseState : I_Q79_Q83_DeHomineState where
  ip := suspendedIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := counterfeitOrdoModalis
  distinctioFacierum := counterfeitDistinctio
  deus := .deusActusPurus
  animaHumana := .homo petrusViator
  animaHumanaAltera := .homo paulusViator
  animalBrutum := .panisSubstantia
  intellectusAgensProprius := fun e => e
  statusInAnima := fun _ => .habitusNaturalis
  estPotentiaDistincta := fun _ _ => False
  ratioPotentiae := fun _ => ⟨"counterfeit"⟩
  passivitasIntellectus := {
    simpliciter  := fun _ => False
    secundumQuid := fun _ _ => False
  }
  intellectusAgensIntrinsicus := {
    simpliciter  := fun _ => False
    secundumQuid := fun _ _ => False
  }
  memoriaInIntellectu := {
    simpliciter  := fun _ => False
    secundumQuid := fun _ _ => False
  }
  obedientiaSensitivaRationi := {
    simpliciter  := fun _ => False
    secundumQuid := fun _ _ => False
  }
  eminentiaVoluntatisSupraIntellect := {
    simpliciter  := fun _ => False
    secundumQuid := fun _ _ => False
  }
  divisioIrascConcInVoluntate := {
    simpliciter  := fun _ => False
    secundumQuid := fun _ _ => False
  }
  imperiumRationis := fun _ => .politicusEtRegalis
  necessitasVoluntatis := fun _ => False
  movetPotentiam := fun _ _ _ => False
  modusIudiciiHominis := .iudiciumRationisCollativum
  modusIudiciiAnimalis := .iudiciumNaturaleInstinctus
  genusActusElectionis := GenusActus.actusHumanus
  hasObjection := fun _ _ => False
  hasSedContra := fun _ _ => False
  hasReply := fun _ _ => False
  replyResolves := fun _ _ _ _ => False
  directRespondeoResolves := fun _ _ => False
  inDeoIntellectusEstEssentia := False
  inAnimaIntellectusEstEssentia := False
  intellectusPossibilisInPotentiaAdIntellig := False
  resMaterialesInPotentiaIntelligibiles := False
  habetIntellectumAgentem := False
  abstractioExPhantasmatibus := False
  intellectusAgensUnusOmnium := False
  memoriaInIntellectuConservatSpecies := False
  memoriaIntellectivaApprehenditPraeteritum := False
  speculativusOrdinaturAdVerum := False
  practicusOrdinaturAdOpus := False
  synderesisPrincipiaPracticaNaturalia := False
  conscientiaApplicatScientiamAdActum := False
  appetitusElicitusSequiturApprehensionem := False
  appetitusTenditInRemInSe := False
  appetitusEstPotentiaCognitiva := False
  bonumSensibileObiectumAppetitusSensitivi := False
  bonumUniversaleObiectumVoluntatis := False
  sensualitasAppetitivaTantum := False
  sensualitasEstPotentiaCognitiva := False
  bonumSensibileObiectumConcupiscibilis := False
  bonumArduumObiectumIrascibilis := False
  obedientiaCorporalisExigeOrganum := fun _ => False
  voluntasVultFinemUltimumExNecessitate := False
  necessitasFinisExSuppositione := False
  voluntasVultOmniaExNecessitate := False
  bonumParticulareSineConnexioneNecessaria := False
  bonumParticulareNecessitateAbsoluta := False
  homoHabetLiberumArbitrium := True
  animalBrutumHabetLiberumArbitrium := False
  liberumArbitriumEssentialiterAppetitivum := False
  liberumArbitriumEstCognitivum := False
  liberumArbitriumPraesupponitConsilium := False
  electioActusPropriusLiberiArbitrii := False

/-! ## Mutant 1: `OBJ_I_q79_a1_intellectus_est_essentia_animae` (`ST I, q. 79, a. 1`) -/

/-- Objection mutant identifying the human intellect with the very essence of the soul. -/
def OBJ_I_q79_a1_intellectus_est_essentia_animae (M : I_Q79_Q83_DeHomineState) : Prop :=
  M.inAnimaIntellectusEstEssentia

theorem OBJ_I_q79_a1_intellectus_est_essentia_animae_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M →
      ¬ OBJ_I_q79_a1_intellectus_est_essentia_animae M := by
  intro M hB hMut
  exact (thm_I_q79_a1 M hB).2.2.1 hMut

theorem OBJ_I_q79_a1_intellectus_est_essentia_animae_counterfeit_sat :
    ∃ M_counter, OBJ_I_q79_a1_intellectus_est_essentia_animae M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with inAnimaIntellectusEstEssentia := omega0Ontologia.esseIdemCumEssentia .deusActusPurus },
    rfl, ?_⟩
  intro hB
  exact OBJ_I_q79_a1_intellectus_est_essentia_animae_refuted _ hB rfl

/-! ## Mutant 2: `MUT_averroes_monopsychism` (`ST I, q. 79, a. 5`) -/

/-- Historical counter-position (Averroistic monopsychism): one active intellect for all humans. -/
def MUT_averroes_monopsychism (M : I_Q79_Q83_DeHomineState) : Prop :=
  M.intellectusAgensUnusOmnium

theorem MUT_averroes_monopsychism_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M →
      ¬ MUT_averroes_monopsychism M := by
  intro M hB hMut
  exact (thm_I_q79_a5 M hB).2.1 hMut

theorem MUT_averroes_monopsychism_counterfeit_sat :
    ∃ M_counter, MUT_averroes_monopsychism M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with intellectusAgensUnusOmnium := petrusViator.statusViae = .inVia },
    rfl, ?_⟩
  intro hB
  exact MUT_averroes_monopsychism_refuted _ hB rfl

/-! ## Mutant 3: `OBJ_I_q79_a12_synderesis_est_potentia` (`ST I, q. 79, a. 12`) -/

/-- Objection mutant classifying `synderesis` as an operative power rather than a natural habit. -/
def OBJ_I_q79_a12_synderesis_est_potentia (M : I_Q79_Q83_DeHomineState) : Prop :=
  M.statusInAnima .synderesis = .potentia

theorem OBJ_I_q79_a12_synderesis_est_potentia_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M →
      ¬ OBJ_I_q79_a12_synderesis_est_potentia M := by
  intro M hB hMut
  exact (thm_I_q79_a12 M hB).2.1 hMut

theorem OBJ_I_q79_a12_synderesis_est_potentia_counterfeit_sat :
    ∃ M_counter, OBJ_I_q79_a12_synderesis_est_potentia M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with statusInAnima := fun _ => .potentia }, rfl, ?_⟩
  intro hB
  exact OBJ_I_q79_a12_synderesis_est_potentia_refuted _ hB rfl

/-! ## Mutant 4: `OBJ_I_q81_a3_imperium_despoticum` (`ST I, q. 81, a. 3`) -/

/-- Objection mutant asserting despotic (rather than politic and royal) rule of reason over the irascible appetite. -/
def OBJ_I_q81_a3_imperium_despoticum (M : I_Q79_Q83_DeHomineState) : Prop :=
  M.imperiumRationis .irascibilis = .despoticus

theorem OBJ_I_q81_a3_imperium_despoticum_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M →
      ¬ OBJ_I_q81_a3_imperium_despoticum M := by
  intro M hB hMut
  exact (thm_I_q81_a3 M hB).2.2.2.2.2.2.2.1 hMut

theorem OBJ_I_q81_a3_imperium_despoticum_counterfeit_sat :
    ∃ M_counter, OBJ_I_q81_a3_imperium_despoticum M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with imperiumRationis := fun _ => .despoticus }, rfl, ?_⟩
  intro hB
  exact OBJ_I_q81_a3_imperium_despoticum_refuted _ hB rfl

/-! ## Mutant 5: `MUT_necessitarianism_voluntatis` (`ST I, q. 82, a. 2`) -/

/-- Historical counter-position (hard determinism): the will wills everything by necessity. -/
def MUT_necessitarianism_voluntatis (M : I_Q79_Q83_DeHomineState) : Prop :=
  M.voluntasVultOmniaExNecessitate

theorem MUT_necessitarianism_voluntatis_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M →
      ¬ MUT_necessitarianism_voluntatis M := by
  intro M hB hMut
  exact (thm_I_q82_a2 M hB).1 hMut

theorem MUT_necessitarianism_voluntatis_counterfeit_sat :
    ∃ M_counter, MUT_necessitarianism_voluntatis M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with voluntasVultOmniaExNecessitate := omega0Ontologia.habetPotentiamPass (.homo petrusViator) },
    (by simp [MUT_necessitarianism_voluntatis, omega0Ontologia]), ?_⟩
  intro hB
  exact MUT_necessitarianism_voluntatis_refuted _ hB (by simp [MUT_necessitarianism_voluntatis, omega0Ontologia])

/-! ## Mutant 6: `MUT_voluntarism_eminentia_simpliciter` (`ST I, q. 82, a. 3`) -/

/-- Historical counter-position (voluntarism): the will is higher than the intellect `simpliciter`. -/
def MUT_voluntarism_eminentia_simpliciter (M : I_Q79_Q83_DeHomineState) : Prop :=
  M.eminentiaVoluntatisSupraIntellect.simpliciter M.animaHumana

theorem MUT_voluntarism_eminentia_simpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M →
      ¬ MUT_voluntarism_eminentia_simpliciter M := by
  intro M hB hMut
  exact (thm_I_q82_a3 M hB).1 hMut

theorem MUT_voluntarism_eminentia_simpliciter_counterfeit_sat :
    ∃ M_counter, MUT_voluntarism_eminentia_simpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with
      eminentiaVoluntatisSupraIntellect := {
        simpliciter  := fun e => e = .homo petrusViator
        secundumQuid := fun _ _ => False } },
    rfl, ?_⟩
  intro hB
  exact MUT_voluntarism_eminentia_simpliciter_refuted _ hB rfl

/-! ## Mutant 7: `OBJ_I_q82_a5_non_bijective_collapse` (`ST I, q. 82, a. 5`) -/

/-- Structural *Disputatio* mutant asserting a spurious third reply node `res3` for `I.q82.a5`. -/
def OBJ_I_q82_a5_non_bijective_collapse (M : I_Q79_Q83_DeHomineState) : Prop :=
  M.hasReply .I_q82_a5 .res3

theorem OBJ_I_q82_a5_non_bijective_collapse_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M →
      ¬ OBJ_I_q82_a5_non_bijective_collapse M := by
  intro M hB hMut
  exact (thm_I_q82_a5 M hB).2.2.2.2.2.2.2.2.1 hMut

theorem OBJ_I_q82_a5_non_bijective_collapse_counterfeit_sat :
    ∃ M_counter, OBJ_I_q82_a5_non_bijective_collapse M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with hasReply := fun a r => a = .I_q82_a5 ∧ r = .res3 },
    ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact OBJ_I_q82_a5_non_bijective_collapse_refuted _ hB ⟨rfl, rfl⟩

/-! ## Mutant 8: `OBJ_I_q83_a1_homo_caret_libero_arbitrio` (`ST I, q. 83, a. 1`) -/

/-- Objection mutant denying that man possesses free-will (*liberum arbitrium*). -/
def OBJ_I_q83_a1_homo_caret_libero_arbitrio (M : I_Q79_Q83_DeHomineState) : Prop :=
  ¬ M.homoHabetLiberumArbitrium

theorem OBJ_I_q83_a1_homo_caret_libero_arbitrio_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M →
      ¬ OBJ_I_q83_a1_homo_caret_libero_arbitrio M := by
  intro M hB hMut
  exact hMut (thm_I_q83_a1 M hB).1

theorem OBJ_I_q83_a1_homo_caret_libero_arbitrio_counterfeit_sat :
    ∃ M_counter, OBJ_I_q83_a1_homo_caret_libero_arbitrio M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with homoHabetLiberumArbitrium := petrusViator = paulusViator },
    omega0_non_trivial_agents, ?_⟩
  intro hB
  exact OBJ_I_q83_a1_homo_caret_libero_arbitrio_refuted _ hB omega0_non_trivial_agents

end FormalSumma.Mutants.I_Q79_Q83_DeHomineMutants
