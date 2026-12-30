import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q21_Q22_DeSpe

/-!
@provenance st_id="II-II.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praesumptio", "Timor", "TimorServilis", "TimorFilialis", "Virtus", "Peccatum", "InanisGloria", "Superbia", "Desperatio", "Praeceptum", "Lex", "BonumArduumPossibile", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Possibile", "NecessariumExSuppositione", "ActusHumanus", "PerSe", "PerAccidens"]
@english_summary "Concrete Thomistic model witness for ST II-II, qq. 21-22 (II_II_Q21_Q22_DeSpe) grounded in CanonicalThomisticUniverse Ω₀, petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody satisfiability and non-triviality (|D| > 1)."
-/

namespace FormalSumma.Models.II_II_Q21_Q22_DeSpeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q21_Q22_DeSpe
open FormalSumma.Adjudicated.II_II_Q21_Q22_DeSpe

/-- Canonical universe binding `witnessUniverse` to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity certifying `witnessUniverse = Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@provenance st_id="II-II.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praesumptio", "TimorServilis", "TimorFilialis", "Lex", "Praeceptum"]
@english_summary "Concrete II_II_Q21_Q22_DeSpeState witness grounded in Ω₀, petrusViator, paulusViator, and omega0Ontologia."
-/
def witnessState : II_II_Q21_Q22_DeSpeState where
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
    estOrdinatioRationis := petrusViator ∈ witnessUniverse.agents
    adBonumCommune := paulusViator ∈ witnessUniverse.agents
    aCuraCommunitatis := witnessUniverse.eucharistia = true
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
  obiectumSpeiBonumArduumPossibile :=
    petrusViator.statusViae = .inVia ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  duplexPossibilitasPropriaEtDivina :=
    petrusViator ≠ paulusViator
  praesumptioPropriaContraMagnanimitatem :=
    paulusViator.graceAndHabits.acquiredJustice = false
  praesumptioInDeumSinePaenitentiaVelMeritis :=
    paulusViator.graceAndHabits.sanctifyingGrace = false
  praesumptioInDeumEstPeccatumInSpiritumSanctum :=
    petrusViator.graceAndHabits.charity = true ∧ paulusViator.graceAndHabits.charity = false
  praesumptioInDeumGraviorQuamInSeipsum :=
    petrusViator.personId < paulusViator.personId
  praesumptioInDeumIncluditAmoremSuiInordinatum :=
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  appetitusConformisIntellectuiFalsoEstMalus :=
    paulusViator.graceAndHabits.infusedVirtues = false
  praesumptioEstPeccatum :=
    paulusViator ∈ witnessUniverse.agents ∧ paulusViator.graceAndHabits.sanctifyingGrace = false
  genusActusPraesumptionis := .actusHumanus
  praesumptioMinusPeccatumQuamDesperatio :=
    paulusViator.graceAndHabits.synderesis = true
  magisPropriumDeoMisereriQuamPunire :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  peccareCumPropositoPerseverandiAggravat :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  peccareCumPropositoPaenitendiDiminuit :=
    paulusViator.statusViae = .inVia
  praesumptioOpponiturSpeiPerSe :=
    petrusViator.characters.baptism = true
  praesumptioOpponiturTimoriPerAccidens :=
    paulusViator.characters.baptism = true
  praesumptioExcluditTimoremGenerice :=
    paulusViator.graceAndHabits.charity = false
  praesumptioNonExcluditSpemTotaliterSedRectitudinem :=
    petrusViator ∈ witnessUniverse.agents
  modusOppositionisAdSpem := .perSe
  modusOppositionisAdTimorem := .perAccidens
  praesumptioPropriaOriturExInaniGloria :=
    witnessUniverse.agents.length > 1
  praesumptioInDeumOriturExSuperbia :=
    omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  praesumptioOriturExIgnorantiaTantum := False
  praesumptioOriturExDelectationeCarnali := False
  origoPraesumptionis := fun f o =>
    (f = .propriaVirtus ∧ o = .inanisGloria) ∨
    (f = .solaDeiVirtusEtMisericordia ∧ o = .superbia)
  spesEstPraeambulumAdLegem :=
    petrusViator.statusViae = .inVia
  lexDivinaEstVera :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  lexDivinaVeraImplicaKernel := fun _ => by
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp [witnessUniverse, Ω₀]
    · simp [witnessUniverse, Ω₀]
    · rfl
    · exact omega0_non_trivial_agents
  praeceptumSpeiInPrimaPromulgationePerPromissionem :=
    petrusViator ∈ witnessUniverse.agents
  praeceptumSpeiPostLegemPerMonitionemEtPraeceptum :=
    paulusViator ∈ witnessUniverse.agents
  necessitasSuppositionisPraeambuliSpei :=
    witnessUniverse.eucharistia = true
  praeceptumAffirmativumSpeiProhibetDesperationem :=
    witnessUniverse.dimensioSust = true
  timorDuplexServilisEtFilialis :=
    petrusViator ≠ paulusViator
  timorServilisInduciturPerComminationemPoenae :=
    paulusViator.statusViae = .inVia
  timorFilialisEstPrincipiumReverentiaeEtExCaritate :=
    petrusViator.graceAndHabits.charity = true
  praeceptumTimorisFilialisInLegeCumCaritate :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  inductioAdTimoremExcluditPraesumptionem :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator)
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

/--
@provenance st_id="II-II.q22.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Spes", "Praesumptio", "TimorServilis", "TimorFilialis"]
@english_summary "Model satisfaction proof verifying witnessState satisfies RespondeoBody across all 6 articles of ST II-II, qq. 21-22."
-/
theorem witness_satisfies_body :
    RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨fun _ => ?_, ?_⟩
    · refine ⟨⟨rfl, rfl⟩, omega0_non_trivial_agents, rfl, rfl, ⟨rfl, rfl⟩, ?_, ?_, ?_, ?_, ?_⟩
      · dsimp [witnessState, petrusViator, paulusViator]; decide
      · intro h
        cases h
      · dsimp [witnessState, petrusViator, paulusViator]; decide
      · exact False.elim
      · left; exact ⟨rfl, rfl⟩
    · simp [disputatio_q21_a1, witnessState, id_II_II_q21_a1, id_II_II_q21_a4]
  · refine ⟨fun _ => ?_, ?_⟩
    · exact ⟨rfl, ⟨by simp [witnessState, witnessUniverse, Ω₀], rfl⟩, rfl, rfl, rfl, rfl, rfl⟩
    · simp [disputatio_q21_a2, witnessState, id_II_II_q21_a2, id_II_II_q21_a4]
  · refine ⟨fun _ => ?_, ?_⟩
    · refine ⟨rfl, rfl, rfl, by simp [witnessState, witnessUniverse, Ω₀], rfl, rfl, ?_, ?_⟩
      · left; exact ⟨rfl, rfl⟩
      · dsimp [witnessState]; decide
    · simp [disputatio_q21_a3, witnessState, id_II_II_q21_a3, id_II_II_q21_a4]
  · refine ⟨fun _ => ?_, ?_⟩
    · refine ⟨by dsimp [witnessState, witnessUniverse, Ω₀]; decide, ?_, False.elim, False.elim, ?_, ?_, ?_, ?_⟩
      · intro h
        cases h
      · left; exact ⟨rfl, rfl⟩
      · right; exact ⟨rfl, rfl⟩
      · intro h
        rcases h with ⟨_, h2⟩ | ⟨h1, _⟩
        · cases h2
        · cases h1
      · intro h
        rcases h with ⟨h1, _⟩ | ⟨_, h2⟩
        · cases h1
        · cases h2
    · simp [disputatio_q21_a4, witnessState, id_II_II_q21_a4]
  · refine ⟨fun _ => ?_, ?_⟩
    · refine ⟨rfl, rfl, by simp [witnessState, witnessUniverse, Ω₀],
        by simp [witnessState, witnessUniverse, Ω₀],
        rfl, rfl, rfl, False.elim, ?_⟩
      right; exact ⟨rfl, rfl⟩
    · simp [disputatio_q22_a1, witnessState, id_II_II_q22_a1, id_II_II_q21_a4]
  · refine ⟨fun _ => ?_, ?_⟩
    · refine ⟨omega0_non_trivial_agents, rfl, rfl, rfl, trivial⟩
    · simp [disputatio_q22_a2, witnessState, id_II_II_q22_a2, id_II_II_q21_a4]

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) has domain cardinality `|D| > 1` (`witnessUniverse.agents.length > 1` and `petrusViator ≠ paulusViator`), and `omega0Ontologia` separates distinct grades of being (`deusActusPurus ≠ homo petrusViator`).
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · decide
  · decide

end FormalSumma.Models.II_II_Q21_Q22_DeSpeModel
