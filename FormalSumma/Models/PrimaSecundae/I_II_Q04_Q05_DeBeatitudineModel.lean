import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q04_Q05_DeBeatitudine

/-!
@provenance st_id="I-II.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Delectatio", "Visio", "Comprehensio", "RectitudoVoluntatis", "Corpus", "StatusViae", "InVia", "ComprehensorBeatus", "AnimaSeparataBeata", "BonaExteriora", "SocietasAmicorum", "BonumUniversale", "Ratio", "Natura", "Gratia", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Faithful finite model witness for cluster I_II_Q04_Q05_DeBeatitudine (ST I-II, qq. 4-5) grounded in the canonical Thomistic universe Ω₀, proving consistency of RespondeoBody without vacuity."
-/

namespace FormalSumma.Models.I_II_Q04_Q05_DeBeatitudineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q04_Q05_DeBeatitudine
open FormalSumma.Adjudicated.I_II_Q04_Q05_DeBeatitudine

/-- Canonical Thomistic universe witness `Ω₀` containing distinct agents `petrusViator` and `paulusViator`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identity between `witnessUniverse` and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness: `witnessUniverse` (`Ω₀`) has a non-singleton domain of rational agents
(`|witnessUniverse.agents| > 1`, `petrusViator ≠ paulusViator`) and distinct ontological grades
in `omega0Ontologia`.
-/
theorem witness_agents_distinct : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

theorem witness_domain_gt_one : witnessUniverse.agents.length > 1 := by
  decide

theorem witness_ontological_separation :
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    ¬ omega0Ontologia.esseIdemCumEssentia (.homo petrusViator) ∧
    ¬ omega0Ontologia.esseIdemCumEssentia (.homo paulusViator) := by
  refine ⟨rfl, ?_, ?_⟩ <;> intro h <;> cases h

/-- Canonical three-tier `OrdoModalis` separating absolute necessity, suppositional necessity, and fittingness. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Qualified predication of beatitude grounded in `StatusViae` of `petrusViator` (`inVia` vs. `comprehensorBeatus`/`animaSeparataBeata`). -/
def witnessBeatitudoQual : QualifiedPred StatusViae RespectusBeatitudinis where
  simpliciter := fun s => s = .comprehensorBeatus ∨ s = .animaSeparataBeata
  secundumQuid := fun r s => r = .participatioImperfecta ∧ s = petrusViator.statusViae

/-- Real identity vs. conceptual distinction between `communis` and `specialis ratio` of beatitude (`I-II.q5.a8`). -/
def witnessDistRatio : DistinctioReEtRatione Ratio where
  idemRe := fun r1 r2 =>
    (r1 = ratioCommunisBeatitudinis ∨ r1 = ratioSpecialisBeatitudinis) ∧
    (r2 = ratioCommunisBeatitudinis ∨ r2 = ratioSpecialisBeatitudinis)
  differensRatione := fun r1 r2 => r1 ≠ r2

/-- Sound *Disputatio* edge graph across all 16 articles (`I-II.q4.a1`–`q5.a8`), including non-bijective `I-II.q5.a8`. -/
def witnessDisputatioEdge (art : ArticulusId) (src dst : LocusDisputationis) (rel : DisputatioRelatio) : Prop :=
  match art.stId, src, dst, rel with
  | "I-II.q4.a2", .res1, .obj1, .refutedPremise => True
  | "I-II.q4.a2", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q4.a2", .res3, .obj3, .refutedPremise => True
  | "I-II.q4.a3", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q4.a3", .res2, .obj2, .refutedPremise => True
  | "I-II.q4.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q4.a5", .res1, .obj1, .refutedPremise => True
  | "I-II.q4.a5", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q4.a5", .res3, .obj3, .refutedPremise => True
  | "I-II.q4.a5", .res4, .obj4, .distinguishedSecundumQuid => True
  | "I-II.q4.a5", .res5, .obj5, .refutedPremise => True
  | "I-II.q4.a5", .res6, .obj6, .refutedPremise => True
  | "I-II.q5.a8", .respondeoDirecte, .obj1, .answeredDirectlyInRespondeo => True
  | "I-II.q5.a8", .res1, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q5.a8", .res2, .obj3, .refutedPremise => True
  | "I-II.q4.a1", .res1, .obj1, .refutedPremise => True
  | "I-II.q4.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q4.a1", .res3, .obj3, .refutedPremise => True
  | "I-II.q4.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q4.a4", .res2, .obj2, .refutedPremise => True
  | "I-II.q4.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q4.a6", .res1, .obj1, .refutedPremise => True
  | "I-II.q4.a6", .res2, .obj2, .refutedPremise => True
  | "I-II.q4.a6", .res3, .obj3, .refutedPremise => True
  | "I-II.q4.a7", .res1, .obj1, .refutedPremise => True
  | "I-II.q4.a7", .res2, .obj2, .refutedPremise => True
  | "I-II.q4.a7", .res3, .obj3, .refutedPremise => True
  | "I-II.q4.a8", .res1, .obj1, .refutedPremise => True
  | "I-II.q4.a8", .res2, .obj2, .refutedPremise => True
  | "I-II.q4.a8", .res3, .obj3, .refutedPremise => True
  | "I-II.q5.a1", .res1, .obj1, .refutedPremise => True
  | "I-II.q5.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q5.a1", .res3, .obj3, .refutedPremise => True
  | "I-II.q5.a2", .res1, .obj1, .refutedPremise => True
  | "I-II.q5.a2", .res2, .obj2, .refutedPremise => True
  | "I-II.q5.a2", .res3, .obj3, .refutedPremise => True
  | "I-II.q5.a3", .res1, .obj1, .refutedPremise => True
  | "I-II.q5.a3", .res2, .obj2, .refutedPremise => True
  | "I-II.q5.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q5.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q5.a4", .res2, .obj2, .refutedPremise => True
  | "I-II.q5.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q5.a5", .res1, .obj1, .refutedPremise => True
  | "I-II.q5.a5", .res2, .obj2, .refutedPremise => True
  | "I-II.q5.a5", .res3, .obj3, .refutedPremise => True
  | "I-II.q5.a6", .res1, .obj1, .refutedPremise => True
  | "I-II.q5.a6", .res2, .obj2, .refutedPremise => True
  | "I-II.q5.a6", .res3, .obj3, .refutedPremise => True
  | "I-II.q5.a7", .res1, .obj1, .refutedPremise => True
  | "I-II.q5.a7", .res2, .obj2, .refutedPremise => True
  | "I-II.q5.a7", .res3, .obj3, .refutedPremise => True
  | _, _, _, _ => False

/-- Canonical witness state grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState : I_II_Q04_Q05_DeBeatitudineState where
  ip := defaultIP
  modalis := witnessModalis
  visioMedium := ⟨ratioEssentiaDivina, ratioLumenGloria⟩
  estUltimusFinis := fun r => r = ratioEssentiaDivina
  beatitudoQual := witnessBeatitudoQual
  distRatioAppetitus := witnessDistRatio
  disputatioEdge := witnessDisputatioEdge
  disputatioBiiectiva := fun art => art.stId ≠ "I-II.q5.a8"

  -- Q4.a1
  delectatioRequiraturUtConcomitans := True
  delectatioEstEssentiaBeatitudinis := False
  delectatioSequiturVisionemPerSeAccidens := True
  -- Q4.a2
  visioPrincipaliorDelectatione := True
  visioAttingitSubstantiamObiecti := True
  delectatioEstQuietatioVoluntatisInViso := True
  -- Q4.a3
  comprehensioRequiratur := fun
    | .inclusioInfiniti => False
    | .apprehensioPraesentiaeFinis => True
  comprehensioOpponiturDistantiaeSpei := True
  -- Q4.a4
  rectitudoVoluntatisRequiratur := fun _ => petrusViator.graceAndHabits.synderesis = true
  rectitudoNecessariaExSuppositione := True
  -- Q4.a5
  corpusRequiraturInImperfecta := petrusViator.statusViae = .inVia
  corpusRequiraturInPerfecta := fun
    | .adEsse => False
    | .adBeneEsse => True
  animaSeparataHabetBeatitudinemEssentialem := True
  -- Q4.a6
  perfectioCorporisInImperfecta := True
  perfectioCorporisAntecedensInPerfecta := True
  perfectioCorporisConsequensPerRedundantiam := True
  perfectioCorporisEstEssentiaBeatitudinis := False
  -- Q4.a7
  bonaExterioraInstrumentaliterInImperfecta := True
  bonaExterioraEstEssentiaInImperfecta := False
  bonaExterioraNecessariaInPerfecta := False
  -- Q4.a8
  societasAmicorumNecessariaInImperfecta := witnessUniverse.agents.length > 1
  societasAmicorumNecessariaInPerfecta := fun
    | .adEsse => False
    | .adBeneEsse => True
  -- Q5.a1
  homoCapaxBoniUniversalis :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator) ∧
    omega0Ontologia.formaSubstantialis (.homo paulusViator)
  homoPotestBeatitudinemConsequi := True
  -- Q5.a2
  beatiorAlio := fun
    | .exParteObiecti => False
    | .exParteParticipationis => True
  -- Q5.a3
  beatitudoPerfectaInHacVita := False
  beatitudoImperfectaInHacVita :=
    petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
  vitaPraesensSubiectaMalisEtMutabilitati := True
  -- Q5.a4
  beatitudoAmissibilis := fun
    | .beatitudoImperfectaInVia => petrusViator.statusViae = .inVia
    | .beatitudoPerfectaAnimaeSeparatae => False
    | .beatitudoPerfectaComprehensoris => False
  visioEssentiaeDivinaeStabilitVoluntatem := True
  -- Q5.a5
  consecutioPerNaturalia := fun
    | .beatitudoImperfectaInVia => True
    | .beatitudoPerfectaAnimaeSeparatae => False
    | .beatitudoPerfectaComprehensoris => False
  visioDivinaSuperatProportionemNaturaeCreatae :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    ¬ omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  -- Q5.a6
  consecutioPerCreaturamSuperiorem := fun
    | .beatitudoImperfectaInVia => True
    | .beatitudoPerfectaAnimaeSeparatae => False
    | .beatitudoPerfectaComprehensoris => False
  beatitudoPerfectaImmediateASoloDeo :=
    ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  -- Q5.a7
  bonaOperaRequirunturAdFinem := True
  bonaOperaNecessariaExSuppositione := True
  bonaOperaNecessariaAbsolute := False
  deusPotestConferreSineOperibusPraecedentibus := True
  -- Q5.a8
  omnesAppetuntBeatitudinem := fun
    | .communisRatio => True
    | .specialisRatio => False

/-- Non-vacuity certificate: `witnessState` satisfies every article clause and IP bridge of `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q04_Q05_DeBeatitudine.RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- clause_q4_a1
    refine ⟨fun _ => ⟨trivial, id, trivial⟩, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q4_a2
    refine ⟨fun _ => ⟨trivial, trivial, trivial, rfl⟩,
      by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q4_a3
    refine ⟨fun _ => ⟨id, trivial, trivial⟩,
      by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q4_a4
    refine ⟨fun _ => ⟨rfl, rfl, trivial, trivial⟩, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q4_a5
    refine ⟨fun _ => ⟨rfl, id, trivial, trivial⟩,
      by dsimp [witnessState]; decide, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- clause_q4_a6
    refine ⟨fun _ => ⟨trivial, trivial, trivial, id⟩, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q4_a7
    refine ⟨fun _ => ⟨trivial, id, id⟩, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q4_a8
    refine ⟨fun _ => ⟨witness_domain_gt_one, id, trivial⟩, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q5_a1
    refine ⟨fun _ => ⟨⟨trivial, trivial⟩, trivial⟩, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q5_a2
    refine ⟨fun _ => ⟨id, trivial⟩, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q5_a3
    refine ⟨fun _ => ⟨id, ⟨rfl, rfl⟩, trivial, ?_, ⟨rfl, rfl⟩⟩, ?_⟩
    · intro h
      rcases h with h | h <;> cases h
    · exact ⟨by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q5_a4
    refine ⟨fun _ => ⟨rfl, id, id, trivial⟩, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q5_a5
    refine ⟨fun _ => ⟨trivial, id, id, ⟨rfl, ?_⟩⟩, ?_⟩
    · intro h; cases h
    · exact ⟨by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q5_a6
    refine ⟨fun _ => ⟨trivial, id, id, ?_⟩, ?_⟩
    · intro h; exact h rfl
    · exact ⟨by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q5_a7
    refine ⟨fun _ => ⟨trivial, trivial, trivial, id, trivial⟩, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, trivial, trivial, trivial⟩
  · -- clause_q5_a8
    refine ⟨fun _ => ⟨trivial, id, ⟨Or.inl rfl, Or.inr rfl⟩,
      by dsimp [witnessState, witnessDistRatio, ratioCommunisBeatitudinis, ratioSpecialisBeatitudinis]; decide⟩,
      ?_, trivial, trivial, trivial⟩
    intro h
    exact h rfl

end FormalSumma.Models.I_II_Q04_Q05_DeBeatitudineModel
