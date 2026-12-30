import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q49_DeCreatio

/-!
@provenance st_id="I.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Accidens", "PerSe", "PerAccidens", "ActusPurus", "CausaEfficiens", "CausaMaterialis", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant suite for I_Q49_DeCreatio (ST I, q. 49, aa. 1-3: De causa mali). Encodes four objection/historical counter-positions (denial of good causing evil, good as per se cause of evil, God as author of malum culpae, and Manichaean supreme evil) and proves both refutation from RespondeoBody and counterfeit satisfiability without importing the Model witness."
-/

namespace FormalSumma.Mutants.I_Q49_DeCreatioMutants

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q49_DeCreatio
open FormalSumma.Adjudicated.I_Q49_DeCreatio
open FormalSumma.Models

/-- Neutral modal scaffold for constructing counterfeit states. -/
def neutralOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun _ => False
  possibile                 := fun _ => False
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Minimal `I_Q49_DeCreatioState` grounded in `EntitasUniversi` / `omega0Ontologia` for counterfeit witnesses. -/
def baseCounterState : I_Q49_DeCreatioState where
  ip                              := suspendedIP
  U                               := EntitasUniversi
  ontologia                       := omega0Ontologia
  ordoModalis                     := neutralOrdoModalis
  deus                            := .deusActusPurus
  hasObjection                    := fun _ _ => False
  hasSedContra                    := fun _ _ => False
  hasReply                        := fun _ _ => False
  replyResolvesObjection          := fun _ _ _ _ => False
  ens                             := fun _ => False
  bonum                           := fun _ => False
  malum                           := fun _ => False
  subiectumMali                   := fun _ _ => False
  defectusBoniDebiti              := fun _ => False
  privatioFormae                  := fun _ => False
  privatioOrdinisAdFinem          := fun _ => False
  causaMali                       := fun _ _ => False
  causaMaliSecundumGenus          := fun _ _ _ => False
  causaMaliModus                  := fun _ _ _ => False
  bonumCausaMaliQual              := ⟨fun _ => False, fun _ _ => False⟩
  defectusActionisExAgente        := fun _ => False
  defectusEffectusExVirtute       := fun _ _ => False
  defectusVoluntatisQual          := ⟨fun _ => False, fun _ _ => False⟩
  creaturaRationalis              := fun _ => False
  bonumCausaContrariiSibi         := fun _ _ => False
  summaPerfectio                  := fun _ => False
  habetDefectum                   := fun _ => False
  genusMali                       := fun _ _ => False
  deusCausaMali                   := fun _ _ => False
  deusCausaMaliQual              := ⟨fun _ => False, fun _ _ => False⟩
  bonumOrdinisUniversi            := False
  requiritPossibiliaDeficere      := False
  ordoIustitiae                   := False
  causaSecundaDeficiens           := fun _ => False
  habetEntitatemEtActionem        := fun _ => False
  reduciturInDeum                 := fun _ => False
  defectusExCausaSecunda          := fun _ => False
  primaCausaOmniumBonorum         := fun _ => False
  bonumPerEssentiam               := fun _ => False
  summumMalum                     := fun _ => False
  primaCausaOmniumMalorum         := fun _ => False
  denominatioMali                 := fun _ _ => False
  diminuitBonumNonConsumpsitTotum := fun _ => False
  siMalumIntegrumSeipsumDestruet  := False
  perAccidensPosteriorPerSe       := False
  privatioOpponiturPotentiae      := fun _ => False
  privatioOpponiturActuiPuro      := False
  intensioPerRecessumNonAccessum  := False
  regressusInInfinitumMalorum     := False
  defectusInPaucioribusInNatura   := False

/-! ## Mutant 1: `ST I, q. 49, a. 1, obj. 1` (Good Cannot Be Cause of Evil) -/

/-- Objection 1 (`ST I, q. 49, a. 1, obj. 1`): no good can ever be a cause of evil. -/
def OBJ_q49_a1_BonumNonCausaMali (M : I_Q49_DeCreatioState) : Prop :=
  ∀ c e, M.bonum c → M.malum e → ¬ M.causaMali c e

theorem OBJ_q49_a1_BonumNonCausaMali_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q49_a1_BonumNonCausaMali M := by
  intro M hB hMut
  obtain ⟨_, _, hA1, _, _⟩ := hB
  obtain ⟨c, e, hBon, hMal, hCausa, _⟩ := hA1.2.2.2.2.2.2
  exact hMut c e hBon hMal hCausa

theorem OBJ_q49_a1_BonumNonCausaMali_counterfeit_sat :
    ∃ M_counter, OBJ_q49_a1_BonumNonCausaMali M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨baseCounterState, ?_, ?_⟩
  · intro _ _ _ _ h
    exact h
  · intro hB
    exact OBJ_q49_a1_BonumNonCausaMali_refuted baseCounterState hB (fun _ _ _ _ h => h)

/-! ## Mutant 2: `ST I, q. 49, a. 1, obj. 2 & ad 4` (Good Causes Evil *Per Se*) -/

/-- Counter-position (`ST I, q. 49, a. 1`): some good causes evil *per se* rather than *per accidens*. -/
def OBJ_q49_a1_BonumCausaPerSeMali (M : I_Q49_DeCreatioState) : Prop :=
  ∃ c e, M.causaMali c e ∧ M.causaMaliModus c e CausalitasModus.perSe

theorem OBJ_q49_a1_BonumCausaPerSeMali_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q49_a1_BonumCausaPerSeMali M := by
  intro M hB hMut
  obtain ⟨_, _, hA1, _, _⟩ := hB
  obtain ⟨c, e, hCausa, hPerSe⟩ := hMut
  exact (hA1.2.2.2.1 c e hCausa).2.2.2.2.1 hPerSe

theorem OBJ_q49_a1_BonumCausaPerSeMali_counterfeit_sat :
    ∃ M_counter, OBJ_q49_a1_BonumCausaPerSeMali M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q49_DeCreatioState :=
    { baseCounterState with
      causaMali := fun _ _ => True
      causaMaliModus := fun _ _ m => m = CausalitasModus.perSe }
  have hMut : OBJ_q49_a1_BonumCausaPerSeMali M_counter :=
    ⟨.homo petrusViator, .homo paulusViator, trivial, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q49_a1_BonumCausaPerSeMali_refuted M_counter hB hMut⟩

/-! ## Mutant 3: `ST I, q. 49, a. 2, obj. 1-3` (God as Author of *Malum Culpae*) -/

/-- Counter-position (`ST I, q. 49, a. 2, obj. 1-3`): God is the cause of *malum culpae*. -/
def OBJ_q49_a2_DeusAuctorMaliCulpae (M : I_Q49_DeCreatioState) : Prop :=
  ∃ x, M.genusMali .malumCulpae x ∧ M.deusCausaMali .malumCulpae x

theorem OBJ_q49_a2_DeusAuctorMaliCulpae_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q49_a2_DeusAuctorMaliCulpae M := by
  intro M hB hMut
  obtain ⟨_, _, _, hA2, _⟩ := hB
  obtain ⟨x, hx, hDeus⟩ := hMut
  exact (hA2.2.2.2.1 x hx).2 hDeus

theorem OBJ_q49_a2_DeusAuctorMaliCulpae_counterfeit_sat :
    ∃ M_counter, OBJ_q49_a2_DeusAuctorMaliCulpae M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q49_DeCreatioState :=
    { baseCounterState with
      genusMali := fun g _ => g = .malumCulpae
      deusCausaMali := fun g _ => g = .malumCulpae }
  have hMut : OBJ_q49_a2_DeusAuctorMaliCulpae M_counter :=
    ⟨.homo paulusViator, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q49_a2_DeusAuctorMaliCulpae_refuted M_counter hB hMut⟩

/-! ## Mutant 4: `ST I, q. 49, a. 3` (Manichaean Supreme Principle of Evil) -/

/-- Historical counter-position (`ST I, q. 49, a. 3`, Manichaean dualism): there exists a supreme evil that is first cause of all evils. -/
def MUT_Manichaeismus_SummumMalum (M : I_Q49_DeCreatioState) : Prop :=
  ∃ x, M.summumMalum x ∧ M.primaCausaOmniumMalorum x

theorem MUT_Manichaeismus_SummumMalum_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Manichaeismus_SummumMalum M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, hA3⟩ := hB
  obtain ⟨x, hxSum, hxPrim⟩ := hMut
  exact hA3.2.2.1 x ⟨hxSum, hxPrim⟩

theorem MUT_Manichaeismus_SummumMalum_counterfeit_sat :
    ∃ M_counter, MUT_Manichaeismus_SummumMalum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q49_DeCreatioState :=
    { baseCounterState with
      summumMalum := fun x => x = .panisSubstantia
      primaCausaOmniumMalorum := fun x => x = .panisSubstantia }
  have hMut : MUT_Manichaeismus_SummumMalum M_counter :=
    ⟨.panisSubstantia, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_Manichaeismus_SummumMalum_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_Q49_DeCreatioMutants
