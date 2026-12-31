import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.CorridorProjection
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q19_Q21_DeActibusHumanis

/-!
@provenance st_id="I-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Ratio", "Conscientia", "Intentio", "Lex", "LexAeterna", "BonumCommune", "Iustitia", "Motus", "Virtus", "Persona", "Esse", "Accidens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "SecundumSe", "IdemRe", "DifferensRatione"]
@english_summary "Phase 5 D3_FIRST_ORDER_DEEP canonical Ω₀ model witness for cluster I_II_Q19_Q21_DeActibusHumanis (ST I-II, qq. 19-21), instantiating I_II_Q19_Q21_DeActibusHumanisState over a Sigma-fibered Ω₀ carrier grounded in omega0Ontologia, omega0OrdoModalis, CorridorProjection (omega0ActusDefensioLicita, omega0ActusMendaciumOfficiosum, omega0ActusContraConscientiamErroneam, omega0ActusMinisterExPrivatoOdio), petrusViator, and paulusViator."
-/

namespace FormalSumma.Models.I_II_Q19_Q21_DeActibusHumanisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Models.CorridorProjection
open FormalSumma.ImplicitPremises.I_II_Q19_Q21_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q19_Q21_DeActibusHumanis

/-! ## Canonical Ω₀ Universe Anchor -/

/-- Canonical Thomistic universe witness anchored to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional unification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-! ## Sigma-Fibered Ω₀ Carrier & `CorridorProjection` Embedding -/

/-- Concrete interior acts, commanded exterior acts, and non-deliberate motions over `Ω₀` agents. -/
inductive FibraActusQ19Q21 where
  -- Interior elicited acts of the will (estActusVoluntatis)
  | volitioDefensioRecta
  | volitioEleemosynaFervida
  | volitioEleemosynaRemissa
  | volitioContraConscientiamErr
  | volitioErransInvincibilisBona
  | volitioErransVincibilisMala
  | volitioMendaciumOfficiosum
  | volitioMinisterExPrivatoOdio
  | volitioAmbulatioAdSanitatem
  | volitioAmbulatioInanis
  -- Commanded exterior human acts (estActusExterior)
  | extDefensioLicitaPerAccidens
  | extEleemosynaCumEffectuPerSe
  | extAmbulatioAdDeumMotusA
  | extAmbulatioAdVanamGloriamMotusB
  | extMendaciumOfficiosum
  -- Non-deliberate actusHominis and continuous underlying natural motion
  | motusReflexusActusHominis
  | motusContinuusAmbulandi
  deriving DecidableEq, Repr

/-- First-order carrier embedding `EntitasUniversi`, `CorridorProjection` objects/ends, and moral act fibers. -/
inductive CarrierActusMorales where
  | univ (e : EntitasUniversi)
  | obiectumCorridor (o : ObiectumCasuisticum)
  | finisCorridor (f : FinisCasuisticus)
  | fibra (a : FibraActusQ19Q21)
  deriving DecidableEq, Repr

/-- Ontological grade projection onto `EntitasUniversi` (acts/objects/ends inhere as `habitusQualitasInhaerens`). -/
def toEntitasUniversi : CarrierActusMorales → EntitasUniversi
  | .univ e => e
  | .obiectumCorridor _ | .finisCorridor _ | .fibra _ => .habitusQualitasInhaerens

/-- Canonical `OntologiaPrima CarrierActusMorales` induced directly from `omega0Ontologia`. -/
def carrierOntologia : OntologiaPrima CarrierActusMorales where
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

/-- Structure-preserving lift from `CorridorProjection` `Ω₀` specs into `CarrierActusMorales`. -/
def liftCorridorSpec
    (s : ActusCorridorSpec RationalAgentState ObiectumCasuisticum FinisCasuisticus) :
    ActusCorridorSpec CarrierActusMorales CarrierActusMorales CarrierActusMorales where
  agens                := .univ (.homo s.agens)
  genus                := s.genus
  obiectumExterius     := .obiectumCorridor s.obiectumExterius
  finisOperantis       := .finisCorridor s.finisOperantis
  qualObiecti          := s.qualObiecti
  qualCircumstantiae   := s.qualCircumstantiae
  qualFinis            := s.qualFinis
  modusEffectus        := s.modusEffectus
  conscientia          := s.conscientia
  sequiturConscientiam := s.sequiturConscientiam
  proportioDebita      := s.proportioDebita

/-- Shared `ActusCorridorSpec` projection over `CarrierActusMorales` grounded in `CorridorProjection`. -/
def carrierCorridor :
    CarrierActusMorales →
      ActusCorridorSpec CarrierActusMorales CarrierActusMorales CarrierActusMorales
  | .fibra .volitioDefensioRecta =>
      liftCorridorSpec omega0ActusDefensioLicita
  | .fibra .volitioEleemosynaFervida =>
      { agens                := .univ (.homo petrusViator)
        genus                := .actusHumanus
        obiectumExterius     := .obiectumCorridor .conservatioPropriaeVitae
        finisOperantis       := .finisCorridor .liberatioProximiAPericulo
        qualObiecti          := .bonum
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }
  | .fibra .volitioEleemosynaRemissa =>
      { agens                := .univ (.homo petrusViator)
        genus                := .actusHumanus
        obiectumExterius     := .obiectumCorridor .conservatioPropriaeVitae
        finisOperantis       := .finisCorridor .liberatioProximiAPericulo
        qualObiecti          := .bonum
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }
  | .fibra .volitioContraConscientiamErr =>
      liftCorridorSpec omega0ActusContraConscientiamErroneam
  | .fibra .volitioErransInvincibilisBona =>
      { agens                := .univ (.homo petrusViator)
        genus                := .actusHumanus
        obiectumExterius     := .obiectumCorridor .occultatioPrudensVeritatis
        finisOperantis       := .finisCorridor .rectitudoRationis
        qualObiecti          := .bonum
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .praeterIntentionem
        conscientia          := .erroneaInvincibilis
        sequiturConscientiam := true
        proportioDebita      := true }
  | .fibra .volitioErransVincibilisMala =>
      { agens                := .univ (.homo paulusViator)
        genus                := .actusHumanus
        obiectumExterius     := .obiectumCorridor .pactumPretiiProUsuMutui
        finisOperantis       := .finisCorridor .rectitudoRationis
        qualObiecti          := .malum
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := .erroneaVincibilis
        sequiturConscientiam := true
        proportioDebita      := false }
  | .fibra .volitioMendaciumOfficiosum =>
      liftCorridorSpec omega0ActusMendaciumOfficiosum
  | .fibra .volitioMinisterExPrivatoOdio =>
      liftCorridorSpec omega0ActusMinisterExPrivatoOdio
  | .fibra .volitioAmbulatioAdSanitatem =>
      { agens                := .univ (.homo petrusViator)
        genus                := .actusHumanus
        obiectumExterius     := .obiectumCorridor .conservatioPropriaeVitae
        finisOperantis       := .finisCorridor .conservatioVitaePropriae
        qualObiecti          := .indifferensInSpecie
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }
  | .fibra .volitioAmbulatioInanis =>
      { agens                := .univ (.homo paulusViator)
        genus                := .actusHumanus
        obiectumExterius     := .obiectumCorridor .conservatioPropriaeVitae
        finisOperantis       := .finisCorridor .vindictaPrivataOdio
        qualObiecti          := .indifferensInSpecie
        qualCircumstantiae   := .bonum
        qualFinis            := .malum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := false }
  | .fibra .extDefensioLicitaPerAccidens =>
      liftCorridorSpec omega0ActusDefensioLicita
  | .fibra .extEleemosynaCumEffectuPerSe =>
      { agens                := .univ (.homo petrusViator)
        genus                := .actusHumanus
        obiectumExterius     := .obiectumCorridor .conservatioPropriaeVitae
        finisOperantis       := .finisCorridor .liberatioProximiAPericulo
        qualObiecti          := .bonum
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }
  | .fibra .extAmbulatioAdDeumMotusA =>
      { agens                := .univ (.homo petrusViator)
        genus                := .actusHumanus
        obiectumExterius     := .obiectumCorridor .conservatioPropriaeVitae
        finisOperantis       := .finisCorridor .paxEtBonumCommune
        qualObiecti          := .indifferensInSpecie
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }
  | .fibra .extAmbulatioAdVanamGloriamMotusB =>
      { agens                := .univ (.homo paulusViator)
        genus                := .actusHumanus
        obiectumExterius     := .obiectumCorridor .conservatioPropriaeVitae
        finisOperantis       := .finisCorridor .vindictaPrivataOdio
        qualObiecti          := .indifferensInSpecie
        qualCircumstantiae   := .bonum
        qualFinis            := .malum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := false }
  | .fibra .extMendaciumOfficiosum =>
      liftCorridorSpec omega0ActusMendaciumOfficiosum
  | _ =>
      { agens                := .univ (.homo paulusViator)
        genus                := .actusHominis
        obiectumExterius     := .obiectumCorridor .conservatioPropriaeVitae
        finisOperantis       := .finisCorridor .conservatioVitaePropriae
        qualObiecti          := .indifferensInSpecie
        qualCircumstantiae   := .indifferensInSpecie
        qualFinis            := .indifferensInSpecie
        modusEffectus        := .praeterIntentionem
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }

/-- Interior elicited acts of the will in `CarrierActusMorales`. -/
def estActusVoluntatisCarrier : CarrierActusMorales → Prop
  | .fibra .volitioDefensioRecta
  | .fibra .volitioEleemosynaFervida
  | .fibra .volitioEleemosynaRemissa
  | .fibra .volitioContraConscientiamErr
  | .fibra .volitioErransInvincibilisBona
  | .fibra .volitioErransVincibilisMala
  | .fibra .volitioMendaciumOfficiosum
  | .fibra .volitioMinisterExPrivatoOdio
  | .fibra .volitioAmbulatioAdSanitatem
  | .fibra .volitioAmbulatioInanis => True
  | _ => False

/-- Commanded exterior acts in `CarrierActusMorales`. -/
def estActusExteriorCarrier : CarrierActusMorales → Prop
  | .fibra .extDefensioLicitaPerAccidens
  | .fibra .extEleemosynaCumEffectuPerSe
  | .fibra .extAmbulatioAdDeumMotusA
  | .fibra .extAmbulatioAdVanamGloriamMotusB
  | .fibra .extMendaciumOfficiosum => True
  | _ => False

/-- Projection mapping each commanded exterior act to its commanding interior act of the will. -/
def actusInteriorDeExterioreCarrier : CarrierActusMorales → CarrierActusMorales
  | .fibra .extDefensioLicitaPerAccidens     => .fibra .volitioDefensioRecta
  | .fibra .extEleemosynaCumEffectuPerSe     => .fibra .volitioEleemosynaFervida
  | .fibra .extAmbulatioAdDeumMotusA         => .fibra .volitioAmbulatioAdSanitatem
  | .fibra .extAmbulatioAdVanamGloriamMotusB => .fibra .volitioAmbulatioInanis
  | .fibra .extMendaciumOfficiosum           => .fibra .volitioMendaciumOfficiosum
  | u                                        => u

/-- Objective end-magnitude measure on `CarrierActusMorales`. -/
def mensuraFinisCarrier : CarrierActusMorales → Nat
  | .finisCorridor .paxEtBonumCommune         => 20
  | .finisCorridor .liberatioProximiAPericulo => 10
  | .finisCorridor .rectitudoRationis         => 8
  | _                                         => 5

/-- Intensive fervor of the interior act of the will (`q. 19, a. 8`). -/
def gradusIntensionisCarrier : CarrierActusMorales → Nat
  | .fibra .volitioEleemosynaFervida => 3
  | .fibra .volitioEleemosynaRemissa => 1
  | _                                => 2

/-- Event classification for subsequent external consequences (`q. 20, a. 5`). -/
def modusEventusCarrier : CarrierActusMorales → ModusEventusSequentis
  | .fibra .extEleemosynaCumEffectuPerSe => .praecogitatusVelPerSe
  | _                                    => .nonPraecogitatusEtPerAccidens

/-- Underlying natural motion (`Motus`), uniting `extAmbulatioAdDeumMotusA` and `extAmbulatioAdVanamGloriamMotusB` (`q. 20, a. 6`). -/
def motusNaturalisCarrier : CarrierActusMorales → CarrierActusMorales
  | .fibra .extAmbulatioAdDeumMotusA
  | .fibra .extAmbulatioAdVanamGloriamMotusB => .fibra .motusContinuusAmbulandi
  | u                                        => u

/-! ## Canonical Ω₀ Model State (`witnessState`) -/

/--
@non_trivial_witness
Canonical `I_II_Q19_Q21_DeActibusHumanisState CarrierActusMorales` grounded over `Ω₀`,
`omega0Ontologia`, `omega0OrdoModalis`, `CorridorProjection`, `petrusViator`, and `paulusViator`.
-/
def witnessState :
    I_II_Q19_Q21_DeActibusHumanisState CarrierActusMorales where
  ip              := defaultIP
  ontologia       := carrierOntologia
  ordoModalis     := omega0OrdoModalis
  deusRegulaPrima := .univ .deusActusPurus
  lexAeterna :=
    { estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      adBonumCommune       := petrusViator ≠ paulusViator
      aCuraCommunitatis    := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
      promulgatio          := ∀ a ∈ witnessUniverse.agents, a.graceAndHabits.synderesis = true
      praecipit            := fun u => estActusBonusSimpliciter (carrierCorridor u) }
  numObjections  := canonNumObjections
  numSedContra   := canonNumSedContra
  numResolutions := canonNumResolutions
  disputatioEdge := canonDisputatioEdge

  actusCorridor            := carrierCorridor
  estActusVoluntatis       := estActusVoluntatisCarrier
  estActusExterior         := estActusExteriorCarrier
  actusInteriorDeExteriore := actusInteriorDeExterioreCarrier

  -- Q19 aa. 1–4
  speciesMoralisExObiecto      := fun u => (carrierCorridor u).qualObiecti
  differentiaMoralisVoluntatis := fun u =>
    if (carrierCorridor u).genus = .actusHumanus then .perSe else .perAccidens
  bonitasExSoloObiecto :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r u =>
        r = .exObiectoEssentialiter ∧ (carrierCorridor u).qualObiecti = .bonum }
  obiectumPropositumARatione := fun u o =>
    o = (carrierCorridor u).obiectumExterius ∧
    ∀ a ∈ witnessUniverse.agents, a.graceAndHabits.synderesis = true
  mensuraturARegula   := fun u _ => (carrierCorridor u).genus = .actusHumanus
  subordinatioRegulae := fun r1 r2 =>
    r1 = .ratioHumanaRegulaProxima ∧ r2 = .lexAeternaRegulaSuprema

  -- Q19 aa. 5–6
  dictamenConscientiae := fun u => (carrierCorridor u).conscientia
  apprehensioSubRationeMali :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r u =>
        match r with
        | .perAccidensExApprehensioneRationis =>
            (carrierCorridor u).conscientia ≠ .recta ∧
            (carrierCorridor u).sequiturConscientiam = false
        | .secundumNaturamObiecti =>
            (carrierCorridor u).qualObiecti ≠ .malum }
  causalitasApprehensionisErroneae := fun u =>
    if (carrierCorridor u).conscientia = .erroneaInvincibilis then .perAccidens else .perSe
  genusIgnorantiaeActus := fun u =>
    match (carrierCorridor u).conscientia with
    | .recta               => none
    | .erroneaInvincibilis => some .ignorantiaInvincibilisCircumstantiae
    | .erroneaVincibilis   => some .ignorantiaVoluntariaVelIuris

  -- Q19 aa. 7–10
  ordinaturAdFinemIntentionis := fun u f =>
    (carrierCorridor u).genus = .actusHumanus ∧ f = (carrierCorridor u).finisOperantis
  mensuraQuantitatisFinis     := mensuraFinisCarrier
  gradusIntensionisVoluntatis := gradusIntensionisCarrier
  quantitasBonitatisVoluntatis := fun u m =>
    match m with
    | .exMagnitudineFinis => mensuraFinisCarrier (carrierCorridor u).finisOperantis
    | .exIntensioneActus  => gradusIntensionisCarrier u
  conformisVoluntatiDivinae := fun u => estActusBonusSimpliciter (carrierCorridor u)
  conformitasDivinaQualificata :=
    { simpliciter  := fun _ => False
      secundumQuid := fun m u =>
        m = .formaliterInRationeVolendi ∧ estActusBonusSimpliciter (carrierCorridor u) }

  -- Q20 aa. 1–6
  habetBonitatemExteriorem := fun e r =>
    match r with
    | .secundumOrdinemAdFinem =>
        (carrierCorridor e).qualFinis = .bonum
    | .secundumDebitamMateriamEtCircumstantias =>
        (carrierCorridor e).qualObiecti = .bonum ∧
        (carrierCorridor e).qualCircumstantiae ≠ .malum
  prioritasBonitatisExFine := fun p1 p2 =>
    p1 = .actusInterior ∧ p2 = .actusExterior
  totaBonitasExteriorisExVoluntate :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r e =>
        r = .secundumOrdinemAdFinem ∧ estActusExteriorCarrier e }
  distinctioActusInteriorisEtExterioris :=
    { idemRe := fun x y =>
        x = y ∨
        (estActusExteriorCarrier y ∧ x = actusInteriorDeExterioreCarrier y) ∨
        (estActusExteriorCarrier x ∧ y = actusInteriorDeExterioreCarrier x)
      differensRatione := fun x y => x ≠ y }
  modusComparataeBonitatis := fun e =>
    if (carrierCorridor e).qualObiecti = .indifferensInSpecie then
      .bonitasExFineTantum
    else
      .bonitasExMateriaEtCircumstantiis
  unaEtEademBonitasCumInteriore := fun e =>
    (carrierCorridor e).qualObiecti = .indifferensInSpecie
  bonitasMateriaOrdinataAdIntentionem := fun e i =>
    estActusExteriorCarrier e ∧
    i = actusInteriorDeExterioreCarrier e ∧
    (carrierCorridor e).qualObiecti ≠ .indifferensInSpecie
  additBonitatemExteriorem :=
    { simpliciter  := fun _ => False
      secundumQuid := fun m e =>
        m = .bonitasExMateriaEtCircumstantiis ∧
        estActusExteriorCarrier e ∧
        (carrierCorridor e).qualObiecti = .bonum }
  modusEventusActus := modusEventusCarrier
  causalitasEventusSequentis := fun e =>
    match modusEventusCarrier e with
    | .praecogitatusVelPerSe         => .perSe
    | .nonPraecogitatusEtPerAccidens => .perAccidens
  imputabilitasEventusSequentis :=
    { simpliciter  := fun _ => False
      secundumQuid := fun m e =>
        m = .praecogitatusVelPerSe ∧ estActusExteriorCarrier e }
  motusNaturalisSubiacens := motusNaturalisCarrier

  -- Q21 aa. 1–4
  estMalumInGenereNaturae := fun u =>
    estActusMalusSimpliciter (carrierCorridor u) ∨
    u = .univ .animalIrrationaleBrutum
  habetRationemRecti        := fun u => estActusBonusSimpliciter (carrierCorridor u)
  habetRationemPeccati      := fun u => estActusMalusSimpliciter (carrierCorridor u)
  statusAgentis             := fun _ => .inVia
  mediumMeriti              := fun _ => .mediumRei
  estInPotestateVoluntatis  := fun u => (carrierCorridor u).genus = .actusHumanus
  estLaudabilis             := fun u => estActusBonusSimpliciter (carrierCorridor u)
  habetRationemCulpae       := fun u => estActusMalusSimpliciter (carrierCorridor u)
  relatioMeritiEtIustitiae :=
    { ipsaResIusta := fun u =>
        (carrierCorridor u).genus = .actusHumanus ∧
        petrusViator.graceAndHabits.acquiredJustice = true
      ratioIuris := fun l u =>
        l = .univ .deusActusPurus ∧ (carrierCorridor u).genus = .actusHumanus
      species      := fun _ => .iusNaturale
      estAlteritas := fun _ => petrusViator ≠ paulusViator }
  retributioDebitaVersus := fun u target =>
    (carrierCorridor u).genus = .actusHumanus ∧
    (target = .univ .deusActusPurus ∨
     (target = .univ (.homo petrusViator) ∧ target ≠ (carrierCorridor u).agens) ∨
     (target = .univ (.homo paulusViator) ∧ target ≠ (carrierCorridor u).agens))
  meritoriusVelDemeritoriusApudDeum :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r u =>
        r = .secundumProportionemGubernationisDivinae ∧
        (carrierCorridor u).genus = .actusHumanus }

/-! ## `@non_trivial_witness`: Domain Cardinality `|D| > 1`, Habit Asymmetry, & Corridor Separation -/

/--
@non_trivial_witness
Certifies `|D| > 1` in `Ω₀` (`petrusViator ≠ paulusViator`), ontological grade separation,
habit asymmetry, and `CorridorProjection` separation across `CarrierActusMorales`.
-/
theorem witness_agents_distinct : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

theorem witness_domain_card_gt_one :
    ∃ a b : CarrierActusMorales,
      a ≠ b ∧ carrierOntologia.gradus a ≠ carrierOntologia.gradus b :=
  ⟨.univ .deusActusPurus, .univ (.homo petrusViator), by decide, by decide⟩

theorem witness_corridor_projection_grounded :
    estLicitumPerDuplicemEffectum omega0ActusDefensioLicita ∧
    estActusMalusSimpliciter omega0ActusContraConscientiamErroneam ∧
    estActusMalusSimpliciter omega0ActusMendaciumOfficiosum :=
  ⟨omega0_corridor_separation.1,
   omega0_corridor_separation.2.2.2.1,
   omega0_corridor_separation.2.1⟩

/-! ## Private Helper Lemmas over `Ω₀` and `CarrierActusMorales` -/

private theorem omega0_all_synderesis :
    ∀ a ∈ witnessUniverse.agents, a.graceAndHabits.synderesis = true := by
  intro a ha
  simp [witnessUniverse, Ω₀] at ha
  rcases ha with rfl | rfl <;> rfl

private theorem volitio_genus_humanus :
    ∀ u, estActusVoluntatisCarrier u → (carrierCorridor u).genus = .actusHumanus := by
  intro u hu
  cases u with
  | fibra a => cases a <;> first | exact False.elim hu | rfl
  | _ => exact False.elim hu

private theorem exterior_genus_humanus :
    ∀ e, estActusExteriorCarrier e → (carrierCorridor e).genus = .actusHumanus := by
  intro e he
  cases e with
  | fibra a => cases a <;> first | exact False.elim he | rfl
  | _ => exact False.elim he

/-! ## Main Satisfaction Theorem: `RespondeoBody witnessState` -/

/--
@provenance st_id="I-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "Conscientia", "Intentio", "LexAeterna", "Iustitia", "BonumCommune"]
@english_summary "Proves that the canonical Ω₀-grounded first-order model `witnessState` satisfies the entire 20-article `RespondeoBody` of `I_II_Q19_Q21_DeActibusHumanis`."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q19_Q21_DeActibusHumanis.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold,
    ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ _ _ => rfl⟩,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- clause_q19_a1
  · intro _
    refine ⟨⟨rfl, omega0_non_trivial_agents, rfl, omega0_all_synderesis⟩, ?_,
      ⟨.fibra .volitioDefensioRecta, .fibra .volitioMendaciumOfficiosum,
        trivial, trivial, rfl, rfl⟩⟩
    intro u hu
    have hG := volitio_genus_humanus u hu
    refine ⟨hG, ?_, rfl⟩
    dsimp [witnessState]
    rw [hG]
    rfl
  -- clause_q19_a2
  · intro _ u _ hObj
    exact ⟨False.elim, ⟨rfl, hObj⟩, (fun h => by cases h.1)⟩
  -- clause_q19_a3
  · intro _ u hu
    exact ⟨⟨rfl, omega0_all_synderesis⟩, volitio_genus_humanus u hu⟩
  -- clause_q19_a4
  · intro _
    refine ⟨rfl, ⟨rfl, rfl⟩, (fun h => by cases h.1), ?_⟩
    intro u hu
    refine ⟨volitio_genus_humanus u hu, ?_⟩
    dsimp [witnessState] at hu ⊢
    cases u with
    | fibra a =>
        cases a <;> first
          | exact False.elim hu
          | (intro h; cases h)
    | _ => exact False.elim hu
  -- clause_q19_a5
  · intro _
    refine ⟨fun _ => rfl, ?_,
      ⟨.fibra .volitioContraConscientiamErr, trivial, rfl, by decide, rfl⟩⟩
    intro u hu _ hNRect hSeqF
    dsimp [witnessState] at hu hNRect hSeqF ⊢
    cases u with
    | fibra a =>
        cases a <;>
          dsimp [carrierCorridor, liftCorridorSpec, omega0ActusDefensioLicita,
            omega0ActusContraConscientiamErroneam, omega0ActusMendaciumOfficiosum,
            omega0ActusMinisterExPrivatoOdio] at hu hNRect hSeqF ⊢ <;>
          first
            | exact False.elim hu
            | exact Bool.noConfusion hSeqF
            | exact ⟨rfl, False.elim, ⟨hNRect, hSeqF⟩⟩
    | _ => exact False.elim hu
  -- clause_q19_a6
  · intro _
    refine ⟨?_, ?_,
      ⟨.fibra .volitioErransInvincibilisBona, .fibra .volitioErransVincibilisMala,
        trivial, rfl, rfl, trivial, rfl, rfl⟩⟩
    · intro u _ hCV
      dsimp [witnessState] at hCV ⊢
      rw [hCV]
      exact ⟨rfl, rfl⟩
    · intro u hu hCI hSeqT
      dsimp [witnessState] at hu hCI hSeqT ⊢
      cases u with
      | fibra a =>
          cases a <;>
            dsimp [carrierCorridor, liftCorridorSpec, omega0ActusDefensioLicita,
              omega0ActusContraConscientiamErroneam, omega0ActusMendaciumOfficiosum,
              omega0ActusMinisterExPrivatoOdio] at hu hCI hSeqT ⊢ <;>
            first
              | exact False.elim hu
              | exact StatusConscientiae.noConfusion hCI
              | exact Bool.noConfusion hSeqT
              | decide
      | _ => exact False.elim hu
  -- clause_q19_a7
  · intro _
    refine ⟨fun u hu => ⟨volitio_genus_humanus u hu, rfl⟩,
      ⟨.fibra .volitioMinisterExPrivatoOdio, .fibra .volitioMendaciumOfficiosum,
        trivial, rfl, rfl, trivial, rfl, rfl⟩⟩
  -- clause_q19_a8
  · intro _
    refine ⟨fun _ _ => ⟨rfl, rfl⟩,
      ⟨.fibra .volitioEleemosynaFervida, .fibra .volitioEleemosynaRemissa,
        trivial, trivial,
        ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩,
        ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩,
        rfl, by decide⟩⟩
  -- clause_q19_a9
  · intro _ _ _
    exact ⟨Iff.rfl, id⟩
  -- clause_q19_a10
  · intro _ _ _ hConf
    exact ⟨False.elim, ⟨rfl, hConf⟩, (fun h => by cases h.1), hConf, False.elim⟩
  -- clause_q20_a1
  · intro _
    refine ⟨⟨rfl, rfl⟩, (fun h => by cases h.1), ?_⟩
    intro e he
    dsimp [witnessState] at he ⊢
    cases e with
    | fibra a =>
        cases a <;> first
          | exact False.elim he
          | exact ⟨rfl, trivial, Iff.rfl, Iff.rfl⟩
    | _ => exact False.elim he
  -- clause_q20_a2
  · intro _ e he _
    exact ⟨False.elim, ⟨rfl, he⟩, (fun h => by cases h.1)⟩
  -- clause_q20_a3
  · intro _
    refine ⟨?_,
      ⟨.fibra .extAmbulatioAdDeumMotusA, .fibra .extDefensioLicitaPerAccidens,
        trivial, rfl, ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩,
        trivial, rfl, ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩⟩⟩
    intro e he
    dsimp [witnessState] at he ⊢
    have hIdem : witnessState.distinctioActusInteriorisEtExterioris.idemRe
        (actusInteriorDeExterioreCarrier e) e := Or.inr (Or.inl ⟨he, rfl⟩)
    have hDiff : actusInteriorDeExterioreCarrier e ≠ e := by
      cases e with
      | fibra a => cases a <;> first | exact False.elim he | decide
      | _ => exact False.elim he
    refine ⟨hIdem, hDiff, ?_, ?_⟩
    · intro hInd
      exact ⟨by simp [hInd], hInd⟩
    · intro hNInd
      exact ⟨by simp [hNInd], hNInd, ⟨he, rfl, hNInd⟩⟩
  -- clause_q20_a4
  · intro _ e he hObjB _
    exact ⟨False.elim, (fun h => by cases h.1), ⟨rfl, he, hObjB⟩⟩
  -- clause_q20_a5
  · intro _
    refine ⟨?_,
      ⟨.fibra .extEleemosynaCumEffectuPerSe, .fibra .extDefensioLicitaPerAccidens,
        trivial, rfl, trivial, rfl⟩⟩
    intro e he
    dsimp [witnessState] at he ⊢
    refine ⟨?_, ?_⟩
    · intro hPS
      rw [hPS]
      exact ⟨rfl, ⟨rfl, he⟩⟩
    · intro hPA
      rw [hPA]
      exact ⟨rfl, False.elim, ⟨rfl, he⟩, (fun h => by cases h.1)⟩
  -- clause_q20_a6
  · intro _
    exact ⟨.fibra .extAmbulatioAdDeumMotusA, .fibra .extAmbulatioAdVanamGloriamMotusB,
      trivial, trivial, by decide, rfl,
      ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩,
      ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩⟩
  -- clause_q21_a1
  · intro _
    refine ⟨fun _ hP => Or.inl hP,
      ⟨.univ .animalIrrationaleBrutum, Or.inr rfl, (fun h => by cases h.1), rfl⟩,
      ?_, ?_⟩
    · intro u hHom
      dsimp [witnessState] at hHom ⊢
      refine ⟨fun hB => ?_, fun hM => ?_⟩
      · have h1 := hB.1; rw [hHom] at h1; cases h1
      · have h1 := hM.1; rw [hHom] at h1; cases h1
    · intro u hHum
      dsimp [witnessState] at hHum ⊢
      have hFinDet : (carrierCorridor u).qualFinis ≠ .indifferensInSpecie := by
        cases u with
        | fibra a =>
            cases a <;>
              dsimp [carrierCorridor, liftCorridorSpec, omega0ActusDefensioLicita,
                omega0ActusContraConscientiamErroneam, omega0ActusMendaciumOfficiosum,
                omega0ActusMinisterExPrivatoOdio] at hHum ⊢ <;>
              first | exact GenusActus.noConfusion hHum | decide
        | _ => exact GenusActus.noConfusion hHum
      exact ⟨hFinDet, rfl, rfl, Iff.rfl, Iff.rfl⟩
  -- clause_q21_a2
  · intro _
    refine ⟨⟨.univ .animalIrrationaleBrutum, Or.inr rfl,
      (fun h => by cases h), (fun h => by cases h.1)⟩, ?_⟩
    intro u hHum
    exact ⟨hHum, Iff.rfl, Iff.rfl⟩
  -- clause_q21_a3
  · intro _ u hHum
    dsimp [witnessState] at hHum ⊢
    refine ⟨⟨hHum, rfl⟩, omega0_non_trivial_agents, ⟨rfl, hHum⟩, ?_⟩
    by_cases hPet : (carrierCorridor u).agens = .univ (.homo petrusViator)
    · refine ⟨.univ (.homo paulusViator), ?_, by decide, ⟨hHum, Or.inr (Or.inr ⟨rfl, ?_⟩)⟩⟩
      · rw [hPet]; decide
      · rw [hPet]; decide
    · refine ⟨.univ (.homo petrusViator), ?_, by decide, ⟨hHum, Or.inr (Or.inl ⟨rfl, ?_⟩)⟩⟩
      · exact fun hEq => hPet hEq.symm
      · exact fun hEq => hPet hEq.symm
  -- clause_q21_a4
  · intro _ u hHum
    exact ⟨False.elim, (fun h => by cases h.1), ⟨rfl, hHum⟩, ⟨hHum, Or.inl rfl⟩⟩

/-- Aggregate certificate invoking `thm_cluster_all_20` over `witnessState`. -/
theorem witness_satisfies_all_20 :
    witnessState.lexAeterna.estOrdinatioRationis ∧
    witnessState.lexAeterna.adBonumCommune ∧
    witnessState.subordinatioRegulae .ratioHumanaRegulaProxima .lexAeternaRegulaSuprema ∧
    witnessState.prioritasBonitatisExFine .actusInterior .actusExterior ∧
    (∀ u, witnessState.estActusVoluntatis u →
      (witnessState.actusCorridor u).sequiturConscientiam = false →
      estActusMalusSimpliciter (witnessState.actusCorridor u)) ∧
    (∀ u, witnessState.estActusVoluntatis u →
      (witnessState.actusCorridor u).conscientia = .erroneaVincibilis →
      estActusMalusSimpliciter (witnessState.actusCorridor u)) ∧
    (∀ u, witnessState.estActusVoluntatis u →
      (witnessState.actusCorridor u).qualObiecti = .malum →
      ¬ estActusBonusSimpliciter (witnessState.actusCorridor u)) ∧
    (∀ u, ¬ (estActusBonusSimpliciter (witnessState.actusCorridor u) ∧
             estActusMalusSimpliciter (witnessState.actusCorridor u))) ∧
    (∀ u, (witnessState.actusCorridor u).genus = .actusHumanus →
      witnessState.retributioDebitaVersus u witnessState.deusRegulaPrima) :=
  thm_cluster_all_20 witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q19_Q21_DeActibusHumanisModel
