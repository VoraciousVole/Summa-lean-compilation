import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q04_Q05_DeBeatitudine

/-!
@provenance st_id="I-II.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Delectatio", "Visio", "Corpus", "StatusViae", "InVia", "Natura", "Gratia", "Ratio"]
@english_summary "Adversarial mutant suite for I_II_Q04_Q05_DeBeatitudine (ST I-II, qq. 4-5): dual-proves refutation by RespondeoBody and counterfeit satisfiability for five doctrinal objections and historical counter-positions without importing the Model file."
-/

namespace FormalSumma.Mutants.I_II_Q04_Q05_DeBeatitudineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q04_Q05_DeBeatitudine
open FormalSumma.Adjudicated.I_II_Q04_Q05_DeBeatitudine

private def mutantModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

private def mutantBeatitudoQual : QualifiedPred StatusViae RespectusBeatitudinis where
  simpliciter := fun s => s = .comprehensorBeatus ∨ s = .animaSeparataBeata
  secundumQuid := fun r s => r = .participatioImperfecta ∧ s = petrusViator.statusViae

private def mutantDistRatio : DistinctioReEtRatione Ratio where
  idemRe := fun r1 r2 =>
    (r1 = ratioCommunisBeatitudinis ∨ r1 = ratioSpecialisBeatitudinis) ∧
    (r2 = ratioCommunisBeatitudinis ∨ r2 = ratioSpecialisBeatitudinis)
  differensRatione := fun r1 r2 => r1 ≠ r2

private def mutantDisputatioEdge (art : ArticulusId) (src dst : LocusDisputationis) (rel : DisputatioRelatio) : Prop :=
  match art.stId, src, dst, rel with
  | "I-II.q4.a1", .res1, .obj1, .refutedPremise => True
  | "I-II.q4.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q4.a1", .res3, .obj3, .refutedPremise => True
  | "I-II.q4.a2", .res1, .obj1, .refutedPremise => True
  | "I-II.q4.a2", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q4.a2", .res3, .obj3, .refutedPremise => True
  | "I-II.q4.a3", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q4.a3", .res2, .obj2, .refutedPremise => True
  | "I-II.q4.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q4.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q4.a4", .res2, .obj2, .refutedPremise => True
  | "I-II.q4.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q4.a5", .res1, .obj1, .refutedPremise => True
  | "I-II.q4.a5", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q4.a5", .res3, .obj3, .refutedPremise => True
  | "I-II.q4.a5", .res4, .obj4, .distinguishedSecundumQuid => True
  | "I-II.q4.a5", .res5, .obj5, .refutedPremise => True
  | "I-II.q4.a5", .res6, .obj6, .refutedPremise => True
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
  | "I-II.q5.a8", .respondeoDirecte, .obj1, .answeredDirectlyInRespondeo => True
  | "I-II.q5.a8", .res1, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q5.a8", .res2, .obj3, .refutedPremise => True
  | _, _, _, _ => False

/-- Baseline state constructed independently from the Model file for single-field counterfeit mutations. -/
private def counterfeitBase : I_II_Q04_Q05_DeBeatitudineState where
  ip := defaultIP
  modalis := mutantModalis
  visioMedium := ⟨ratioEssentiaDivina, ratioLumenGloria⟩
  estUltimusFinis := fun r => r = ratioEssentiaDivina
  beatitudoQual := mutantBeatitudoQual
  distRatioAppetitus := mutantDistRatio
  disputatioEdge := mutantDisputatioEdge
  disputatioBiiectiva := fun art => art.stId ≠ "I-II.q5.a8"
  delectatioRequiraturUtConcomitans := (stepGratia paulusViator).graceAndHabits.charity = true
  delectatioEstEssentiaBeatitudinis := petrusViator = paulusViator
  delectatioSequiturVisionemPerSeAccidens :=
    omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens
  visioPrincipaliorDelectatione := christusComprehensorHumanitas.statusViae = .comprehensorBeatus
  visioAttingitSubstantiamObiecti := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  delectatioEstQuietatioVoluntatisInViso :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  comprehensioRequiratur := fun
    | .inclusioInfiniti => omega0Ontologia.habetPotentiamPass .deusActusPurus
    | .apprehensioPraesentiaeFinis => petrusViator.graceAndHabits.charity = true
  comprehensioOpponiturDistantiaeSpei := paulusViator.statusViae = .inVia
  rectitudoVoluntatisRequiratur := fun _ =>
    (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  rectitudoNecessariaExSuppositione := petrusViator.graceAndHabits.sanctifyingGrace = true
  corpusRequiraturInImperfecta := omega0Ontologia.materiaPrima (.homo petrusViator)
  corpusRequiraturInPerfecta := fun
    | .adEsse => omega0Ontologia.gradus .habitusQualitasInhaerens = .substantiaCompositaRationalis
    | .adBeneEsse => omega0Ontologia.formaSubstantialis (.homo petrusViator)
  animaSeparataHabetBeatitudinemEssentialem :=
    christusComprehensorHumanitas.graceAndHabits.sanctifyingGrace = true
  perfectioCorporisInImperfecta := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  perfectioCorporisAntecedensInPerfecta := omega0Ontologia.formaSubstantialis (.homo paulusViator)
  perfectioCorporisConsequensPerRedundantiam :=
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  perfectioCorporisEstEssentiaBeatitudinis :=
    omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  bonaExterioraInstrumentaliterInImperfecta := petrusViator ∈ Ω₀.agents
  bonaExterioraEstEssentiaInImperfecta := paulusViator.graceAndHabits.sanctifyingGrace = true
  bonaExterioraNecessariaInPerfecta :=
    christusComprehensorHumanitas.statusViae = .inVia
  societasAmicorumNecessariaInImperfecta := petrusViator ≠ paulusViator
  societasAmicorumNecessariaInPerfecta := fun
    | .adEsse => petrusViator = paulusViator
    | .adBeneEsse => Ω₀.agents.length > 1
  homoCapaxBoniUniversalis :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  homoPotestBeatitudinemConsequi :=
    (stepMors (stepGratia paulusViator) .comprehensorBeatus).statusViae = .comprehensorBeatus
  beatiorAlio := fun
    | .exParteObiecti => petrusViator = paulusViator
    | .exParteParticipationis => petrusViator.graceAndHabits ≠ paulusViator.graceAndHabits
  beatitudoPerfectaInHacVita := paulusViator.statusViae = .comprehensorBeatus
  beatitudoImperfectaInHacVita := petrusViator.statusViae = .inVia
  vitaPraesensSubiectaMalisEtMutabilitati :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  beatitudoAmissibilis := fun
    | .beatitudoImperfectaInVia =>
      (stepActus petrusViator false true).graceAndHabits.charity = false
    | .beatitudoPerfectaAnimaeSeparatae => petrusViator = paulusViator
    | .beatitudoPerfectaComprehensoris => christusComprehensorHumanitas.statusViae = .inVia
  visioEssentiaeDivinaeStabilitVoluntatem := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  consecutioPerNaturalia := fun
    | .beatitudoImperfectaInVia =>
      (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
    | .beatitudoPerfectaAnimaeSeparatae =>
      omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCompositaRationalis
    | .beatitudoPerfectaComprehensoris =>
      paulusViator.graceAndHabits.sanctifyingGrace = true
  visioDivinaSuperatProportionemNaturaeCreatae :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  consecutioPerCreaturamSuperiorem := fun
    | .beatitudoImperfectaInVia => petrusViator ∈ Ω₀.agents
    | .beatitudoPerfectaAnimaeSeparatae => petrusViator = paulusViator
    | .beatitudoPerfectaComprehensoris =>
      omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)
  beatitudoPerfectaImmediateASoloDeo :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  bonaOperaRequirunturAdFinem := petrusViator.graceAndHabits.acquiredJustice = true
  bonaOperaNecessariaExSuppositione := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  bonaOperaNecessariaAbsolute := omega0Ontologia.habetPotentiamPass .deusActusPurus
  deusPotestConferreSineOperibusPraecedentibus :=
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  omnesAppetuntBeatitudinem := fun
    | .communisRatio => ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
    | .specialisRatio => paulusViator.graceAndHabits.charity = true

/-! ## Mutant 1: `OBJ_Q4_A1_DelectatioEstEssentia` (Hedonist reduction of beatitude to delight) -/

/-- Objection mutant (`ST I-II, q. 4, a. 1, obj. 1-3`): identifies delight (`delectatio`) with the essence of beatitude. -/
def OBJ_Q4_A1_DelectatioEstEssentia (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  M.delectatioEstEssentiaBeatitudinis

theorem OBJ_Q4_A1_DelectatioEstEssentia_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q4_A1_DelectatioEstEssentia M := by
  intro M hB hMut
  exact (thm_I_II_q4_a1 M hB).2.1 hMut

theorem OBJ_Q4_A1_DelectatioEstEssentia_counterfeit_sat :
    ∃ M_counter, OBJ_Q4_A1_DelectatioEstEssentia M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : I_II_Q04_Q05_DeBeatitudineState :=
    { counterfeitBase with
      delectatioEstEssentiaBeatitudinis := petrusViator.graceAndHabits.charity = true }
  exact ⟨M_c, rfl, fun hB => OBJ_Q4_A1_DelectatioEstEssentia_refuted M_c hB rfl⟩

/-! ## Mutant 2: `OBJ_Q4_A5_CorpusAdEsseBeatitudinis` (Mortalism denying separated soul's essential beatitude) -/

/-- Objection mutant (`ST I-II, q. 4, a. 5`): claims the body is required *ad esse* for perfect beatitude. -/
def OBJ_Q4_A5_CorpusAdEsseBeatitudinis (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  M.corpusRequiraturInPerfecta .adEsse

theorem OBJ_Q4_A5_CorpusAdEsseBeatitudinis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q4_A5_CorpusAdEsseBeatitudinis M := by
  intro M hB hMut
  exact (thm_I_II_q4_a5 M hB).2.1 hMut

theorem OBJ_Q4_A5_CorpusAdEsseBeatitudinis_counterfeit_sat :
    ∃ M_counter, OBJ_Q4_A5_CorpusAdEsseBeatitudinis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : I_II_Q04_Q05_DeBeatitudineState :=
    { counterfeitBase with
      corpusRequiraturInPerfecta := fun _ => omega0Ontologia.materiaPrima (.homo petrusViator) }
  exact ⟨M_c, trivial, fun hB => OBJ_Q4_A5_CorpusAdEsseBeatitudinis_refuted M_c hB trivial⟩

/-! ## Mutant 3: `MUT_Q5_A3_BeatitudoPerfectaInHacVita` (Stoic/worldly claim of perfect earthly happiness) -/

/-- Historical counter-position (`ST I-II, q. 5, a. 3`): claims perfect beatitude *simpliciter* is attainable in this mortal life (`inVia`). -/
def MUT_Q5_A3_BeatitudoPerfectaInHacVita (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  M.beatitudoPerfectaInHacVita ∧ M.beatitudoQual.simpliciter .inVia

theorem MUT_Q5_A3_BeatitudoPerfectaInHacVita_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q5_A3_BeatitudoPerfectaInHacVita M := by
  intro M hB hMut
  exact (thm_I_II_q5_a3 M hB).1 hMut.1

theorem MUT_Q5_A3_BeatitudoPerfectaInHacVita_counterfeit_sat :
    ∃ M_counter, MUT_Q5_A3_BeatitudoPerfectaInHacVita M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : I_II_Q04_Q05_DeBeatitudineState :=
    { counterfeitBase with
      beatitudoPerfectaInHacVita := petrusViator.statusViae = .inVia
      beatitudoQual := { counterfeitBase.beatitudoQual with
        simpliciter := fun s => s = petrusViator.statusViae ∨ s = .comprehensorBeatus } }
  have hMut : MUT_Q5_A3_BeatitudoPerfectaInHacVita M_c := ⟨rfl, Or.inl rfl⟩
  exact ⟨M_c, hMut, fun hB => MUT_Q5_A3_BeatitudoPerfectaInHacVita_refuted M_c hB hMut⟩

/-! ## Mutant 4: `MUT_Q5_A5_PelagianNaturalisBeatitudo` (Pelagian claim of natural attainment of perfect beatitude) -/

/-- Historical counter-position (`ST I-II, q. 5, a. 5`, `IP-0045`): claims created human nature can attain perfect beatitude *per sua naturalia*. -/
def MUT_Q5_A5_PelagianNaturalisBeatitudo (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  M.consecutioPerNaturalia .beatitudoPerfectaComprehensoris

theorem MUT_Q5_A5_PelagianNaturalisBeatitudo_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q5_A5_PelagianNaturalisBeatitudo M := by
  intro M hB hMut
  exact (thm_I_II_q5_a5 M hB).2.2.1 hMut

theorem MUT_Q5_A5_PelagianNaturalisBeatitudo_counterfeit_sat :
    ∃ M_counter, MUT_Q5_A5_PelagianNaturalisBeatitudo M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : I_II_Q04_Q05_DeBeatitudineState :=
    { counterfeitBase with
      consecutioPerNaturalia := fun _ =>
        (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true }
  exact ⟨M_c, rfl, fun hB => MUT_Q5_A5_PelagianNaturalisBeatitudo_refuted M_c hB rfl⟩

/-! ## Mutant 5: `OBJ_Q5_A8_OmnesAppetuntSpecialemRationem` & `MUT_Q5_A8_DisputatioBiiectiva` -/

/-- Objection mutant (`ST I-II, q. 5, a. 8`): collapses `specialisRatio` into `communisRatio` by claiming all desire beatitude under its determinate essence. -/
def OBJ_Q5_A8_OmnesAppetuntSpecialemRationem (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  M.omnesAppetuntBeatitudinem .specialisRatio

theorem OBJ_Q5_A8_OmnesAppetuntSpecialemRationem_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q5_A8_OmnesAppetuntSpecialemRationem M := by
  intro M hB hMut
  exact (thm_I_II_q5_a8 M hB).2.1 hMut

theorem OBJ_Q5_A8_OmnesAppetuntSpecialemRationem_counterfeit_sat :
    ∃ M_counter, OBJ_Q5_A8_OmnesAppetuntSpecialemRationem M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : I_II_Q04_Q05_DeBeatitudineState :=
    { counterfeitBase with
      omnesAppetuntBeatitudinem := fun _ =>
        ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true }
  have hMut : OBJ_Q5_A8_OmnesAppetuntSpecialemRationem M_c := by
    intro a ha
    simp [Ω₀] at ha
    rcases ha with rfl | rfl <;> rfl
  exact ⟨M_c, hMut, fun hB => OBJ_Q5_A8_OmnesAppetuntSpecialemRationem_refuted M_c hB hMut⟩

/-- Structural mutant (`ST I-II, q. 5, a. 8`): falsely enforces bijective *Disputatio* mapping on an article answered directly in the *Respondeo*. -/
def MUT_Q5_A8_DisputatioBiiectiva (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  M.disputatioBiiectiva ⟨"I-II.q5.a8"⟩

theorem MUT_Q5_A8_DisputatioBiiectiva_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q5_A8_DisputatioBiiectiva M := by
  intro M hB hMut
  exact (thm_I_II_q5_a8 M hB).2.2.2.2.1 hMut

theorem MUT_Q5_A8_DisputatioBiiectiva_counterfeit_sat :
    ∃ M_counter, MUT_Q5_A8_DisputatioBiiectiva M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : I_II_Q04_Q05_DeBeatitudineState :=
    { counterfeitBase with disputatioBiiectiva := fun art => art.stId = "I-II.q5.a8" }
  exact ⟨M_c, rfl, fun hB => MUT_Q5_A8_DisputatioBiiectiva_refuted M_c hB rfl⟩

end FormalSumma.Mutants.I_II_Q04_Q05_DeBeatitudineMutants
