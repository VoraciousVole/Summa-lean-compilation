import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q64_Q67_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Motus", "Virtus", "Simpliciter", "SecundumSe", "Iustitia", "MediumRei", "MediumRationis", "Esse", "Accidens", "PerAccidens", "Natura", "Habitus", "SecundumQuid", "PeccatumMortale", "Substantia", "PerSe", "Beatitudo", "Fruitio", "StatusViae", "InVia", "ComprehensorBeatus", "AnimaSeparataBeata"]
@english_summary "Canonical non-trivial Ω₀ model witness for cluster I_II_Q64_Q67_DeHabitibusEtVirtutibus (ST I-II, qq. 64-67, 21 articles on the mean, connection, equality/comparison, and eschatological duration of virtues), instantiating I_II_Q64_Q67_DeHabitibusEtVirtutibusState over Ω₀, omega0Ontologia, petrusViator, and paulusViator, and proving RespondeoBody witnessState cleanly with zero unproven placeholders."
-/

namespace FormalSumma.Models.I_II_Q64_Q67_DeHabitibusEtVirtutibusModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q64_Q67_DeHabitibusEtVirtutibus
open FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus

/-! ## Canonical Ω₀ Grounding Definitions -/

/-- Canonical model universe anchored directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Decidable Scholastic *Disputatio* edge predicate preserving all 4 non-bijective articles. -/
def canonicalDisputatioEdgeBool (stId : String)
    (src dst : LocusDisputationis) (rel : DisputatioRelatio) : Bool :=
  match stId, src, dst, rel with
  | "I-II.q64.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q64.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q64.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q64.a2", .respondeo, .obj1, .directRespondeo => true
  | "I-II.q64.a2", .respondeo, .obj2, .directRespondeo => true
  | "I-II.q64.a2", .respondeo, .obj3, .directRespondeo => true
  | "I-II.q64.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q64.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q64.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q64.a4", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q64.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q64.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q65.a1", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q65.a1", .respondeo, .obj2, .directRespondeo => true
  | "I-II.q65.a1", .res2, .obj3, .refutedPremise => true
  | "I-II.q65.a1", .res3, .obj4, .refutedPremise => true
  | "I-II.q65.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q65.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q65.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q65.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q65.a3", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q65.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q65.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q65.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q65.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q65.a5", .res1, .obj1, .refutedPremise => true
  | "I-II.q65.a5", .res2, .obj2, .refutedPremise => true
  | "I-II.q65.a5", .res3, .obj3, .refutedPremise => true
  | "I-II.q66.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q66.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q66.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q66.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q66.a2", .res1, .obj2, .refutedPremise => true
  | "I-II.q66.a2", .res1, .obj3, .refutedPremise => true
  | "I-II.q66.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q66.a3", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q66.a3", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q66.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q66.a4", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q66.a4", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q66.a4", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q66.a5", .res1, .obj1, .refutedPremise => true
  | "I-II.q66.a5", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q66.a5", .res3, .obj3, .refutedPremise => true
  | "I-II.q66.a5", .res4, .obj4, .refutedPremise => true
  | "I-II.q66.a6", .res1, .obj1, .refutedPremise => true
  | "I-II.q66.a6", .res2, .obj2, .refutedPremise => true
  | "I-II.q66.a6", .res3, .obj3, .refutedPremise => true
  | "I-II.q67.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q67.a1", .respondeo, .obj2, .directRespondeo => true
  | "I-II.q67.a1", .res2, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q67.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q67.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q67.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q67.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q67.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q67.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q67.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q67.a4", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q67.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q67.a5", .res1, .obj1, .refutedPremise => true
  | "I-II.q67.a5", .res2, .obj2, .refutedPremise => true
  | "I-II.q67.a5", .res3, .obj3, .refutedPremise => true
  | "I-II.q67.a6", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q67.a6", .res2, .obj2, .refutedPremise => true
  | "I-II.q67.a6", .res3, .obj3, .refutedPremise => true
  | _, _, _, _ => false

/--
Adjudicated `I_II_Q64_Q67_DeHabitibusEtVirtutibusState` instantiated directly over `Ω₀`,
`omega0Ontologia`, `petrusViator` (habitual charity, infused virtues, and acquired justice),
and `paulusViator` (in via without charity).
-/
def witnessState :
    FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.I_II_Q64_Q67_DeHabitibusEtVirtutibusState where
  ip := defaultIP
  disputatioEdge := fun a src dst rel => canonicalDisputatioEdgeBool a.stId src dst rel = true

  -- Q64 aa. 1-4: Mean of virtues
  virtusMoralisConsistitInMedio :=
    ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  bonumVirtutisConformitasAdRegulamRationis :=
    ∀ a ∈ Ω₀.agents, omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis
  mediumVirtutisMoralis := fun g m =>
    ((g = .cumPassionibus ∧ m = .mediumRationis) ∨
     g = .iustitiaCumOperationibus) ∧
    petrusViator ∈ Ω₀.agents
  virtusIntellectualisSpeculativaInMedioVeritatis :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  prudentiaMensuraturAReEtRegulatMorales :=
    petrusViator.graceAndHabits.infusedVirtues = true
  theologicaeInMedio :=
    { simpliciter  := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
      secundumQuid := fun r _ =>
        r = .perAccidensQuoadNos ∧ omega0Ontologia.habetPotentiamPass (.homo petrusViator) }

  -- Q65 aa. 1-5: Connection of virtues
  virtutesMoralesConnexae :=
    { simpliciter  := fun g =>
        g = .perfectaCumPrudentiaVelCaritate ∧ petrusViator.graceAndHabits.charity = true
      secundumQuid := fun _ g =>
        g = .imperfectaSinePrudentia ∧ paulusViator.graceAndHabits.charity = false }
  scientiaeEtArtesNonConnexae := petrusViator ≠ paulusViator
  moralesSineCaritate :=
    { simpliciter  := fun _ => paulusViator.graceAndHabits.charity = true
      secundumQuid := fun _ origo =>
        origo = .acquisita ∧ petrusViator.graceAndHabits.acquiredJustice = true }
  peccatumMortaleTollitOmnesInfusas :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  caritasInfusaCumOmnibusMoralibus :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.infusedVirtues = true
  fidesEtSpesInformesSineCaritate :=
    paulusViator.graceAndHabits.charity = false ∧ paulusViator.characters.baptism = true
  fidesEtSpesPerfectaeExiguntCaritatem :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.sanctifyingGrace = true
  caritasSineFideEtSpeInVia := paulusViator.graceAndHabits.charity = true

  -- Q66 aa. 1-6: Equality and comparison of virtues
  virtusMaiorVelMinor := fun r => match r with
    | .formaliterExSpecieVelRatione =>
      omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
    | .intensiveInSubiecto =>
      petrusViator.graceAndHabits.charity ≠ paulusViator.graceAndHabits.charity
  virtusInSuaRationeFormaliEstMaximum :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  virtutesInEodemAequales := fun m =>
    m = .aequalitasProportionis ∧ petrusViator ∈ Ω₀.agents
  intellectualisNobiliorMoraliSimpliciter :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  moralisNobiliorIntellectuali :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ =>
        r = .secundumMotumAppetitusAdActum ∧
        omega0Ontologia.habetPotentiamPass (.homo petrusViator) }
  relatioIustitiae :=
    { ipsaResIusta := fun _ => petrusViator.graceAndHabits.acquiredJustice = true
      ratioIuris   := fun _ _ => ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
      species      := fun _ => .iusNaturale
      estAlteritas := fun _ => petrusViator ≠ paulusViator }
  iustitiaPraecipuaInterMoralesSimpliciter :=
    petrusViator.graceAndHabits.acquiredJustice = true
  fortitudoEtTemperantiaPostIustitiam := petrusViator ≠ paulusViator
  sapientiaMaximaIntellectualium :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  sapientiaContemplatCausaAltissimaEtIudicatPrincipia :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  caritasMaximaTheologicarum := petrusViator.graceAndHabits.charity = true
  amorSuperatCognitionemInHisQuaeSuntSupraHominem :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)

  -- Q67 aa. 1-6: Duration of virtues after this life
  virtusMoralisPostMortem := fun s p =>
    (s = .comprehensorBeatus ∨ s = .animaSeparataBeata) ∧
    p = .formaliterSecundumRectitudinemRationis ∧
    (stepMors petrusViator s).personId = petrusViator.personId
  virtusIntellectualisManetInIntellectuPossibili :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  phantasmataCorruptibiliaNonManent :=
    omega0Ontologia.materiaPrima (.homo petrusViator)
  virtusTheologicaManetInGloria := fun s g =>
    s = .comprehensorBeatus ∧ g = .caritas ∧
    (stepMors petrusViator .comprehensorBeatus).graceAndHabits.charity = true
  desideriumGloriaeCorporisSineSpeArdua :=
    (stepMors petrusViator .animaSeparataBeata).statusViae = .animaSeparataBeata
  fidesEtSpesIdenticeEvacuanturInGloria :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  imperfectioCaritatisInViaEstPerAccidens :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  caritasViaEtGloria :=
    { idemRe          := fun _ _ =>
        (stepMors petrusViator .comprehensorBeatus).personId = petrusViator.personId
      differensRatione := fun a b => a ≠ b }

/-! ## `@non_trivial_witness`: Domain Cardinality `|D| > 1` and Asymmetry -/

/--
@non_trivial_witness
Proves that the carrier domain over `witnessUniverse = Ω₀` contains strictly more than one
rational agent (`petrusViator ≠ paulusViator`, `|Ω₀.agents| = 2 > 1`), distinct ontological
grades (`deusActusPurus` vs. `homo petrusViator` vs. `panisSubstantia`), and habit/charity
asymmetry (`petrusViator.graceAndHabits.charity = true`, `paulusViator.graceAndHabits.charity = false`).
-/
theorem witness_agents_distinct : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

theorem witness_domain_card_gt_one :
    ∃ a b : RationalAgentState, a ∈ witnessUniverse.agents ∧ b ∈ witnessUniverse.agents ∧ a ≠ b :=
  ⟨petrusViator, paulusViator, by decide, by decide, omega0_non_trivial_agents⟩

theorem witness_entities_distinct :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator := by
  decide

theorem witness_habit_asymmetry :
    petrusViator.graceAndHabits.charity = true ∧
    paulusViator.graceAndHabits.charity = false ∧
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    paulusViator.graceAndHabits.acquiredJustice = false := by
  decide

/-! ## Helper Lemmas over `Ω₀` -/

private theorem omega0_petrus_mem : petrusViator ∈ Ω₀.agents :=
  List.mem_cons_self

private theorem omega0_all_synderesis : ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true := by
  intro a ha
  simp [Ω₀] at ha
  rcases ha with rfl | rfl <;> rfl

private theorem omega0_all_rational_gradus :
    ∀ a ∈ Ω₀.agents, omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis := by
  intro _ _
  rfl

private theorem omega0_petrus_passive :
    omega0Ontologia.habetPotentiamPass (.homo petrusViator) := by
  intro h
  cases h

private theorem omega0_deus_not_passive :
    ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus :=
  fun h => h rfl

private theorem omega0_paulus_not_charity :
    ¬ (paulusViator.graceAndHabits.charity = true) := by
  decide

private theorem omega0_charity_diff :
    petrusViator.graceAndHabits.charity ≠ paulusViator.graceAndHabits.charity := by
  decide

/-! ## Main Satisfaction Theorem: `RespondeoBody witnessState` -/

/--
@provenance st_id="I-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Iustitia", "MediumRei", "MediumRationis", "Simpliciter", "SecundumQuid", "StatusViae"]
@english_summary "Proves that the canonical Ω₀-grounded state `witnessState` satisfies the entire 21-article `RespondeoBody` conjunction of cluster `I_II_Q64_Q67_DeHabitibusEtVirtutibus`."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_⟩
  -- RespondeoBodyQ64 (aa. 1-4)
  · refine ⟨?_, ?_, ?_, ?_⟩
    -- q64.a1
    · exact ⟨fun _ => ⟨omega0_all_synderesis, omega0_all_rational_gradus⟩, ⟨rfl, rfl, rfl⟩⟩
    -- q64.a2
    · refine ⟨fun _ => ⟨⟨Or.inl ⟨rfl, rfl⟩, omega0_petrus_mem⟩, ?_, ⟨Or.inr rfl, omega0_petrus_mem⟩, ⟨Or.inr rfl, omega0_petrus_mem⟩⟩, rfl, rfl, rfl⟩
      intro h
      rcases h.1 with ⟨_, hEq⟩ | hEq <;> cases hEq
    -- q64.a3
    · exact ⟨fun _ => ⟨rfl, rfl⟩, ⟨rfl, rfl, rfl⟩⟩
    -- q64.a4
    · refine ⟨fun _ => ⟨omega0_deus_not_passive, ?_, ⟨rfl, omega0_petrus_passive⟩⟩, rfl, rfl, rfl⟩
      intro h
      cases h.1
  -- RespondeoBodyQ65 (aa. 1-5)
  · refine ⟨?_, ?_, ?_, ?_, ?_⟩
    -- q65.a1
    · refine ⟨fun _ => ⟨⟨rfl, rfl⟩, ?_, ⟨rfl, rfl⟩, omega0_non_trivial_agents⟩, rfl, rfl, rfl, rfl⟩
      intro h
      cases h.1
    -- q65.a2
    · refine ⟨fun _ => ⟨omega0_paulus_not_charity, ⟨rfl, rfl⟩, omega0_paulus_not_charity, ?_, rfl⟩, ⟨rfl, rfl, rfl⟩⟩
      intro h
      cases h.1
    -- q65.a3
    · exact ⟨fun _ => ⟨rfl, rfl⟩, rfl, rfl, rfl⟩
    -- q65.a4
    · exact ⟨fun _ => ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩, ⟨rfl, rfl, rfl⟩⟩
    -- q65.a5
    · exact ⟨fun _ => omega0_paulus_not_charity, ⟨rfl, rfl, rfl⟩⟩
  -- RespondeoBodyQ66 (aa. 1-6)
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    -- q66.a1
    · exact ⟨fun _ => ⟨rfl, omega0_charity_diff, rfl⟩, ⟨rfl, rfl, rfl⟩⟩
    -- q66.a2
    · refine ⟨fun _ => ⟨⟨rfl, omega0_petrus_mem⟩, ?_⟩, rfl, rfl, rfl, rfl⟩
      intro h
      cases h.1
    -- q66.a3
    · refine ⟨fun _ => ⟨rfl, omega0_non_trivial_agents, ⟨rfl, omega0_petrus_passive⟩, ?_⟩, rfl, rfl, rfl⟩
      intro h
      cases h.1
    -- q66.a4
    · exact ⟨fun _ => ⟨rfl, omega0_non_trivial_agents, rfl, omega0_non_trivial_agents⟩, rfl, rfl, rfl⟩
    -- q66.a5
    · exact ⟨fun _ => ⟨rfl, rfl⟩, rfl, rfl, rfl, rfl⟩
    -- q66.a6
    · exact ⟨fun _ => ⟨rfl, (fun h => GradusEntis.noConfusion h)⟩, ⟨rfl, rfl, rfl⟩⟩
  -- RespondeoBodyQ67 (aa. 1-6)
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    -- q67.a1
    · refine ⟨fun _ => ⟨⟨Or.inl rfl, rfl, rfl⟩, ?_, ⟨Or.inr rfl, rfl, rfl⟩, ?_⟩, rfl, rfl, rfl⟩
      · intro h
        cases h.2.1
      · intro h
        cases h.2.1
    -- q67.a2
    · exact ⟨fun _ => ⟨rfl, trivial⟩, ⟨rfl, rfl, rfl⟩⟩
    -- q67.a3
    · refine ⟨fun _ => ?_, ⟨rfl, rfl, rfl⟩⟩
      intro h
      cases h.2.1
    -- q67.a4
    · refine ⟨fun _ => ⟨?_, rfl⟩, rfl, rfl, rfl⟩
      intro h
      cases h.2.1
    -- q67.a5
    · refine ⟨fun _ => ⟨(fun h => StatusViae.noConfusion h), ?_, ?_⟩, ⟨rfl, rfl, rfl⟩⟩
      · intro h
        cases h.2.1
      · intro h
        cases h.2.1
    -- q67.a6
    · exact ⟨fun _ => ⟨⟨rfl, rfl, rfl⟩, (fun h => CausalitasModus.noConfusion h), rfl, (fun h => HabitusCaritatis.noConfusion h)⟩, rfl, rfl, rfl⟩

/-- Aggregate certificate invoking `thm_cluster_all_21` over `witnessState`. -/
theorem witness_satisfies_all_21 :
    witnessState.virtusMoralisConsistitInMedio ∧
    witnessState.iustitiaPraecipuaInterMoralesSimpliciter ∧
    witnessState.caritasMaximaTheologicarum ∧
    witnessState.virtusTheologicaManetInGloria .comprehensorBeatus .caritas :=
  let h := thm_cluster_all_21 witnessState witness_satisfies_body
  ⟨h.1, h.2.2.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

end FormalSumma.Models.I_II_Q64_Q67_DeHabitibusEtVirtutibusModel
