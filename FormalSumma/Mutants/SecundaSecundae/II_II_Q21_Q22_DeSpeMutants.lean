import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q21_Q22_DeSpe

/-!
@provenance st_id="II-II.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praesumptio", "Timor", "TimorServilis", "TimorFilialis", "Virtus", "Peccatum", "InanisGloria", "Superbia", "Desperatio", "Praeceptum", "Lex", "ActusHumanus", "PerSe", "PerAccidens"]
@english_summary "Adversarial counterfeit mutants for ST II-II, qq. 21-22 (II_II_Q21_Q22_DeSpe), proving both strict refutation under RespondeoBody and independent counterfeit satisfiability across six distinct objection/counter-position mutants without importing II_II_Q21_Q22_DeSpeModel."
-/

namespace FormalSumma.Mutants.II_II_Q21_Q22_DeSpeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q21_Q22_DeSpe
open FormalSumma.Adjudicated.II_II_Q21_Q22_DeSpe

/-- Local counterfactual baseline state grounded in `Ω₀` and `defaultIP` (independent of `II_II_Q21_Q22_DeSpeModel`). -/
private def baselineState : II_II_Q21_Q22_DeSpeState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  lexDivina := {
    estOrdinatioRationis := petrusViator ∈ Ω₀.agents
    adBonumCommune := paulusViator ∈ Ω₀.agents
    aCuraCommunitatis := Ω₀.eucharistia = true
    promulgatio := petrusViator ≠ paulusViator
    praecipit := fun m => m = .perModumPraeceptiProprie ∨ m = .perModumPromissionis
  }
  qualPraesumptio := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      (r = ratio_SecundumAmoremSui ∧ x = .praesumptioInDeiMisericordia) ∨
      (r = ratio_QuoadModumPromissionis ∧ x = .spes)
  }
  distSpesEtPraesumptio := {
    idemRe := fun a b =>
      (a = .spes ∧ b = .praesumptioInDeiMisericordia) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  obiectumSpeiBonumArduumPossibile := True
  duplexPossibilitasPropriaEtDivina := True
  praesumptioPropriaContraMagnanimitatem := True
  praesumptioInDeumSinePaenitentiaVelMeritis := True
  praesumptioInDeumEstPeccatumInSpiritumSanctum := True
  praesumptioInDeumGraviorQuamInSeipsum := True
  praesumptioInDeumIncluditAmoremSuiInordinatum := True
  appetitusConformisIntellectuiFalsoEstMalus := True
  praesumptioEstPeccatum := True
  genusActusPraesumptionis := .actusHumanus
  praesumptioMinusPeccatumQuamDesperatio := True
  magisPropriumDeoMisereriQuamPunire := True
  peccareCumPropositoPerseverandiAggravat := True
  peccareCumPropositoPaenitendiDiminuit := True
  praesumptioOpponiturSpeiPerSe := True
  praesumptioOpponiturTimoriPerAccidens := True
  praesumptioExcluditTimoremGenerice := True
  praesumptioNonExcluditSpemTotaliterSedRectitudinem := True
  modusOppositionisAdSpem := .perSe
  modusOppositionisAdTimorem := .perAccidens
  praesumptioPropriaOriturExInaniGloria := True
  praesumptioInDeumOriturExSuperbia := True
  praesumptioOriturExIgnorantiaTantum := False
  praesumptioOriturExDelectationeCarnali := False
  origoPraesumptionis := fun f o =>
    (f = .propriaVirtus ∧ o = .inanisGloria) ∨
    (f = .solaDeiVirtusEtMisericordia ∧ o = .superbia)
  spesEstPraeambulumAdLegem := True
  lexDivinaEstVera := True
  lexDivinaVeraImplicaKernel := fun _ => ⟨by simp [Ω₀], by simp [Ω₀], rfl, omega0_non_trivial_agents⟩
  praeceptumSpeiInPrimaPromulgationePerPromissionem := True
  praeceptumSpeiPostLegemPerMonitionemEtPraeceptum := True
  necessitasSuppositionisPraeambuliSpei := True
  praeceptumAffirmativumSpeiProhibetDesperationem := True
  timorDuplexServilisEtFilialis := True
  timorServilisInduciturPerComminationemPoenae := True
  timorFilialisEstPrincipiumReverentiaeEtExCaritate := True
  praeceptumTimorisFilialisInLegeCumCaritate := True
  inductioAdTimoremExcluditPraesumptionem := True
  numObiectiones := fun _ => 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid => if aid = id_II_II_q21_a4 then 0 else 3
  resolvit := fun aid res obj mode =>
    aid ≠ id_II_II_q21_a4 ∧
    ((res = 1 ∧ obj = 1) ∨ (res = 2 ∧ obj = 2) ∨ (res = 3 ∧ obj = 3)) ∧
    mode = .refutedPremise
  directeResponsus := fun aid obj =>
    aid = id_II_II_q21_a4 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q21_a4

/-! ### Mutant 1 (`OBJ_q21_a1_TrustingDivineMercyLighter`): Denying presumption upon God's mercy is the sin against the Holy Ghost and graver -/

/-- Counterfeit position (`ST II-II, q. 21, a. 1, obj. 2–3`): presumption upon divine mercy is neither a sin against the Holy Ghost nor graver than trusting one's own power. -/
def OBJ_q21_a1_TrustingDivineMercyLighter (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  ¬ M.praesumptioInDeumEstPeccatumInSpiritumSanctum ∧
  ¬ M.praesumptioInDeumGraviorQuamInSeipsum

theorem OBJ_q21_a1_TrustingDivineMercyLighter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q21_a1_TrustingDivineMercyLighter M := by
  intro M hB hMut
  have h1 := (thm_II_II_q21_a1 M hB).2.2.2.2.1
  exact hMut.1 h1

theorem OBJ_q21_a1_TrustingDivineMercyLighter_counterfeit_sat :
    ∃ M_counter, OBJ_q21_a1_TrustingDivineMercyLighter M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baselineState with
    praesumptioInDeumEstPeccatumInSpiritumSanctum := False
    praesumptioInDeumGraviorQuamInSeipsum := False }, ⟨False.elim, False.elim⟩, ?_⟩
  intro hB
  exact (thm_II_II_q21_a1 _ hB).2.2.2.2.1

/-! ### Mutant 2 (`OBJ_q21_a2_PresumptioNonEstPeccatum`): Denying presumption is a sin and classifying it as non-deliberate -/

/-- Counterfeit position (`ST II-II, q. 21, a. 2, obj. 1–2`): presumption is not a sin (`praesumptioEstPeccatum` fails) and is not a deliberate `actusHumanus`. -/
def OBJ_q21_a2_PresumptioNonEstPeccatum (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  ¬ M.praesumptioEstPeccatum ∧
  M.genusActusPraesumptionis = .actusHominis

theorem OBJ_q21_a2_PresumptioNonEstPeccatum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q21_a2_PresumptioNonEstPeccatum M := by
  intro M hB hMut
  exact hMut.1 (thm_II_II_q21_a2 M hB).2.2.1

theorem OBJ_q21_a2_PresumptioNonEstPeccatum_counterfeit_sat :
    ∃ M_counter, OBJ_q21_a2_PresumptioNonEstPeccatum M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baselineState with
    praesumptioEstPeccatum := False
    genusActusPraesumptionis := .actusHominis }, ⟨False.elim, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q21_a2 _ hB).2.2.1

/-! ### Mutant 3 (`OBJ_q21_a3_OpponiturTimoriPerSe`): Inverting per se opposition from hope to fear -/

/-- Counterfeit position (`ST II-II, q. 21, a. 3, obj. 1–3`): presumption is opposed *per se* to fear and only *per accidens* to hope. -/
def OBJ_q21_a3_OpponiturTimoriPerSe (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  M.modusOppositionisAdSpem = .perAccidens ∧
  M.modusOppositionisAdTimorem = .perSe ∧
  ¬ M.praesumptioOpponiturSpeiPerSe

theorem OBJ_q21_a3_OpponiturTimoriPerSe_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q21_a3_OpponiturTimoriPerSe M := by
  intro M hB hMut
  exact hMut.2.2 (thm_II_II_q21_a3 M hB).2.1

theorem OBJ_q21_a3_OpponiturTimoriPerSe_counterfeit_sat :
    ∃ M_counter, OBJ_q21_a3_OpponiturTimoriPerSe M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baselineState with
    praesumptioOpponiturSpeiPerSe := False
    modusOppositionisAdSpem := .perAccidens
    modusOppositionisAdTimorem := .perSe }, ⟨rfl, rfl, False.elim⟩, ?_⟩
  intro hB
  exact (thm_II_II_q21_a3 _ hB).2.1

/-! ### Mutant 4 (`OBJ_q21_a4_ExIgnorantiaVelDelectatione`): Attributing presumption solely to ignorance or carnal pleasure -/

/-- Counterfeit position (`ST II-II, q. 21, a. 4, obj. 1–3`): presumption originates exclusively from ignorance or carnal pleasure rather than vainglory and pride. -/
def OBJ_q21_a4_ExIgnorantiaVelDelectatione (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  M.praesumptioOriturExIgnorantiaTantum ∧
  M.praesumptioOriturExDelectationeCarnali ∧
  ¬ M.praesumptioInDeumOriturExSuperbia

theorem OBJ_q21_a4_ExIgnorantiaVelDelectatione_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q21_a4_ExIgnorantiaVelDelectatione M := by
  intro M hB hMut
  exact hMut.2.2 (thm_II_II_q21_a4 M hB).2.2.1

theorem OBJ_q21_a4_ExIgnorantiaVelDelectatione_counterfeit_sat :
    ∃ M_counter, OBJ_q21_a4_ExIgnorantiaVelDelectatione M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baselineState with
    praesumptioInDeumOriturExSuperbia := False
    praesumptioOriturExIgnorantiaTantum := True
    praesumptioOriturExDelectationeCarnali := True }, ⟨trivial, trivial, False.elim⟩, ?_⟩
  intro hB
  exact (thm_II_II_q21_a4 _ hB).2.2.1

/-! ### Mutant 5 (`MUT_q22_a1_NullumPraeceptumSpei`): Denying hope as a preamble to divine law and its affirmative precept -/

/-- Counterfeit position (`ST II-II, q. 22, a. 1, obj. 1–3`): hope is not a preamble to divine law and no affirmative precept of hope forbids despair. -/
def MUT_q22_a1_NullumPraeceptumSpei (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  ¬ M.spesEstPraeambulumAdLegem ∧
  ¬ M.praeceptumAffirmativumSpeiProhibetDesperationem

theorem MUT_q22_a1_NullumPraeceptumSpei_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q22_a1_NullumPraeceptumSpei M := by
  intro M hB hMut
  exact hMut.1 (thm_II_II_q22_a1 M hB).1

theorem MUT_q22_a1_NullumPraeceptumSpei_counterfeit_sat :
    ∃ M_counter, MUT_q22_a1_NullumPraeceptumSpei M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baselineState with
    spesEstPraeambulumAdLegem := False
    praeceptumAffirmativumSpeiProhibetDesperationem := False }, ⟨False.elim, False.elim⟩, ?_⟩
  intro hB
  exact (thm_II_II_q22_a1 _ hB).1

/-! ### Mutant 6 (`MUT_q22_a2_TimorNonSubPraecepto`): Denying the precept of filial fear and its exclusion of presumption -/

/-- Counterfeit position (`ST II-II, q. 22, a. 2, obj. 1–3`): filial fear is not commanded in the Law with charity and inducement to fear does not exclude presumption. -/
def MUT_q22_a2_TimorNonSubPraecepto (M : II_II_Q21_Q22_DeSpeState) : Prop :=
  ¬ M.praeceptumTimorisFilialisInLegeCumCaritate ∧
  ¬ M.inductioAdTimoremExcluditPraesumptionem

theorem MUT_q22_a2_TimorNonSubPraecepto_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q22_a2_TimorNonSubPraecepto M := by
  intro M hB hMut
  exact hMut.1 (thm_II_II_q22_a2 M hB).2.2.2.2.1

theorem MUT_q22_a2_TimorNonSubPraecepto_counterfeit_sat :
    ∃ M_counter, MUT_q22_a2_TimorNonSubPraecepto M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baselineState with
    praeceptumTimorisFilialisInLegeCumCaritate := False
    inductioAdTimoremExcluditPraesumptionem := False }, ⟨False.elim, False.elim⟩, ?_⟩
  intro hB
  exact (thm_II_II_q22_a2 _ hB).2.2.2.2.1

end FormalSumma.Mutants.II_II_Q21_Q22_DeSpeMutants
