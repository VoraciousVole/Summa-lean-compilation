import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q19_Q22_DeDeoUno

/-!
@provenance st_id="I.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Amor", "Iustitia", "IustitiaCommutativa", "Misericordia", "Providentia", "NecessariumAbsolute", "NecessariumExSuppositione", "Contingens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Ratio", "UltimusFinis", "Lex", "Conveniens", "AnalogiaEntis", "ActusPurus"]
@english_summary "Canonical Ω₀ witness model proving satisfiability and non-triviality (|D| > 1) of RespondeoBody for Summa Theologiae Prima Pars, qq. 19-22 (I_Q19_Q22_DeDeoUno, 24 articles)."
-/

namespace FormalSumma.Models.I_Q19_Q22_DeDeoUnoModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q19_Q22_DeDeoUno
open FormalSumma.Adjudicated.I_Q19_Q22_DeDeoUno

/-- Canonical universe witness grounded directly in `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Three-tier modal structure satisfying the kernel `OrdoModalis` contract without vacuous collapse. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Non-collapse certification: `witnessModalis` separates `necessariumExSuppositione` from `necessariumAbsolute`. -/
theorem witnessModalis_non_collapse :
    ∃ p : Prop, witnessModalis.necessariumExSuppositione p ∧ ¬ witnessModalis.necessariumAbsolute p :=
  ⟨True, trivial, id⟩

/-- Ontological goodness ordering over `EntitasUniversi`, distinguishing `petrusViator` (in grace) from `paulusViator` (lacking sanctifying grace). -/
def bonitasRank : EntitasUniversi → Nat
  | .deusActusPurus                  => 100
  | .angelusMichael                  => 80
  | .homo s                          => if s.graceAndHabits.sanctifyingGrace then 60 else 40
  | .panisSubstantia                 => 20
  | .animalIrrationaleBrutum         => 25
  | .corpusNaturaleLapideum          => 18
  | .speciesEucharisticaSineSubiecto => 15
  | .habitusQualitasInhaerens        => 12
  | .albedoInhaerens                 => 10

/-- Eternal law witness satisfying all four essential conditions of `ST I-II, q. 90, a. 4`. -/
def witnessLexAeterna : Lex EntitasUniversi where
  estOrdinatioRationis := True
  adBonumCommune       := True
  aCuraCommunitatis    := True
  promulgatio          := True
  praecipit            := fun _ => True

/-- Canonical `ratio` labels for entities of `EntitasUniversi`. -/
def witnessRatio : EntitasUniversi → Ratio
  | .deusActusPurus                  => ⟨"ActusPurus"⟩
  | .angelusMichael                  => ⟨"SubstantiaSeparata"⟩
  | .homo _                          => ⟨"AnimalRationale"⟩
  | .panisSubstantia                 => ⟨"SubstantiaCorporea"⟩
  | .corpusNaturaleLapideum          => ⟨"SubstantiaNaturalis"⟩
  | .animalIrrationaleBrutum         => ⟨"AnimalBrutum"⟩
  | .albedoInhaerens                 => ⟨"AccidensInhaerens"⟩
  | .habitusQualitasInhaerens        => ⟨"HabitusQualitas"⟩
  | .speciesEucharisticaSineSubiecto => ⟨"SpeciesSacramentalisSineSubiecto"⟩

/-- Qualified divine willing over `RespectusVoluntatis`, separating consequent/good-pleasure will from antecedent/sign will using `paulusViator`. -/
def witnessVultQual : QualifiedPred (EntitasUniversi × EntitasUniversi) RespectusVoluntatis where
  simpliciter := fun p =>
    p.1 = .deusActusPurus ∧
    match p.2 with
    | .homo s => s.graceAndHabits.sanctifyingGrace = true
    | _       => True
  secundumQuid := fun r p =>
    match r with
    | .voluntasConsequens | .voluntasBeneplaciti =>
      p.1 = .deusActusPurus ∧
      match p.2 with
      | .homo s => s.graceAndHabits.sanctifyingGrace = true
      | _       => True
    | .voluntasAntecedens | .voluntasSigni =>
      p.1 = .deusActusPurus ∧ p.2 = .homo paulusViator

/-- Qualified divine willing regarding evil (`GenusMali`): never `simpliciter`, never `malumCulpae`, and `malumPoenae` only *per accidens*. -/
def witnessVultMalumQual : QualifiedPred (EntitasUniversi × EntitasUniversi) GenusMali where
  simpliciter  := fun _ => False
  secundumQuid := fun gm p =>
    match gm, p.2 with
    | .malumPoenae, .homo s => p.1 = .deusActusPurus ∧ s.statusViae = .damnatus
    | _, _                  => False

/-- Qualified equality in divine love (`ST I, q. 20, a. 3`): equal *ex parte actus voluntatis*, unequal *ex parte boni voliti*. -/
def witnessAequaliterAmat :
    QualifiedPred (EntitasUniversi × EntitasUniversi × EntitasUniversi) RespectusAmoris where
  simpliciter  := fun _ => False
  secundumQuid := fun r t =>
    match r with
    | .exParteActusVoluntatis => t.1 = .deusActusPurus
    | .exParteBoniVoliti      => t.1 = .deusActusPurus ∧ bonitasRank t.2.1 = bonitasRank t.2.2

/-- Qualified mercy predicate (`ST I, q. 21, a. 3`): denied as sensitive passion in God, affirmed as operative effect. -/
def witnessMisericordiaQual : QualifiedPred EntitasUniversi RespectusMisericordiae where
  simpliciter  := fun x => x = .deusActusPurus
  secundumQuid := fun r x =>
    match r with
    | .secundumPassionem =>
      match x with
      | .homo _ => True
      | _       => False
    | .secundumEffectum  => x = .deusActusPurus

/-- Qualified providence predicate (`ST I, q. 22, a. 3`): immediate as `ratioOrdinisInFinem`, mediated in `executioOrdinis`. -/
def witnessProvidentiaQual :
    QualifiedPred (EntitasUniversi × EntitasUniversi) RespectusProvidentiae where
  simpliciter  := fun _ => False
  secundumQuid := fun r p =>
    match r with
    | .ratioOrdinisInFinem => p.1 = .deusActusPurus
    | .executioOrdinis     => p.1 = .deusActusPurus ∧ p.2 = .angelusMichael

/-- Concrete canonical witness state over `EntitasUniversi` / `omega0Ontologia` / `petrusViator` / `paulusViator`. -/
def witnessState : I_Q19_Q22_DeDeoUnoState where
  ip                          := defaultIP
  U                           := EntitasUniversi
  onto                        := omega0Ontologia
  modalis                     := witnessModalis
  deus                        := .deusActusPurus
  ens                         := fun _ => True
  bonum                       := fun _ => True
  esse                        := fun x => ⟨x⟩
  essentia                    := fun x => ⟨x⟩
  natura                      := fun x => ⟨x⟩
  ratio                       := witnessRatio
  replyResolvesObjection      := fun a r o s => (r, o, s) ∈ (disputatioOf a).replyMappings
  hasSedContra                := fun a => (disputatioOf a).scCount > 0
  intellectus                 := fun x => match x with
    | .deusActusPurus | .angelusMichael | .homo _ => True
    | _                                           => False
  habetVoluntatem             := fun x => match x with
    | .deusActusPurus | .angelusMichael | .homo _ => True
    | _                                           => False
  voluntasIdemCumEssentia     := fun x => x = .deusActusPurus
  inclinatioNaturalis         := fun x y => x = .deusActusPurus ∧ y = .deusActusPurus
  vult                        := fun g _ => g = .deusActusPurus
  necessariumAbsVolendi       := fun g x => g = .deusActusPurus ∧ x = .deusActusPurus
  necessariumExSuppVolendi    := fun g x => g = .deusActusPurus ∧ x ≠ .deusActusPurus
  agitPerVoluntatem           := fun x => match x with
    | .deusActusPurus | .angelusMichael | .homo _ => True
    | _                                           => False
  agitPerNecessitatemNat      := fun x => x = .panisSubstantia
  voluntasCausa               := fun g x m =>
    g = .deusActusPurus ∧ x ≠ .deusActusPurus ∧ m = .perSe
  habetCausamVoluntatis       := fun x => x ≠ .deusActusPurus
  vultHocPropterHoc           := fun x y => x = .panisSubstantia ∧ y = .homo petrusViator
  propterHocVultHoc           := fun _ _ => False
  vultQual                    := witnessVultQual
  voluntasImpleta             := fun r x =>
    match r with
    | .voluntasConsequens | .voluntasBeneplaciti =>
      match x with
      | .homo s => s.graceAndHabits.sanctifyingGrace = true
      | _       => True
    | .voluntasAntecedens | .voluntasSigni => False
  mutabilisVoluntas           := fun x => match x with
    | .homo _ => True
    | _       => False
  vultMutationem              := fun g x => g = .deusActusPurus ∧ x = .panisSubstantia
  causaNecessaria             := fun x => x = .angelusMichael
  causaContingens             := fun x => match x with
    | .homo _ | .panisSubstantia => True
    | _                          => False
  estContingens               := fun x => match x with
    | .homo _ | .panisSubstantia | .albedoInhaerens | .speciesEucharisticaSineSubiecto => True
    | _                                                                               => False
  imponitNecessitatem         := fun g x => g = .deusActusPurus ∧ x = .angelusMichael
  estMalum                    := fun x => match x with
    | .homo s => s.graceAndHabits.sanctifyingGrace = false
    | _       => False
  estMalumModus               := fun gm x =>
    match gm, x with
    | .malumCulpae, .homo s => s.graceAndHabits.sanctifyingGrace = false ∧ s.statusViae = .inVia
    | .malumPoenae, .homo s => s.statusViae = .damnatus
    | _, _                  => False
  vultMalumQual               := witnessVultMalumQual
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
  habetAmorem                 := fun x => match x with
    | .deusActusPurus | .angelusMichael | .homo _ => True
    | _                                           => False
  amorEstPrimusMotus          := fun x => match x with
    | .deusActusPurus | .angelusMichael | .homo _ => True
    | _                                           => False
  passio                      := fun x => match x with
    | .homo _ => True
    | _       => False
  amat                        := fun g _ => g = .deusActusPurus
  infunditBonitatem           := fun g _ => g = .deusActusPurus
  aequaliterAmat              := witnessAequaliterAmat
  melior                      := fun x y => bonitasRank y < bonitasRank x
  amatMagis                   := fun g x y => g = .deusActusPurus ∧ bonitasRank y < bonitasRank x
  iustitia                    := fun x sp => x = .deusActusPurus ∧ sp = .iustitiaDistributiva
  debitumExNatura             := fun x => x ≠ .deusActusPurus
  veritasEstIustitia          := fun x => x = .deusActusPurus
  lexAeterna                  := witnessLexAeterna
  iustitiaDistinctio          := {
    idemRe           := fun x y => x = y
    differensRatione := fun x y => x = .deusActusPurus ∧ y = .deusActusPurus
  }
  adaequatioIntellectusEtRei  := fun g _ => g = .deusActusPurus
  misericordiaQual            := witnessMisericordiaQual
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
  universale                  := fun x => match x with
    | .angelusMichael | .panisSubstantia => True
    | _                                  => False
  particulare                 := fun x => match x with
    | .homo _ | .albedoInhaerens | .speciesEucharisticaSineSubiecto => True
    | _                                                             => False
  corruptibile                := fun x => match x with
    | .homo _ | .panisSubstantia | .albedoInhaerens => True
    | _                                             => False
  incorruptibile              := fun x => match x with
    | .deusActusPurus | .angelusMichael | .speciesEucharisticaSineSubiecto => True
    | _                                                                    => False
  providentiaQual             := witnessProvidentiaQual
  causaSecunda                := fun c x => c = .angelusMichael ∧ x = .panisSubstantia
  causaProximaEventus         := fun x => x
  providentiaImponitNec       := fun g x => g = .deusActusPurus ∧ x = .angelusMichael

/--
@non_trivial_witness
Confirms `|D| > 1` in both `witnessUniverse` (`Ω₀`) and `witnessState.U` (`EntitasUniversi`),
separating `petrusViator` from `paulusViator` and God from created rational agents.
-/
theorem witness_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_⟩
  · decide
  · decide
  · decide

/-- `witnessState` satisfies all active implicit premises (`IP-0191`..`IP-0195`). -/
theorem witness_implicit_premises : ImplicitPremisesActive witnessState := by
  exact ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `witnessState` satisfies the exact *Disputatio* specification including non-bijective `I.q19.a1`, `I.q20.a3`, and `0 SC` on `I.q19.a12`. -/
theorem witness_disputatio : DisputatioWellFormed witnessState := by
  refine ⟨fun _ _ _ _ h => h, ?_, ?_, ?_, fun _ _ _ _ h => h⟩
  · exact ⟨by simp [witnessState, disputatioOf],
           by simp [witnessState, disputatioOf],
           by simp [witnessState, disputatioOf],
           by simp [witnessState, disputatioOf],
           by simp [witnessState, disputatioOf]⟩
  · simp [witnessState, disputatioOf]
  · exact ⟨by simp [witnessState, disputatioOf],
           by simp [witnessState, disputatioOf],
           by simp [witnessState, disputatioOf],
           by simp [witnessState, disputatioOf],
           by simp [witnessState, disputatioOf]⟩

/-- `witnessState` satisfies all core theses of Question 19 (*De Voluntate Dei*, `I.q19.a1`–`I.q19.a12`). -/
theorem witness_core_q19 : CoreQ19_Voluntas witnessState := by
  refine ⟨rfl, trivial, trivial, rfl, ⟨rfl, rfl⟩, rfl, trivial, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- a.2
  · exact ⟨.homo petrusViator, (by intro h; cases h), trivial, trivial, rfl⟩
  -- a.3
  · refine ⟨⟨rfl, rfl⟩, rfl, ?_⟩
    intro x hNe _
    exact ⟨fun h => hNe h.2, id, fun hV => ⟨⟨rfl, hNe⟩, hV⟩⟩
  -- a.4
  · refine ⟨trivial, ?_, ?_⟩
    · intro h; cases h
    · intro x hNe _; exact ⟨rfl, hNe, rfl⟩
  -- a.5
  · refine ⟨fun h => h rfl, ?_⟩
    intro _ _ _ hContra; exact hContra
  -- a.6
  · refine ⟨?_, ?_⟩
    · intro x hx
      cases x with
      | homo s => exact ⟨hx.2, hx.2⟩
      | deusActusPurus => exact ⟨trivial, trivial⟩
      | angelusMichael => exact ⟨trivial, trivial⟩
      | panisSubstantia => exact ⟨trivial, trivial⟩
      | corpusNaturaleLapideum => exact ⟨trivial, trivial⟩
      | animalIrrationaleBrutum => exact ⟨trivial, trivial⟩
      | albedoInhaerens => exact ⟨trivial, trivial⟩
      | habitusQualitasInhaerens => exact ⟨trivial, trivial⟩
      | speciesEucharisticaSineSubiecto => exact ⟨trivial, trivial⟩
    · exact ⟨.homo paulusViator, trivial, ⟨rfl, rfl⟩, fun h => h⟩
  -- a.7
  · refine ⟨fun h => h, ?_⟩
    intro _ _ _ h; exact h
  -- a.8
  · refine ⟨?_, ?_, ?_⟩
    · exact ⟨.angelusMichael, trivial, rfl, rfl, ⟨rfl, rfl⟩⟩
    · exact ⟨.homo petrusViator, trivial, rfl, trivial, trivial, fun h => by cases h.2⟩
    · intro z hC hN
      subst hN
      exact hC
  -- a.9
  · refine ⟨?_, ?_, ?_⟩
    · intro m hMal hSimp
      cases m with
      | homo s =>
        have hFalse : s.graceAndHabits.sanctifyingGrace = false := hMal
        have hTrue : s.graceAndHabits.sanctifyingGrace = true := hSimp.2
        exact Bool.noConfusion (hFalse.symm.trans hTrue)
      | deusActusPurus => exact hMal
      | angelusMichael => exact hMal
      | panisSubstantia => exact hMal
      | corpusNaturaleLapideum => exact hMal
      | animalIrrationaleBrutum => exact hMal
      | albedoInhaerens => exact hMal
      | habitusQualitasInhaerens => exact hMal
      | speciesEucharisticaSineSubiecto => exact hMal
    · intro m _
      exact ⟨fun h => h, fun h => by
        cases m <;> exact h⟩
    · intro m _
      exact ⟨fun h => h, rfl, fun _ => ⟨.deusActusPurus, trivial, rfl⟩⟩
  -- a.10
  · refine ⟨fun h => h.2 rfl, ?_⟩
    exact ⟨.homo petrusViator, (by intro h; cases h), trivial, ⟨rfl, (by intro h; cases h)⟩, (by intro h; cases h.2)⟩
  -- a.11
  · refine ⟨Or.inl rfl, (by intro h; cases h), ?_⟩
    refine ⟨.homo paulusViator, ⟨rfl, rfl⟩, ?_⟩
    intro hSimp
    have hEq : paulusViator.graceAndHabits.sanctifyingGrace = true := hSimp.2
    exact Bool.noConfusion hEq
  -- a.12
  · refine ⟨fun _ => ⟨trivial, trivial⟩, rfl, rfl, rfl, rfl, rfl, rfl, ?_, ?_, ?_, ?_⟩
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h

/-- `witnessState` satisfies all core theses of Question 20 (*De Amore Dei*, `I.q20.a1`–`I.q20.a4`). -/
theorem witness_core_q20 : CoreQ20_Amor witnessState := by
  refine ⟨trivial, trivial, fun h => h, ?_, ?_, ?_⟩
  -- a.2
  · intro _ _; exact ⟨trivial, rfl, rfl⟩
  -- a.3
  · refine ⟨fun _ _ _ _ => rfl, ?_⟩
    refine ⟨.homo petrusViator, .homo paulusViator, trivial, trivial, ?_⟩
    intro hEq
    have hRank : bonitasRank (.homo petrusViator) = bonitasRank (.homo paulusViator) := hEq.2
    simp [bonitasRank, petrusViator, paulusViator] at hRank
  -- a.4
  · intro _ _ _ _
    exact ⟨fun h => ⟨rfl, h⟩, fun h => h.2⟩

/-- `witnessState` satisfies all core theses of Question 21 (*De Iustitia et Misericordia Dei*, `I.q21.a1`–`I.q21.a4`). -/
theorem witness_core_q21 : CoreQ21_IustitiaEtMisericordia witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  -- a.1
  · exact ⟨⟨rfl, rfl⟩, fun h => SpeciesIustitiae.noConfusion h.2, fun _ _ hNe => hNe⟩
  -- a.2
  · exact ⟨rfl, ⟨trivial, trivial, trivial, trivial⟩, rfl, fun _ _ => rfl⟩
  -- a.3
  · exact ⟨fun h => h, rfl, ⟨.homo paulusViator, trivial, ⟨rfl, rfl⟩⟩⟩
  -- a.4
  · intro _ hw
    exact ⟨hw, hw, hw, hw, fun h => h⟩

/-- `witnessState` satisfies all core theses of Question 22 (*De Providentia Dei*, `I.q22.a1`–`I.q22.a4`). -/
theorem witness_core_q22 : CoreQ22_Providentia witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  -- a.1
  · exact ⟨rfl, fun _ _ => ⟨.deusActusPurus, rfl, rfl⟩⟩
  -- a.2
  · intro _ _
    exact ⟨trivial, fun _ => trivial, fun _ => trivial⟩
  -- a.3
  · refine ⟨fun _ _ => rfl, ?_⟩
    exact ⟨.panisSubstantia, .angelusMichael, trivial, (by intro h; cases h), ⟨rfl, rfl⟩,
      fun h => h, (by intro h; cases h.2)⟩
  -- a.4
  · refine ⟨?_, ?_⟩
    · exact ⟨.angelusMichael, trivial, rfl, ⟨rfl, rfl⟩⟩
    · exact ⟨.homo petrusViator, trivial, trivial, trivial, fun h => by cases h.2⟩

/-- Main satisfaction theorem: the canonical `Ω₀`-grounded witness satisfies the full `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState :=
  ⟨witness_implicit_premises,
   witness_disputatio,
   witness_core_q19,
   witness_core_q20,
   witness_core_q21,
   witness_core_q22⟩

end FormalSumma.Models.I_Q19_Q22_DeDeoUnoModel
