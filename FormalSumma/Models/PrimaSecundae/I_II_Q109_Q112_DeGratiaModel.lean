import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.CorridorProjection
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q109_Q112_DeGratia

/-!
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura", "Habitus", "Participatio", "Virtus", "Essentia", "GratiaOperans", "GratiaCooperans", "Conveniens", "PeccatumMortale", "Simpliciter", "BonumCommune", "Ratio", "Esse", "StatusViae"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP canonical Ω₀ model witness for I_II_Q109_Q112_DeGratia (ST I-II, qq. 109-112, 24 articles), instantiating I_II_Q109_Q112_DeGratiaState over a Sigma-fibered Ω₀ carrier grounded in omega0Ontologia, omega0OrdoModalis, CorridorProjection (omega0ActusDefensioLicita, omega0HabitusCaritas, omega0HabitusIustitiaAcquisitaSineCaritate), petrusViator, paulusViator, christusComprehensorHumanitas, stepActus, and stepGratia."
-/

namespace FormalSumma.Models.I_II_Q109_Q112_DeGratiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Models.CorridorProjection
open FormalSumma.ImplicitPremises.I_II_Q109_Q112_DeGratia
open FormalSumma.Adjudicated.I_II_Q109_Q112_DeGratia

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity anchoring `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Confirms `Ω₀` domain distinctness (`petrusViator ≠ paulusViator`, `|agents| > 1`),
`stepGratia` infusion transition on `paulusViator`, and `stepActus` acquired-habit persistence.
-/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length ∧
    paulusViator.graceAndHabits.sanctifyingGrace = false ∧
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true ∧
    (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true := by
  decide

/-! ## Sigma-Fibered Ω₀ Carrier for Persons, Soul Subject, Grace, Virtues, and Charisms -/

/-- Domain-specific fibers grounded over `Ω₀` agents and habits. -/
inductive FibraQ109Q112 where
  | adamNaturaIntegra
  | paulusIustificatusPerStepGratia
  | animaPetri
  | essentiaAnimaePetri
  | potentiaVoluntatisPetri
  | gratiaSanctificansPetriMaior
  | gratiaSanctificansPauliMinor
  | actusEsseSupernaturaleGratiae
  | virtusCaritatisInfusa
  | virtusIustitiaeAcquisitaCivica
  | charisma (d : DonumGratisDatum)
  | actusMeritoriusCooperans
  deriving DecidableEq, Repr

/-- First-order carrier embedding `EntitasUniversi`, `CorridorProjection` objects/ends, and `FibraQ109Q112`. -/
inductive CarrierDeGratia where
  | univ (e : EntitasUniversi)
  | obiectumCorridor (o : ObiectumCasuisticum)
  | finisCorridor (f : FinisCasuisticus)
  | fibra (x : FibraQ109Q112)
  deriving DecidableEq, Repr

/-- Projection onto `EntitasUniversi` preserving exact ontological grades (`actusPurusDeus`,
    `substantiaCompositaRationalis`, `accidensInhaerens`). -/
def toEntitas : CarrierDeGratia → EntitasUniversi
  | .univ e => e
  | .fibra .adamNaturaIntegra => .homo petrusViator
  | .fibra .paulusIustificatusPerStepGratia => .homo (stepGratia paulusViator)
  | .fibra .animaPetri => .homo petrusViator
  | .fibra .essentiaAnimaePetri => .homo petrusViator
  | _ => .habitusQualitasInhaerens

/-- Canonical `OntologiaPrima CarrierDeGratia` induced directly from `omega0Ontologia`. -/
def carrierOntologia : OntologiaPrima CarrierDeGratia where
  gradus              := fun x => omega0Ontologia.gradus (toEntitas x)
  esseIdemCumEssentia := fun x => omega0Ontologia.esseIdemCumEssentia (toEntitas x)
  habetPotentiamPass  := fun x => omega0Ontologia.habetPotentiamPass (toEntitas x)
  materiaPrima        := fun x => omega0Ontologia.materiaPrima (toEntitas x)
  formaSubstantialis  := fun x => omega0Ontologia.formaSubstantialis (toEntitas x)
  aptitudoAdSubiectum := fun x => omega0Ontologia.aptitudoAdSubiectum (toEntitas x)
  inhaerentiaActualis := fun x => omega0Ontologia.inhaerentiaActualis (toEntitas x)
  actusPurus_simplicitas := fun x hx => omega0Ontologia.actusPurus_simplicitas (toEntitas x) hx
  accidens_aptitudo      := fun x hx => omega0Ontologia.accidens_aptitudo (toEntitas x) hx
  inhaerens_actualis     := fun x hx => omega0Ontologia.inhaerens_actualis (toEntitas x) hx
  species_sine_subiecto  := fun x hx => omega0Ontologia.species_sine_subiecto (toEntitas x) hx

/-- `ActusCorridorSpec` projection over `CarrierDeGratia` grounded in `omega0ActusDefensioLicita`. -/
def carrierActusCorridor :
    CarrierDeGratia → ActusCorridorSpec CarrierDeGratia CarrierDeGratia CarrierDeGratia
  | .fibra .actusMeritoriusCooperans =>
      { agens                := .univ (.homo omega0ActusDefensioLicita.agens)
        genus                := omega0ActusDefensioLicita.genus
        obiectumExterius     := .obiectumCorridor omega0ActusDefensioLicita.obiectumExterius
        finisOperantis       := .finisCorridor omega0ActusDefensioLicita.finisOperantis
        qualObiecti          := omega0ActusDefensioLicita.qualObiecti
        qualCircumstantiae   := omega0ActusDefensioLicita.qualCircumstantiae
        qualFinis            := omega0ActusDefensioLicita.qualFinis
        modusEffectus        := omega0ActusDefensioLicita.modusEffectus
        conscientia          := omega0ActusDefensioLicita.conscientia
        sequiturConscientiam := omega0ActusDefensioLicita.sequiturConscientiam
        proportioDebita      := omega0ActusDefensioLicita.proportioDebita }
  | _ =>
      { agens                := .univ (.homo paulusViator)
        genus                := .actusHominis
        obiectumExterius     := .univ .panisSubstantia
        finisOperantis       := .univ .panisSubstantia
        qualObiecti          := .indifferensInSpecie
        qualCircumstantiae   := .indifferensInSpecie
        qualFinis            := .indifferensInSpecie
        modusEffectus        := .praeterIntentionem
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }

/-- `HabitusCorridorSpec` projection over `CarrierDeGratia` grounded in `omega0HabitusCaritas`
    and `omega0HabitusIustitiaAcquisitaSineCaritate`. -/
def carrierHabitusCorridor :
    CarrierDeGratia → HabitusCorridorSpec CarrierDeGratia SubiectumInAnima Ratio
  | .fibra .virtusCaritatisInfusa =>
      { subiectum       := .univ (.homo omega0HabitusCaritas.subiectum)
        facultas        := .potentiaAnimae
        ratioFormalis   := omega0HabitusCaritas.ratioFormalis
        origo           := omega0HabitusCaritas.origo
        medium          := omega0HabitusCaritas.medium
        habetCaritatem  := omega0HabitusCaritas.habetCaritatem
        habetPrudentiam := omega0HabitusCaritas.habetPrudentiam }
  | .fibra .virtusIustitiaeAcquisitaCivica =>
      { subiectum       := .univ (.homo omega0HabitusIustitiaAcquisitaSineCaritate.subiectum)
        facultas        := .potentiaAnimae
        ratioFormalis   := omega0HabitusIustitiaAcquisitaSineCaritate.ratioFormalis
        origo           := omega0HabitusIustitiaAcquisitaSineCaritate.origo
        medium          := omega0HabitusIustitiaAcquisitaSineCaritate.medium
        habetCaritatem  := omega0HabitusIustitiaAcquisitaSineCaritate.habetCaritatem
        habetPrudentiam := omega0HabitusIustitiaAcquisitaSineCaritate.habetPrudentiam }
  | _ =>
      { subiectum       := .fibra .essentiaAnimaePetri
        facultas        := .essentiaAnimae
        ratioFormalis   := ⟨"participatioDivinaeNaturae"⟩
        origo           := .infususADeo
        medium          := .mediumRationis
        habetCaritatem  := true
        habetPrudentiam := true }

def estPersonaCarrier : CarrierDeGratia → Prop
  | .univ (.homo a) =>
      a = petrusViator ∨ a = paulusViator ∨ a = christusComprehensorHumanitas
  | .fibra .adamNaturaIntegra
  | .fibra .paulusIustificatusPerStepGratia => True
  | _ => False

def statusViaeCarrier : CarrierDeGratia → StatusViae
  | .univ (.homo a) => a.statusViae
  | .fibra .adamNaturaIntegra => .inVia
  | .fibra .paulusIustificatusPerStepGratia => (stepGratia paulusViator).statusViae
  | _ => .inVia

def statusNaturaeCarrier : CarrierDeGratia → StatusNaturae
  | .fibra .adamNaturaIntegra => .naturaIntegra
  | .univ (.homo a) =>
      if a.graceAndHabits.sanctifyingGrace then .naturaReparata else .naturaCorrupta
  | .fibra .paulusIustificatusPerStepGratia =>
      if (stepGratia paulusViator).graceAndHabits.sanctifyingGrace then .naturaReparata
      else .naturaCorrupta
  | _ => .naturaCorrupta

def habetGratiamCarrier : CarrierDeGratia → Prop
  | .univ (.homo a) => a.graceAndHabits.sanctifyingGrace = true
  | .fibra .paulusIustificatusPerStepGratia =>
      (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  | _ => False

def estGratiaSanctificansCarrier : CarrierDeGratia → Prop
  | .fibra .gratiaSanctificansPetriMaior
  | .fibra .gratiaSanctificansPauliMinor => True
  | _ => False

def estDonumGratiaeCarrier : CarrierDeGratia → Prop
  | .fibra .gratiaSanctificansPetriMaior
  | .fibra .gratiaSanctificansPauliMinor
  | .fibra (.charisma _) => True
  | _ => False

def speciesGratiaeCarrier : CarrierDeGratia → SpeciesGratiae
  | .fibra (.charisma _) => .gratiaGratisData
  | _                    => .gratiaGratumFaciens

def finisGratiaeCarrier : CarrierDeGratia → FinisGratiae
  | .fibra (.charisma _) => .cooperatioAdBonumCommuneEcclesiae
  | _                    => .unioImmediataCumDeo

def mensuraGratiaeCarrier : CarrierDeGratia → Nat
  | .fibra .gratiaSanctificansPetriMaior => 100
  | .fibra .gratiaSanctificansPauliMinor => 60
  | _                                    => 0

/--
@non_trivial_witness
Concrete `I_II_Q109_Q112_DeGratiaState CarrierDeGratia` grounded in `Ω₀`, `omega0Ontologia`,
`omega0OrdoModalis`, `petrusViator`, `paulusViator`, `christusComprehensorHumanitas`,
`stepActus`, and `stepGratia`.
-/
def witnessState : I_II_Q109_Q112_DeGratiaState CarrierDeGratia where
  ip             := defaultIP
  regestum       := RegestumLogicum.S3_ACTION_LAW_VIRTUE
  ontologia      := carrierOntologia
  modalitas      := omega0OrdoModalis
  deusCausaPrima := .univ .deusActusPurus
  distinctioRationis :=
    { idemRe           := fun _ _ => witnessUniverse.eucharistia = true
      differensRatione := fun a b => a ≠ b }
  distinctioEntis :=
    { idemRe           := fun x y => x = y
      differensRatione := fun x y => x ≠ y }
  ratioOperans     := ⟨"gratiaOperans"⟩
  ratioCooperans   := ⟨"gratiaCooperans"⟩
  ratioPraeveniens := ⟨"gratiaPraeveniens"⟩
  ratioSubsequens  := ⟨"gratiaSubsequens"⟩

  numObjections  := canonNumObjections
  numSedContra   := canonNumSedContra
  numResolutions := canonNumResolutions
  disputatioEdge := canonDisputatioEdge

  actusCorridor   := carrierActusCorridor
  habitusCorridor := carrierHabitusCorridor

  estPersonaRationalis   := estPersonaCarrier
  statusViaeDe           := statusViaeCarrier
  statusNaturaeDe        := statusNaturaeCarrier
  habetGratiamHabitualem := habetGratiamCarrier
  habetRectamIntentionem := habetGratiamCarrier
  estVirtusAcquisita     := fun u => u = .fibra .virtusIustitiaeAcquisitaCivica

  -- Q109
  habetLumenNaturaleIntellectus := fun _ => paulusViator.graceAndHabits.synderesis = true
  potestCognoscereVerum := fun h g cumLum subMot =>
    match g, cumLum, subMot with
    | .verumNaturale,      false, true => True
    | .verumNaturale,      true,  true => True
    | .verumSupernaturale, true,  true => habetGratiamCarrier h
    | _, _, _ => False
  requiritMotumDivinumAdCognoscendum := fun _ _ =>
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  exemplumMotusCaelestis := fun c _ => c.motusOrbiumCaelestium
  potestOperariBonumSineHabitu :=
    { simpliciter  := fun h => statusNaturaeCarrier h = .naturaIntegra
      secundumQuid := fun r h =>
        (statusNaturaeCarrier h = .naturaIntegra ∧ r ≠ .bonumSupernaturale) ∨
        (statusNaturaeCarrier h = .naturaCorrupta ∧ r = .bonumParticulareProportionatum) }
  potestOperariSineMotuDivino := fun _ _ => False
  indigetGratiaAdOperandum := fun h m =>
    match m with
    | .gratiaElevansAdSupernaturale => True
    | .gratiaSanansNaturam          => statusNaturaeCarrier h = .naturaCorrupta
  potestDiligereDeumSuperOmnia := fun h r cumG =>
    match r, cumG with
    | .dilectioNaturalisAuctoris,  false => statusNaturaeCarrier h = .naturaIntegra
    | .dilectioNaturalisAuctoris,  true  => habetGratiamCarrier h
    | .dilectioBeatificaCaritatis, true  => habetGratiamCarrier h
    | _, _ => False
  potestObservarePraeceptaLegis := fun h r cumG =>
    match r, cumG with
    | .quoadSubstantiamOperis, false => statusNaturaeCarrier h = .naturaIntegra
    | .quoadSubstantiamOperis, true  => habetGratiamCarrier h
    | .quoadModumCaritatis,    true  => habetGratiamCarrier h
    | _, _ => False
  indigetGratiaAdModumCaritatis := fun _ => petrusViator.graceAndHabits.charity = true
  proportioAdVitamAeternam := fun h cumG => cumG = true ∧ habetGratiamCarrier h
  potestMereriVitamAeternam := fun h cumG => cumG = true ∧ habetGratiamCarrier h
  praeparatioVoluntatisAdGratiam := fun _ m =>
    m = .sineHabituGratiaePriori ∨ m = .perAuxiliumDivinumGratuitum
  potestReparareDefectumPeccati := fun _ _ cumG => cumG = true
  cessatioAPeccatoSineGratia :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r h =>
        statusNaturaeCarrier h = .naturaCorrupta ∧ r = .cessatioActusSinguli }
  potestVitareInStatu := fun h g cumAux =>
    match statusNaturaeCarrier h, g, cumAux with
    | .naturaIntegra,  _,                        true  => True
    | .naturaCorrupta, .peccatumMortaleSingulum, false => True
    | .naturaReparata, .peccatumMortaleOmne,     true  => True
    | .naturaReparata, .peccatumVenialeSingulum, true  => True
    | .naturaReparata, .peccatumVenialeOmne,     true  =>
        statusViaeCarrier h = .comprehensorBeatus
    | _, _, _ => False
  potestVitareOmneDiuSineGratia := fun _ => False
  operatioPostGratiamHabitualem := fun _ m => m = .cumUlterioriAuxilioMovente
  possidetPerseverantiam := fun h s cumSpec =>
    match s, cumSpec with
    | .habitusPerseverantiae,  false => habetGratiamCarrier h
    | .firmitasPropositiInVia, false => habetGratiamCarrier h
    | .perseverantiaFinalis,   true  => habetGratiamCarrier h
    | _, _ => False

  -- Q110
  estGratiaSanctificans    := estGratiaSanctificansCarrier
  estVirtusInfusa          := fun u => u = .fibra .virtusCaritatisInfusa
  estAnimaRationalis       := fun u => u = .fibra .animaPetri
  estEssentiaAnimaeEntitas := fun u => u = .fibra .essentiaAnimaePetri
  estPotentiaAnimaeEntitas := fun u => u = .fibra .potentiaVoluntatisPetri
  essentiaAnimaeRef := fun _ =>
    { forma := .fibra .essentiaAnimaePetri }
  naturaAnimaeRef := fun _ =>
    { principium := .fibra .essentiaAnimaePetri }
  esseGratiaeRef := fun _ =>
    { actus := .fibra .actusEsseSupernaturaleGratiae }
  significatioGratiae := fun _ _ => witnessUniverse.agents.length > 1
  dilectioDeiEffectiva := fun d h =>
    d = .univ .deusActusPurus ∧ habetGratiamCarrier h
  ponitAliquidSupernaturaleInAnima := fun g h =>
    estGratiaSanctificansCarrier g ∧ habetGratiamCarrier h
  effectusGratiaeTemporalis :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ => r = .donumGratisDatum }
  genusPraedicamentaleGratiae := fun _ => .primaSpeciesQualitatisHabitus
  ordoHabitusSupernaturalis := fun u =>
    match u with
    | .fibra .gratiaSanctificansPetriMaior
    | .fibra .gratiaSanctificansPauliMinor => .habitusEntitativus
    | _ => .habitusOperativus
  participatDivinamNaturam := fun u =>
    estGratiaSanctificansCarrier u ∨ u = .fibra .actusEsseSupernaturaleGratiae
  virtusFluitAGratia := fun g v =>
    estGratiaSanctificansCarrier g ∧ v = .fibra .virtusCaritatisInfusa
  inhaeretInSubiectoAnimae := fun x sub =>
    (estGratiaSanctificansCarrier x ∧ sub = .fibra .essentiaAnimaePetri) ∨
    (x = .fibra .virtusCaritatisInfusa ∧ sub = .fibra .potentiaVoluntatisPetri)
  subiectumPropriumInAnima := fun x =>
    if x = .fibra .virtusCaritatisInfusa then .potentiaAnimae else .essentiaAnimae

  -- Q111
  estDonumGratiae           := estDonumGratiaeCarrier
  speciesGratiaeDe          := speciesGratiaeCarrier
  finisTeleologicusGratiae  := finisGratiaeCarrier
  operatioGratiaeSubAspectu := fun g _ _ => estGratiaSanctificansCarrier g
  motioMentisSubGratia := fun _ m =>
    match m with
    | .gratiaOperans   => .mensMoveturNonMovet
    | .gratiaCooperans => .mensMoveturEtMovet
  actusCooperansMentis := fun _ => .fibra .actusMeritoriusCooperans
  praevenitEffectum    := fun _ e₁ e₂ => ordoEffectus e₁ < ordoEffectus e₂
  subsequiturEffectum  := fun _ e₂ e₁ => ordoEffectus e₁ < ordoEffectus e₂
  charismaPaulinum := fun u =>
    match u with
    | .fibra (.charisma d) => some d
    | _                    => none
  pertinetAdOfficiumCharismatis := fun d o => o = officiumDeCharismate d
  nobiliorGratiaSimpliciter := fun a b =>
    finisGratiaeCarrier a = .unioImmediataCumDeo ∧
    finisGratiaeCarrier b = .cooperatioAdBonumCommuneEcclesiae
  manifestiorGratia :=
    { simpliciter  := fun _ => False
      secundumQuid := fun o d =>
        o = .confirmatioDoctrinae ∧
        finisGratiaeCarrier d = .cooperatioAdBonumCommuneEcclesiae }

  -- Q112
  causatGratiam := fun c g mc cm =>
    estGratiaSanctificansCarrier g ∧ cm = .perSe ∧
    match mc with
    | .causaPrincipalis    => c = .univ .deusActusPurus
    | .causaInstrumentalis => c = .univ (.homo christusComprehensorHumanitas)
  agitUltraSpeciemPropriam := fun c => c = .univ .deusActusPurus
  requiritPraeparationemLiberiArbitrii := fun _ a => a = .donumHabituale
  deusCausatPraeparationem := fun d _ => d = .univ .deusActusPurus
  sePraeparatExLiberoArbitrio := fun _ => paulusViator.graceAndHabits.synderesis = true
  moveturADeoAdGratiam := habetGratiamCarrier
  conferturGratiaHabitualis := habetGratiamCarrier
  mensuraIntensionisGratiae := mensuraGratiaeCarrier
  mensuraExDispositioneDei  := mensuraGratiaeCarrier
  aequalitasGratiaeComparata :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r p =>
        r = .exParteFinisUltimi ∧
        estGratiaSanctificansCarrier p.1 ∧ estGratiaSanctificansCarrier p.2 }
  cognoscitSeHabereGratiam := fun h m =>
    match m with
    | .perCertitudinemDemonstrativam => False
    | .perSignaConiecturalia         => habetGratiamCarrier h
    | .perRevelationem               => h = .fibra .paulusIustificatusPerStepGratia
  habetCertitudinemInfallibilemGratiae := fun h m =>
    m = .perRevelationem ∧ h = .fibra .paulusIustificatusPerStepGratia

/-- Verification that `witnessState` satisfies every clause of `BodyQ109`. -/
theorem witness_satisfies_q109 : BodyQ109 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q109.a1
    intro _
    refine ⟨rfl, fun h _ => ⟨rfl, trivial, id, id, id, id, fun _ => rfl, fun _ _ => Iff.rfl, fun _ hc => hc⟩,
      ⟨.univ (.homo petrusViator), .univ (.homo paulusViator),
       Or.inl rfl, rfl, Or.inr (Or.inl rfl), (by dsimp [witnessState, habetGratiamCarrier]; decide)⟩⟩
  · -- q109.a2
    intro _
    refine ⟨fun h _ hs => ⟨hs, id, ?_, trivial, ?_⟩,
      fun h _ hs => ⟨?_, Or.inr ⟨hs, rfl⟩, ?_, ?_, hs, trivial⟩,
      ⟨.fibra .adamNaturaIntegra, .univ (.homo paulusViator), .fibra .virtusIustitiaeAcquisitaCivica,
       trivial, rfl, Or.inr (Or.inl rfl), rfl, rfl, ⟨rfl, rfl⟩⟩⟩
    · rintro (⟨_, hNe⟩ | ⟨hC, _⟩)
      · exact hNe rfl
      · change statusNaturaeCarrier h = .naturaIntegra at hs
        rw [hs] at hC; cases hC
    · intro hC
      change statusNaturaeCarrier h = .naturaIntegra at hs
      change statusNaturaeCarrier h = .naturaCorrupta at hC
      rw [hs] at hC; cases hC
    · intro hI
      change statusNaturaeCarrier h = .naturaCorrupta at hs
      change statusNaturaeCarrier h = .naturaIntegra at hI
      rw [hs] at hI; cases hI
    · rintro (⟨hI, _⟩ | ⟨_, hR⟩)
      · change statusNaturaeCarrier h = .naturaCorrupta at hs
        rw [hs] at hI; cases hI
      · cases hR
    · rintro (⟨hI, _⟩ | ⟨_, hR⟩)
      · change statusNaturaeCarrier h = .naturaCorrupta at hs
        rw [hs] at hI; cases hI
      · cases hR
  · -- q109.a3
    intro _ h _
    refine ⟨id, fun hg => ⟨hg, hg⟩, id, fun hs hI => ?_⟩
    change statusNaturaeCarrier h = .naturaCorrupta at hs
    change statusNaturaeCarrier h = .naturaIntegra at hI
    rw [hs] at hI; cases hI
  · -- q109.a4
    intro _
    refine ⟨fun h _ => ⟨rfl, id, id, fun hs hI => ?_, fun hg _ => hg⟩,
      ⟨.univ (.homo petrusViator), Or.inl rfl, rfl, rfl⟩⟩
    change statusNaturaeCarrier h = .naturaCorrupta at hs
    change statusNaturaeCarrier h = .naturaIntegra at hI
    rw [hs] at hI; cases hI
  · -- q109.a5
    intro _ h _
    exact ⟨fun ⟨hc, _⟩ => Bool.noConfusion hc,
           fun ⟨hc, _⟩ => Bool.noConfusion hc,
           fun hg => ⟨⟨rfl, hg⟩, ⟨rfl, hg⟩⟩⟩
  · -- q109.a6
    intro _ _ _ _
    refine ⟨Or.inl rfl, ?_, Or.inr rfl⟩
    rintro (hc | hc) <;> cases hc
  · -- q109.a7
    intro _ h _ hs
    exact ⟨fun _ => ⟨fun hc => Bool.noConfusion hc, rfl⟩,
      id, ⟨hs, rfl⟩, fun ⟨_, hr⟩ => by cases hr⟩
  · -- q109.a8
    intro _
    refine ⟨fun h _ hs => ?_, fun h _ _ hs _ => ?_, fun h _ hv hs _ => ?_,
      ⟨.univ (.homo petrusViator), .univ (.homo christusComprehensorHumanitas),
       Or.inl rfl, rfl, rfl, rfl,
       Or.inr (Or.inr rfl), rfl, rfl⟩⟩
    · dsimp [witnessState] at hs ⊢
      rw [hs]
      exact ⟨trivial, trivial, id⟩
    · dsimp [witnessState] at hs ⊢
      rw [hs]
      exact ⟨trivial, id, id⟩
    · dsimp [witnessState] at hv hs ⊢
      rw [hs, hv]
      exact ⟨trivial, trivial, fun hc => StatusViae.noConfusion hc⟩
  · -- q109.a9
    intro _ _ _ _ _
    exact ⟨fun hc => ModusAuxiliiUlterioris.noConfusion hc, rfl⟩
  · -- q109.a10
    intro _ _ _ _ hg
    exact ⟨hg, hg, id, hg⟩

/-- Verification that `witnessState` satisfies every clause of `BodyQ110`. -/
theorem witness_satisfies_q110 : BodyQ110 witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- q110.a1
    intro _
    exact ⟨.univ (.homo petrusViator), .fibra .gratiaSanctificansPetriMaior,
      Or.inl rfl, rfl, trivial, ⟨rfl, rfl⟩, ⟨trivial, rfl⟩,
      fun _ => (by dsimp [witnessState, witnessUniverse, Ω₀]; decide),
      id, rfl, fun hc => AcceptioGratiae.noConfusion hc⟩
  · -- q110.a2
    intro _ g hg
    cases g with
    | fibra f =>
        cases f <;> first | exact False.elim hg | exact ⟨rfl, rfl⟩
    | univ _ | obiectumCorridor _ | finisCorridor _ =>
        exact False.elim hg
  · -- q110.a3
    intro _
    refine ⟨⟨.fibra .gratiaSanctificansPetriMaior, .fibra .virtusCaritatisInfusa, trivial, rfl⟩, ?_⟩
    intro g v hg hv
    subst hv
    cases g with
    | fibra f =>
        cases f <;>
          first
          | exact False.elim hg
          | exact ⟨(by dsimp [witnessState]; decide), (by dsimp [witnessState]; decide),
                   rfl, rfl, rfl, ⟨rfl, rfl⟩, Or.inl trivial, Or.inr rfl, ⟨trivial, rfl⟩⟩
    | univ _ | obiectumCorridor _ | finisCorridor _ =>
        exact False.elim hg
  · -- q110.a4
    intro _
    refine ⟨.fibra .animaPetri, .fibra .essentiaAnimaePetri, .fibra .potentiaVoluntatisPetri,
      .fibra .gratiaSanctificansPetriMaior, .fibra .virtusCaritatisInfusa,
      rfl, rfl, rfl, trivial, rfl, rfl, rfl,
      Or.inl ⟨trivial, rfl⟩, ?_, rfl,
      Or.inr ⟨rfl, rfl⟩, ?_, rfl, rfl⟩
    · rintro (⟨_, hEq⟩ | ⟨hEq, _⟩) <;> cases hEq
    · rintro (⟨hG, _⟩ | ⟨_, hEq⟩)
      · exact hG
      · cases hEq

/-- Verification that `witnessState` satisfies every clause of `BodyQ111`. -/
theorem witness_satisfies_q111 : BodyQ111 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- q111.a1
    intro _
    refine ⟨fun d _ => ?_,
      ⟨.fibra .gratiaSanctificansPetriMaior, .fibra (.charisma .prophetia),
       trivial, rfl, trivial, rfl⟩,
      ⟨.fibra .gratiaSanctificansPetriMaior, .fibra (.charisma .prophetia), rfl, rfl⟩⟩
    cases d with
    | fibra f =>
        cases f <;>
          first
          | exact ⟨⟨fun _ => rfl, fun _ => rfl⟩,
                   ⟨fun h => SpeciesGratiae.noConfusion h, fun h => FinisGratiae.noConfusion h⟩⟩
          | exact ⟨⟨fun h => SpeciesGratiae.noConfusion h, fun h => FinisGratiae.noConfusion h⟩,
                   ⟨fun _ => rfl, fun _ => rfl⟩⟩
    | univ _ | obiectumCorridor _ | finisCorridor _ =>
        exact ⟨⟨fun _ => rfl, fun _ => rfl⟩,
               ⟨fun h => SpeciesGratiae.noConfusion h, fun h => FinisGratiae.noConfusion h⟩⟩
  · -- q111.a2
    intro _
    exact ⟨rfl, (by dsimp [witnessState]; decide), fun _ hg _ _ => hg,
      fun _ _ _ => ⟨rfl, rfl, ⟨rfl, (by dsimp [witnessState]; decide), (by dsimp [witnessState]; decide), rfl, rfl, Or.inl rfl⟩⟩⟩
  · -- q111.a3
    intro _
    exact ⟨rfl, (by dsimp [witnessState]; decide), fun _ _ _ _ => ⟨Iff.rfl, Iff.rfl⟩⟩
  · -- q111.a4
    intro _ ch
    exact ⟨rfl, .fibra (.charisma ch), trivial, rfl, rfl⟩
  · -- q111.a5
    intro _ gf gd _ hFGf _ hFGd
    refine ⟨⟨hFGf, hFGd⟩, fun ⟨h1, _⟩ => ?_, id, ⟨rfl, hFGd⟩⟩
    change finisGratiaeCarrier gd = .cooperatioAdBonumCommuneEcclesiae at hFGd
    rw [hFGd] at h1
    cases h1

/-- Verification that `witnessState` satisfies every clause of `BodyQ112`. -/
theorem witness_satisfies_q112 : BodyQ112 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- q112.a1
    intro _
    refine ⟨fun _ hg => ⟨hg, rfl, rfl⟩,
      fun _ _ _ _ ⟨_, hM, hC⟩ => ⟨hC, hM⟩,
      fun _ hNe => ⟨hNe, fun _ _ ⟨_, _, hC⟩ => hNe hC⟩,
      ⟨.univ (.homo christusComprehensorHumanitas), .fibra .gratiaSanctificansPetriMaior,
       (by dsimp [witnessState]; decide), trivial, ⟨trivial, rfl, rfl⟩⟩⟩
  · -- q112.a2
    intro _ _ _ _
    exact ⟨rfl, fun h => AspectusGratiae.noConfusion h, rfl⟩
  · -- q112.a3
    intro _ _ _ _
    exact ⟨id, id, id, id⟩
  · -- q112.a4
    intro _
    exact ⟨.fibra .gratiaSanctificansPetriMaior, .fibra .gratiaSanctificansPauliMinor,
      trivial, trivial, (by dsimp [witnessState, mensuraGratiaeCarrier]; decide),
      rfl, rfl, id, ⟨rfl, trivial, trivial⟩,
      fun ⟨h, _⟩ => RespectusAequalitatisGratiae.noConfusion h⟩
  · -- q112.a5
    intro _
    refine ⟨fun _ _ _ => ⟨id, ?_, ?_, id⟩,
      ⟨.fibra .paulusIustificatusPerStepGratia, trivial, rfl, rfl, rfl, ⟨rfl, rfl⟩⟩⟩
    · rintro ⟨hc, _⟩; cases hc
    · rintro ⟨hc, _⟩; cases hc

/-- Main consistency theorem: `witnessState` (grounded in `Ω₀`) satisfies `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState :=
  ⟨rfl, defaultIP_all_hold,
   ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ _ _ => rfl⟩,
   witness_satisfies_q109, witness_satisfies_q110,
   witness_satisfies_q111, witness_satisfies_q112⟩

end FormalSumma.Models.I_II_Q109_Q112_DeGratiaModel
