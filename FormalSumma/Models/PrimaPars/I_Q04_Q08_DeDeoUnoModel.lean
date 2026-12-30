import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q04_Q08_DeDeoUno

/-!
@provenance st_id="I.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Perfectio", "ActusPurus", "IpsumEsseSubsistens", "Similitudo", "AnalogiaEntis", "Ens", "Bonum", "Infinitus", "Ubique", "PerEssentiam", "PerPraesentiam", "PerPotentiam", "Simpliciter", "SecundumQuid"]
@english_summary "Canonical Ω₀ model witness for FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno (ST I, qq. 4-8, 21 articles). Grounded in CanonicalThomisticUniverse Ω₀, omega0Ontologia, petrusViator, and paulusViator, proving non-triviality (|D| > 1) and full satisfaction of RespondeoBody."
-/

namespace FormalSumma.Models.I_Q04_Q08_DeDeoUnoModel

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q04_Q08_DeDeoUno
open FormalSumma.Models
open FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno

/-- Witness universe anchored directly to the canonical Thomistic universe `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identity between `witnessUniverse` and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Zero-based index for `ObjectionTag` to encode exact *Disputatio* objection counts. -/
private def objectionIndex : ObjectionTag → Nat
  | .obj1 => 0
  | .obj2 => 1
  | .obj3 => 2
  | .obj4 => 3
  | .obj5 => 4
  | .obj6 => 5

/-- Zero-based index for `ReplyTag` to encode exact *Disputatio* reply counts. -/
private def replyIndex : ReplyTag → Nat
  | .res1 => 0
  | .res2 => 1
  | .res3 => 2
  | .res4 => 3
  | .res5 => 4
  | .res6 => 5

/-- Classical propositional modal frame preserving necessity, supposition, fittingness, and possibility. -/
private def omega0OrdoModalis : OrdoModalis where
  necessariumAbsolute := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/--
@non_trivial_witness
Canonical `I_Q04_Q08_DeDeoUnoState` grounded directly in `Ω₀` (`omega0Ontologia`, `EntitasUniversi`,
`petrusViator`, and `paulusViator`). Populates all ontological grades from `actusPurusDeus` through
`speciesSacramentalisSineSubiecto`, assigns distinct appetitive divisions of goodness across `petrusViator`
(`honestum`) and `paulusViator` (`utile`), and encodes all 21 packet-faithful *Disputatio* topologies
(including the 6 non-bijective articles).
-/
def witnessState : FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.I_Q04_Q08_DeDeoUnoState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := omega0OrdoModalis
  deus := .deusActusPurus
  Magnitudo := Nat
  Multitudo := Nat
  Locus := Nat
  hasObjection := fun a o => objectionIndex o < (disputatioOf a).objectionCount
  hasSedContra := fun _ _ => True
  hasReply := fun a r => replyIndex r < (disputatioOf a).replyCount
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
  bonumSubDivisione := fun d x =>
    match d with
    | .honestum => x = .deusActusPurus ∨ x = .homo petrusViator
    | .utile => x = .homo paulusViator ∨ x = .panisSubstantia
    | .delectabile =>
        x = .angelusMichael ∨ x = .albedoInhaerens ∨ x = .speciesEucharisticaSineSubiecto
  bonumPraecipue := fun x => x = .deusActusPurus
  summumBonum := ⟨fun x => x = .deusActusPurus, fun _ x => x = .deusActusPurus⟩
  bonusPerEssentiam := fun x => x = .deusActusPurus
  bonumPerParticipationem := fun x => x ≠ .deusActusPurus
  perfectioTriplexIdenticaEss := fun x => x = .deusActusPurus
  bonitasDivinaPrincipium := fun x => x = .deusActusPurus
  causaDeiModus := fun x c =>
    x = .deusActusPurus ∧ (c = .efficiens ∨ c = .exemplaris ∨ c = .finalis)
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

private theorem gradus_eq_actusPurus_iff (x : EntitasUniversi) :
    omega0Ontologia.gradus x = GradusEntis.actusPurusDeus ↔ x = .deusActusPurus := by
  cases x <;> simp [omega0Ontologia, gradusOf]

private theorem gradus_ne_actusPurus_imp_ne (x : EntitasUniversi)
    (hx : omega0Ontologia.gradus x ≠ GradusEntis.actusPurusDeus) :
    x ≠ .deusActusPurus := by
  intro hEq
  exact hx ((gradus_eq_actusPurus_iff x).mpr hEq)

/--
@non_trivial_witness
Distinctness theorem proving `|D| > 1` for both the `Ω₀` rational-agent roster (`petrusViator ≠ paulusViator`)
and the embedded carrier `witnessState.U = EntitasUniversi`.
-/
theorem witness_non_trivial_distinct_agents :
    petrusViator ≠ paulusViator ∧
    (EntitasUniversi.homo petrusViator : witnessState.U) ≠
      EntitasUniversi.homo paulusViator ∧
    witnessUniverse.agents.length > 1 := by
  refine ⟨omega0_non_trivial_agents, ?_, by decide⟩
  intro hEq
  cases hEq

/-- `witnessState` satisfies the full adjudicated `RespondeoBody` across all 21 articles of ST I, qq. 4-8. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q04_Q08_DeDeoUno.RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, fun _ _ _ _ h => h, fun _ _ h => h, ?_⟩
    · exact ⟨by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        trivial,
        by dsimp [witnessState, replyIndex, disputatioOf]; decide,
        by dsimp [witnessState, replyIndex, disputatioOf]; decide,
        by dsimp [witnessState, replyIndex, disputatioOf]; decide,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide, rfl⟩
    · exact ⟨by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        trivial,
        by dsimp [witnessState, replyIndex, disputatioOf]; decide,
        by dsimp [witnessState, replyIndex, disputatioOf]; decide,
        by dsimp [witnessState, replyIndex, disputatioOf]; decide,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide, rfl⟩
    · exact ⟨by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        trivial,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide, rfl⟩
    · exact ⟨by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        trivial,
        fun r hr => by cases r <;> simp [witnessState, replyIndex, disputatioOf] at hr,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide, rfl⟩
    · exact ⟨by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        trivial,
        by dsimp [witnessState, replyIndex, disputatioOf]; decide,
        by dsimp [witnessState, replyIndex, disputatioOf]; decide,
        by dsimp [witnessState, replyIndex, disputatioOf]; decide,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide, rfl⟩
    · exact ⟨by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        by dsimp [witnessState, objectionIndex, disputatioOf]; decide,
        trivial,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide, rfl⟩
    · intro a
      cases a <;> decide
  · -- CoreQ4_PerfectioEtSimilitudo
    refine ⟨⟨rfl, rfl, trivial, rfl, (fun _ hx => ⟨hx, hx⟩), rfl, rfl⟩,
            ⟨rfl, rfl, fun _ _ => ⟨rfl, rfl⟩, rfl⟩, ?_⟩
    intro c hc
    have hNe : c ≠ .deusActusPurus := gradus_ne_actusPurus_imp_ne c hc
    refine ⟨(fun ⟨h, _⟩ => by cases h), (fun ⟨h, _⟩ => by cases h), fun _ => ?_⟩
    exact ⟨⟨rfl, hNe, rfl⟩, fun h => h.2.1 rfl, Or.inr rfl, ⟨hNe, rfl⟩, fun h => h.1 rfl⟩
  · -- CoreQ5_BonumInCommuni
    refine ⟨⟨trivial, (by dsimp [witnessState]; decide), fun _ _ => Or.inl trivial, fun _ _ => trivial,
             fun _ => ⟨fun h => ⟨trivial, h⟩, fun ⟨_, h⟩ => h⟩⟩,
            ⟨⟨rfl, rfl⟩, (by dsimp [witnessState]; decide), trivial⟩,
            fun _ _ => ⟨trivial, trivial, trivial⟩,
            ⟨⟨rfl, rfl⟩, rfl, rfl, rfl, fun _ hc h => hc h⟩,
            fun _ => ⟨fun _ => ⟨trivial, trivial, trivial⟩, fun _ => trivial⟩,
            ?_⟩
    intro x hx
    cases hx with
    | inl hDeus =>
      exact Or.inl (Or.inl hDeus)
    | inr hHum =>
      cases hHum with
      | inl hPetrus => exact Or.inl (Or.inr hPetrus)
      | inr hPaulus => exact Or.inr (Or.inl (Or.inl hPaulus))
  · -- CoreQ6_BonitasDei
    refine ⟨⟨rfl, rfl, trivial, rfl, ⟨rfl, Or.inl rfl⟩⟩,
            ⟨rfl, fun _ h => h.2 rfl, fun x hx hS => (gradus_ne_actusPurus_imp_ne x hx) hS⟩,
            ⟨?_, ?_⟩,
            ⟨rfl, ⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, Or.inl rfl⟩,
             ⟨rfl, Or.inr (Or.inr rfl)⟩, ?_⟩⟩
    · intro x
      refine ⟨⟨fun h => (gradus_eq_actusPurus_iff x).mpr h,
               fun h => (gradus_eq_actusPurus_iff x).mp h⟩, ?_⟩
      intro hEq
      exact ⟨hEq, hEq, fun hNe => hNe hEq⟩
    · intro x hx
      have hNe : x ≠ .deusActusPurus := gradus_ne_actusPurus_imp_ne x hx
      exact ⟨hNe, fun _ => hNe⟩
    · intro x hx _
      have hNe : x ≠ .deusActusPurus := gradus_ne_actusPurus_imp_ne x hx
      exact ⟨hNe, hNe, hNe, hNe⟩
  · -- CoreQ7_InfinitasDei
    refine ⟨⟨rfl, (fun h => h rfl), ⟨rfl, rfl⟩, rfl, (fun ⟨h, _⟩ => by cases h), rfl⟩,
            ⟨?_, ?_, fun _ _ h => h⟩,
            ⟨fun ⟨_, h⟩ => h, fun _ _ h => h⟩,
            ⟨fun _ ⟨_, h⟩ => h, fun _ _ => ⟨id, id⟩, ⟨(0 : Nat), trivial⟩⟩⟩
    · intro x
      exact ⟨fun h => (gradus_eq_actusPurus_iff x).mpr h,
             fun h => (gradus_eq_actusPurus_iff x).mp h⟩
    · intro x hx
      have hNe : x ≠ .deusActusPurus := gradus_ne_actusPurus_imp_ne x hx
      exact ⟨hNe, hNe, hNe⟩
  · -- CoreQ8_ExistentiaDeiInRebus
    refine ⟨?_,
            ⟨rfl, ⟨rfl, rfl⟩, (fun ⟨h, _⟩ => by cases h), (fun ⟨h, _⟩ => by cases h),
             fun _ => ⟨⟨rfl, rfl⟩, (fun ⟨h, _⟩ => by cases h), (fun ⟨h, _⟩ => by cases h)⟩⟩,
            ?_,
            ⟨?_, rfl, rfl⟩⟩
    · intro x hx
      have hNe : x ≠ .deusActusPurus := gradus_ne_actusPurus_imp_ne x hx
      exact ⟨⟨rfl, hNe⟩, ⟨rfl, hNe⟩, ⟨rfl, hNe⟩, ⟨rfl, hNe⟩, ⟨rfl, hNe⟩, id, id⟩
    · intro x hx
      have hNe : x ≠ .deusActusPurus := gradus_ne_actusPurus_imp_ne x hx
      exact ⟨⟨⟨Or.inl rfl, rfl, hNe⟩, ⟨hNe, rfl⟩⟩,
             ⟨⟨Or.inr (Or.inl rfl), rfl, hNe⟩, ⟨hNe, rfl⟩⟩,
             ⟨⟨Or.inr (Or.inr rfl), rfl, hNe⟩, ⟨rfl, hNe⟩⟩⟩
    · intro x
      exact ⟨fun h => (gradus_eq_actusPurus_iff x).mpr h,
             fun h => (gradus_eq_actusPurus_iff x).mp h⟩

end FormalSumma.Models.I_Q04_Q08_DeDeoUnoModel
