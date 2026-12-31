import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q01_Q03_DeBeatitudine

/-!
@provenance st_id="I-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Ratio", "CausaFinalis", "Determinatio", "Motus", "ActusHumanus", "Accidens", "PerSe", "PerAccidens", "Possibile", "UltimusFinis", "Intentio", "Consilium", "Simpliciter", "SecundumSe", "Beatitudo", "Essentia", "Participatio", "Conveniens", "Virtus", "Habitus", "Fruitio", "ActusSecundus"]
@english_summary "Canonical non-trivial Ω₀ model witness for deepened I_II_Q01_Q03_DeBeatitudine (ST I-II, qq. 1-3) over EntitasUniversi, unified with Ω₀, omega0Ontologia, omega0OrdoModalis, christusComprehensorHumanitas, petrusViator, paulusViator, animalIrrationaleBrutum, and corpusNaturaleLapideum."
-/

namespace FormalSumma.Models.I_II_Q01_Q03_DeBeatitudineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q01_Q03_DeBeatitudine
open FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional `rfl` unification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Distinct human states in `EntitasUniversi` exemplifying external honor, mutable fame, and jurisdiction/power (`q2.a2..a4`). -/
def honoratusViator : RationalAgentState := { paulusViator with personId := 10 }
def famosusViator   : RationalAgentState := { paulusViator with personId := 11 }
def potensViator    : RationalAgentState := { petrusViator with personId := 12, graceAndHabits := paulusViator.graceAndHabits }

/-- Assignment of `SpeciesBonorumCreati` across `EntitasUniversi` inhabitants. -/
def omega0SpeciesBoni : EntitasUniversi → SpeciesBonorumCreati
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

/-- Concrete ultimate end chosen by a human agent in `EntitasUniversi`: charity-rectified agents (`christusComprehensorHumanitas`, `petrusViator`) place it in `.deusActusPurus`, whereas disordered agents (`paulusViator`) place it in `.panisSubstantia`. -/
def ultimusFinisOfHomo (s : RationalAgentState) : EntitasUniversi :=
  if s.graceAndHabits.charity then .deusActusPurus else .panisSubstantia

/-- Canonical adjudicated state witness over `EntitasUniversi` grounded in `Ω₀` and `omega0OrdoModalis`. -/
@[reducible] def witnessState : I_II_Q01_Q03_DeBeatitudineState EntitasUniversi where
  ip                        := defaultIP
  ontologia                 := omega0Ontologia
  ordoModalis               := omega0OrdoModalis
  distinctioUltimiFinis     := {
    idemRe           := fun x y => x = y
    differensRatione := fun x y => x ≠ y
  }
  finisQualificatus         := {
    simpliciter  := fun x => x = .deusActusPurus ∨ x = .panisSubstantia
    secundumQuid := fun r x =>
      r = ratioFinisSubordinati ∧
      (x = .habitusQualitasInhaerens ∨ x = .corpusNaturaleLapideum)
  }
  convenientiaHominumInFine := {
    simpliciter  := fun p =>
      match p.1, p.2 with
      | .homo s₁, .homo s₂ => ultimusFinisOfHomo s₁ = ultimusFinisOfHomo s₂
      | x, y => x = y
    secundumQuid := fun asp p =>
      match asp with
      | .ratioUltimiFinis => gradusOf p.1 = .substantiaCompositaRationalis ∧ gradusOf p.2 = .substantiaCompositaRationalis
      | .idInQuoInvenitur =>
          match p.1, p.2 with
          | .homo s₁, .homo s₂ => ultimusFinisOfHomo s₁ = ultimusFinisOfHomo s₂
          | x, y => x = y
  }
  beatitudoQualified        := {
    simpliciter  := fun x => x = .deusActusPurus
    secundumQuid := fun r x =>
      match r with
      | .instrumentumSustentationis =>
          omega0SpeciesBoni x = .divitiaeNaturales ∨ omega0SpeciesBoni x = .divitiaeArtificiales
      | .testimoniumExcellentiae =>
          omega0SpeciesBoni x = .honor
      | .accidensConsequens =>
          omega0SpeciesBoni x = .voluptasDelectatio
      | .adeptioFinisQuo =>
          x = .habitusQualitasInhaerens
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
  agiturAdFinemAbAlio := fun x =>
    gradusOf x = .substantiaCorporeaBruta
  dirigitAdFinem := fun d x =>
    d = .deusActusPurus ∧ gradusOf x = .substantiaCorporeaBruta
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
    | .perAccidens =>
        a = .actusDeliberatusCaritatis ∧ f = .panisSubstantia
  datSpeciemMoralem := fun f a =>
    ((a = .actusDeliberatusCaritatis ∨ a = .actusDeliberatusEleemosynae) ∧ f = .deusActusPurus) ∨
    (a = .actusDeliberatusTerrenus ∧ f = .panisSubstantia)
  speciesMoralisActus := fun a =>
    match a with
    | .actusDeliberatusCaritatis   => ratioCaritatisDei
    | .actusDeliberatusEleemosynae => ratioCaritatisDei
    | _                            => ratioSustentationis
  ratioFinis := fun f =>
    if f == .deusActusPurus then ratioCaritatisDei else ratioSustentationis
  estMedium := fun x =>
    x = .habitusQualitasInhaerens ∨ x = .corpusNaturaleLapideum
  ordinaturInIntentione := fun x y m =>
    m = .perSe ∧
    ((x = .habitusQualitasInhaerens ∧ y = .deusActusPurus) ∨
     (x = .corpusNaturaleLapideum ∧ y = .panisSubstantia))
  priusInExecutione := fun x y m =>
    m = .perSe ∧
    ((x = .habitusQualitasInhaerens ∧ y = .deusActusPurus) ∨
     (x = .corpusNaturaleLapideum ∧ y = .panisSubstantia))
  estUltimusFinis := fun h f =>
    ∃ s : RationalAgentState, h = .homo s ∧ f = ultimusFinisOfHomo s
  existimatBonumPerfectum := fun h f =>
    ∃ s : RationalAgentState, h = .homo s ∧ f = ultimusFinisOfHomo s
  vult := fun h x =>
    ∃ s : RationalAgentState, h = .homo s ∧
      (x = ultimusFinisOfHomo s ∨
       (s.graceAndHabits.charity = true ∧ x = .habitusQualitasInhaerens) ∨
       (s.graceAndHabits.charity = false ∧ x = .corpusNaturaleLapideum))
  subRationeBoni := fun h _ =>
    gradusOf h = .substantiaCompositaRationalis
  movetAppetitumUtPrimumMovens := fun h f x =>
    ∃ s : RationalAgentState, h = .homo s ∧ f = ultimusFinisOfHomo s ∧ x ≠ f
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

  speciesBoni                  := omega0SpeciesBoni
  ordinaturAdBonum             := fun x y =>
    (x = .panisSubstantia ∧ gradusOf y = .substantiaCompositaRationalis) ∨
    (x = .corpusNaturaleLapideum ∧ y = .panisSubstantia) ∨
    (omega0SpeciesBoni x = .bonumCorporis ∧ y = .habitusQualitasInhaerens)
  estSignumExcellentiae        := fun b => omega0SpeciesBoni b = .honor
  estIpsaExcellentia           := fun b => b = .deusActusPurus
  estNotitiaHumana             := fun b => omega0SpeciesBoni b = .famaGloria
  estNotitiaDivina             := fun g => g = .deusActusPurus
  causatBonumRei               := fun g => g = .deusActusPurus
  habetRationemPrincipii       := fun b => omega0SpeciesBoni b = .potestas
  indifferensAdBonumEtMalum    := fun b => omega0SpeciesBoni b = .potestas
  estSummumBonum               := fun g => g = .deusActusPurus
  estPerSeAccidensBeatitudinis := fun b => omega0SpeciesBoni b = .voluptasDelectatio
  estQuiesInBonoHabito         := fun b => omega0SpeciesBoni b = .voluptasDelectatio
  estBonumParticipatum         := fun b => gradusOf b ≠ .actusPurusDeus
  estBonumIncreatum            := fun g => g = .deusActusPurus
  quietatTotaliterVoluntatem   := fun g => g = .deusActusPurus
  consistitBeatitudoModus      := fun x mf =>
    match mf with
    | .finisCuius => x = .deusActusPurus
    | .finisQuo   => x = .habitusQualitasInhaerens

  estBeatitudoUtAdeptio  := fun x => x = .habitusQualitasInhaerens
  genusOperationis       := fun x =>
    if x == .habitusQualitasInhaerens then some .operatioImmanens else none
  estActusSecundus       := fun x => x = .habitusQualitasInhaerens
  estActusPrimusTantum   := fun x => x = .albedoInhaerens
  statusViaeAgentis      := fun x =>
    match x with
    | .homo s => some s.statusViae
    | _       => none
  gradusBeatitudinisAgentis := fun x =>
    match x with
    | .homo s =>
        match s.statusViae with
        | .comprehensorBeatus => some .beatitudoPerfecta
        | .inVia              => some .beatitudoImperfecta
        | _                   => none
    | _ => none
  estOperatioContinuaPerpetua := fun gb => gb = .beatitudoPerfecta
  pertinetPotentia := fun p m =>
    match p, m with
    | .intellectusSpeculativus, .essentialiter => (1 : Nat) = 1
    | .sensitiva, .antecedenter                => (1 : Nat) = 1
    | .sensitiva, .consequenter                => (1 : Nat) = 1
    | .voluntas, .consequenter                 => (1 : Nat) = 1
    | _, _                                     => (1 : Nat) = 0
  redditFinemPraesentem := fun p => p = .intellectusSpeculativus
  quaeriturPropterSe := fun op => op = .visioEssentiaeDivinae
  estOperabileAbHomine := fun x => gradusOf x = .substantiaCorporeaBruta
  exSensibilibusPrincipiis := fun op => op = .consideratioScientiarumSpeculativarum
  attingitEssentiamDivinam := fun op => op = .visioEssentiaeDivinae
  habetVeritatemParticipatam := fun a => gradusOf a = .substantiaSeparataAngelus
  cognoscitTantumQuiaEst := fun x =>
    ∃ s : RationalAgentState, x = .homo s ∧ s.statusViae = .inVia
  quietatDesideriumNaturaleIntellectus := fun x =>
    ∃ s : RationalAgentState, x = .homo s ∧ s.statusViae = .comprehensorBeatus
  videtEssentiamDivinam := fun x g =>
    g = .deusActusPurus ∧
    ∃ s : RationalAgentState, x = .homo s ∧ s.statusViae = .comprehensorBeatus
  consistitBeatitudoPerfectaIn := fun op => op = .visioEssentiaeDivinae
  consistitBeatitudoImperfectaIn := fun op =>
    op = .consideratioScientiarumSpeculativarum ∨ op = .cognitioSubstantiarumSeparatarum

  directaQ1A8    := fun o => o = .obj1 ∨ o = .obj2 ∨ o = .obj3
  solvitQ3A2     := fun r o g => mappa_q3_a2 r = (o, g)
  directaQ3A2    := fun o => directaInCorpore_q3_a2 o = true
  disputatio     := canonicalDisputatio
  disputatioEdge := fun art e => e ∈ (canonicalDisputatio art).nexus

private theorem witness_disputatioVerified (stId : String) :
    disputatioVerified witnessState stId :=
  ⟨rfl, fun _ => Iff.rfl, fun _ hNot hIn => hNot hIn⟩

/-- External Spine Contract: proves `witnessState` satisfies the full `RespondeoBody` of `ST I-II, qq. 1-3`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_⟩
  · -- RespondeoQ1 (q1.a1 .. q1.a8)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- q1.a1
      refine ⟨⟨.homo petrusViator, rfl, ⟨rfl, by decide⟩, fun h => h.2 rfl⟩, ?_, witness_disputatioVerified _⟩
      intro h a hh
      have hh' : gradusOf h = .substantiaCompositaRationalis := hh
      refine ⟨?_, ?_, ?_, ?_⟩
      · cases a <;> simp [hh']
      · cases a <;> simp [hh']
      · intro hHum
        cases a with
        | actusDeliberatusCaritatis   => exact ⟨.deusActusPurus, Or.inl rfl, hh, by decide, Or.inl ⟨rfl, rfl⟩⟩
        | actusDeliberatusEleemosynae => exact ⟨.deusActusPurus, Or.inl rfl, hh, by decide, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩
        | actusDeliberatusTerrenus    => exact ⟨.panisSubstantia, Or.inr (Or.inl rfl), hh, by decide, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩
        | actusIndeliberatusMotus     => cases hHum
      · intro hHom hDom
        cases a <;> simp at hHom hDom
    · -- q1.a2
      refine ⟨⟨.homo petrusViator, .animalIrrationaleBrutum, rfl, rfl⟩, ?_, ?_, ?_, ?_, witness_disputatioVerified _⟩
      · intro x hx
        refine ⟨⟨⟨.deusActusPurus, Or.inl rfl, rfl, hx⟩, hx⟩, ⟨.deusActusPurus, Or.inl rfl, rfl, hx⟩, hx, ?_⟩
        rcases hx with h1 | h2 | h3
        · exact Or.inl (Or.inr (Or.inr h1))
        · exact Or.inl (Or.inr (Or.inl h2))
        · exact Or.inr h3
      · intro x; exact Iff.rfl
      · intro x hx
        rcases hx with h1 | h2
        · exact ⟨Or.inr (Or.inr h1), Or.inr (Or.inr h1)⟩
        · exact ⟨Or.inr (Or.inl h2), Or.inr (Or.inl h2)⟩
      · intro x hx
        have hx' : gradusOf x = .substantiaCorporeaBruta := hx
        have hNotRat : ¬ witnessState.estNaturaRationalis x := by
          dsimp [witnessState]; rw [hx']; rintro (h | h | h) <;> cases h
        exact ⟨hNotRat, hNotRat, hx', ⟨.deusActusPurus, Or.inl rfl, rfl, hx'⟩⟩
    · -- q1.a3
      refine ⟨⟨.deusActusPurus, .panisSubstantia, Or.inl ⟨Or.inl rfl, rfl⟩, Or.inl ⟨Or.inr rfl, rfl⟩, ⟨rfl, rfl⟩, by decide⟩,
        ?_, ?_, witness_disputatioVerified _⟩
      · intro a f _
        refine ⟨fun h => h, ?_⟩
        rintro ⟨rfl, rfl⟩ hPerSe
        rcases hPerSe with ⟨_, hEq⟩ | ⟨hTer, _⟩
        · cases hEq
        · cases hTer
      · intro a₁ a₂ f₁ f₂ _ _ hf₁ hf₂
        rcases hf₁ with ⟨hA₁, rfl⟩ | ⟨rfl, rfl⟩ <;> rcases hf₂ with ⟨hA₂, rfl⟩ | ⟨rfl, rfl⟩
        · rcases hA₁ with rfl | rfl <;> rcases hA₂ with rfl | rfl <;> decide
        · rcases hA₁ with rfl | rfl <;> decide
        · rcases hA₂ with rfl | rfl <;> decide
        · decide
    · -- q1.a4
      refine ⟨?_, ?_, ?_, ?_, ?_, witness_disputatioVerified _⟩
      · rintro ⟨seq, _, hChain⟩
        have h0 := (hChain 0).2.2
        have h1 := (hChain 1).2.2
        rcases h0 with ⟨_, hEq1⟩ | ⟨_, hEq1⟩ <;> rw [hEq1] at h1 <;>
          rcases h1 with ⟨hBad, _⟩ | ⟨hBad, _⟩ <;> cases hBad
      · rintro ⟨seq, _, hChain⟩
        have h0 := (hChain 0).2.2
        have h1 := (hChain 1).2.2
        rcases h1 with ⟨_, hEq1⟩ | ⟨_, hEq1⟩ <;> rw [hEq1] at h0 <;>
          rcases h0 with ⟨hBad, _⟩ | ⟨hBad, _⟩ <;> cases hBad
      · refine ⟨.habitusQualitasInhaerens, .deusActusPurus, Or.inl rfl, Or.inl rfl, ?_, ⟨rfl, Or.inl rfl⟩,
          ⟨rfl, Or.inl ⟨rfl, rfl⟩⟩, ⟨rfl, Or.inl ⟨rfl, rfl⟩⟩⟩
        rintro (h | h) <;> cases h
      · intro h hh
        cases h <;> try cases hh
        rename_i s
        refine ⟨ultimusFinisOfHomo s, ⟨s, rfl, rfl⟩, ?_, ?_⟩
        · dsimp [witnessState, ultimusFinisOfHomo]
          cases hCh : s.graceAndHabits.charity <;> simp
        · intro x ⟨s', hs', hx⟩
          cases hs'
          rcases hx with rfl | ⟨hCh, rfl⟩ | ⟨hCh, rfl⟩
          · exact Or.inl rfl
          · refine Or.inr ⟨rfl, Or.inl ⟨rfl, ?_⟩⟩
            simp [ultimusFinisOfHomo, hCh]
          · refine Or.inr ⟨rfl, Or.inr ⟨rfl, ?_⟩⟩
            simp [ultimusFinisOfHomo, hCh]
      · intro h e₁ e₂ ⟨_, hOrd⟩ ⟨s, _, he₁⟩
        subst he₁
        dsimp [ultimusFinisOfHomo] at hOrd
        cases hCh : s.graceAndHabits.charity <;> simp [hCh] at hOrd
    · -- q1.a5
      refine ⟨?_, ?_, witness_disputatioVerified _⟩
      · rintro h f₁ f₂ _ ⟨s₁, rfl, rfl⟩ ⟨s₂, hs₂, rfl⟩
        cases hs₂
        exact ⟨rfl, ⟨s₁, rfl, rfl⟩⟩
      · rintro ⟨h, f₁, f₂, _, ⟨s₁, rfl, rfl⟩, ⟨s₂, hs₂, rfl⟩, hNe⟩
        cases hs₂
        exact hNe rfl
    · -- q1.a6
      refine ⟨⟨.homo petrusViator, .habitusQualitasInhaerens, .deusActusPurus,
        rfl, ⟨petrusViator, rfl, rfl⟩, ⟨petrusViator, rfl, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩, by decide⟩,
        ?_, witness_disputatioVerified _⟩
      intro h x hh ⟨s, hs, hx⟩
      subst hs
      refine ⟨hh, ultimusFinisOfHomo s, ⟨s, rfl, rfl⟩, ?_⟩
      rcases hx with rfl | ⟨hCh, rfl⟩ | ⟨hCh, rfl⟩
      · exact Or.inl rfl
      · refine Or.inr ⟨⟨rfl, Or.inl ⟨rfl, ?_⟩⟩, ⟨s, rfl, rfl, ?_⟩⟩ <;> simp [ultimusFinisOfHomo, hCh]
      · refine Or.inr ⟨⟨rfl, Or.inr ⟨rfl, ?_⟩⟩, ⟨s, rfl, rfl, ?_⟩⟩ <;> simp [ultimusFinisOfHomo, hCh]
    · -- q1.a7
      refine ⟨?_, ?_, ⟨.homo petrusViator, rfl, ⟨petrusViator, rfl, rfl⟩⟩, ?_, witness_disputatioVerified _⟩
      · intro h₁ h₂ f₁ f₂ hh₁ hh₂ _ _
        exact ⟨rfl, hh₁, hh₂⟩
      · refine ⟨.homo petrusViator, .homo paulusViator, .deusActusPurus, .panisSubstantia,
          rfl, rfl, ⟨petrusViator, rfl, rfl⟩, ⟨paulusViator, rfl, rfl⟩,
          by decide, by decide, by decide, by decide⟩
      · rintro h f _ ⟨s₁, rfl, hCh⟩ ⟨s₂, hs₂, rfl⟩
        cases hs₂
        simp [omega0Ontologia, gradusOf, ultimusFinisOfHomo, hCh]
    · -- q1.a8
      refine ⟨⟨.deusActusPurus, .angelusMichael, .homo petrusViator, .animalIrrationaleBrutum,
        rfl, rfl, rfl, rfl, rfl⟩, ?_, ?_, ?_, ?_, witness_disputatioVerified _⟩
      · intro c hc; exact hc
      · intro r hr
        have hr' : gradusOf r = .substantiaSeparataAngelus ∨ gradusOf r = .substantiaCompositaRationalis := hr
        refine ⟨hr', ?_⟩
        dsimp [witnessState]
        rcases hr' with h1 | h2
        · rw [h1]
        · rw [h2]
      · intro b hb
        have hb' : gradusOf b = .substantiaCorporeaBruta := hb
        refine ⟨?_, ?_⟩
        · dsimp [witnessState]; rw [hb']; rintro (h | h) <;> cases h
        · dsimp [witnessState]; rw [hb']
      · intro o
        cases o <;> decide
  · -- RespondeoQ2 (q2.a1 .. q2.a8)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- q2.a1
      refine ⟨⟨.panisSubstantia, .corpusNaturaleLapideum, .homo petrusViator,
        rfl, rfl, rfl, Or.inl ⟨rfl, rfl⟩, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩, ?_, witness_disputatioVerified _⟩
      intro b hb
      refine ⟨?_, hb, ?_⟩ <;> (rintro rfl; rcases hb with h | h <;> cases h)
    · -- q2.a2
      refine ⟨⟨.homo honoratusViator, rfl⟩, ?_, witness_disputatioVerified _⟩
      intro b hb
      refine ⟨hb, ?_, ?_, hb, ?_⟩ <;> (rintro rfl; cases hb)
    · -- q2.a3
      refine ⟨⟨.homo famosusViator, .deusActusPurus, rfl, rfl⟩, ?_, ?_, witness_disputatioVerified _⟩
      · intro b hb
        refine ⟨hb, ?_, ?_, ?_, ?_⟩ <;> (rintro rfl; cases hb)
      · rintro g rfl; exact ⟨rfl, rfl⟩
    · -- q2.a4
      refine ⟨⟨.homo potensViator, rfl⟩, ?_, witness_disputatioVerified _⟩
      intro b hb
      refine ⟨hb, hb, ?_, ?_⟩ <;> (rintro rfl; cases hb)
    · -- q2.a5
      refine ⟨⟨.animalIrrationaleBrutum, .habitusQualitasInhaerens, rfl, rfl⟩, ?_, ?_, witness_disputatioVerified _⟩
      · rintro h hh rfl; cases hh
      · intro b hb
        refine ⟨⟨.habitusQualitasInhaerens, rfl, Or.inr (Or.inr ⟨hb, rfl⟩)⟩, ?_, ?_⟩ <;> (rintro rfl; cases hb)
    · -- q2.a6
      refine ⟨⟨.albedoInhaerens, rfl⟩, ?_, witness_disputatioVerified _⟩
      intro b hb
      refine ⟨hb, hb, ?_, hb, ?_, ?_⟩ <;> (rintro rfl; cases hb)
    · -- q2.a7
      refine ⟨⟨.habitusQualitasInhaerens, rfl, rfl⟩, ?_, witness_disputatioVerified _⟩
      intro b hb
      have hNe : b ≠ .deusActusPurus := by rintro rfl; cases hb
      exact ⟨hNe, hNe, hNe, fun h => h⟩
    · -- q2.a8
      refine ⟨⟨.angelusMichael, .deusActusPurus, rfl, rfl⟩, ?_, ?_, witness_disputatioVerified _⟩
      · intro b hb
        have hNe : b ≠ .deusActusPurus := by rintro rfl; exact hb rfl
        exact ⟨hNe, hb, hNe, hNe, hNe, hNe⟩
      · intro x
        cases x with
        | deusActusPurus =>
            exact ⟨⟨fun _ => ⟨rfl, rfl⟩, fun _ => rfl⟩,
                   ⟨fun _ => rfl, fun _ => rfl⟩,
                   ⟨fun _ => rfl, fun _ => rfl⟩⟩
        | _ =>
            exact ⟨⟨fun h => (by cases h), fun h => (by cases h.1)⟩,
                   ⟨fun h => (by cases h), fun h => (by cases h)⟩,
                   ⟨fun h => (by cases h), fun h => (by cases h)⟩⟩
  · -- RespondeoQ3 (q3.a1 .. q3.a8)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- q3.a1
      refine ⟨⟨.deusActusPurus, .habitusQualitasInhaerens,
        rfl, rfl, rfl, fun h => (by cases h), rfl, fun h => (by cases h),
        fun h => (by cases h), rfl, fun h => (by cases h)⟩,
        ?_, witness_disputatioVerified _⟩
      rintro x rfl
      exact ⟨fun h => (by cases h), rfl, fun h => (by cases h)⟩
    · -- q3.a2
      refine ⟨?_, rfl, by decide, ?_, ?_, ?_, witness_disputatioVerified _⟩
      · rintro c rfl; exact ⟨rfl, by decide, rfl⟩
      · exact ⟨.homo christusComprehensorHumanitas, .homo petrusViator,
          rfl, rfl, rfl, rfl, rfl, rfl, ⟨petrusViator, rfl, rfl⟩⟩
      · intro r o g; exact Iff.rfl
      · intro o; exact Iff.rfl
    · -- q3.a3
      exact ⟨by decide, by decide, rfl, rfl, by decide, by decide, witness_disputatioVerified _⟩
    · -- q3.a4
      exact ⟨rfl, by decide, by decide, rfl, by decide, witness_disputatioVerified _⟩
    · -- q3.a5
      refine ⟨?_, rfl, by decide, by decide, ?_, ⟨.corpusNaturaleLapideum, rfl, rfl⟩, witness_disputatioVerified _⟩
      · intro p; cases p <;> decide
      · intro g hg hOp
        dsimp [witnessState, omega0Ontologia] at hg hOp
        rw [hg] at hOp
        cases hOp
    · -- q3.a6
      exact ⟨rfl, by decide, by decide, Or.inl rfl, witness_disputatioVerified _⟩
    · -- q3.a7
      refine ⟨⟨.angelusMichael, rfl⟩, ?_, by decide, by decide, Or.inr rfl, witness_disputatioVerified _⟩
      intro a ha
      refine ⟨ha, ?_⟩
      rintro rfl; cases ha
    · -- q3.a8
      refine ⟨rfl, ?_, ?_, ?_, witness_disputatioVerified _⟩
      · intro op; exact Iff.rfl
      · rintro x ⟨s₁, rfl, hVia⟩ ⟨s₂, hs₂, hComp⟩
        cases hs₂
        rw [hVia] at hComp
        cases hComp
      · exact ⟨.homo petrusViator, .homo christusComprehensorHumanitas, .deusActusPurus,
          rfl, rfl, ⟨petrusViator, rfl, rfl⟩, rfl, rfl, rfl,
          ⟨rfl, christusComprehensorHumanitas, rfl, rfl⟩,
          ⟨christusComprehensorHumanitas, rfl, rfl⟩,
          ⟨rfl, christusComprehensorHumanitas, rfl, rfl⟩,
          id⟩

/-- `@non_trivial_witness`: `Ω₀` and `witnessState` populate distinct rational agents (`christusComprehensorHumanitas`,
`petrusViator`, `paulusViator`), irrational corporeal creatures (`animalIrrationaleBrutum`, `corpusNaturaleLapideum`),
angels (`angelusMichael`), and pure act (`deusActusPurus`). -/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧
    christusComprehensorHumanitas ≠ petrusViator ∧
    EntitasUniversi.animalIrrationaleBrutum ≠ EntitasUniversi.corpusNaturaleLapideum ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.angelusMichael ∧
    witnessUniverse = Ω₀ :=
  ⟨omega0_non_trivial_agents, by decide, by decide, by decide, rfl⟩

end FormalSumma.Models.I_II_Q01_Q03_DeBeatitudineModel
