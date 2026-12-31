import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q19_Q22_DeDeoUno

/-!
@provenance st_id="I.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Amor", "Iustitia", "IustitiaCommutativa", "Misericordia", "Providentia", "NecessariumAbsolute", "Contingens", "Simpliciter", "SecundumQuid", "ActusPurus"]
@english_summary "Independent adversarial mutant suite for Summa Theologiae Prima Pars, qq. 19-22 (I_Q19_Q22_DeDeoUno). Defines 7 distinct objection and historical counter-position mutants flipping key state fields, proving both refutation by RespondeoBody and counterfeit satisfiability without importing the Model witness module."
-/

namespace FormalSumma.Mutants.I_Q19_Q22_DeDeoUnoMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q19_Q22_DeDeoUno
open FormalSumma.Adjudicated.I_Q19_Q22_DeDeoUno

/-- Local modal structure for constructing independent counterfeit counter-models. -/
private def baseModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Local eternal-law carrier for counterfeit counter-models. -/
private def baseLex : Lex EntitasUniversi where
  estOrdinatioRationis := True
  adBonumCommune       := True
  aCuraCommunitatis    := True
  promulgatio          := True
  praecipit            := fun _ => True

/-- Local baseline state over `EntitasUniversi` / `omega0Ontologia` used to instantiate each mutant's counterfeit counter-model. -/
private def baseCounterState : I_Q19_Q22_DeDeoUnoState where
  ip                          := defaultIP
  U                           := EntitasUniversi
  onto                        := omega0Ontologia
  modalis                     := baseModalis
  deus                        := .deusActusPurus
  ens                         := fun _ => True
  bonum                       := fun _ => True
  esse                        := fun x => ⟨x⟩
  essentia                    := fun x => ⟨x⟩
  natura                      := fun x => ⟨x⟩
  ratio                       := fun _ => ⟨"Ens"⟩
  replyResolvesObjection      := fun a r o s => (r, o, s) ∈ (disputatioOf a).replyMappings
  hasSedContra                := fun a => (disputatioOf a).scCount > 0
  intellectus                 := fun x => x = .deusActusPurus
  habetVoluntatem             := fun x => x = .deusActusPurus
  voluntasIdemCumEssentia     := fun x => x = .deusActusPurus
  inclinatioNaturalis         := fun x y => x = .deusActusPurus ∧ y = .deusActusPurus
  vult                        := fun g _ => g = .deusActusPurus
  necessariumAbsVolendi       := fun g x => g = .deusActusPurus ∧ x = .deusActusPurus
  necessariumExSuppVolendi    := fun g x => g = .deusActusPurus ∧ x ≠ .deusActusPurus
  agitPerVoluntatem           := fun x => x = .deusActusPurus
  agitPerNecessitatemNat      := fun _ => False
  voluntasCausa               := fun g x m => g = .deusActusPurus ∧ x ≠ .deusActusPurus ∧ m = .perSe
  habetCausamVoluntatis       := fun x => x ≠ .deusActusPurus
  vultHocPropterHoc           := fun _ _ => False
  propterHocVultHoc           := fun _ _ => False
  vultQual                    := ⟨fun _ => False, fun _ _ => False⟩
  voluntasImpleta             := fun _ _ => False
  mutabilisVoluntas           := fun _ => False
  vultMutationem              := fun _ _ => False
  causaNecessaria             := fun x => x = .angelusMichael
  causaContingens             := fun x => x = .homo petrusViator
  estContingens               := fun x => x = .homo petrusViator
  imponitNecessitatem         := fun g x => g = .deusActusPurus ∧ x = .angelusMichael
  estMalum                    := fun _ => False
  estMalumModus               := fun _ _ => False
  vultMalumQual               := ⟨fun _ => False, fun _ _ => False⟩
  voluntasMaliModus           := fun _ => CausalitasModus.perAccidens
  liberumArbitrium            := fun g x => g = .deusActusPurus ∧ x ≠ .deusActusPurus
  analogiaSigni               := AnalogiaEntis.analogiaAttributionis
  signumConveniens            := fun _ => True
  signumTempus                := fun s =>
    match s with
    | .praeceptio | .prohibitio | .consilium => .futurum
    | .operatio | .permissio                 => .praesensVelPraeteritum
  signumDirecte               := fun s => s = .operatio
  signumPerAlium              := fun s => s ≠ .operatio
  habetAmorem                 := fun x => x = .deusActusPurus
  amorEstPrimusMotus          := fun x => x = .deusActusPurus
  passio                      := fun _ => False
  amat                        := fun g _ => g = .deusActusPurus
  infunditBonitatem           := fun g _ => g = .deusActusPurus
  aequaliterAmat              := ⟨fun _ => False, fun _ _ => False⟩
  melior                      := fun _ _ => False
  amatMagis                   := fun _ _ _ => False
  iustitia                    := fun x sp => x = .deusActusPurus ∧ sp = .iustitiaDistributiva
  debitumExNatura             := fun x => x ≠ .deusActusPurus
  veritasEstIustitia          := fun x => x = .deusActusPurus
  lexAeterna                  := baseLex
  iustitiaDistinctio          := ⟨fun x y => x = y, fun _ _ => False⟩
  adaequatioIntellectusEtRei  := fun g _ => g = .deusActusPurus
  misericordiaQual            := ⟨fun _ => False, fun r x => r = .secundumEffectum ∧ x = .deusActusPurus⟩
  sublevatMiseriam            := fun g x => g = .deusActusPurus ∧ x = .homo paulusViator
  opusDei                     := fun x => x ≠ .deusActusPurus
  inOmniOpereMisericordia     := fun x => x ≠ .deusActusPurus
  inOmniOpereIustitia         := fun x => x ≠ .deusActusPurus
  inOmniOpereVeritas          := fun x => x ≠ .deusActusPurus
  misericordiaRadixIustitiae  := fun x => x ≠ .deusActusPurus
  debitumExCreatione          := fun _ => False
  providentia                 := fun x => x = .deusActusPurus
  ultimusFinis                := fun x => x = .deusActusPurus
  ratioOrdinisInFinem         := fun _ f => f = .deusActusPurus
  subestProvidentiae          := fun _ => True
  universale                  := fun x => x = .angelusMichael
  particulare                 := fun x => x = .homo paulusViator
  corruptibile                := fun x => x = .panisSubstantia
  incorruptibile              := fun x => x = .angelusMichael
  providentiaQual             := ⟨fun _ => False, fun r p => r = .ratioOrdinisInFinem ∧ p.1 = .deusActusPurus⟩
  causaSecunda                := fun c x => c = .angelusMichael ∧ x = .panisSubstantia
  causaProximaEventus         := fun x => x
  providentiaImponitNec       := fun g x => g = .deusActusPurus ∧ x = .angelusMichael

/-! ### Mutant 1: Avicennian / Emanationist Necessity of Nature (`ST I, q. 19, a. 4, obj. 1`) -/

/-- Counter-position claiming God acts by necessity of nature rather than freely by will. -/
def OBJ_I_q19_a4_necessitas_naturae (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  M.agitPerNecessitatemNat M.deus

theorem OBJ_I_q19_a4_necessitas_naturae_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q19_a4_necessitas_naturae M := by
  intro M hB hMut
  obtain ⟨_, _, hQ19, _, _, _⟩ := hB
  exact hQ19.2.2.2.2.2.2.2.2.2.1.2.1 hMut

theorem OBJ_I_q19_a4_necessitas_naturae_counterfeit_sat :
    ∃ M_counter, OBJ_I_q19_a4_necessitas_naturae M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q19_Q22_DeDeoUnoState :=
    { baseCounterState with agitPerNecessitatemNat := fun x => x = .deusActusPurus }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact OBJ_I_q19_a4_necessitas_naturae_refuted M_counter hB rfl

/-! ### Mutant 2: Absolute Necessitarianism / Modal Collapse of Creation (`ST I, q. 19, a. 3`) -/

/-- Counter-position claiming God wills some creature with absolute necessity. -/
def MUT_I_q19_a3_necessitarianismus_absolutus (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  ∃ x : M.U, x ≠ M.deus ∧ M.ens x ∧ M.necessariumAbsVolendi M.deus x

theorem MUT_I_q19_a3_necessitarianismus_absolutus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q19_a3_necessitarianismus_absolutus M := by
  intro M hB hMut
  obtain ⟨_, _, hQ19, _, _, _⟩ := hB
  obtain ⟨x, hNe, hEns, hAbs⟩ := hMut
  exact (hQ19.2.2.2.2.2.2.2.2.1.2.2 x hNe hEns).1 hAbs

theorem MUT_I_q19_a3_necessitarianismus_absolutus_counterfeit_sat :
    ∃ M_counter, MUT_I_q19_a3_necessitarianismus_absolutus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q19_Q22_DeDeoUnoState :=
    { baseCounterState with necessariumAbsVolendi := fun g _ => g = .deusActusPurus }
  have hMut : MUT_I_q19_a3_necessitarianismus_absolutus M_counter :=
    ⟨.homo petrusViator, (by intro h; cases h), trivial, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_I_q19_a3_necessitarianismus_absolutus_refuted M_counter hB hMut

/-! ### Mutant 3: Divine Willing of Evil *Simpliciter* (`ST I, q. 19, a. 9`) -/

/-- Counter-position claiming God wills some evil *simpliciter* (violating privative ontology of evil). -/
def MUT_I_q19_a9_voluntas_mali_simpliciter (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  ∃ m : M.U, M.estMalum m ∧ M.vultQual.simpliciter (M.deus, m)

theorem MUT_I_q19_a9_voluntas_mali_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q19_a9_voluntas_mali_simpliciter M := by
  intro M hB hMut
  obtain ⟨_, _, hQ19, _, _, _⟩ := hB
  obtain ⟨m, hMal, hSimp⟩ := hMut
  exact hQ19.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1.1 m hMal hSimp

theorem MUT_I_q19_a9_voluntas_mali_simpliciter_counterfeit_sat :
    ∃ M_counter, MUT_I_q19_a9_voluntas_mali_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q19_Q22_DeDeoUnoState :=
    { baseCounterState with
      estMalum := fun x => x = .homo paulusViator
      vultQual := { baseCounterState.vultQual with simpliciter := fun p => p.1 = .deusActusPurus } }
  have hMut : MUT_I_q19_a9_voluntas_mali_simpliciter M_counter :=
    ⟨.homo paulusViator, rfl, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_I_q19_a9_voluntas_mali_simpliciter_refuted M_counter hB hMut

/-! ### Mutant 4: Love as Sensitive Passion in God (`ST I, q. 20, a. 1, obj. 1`) -/

/-- Counter-position claiming God suffers love as a sensitive passion. -/
def OBJ_I_q20_a1_amor_ut_passio (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  M.passio M.deus

theorem OBJ_I_q20_a1_amor_ut_passio_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q20_a1_amor_ut_passio M := by
  intro M hB hMut
  obtain ⟨_, _, _, hQ20, _, _⟩ := hB
  exact hQ20.2.2.1 hMut

theorem OBJ_I_q20_a1_amor_ut_passio_counterfeit_sat :
    ∃ M_counter, OBJ_I_q20_a1_amor_ut_passio M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q19_Q22_DeDeoUnoState :=
    { baseCounterState with passio := fun x => x = .deusActusPurus }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact OBJ_I_q20_a1_amor_ut_passio_refuted M_counter hB rfl

/-! ### Mutant 5: Commutative Justice in God (`ST I, q. 21, a. 1, obj. 1`) -/

/-- Counter-position attributing reciprocal commutative justice to God toward creatures. -/
def MUT_I_q21_a1_iustitia_commutativa_dei (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  M.iustitia M.deus .iustitiaCommutativa

theorem MUT_I_q21_a1_iustitia_commutativa_dei_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q21_a1_iustitia_commutativa_dei M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, hQ21, _⟩ := hB
  exact hQ21.1.2.1 hMut

theorem MUT_I_q21_a1_iustitia_commutativa_dei_counterfeit_sat :
    ∃ M_counter, MUT_I_q21_a1_iustitia_commutativa_dei M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q19_Q22_DeDeoUnoState :=
    { baseCounterState with iustitia := fun x sp => x = .deusActusPurus ∧ sp = .iustitiaCommutativa }
  have hMut : MUT_I_q21_a1_iustitia_commutativa_dei M_counter := ⟨rfl, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_I_q21_a1_iustitia_commutativa_dei_refuted M_counter hB hMut

/-! ### Mutant 6: Denial of Providence over Particulars (`ST I, q. 22, a. 2`) -/

/-- Counter-position excluding some created particular from divine providence. -/
def MUT_I_q22_a2_negatio_providentiae_particularium (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  ∃ x : M.U, M.ens x ∧ M.particulare x ∧ ¬ M.subestProvidentiae x

theorem MUT_I_q22_a2_negatio_providentiae_particularium_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q22_a2_negatio_providentiae_particularium M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, hQ22⟩ := hB
  obtain ⟨x, hEns, _, hNotProv⟩ := hMut
  exact hNotProv (hQ22.2.1 x hEns).1

theorem MUT_I_q22_a2_negatio_providentiae_particularium_counterfeit_sat :
    ∃ M_counter, MUT_I_q22_a2_negatio_providentiae_particularium M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q19_Q22_DeDeoUnoState :=
    { baseCounterState with subestProvidentiae := fun x => x ≠ .homo paulusViator }
  have hMut : MUT_I_q22_a2_negatio_providentiae_particularium M_counter :=
    ⟨.homo paulusViator, trivial, rfl, fun h => h rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_I_q22_a2_negatio_providentiae_particularium_refuted M_counter hB hMut

/-! ### Mutant 7: Stoic Fatalism / Providential Necessity on Contingent Causes (`ST I, q. 22, a. 4, obj. 1`) -/

/-- Counter-position asserting providence imposes necessity even on events with contingent proximate causes. -/
def OBJ_I_q22_a4_fatalismus (M : I_Q19_Q22_DeDeoUnoState) : Prop :=
  ∀ y : M.U, M.subestProvidentiae y → M.causaContingens (M.causaProximaEventus y) →
    M.providentiaImponitNec M.deus y

theorem OBJ_I_q22_a4_fatalismus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q22_a4_fatalismus M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, hQ22⟩ := hB
  obtain ⟨y, hSub, hCont, _, hNotNec⟩ := hQ22.2.2.2.2
  exact hNotNec (hMut y hSub hCont)

theorem OBJ_I_q22_a4_fatalismus_counterfeit_sat :
    ∃ M_counter, OBJ_I_q22_a4_fatalismus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q19_Q22_DeDeoUnoState :=
    { baseCounterState with providentiaImponitNec := fun g _ => g = .deusActusPurus }
  have hMut : OBJ_I_q22_a4_fatalismus M_counter := fun _ _ _ => rfl
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_I_q22_a4_fatalismus_refuted M_counter hB hMut

end FormalSumma.Mutants.I_Q19_Q22_DeDeoUnoMutants
