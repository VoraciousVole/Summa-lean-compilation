import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q15_Q17_DeIncarnatione

/-!
@provenance st_id="III.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Peccatum", "FomesPeccati", "Ignorantia", "Passibilis", "DolorSensibilis", "Tristitia", "Timor", "Admiratio", "Ira", "Viator", "Beatitudo", "Suppositum", "Hypostasis", "Natura", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "Phase 5B.1 D3_FIRST_ORDER_DEEP canonical Ω₀ witness model instantiating III_Q15_Q17_DeIncarnationeState over a Sigma-fibered Ω₀ carrier grounded in omega0Ontologia, omega0OrdoModalis, christusComprehensorHumanitas, petrusViator, and paulusViator, proving RespondeoBody witnessState across all 24 articles of ST III, qq. 15-17."
-/

namespace FormalSumma.Models.III_Q15_Q17_DeIncarnationeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q15_Q17_DeIncarnatione
open FormalSumma.Adjudicated.III_Q15_Q17_DeIncarnatione

/-! ## Canonical `Ω₀` Universe Anchor & Non-Triviality Witness -/

/-- Canonical Thomistic universe witnessing `ST III, qq. 15–17`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
`@non_trivial_witness`: `Ω₀` contains distinct rational agents (`petrusViator ≠ paulusViator`,
`christusComprehensorHumanitas ≠ petrusViator`, `|agents| = 2 > 1`) and distinct ontological grades.
-/
theorem witness_non_trivial_distinct :
    petrusViator ≠ paulusViator ∧
    christusComprehensorHumanitas ≠ petrusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo christusComprehensorHumanitas := by
  refine ⟨omega0_non_trivial_agents, by decide, ?_, by decide⟩
  simp [witnessUniverse, Ω₀]

/-! ## Sigma-Fibered Christological Carrier over `EntitasUniversi` -/

/-- First-order Christological carrier embedding `EntitasUniversi` (`Ω₀`) alongside hypostatic-union aspects. -/
inductive CarrierIncarnatio where
  | univ (e : EntitasUniversi)
  | christusDeusHomo
  | animaChristiBeata
  | corpusChristiPassibile
  deriving DecidableEq, Repr

/-- Projection of `CarrierIncarnatio` onto `EntitasUniversi` preserving `GradusEntis` over `Ω₀`. -/
def toEntitasUniversi : CarrierIncarnatio → EntitasUniversi
  | .univ e                 => e
  | .christusDeusHomo       => .homo christusComprehensorHumanitas
  | .animaChristiBeata      => .homo christusComprehensorHumanitas
  | .corpusChristiPassibile => .homo christusComprehensorHumanitas

/-- Canonical `OntologiaPrima CarrierIncarnatio` induced directly from `omega0Ontologia`. -/
def carrierOntologia : OntologiaPrima CarrierIncarnatio where
  gradus              := fun x => omega0Ontologia.gradus (toEntitasUniversi x)
  esseIdemCumEssentia := fun x => omega0Ontologia.esseIdemCumEssentia (toEntitasUniversi x)
  habetPotentiamPass  := fun x => omega0Ontologia.habetPotentiamPass (toEntitasUniversi x)
  materiaPrima        := fun x => omega0Ontologia.materiaPrima (toEntitasUniversi x)
  formaSubstantialis  := fun x => omega0Ontologia.formaSubstantialis (toEntitasUniversi x)
  aptitudoAdSubiectum := fun x => omega0Ontologia.aptitudoAdSubiectum (toEntitasUniversi x)
  inhaerentiaActualis := fun x => omega0Ontologia.inhaerentiaActualis (toEntitasUniversi x)
  actusPurus_simplicitas := fun x hx => omega0Ontologia.actusPurus_simplicitas (toEntitasUniversi x) hx
  accidens_aptitudo      := fun x hx => omega0Ontologia.accidens_aptitudo (toEntitasUniversi x) hx
  inhaerens_actualis     := fun x hx => omega0Ontologia.inhaerens_actualis (toEntitasUniversi x) hx
  species_sine_subiecto  := fun x hx => omega0Ontologia.species_sine_subiecto (toEntitasUniversi x) hx

/-- `HabitusCorridorSpec` mapping Christ's human soul (`christusComprehensorHumanitas`) and `Ω₀` wayfarers. -/
def carrierHabitus (u : CarrierIncarnatio) :
    HabitusCorridorSpec CarrierIncarnatio FacultasAnimaeChristi Ratio :=
  match u with
  | .univ (.homo s) =>
      { subiectum       := .univ (.homo s)
        facultas        := .voluntasSuperior
        ratioFormalis   := Ratio.mk "habitusViatoris"
        origo           := if s.graceAndHabits.infusedVirtues then .infususADeo else .acquisitusPerActus
        medium          := .mediumRationis
        habetCaritatem  := s.graceAndHabits.charity
        habetPrudentiam := s.graceAndHabits.infusedVirtues }
  | _ =>
      { subiectum       := u
        facultas        := .voluntasSuperior
        ratioFormalis   := Ratio.mk "plenitudoGratiaeCapitisChristi"
        origo           := .infususADeo
        medium          := .mediumRationis
        habetCaritatem  := christusComprehensorHumanitas.graceAndHabits.charity
        habetPrudentiam := christusComprehensorHumanitas.graceAndHabits.infusedVirtues }

/-- Hypostatic `idemRe` equivalence uniting `.univ .deusActusPurus` (the eternal Word) and `.christusDeusHomo`. -/
def isVerbumSuppositum : CarrierIncarnatio → Prop
  | .univ .deusActusPurus | .christusDeusHomo => True
  | _                                         => False

/--
`@non_trivial_witness`: Canonical state witness for `III_Q15_Q17_DeIncarnationeState CarrierIncarnatio`,
grounded in `Ω₀`, `omega0Ontologia`, `omega0OrdoModalis`, `christusComprehensorHumanitas`,
`petrusViator`, `paulusViator`, and `defaultIP`.
-/
def witnessState : III_Q15_Q17_DeIncarnationeState CarrierIncarnatio where
  ip             := defaultIP
  ontologia      := carrierOntologia
  ordoModalis    := omega0OrdoModalis
  numObjections  := canonNumObjections
  numSedContra   := canonNumSedContra
  numResolutions := canonNumResolutions
  disputatioEdge := canonDisputatioEdge

  personaVerbi       := .univ .deusActusPurus
  christus           := .christusDeusHomo
  animaChristi       := .animaChristiBeata
  corpusChristi      := .corpusChristiPassibile
  suppositumUnicum   := ⟨.univ .deusActusPurus⟩
  naturaDivina       := ⟨.univ .deusActusPurus⟩
  naturaHumana       := ⟨.univ (.homo christusComprehensorHumanitas)⟩
  essePersonaleVerbi := ⟨.univ .deusActusPurus⟩

  distinctioHypostatica :=
    { idemRe          := fun x y => x = y ∨ (isVerbumSuppositum x ∧ isVerbumSuppositum y)
      differensRatione := fun x y => x ≠ y }
  subsistitInNatura := fun s n =>
    s = ⟨.univ .deusActusPurus⟩ ∧
    (n = ⟨.univ .deusActusPurus⟩ ∨ n = ⟨.univ (.homo christusComprehensorHumanitas)⟩)
  unioInNaturaConfusa := fun n1 n2 => n1 = n2

  -- III.q15.aa.1–3
  habetGratiamPlenam := fun u =>
    (u = .christusDeusHomo ∨ u = .animaChristiBeata) ∧
    christusComprehensorHumanitas.graceAndHabits.sanctifyingGrace = true ∧
    christusComprehensorHumanitas.graceAndHabits.infusedVirtues = true
  habitusAnimae := carrierHabitus
  habetPeccatum :=
    { simpliciter  := fun u => u = .univ (.homo paulusViator) ∧ paulusViator.graceAndHabits.sanctifyingGrace = false
      secundumQuid := fun r u =>
        match r with
        | .ratioCulpae => u = .univ (.homo paulusViator)
        | .ratioPoenaeAssumptae => u = .christusDeusHomo ∧ carrierOntologia.materiaPrima .corpusChristiPassibile
        | .ratioSacrificiiProPeccato => u = .christusDeusHomo ∧ christusComprehensorHumanitas.graceAndHabits.charity = true }
  causalitasDefectusAssumpti := fun _ => .perSe
  appetitusSubiectusRationi := fun u =>
    (u = .christusDeusHomo ∨ u = .animaChristiBeata) ∧
    christusComprehensorHumanitas.graceAndHabits.synderesis = true
  habetFomitemPeccati := fun u =>
    u = .univ (.homo paulusViator) ∨ u = .univ (.homo petrusViator)
  habetScientiamPlenam := fun u g =>
    u = .christusDeusHomo ∧
    match g with
    | .scientiaDivina => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    | _               => christusComprehensorHumanitas.graceAndHabits.infusedVirtues = true
  habetIgnorantiam :=
    { simpliciter  := fun u => u = .univ (.homo paulusViator)
      secundumQuid := fun g u => g = .scientiaAcquisita ∧ u = .christusDeusHomo }
  profectusExperientiae := fun u g => u = .christusDeusHomo ∧ g = .scientiaAcquisita

  -- III.q15.aa.4–10
  patiturAnimaSecundum := fun u m =>
    u = .animaChristiBeata ∧ m ≠ .passioVitiosaContraRationem
  causalitasPassionisCorporalis := fun _ => .perAccidens
  passionesRegulataeRatione := fun u =>
    u = .animaChristiBeata ∧ christusComprehensorHumanitas.graceAndHabits.acquiredJustice = true
  redundantiaBeatitudinisSuspensa := fun u => u = .christusDeusHomo
  estCorpusPassibileEtMortale := fun u =>
    (u = .christusDeusHomo ∨ u = .corpusChristiPassibile) ∧
    carrierOntologia.materiaPrima .corpusChristiPassibile
  habetDoloremSensibilem := fun u =>
    u = .christusDeusHomo ∧ carrierOntologia.materiaPrima .corpusChristiPassibile
  habetGaudiumFruitionis := fun u =>
    u = .animaChristiBeata ∧ christusComprehensorHumanitas.statusViae = .comprehensorBeatus
  habetTristitiamVeram := fun u =>
    u = .christusDeusHomo ∧ carrierOntologia.habetPotentiamPass .animaChristiBeata
  habetTimoremSecundum := fun u m =>
    u = .christusDeusHomo ∧ m = .timorNaturalisMaliApprehensi
  admiratioInChristo :=
    { simpliciter  := fun u => u = .univ (.homo paulusViator)
      secundumQuid := fun g u => g = .scientiaAcquisita ∧ u = .christusDeusHomo }
  iraQualificata :=
    { simpliciter  := fun u => u = .univ (.homo paulusViator)
      secundumQuid := fun g u => g = .iraPerZelumRationis ∧ u = .christusDeusHomo }
  habetStatumViae := fun u s =>
    match u with
    | .christusDeusHomo =>
        s = petrusViator.statusViae ∨ s = christusComprehensorHumanitas.statusViae
    | .univ (.homo ag) =>
        s = ag.statusViae
    | _ =>
        s = christusComprehensorHumanitas.statusViae
  statusSecundumRespectum := fun _ r =>
    match r with
    | .secundumCorporisPassibilitatem => petrusViator.statusViae
    | .secundumAnimaeFruitionem       => christusComprehensorHumanitas.statusViae

  -- III.q16.aa.1–12
  praedicaturConcreteDeSupposito := fun u m p =>
    isVerbumSuppositum u ∧
    m = .identitasSuppositi ∧
    (p = .divinaAeternaImmutabilis ∨ p = .humanaCreataPassibilis)
  praedicaturAbstracteDeNatura := fun n p =>
    (n = ⟨.univ .deusActusPurus⟩ ∧ p = .divinaAeternaImmutabilis) ∨
    (n = ⟨.univ (.homo christusComprehensorHumanitas)⟩ ∧ p = .humanaCreataPassibilis)
  factusEstInNatura := fun s n =>
    s = ⟨.univ .deusActusPurus⟩ ∧ n = ⟨.univ (.homo christusComprehensorHumanitas)⟩
  subitMutationemIntrinsecam := fun _ => petrusViator = paulusViator
  relatioRealisAssumptionis := fun n s =>
    n = ⟨.univ (.homo christusComprehensorHumanitas)⟩ ∧ s = ⟨.univ .deusActusPurus⟩
  homoFactusDeusQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun s u =>
        s = .significatTerminumAssumptionisIncarnationem ∧ u = .christusDeusHomo }
  estCreaturaQual :=
    { simpliciter  := fun u => u = .univ (.homo petrusViator)
      secundumQuid := fun r u =>
        r = .rationeNaturaeHumanaeAssumptae ∧ u = .christusDeusHomo }
  incoepitEsseQual :=
    { simpliciter  := fun u => u = .univ (.homo petrusViator)
      secundumQuid := fun r u =>
        r = .rationeNaturaeHumanaeAssumptae ∧ u = .christusDeusHomo }
  fuitAbAeterno := fun u =>
    isVerbumSuppositum u ∧ ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  reduplicatioCreaturaQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun m u => m = .rationeNaturae ∧ u = .christusDeusHomo }
  reduplicatioDeusQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun m u => m = .rationeSuppositi ∧ u = .christusDeusHomo }
  reduplicatioHypostasisQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun m u => m = .rationeSuppositi ∧ u = .christusDeusHomo }

  -- III.q17.aa.1–2
  estUnumSimpliciter := fun u => isVerbumSuppositum u
  estDuoQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r u =>
        r = .rationeNaturaeHumanaeAssumptae ∧ u = .christusDeusHomo }
  naturaeInChristo :=
    [⟨.univ .deusActusPurus⟩, ⟨.univ (.homo christusComprehensorHumanitas)⟩]
  suppositaInChristo := [⟨.univ .deusActusPurus⟩]
  essePertinetPerSeAdSuppositum := fun e s =>
    e = ⟨.univ .deusActusPurus⟩ ∧ s = ⟨.univ .deusActusPurus⟩
  pluralitasEsseQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun a u => a = .esseSecundumQuidNaturae ∧ u = .christusDeusHomo }
  esseSimpliciterInChristo := [⟨.univ .deusActusPurus⟩]

private theorem witness_foundation : HypostaticFoundation witnessState := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, ?_, trivial, ?_, Or.inr ⟨trivial, trivial⟩,
    (fun h => nomatch h), ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩, (fun h => nomatch h),
    ⟨Or.inl rfl, rfl, rfl⟩, ⟨Or.inr rfl, rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, rfl,
    ⟨Or.inl rfl, trivial⟩, ⟨Or.inr rfl, trivial⟩, ⟨rfl, rfl⟩⟩
  · intro h; cases h
  · intro h; cases h
  · intro h; exact h

/-- Proof that the canonical witness state `witnessState` satisfies `RespondeoBody` over `Ω₀`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction,
    ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ _ _ => rfl⟩,
    witness_foundation,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_⟩
  -- q15.a1
  · intro _
    refine ⟨?_, ?_, ⟨rfl, trivial⟩, ⟨rfl, rfl⟩, ⟨rfl, trivial⟩, rfl⟩
    · intro h; cases h.1
    · intro h; cases h
  -- q15.a2
  · intro _
    refine ⟨⟨Or.inl rfl, rfl⟩, ⟨Or.inr rfl, rfl⟩, ?_, ?_, ⟨Or.inl rfl, rfl⟩,
      ⟨.univ (.homo paulusViator), (fun h => nomatch h), Or.inl rfl⟩⟩
    · rintro (h | h) <;> cases h
    · rintro (h | h) <;> cases h
  -- q15.a3
  · intro _
    refine ⟨?_, (fun h => nomatch h), (fun h => nomatch h.1), (fun h => nomatch h.1),
      (fun h => nomatch h.1), ⟨rfl, rfl⟩, ?_, ⟨rfl, rfl⟩⟩
    · intro g; refine ⟨rfl, ?_⟩; cases g <;> rfl
    · intro g
      constructor
      · intro h; exact h.2
      · intro hg; exact ⟨rfl, hg⟩
  -- q15.a4
  · intro _
    exact ⟨⟨rfl, (fun h => nomatch h)⟩, ⟨rfl, (fun h => nomatch h)⟩,
      ⟨rfl, (fun h => nomatch h)⟩, (fun h => h.2 rfl), rfl, ⟨rfl, rfl⟩,
      ⟨rfl, (fun h => nomatch h)⟩⟩
  -- q15.a5
  · intro _
    exact ⟨⟨rfl, trivial⟩, ⟨rfl, trivial⟩⟩
  -- q15.a6
  · intro _
    exact ⟨rfl, (fun h => nomatch h)⟩
  -- q15.a7
  · intro _
    exact ⟨⟨rfl, rfl⟩, (fun h => nomatch h.2), (fun h => nomatch h.2), ⟨rfl, rfl⟩⟩
  -- q15.a8
  · refine ⟨(fun h => nomatch h), ?_⟩
    intro g
    constructor
    · intro h; exact h.1
    · intro hg; exact ⟨hg, rfl⟩
  -- q15.a9
  · intro _
    exact ⟨(fun h => nomatch h), ⟨rfl, rfl⟩, (fun h => nomatch h.1), ⟨rfl, rfl⟩⟩
  -- q15.a10
  · intro _
    refine ⟨Or.inl rfl, Or.inr rfl, ?_, rfl, rfl, ?_⟩
    · rintro (h | h) <;> cases h
    · intro u hNRed s1 s2 hs1 hs2
      cases u with
      | christusDeusHomo => exact False.elim (hNRed rfl)
      | univ e =>
          cases e <;> simp [witnessState] at hs1 hs2 <;> rw [hs1, hs2]
      | animaChristiBeata =>
          simp [witnessState] at hs1 hs2; rw [hs1, hs2]
      | corpusChristiPassibile =>
          simp [witnessState] at hs1 hs2; rw [hs1, hs2]
  -- q16.a1
  · intro _ m
    constructor
    · intro h; exact h.2.1
    · intro hm; exact ⟨trivial, hm, Or.inr rfl⟩
  -- q16.a2
  · intro _ m
    constructor
    · intro h; exact h.2.1
    · intro hm; exact ⟨trivial, hm, Or.inl rfl⟩
  -- q16.a3
  · intro _ m
    constructor
    · rintro ⟨_, _, h | h⟩ <;> cases h
    · rintro ⟨_, _, h | h⟩ <;> cases h
  -- q16.a4
  · intro _
    exact ⟨⟨trivial, rfl, Or.inl rfl⟩, ⟨trivial, rfl, Or.inr rfl⟩,
      ⟨trivial, rfl, Or.inl rfl⟩, ⟨trivial, rfl, Or.inr rfl⟩⟩
  -- q16.a5
  · intro _
    refine ⟨Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩, ?_, ?_⟩
    · rintro (⟨_, h⟩ | ⟨h, _⟩) <;> cases h
    · rintro (⟨h, _⟩ | ⟨_, h⟩) <;> cases h
  -- q16.a6
  · intro _
    exact ⟨⟨rfl, rfl⟩, omega0_non_trivial_agents, omega0_non_trivial_agents,
      ⟨rfl, rfl⟩, (fun h => nomatch h.1)⟩
  -- q16.a7
  · intro _
    refine ⟨omega0_non_trivial_agents, ?_⟩
    intro s
    constructor
    · intro h; exact h.1
    · intro hs; exact ⟨hs, rfl⟩
  -- q16.a8
  · intro _
    exact ⟨(fun h => nomatch h), (fun h => nomatch h.1), ⟨rfl, rfl⟩⟩
  -- q16.a9
  · intro _
    exact ⟨⟨trivial, (fun h => h rfl)⟩, (fun h => nomatch h), (fun h => nomatch h.1), ⟨rfl, rfl⟩⟩
  -- q16.a10-12
  · intro _
    refine ⟨omega0_non_trivial_agents, ?_, omega0_non_trivial_agents, ?_,
      omega0_non_trivial_agents, ?_⟩
    · intro m; exact ⟨fun h => h.1, fun hm => ⟨hm, rfl⟩⟩
    · intro m; exact ⟨fun h => h.1, fun hm => ⟨hm, rfl⟩⟩
    · intro m; exact ⟨fun h => h.1, fun hm => ⟨hm, rfl⟩⟩
  -- q17.a1
  · intro _
    exact ⟨trivial, omega0_non_trivial_agents, (fun h => nomatch h.1), ⟨rfl, rfl⟩, rfl, rfl⟩
  -- q17.a2
  · intro _
    exact ⟨⟨rfl, rfl⟩, (fun _ h => h.1), omega0_non_trivial_agents,
      (fun h => nomatch h.1), ⟨rfl, rfl⟩, rfl⟩

end FormalSumma.Models.III_Q15_Q17_DeIncarnationeModel
