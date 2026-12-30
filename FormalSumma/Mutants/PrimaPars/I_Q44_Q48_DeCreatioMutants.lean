import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q44_Q48_DeCreatio

/-!
@provenance st_id="I.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "MateriaPrima", "CausaEfficiens", "Simpliciter", "SecundumQuid", "Ratio", "Natura"]
@english_summary "Adversarial dual-proven mutant suite for ST I, qq. 44-48 (I_Q44_Q48_DeCreatio), strictly independent of the Model module. Defines seven distinct objection and historical counter-position mutants spanning qq. 44-48 (including the flattened bijective I.q46.a1 disputatio graph) and proves both RespondeoBody refutation and counterfeit satisfiability for every mutant."
-/

namespace FormalSumma.Mutants.I_Q44_Q48_DeCreatioMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q44_Q48_DeCreatio
open FormalSumma.Adjudicated.I_Q44_Q48_DeCreatio

/-! ## Independent Counterfeit Base Fixture (grounded in `Ω₀`, zero Model import) -/

/-- Independent `OrdoModalis` fixture for counterfeit state constructions. -/
def counterModalitas : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun _ => False
  possibile                 := fun _ => False
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Independent `SystemaTrinitarium` fixture over `EntitasUniversi`. -/
def counterTrinitas : SystemaTrinitarium EntitasUniversi where
  essentiaUnica    := .deusActusPurus
  essentiaPersonae := fun _ => .deusActusPurus
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva
    | .pater          => .paternitas
    | .filius         => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := by
    intro p q hne
    cases p <;> cases q <;> simp_all

/-- Independent base state grounded in `omega0Ontologia` used exclusively to construct
    mutant-satisfying counterfeit states that violate `RespondeoBody`. -/
def baseCounterState : I_Q44_Q48_DeCreatioState where
  ip := suspendedIP

  U                := EntitasUniversi
  ontologia        := omega0Ontologia
  modalitas        := counterModalitas
  trinitas         := counterTrinitas
  distEssentiaIdea := ⟨fun _ _ => False, fun _ _ => False⟩
  analogiaCreatio  := AnalogiaEntis.analogiaAttributionis
  deus             := .deusActusPurus
  esseDei          := ⟨.deusActusPurus⟩
  essentiaDei      := ⟨.deusActusPurus⟩
  naturaDei        := ⟨.deusActusPurus⟩

  hasDisputatioEdge           := fun _ _ => False
  hasDirectRespNode           := fun _ _ => False
  disputatioCounts            := fun _ => (0, 0, 0)
  graph_I_q46_a1              := disputatio_I_q46_a1
  target_q46_a1               := disputatioTarget_I_q46_a1
  modus_q46_a1                := disputatioModus_I_q46_a1
  directResp_q46_a1_satisfies := fun _ => False
  resRebuttal_q46_a1          := fun _ => False
  sc_q46_a1                   := False
  res_q46_a1                  := False

  estEns                := fun _ => False
  essePerEssentiam      := fun _ => False
  essePerParticip       := fun _ => False
  causaEfficiens        := fun _ _ _ => False
  causaUniversalisEntis := fun _ => False
  estCreatum            := fun _ => False
  causaExemplaris       := fun _ _ => False
  ideaDivina            := fun _ => .deusActusPurus
  bonitas               := fun _ => False
  agitPropterFinem      := fun _ => False
  intenditAcquirendum   := fun _ => False
  intenditCommunicare   := fun _ => False
  causaFinalis          := fun _ _ => False

  estCreatio              := fun _ _ => False
  creareExNihilo          := fun _ _ => False
  emanatioTotiusEntis     := fun _ _ => False
  praesupponitSubiectum   := fun _ _ => False
  potestCreare            := fun _ => False
  estMotus                := fun _ => False
  estMutatio              := fun _ => False
  relatioRealisInCreatura := fun _ _ => False
  relatioRationisInDeo    := fun _ _ => False
  creariProprie           := fun _ => False
  concreari               := fun _ => False
  estSubsistens           := fun _ => False
  potentiaInfinita        := fun _ => False
  creareInstrumentale     := fun _ => False
  creatioTotiTrinitati    := False
  creatioPerPersonam      := fun _ _ => False
  propriumPersonae        := fun _ => False
  repraesentatVestigium   := fun _ _ _ => False
  habetImaginem           := fun _ => False
  modusFactionis          := fun _ => .creatioExNihilo
  admisceturCreatio       := fun _ => False
  educitFormamExMateria   := fun _ => False

  estAeternum              := fun _ => False
  semperFuit               := fun _ => False
  mundusIncepit            := False
  articulusFidei           := fun _ => False
  demonstrabileNecessarium := fun _ => False
  demonstrabileImpossibile := fun _ => False
  inPrincipio              := fun _ _ => False
  creatioInInstanti        := fun _ => False
  tempusConcreatum         := fun _ => False
  praeceditTempore         := fun _ _ => False

  multitudoEtDistinctio  := fun _ _ => False
  inaequalitasFormalis   := fun _ _ => False
  exIntentioneDivina     := fun _ => False
  exCasu                 := fun _ => False
  adPerfectionemUniversi := fun _ => False
  gradusPerfectionis     := fun _ => 0
  estMundus              := fun _ => False
  unusMundusDeFacto      := False
  ordinaturAdUnumFinem   := fun _ => False
  ordoAdUnum             := fun _ _ => False

  estMalum                  := fun _ => False
  estBonum                  := fun _ => False
  estNaturaPositiva         := fun _ => False
  negatioPura               := fun _ => False
  estPrivatioBoniDebiti     := fun _ _ => False
  inveniturInRebus          := fun _ => False
  deusPermittitPropterBonum := fun _ => False
  estInSePerSe              := fun _ => False
  subiectumMali             := fun _ _ => False
  estInPotentiaAdBonum      := fun _ => False
  corrumpitBonum            := fun _ _ _ => False
  estCreaturaRationalis     := fun _ => False
  speciesMali               := fun _ _ => False
  qualificatioMali          := ⟨fun _ => False, fun _ _ => False⟩
  opponiturBonoIncreato     := fun _ => False
  opponiturBonoCreato       := fun _ => False
  ratioMaliMaior            := fun _ _ => False
  ratioMali                 := fun _ => 0

/-- Flattened bijective reply-to-objection map violating `I.q46.a1`'s `RES_10 -> OBJ_1` collapse. -/
def bijectiveTarget_I_q46_a1 : Res_I_q46_a1 → Obj_I_q46_a1
  | .res1  => .obj1
  | .res2  => .obj2
  | .res3  => .obj3
  | .res4  => .obj4
  | .res5  => .obj5
  | .res6  => .obj6
  | .res7  => .obj7
  | .res8  => .obj8
  | .res9  => .obj9
  | .res10 => .obj10

/-! ## Mutant 1: `MUT_UncreatedPrimeMatter` (`I.q44.a2`) -/

/-- Counter-position (`I.q44.a2` dualism): some prime matter exists uncreated by God. -/
def MUT_UncreatedPrimeMatter (M : I_Q44_Q48_DeCreatioState) : Prop :=
  ∃ m : M.U, M.ontologia.materiaPrima m ∧ ¬ M.estCreatum m

theorem MUT_UncreatedPrimeMatter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_UncreatedPrimeMatter M := by
  intro M hB hMut
  rcases hB with ⟨_, _, hQ44, _, _, _, _⟩
  rcases hQ44 with ⟨_, _, _, _, hMat, _, _, _, _, _, _, _, _, _⟩
  rcases hMut with ⟨m, hm, hNotCr⟩
  exact hNotCr (hMat m hm).2.1

theorem MUT_UncreatedPrimeMatter_counterfeit_sat :
    ∃ M_counter, MUT_UncreatedPrimeMatter M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨baseCounterState, ⟨.panisSubstantia, trivial, id⟩, ?_⟩
  intro hB
  rcases hB with ⟨_, _, hQ44, _, _, _, _⟩
  rcases hQ44 with ⟨_, _, _, _, hMat, _, _, _, _, _, _, _, _, _⟩
  exact (hMat .panisSubstantia trivial).2.1

/-! ## Mutant 2: `MUT_CreatureCanCreateInstrumentally` (`I.q45.a5`) -/

/-- Counter-position (`I.q45.a5` Avicennian / Lombard mediation): a creature distinct from God
    can act as an instrumental creator. -/
def MUT_CreatureCanCreateInstrumentally (M : I_Q44_Q48_DeCreatioState) : Prop :=
  ∃ x : M.U, x ≠ M.deus ∧ M.creareInstrumentale x

theorem MUT_CreatureCanCreateInstrumentally_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_CreatureCanCreateInstrumentally M := by
  intro M hB hMut
  rcases hB with ⟨_, _, _, hQ45, _, _, _⟩
  rcases hQ45 with ⟨_, _, _, _, _, _, _, _, _, _, hAlone, _, _, _, _, _, _, _⟩
  rcases hMut with ⟨x, hNe, hInst⟩
  exact (hAlone x hNe).2.2 hInst

theorem MUT_CreatureCanCreateInstrumentally_counterfeit_sat :
    ∃ M_counter, MUT_CreatureCanCreateInstrumentally M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : I_Q44_Q48_DeCreatioState :=
    { baseCounterState with creareInstrumentale := fun x => x = .angelusMichael }
  have hNe : EntitasUniversi.angelusMichael ≠ Mc.deus := fun h => by cases h
  refine ⟨Mc, ⟨.angelusMichael, hNe, rfl⟩, ?_⟩
  intro hB
  rcases hB with ⟨_, _, _, hQ45, _, _, _⟩
  rcases hQ45 with ⟨_, _, _, _, _, _, _, _, _, _, hAlone, _, _, _, _, _, _, _⟩
  exact (hAlone .angelusMichael hNe).2.2 rfl

/-! ## Mutant 3: `OBJ_I_q46_a1_BijectiveGraph` (`I.q46.a1`) -/

/-- Objection mutant (`I.q46.a1`): forces the reply-to-objection mapping to be injective,
    erasing `RES_10 -> OBJ_1` and `DirectResp: OBJ_10`. -/
def OBJ_I_q46_a1_BijectiveGraph (M : I_Q44_Q48_DeCreatioState) : Prop :=
  Function.Injective M.target_q46_a1

theorem OBJ_I_q46_a1_BijectiveGraph_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q46_a1_BijectiveGraph M := by
  intro M hB hInj
  rcases hB with ⟨_, hDisp, _, _, _, _, _⟩
  rcases hDisp with ⟨_, _, _, _, hTgt, _, _, _, _⟩
  unfold OBJ_I_q46_a1_BijectiveGraph at hInj
  rw [hTgt] at hInj
  exact disputatio_I_q46_a1_non_bijective.1 hInj

theorem OBJ_I_q46_a1_BijectiveGraph_counterfeit_sat :
    ∃ M_counter, OBJ_I_q46_a1_BijectiveGraph M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : I_Q44_Q48_DeCreatioState :=
    { baseCounterState with target_q46_a1 := bijectiveTarget_I_q46_a1 }
  have hInj : Function.Injective bijectiveTarget_I_q46_a1 := by
    intro a b h
    cases a <;> cases b <;> cases h <;> rfl
  refine ⟨Mc, hInj, ?_⟩
  intro hB
  rcases hB with ⟨_, hDisp, _, _, _, _, _⟩
  rcases hDisp with ⟨_, _, _, _, hTgt, _, _, _, _⟩
  have hEq : bijectiveTarget_I_q46_a1 .res1 = bijectiveTarget_I_q46_a1 .res10 := by
    change Mc.target_q46_a1 .res1 = Mc.target_q46_a1 .res10
    rw [hTgt]
    rfl
  cases hEq

/-! ## Mutant 4: `MUT_WorldBeginningDemonstrable` (`I.q46.a2`) -/

/-- Counter-position (`I.q46.a2` rationalist proof claim): the temporal beginning of the world
    is demonstrably necessary rather than held by faith alone. -/
def MUT_WorldBeginningDemonstrable (M : I_Q44_Q48_DeCreatioState) : Prop :=
  M.demonstrabileNecessarium M.mundusIncepit

theorem MUT_WorldBeginningDemonstrable_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_WorldBeginningDemonstrable M := by
  intro M hB hMut
  rcases hB with ⟨_, _, _, _, hQ46, _, _⟩
  rcases hQ46 with ⟨_, _, _, _, _, _, hNotNec, _, _, _⟩
  exact hNotNec hMut

theorem MUT_WorldBeginningDemonstrable_counterfeit_sat :
    ∃ M_counter, MUT_WorldBeginningDemonstrable M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : I_Q44_Q48_DeCreatioState :=
    { baseCounterState with demonstrabileNecessarium := fun _ => True }
  refine ⟨Mc, trivial, ?_⟩
  intro hB
  rcases hB with ⟨_, _, _, _, hQ46, _, _⟩
  rcases hQ46 with ⟨_, _, _, _, _, _, hNotNec, _, _, _⟩
  exact hNotNec trivial

/-! ## Mutant 5: `MUT_DistinctioExCasu` (`I.q47.a1`) -/

/-- Counter-position (`I.q47.a1` Democritean chance): the multitude and distinction of distinct
    created beings (`petrusViator ≠ paulusViator`) arises by chance rather than divine intention. -/
def MUT_DistinctioExCasu (M : I_Q44_Q48_DeCreatioState) : Prop :=
  ∃ x y : M.U, M.estCreatum x ∧ M.estCreatum y ∧
    M.multitudoEtDistinctio x y ∧ M.exCasu (M.multitudoEtDistinctio x y)

theorem MUT_DistinctioExCasu_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_DistinctioExCasu M := by
  intro M hB hMut
  rcases hB with ⟨_, _, _, _, _, hQ47, _⟩
  rcases hQ47 with ⟨hMultRule, _, _, _, _, _⟩
  rcases hMut with ⟨x, y, hCx, hCy, hMult, hCasu⟩
  exact (hMultRule x y hCx hCy hMult).2.2.2.1 hCasu

theorem MUT_DistinctioExCasu_counterfeit_sat :
    ∃ M_counter, MUT_DistinctioExCasu M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : I_Q44_Q48_DeCreatioState :=
    { baseCounterState with
      estCreatum            := fun x => x = .homo petrusViator ∨ x = .homo paulusViator
      multitudoEtDistinctio := fun x y => x ≠ y
      exCasu                := fun p => p }
  have hNe : EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator := by
    intro h
    cases h
  refine ⟨Mc, ⟨.homo petrusViator, .homo paulusViator, Or.inl rfl, Or.inr rfl, hNe, hNe⟩, ?_⟩
  intro hB
  rcases hB with ⟨_, _, _, _, _, hQ47, _⟩
  rcases hQ47 with ⟨hMultRule, _, _, _, _, _⟩
  exact (hMultRule (.homo petrusViator) (.homo paulusViator)
    (Or.inl rfl) (Or.inr rfl) hNe).2.2.2.1 hNe

/-! ## Mutant 6: `MUT_ManichaeanEvilPositiveNature` (`I.q48.a1`) -/

/-- Counter-position (`I.q48.a1` Manichaean dualism): evil is a positive nature rather than
    the privation of a due good. -/
def MUT_ManichaeanEvilPositiveNature (M : I_Q44_Q48_DeCreatioState) : Prop :=
  ∃ e : M.U, M.estMalum e ∧ M.estNaturaPositiva e

theorem MUT_ManichaeanEvilPositiveNature_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_ManichaeanEvilPositiveNature M := by
  intro M hB hMut
  rcases hB with ⟨_, _, _, _, _, _, hQ48⟩
  rcases hQ48 with ⟨hDef, _, _, _, _, _, _, _, _⟩
  rcases hMut with ⟨e, hMal, hPos⟩
  exact ((hDef e).mp hMal).1 hPos

theorem MUT_ManichaeanEvilPositiveNature_counterfeit_sat :
    ∃ M_counter, MUT_ManichaeanEvilPositiveNature M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : I_Q44_Q48_DeCreatioState :=
    { baseCounterState with
      estMalum          := fun x => x = .panisSubstantia
      estNaturaPositiva := fun x => x = .panisSubstantia }
  refine ⟨Mc, ⟨.panisSubstantia, rfl, rfl⟩, ?_⟩
  intro hB
  rcases hB with ⟨_, _, _, _, _, _, hQ48⟩
  rcases hQ48 with ⟨hDef, _, _, _, _, _, _, _, _⟩
  exact ((hDef .panisSubstantia).mp rfl).1 rfl

/-! ## Mutant 7: `MUT_PoenaWorseThanCulpa` (`I.q48.a6`) -/

/-- Counter-position (`I.q48.a6` inversion): penalty (*poena*) has at least as much of the *ratio*
    of evil as moral fault (*culpa*). -/
def MUT_PoenaWorseThanCulpa (M : I_Q44_Q48_DeCreatioState) : Prop :=
  ∃ c p : M.U, M.estMalum c ∧ M.estMalum p ∧
    M.speciesMali c .culpa ∧ M.speciesMali p .poena ∧
    M.ratioMali c ≤ M.ratioMali p

theorem MUT_PoenaWorseThanCulpa_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_PoenaWorseThanCulpa M := by
  intro M hB hMut
  rcases hB with ⟨_, _, _, _, _, _, hQ48⟩
  rcases hQ48 with ⟨_, _, _, _, _, _, _, _, hComp⟩
  rcases hMut with ⟨c, p, hc, hp, hC, hP, hLe⟩
  have hGt := (hComp c p hc hp hC hP).2.2.2.2.2.2
  exact Nat.not_lt_of_ge hLe hGt

theorem MUT_PoenaWorseThanCulpa_counterfeit_sat :
    ∃ M_counter, MUT_PoenaWorseThanCulpa M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : I_Q44_Q48_DeCreatioState :=
    { baseCounterState with
      estMalum    := fun x => x = .homo petrusViator ∨ x = .homo paulusViator
      speciesMali := fun e s =>
        (e = .homo petrusViator ∧ s = .culpa) ∨ (e = .homo paulusViator ∧ s = .poena)
      ratioMali   := fun
        | .homo s => if s = paulusViator then 5 else 1
        | _       => 0 }
  have hLe : Mc.ratioMali (.homo petrusViator) ≤ Mc.ratioMali (.homo paulusViator) := by
    decide
  refine ⟨Mc, ⟨.homo petrusViator, .homo paulusViator,
    Or.inl rfl, Or.inr rfl, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩, hLe⟩, ?_⟩
  intro hB
  rcases hB with ⟨_, _, _, _, _, _, hQ48⟩
  rcases hQ48 with ⟨_, _, _, _, _, _, _, _, hComp⟩
  have hGt := (hComp (.homo petrusViator) (.homo paulusViator)
    (Or.inl rfl) (Or.inr rfl) (Or.inl ⟨rfl, rfl⟩) (Or.inr ⟨rfl, rfl⟩)).2.2.2.2.2.2
  exact Nat.not_lt_of_ge hLe hGt

end FormalSumma.Mutants.I_Q44_Q48_DeCreatioMutants
