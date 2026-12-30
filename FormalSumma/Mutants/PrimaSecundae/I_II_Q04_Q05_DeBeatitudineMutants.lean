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
  | _, .res1, .obj1, .refutedPremise => True
  | _, .res2, .obj2, .refutedPremise => True
  | _, .res3, .obj3, .refutedPremise => True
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
  delectatioRequiraturUtConcomitans := True
  delectatioEstEssentiaBeatitudinis := False
  delectatioSequiturVisionemPerSeAccidens := True
  visioPrincipaliorDelectatione := True
  visioAttingitSubstantiamObiecti := True
  delectatioEstQuietatioVoluntatisInViso := True
  comprehensioRequiratur := fun
    | .inclusioInfiniti => False
    | .apprehensioPraesentiaeFinis => True
  comprehensioOpponiturDistantiaeSpei := True
  rectitudoVoluntatisRequiratur := fun _ => True
  rectitudoNecessariaExSuppositione := True
  corpusRequiraturInImperfecta := True
  corpusRequiraturInPerfecta := fun
    | .adEsse => False
    | .adBeneEsse => True
  animaSeparataHabetBeatitudinemEssentialem := True
  perfectioCorporisInImperfecta := True
  perfectioCorporisAntecedensInPerfecta := True
  perfectioCorporisConsequensPerRedundantiam := True
  perfectioCorporisEstEssentiaBeatitudinis := False
  bonaExterioraInstrumentaliterInImperfecta := True
  bonaExterioraEstEssentiaInImperfecta := False
  bonaExterioraNecessariaInPerfecta := False
  societasAmicorumNecessariaInImperfecta := True
  societasAmicorumNecessariaInPerfecta := fun
    | .adEsse => False
    | .adBeneEsse => True
  homoCapaxBoniUniversalis := True
  homoPotestBeatitudinemConsequi := True
  beatiorAlio := fun
    | .exParteObiecti => False
    | .exParteParticipationis => True
  beatitudoPerfectaInHacVita := False
  beatitudoImperfectaInHacVita := True
  vitaPraesensSubiectaMalisEtMutabilitati := True
  beatitudoAmissibilis := fun
    | .beatitudoImperfectaInVia => True
    | .beatitudoPerfectaAnimaeSeparatae => False
    | .beatitudoPerfectaComprehensoris => False
  visioEssentiaeDivinaeStabilitVoluntatem := True
  consecutioPerNaturalia := fun
    | .beatitudoImperfectaInVia => True
    | .beatitudoPerfectaAnimaeSeparatae => False
    | .beatitudoPerfectaComprehensoris => False
  visioDivinaSuperatProportionemNaturaeCreatae := True
  consecutioPerCreaturamSuperiorem := fun
    | .beatitudoImperfectaInVia => True
    | .beatitudoPerfectaAnimaeSeparatae => False
    | .beatitudoPerfectaComprehensoris => False
  beatitudoPerfectaImmediateASoloDeo := True
  bonaOperaRequirunturAdFinem := True
  bonaOperaNecessariaExSuppositione := True
  bonaOperaNecessariaAbsolute := False
  deusPotestConferreSineOperibusPraecedentibus := True
  omnesAppetuntBeatitudinem := fun
    | .communisRatio => True
    | .specialisRatio => False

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
    { counterfeitBase with delectatioEstEssentiaBeatitudinis := True }
  exact ⟨M_c, trivial, fun hB => OBJ_Q4_A1_DelectatioEstEssentia_refuted M_c hB trivial⟩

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
    { counterfeitBase with corpusRequiraturInPerfecta := fun _ => True }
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
      beatitudoPerfectaInHacVita := True
      beatitudoQual := { counterfeitBase.beatitudoQual with simpliciter := fun _ => True } }
  exact ⟨M_c, ⟨trivial, trivial⟩,
    fun hB => MUT_Q5_A3_BeatitudoPerfectaInHacVita_refuted M_c hB ⟨trivial, trivial⟩⟩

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
    { counterfeitBase with consecutioPerNaturalia := fun _ => True }
  exact ⟨M_c, trivial, fun hB => MUT_Q5_A5_PelagianNaturalisBeatitudo_refuted M_c hB trivial⟩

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
    { counterfeitBase with omnesAppetuntBeatitudinem := fun _ => True }
  exact ⟨M_c, trivial, fun hB => OBJ_Q5_A8_OmnesAppetuntSpecialemRationem_refuted M_c hB trivial⟩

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
    { counterfeitBase with disputatioBiiectiva := fun _ => True }
  exact ⟨M_c, trivial, fun hB => MUT_Q5_A8_DisputatioBiiectiva_refuted M_c hB trivial⟩

end FormalSumma.Mutants.I_II_Q04_Q05_DeBeatitudineMutants
