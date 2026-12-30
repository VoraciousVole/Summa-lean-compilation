import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q04_Q08_DeDeoUno

/-!
@provenance st_id="I.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Perfectio", "Similitudo", "Univocum", "Bonum", "Ens", "Essentia", "Magnitudo", "Infinitus", "Circumscriptive", "PerEssentiam", "ActusPurus"]
@english_summary "Adversarial objection and historical counter-position mutants against FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno (ST I, qq. 4-8). Every mutant is both refuted under RespondeoBody and proved counterfeit-satisfiable via an explicit single-field flipped state over Ω₀ / omega0Ontologia, without importing the Model module."
-/

namespace FormalSumma.Mutants.I_Q04_Q08_DeDeoUnoMutants

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q04_Q08_DeDeoUno
open FormalSumma.Models
open FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno

/-- Local modal frame for constructing counterfeit states independently of the Model module. -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Local baseline state over `Ω₀` (`omega0Ontologia` / `EntitasUniversi`) perturbed per mutant. -/
private def counterfeitBaseState : I_Q04_Q08_DeDeoUnoState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := counterfeitOrdoModalis
  deus := .deusActusPurus
  Magnitudo := Nat
  Multitudo := Nat
  Locus := Nat
  hasObjection := fun _ _ => True
  hasSedContra := fun _ _ => True
  hasReply := fun _ _ => True
  replyResolvesObjection := fun a r o m => (r, o, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  primumPrincipiumEffectivum := fun x => x = .deusActusPurus
  inActu := fun _ => True
  maximeInActu := fun x => x = .deusActusPurus
  perfectus := fun x => x = .deusActusPurus
  maximePerfectus := fun x => x = .deusActusPurus
  ipsumEsseSubsistens := fun x => x = .deusActusPurus
  universaliterPerfectus := fun x => x = .deusActusPurus
  estPerfectioCreaturae := fun _ => True
  continetPerfectionem := fun x _ => x = .deusActusPurus
  continetEminenter := fun x _ => x = .deusActusPurus
  causaEfficiens := fun a b => a = .deusActusPurus ∧ b ≠ .deusActusPurus
  similis := fun m a b =>
    m = .secundumAnalogiam ∧ a ≠ .deusActusPurus ∧ b = .deusActusPurus
  analogiaInter := fun _ _ => .analogiaProportionalitatis
  similisProprie := fun a b => a ≠ .deusActusPurus ∧ b = .deusActusPurus
  ens := ⟨fun _ => True, fun _ _ => True⟩
  bonum := ⟨fun x => x = .deusActusPurus,
    fun r x =>
      match r with
      | .secundumEsseSubstantiale => True
      | .secundumUltimamPerfectionem => x = .deusActusPurus⟩
  distinctioEnsBonum := ⟨fun _ _ => True, fun x y => x ≠ y⟩
  ratioEns := ⟨"ens"⟩
  ratioBonum := ⟨"bonum"⟩
  priorRatione := fun r1 r2 => r1 = ⟨"ens"⟩ ∧ r2 = ⟨"bonum"⟩
  appetibile := fun _ => True
  habetRationemCausae := fun c r => c = .finalis ∧ r = ⟨"bonum"⟩
  primaInIntentione := fun c => c = .finalis
  ultimaInExecutione := fun c => c = .finalis
  primaInOrdineCausationis := fun c => c = .finalis
  ratioBoni := fun _ => True
  habetModum := fun _ => True
  habetSpeciem := fun _ => True
  habetOrdinem := fun _ => True
  bonumHumanum := fun x => x = .homo petrusViator ∨ x = .homo paulusViator
  bonumSubDivisione := fun d _ => d = .honestum
  bonumPraecipue := fun x => x = .deusActusPurus
  summumBonum := ⟨fun x => x = .deusActusPurus, fun _ x => x = .deusActusPurus⟩
  bonusPerEssentiam := fun x => x = .deusActusPurus
  bonumPerParticipationem := fun x => x ≠ .deusActusPurus
  perfectioTriplexIdenticaEss := fun x => x = .deusActusPurus
  bonitasDivinaPrincipium := fun x => x = .deusActusPurus
  causaDeiModus := fun x _ => x = .deusActusPurus
  bonitasInhaerensCreaturae := fun x => x ≠ .deusActusPurus
  denominaturBonumExtrinsece := fun x => x ≠ .deusActusPurus
  denominaturBonumIntrinsece := fun x => x ≠ .deusActusPurus
  infinitus := fun m x => m = .secundumFormam ∧ x = .deusActusPurus
  infinitusSimpliciterEss := fun x => x = .deusActusPurus
  infinitusSecundumQuid := fun _ x => x ≠ .deusActusPurus
  esseReceptumInEssentia := fun x => x ≠ .deusActusPurus
  esseParticipatum := fun x => x ≠ .deusActusPurus
  magnitudoInfinitaInActu := fun _ => False
  magnitudoInfinitaInPotentia := fun _ => True
  multitudoInfinitaInActu := fun _ _ => False
  multitudoInfinitaInPotentia := fun _ => True
  inRe := fun a b => a = .deusActusPurus ∧ b ≠ .deusActusPurus
  inReUtAgens := fun a b => a = .deusActusPurus ∧ b ≠ .deusActusPurus
  inReIntime := fun a b => a = .deusActusPurus ∧ b ≠ .deusActusPurus
  estParsEssentiae := fun _ _ => False
  estAccidensIn := fun _ _ => False
  conservatInEsse := fun a b => a = .deusActusPurus ∧ b ≠ .deusActusPurus
  causaEssendi := fun a b => a = .deusActusPurus ∧ b ≠ .deusActusPurus
  inLoco := fun m x _ => m = .repletive ∧ x = .deusActusPurus
  ubiqueMode := fun m x => m = .repletive ∧ x = .deusActusPurus
  ubiqueQual := ⟨fun x => x = .deusActusPurus, fun _ x => x = .deusActusPurus⟩
  inReModo := fun m a b =>
    (m = .perPotentiam ∨ m = .perPraesentiam ∨ m = .perEssentiam) ∧
    a = .deusActusPurus ∧ b ≠ .deusActusPurus
  subiectumPotestati := fun a b => a ≠ .deusActusPurus ∧ b = .deusActusPurus
  apertumCognitioni := fun a b => a ≠ .deusActusPurus ∧ b = .deusActusPurus
  ubiquePrimoEtPerSe := fun x => x = .deusActusPurus

/-! ## Mutant 1: `OBJ_q4_a1_deus_imperfectus` (`ST I, q. 4, a. 1, obj. 1–3`) -/

/-- Objection mutant denying that God is maximally perfect. -/
def OBJ_q4_a1_deus_imperfectus (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  ¬ M.maximePerfectus M.deus

theorem OBJ_q4_a1_deus_imperfectus_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M →
      ¬ OBJ_q4_a1_deus_imperfectus M := by
  intro M hB hMut
  exact hMut (thm_I_q4_a1 M hB).2.2.2.2.2.2.1

theorem OBJ_q4_a1_deus_imperfectus_counterfeit_sat :
    ∃ M_counter, OBJ_q4_a1_deus_imperfectus M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q04_Q08_DeDeoUnoState :=
    { counterfeitBaseState with maximePerfectus := fun _ => False }
  have hMut : OBJ_q4_a1_deus_imperfectus M_counter := id
  exact ⟨M_counter, hMut, fun hB => OBJ_q4_a1_deus_imperfectus_refuted M_counter hB hMut⟩

/-! ## Mutant 2: `OBJ_q4_a3_similitudo_univoca_creaturae` (`ST I, q. 4, a. 3, obj. 1–2`) -/

/-- Objection mutant claiming some creature shares specific (univocal) likeness with God. -/
def OBJ_q4_a3_similitudo_univoca_creaturae (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  ∃ c : M.U,
    M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus ∧
    M.similis .secundumSpeciem c M.deus

theorem OBJ_q4_a3_similitudo_univoca_creaturae_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M →
      ¬ OBJ_q4_a3_similitudo_univoca_creaturae M := by
  intro M hB ⟨c, hc, hSim⟩
  exact ((thm_I_q4_a3 M hB).1 c hc).1 hSim

theorem OBJ_q4_a3_similitudo_univoca_creaturae_counterfeit_sat :
    ∃ M_counter, OBJ_q4_a3_similitudo_univoca_creaturae M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q04_Q08_DeDeoUnoState :=
    { counterfeitBaseState with
      similis := fun m a b =>
        (m = .secundumAnalogiam ∨ m = .secundumSpeciem) ∧
        a ≠ .deusActusPurus ∧ b = .deusActusPurus }
  have hMut : OBJ_q4_a3_similitudo_univoca_creaturae M_counter :=
    ⟨.homo petrusViator, by decide, ⟨Or.inr rfl, (fun h => nomatch h), rfl⟩⟩
  exact ⟨M_counter, hMut,
    fun hB => OBJ_q4_a3_similitudo_univoca_creaturae_refuted M_counter hB hMut⟩

/-! ## Mutant 3: `MUT_q5_a2_bonum_prius_ratione_ente` (Neoplatonic priority of `bonum` over `ens`) -/

/-- Counter-position reversing conceptual priority so `bonum` precedes `ens` *secundum rationem*. -/
def MUT_q5_a2_bonum_prius_ratione_ente (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.priorRatione M.ratioBonum M.ratioEns

theorem MUT_q5_a2_bonum_prius_ratione_ente_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M →
      ¬ MUT_q5_a2_bonum_prius_ratione_ente M := by
  intro M hB hMut
  exact (thm_I_q5_a2 M hB).2.1 hMut

theorem MUT_q5_a2_bonum_prius_ratione_ente_counterfeit_sat :
    ∃ M_counter, MUT_q5_a2_bonum_prius_ratione_ente M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q04_Q08_DeDeoUnoState :=
    { counterfeitBaseState with
      priorRatione := fun r1 r2 => r1 = ⟨"bonum"⟩ ∧ r2 = ⟨"ens"⟩ }
  have hMut : MUT_q5_a2_bonum_prius_ratione_ente M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut,
    fun hB => MUT_q5_a2_bonum_prius_ratione_ente_refuted M_counter hB hMut⟩

/-! ## Mutant 4: `MUT_q6_a3_creatura_bona_per_essentiam` (Monist collapse of participation) -/

/-- Counter-position claiming some non-divine creature is good *per essentiam*. -/
def MUT_q6_a3_creatura_bona_per_essentiam (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  ∃ x : M.U,
    M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus ∧
    M.bonusPerEssentiam x

theorem MUT_q6_a3_creatura_bona_per_essentiam_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M →
      ¬ MUT_q6_a3_creatura_bona_per_essentiam M := by
  intro M hB ⟨x, hx, hEss⟩
  exact ((thm_I_q6_a3 M hB).2.2.2.2 x hx).1 hEss

theorem MUT_q6_a3_creatura_bona_per_essentiam_counterfeit_sat :
    ∃ M_counter, MUT_q6_a3_creatura_bona_per_essentiam M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q04_Q08_DeDeoUnoState :=
    { counterfeitBaseState with bonusPerEssentiam := fun _ => True }
  have hMut : MUT_q6_a3_creatura_bona_per_essentiam M_counter :=
    ⟨.homo paulusViator, by decide, trivial⟩
  exact ⟨M_counter, hMut,
    fun hB => MUT_q6_a3_creatura_bona_per_essentiam_refuted M_counter hB hMut⟩

/-! ## Mutant 5: `MUT_q7_a3_magnitudo_infinita_in_actu` (Actual infinite magnitude thesis) -/

/-- Counter-position admitting the modal possibility of an actually infinite magnitude. -/
def MUT_q7_a3_magnitudo_infinita_in_actu (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.ordoModalis.possibile (∃ m : M.Magnitudo, M.magnitudoInfinitaInActu m)

theorem MUT_q7_a3_magnitudo_infinita_in_actu_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M →
      ¬ MUT_q7_a3_magnitudo_infinita_in_actu M := by
  intro M hB hMut
  exact (thm_I_q7_a3 M hB).1 hMut

theorem MUT_q7_a3_magnitudo_infinita_in_actu_counterfeit_sat :
    ∃ M_counter, MUT_q7_a3_magnitudo_infinita_in_actu M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q04_Q08_DeDeoUnoState :=
    { counterfeitBaseState with magnitudoInfinitaInActu := fun _ => True }
  have hMut : MUT_q7_a3_magnitudo_infinita_in_actu M_counter := ⟨(0 : Nat), trivial⟩
  exact ⟨M_counter, hMut,
    fun hB => MUT_q7_a3_magnitudo_infinita_in_actu_refuted M_counter hB hMut⟩

/-! ## Mutant 6: `MUT_q8_a1_deus_pars_essentiae_pantheismus` (Pantheistic immanence) -/

/-- Pantheistic counter-position (cf. David of Dinant) making God part of a creature's essence. -/
def MUT_q8_a1_deus_pars_essentiae_pantheismus (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  ∃ x : M.U,
    M.ontologia.gradus x ≠ GradusEntis.actusPurusDeus ∧
    M.estParsEssentiae M.deus x

theorem MUT_q8_a1_deus_pars_essentiae_pantheismus_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M →
      ¬ MUT_q8_a1_deus_pars_essentiae_pantheismus M := by
  intro M hB ⟨x, hx, hPars⟩
  exact ((thm_I_q8_a1 M hB).1 x hx).2.2.2.2.2.1 hPars

theorem MUT_q8_a1_deus_pars_essentiae_pantheismus_counterfeit_sat :
    ∃ M_counter, MUT_q8_a1_deus_pars_essentiae_pantheismus M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q04_Q08_DeDeoUnoState :=
    { counterfeitBaseState with
      estParsEssentiae := fun a b => a = .deusActusPurus ∧ b ≠ .deusActusPurus }
  have hMut : MUT_q8_a1_deus_pars_essentiae_pantheismus M_counter :=
    ⟨.homo petrusViator, by decide, ⟨rfl, (fun h => nomatch h)⟩⟩
  exact ⟨M_counter, hMut,
    fun hB => MUT_q8_a1_deus_pars_essentiae_pantheismus_refuted M_counter hB hMut⟩

/-! ## Mutant 7: `OBJ_q8_a2_deus_in_loco_circumscriptive` (`ST I, q. 8, a. 2, obj. 1–2`) -/

/-- Objection mutant claiming God is present everywhere circumscriptively like a body. -/
def OBJ_q8_a2_deus_in_loco_circumscriptive (M : I_Q04_Q08_DeDeoUnoState) : Prop :=
  M.ubiqueMode .circumscriptive M.deus

theorem OBJ_q8_a2_deus_in_loco_circumscriptive_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M →
      ¬ OBJ_q8_a2_deus_in_loco_circumscriptive M := by
  intro M hB hMut
  exact (thm_I_q8_a2 M hB).2.2.1 hMut

theorem OBJ_q8_a2_deus_in_loco_circumscriptive_counterfeit_sat :
    ∃ M_counter, OBJ_q8_a2_deus_in_loco_circumscriptive M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q04_Q08_DeDeoUnoState :=
    { counterfeitBaseState with ubiqueMode := fun _ x => x = .deusActusPurus }
  have hMut : OBJ_q8_a2_deus_in_loco_circumscriptive M_counter := rfl
  exact ⟨M_counter, hMut,
    fun hB => OBJ_q8_a2_deus_in_loco_circumscriptive_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_Q04_Q08_DeDeoUnoMutants
