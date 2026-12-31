import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q60_Q63_DeSacramentisInGenere

/-!
@provenance st_id="III.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "Gratia", "CausaPrincipalis", "CausaInstrumentalis", "Virtus", "CharacterSacramentalis", "Participatio", "Conveniens", "NecessariumExSuppositione"]
@english_summary "Phase 5B.1 D3_FIRST_ORDER_DEEP canonical Ω₀ witness model instantiating III_Q60_Q63_DeSacramentisInGenereState over a Sigma-fibered Ω₀ carrier grounded in omega0Ontologia, omega0OrdoModalis, christusComprehensorHumanitas, petrusViator, paulusViator, stepGratia, stepActus, and stepMors across all 24 articles of ST III, qq. 60-63."
-/

namespace FormalSumma.Models.III_Q60_Q63_DeSacramentisInGenereModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q60_Q63_DeSacramentisInGenere
open FormalSumma.Adjudicated.III_Q60_Q63_DeSacramentisInGenere

/-! ## Canonical `Ω₀` Universe Anchor & Non-Triviality Witness -/

/-- Canonical universe witness bound directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming the witness inhabits `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` contains distinct rational agents (`petrusViator ≠ paulusViator`,
`christusComprehensorHumanitas ≠ petrusViator`, `|D| > 1`) and distinct ontological grades in `Ω₀`.
-/
theorem witness_domain_gt_one :
    petrusViator ≠ paulusViator ∧
    christusComprehensorHumanitas ≠ petrusViator ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia :=
  ⟨omega0_non_trivial_agents, by decide, omega0_non_trivial_entitates.1⟩

/-! ## Sigma-Fibered Sacramental Carrier over `EntitasUniversi` (`Ω₀`) -/

/-- First-order sacramental carrier embedding `EntitasUniversi` (`Ω₀`), all 7 New Law sacraments, Old Law rites, hylomorphic form, and indelible characters. -/
inductive CarrierSacramentalis where
  | univ (e : EntitasUniversi)
  | passioRedemptrix
  | sacramentumNovae (sp : SpeciesSacramentiNovaeLegis)
  | sacramentumFormaCorrupta (sp : SpeciesSacramentiNovaeLegis)
  | sacramentumVeterisAgniPaschalis
  | signumSacrumNonSanctificans
  | verbaFormaeSacramentalis
  | gratiaSanctificansInAnima
  | characterBaptismalis
  | characterConfirmationis
  | characterOrdinis (o : OrdoSacramentalis)
  deriving DecidableEq, Repr

/-- Projection of `CarrierSacramentalis` onto `EntitasUniversi` preserving `GradusEntis` over `Ω₀`. -/
def toEntitasUniversi : CarrierSacramentalis → EntitasUniversi
  | .univ e                          => e
  | .passioRedemptrix                => .habitusQualitasInhaerens
  | .sacramentumNovae _              => .panisSubstantia
  | .sacramentumFormaCorrupta _      => .panisSubstantia
  | .sacramentumVeterisAgniPaschalis => .panisSubstantia
  | .signumSacrumNonSanctificans     => .corpusNaturaleLapideum
  | .verbaFormaeSacramentalis        => .albedoInhaerens
  | .gratiaSanctificansInAnima       => .habitusQualitasInhaerens
  | .characterBaptismalis            => .habitusQualitasInhaerens
  | .characterConfirmationis         => .habitusQualitasInhaerens
  | .characterOrdinis _              => .habitusQualitasInhaerens

/-- Canonical `OntologiaPrima CarrierSacramentalis` induced directly from `omega0Ontologia`. -/
def carrierOntologia : OntologiaPrima CarrierSacramentalis where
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

/-- Character entity associated with each character-imprinting New Law species. -/
def charOfSpecies : SpeciesSacramentiNovaeLegis → Option CarrierSacramentalis
  | .baptismus   => some .characterBaptismalis
  | .confirmatio => some .characterConfirmationis
  | .ordo        => some (.characterOrdinis .presbyter)
  | _            => none

/-- `resEtSacramentum` component of `TriplexSacramentum` for each carrier element. -/
def resMediaOf : CarrierSacramentalis → CarrierSacramentalis
  | .sacramentumNovae .baptismus   => .characterBaptismalis
  | .sacramentumNovae .confirmatio => .characterConfirmationis
  | .sacramentumNovae .ordo        => .characterOrdinis .presbyter
  | .sacramentumNovae .eucharistia => .univ (.homo christusComprehensorHumanitas)
  | u                              => u

/-- Predicate identifying indelible sacramental characters in `CarrierSacramentalis`. -/
def isCharacterCarrier : CarrierSacramentalis → Prop
  | .characterBaptismalis | .characterConfirmationis | .characterOrdinis _ => True
  | _ => False

/-- Predicate identifying sensible material signs in `CarrierSacramentalis`. -/
def isResSensibilisCarrier : CarrierSacramentalis → Prop
  | .sacramentumNovae _
  | .sacramentumFormaCorrupta _
  | .sacramentumVeterisAgniPaschalis
  | .signumSacrumNonSanctificans
  | .verbaFormaeSacramentalis
  | .univ .panisSubstantia
  | .univ .corpusNaturaleLapideum
  | .univ .speciesEucharisticaSineSubiecto => True
  | _ => False

/-- Canonical witness instantiation of `III_Q60_Q63_DeSacramentisInGenereState CarrierSacramentalis` over `Ω₀`. -/
def witnessState : III_Q60_Q63_DeSacramentisInGenereState CarrierSacramentalis where
  ip                       := defaultIP
  ontologia                := carrierOntologia
  ordoModalis              := omega0OrdoModalis
  modusDenominationisSigni := .analogiaAttributionis
  numObjections            := canonNumObjections
  numSedContra             := canonNumSedContra
  numResolutions           := canonNumResolutions
  disputatioEdge           := canonDisputatioEdge

  deus             := .univ .deusActusPurus
  humanitasChristi := .univ (.homo christusComprehensorHumanitas)
  passioChristi    := .passioRedemptrix

  -- Question 60 (aa. 1–8)
  estSacramentumNovaeLegis := fun u =>
    match u with
    | .sacramentumNovae _ => (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
    | _                   => False
  estSacramentumVeterisLegis := fun u =>
    u = .sacramentumVeterisAgniPaschalis ∧ paulusViator.graceAndHabits.synderesis = true
  speciesSacramenti := fun u =>
    match u with
    | .sacramentumNovae sp => some sp
    | _                    => none
  estSignum := fun u =>
    match u with
    | .sacramentumNovae _ | .sacramentumVeterisAgniPaschalis | .signumSacrumNonSanctificans => True
    | _ => False
  estSignumReiSacrae := fun u =>
    match u with
    | .sacramentumNovae _ | .sacramentumVeterisAgniPaschalis | .signumSacrumNonSanctificans => True
    | _ => False
  sanctificatHominem := fun u =>
    match u with
    | .sacramentumNovae _ | .sacramentumVeterisAgniPaschalis => True
    | _ => False
  significatTripliciter := fun u _ =>
    (match u with
     | .sacramentumNovae _ | .sacramentumVeterisAgniPaschalis => True
     | _ => False) ∧ Ω₀.eucharistia = true
  estResSensibilis := isResSensibilisCarrier
  cognitioHumanaPerSensibilia := fun u =>
    isResSensibilisCarrier u ∧ petrusViator ∈ Ω₀.agents
  sensibilitasQualificata :=
    { simpliciter  := isResSensibilisCarrier
      secundumQuid := fun r u =>
        r = .resSpiritualisSignificata ∧ u = .gratiaSanctificansInAnima }
  triplexStructura := fun u =>
    { sacramentumTantum := .univ .panisSubstantia
      resEtSacramentum  := resMediaOf u
      resTantum         := .gratiaSanctificansInAnima }
  habetMateriamDeterminatam := fun s m =>
    (match s with | .sacramentumNovae _ => True | _ => False) ∧ m = .univ .panisSubstantia
  instituiturADeoMateria := fun s =>
    (match s with | .sacramentumNovae _ => True | _ => False) ∧
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  sufficitArbitriumHumanum := fun _ => omega0Ontologia.esseIdemCumEssentia .panisSubstantia
  habetFormamVerborum := fun s f =>
    (match s with | .sacramentumNovae _ => True | _ => False) ∧ f = .verbaFormaeSacramentalis
  determinatUtFormaMateriam := fun f m =>
    f = .verbaFormaeSacramentalis ∧ m = .univ .panisSubstantia
  habetVerbaDeterminata := fun s =>
    match s with | .sacramentumNovae _ => Ω₀.dimensioSust = true | _ => False
  instituiturADeoForma := fun s =>
    (match s with | .sacramentumNovae _ => True | _ => False) ∧
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  variatioFormaeVerborum := fun s e =>
    match s, e with
    | .sacramentumNovae sp, .corrumpitSensumDebitum => .sacramentumFormaCorrupta sp
    | _, _                                          => s
  estSacramentumValidum := fun s =>
    match s with
    | .sacramentumNovae _ => petrusViator.characters.baptism = true
    | _                   => False
  estMutatioIllicitaSineEcclesia := fun _ e =>
    e = .servatSensumDebitum ∧ petrusViator.ecclesialBonds.jurisdiction = true

  -- Question 61 (aa. 1–4)
  adSalutemNecessarium         := fun st => st ≠ .antePeccatum
  remediumContraPeccatum       := fun st => st ≠ .antePeccatum
  confertGratiamExOpereOperato := fun st => st = .postAdventumChristi
  protestaturFidemInChristum   := fun st => st ≠ .antePeccatum
  integritasSineDefectuPeccati := fun st => st = .antePeccatum
  necessitasAnteChristumQual   :=
    { simpliciter  := fun st => st = .antePeccatum
      secundumQuid := fun r st =>
        r = .protestatioFideiInChristumVenturum ∧ st = .postPeccatumAnteChristum }
  numerusRituumDispensationis := fun st =>
    match st with
    | .antePeccatum             => 0
    | .postPeccatumAnteChristum => 12
    | .postAdventumChristi      => 7
  gradusPerfectionisSigni := fun st =>
    match st with
    | .antePeccatum             => 0
    | .postPeccatumAnteChristum => 1
    | .postAdventumChristi      => 3

  -- Question 62 (aa. 1–6)
  causatGratiamModo := fun u m =>
    match m with
    | .causaPrincipalis    => u = .univ .deusActusPurus
    | .causaInstrumentalis =>
        match u with
        | .sacramentumNovae _ => (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
        | _                   => False
  causalitasGratiaeQual :=
    { simpliciter  := fun u => u = .univ .deusActusPurus
      secundumQuid := fun r u =>
        r = .causaInstrumentalisGratiae ∧
        match u with | .sacramentumNovae _ => True | _ => False }
  additAuxiliumSpecialeAdFinem := fun s sp =>
    s = .sacramentumNovae sp ∧ (stepGratia paulusViator).graceAndHabits.charity = true
  continetGratiamModo := fun s m =>
    (match s with | .sacramentumNovae _ => True | _ => False) ∧
    (m = .tanquamInSigno ∨ m = .tanquamInCausaInstrumentali)
  habetVirtutemInstrumentalem := fun s =>
    match s with
    | .sacramentumNovae _ => Ω₀.eucharistia = true
    | _                   => False
  estVirtusFluensIncompleta := fun s =>
    (match s with | .sacramentumNovae _ => True | _ => False) ∧
    omega0Ontologia.habetPotentiamPass .panisSubstantia
  estCausaSineQuaNonTantum := fun _ =>
    omega0Ontologia.inhaerentiaActualis .speciesEucharisticaSineSubiecto
  genusInstrumentiOf := fun u =>
    if u = .univ (.homo christusComprehensorHumanitas) then
      some .coniunctumHumanitasChristi
    else
      match u with
      | .sacramentumNovae _ => some .separatumSacramentum
      | _                   => none
  derivaturVirtusA := fun x y =>
    (x = .univ (.homo christusComprehensorHumanitas) ∧ y = .passioRedemptrix) ∨
    ((match x with | .sacramentumNovae _ => True | _ => False) ∧
      y = .univ (.homo christusComprehensorHumanitas))
  modusCausalitatisRitus := fun u =>
    match u with
    | .sacramentumNovae _ => .perSe
    | _                   => .perAccidens
  iustificatioExFidePassioniChristi := fun u =>
    u = .sacramentumVeterisAgniPaschalis ∧ paulusViator.graceAndHabits.synderesis = true

  -- Question 63 (aa. 1–6)
  imprimitCharacterem := fun s =>
    match s with
    | .sacramentumNovae .baptismus
    | .sacramentumNovae .confirmatio
    | .sacramentumNovae .ordo => petrusViator.characters.baptism = true
    | _ => False
  deputatAdCultumDivinum := fun s =>
    match s with
    | .sacramentumNovae .baptismus
    | .sacramentumNovae .confirmatio
    | .sacramentumNovae .ordo => petrusViator.characters.orders = some .presbyter
    | _ => False
  characterSacramenti := fun s =>
    match s with
    | .sacramentumNovae sp => charOfSpecies sp
    | _                    => none
  estCharacter := isCharacterCarrier
  characterQualificatus :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r c => r = .deputatioAdCultumDivinum ∧ isCharacterCarrier c }
  genusCharacterisOf := fun _ => .potentiaSpiritualisInstrumentalis
  configuratSacerdotioChristi := fun c h =>
    isCharacterCarrier c ∧ h = .univ (.homo christusComprehensorHumanitas)
  sacerdotiumQualificatum :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r c => r = .participatioSacerdotiiChristi ∧ isCharacterCarrier c }
  estGratiaSanctificans := fun g =>
    g = .gratiaSanctificansInAnima ∧ petrusViator.graceAndHabits.sanctifyingGrace = true
  subiectumInAnima := fun u =>
    if u = .gratiaSanctificansInAnima then .essentiaAnimae
    else .potentiaIntellectiva
  distinctioGratiaeEtCharacteris :=
    { idemRe          := fun x y => x = y
      differensRatione := fun x y => x ≠ y }
  estSacerdotiumAeternum := fun h =>
    h = .univ (.homo christusComprehensorHumanitas) ∧
    christusComprehensorHumanitas.statusViae = .comprehensorBeatus
  estCharacterIndelebilis := fun c =>
    isCharacterCarrier c ∧
    ∀ g m, (stepActus petrusViator g m).characters = petrusViator.characters
  deleturPerPeccatum := fun _ =>
    (stepActus petrusViator false true).characters.baptism = false
  deleturPerMortem := fun _ =>
    (stepMors petrusViator .damnatus).characters.baptism = false
  permanetInStatu := fun c st =>
    isCharacterCarrier c ∧
    (stepMors petrusViator st).characters = petrusViator.characters
  gradusOrdinisCharacteris := fun c =>
    match c with
    | .characterOrdinis o => some o
    | _                   => none

private theorem witness_foundation : SacramentalDomainFoundation witnessState := by
  refine ⟨rfl, rfl, (fun h => nomatch h), ⟨rfl, rfl⟩, ?_,
    ⟨.sacramentumVeterisAgniPaschalis, ⟨rfl, rfl⟩, (fun h => nomatch h)⟩,
    ⟨.gratiaSanctificansInAnima, ⟨rfl, rfl⟩, (fun h => nomatch h)⟩⟩
  intro sp
  exact ⟨.sacramentumNovae sp, rfl, rfl⟩

private theorem estNovae_eq (s : CarrierSacramentalis)
    (hs : witnessState.estSacramentumNovaeLegis s) :
    ∃ sp, s = .sacramentumNovae sp := by
  cases s with
  | sacramentumNovae sp => exact ⟨sp, rfl⟩
  | _ => cases hs

private theorem estChar_cases (c : CarrierSacramentalis)
    (hc : witnessState.estCharacter c) :
    c = .characterBaptismalis ∨ c = .characterConfirmationis ∨
      ∃ o, c = .characterOrdinis o := by
  cases c with
  | characterBaptismalis => exact Or.inl rfl
  | characterConfirmationis => exact Or.inr (Or.inl rfl)
  | characterOrdinis o => exact Or.inr (Or.inr ⟨o, rfl⟩)
  | _ => cases hc

/-- Main soundness theorem: `witnessState` (grounded in `Ω₀`) satisfies `RespondeoBody` across all 24 articles of `ST III, qq. 60–63`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ _ _ => rfl⟩,
    defaultIP_all_hold,
    witness_foundation,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- q60.a1
  · intro _
    refine ⟨rfl, ?_⟩
    intro s hs
    rcases hs with hN | hV
    · rcases estNovae_eq s hN with ⟨_, rfl⟩; exact ⟨trivial, trivial⟩
    · rcases hV with ⟨rfl, _⟩; exact ⟨trivial, trivial⟩
  -- q60.a2
  · intro _
    refine ⟨?_, ⟨.signumSacrumNonSanctificans, trivial, (fun h => nomatch h),
      (fun h => nomatch h), (fun h => nomatch h.1)⟩⟩
    intro x
    cases x with
    | sacramentumNovae _ =>
        exact ⟨fun _ => ⟨trivial, trivial⟩, fun _ => Or.inl rfl⟩
    | sacramentumVeterisAgniPaschalis =>
        exact ⟨fun _ => ⟨trivial, trivial⟩, fun _ => Or.inr ⟨rfl, rfl⟩⟩
    | signumSacrumNonSanctificans =>
        exact ⟨(fun h => by rcases h with h | ⟨h, _⟩ <;> cases h),
               (fun h => False.elim h.2)⟩
    | _ =>
        exact ⟨(fun h => by rcases h with h | ⟨h, _⟩ <;> cases h),
               (fun h => False.elim h.1)⟩
  -- q60.a3
  · intro _ s hs
    rcases hs with hN | hV
    · rcases estNovae_eq s hN with ⟨_, rfl⟩
      exact ⟨⟨trivial, rfl⟩, ⟨trivial, rfl⟩, ⟨trivial, rfl⟩⟩
    · rcases hV with ⟨rfl, _⟩
      exact ⟨⟨trivial, rfl⟩, ⟨trivial, rfl⟩, ⟨trivial, rfl⟩⟩
  -- q60.a4
  · intro _
    refine ⟨?_, ?_⟩
    · intro s hs
      rcases estNovae_eq s hs with ⟨_, rfl⟩
      exact ⟨trivial, ⟨trivial, List.Mem.head _⟩, trivial, trivial, ⟨rfl, rfl⟩, (fun h => nomatch h)⟩
    · intro g hg
      rcases hg with ⟨rfl, _⟩
      exact ⟨(fun h => nomatch h), ⟨rfl, rfl⟩⟩
  -- q60.a5
  · intro _ s hs
    rcases estNovae_eq s hs with ⟨_, rfl⟩
    exact ⟨⟨trivial, rfl⟩, ⟨trivial, rfl⟩, (fun h => nomatch h)⟩
  -- q60.a6
  · intro _ s hs
    rcases estNovae_eq s hs with ⟨_, rfl⟩
    exact ⟨.univ .panisSubstantia, .verbaFormaeSacramentalis,
      ⟨trivial, rfl⟩, ⟨trivial, rfl⟩, ⟨rfl, rfl⟩⟩
  -- q60.a7
  · intro _ s hs
    rcases estNovae_eq s hs with ⟨_, rfl⟩
    exact ⟨rfl, ⟨trivial, rfl⟩, rfl⟩
  -- q60.a8
  · intro _ s hs
    rcases estNovae_eq s hs with ⟨_, rfl⟩
    exact ⟨(fun h => nomatch h), rfl, ⟨rfl, rfl⟩⟩
  -- q61.a1
  · intro _
    exact ⟨(fun h => nomatch h), (fun h => nomatch h), (fun h => nomatch h), id⟩
  -- q61.a2
  · intro _
    exact ⟨fun _ => Iff.rfl, (fun h => h rfl), (fun h => h rfl)⟩
  -- q61.a3
  · intro _
    exact ⟨(fun h => nomatch h), (fun h => nomatch h), (fun h => nomatch h),
      (fun h => nomatch h), (fun h => nomatch h), ⟨rfl, rfl⟩,
      (fun h => nomatch h), (fun h => nomatch h), id⟩
  -- q61.a4
  · intro _
    exact ⟨(fun h => nomatch h), rfl, (fun h => nomatch h), by decide, by decide⟩
  -- q62.a1
  · intro _
    refine ⟨fun _ => Iff.rfl, ?_⟩
    intro s hs
    rcases estNovae_eq s hs with ⟨_, rfl⟩
    exact ⟨rfl, (fun h => nomatch h), (fun h => nomatch h), ⟨rfl, trivial⟩⟩
  -- q62.a2
  · intro _ s sp hs hSp
    rcases estNovae_eq s hs with ⟨sp0, rfl⟩
    have hEq : sp0 = sp := Option.some.inj hSp
    subst hEq
    exact ⟨rfl, rfl⟩
  -- q62.a3
  · intro _ s hs
    rcases estNovae_eq s hs with ⟨_, rfl⟩
    exact ⟨⟨trivial, Or.inl rfl⟩, ⟨trivial, Or.inr rfl⟩,
      (fun h => by rcases h.2 with h1 | h1 <;> cases h1)⟩
  -- q62.a4
  · intro _ s hs
    rcases estNovae_eq s hs with ⟨_, rfl⟩
    exact ⟨rfl, ⟨trivial, (fun h => nomatch h)⟩, (fun h => nomatch h), rfl⟩
  -- q62.a5
  · intro _
    refine ⟨rfl, Or.inl ⟨rfl, rfl⟩, ?_⟩
    intro s hs
    rcases estNovae_eq s hs with ⟨_, rfl⟩
    exact ⟨rfl, Or.inr ⟨trivial, rfl⟩, rfl⟩
  -- q62.a6
  · intro _ v hv
    rcases hv with ⟨rfl, _⟩
    exact ⟨(fun h => nomatch h), (fun h => nomatch h), (fun h => nomatch h), rfl, ⟨rfl, rfl⟩⟩
  -- q63.a1
  · intro _
    refine ⟨?_, ⟨.sacramentumNovae .baptismus, rfl⟩⟩
    intro s hs
    cases s with
    | sacramentumNovae sp =>
        cases sp with
        | baptismus =>
            exact ⟨rfl, rfl, ⟨.characterBaptismalis, rfl, trivial, rfl,
              omega0_non_trivial_agents, ⟨rfl, trivial⟩⟩⟩
        | confirmatio =>
            exact ⟨rfl, rfl, ⟨.characterConfirmationis, rfl, trivial, rfl,
              omega0_non_trivial_agents, ⟨rfl, trivial⟩⟩⟩
        | ordo =>
            exact ⟨rfl, rfl, ⟨.characterOrdinis .presbyter, rfl, trivial, rfl,
              omega0_non_trivial_agents, ⟨rfl, trivial⟩⟩⟩
        | eucharistia | paenitentia | extremaUnctio | matrimonium =>
            cases hs
    | _ => cases hs
  -- q63.a2
  · intro _ _ _
    rfl
  -- q63.a3
  · intro _ c hc
    exact ⟨⟨hc, rfl⟩, omega0_non_trivial_agents, ⟨rfl, hc⟩⟩
  -- q63.a4
  · intro _
    refine ⟨?_, ?_, ?_⟩
    · intro c hc
      rcases estChar_cases c hc with rfl | rfl | ⟨_, rfl⟩ <;> rfl
    · intro g hg
      rcases hg with ⟨rfl, _⟩; rfl
    · intro c g hc hg
      rcases hg with ⟨rfl, _⟩
      rcases estChar_cases c hc with rfl | rfl | ⟨_, rfl⟩
      · exact ⟨(fun h => nomatch h), (fun h => nomatch h)⟩
      · exact ⟨(fun h => nomatch h), (fun h => nomatch h)⟩
      · exact ⟨(fun h => nomatch h), (fun h => nomatch h)⟩
  -- q63.a5
  · intro _ c hc
    exact ⟨⟨hc, fun g m => stepActus_preserves_characters petrusViator g m⟩,
      (fun h => nomatch h), (fun h => nomatch h),
      ⟨hc, rfl⟩, ⟨hc, rfl⟩, ⟨hc, rfl⟩⟩
  -- q63.a6
  · intro _
    refine ⟨?_, ⟨.characterOrdinis .diaconus, .characterOrdinis .presbyter,
      .characterOrdinis .episcopus, trivial, rfl, trivial, rfl, trivial, rfl⟩⟩
    intro s sp hs hSp
    rcases estNovae_eq s hs with ⟨sp0, rfl⟩
    have hEq : sp0 = sp := Option.some.inj hSp
    subst hEq
    cases sp0 with
    | baptismus => exact ⟨fun _ => Or.inl rfl, fun _ => rfl⟩
    | confirmatio => exact ⟨fun _ => Or.inr (Or.inl rfl), fun _ => rfl⟩
    | ordo => exact ⟨fun _ => Or.inr (Or.inr rfl), fun _ => rfl⟩
    | eucharistia =>
        exact ⟨(fun h => False.elim h), (fun h => by rcases h with h | h | h <;> cases h)⟩
    | paenitentia =>
        exact ⟨(fun h => False.elim h), (fun h => by rcases h with h | h | h <;> cases h)⟩
    | extremaUnctio =>
        exact ⟨(fun h => False.elim h), (fun h => by rcases h with h | h | h <;> cases h)⟩
    | matrimonium =>
        exact ⟨(fun h => False.elim h), (fun h => by rcases h with h | h | h <;> cases h)⟩

end FormalSumma.Models.III_Q60_Q63_DeSacramentisInGenereModel
