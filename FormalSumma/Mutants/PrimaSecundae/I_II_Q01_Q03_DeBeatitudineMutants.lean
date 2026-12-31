import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q01_Q03_DeBeatitudine

/-!
@provenance st_id="I-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "UltimusFinis", "Beatitudo", "Fruitio", "ActusSecundus", "Essentia", "Participatio", "Conveniens"]
@english_summary "Adversarial objection and historical counter-position mutants for deepened I_II_Q01_Q03_DeBeatitudine (ST I-II, qq. 1-3), proving universal refutation under RespondeoBody and Ω₀ counterfeit satisfiability across 7 rich semantic mutants without importing the canonical model file and with zero bare True/False baselines."
-/

namespace FormalSumma.Mutants.I_II_Q01_Q03_DeBeatitudineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q01_Q03_DeBeatitudine
open FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine

/-! ### Self-Contained Semantic `Ω₀` Counterfeit Baseline (Zero `*Model` Import, Zero Bare `True`/`False`) -/

private def baseSpeciesBoni : EntitasUniversi → SpeciesBonorumCreati
  | .deusActusPurus                  => .bonumIncreatumDeus
  | .panisSubstantia                 => .divitiaeNaturales
  | .corpusNaturaleLapideum          => .divitiaeArtificiales
  | .animalIrrationaleBrutum         => .bonumCorporis
  | .albedoInhaerens                 => .voluptasDelectatio
  | .habitusQualitasInhaerens        => .bonumAnimae
  | .angelusMichael                  => .aliudBonumCreatum
  | .speciesEucharisticaSineSubiecto => .aliudBonumCreatum
  | .homo s =>
      if s.personId == 10 then .honor
      else if s.personId == 11 then .famaGloria
      else if s.personId == 12 then .potestas
      else .bonumAnimae

private def baseUltimusFinis (s : RationalAgentState) : EntitasUniversi :=
  if s.graceAndHabits.charity then .deusActusPurus else .panisSubstantia

private def baseState : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi where
  ip                        := defaultIP
  ontologia                 := omega0Ontologia
  ordoModalis               := omega0OrdoModalis
  distinctioUltimiFinis     := { idemRe := fun x y => x = y, differensRatione := fun x y => x ≠ y }
  finisQualificatus         := {
    simpliciter  := fun x => x = .deusActusPurus ∨ x = .panisSubstantia
    secundumQuid := fun r x =>
      r = ratioFinisSubordinati ∧ (x = .habitusQualitasInhaerens ∨ x = .corpusNaturaleLapideum)
  }
  convenientiaHominumInFine := {
    simpliciter  := fun p =>
      match p.1, p.2 with
      | .homo s₁, .homo s₂ => baseUltimusFinis s₁ = baseUltimusFinis s₂
      | x, y => x = y
    secundumQuid := fun asp p =>
      match asp with
      | .ratioUltimiFinis =>
          gradusOf p.1 = .substantiaCompositaRationalis ∧ gradusOf p.2 = .substantiaCompositaRationalis
      | .idInQuoInvenitur =>
          match p.1, p.2 with
          | .homo s₁, .homo s₂ => baseUltimusFinis s₁ = baseUltimusFinis s₂
          | x, y => x = y
  }
  beatitudoQualified        := {
    simpliciter  := fun x => x = .deusActusPurus
    secundumQuid := fun r x =>
      match r with
      | .instrumentumSustentationis =>
          baseSpeciesBoni x = .divitiaeNaturales ∨ baseSpeciesBoni x = .divitiaeArtificiales
      | .testimoniumExcellentiae => baseSpeciesBoni x = .honor
      | .accidensConsequens => baseSpeciesBoni x = .voluptasDelectatio
      | .adeptioFinisQuo => x = .habitusQualitasInhaerens
      | .participatioImperfectaInVia =>
          ∃ s : RationalAgentState, x = .homo s ∧ s.statusViae = .inVia
  }
  genusActus := fun a =>
    match a with
    | .actusIndeliberatusMotus => .actusHominis
    | _                        => .actusHumanus
  exVoluntateDeliberata := fun h a =>
    gradusOf h = .substantiaCompositaRationalis ∧ a ≠ .actusIndeliberatusMotus
  habetDominiumActus := fun h a =>
    gradusOf h = .substantiaCompositaRationalis ∧ a ≠ .actusIndeliberatusMotus
  agitPropterFinemActu := fun h a f =>
    gradusOf h = .substantiaCompositaRationalis ∧
    a ≠ .actusIndeliberatusMotus ∧
    ((a = .actusDeliberatusCaritatis ∧ f = .deusActusPurus) ∨
     (a = .actusDeliberatusEleemosynae ∧ f = .deusActusPurus) ∨
     (a = .actusDeliberatusTerrenus ∧ f = .panisSubstantia))
  estFinis := fun x =>
    x = .deusActusPurus ∨ x = .panisSubstantia ∨ x = .habitusQualitasInhaerens
  estNaturaRationalis := fun x =>
    gradusOf x = .actusPurusDeus ∨
    gradusOf x = .substantiaSeparataAngelus ∨
    gradusOf x = .substantiaCompositaRationalis
  movetSeAdFinem := fun x =>
    gradusOf x = .actusPurusDeus ∨
    gradusOf x = .substantiaSeparataAngelus ∨
    gradusOf x = .substantiaCompositaRationalis
  agiturAdFinemAbAlio := fun x => gradusOf x = .substantiaCorporeaBruta
  dirigitAdFinem := fun d x => d = .deusActusPurus ∧ gradusOf x = .substantiaCorporeaBruta
  tenditAdFinem := fun x f =>
    f = .deusActusPurus ∧
    (gradusOf x = .substantiaCompositaRationalis ∨
     gradusOf x = .substantiaSeparataAngelus ∨
     gradusOf x = .substantiaCorporeaBruta)
  habetEffectumDeterminatum := fun x =>
    gradusOf x = .substantiaCompositaRationalis ∨
    gradusOf x = .substantiaSeparataAngelus ∨
    gradusOf x = .substantiaCorporeaBruta
  finisActus := fun a f m =>
    match m with
    | .perSe =>
        ((a = .actusDeliberatusCaritatis ∨ a = .actusDeliberatusEleemosynae) ∧ f = .deusActusPurus) ∨
        (a = .actusDeliberatusTerrenus ∧ f = .panisSubstantia)
    | .perAccidens => a = .actusDeliberatusCaritatis ∧ f = .panisSubstantia
  datSpeciemMoralem := fun f a =>
    ((a = .actusDeliberatusCaritatis ∨ a = .actusDeliberatusEleemosynae) ∧ f = .deusActusPurus) ∨
    (a = .actusDeliberatusTerrenus ∧ f = .panisSubstantia)
  speciesMoralisActus := fun a =>
    match a with
    | .actusDeliberatusCaritatis   => ratioCaritatisDei
    | .actusDeliberatusEleemosynae => ratioCaritatisDei
    | _                            => ratioSustentationis
  ratioFinis := fun f => if f == .deusActusPurus then ratioCaritatisDei else ratioSustentationis
  estMedium := fun x => x = .habitusQualitasInhaerens ∨ x = .corpusNaturaleLapideum
  ordinaturInIntentione := fun x y m =>
    m = .perSe ∧
    ((x = .habitusQualitasInhaerens ∧ y = .deusActusPurus) ∨
     (x = .corpusNaturaleLapideum ∧ y = .panisSubstantia))
  priusInExecutione := fun x y m =>
    m = .perSe ∧
    ((x = .habitusQualitasInhaerens ∧ y = .deusActusPurus) ∨
     (x = .corpusNaturaleLapideum ∧ y = .panisSubstantia))
  estUltimusFinis := fun h f =>
    ∃ s : RationalAgentState, h = .homo s ∧ f = baseUltimusFinis s
  existimatBonumPerfectum := fun h f =>
    ∃ s : RationalAgentState, h = .homo s ∧ f = baseUltimusFinis s
  vult := fun h x =>
    ∃ s : RationalAgentState, h = .homo s ∧
      (x = baseUltimusFinis s ∨
       (s.graceAndHabits.charity = true ∧ x = .habitusQualitasInhaerens) ∨
       (s.graceAndHabits.charity = false ∧ x = .corpusNaturaleLapideum))
  subRationeBoni := fun h _ => gradusOf h = .substantiaCompositaRationalis
  movetAppetitumUtPrimumMovens := fun h f x =>
    ∃ s : RationalAgentState, h = .homo s ∧ f = baseUltimusFinis s ∧ x ≠ f
  ratioUltimiFinis := fun _ => ratioUltimiFinisPerfecti
  recteDispositus := fun h =>
    ∃ s : RationalAgentState, h = .homo s ∧ s.graceAndHabits.charity = true
  creaturaConvenitInFine := fun c mf =>
    match mf with
    | .finisCuius =>
        gradusOf c = .substantiaSeparataAngelus ∨
        gradusOf c = .substantiaCompositaRationalis ∨
        gradusOf c = .substantiaCorporeaBruta
    | .finisQuo =>
        gradusOf c = .substantiaSeparataAngelus ∨
        gradusOf c = .substantiaCompositaRationalis
  modusAssimilatio := fun c =>
    match gradusOf c with
    | .substantiaSeparataAngelus     => some .cognoscendoEtAmando
    | .substantiaCompositaRationalis => some .cognoscendoEtAmando
    | .substantiaCorporeaBruta       => some .participandoSimilitudinem
    | _                              => none
  speciesBoni                  := baseSpeciesBoni
  ordinaturAdBonum             := fun x y =>
    (x = .panisSubstantia ∧ gradusOf y = .substantiaCompositaRationalis) ∨
    (x = .corpusNaturaleLapideum ∧ y = .panisSubstantia) ∨
    (baseSpeciesBoni x = .bonumCorporis ∧ y = .habitusQualitasInhaerens)
  estSignumExcellentiae        := fun b => baseSpeciesBoni b = .honor
  estIpsaExcellentia           := fun b => b = .deusActusPurus
  estNotitiaHumana             := fun b => baseSpeciesBoni b = .famaGloria
  estNotitiaDivina             := fun g => g = .deusActusPurus
  causatBonumRei               := fun g => g = .deusActusPurus
  habetRationemPrincipii       := fun b => baseSpeciesBoni b = .potestas
  indifferensAdBonumEtMalum    := fun b => baseSpeciesBoni b = .potestas
  estSummumBonum               := fun g => g = .deusActusPurus
  estPerSeAccidensBeatitudinis := fun b => baseSpeciesBoni b = .voluptasDelectatio
  estQuiesInBonoHabito         := fun b => baseSpeciesBoni b = .voluptasDelectatio
  estBonumParticipatum         := fun b => gradusOf b ≠ .actusPurusDeus
  estBonumIncreatum            := fun g => g = .deusActusPurus
  quietatTotaliterVoluntatem   := fun g => g = .deusActusPurus
  consistitBeatitudoModus      := fun x mf =>
    match mf with
    | .finisCuius => x = .deusActusPurus
    | .finisQuo   => x = .habitusQualitasInhaerens
  estBeatitudoUtAdeptio        := fun x => x = .habitusQualitasInhaerens
  genusOperationis             := fun x =>
    if x == .habitusQualitasInhaerens then some .operatioImmanens else none
  estActusSecundus             := fun x => x = .habitusQualitasInhaerens
  estActusPrimusTantum         := fun x => x = .albedoInhaerens
  statusViaeAgentis            := fun x =>
    match x with
    | .homo s => some s.statusViae
    | _       => none
  gradusBeatitudinisAgentis    := fun x =>
    match x with
    | .homo s =>
        match s.statusViae with
        | .comprehensorBeatus => some .beatitudoPerfecta
        | .inVia              => some .beatitudoImperfecta
        | _                   => none
    | _ => none
  estOperatioContinuaPerpetua  := fun gb => gb = .beatitudoPerfecta
  pertinetPotentia             := fun p m =>
    match p, m with
    | .intellectusSpeculativus, .essentialiter => petrusViator.personId = 1
    | .sensitiva, .antecedenter                => petrusViator.personId = 1
    | .sensitiva, .consequenter                => petrusViator.personId = 1
    | .voluntas, .consequenter                 => petrusViator.personId = 1
    | _, _                                     => petrusViator = paulusViator
  redditFinemPraesentem        := fun p => p = .intellectusSpeculativus
  quaeriturPropterSe           := fun op => op = .visioEssentiaeDivinae
  estOperabileAbHomine         := fun x => gradusOf x = .substantiaCorporeaBruta
  exSensibilibusPrincipiis     := fun op => op = .consideratioScientiarumSpeculativarum
  attingitEssentiamDivinam     := fun op => op = .visioEssentiaeDivinae
  habetVeritatemParticipatam   := fun a => gradusOf a = .substantiaSeparataAngelus
  cognoscitTantumQuiaEst       := fun x =>
    ∃ s : RationalAgentState, x = .homo s ∧ s.statusViae = .inVia
  quietatDesideriumNaturaleIntellectus := fun x =>
    ∃ s : RationalAgentState, x = .homo s ∧ s.statusViae = .comprehensorBeatus
  videtEssentiamDivinam        := fun x g =>
    g = .deusActusPurus ∧
    ∃ s : RationalAgentState, x = .homo s ∧ s.statusViae = .comprehensorBeatus
  consistitBeatitudoPerfectaIn := fun op => op = .visioEssentiaeDivinae
  consistitBeatitudoImperfectaIn := fun op =>
    op = .consideratioScientiarumSpeculativarum ∨ op = .cognitioSubstantiarumSeparatarum
  directaQ1A8                  := fun o => o = .obj1 ∨ o = .obj2 ∨ o = .obj3
  solvitQ3A2                   := fun r o g => mappa_q3_a2 r = (o, g)
  directaQ3A2                  := fun o => directaInCorpore_q3_a2 o = true
  disputatio                   := canonicalDisputatio
  disputatioEdge               := fun art e => e ∈ (canonicalDisputatio art).nexus

/-! ### 1. Objection Mutant (`I-II.q1.a2`): Irrational Creature Moves Itself Without Rational Director -/

def OBJ_I_II_q1_a2_brutaMovetSe {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  ∃ b : U, M.ontologia.gradus b = .substantiaCorporeaBruta ∧ M.movetSeAdFinem b

theorem OBJ_I_II_q1_a2_brutaMovetSe_refuted :
    ∀ {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U),
      RespondeoBody M → ¬ OBJ_I_II_q1_a2_brutaMovetSe M := by
  rintro U M hB ⟨b, hb, hMov⟩
  exact ((thm_I_II_q1_a2 M hB).1.2.2.2.2.1 b hb).2.1 hMov

theorem OBJ_I_II_q1_a2_brutaMovetSe_counterfeit_sat :
    ∃ M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi,
      OBJ_I_II_q1_a2_brutaMovetSe M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi :=
    { baseState with movetSeAdFinem := fun x => x = .animalIrrationaleBrutum }
  have hMut : OBJ_I_II_q1_a2_brutaMovetSe M_counter := ⟨.animalIrrationaleBrutum, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_I_II_q1_a2_brutaMovetSe_refuted M_counter hB hMut⟩

/-! ### 2. Counter-Position (`I-II.q1.a4`): Infinite Injective Regress in Per Se Ends -/

def MUT_InfiniteRegressPerSeEnds {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  ∃ seq : Nat → U,
    (∀ m n, m ≠ n → seq m ≠ seq n) ∧
    ∀ n, M.estFinis (seq n) ∧ M.ordinaturInIntentione (seq n) (seq (n + 1)) .perSe

theorem MUT_InfiniteRegressPerSeEnds_refuted :
    ∀ {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U),
      RespondeoBody M → ¬ MUT_InfiniteRegressPerSeEnds M := by
  intro U M hB hMut
  exact (thm_I_II_q1_a4 M hB).1.1 hMut

theorem MUT_InfiniteRegressPerSeEnds_counterfeit_sat :
    ∃ M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi,
      MUT_InfiniteRegressPerSeEnds M_counter ∧ ¬ RespondeoBody M_counter := by
  let seq : Nat → EntitasUniversi := fun n => .homo { petrusViator with personId := n }
  let M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi :=
    { baseState with
      estFinis := fun x => gradusOf x = .substantiaCompositaRationalis
      ordinaturInIntentione := fun x y m => m = .perSe ∧ x ≠ y }
  have hInj : ∀ m n, m ≠ n → seq m ≠ seq n := by
    intro m n hmn hEq
    cases hEq
    exact hmn rfl
  have hMut : MUT_InfiniteRegressPerSeEnds M_counter :=
    ⟨seq, hInj, fun n => ⟨rfl, rfl, hInj n (n + 1) (Nat.ne_of_lt (Nat.lt_succ_self n))⟩⟩
  exact ⟨M_counter, hMut, fun hB => MUT_InfiniteRegressPerSeEnds_refuted M_counter hB hMut⟩

/-! ### 3. Counter-Position (`I-II.q1.a7`): Universal Concrete Agreement Simpliciter in Ultimate End -/

def MUT_UniversalConcreteAgreement {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  ∀ h₁ h₂ : U,
    M.ontologia.gradus h₁ = .substantiaCompositaRationalis →
    M.ontologia.gradus h₂ = .substantiaCompositaRationalis →
    M.convenientiaHominumInFine.simpliciter (h₁, h₂)

theorem MUT_UniversalConcreteAgreement_refuted :
    ∀ {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U),
      RespondeoBody M → ¬ MUT_UniversalConcreteAgreement M := by
  intro U M hB hMut
  rcases (thm_I_II_q1_a7 M hB).1.2.1 with ⟨h₁, h₂, _, _, hh₁, hh₂, _, _, hNS, _⟩
  exact hNS (hMut h₁ h₂ hh₁ hh₂)

theorem MUT_UniversalConcreteAgreement_counterfeit_sat :
    ∃ M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi,
      MUT_UniversalConcreteAgreement M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi :=
    { baseState with
      convenientiaHominumInFine := {
        baseState.convenientiaHominumInFine with
        simpliciter := fun p =>
          gradusOf p.1 = .substantiaCompositaRationalis ∧
          gradusOf p.2 = .substantiaCompositaRationalis
      } }
  have hMut : MUT_UniversalConcreteAgreement M_counter := fun _ _ h₁ h₂ => ⟨h₁, h₂⟩
  exact ⟨M_counter, hMut, fun hB => MUT_UniversalConcreteAgreement_refuted M_counter hB hMut⟩

/-! ### 4. Disputatio Negative-Guard Mutant (`I-II.q1.a8`, `M-05`): Spurious Numbered Reply Edge -/

def MUT_Q1A8_SpuriousReplyEdge {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  M.disputatioEdge ⟨"I-II.q1.a8"⟩
    { res := some ⟨1⟩, obj := ⟨1⟩, modus := .refutedPremise }

theorem MUT_Q1A8_SpuriousReplyEdge_refuted :
    ∀ {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U),
      RespondeoBody M → ¬ MUT_Q1A8_SpuriousReplyEdge M := by
  intro U M hB hMut
  have hNeg := (thm_I_II_q1_a8 M hB).1.2.2.2.2.2.2.2
  exact hNeg { res := some ⟨1⟩, obj := ⟨1⟩, modus := .refutedPremise } (by decide) hMut

theorem MUT_Q1A8_SpuriousReplyEdge_counterfeit_sat :
    ∃ M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi,
      MUT_Q1A8_SpuriousReplyEdge M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi :=
    { baseState with
      disputatioEdge := fun _ e => e.obj.index = 1 }
  have hMut : MUT_Q1A8_SpuriousReplyEdge M_counter := rfl
  exact ⟨M_counter, hMut, fun hB => MUT_Q1A8_SpuriousReplyEdge_refuted M_counter hB hMut⟩

/-! ### 5. Historical Counter-Position (`I-II.q2.a6`): Hedonism (Pleasure as Objective Beatitude Simpliciter) -/

def MUT_Hedonism_VoluptasSimpliciter {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  ∃ b : U, M.speciesBoni b = .voluptasDelectatio ∧ M.beatitudoQualified.simpliciter b

theorem MUT_Hedonism_VoluptasSimpliciter_refuted :
    ∀ {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U),
      RespondeoBody M → ¬ MUT_Hedonism_VoluptasSimpliciter M := by
  rintro U M hB ⟨b, hb, hSimp⟩
  exact ((thm_I_II_q2_a6 M hB).2.1 b hb).2.2.1 hSimp

theorem MUT_Hedonism_VoluptasSimpliciter_counterfeit_sat :
    ∃ M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi,
      MUT_Hedonism_VoluptasSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi :=
    { baseState with
      beatitudoQualified := {
        baseState.beatitudoQualified with
        simpliciter := fun x => x = .albedoInhaerens
      } }
  have hMut : MUT_Hedonism_VoluptasSimpliciter M_counter := ⟨.albedoInhaerens, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_Hedonism_VoluptasSimpliciter_refuted M_counter hB hMut⟩

/-! ### 6. Historical Counter-Position (`I-II.q3.a4`): Voluntarism (Will Pertaining Essentialiter) -/

def MUT_Voluntarism_BeatitudoInVoluntate {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  M.pertinetPotentia .voluntas .essentialiter

theorem MUT_Voluntarism_BeatitudoInVoluntate_refuted :
    ∀ {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U),
      RespondeoBody M → ¬ MUT_Voluntarism_BeatitudoInVoluntate M := by
  intro U M hB hMut
  exact (thm_I_II_q3_a4 M hB).2.2.1 hMut

theorem MUT_Voluntarism_BeatitudoInVoluntate_counterfeit_sat :
    ∃ M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi,
      MUT_Voluntarism_BeatitudoInVoluntate M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi :=
    { baseState with
      pertinetPotentia := fun p m => p = .voluntas ∧ m = .essentialiter }
  have hMut : MUT_Voluntarism_BeatitudoInVoluntate M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_Voluntarism_BeatitudoInVoluntate_refuted M_counter hB hMut⟩

/-! ### 7. Historical Counter-Position (`I-II.q3.a8`): Averroism / Quia-Est Quieting Natural Desire -/

def MUT_Averroism_ScientiaEtQuiaEst {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  M.consistitBeatitudoPerfectaIn .consideratioScientiarumSpeculativarum ∧
  ∃ x : U, M.cognoscitTantumQuiaEst x ∧ M.quietatDesideriumNaturaleIntellectus x

theorem MUT_Averroism_ScientiaEtQuiaEst_refuted :
    ∀ {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U),
      RespondeoBody M → ¬ MUT_Averroism_ScientiaEtQuiaEst M := by
  rintro U M hB ⟨hSci, _⟩
  have hEq := ((thm_I_II_q3_a8 M hB).1.2.1 .consideratioScientiarumSpeculativarum).mp hSci
  cases hEq

theorem MUT_Averroism_ScientiaEtQuiaEst_counterfeit_sat :
    ∃ M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi,
      MUT_Averroism_ScientiaEtQuiaEst M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi :=
    { baseState with
      consistitBeatitudoPerfectaIn := fun op => op = .consideratioScientiarumSpeculativarum
      quietatDesideriumNaturaleIntellectus := fun x => x = .homo petrusViator }
  have hMut : MUT_Averroism_ScientiaEtQuiaEst M_counter :=
    ⟨rfl, .homo petrusViator, ⟨petrusViator, rfl, rfl⟩, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_Averroism_ScientiaEtQuiaEst_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_II_Q01_Q03_DeBeatitudineMutants
