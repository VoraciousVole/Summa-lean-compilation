import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.CorridorProjection
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q71_Q73_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Essentia", "Virtus", "Vitium", "Natura", "Habitus", "Motus", "Possibile", "PeccatumMortale", "PeccatumVeniale", "Accidens", "PerSe", "PerAccidens", "Voluntarium", "Ratio", "ActusHumanus", "Lex", "LexAeterna", "Iustitia", "Intentio", "Substantia", "Simpliciter", "SecundumQuid", "Circumstantia", "Persona"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP canonical Ω₀ model witness for I_II_Q71_Q73_DeVitiisEtPeccatis, instantiating I_II_Q71_Q73_DeVitiisEtPeccatisState over a Sigma-fibered Ω₀ carrier grounded in omega0Ontologia, omega0OrdoModalis, CorridorProjection (omega0ActusDefensioLicita, omega0ActusMendaciumOfficiosum, omega0HabitusCaritas, omega0HabitusIustitiaAcquisitaSineCaritate), petrusViator, paulusViator, and stepActus."
-/

namespace FormalSumma.Models.I_II_Q71_Q73_DeVitiisEtPeccatisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Models.CorridorProjection
open FormalSumma.ImplicitPremises.I_II_Q71_Q73_DeVitiisEtPeccatis
open FormalSumma.Adjudicated.I_II_Q71_Q73_DeVitiisEtPeccatis

/-- Canonical Thomistic universe backing this model witness. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identification of the witness universe with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Confirms the witness domain has strictly more than one rational agent (`|D| > 1`),
distinguishing `petrusViator` from `paulusViator` inside `Ω₀` alongside distinct `GradusEntis` entities.
-/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    (stepActus petrusViator false false).graceAndHabits.charity = true ∧
    (stepActus petrusViator false true).graceAndHabits.charity = false :=
  ⟨omega0_non_trivial_agents, by dsimp [witnessUniverse]; decide, rfl, rfl⟩

/-! ## Sigma-Fibered Ω₀ Carrier for Vices, Virtues, Acts, and Harms -/

/-- Domain-specific moral habit, act, and harm fibers grounded over `Ω₀` agents. -/
inductive FibraQ71Q73 where
  | habitusCaritatisInfusus
  | habitusIustitiaeAcquisitus
  | habitusTemperantiaeAcquisitus
  | vitiumIntemperantiae
  | vitiumInsensibilitatis
  | vitiumIniustitiae
  | vitiumInfidelitatis
  | actusDefensionisLicitae
  | actusTemperantiaeRectus
  | peccatumSuperbiaeConcupitum
  | peccatumSacrilegiiCondObiecti
  | peccatumFurtiCogitatio
  | peccatumFurtiLocutio
  | peccatumFurtiOpus
  | peccatumOmissionisIustitiae
  | peccatumIntemperantiaeFactum
  | peccatumInsensibilitatisFactum
  | peccatumMendaciiOfficiosiDictum
  | peccatumIgnorantiaeVincibilis
  | actusInteriorRecusandi
  | actusExteriorFurti
  | nocumentum (rel : RelatioNocumenti)
  | motusReflexusHominis
  deriving DecidableEq, Repr

/-- First-order carrier embedding `EntitasUniversi`, `CorridorProjection` objects/ends, and `FibraQ71Q73`. -/
inductive CarrierQ71Q73 where
  | univ (e : EntitasUniversi)
  | obiectumCorridor (o : ObiectumCasuisticum)
  | finisCorridor (f : FinisCasuisticus)
  | fibra (x : FibraQ71Q73)
  deriving DecidableEq, Repr

/-- Projection of `CarrierQ71Q73` onto `EntitasUniversi` (habits, acts, objects, and harms inhere as `habitusQualitasInhaerens`). -/
def toEntitas : CarrierQ71Q73 → EntitasUniversi
  | .univ e => e
  | _       => .habitusQualitasInhaerens

/-- Canonical `OntologiaPrima CarrierQ71Q73` induced directly from `omega0Ontologia`. -/
def carrierOntologia : OntologiaPrima CarrierQ71Q73 where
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

/-- Structure-preserving lift from `CorridorProjection` `ActusCorridorSpec` into `CarrierQ71Q73`. -/
def liftActusCorridor
    (s : ActusCorridorSpec RationalAgentState ObiectumCasuisticum FinisCasuisticus) :
    ActusCorridorSpec CarrierQ71Q73 CarrierQ71Q73 CarrierQ71Q73 where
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

/-- Shared `ActusCorridorSpec` projection over `CarrierQ71Q73`. -/
def carrierActusCorridor :
    CarrierQ71Q73 → ActusCorridorSpec CarrierQ71Q73 CarrierQ71Q73 CarrierQ71Q73
  | .fibra .actusDefensionisLicitae =>
      liftActusCorridor omega0ActusDefensioLicita
  | .fibra .actusTemperantiaeRectus =>
      { agens := .univ (.homo petrusViator), genus := .actusHumanus,
        obiectumExterius := .obiectumCorridor .resistentiaConcupiscentiae,
        finisOperantis := .finisCorridor .rectitudoRationis,
        qualObiecti := .bonum, qualCircumstantiae := .bonum, qualFinis := .bonum,
        modusEffectus := .perSeIntentum, conscientia := .recta,
        sequiturConscientiam := true, proportioDebita := true }
  | .fibra .peccatumMendaciiOfficiosiDictum =>
      liftActusCorridor omega0ActusMendaciumOfficiosum
  | .fibra .peccatumSuperbiaeConcupitum | .fibra .peccatumSacrilegiiCondObiecti =>
      { agens := .univ (.homo petrusViator), genus := .actusHumanus,
        obiectumExterius := .univ .deusActusPurus,
        finisOperantis := .finisCorridor .vindictaPrivataOdio,
        qualObiecti := .malum, qualCircumstantiae := .malum, qualFinis := .malum,
        modusEffectus := .perSeIntentum, conscientia := .recta,
        sequiturConscientiam := false, proportioDebita := false }
  | .fibra .peccatumFurtiCogitatio | .fibra .peccatumFurtiLocutio
  | .fibra .peccatumFurtiOpus | .fibra .peccatumOmissionisIustitiae =>
      { agens := .univ (.homo petrusViator), genus := .actusHumanus,
        obiectumExterius := .obiectumCorridor .pactumPretiiProUsuMutui,
        finisOperantis := .finisCorridor .lucrumSineIustoTitulo,
        qualObiecti := .malum, qualCircumstantiae := .bonum, qualFinis := .malum,
        modusEffectus := .perSeIntentum, conscientia := .recta,
        sequiturConscientiam := false, proportioDebita := false }
  | .fibra .peccatumIntemperantiaeFactum | .fibra .peccatumInsensibilitatisFactum =>
      { agens := .univ (.homo paulusViator), genus := .actusHumanus,
        obiectumExterius := .univ .panisSubstantia,
        finisOperantis := .finisCorridor .conservatioVitaePropriae,
        qualObiecti := .malum, qualCircumstantiae := .bonum, qualFinis := .malum,
        modusEffectus := .perSeIntentum, conscientia := .recta,
        sequiturConscientiam := false, proportioDebita := false }
  | .fibra .peccatumIgnorantiaeVincibilis =>
      { agens := .univ (.homo paulusViator), genus := .actusHumanus,
        obiectumExterius := .obiectumCorridor .pactumPretiiProUsuMutui,
        finisOperantis := .finisCorridor .lucrumSineIustoTitulo,
        qualObiecti := .malum, qualCircumstantiae := .bonum, qualFinis := .bonum,
        modusEffectus := .praeterIntentionem, conscientia := .erroneaVincibilis,
        sequiturConscientiam := true, proportioDebita := false }
  | _ =>
      { agens := .univ (.homo paulusViator), genus := .actusHominis,
        obiectumExterius := .univ .panisSubstantia,
        finisOperantis := .finisCorridor .conservatioVitaePropriae,
        qualObiecti := .indifferensInSpecie, qualCircumstantiae := .indifferensInSpecie,
        qualFinis := .indifferensInSpecie, modusEffectus := .praeterIntentionem,
        conscientia := .recta, sequiturConscientiam := true, proportioDebita := true }

/-- Shared `HabitusCorridorSpec` projection over `CarrierQ71Q73` grounded in `omega0HabitusCaritas`
    and `omega0HabitusIustitiaAcquisitaSineCaritate`. -/
def carrierHabitusCorridor :
    CarrierQ71Q73 → HabitusCorridorSpec CarrierQ71Q73 FacultasMoralis Ratio
  | .fibra .habitusCaritatisInfusus =>
      { subiectum := .univ (.homo omega0HabitusCaritas.subiectum)
        facultas := .voluntas
        ratioFormalis := omega0HabitusCaritas.ratioFormalis
        origo := omega0HabitusCaritas.origo
        medium := omega0HabitusCaritas.medium
        habetCaritatem := omega0HabitusCaritas.habetCaritatem
        habetPrudentiam := omega0HabitusCaritas.habetPrudentiam }
  | .fibra .habitusIustitiaeAcquisitus =>
      { subiectum := .univ (.homo omega0HabitusIustitiaAcquisitaSineCaritate.subiectum)
        facultas := .voluntas
        ratioFormalis := omega0HabitusIustitiaAcquisitaSineCaritate.ratioFormalis
        origo := omega0HabitusIustitiaAcquisitaSineCaritate.origo
        medium := omega0HabitusIustitiaAcquisitaSineCaritate.medium
        habetCaritatem := omega0HabitusIustitiaAcquisitaSineCaritate.habetCaritatem
        habetPrudentiam := omega0HabitusIustitiaAcquisitaSineCaritate.habetPrudentiam }
  | _ =>
      { subiectum := .univ (.homo paulusViator)
        facultas := .concupiscibilis
        ratioFormalis := ⟨"moderatioDelectationisTactus"⟩
        origo := .acquisitusPerActus
        medium := .mediumRationis
        habetCaritatem := false
        habetPrudentiam := false }

def estVirtusCarrier : CarrierQ71Q73 → Prop
  | .fibra .habitusCaritatisInfusus
  | .fibra .habitusIustitiaeAcquisitus
  | .fibra .habitusTemperantiaeAcquisitus => True
  | _ => False

def estVitiumCarrier : CarrierQ71Q73 → Prop
  | .fibra .vitiumIntemperantiae
  | .fibra .vitiumInsensibilitatis
  | .fibra .vitiumIniustitiae
  | .fibra .vitiumInfidelitatis => True
  | _ => False

def estActusVirtutisCarrier : CarrierQ71Q73 → Prop
  | .fibra .actusDefensionisLicitae
  | .fibra .actusTemperantiaeRectus => True
  | _ => False

def estActusPeccatiCarrier : CarrierQ71Q73 → Prop
  | .fibra .peccatumSuperbiaeConcupitum
  | .fibra .peccatumSacrilegiiCondObiecti
  | .fibra .peccatumFurtiCogitatio
  | .fibra .peccatumFurtiLocutio
  | .fibra .peccatumFurtiOpus
  | .fibra .peccatumOmissionisIustitiae
  | .fibra .peccatumIntemperantiaeFactum
  | .fibra .peccatumInsensibilitatisFactum
  | .fibra .peccatumMendaciiOfficiosiDictum
  | .fibra .peccatumIgnorantiaeVincibilis => True
  | _ => False

def ratioFormalisCarrier : CarrierQ71Q73 → Ratio
  | .fibra .peccatumSuperbiaeConcupitum    => ⟨"contemptusRegulaeDivinae"⟩
  | .fibra .peccatumSacrilegiiCondObiecti  => ⟨"violatioReiSacrae"⟩
  | .fibra .peccatumFurtiCogitatio
  | .fibra .peccatumFurtiLocutio
  | .fibra .peccatumFurtiOpus
  | .fibra .peccatumOmissionisIustitiae
  | .fibra .peccatumIgnorantiaeVincibilis  => ⟨"usurpatioReiAlienaeContraIustitiam"⟩
  | .fibra .peccatumIntemperantiaeFactum   => ⟨"abundantiaConcupiscentiaeTactus"⟩
  | .fibra .peccatumInsensibilitatisFactum => ⟨"defectusDebitaeDelectationis"⟩
  | .fibra .peccatumMendaciiOfficiosiDictum => ⟨"enuntiatioContraMentemOfficiosa"⟩
  | _                                      => ⟨"indifferens"⟩

def ordoDirectusCarrier : CarrierQ71Q73 → OrdoPeccati
  | .fibra .peccatumSuperbiaeConcupitum
  | .fibra .peccatumSacrilegiiCondObiecti  => .inDeum
  | .fibra .peccatumIntemperantiaeFactum
  | .fibra .peccatumInsensibilitatisFactum => .inSeipsum
  | _                                      => .inProximum

def genusReatusCarrier : CarrierQ71Q73 → GenusReatus
  | .fibra .peccatumMendaciiOfficiosiDictum
  | .fibra .peccatumInsensibilitatisFactum => .peccatumVeniale
  | _                                      => .peccatumMortale

def delectatioCarrier : CarrierQ71Q73 → GenusDelectationis
  | .fibra .peccatumIntemperantiaeFactum
  | .fibra .peccatumInsensibilitatisFactum => .carnalis
  | _                                      => .spiritualis

def gradusRecessusCarrier : CarrierQ71Q73 → Nat
  | .fibra .peccatumSuperbiaeConcupitum     => 100
  | .fibra .peccatumSacrilegiiCondObiecti   => 90
  | .fibra .peccatumFurtiOpus               => 70
  | .fibra .peccatumFurtiLocutio            => 68
  | .fibra .peccatumFurtiCogitatio          => 65
  | .fibra .peccatumOmissionisIustitiae     => 70
  | .fibra .peccatumIntemperantiaeFactum    => 50
  | .fibra .peccatumIgnorantiaeVincibilis   => 35
  | .fibra .peccatumInsensibilitatisFactum  => 20
  | .fibra .peccatumMendaciiOfficiosiDictum => 15
  | _                                       => 0

def dignitasObiectiCarrier : CarrierQ71Q73 → Nat
  | .univ .deusActusPurus                      => 100
  | .obiectumCorridor .pactumPretiiProUsuMutui => 60
  | .obiectumCorridor .locutioContraMentem     => 40
  | .univ .panisSubstantia                     => 20
  | _                                          => 10

def estFurtiMotus : CarrierQ71Q73 → Bool
  | .fibra .peccatumFurtiCogitatio
  | .fibra .peccatumFurtiLocutio
  | .fibra .peccatumFurtiOpus => true
  | _ => false

/--
@non_trivial_witness
Canonical `Ω₀`-grounded first-order witness state instantiating
`I_II_Q71_Q73_DeVitiisEtPeccatisState CarrierQ71Q73`.
-/
def witnessState : I_II_Q71_Q73_DeVitiisEtPeccatisState CarrierQ71Q73 where
  ip             := defaultIP
  ontologia      := carrierOntologia
  ordoModalis    := omega0OrdoModalis
  deusActusPurus := .univ .deusActusPurus
  lexAeterna :=
    { estOrdinatioRationis := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
      adBonumCommune       := Ω₀.eucharistia = true
      aCuraCommunitatis    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      promulgatio          := petrusViator.graceAndHabits.synderesis = true
      praecipit            := fun u => estActusBonusSimpliciter (carrierActusCorridor u) }
  numObjections  := canonNumObjections
  numSedContra   := canonNumSedContra
  numResolutions := canonNumResolutions
  disputatioEdge := canonDisputatioEdge

  actusCorridor   := carrierActusCorridor
  habitusCorridor := carrierHabitusCorridor

  -- Q71
  estVirtus        := estVirtusCarrier
  estVitium        := estVitiumCarrier
  estActusVirtutis := estActusVirtutisCarrier
  estActusPeccati  := estActusPeccatiCarrier
  contrariusHabitus := fun v w =>
    match v, w with
    | .fibra .vitiumIntemperantiae,   .fibra .habitusTemperantiaeAcquisitus => True
    | .fibra .vitiumInsensibilitatis, .fibra .habitusTemperantiaeAcquisitus => True
    | .fibra .vitiumIniustitiae,      .fibra .habitusIustitiaeAcquisitus    => True
    | .fibra .vitiumInfidelitatis,    .fibra .habitusCaritatisInfusus       => True
    | _, _ => False
  contrariusActus := fun s b =>
    s = .fibra .peccatumIntemperantiaeFactum ∧ b = .fibra .actusTemperantiaeRectus
  vitiumContraNaturam :=
    { simpliciter  := estVitiumCarrier
      secundumQuid := fun r v =>
        match r with
        | .naturaRationalis            => estVitiumCarrier v
        | .naturaSensitivaParticularis => False }
  congruensNaturae := fun u r =>
    match r with
    | .naturaRationalis            => estVirtusCarrier u
    | .naturaSensitivaParticularis => u = .fibra .vitiumIntemperantiae
  gradusInterPotentiamEtActum := fun u =>
    match u with
    | .fibra .vitiumIntemperantiae | .fibra .vitiumInsensibilitatis
    | .fibra .vitiumIniustitiae | .fibra .vitiumInfidelitatis
    | .fibra .habitusCaritatisInfusus | .fibra .habitusIustitiaeAcquisitus
    | .fibra .habitusTemperantiaeAcquisitus => .habitusMedius
    | .fibra .peccatumSuperbiaeConcupitum | .fibra .peccatumSacrilegiiCondObiecti
    | .fibra .peccatumFurtiCogitatio | .fibra .peccatumFurtiLocutio
    | .fibra .peccatumFurtiOpus | .fibra .peccatumOmissionisIustitiae
    | .fibra .peccatumIntemperantiaeFactum | .fibra .peccatumInsensibilitatisFactum
    | .fibra .peccatumMendaciiOfficiosiDictum | .fibra .peccatumIgnorantiaeVincibilis
    | .fibra .actusDefensionisLicitae | .fibra .actusTemperantiaeRectus => .actusPerfectus
    | _ => .potentiaNuda
  actusVitiiEiusdem := fun a v =>
    (a = .fibra .peccatumIntemperantiaeFactum ∧ v = .fibra .vitiumIntemperantiae) ∨
    (a = .fibra .peccatumFurtiOpus ∧ v = .fibra .vitiumIniustitiae)
  vitiumPeiusActu :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r p =>
        match r with
        | .inActuEtPerfectione => False
        | .inPermanentiDispositione | .inInclinationeAdMalum =>
            estVitiumCarrier p.1 ∧ estActusPeccatiCarrier p.2 }
  genusReatusPeccati := genusReatusCarrier
  simulInSubiectoCumVirtute :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r p =>
        match r with
        | .secundumActum => False
        | .secundumHabitum =>
            (carrierHabitusCorridor p.2).origo = .acquisitusPerActus ∨
            genusReatusCarrier p.1 = .peccatumVeniale }
  destruitVirtutemStatim := fun s w =>
    (carrierHabitusCorridor w).origo = .infususADeo ∧ genusReatusCarrier s = .peccatumMortale
  modalitasCommissionisOmissionis := fun u =>
    match u with
    | .fibra .peccatumOmissionisIustitiae => .omissio
    | _                                   => .commissio
  estActusInteriorVoluntatis  := fun u => u = .fibra .actusInteriorRecusandi
  estActusExteriorCommandatus := fun u => u = .fibra .actusExteriorFurti
  pertinetAdPeccatum := fun a s =>
    match s with
    | .fibra .peccatumOmissionisIustitiae => a = .fibra .actusInteriorRecusandi
    | _ => a = .fibra .actusExteriorFurti ∧ estActusPeccatiCarrier s
  actusPraecedensCausaOmissionis := fun _ _ => False
  formaActusAugustini := fun u =>
    match u with
    | .fibra .peccatumMendaciiOfficiosiDictum | .fibra .peccatumFurtiLocutio => .dictum
    | .fibra .peccatumSuperbiaeConcupitum | .fibra .peccatumFurtiCogitatio   => .concupitum
    | _ => .factum
  contraLegemAeternam := estActusPeccatiCarrier

  -- Q72
  ratioObiectiFormalis        := ratioFormalisCarrier
  differuntSpeciePeccati      := fun s₁ s₂ => ratioFormalisCarrier s₁ ≠ ratioFormalisCarrier s₂
  modusSpecificationisObiecti := fun _ => .perSe
  delectatioPeccati           := delectatioCarrier
  modusCausalitatisSpeciei := fun c =>
    match c with
    | .formalis | .finalis     => .perSe
    | .efficiens | .materialis => .perAccidens
  causaPeccatiInGenere := fun c s =>
    match c with
    | .formalis | .finalis => ratioFormalisCarrier s
    | .materialis =>
        match s with
        | .fibra .peccatumFurtiCogitatio => ⟨"materiaInteriorCogitationis"⟩
        | .fibra .peccatumFurtiOpus      => ⟨"materiaExteriorPecuniae"⟩
        | _                              => ratioFormalisCarrier s
    | .efficiens =>
        match s with
        | .fibra .peccatumFurtiOpus             => ⟨"agensPetrusDeliberans"⟩
        | .fibra .peccatumIgnorantiaeVincibilis => ⟨"agensPaulusErrans"⟩
        | _                                     => ratioFormalisCarrier s
  distinctioRationumCausae :=
    { idemRe := fun a b => a = b
      differensRatione := fun a b => a ≠ b }
  violatOrdinemProximumDirecte := fun s o =>
    estActusPeccatiCarrier s ∧ ordoDirectusCarrier s = o
  distinctioViolationisLegisEtOrdinis :=
    { idemRe := fun _ _ => Ω₀.eucharistia = true
      differensRatione := fun x y => x ≠ y }
  avertitAFineUltimoCaritatis := fun s => genusReatusCarrier s = .peccatumMortale
  reparabilitasPrincipiiInterni := fun s =>
    match genusReatusCarrier s with
    | .peccatumMortale => .irreparabileAbIntrinseco
    | .peccatumVeniale => .reparabileSalvoPrincipio
  reatusPoenaeDeGenere := fun g =>
    match g with
    | .peccatumMortale => .poenaAeterna
    | .peccatumVeniale => .poenaTemporalis
  ordoDifferentiaeMortalisVenialis := fun a =>
    match a with
    | .exDeordinationeCircaFinem => .differentiaConstitutiva
    | .exReatuPoenae             => .differentiaConsequens
  commissioEtOmissioDifferunt :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r p =>
        match r with
        | .materialiter => estActusPeccatiCarrier p.1 ∧ estActusPeccatiCarrier p.2
        | .formaliter   => ratioFormalisCarrier p.1 ≠ ratioFormalisCarrier p.2 }
  gradusProcessusPeccati := fun s =>
    match s with
    | .fibra .peccatumFurtiCogitatio | .fibra .peccatumSuperbiaeConcupitum    => .cogitatio
    | .fibra .peccatumFurtiLocutio   | .fibra .peccatumMendaciiOfficiosiDictum => .locutio
    | _ => .opus
  idemMotusPeccati := fun s₁ s₂ => estFurtiMotus s₁ = true ∧ estFurtiMotus s₂ = true
  processusDiversificatSpeciem :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r p =>
        match r with
        | .gradusUniusMotus   => estFurtiMotus p.1 = true ∧ estFurtiMotus p.2 = true
        | .speciesIndependens => False }
  deviatioAMedioVirtutis := fun s =>
    match s with
    | .fibra .peccatumIntemperantiaeFactum | .fibra .peccatumFurtiOpus => some .abundantia
    | .fibra .peccatumInsensibilitatisFactum => some .defectus
    | _ => none
  mediumVirtutisOppositae := fun s =>
    match s with
    | .fibra .peccatumFurtiCogitatio | .fibra .peccatumFurtiLocutio
    | .fibra .peccatumFurtiOpus | .fibra .peccatumOmissionisIustitiae
    | .fibra .peccatumIgnorantiaeVincibilis => .mediumRei
    | _ => .mediumRationis
  modusCircumstantiaePeccati := fun s =>
    match s with
    | .fibra .peccatumSacrilegiiCondObiecti => .inCondicioneObiecti
    | _                                     => .mereAccidens
  additNovamRepugnantiamRationi := fun s =>
    s = .fibra .peccatumSacrilegiiCondObiecti

  -- Q73
  connexioCumOmniPeccato := fun _ => False
  bonumCommutabileAppetitum := fun s => (carrierActusCorridor s).obiectumExterius
  gradusRecessusARatione := gradusRecessusCarrier
  graviusPeccatumCeterisParibus := fun s₁ s₂ =>
    gradusRecessusCarrier s₁ > gradusRecessusCarrier s₂
  dignitasObiectiMoralis := dignitasObiectiCarrier
  virtusDirecteOpposita := fun s =>
    match s with
    | .fibra .peccatumSuperbiaeConcupitum | .fibra .peccatumSacrilegiiCondObiecti =>
        .fibra .habitusCaritatisInfusus
    | .fibra .peccatumIntemperantiaeFactum | .fibra .peccatumInsensibilitatisFactum =>
        .fibra .habitusTemperantiaeAcquisitus
    | _ => .fibra .habitusIustitiaeAcquisitus
  ordoVirtutisDirecteOppositae := fun s =>
    match s with
    | .fibra .peccatumSuperbiaeConcupitum | .fibra .peccatumSacrilegiiCondObiecti =>
        .virtusTheologica
    | _ => .virtusMoralisVelIntellectualis
  gravitasSecundumVirtutemOppositam := fun c => c = .perSe
  carnaleGraviusSpirituali :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r p =>
        match r with
        | .culpa              => False
        | .turpitudoEtInfamia =>
            delectatioCarrier p.1 = .carnalis ∧ delectatioCarrier p.2 = .spiritualis }
  origoVoluntariaPeccati := fun s =>
    match s with
    | .fibra .peccatumIgnorantiaeVincibilis => .exIgnorantia
    | .fibra .peccatumIntemperantiaeFactum  => .exInfirmitate
    | _                                     => .exCertaMalitia
  ceterisParibusVoluntarium := fun s₁ s₂ =>
    (s₁ = .fibra .peccatumFurtiOpus ∧ s₂ = .fibra .peccatumIntemperantiaeFactum) ∨
    (s₁ = .fibra .peccatumIntemperantiaeFactum ∧ s₂ = .fibra .peccatumIgnorantiaeVincibilis)
  mutatioVoluntariiAggravat := fun m => m = .augetVoluntarium
  circumstantiaAggravatModis := fun s m =>
    match m with
    | .mutatSpeciem             => s = .fibra .peccatumSacrilegiiCondObiecti
    | .multiplicatEandemSpeciem => s = .fibra .peccatumFurtiOpus
    | .augetDeordinationem      => s = .fibra .peccatumSuperbiaeConcupitum
  estNocumentum := fun u =>
    match u with
    | .fibra (.nocumentum _) => True
    | _ => False
  relatioNocumentiDe := fun n _ =>
    match n with
    | .fibra (.nocumentum r) => r
    | _ => .necPraevisumNecIntentumPerAccidens
  intentioNocumenti := fun _ n => n = .fibra (.nocumentum .praevisumEtIntentum)
  nocumentumImprovPerSe :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r p =>
        match r with
        | .directe =>
            p.1 = .fibra (.nocumentum .praevisumEtIntentum) ∨
            p.1 = .fibra (.nocumentum .praevisumNonIntentum)
        | .indirecte =>
            p.1 = .fibra (.nocumentum .necPraevisumNecIntentumPerSe) }
  personaOffensaPeccati := fun s =>
    match s with
    | .fibra .peccatumSuperbiaeConcupitum
    | .fibra .peccatumSacrilegiiCondObiecti => .univ .deusActusPurus
    | _                                     => .univ (.homo paulusViator)
  dignitasPersonae := fun p =>
    match p with
    | .univ .deusActusPurus => 100
    | _                     => 10
  relatioIustitiaeOffensae :=
    { ipsaResIusta := estActusPeccatiCarrier
      ratioIuris   := fun l _ => l = .univ .deusActusPurus
      species      := fun _ => .iusNaturale
      estAlteritas := fun _ => petrusViator ≠ paulusViator }
  personaPeccans := fun p s =>
    (p = .univ (.homo petrusViator) ∧ s = .fibra .peccatumSuperbiaeConcupitum) ∨
    (p = .univ (.homo paulusViator) ∧ s = .fibra .peccatumIntemperantiaeFactum)
  exDeliberationePeccans := fun s =>
    s = .fibra .peccatumSuperbiaeConcupitum
  ratioAggravationisPersonae := fun s _ =>
    s = .fibra .peccatumSuperbiaeConcupitum ∧ petrusViator.characters.orders = some .presbyter
  personaPeccansAggravat :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r p =>
        match r with
        | .exDeliberatione        => p.2 = .fibra .peccatumSuperbiaeConcupitum
        | .exSubreptionePassionis => False }

private theorem delectatio_of_ratio (s : CarrierQ71Q73) :
    delectatioCarrier s =
      if ratioFormalisCarrier s == ⟨"abundantiaConcupiscentiaeTactus"⟩ ||
         ratioFormalisCarrier s == ⟨"defectusDebitaeDelectationis"⟩
      then .carnalis else .spiritualis := by
  cases s with
  | fibra f => cases f <;> dsimp [delectatioCarrier, ratioFormalisCarrier]
  | _ => dsimp [delectatioCarrier, ratioFormalisCarrier]

private theorem ordo_of_ratio (s : CarrierQ71Q73) :
    ordoDirectusCarrier s =
      if ratioFormalisCarrier s == ⟨"contemptusRegulaeDivinae"⟩ ||
         ratioFormalisCarrier s == ⟨"violatioReiSacrae"⟩
      then .inDeum
      else if ratioFormalisCarrier s == ⟨"abundantiaConcupiscentiaeTactus"⟩ ||
              ratioFormalisCarrier s == ⟨"defectusDebitaeDelectationis"⟩
      then .inSeipsum
      else .inProximum := by
  cases s with
  | fibra f => cases f <;> dsimp [ordoDirectusCarrier, ratioFormalisCarrier]
  | _ => dsimp [ordoDirectusCarrier, ratioFormalisCarrier]

private theorem ratio_of_furti_motus (s : CarrierQ71Q73) (h : estFurtiMotus s = true) :
    ratioFormalisCarrier s = ⟨"usurpatioReiAlienaeContraIustitiam"⟩ := by
  cases s with
  | fibra f =>
      cases f <;> first | exact rfl | exact Bool.noConfusion h
  | _ => exact Bool.noConfusion h

/-- Verification of Question 71 (`I-II.q71.a1` – `I-II.q71.a6`) over `witnessState`. -/
theorem witness_satisfies_q71 : RespondeoBodyQ71 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q71.a1
    intro _
    refine ⟨?_, ?_, ?_⟩
    · intro v hv
      cases v with
      | fibra f =>
          cases f with
          | vitiumIntemperantiae =>
              exact ⟨id, rfl, .fibra .habitusTemperantiaeAcquisitus, trivial, trivial⟩
          | vitiumInsensibilitatis =>
              exact ⟨id, rfl, .fibra .habitusTemperantiaeAcquisitus, trivial, trivial⟩
          | vitiumIniustitiae =>
              exact ⟨id, rfl, .fibra .habitusIustitiaeAcquisitus, trivial, trivial⟩
          | vitiumInfidelitatis =>
              exact ⟨id, rfl, .fibra .habitusCaritatisInfusus, trivial, trivial⟩
          | _ => exact False.elim hv
      | _ => exact False.elim hv
    · intro s hs
      cases s with
      | fibra f =>
          cases f <;> first | exact False.elim hs | exact ⟨⟨rfl, Or.inl rfl⟩, id⟩
      | _ => exact False.elim hs
    · exact ⟨.fibra .vitiumIntemperantiae, .fibra .habitusTemperantiaeAcquisitus,
             .fibra .peccatumIntemperantiaeFactum, .fibra .actusTemperantiaeRectus,
             trivial, trivial, trivial, trivial, trivial, ⟨rfl, rfl⟩,
             ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩⟩
  · -- q71.a2
    intro _
    refine ⟨fun _ hw => hw, fun v hv => ⟨hv, hv, ?_, id⟩,
      ⟨.fibra .vitiumIntemperantiae, trivial, trivial, id, rfl⟩⟩
    intro hV
    cases v with
    | fibra f =>
        cases f <;> first | exact False.elim hv | exact False.elim hV
    | _ => exact False.elim hv
  · -- q71.a3
    intro _
    refine ⟨?_, ?_,
      ⟨.fibra .vitiumIntemperantiae, .fibra .peccatumIntemperantiaeFactum,
        trivial, trivial, Or.inl ⟨rfl, rfl⟩⟩,
      fun v a hv ha _ => ⟨id, id, ⟨hv, ha⟩, ⟨hv, ha⟩⟩⟩
    · intro v hv
      cases v with
      | fibra f => cases f <;> first | exact False.elim hv | rfl
      | _ => exact False.elim hv
    · intro a ha
      cases a with
      | fibra f => cases f <;> first | exact False.elim ha | rfl
      | _ => exact False.elim ha
  · -- q71.a4
    intro _
    refine ⟨fun s w _ hw => ⟨id, id, ?_, ?_⟩,
      ⟨.fibra .habitusIustitiaeAcquisitus, .fibra .habitusCaritatisInfusus,
       .fibra .peccatumSuperbiaeConcupitum, .fibra .peccatumMendaciiOfficiosiDictum,
       trivial, ⟨rfl, rfl⟩, trivial, rfl, trivial, rfl, trivial, rfl⟩⟩
    · intro hAcq
      exact ⟨Or.inl hAcq, Or.inl hAcq, fun ⟨hI, _⟩ => by
        change (carrierHabitusCorridor w).origo = .acquisitusPerActus at hAcq
        rw [hAcq] at hI; cases hI⟩
    · intro hInf
      have hPerf : estVirtusPerfectaSimpliciter (carrierHabitusCorridor w) := by
        cases w with
        | fibra f =>
            cases f with
            | habitusCaritatisInfusus      => exact ⟨rfl, rfl⟩
            | habitusIustitiaeAcquisitus   => exact nomatch hInf
            | habitusTemperantiaeAcquisitus => exact nomatch hInf
            | _                            => exact False.elim hw
        | _ => exact False.elim hw
      refine ⟨hPerf, fun hMort => ⟨⟨hInf, hMort⟩, ?_⟩, fun hVen => ⟨Or.inr hVen, Or.inr hVen, ?_⟩⟩
      · rintro (hA | hV)
        · change (carrierHabitusCorridor w).origo = .infususADeo at hInf
          rw [hInf] at hA; cases hA
        · change genusReatusCarrier s = .peccatumMortale at hMort
          rw [hMort] at hV; cases hV
      · rintro ⟨_, hM⟩
        change genusReatusCarrier s = .peccatumVeniale at hVen
        rw [hVen] at hM; cases hM
  · -- q71.a5
    intro _
    refine ⟨fun s hs => ⟨?_, ?_, ?_⟩,
      ⟨.fibra .peccatumOmissionisIustitiae, trivial, rfl,
       fun e he hP => by subst he; cases hP⟩⟩
    · cases s with
      | fibra f => cases f <;> first | exact False.elim hs | rfl
      | _ => exact False.elim hs
    · intro hCom
      cases s with
      | fibra f =>
          cases f with
          | peccatumOmissionisIustitiae => exact nomatch hCom
          | _ =>
              first
              | exact False.elim hs
              | exact ⟨.fibra .actusExteriorFurti, ⟨rfl, hs⟩, Or.inr rfl⟩
      | _ => exact False.elim hs
    · intro hOm
      cases s with
      | fibra f =>
          cases f with
          | peccatumOmissionisIustitiae =>
              exact Or.inl ⟨.fibra .actusInteriorRecusandi, rfl, rfl⟩
          | _ => exact nomatch hOm
      | _ => exact False.elim hs
  · -- q71.a6
    intro _
    refine ⟨⟨rfl, rfl, rfl, rfl⟩, fun s hs => ⟨?_, hs, ?_⟩,
      ⟨.fibra .peccatumMendaciiOfficiosiDictum, .fibra .peccatumFurtiOpus,
       .fibra .peccatumSuperbiaeConcupitum,
       trivial, rfl, trivial, rfl, trivial, rfl⟩,
      ⟨rfl, rfl, rfl, rfl⟩, id⟩
    · cases s with
      | fibra f => cases f <;> first | exact False.elim hs | rfl
      | _ => exact False.elim hs
    · intro hBon
      cases s with
      | fibra f =>
          cases f <;> first | exact False.elim hs | exact hBon.2.1 rfl
      | _ => exact False.elim hs

/-- Verification of Question 72 (`I-II.q72.a1` – `I-II.q72.a9`) over `witnessState`. -/
theorem witness_satisfies_q72 : RespondeoBodyQ72 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q72.a1
    intro _
    exact ⟨fun _ _ => rfl, fun _ _ _ _ => Iff.rfl,
      ⟨.fibra .peccatumSuperbiaeConcupitum, .fibra .peccatumFurtiOpus,
       trivial, trivial, (by dsimp only [witnessState]; decide)⟩⟩
  · -- q72.a2
    intro _
    refine ⟨fun s _ => ?_, fun s₁ s₂ _ _ hNe hEq => ?_,
      ⟨.fibra .peccatumSuperbiaeConcupitum, .fibra .peccatumIntemperantiaeFactum,
       trivial, rfl, trivial, rfl⟩⟩
    · dsimp only [witnessState]
      cases delectatioCarrier s with
      | spiritualis => exact Or.inl rfl
      | carnalis    => exact Or.inr rfl
    · dsimp only [witnessState] at hNe hEq
      rw [delectatio_of_ratio s₁, delectatio_of_ratio s₂, hEq] at hNe
      exact hNe rfl
  · -- q72.a3
    intro _
    refine ⟨rfl, rfl, rfl, rfl, fun _ _ _ _ => ⟨id, id⟩, ?_, ?_⟩
    · intro hAll
      exact hAll (.fibra .peccatumFurtiCogitatio) (.fibra .peccatumFurtiOpus)
        trivial trivial (by dsimp only [witnessState]; decide) rfl
    · intro hAll
      exact hAll (.fibra .peccatumFurtiOpus) (.fibra .peccatumIgnorantiaeVincibilis)
        trivial trivial (by dsimp only [witnessState]; decide) rfl
  · -- q72.a4
    intro _
    refine ⟨rfl, fun h => AspectusViolationis.noConfusion h,
      fun s₁ s₂ o₁ o₂ _ _ ⟨_, ho₁⟩ ⟨_, ho₂⟩ hNe => ?_,
      ⟨.fibra .peccatumSuperbiaeConcupitum, .fibra .peccatumIntemperantiaeFactum,
       .fibra .peccatumFurtiOpus,
       trivial, trivial, ⟨trivial, rfl⟩,
       trivial, trivial, ⟨trivial, rfl⟩,
       trivial, trivial, ⟨trivial, rfl⟩⟩⟩
    subst ho₁; subst ho₂
    dsimp only [witnessState]
    intro hEqR
    rw [ordo_of_ratio s₁, ordo_of_ratio s₂, hEqR] at hNe
    exact hNe rfl
  · -- q72.a5
    intro _
    refine ⟨rfl, rfl, rfl, rfl, fun s _ => ⟨Iff.rfl, ?_, ?_⟩,
      ⟨.fibra .peccatumSuperbiaeConcupitum, .fibra .peccatumMendaciiOfficiosiDictum,
       trivial, ⟨rfl, Or.inl rfl⟩, rfl,
       trivial, ⟨rfl, Or.inl rfl⟩, rfl⟩⟩
    · intro hM
      dsimp only [witnessState] at hM ⊢
      rw [hM]
    · intro hV
      dsimp only [witnessState] at hV ⊢
      rw [hV]
      exact ⟨fun h => GenusReatus.noConfusion h, rfl⟩
  · -- q72.a6
    intro _
    refine ⟨⟨.fibra .peccatumFurtiOpus, .fibra .peccatumOmissionisIustitiae,
      trivial, trivial, rfl, rfl, rfl⟩, ?_⟩
    intro sCom sOm hC hO _ _ hEqR
    exact ⟨id, ⟨hC, hO⟩, fun hNe => hNe hEqR, fun hNe => hNe hEqR⟩
  · -- q72.a7
    intro _
    refine ⟨⟨.fibra .peccatumFurtiCogitatio, .fibra .peccatumFurtiLocutio,
      .fibra .peccatumFurtiOpus,
      trivial, rfl, trivial, rfl, trivial, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩, ?_⟩
    intro s₁ s₂ _ _ hMot _
    rcases hMot with ⟨hM1, hM2⟩
    exact ⟨id, ⟨hM1, hM2⟩, id,
      fun hNe => hNe ((ratio_of_furti_motus s₁ hM1).trans (ratio_of_furti_motus s₂ hM2).symm)⟩
  · -- q72.a8
    intro _
    refine ⟨fun s₁ s₂ _ _ hAb hDef => ?_,
      ⟨.fibra .peccatumIntemperantiaeFactum, .fibra .peccatumInsensibilitatisFactum,
       .fibra .peccatumFurtiOpus,
       trivial, rfl, rfl, trivial, rfl, rfl, trivial, rfl⟩⟩
    have hs₂ : s₂ = .fibra .peccatumInsensibilitatisFactum := by
      cases s₂ with
      | fibra f₂ =>
          cases f₂ with
          | peccatumInsensibilitatisFactum => rfl
          | _ => exact nomatch hDef
      | _ => exact nomatch hDef
    subst hs₂
    cases s₁ with
    | fibra f₁ =>
        cases f₁ with
        | peccatumIntemperantiaeFactum => change ratioFormalisCarrier _ ≠ ratioFormalisCarrier _; decide
        | peccatumFurtiOpus            => change ratioFormalisCarrier _ ≠ ratioFormalisCarrier _; decide
        | _                            => exact nomatch hAb
    | _ => exact nomatch hAb
  · -- q72.a9
    intro _
    refine ⟨fun s hs => ⟨?_, ?_⟩,
      ⟨.fibra .peccatumFurtiOpus, .fibra .peccatumSacrilegiiCondObiecti,
       trivial, rfl, trivial, rfl, (by change ratioFormalisCarrier _ ≠ ratioFormalisCarrier _; decide)⟩⟩
    · cases s with
      | fibra _ => trivial
      | _ => exact False.elim hs
    · cases s with
      | fibra f =>
          cases f <;>
            first
            | exact ⟨fun _ => rfl, fun _ => rfl⟩
            | exact ⟨fun h => (nomatch h), fun h => (nomatch h)⟩
      | _ => exact False.elim hs

/-- Verification of Question 73 (`I-II.q73.a1` – `I-II.q73.a10`) over `witnessState`. -/
theorem witness_satisfies_q73 : RespondeoBodyQ73 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q73.a1
    intro _
    exact ⟨fun _ _ => id,
      ⟨.fibra .peccatumFurtiOpus, .fibra .peccatumIntemperantiaeFactum,
       trivial, trivial, (by dsimp only [witnessState]; decide)⟩,
      fun _ _ hM => hM⟩
  · -- q73.a2
    intro _
    exact ⟨fun _ _ _ _ => Iff.rfl,
      ⟨.fibra .peccatumSuperbiaeConcupitum, .fibra .peccatumMendaciiOfficiosiDictum,
       trivial, trivial, (by dsimp only [witnessState, gradusRecessusCarrier]; decide)⟩⟩
  · -- q73.a3
    intro _
    exact ⟨.fibra .peccatumSuperbiaeConcupitum, .fibra .peccatumIntemperantiaeFactum,
      trivial, trivial,
      (by dsimp only [witnessState, carrierActusCorridor, dignitasObiectiCarrier]; decide),
      (by dsimp only [witnessState, gradusRecessusCarrier]; decide)⟩
  · -- q73.a4
    intro _
    refine ⟨rfl, fun h => CausalitasModus.noConfusion h, fun s _ => ?_,
      ⟨.fibra .peccatumSuperbiaeConcupitum, .fibra .peccatumFurtiOpus,
       trivial, rfl, trivial, rfl,
       (by dsimp only [witnessState, gradusRecessusCarrier]; decide)⟩⟩
    cases s with
    | fibra f => cases f <;> trivial
    | _ => trivial
  · -- q73.a5
    intro _
    exact ⟨⟨.fibra .peccatumSuperbiaeConcupitum, .fibra .peccatumIntemperantiaeFactum,
      trivial, rfl, trivial, rfl,
      (by dsimp only [witnessState, gradusRecessusCarrier]; decide)⟩,
      fun _ _ _ hDCa _ hDSp => ⟨id, id, ⟨hDCa, hDSp⟩⟩⟩
  · -- q73.a6
    intro _
    refine ⟨rfl, fun h => ModificatioVoluntarii.noConfusion h,
      fun s₁ s₂ _ _ hCP => ?_,
      ⟨.fibra .peccatumFurtiOpus, .fibra .peccatumIntemperantiaeFactum,
       .fibra .peccatumIgnorantiaeVincibilis,
       trivial, rfl, trivial, rfl, trivial, rfl,
       Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩⟩⟩
    rcases hCP with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · refine ⟨?_, fun ⟨h, _⟩ => (nomatch h)⟩
      intro _
      change gradusRecessusCarrier _ > gradusRecessusCarrier _
      decide
    · refine ⟨fun ⟨h, _⟩ => (nomatch h), ?_⟩
      intro _
      change gradusRecessusCarrier _ > gradusRecessusCarrier _
      decide
  · -- q73.a7
    intro _
    refine ⟨fun s hs => ?_,
      ⟨.fibra .peccatumSacrilegiiCondObiecti, .fibra .peccatumFurtiOpus,
       .fibra .peccatumSuperbiaeConcupitum,
       trivial, rfl, trivial, rfl, trivial, rfl⟩⟩
    cases s with
    | fibra f =>
        cases f <;>
          first
          | exact ⟨fun _ => rfl, fun _ => rfl⟩
          | exact ⟨fun h => (nomatch h), fun h => (nomatch h)⟩
    | _ => exact False.elim hs
  · -- q73.a8
    intro _
    refine ⟨⟨.fibra (.nocumentum .praevisumEtIntentum),
      .fibra (.nocumentum .praevisumNonIntentum),
      .fibra (.nocumentum .necPraevisumNecIntentumPerSe),
      .fibra (.nocumentum .necPraevisumNecIntentumPerAccidens),
      .fibra .peccatumFurtiOpus,
      trivial, trivial, rfl, trivial, rfl, trivial, rfl, trivial, rfl⟩, ?_⟩
    intro n s hn _
    cases n with
    | fibra f =>
        cases f with
        | nocumentum rel =>
            dsimp only [witnessState]
            refine ⟨fun hr => by rw [hr], fun hr => ?_, fun hr => ⟨id, by rw [hr]⟩, fun hr => ⟨id, ?_, ?_⟩⟩
            · rcases hr with hr | hr
              · exact Or.inl (by rw [hr])
              · exact Or.inr (by rw [hr])
            · rw [hr]; rintro (h | h) <;> cases h
            · rw [hr]; intro h; cases h
        | _ => exact False.elim hn
    | univ _ | obiectumCorridor _ | finisCorridor _ =>
        exact False.elim hn
  · -- q73.a9
    intro _
    exact ⟨rfl, fun _ hs => ⟨hs, omega0_non_trivial_agents⟩,
      ⟨.fibra .peccatumSuperbiaeConcupitum, .fibra .peccatumFurtiOpus,
       trivial, rfl, trivial,
       (by dsimp only [witnessState]; decide),
       (by dsimp only [witnessState]; decide),
       (by dsimp only [witnessState, gradusRecessusCarrier]; decide)⟩⟩
  · -- q73.a10
    intro _
    refine ⟨⟨.univ (.homo petrusViator), .fibra .peccatumSuperbiaeConcupitum,
      .univ (.homo paulusViator), .fibra .peccatumIntemperantiaeFactum,
      Or.inl ⟨rfl, rfl⟩, rfl, Or.inr ⟨rfl, rfl⟩,
      (by dsimp only [witnessState]; decide), id⟩, ?_⟩
    intro p s _
    exact ⟨id,
      fun hD => ⟨hD, ⟨hD, rfl⟩, ⟨hD, rfl⟩, ⟨hD, rfl⟩⟩,
      fun _ => id⟩

/-- Soundness proof for `witnessState` against `RespondeoBody` across all 25 articles. -/
theorem witness_satisfies_body : RespondeoBody witnessState :=
  ⟨defaultIP_all_hold,
   ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ _ _ => rfl⟩,
   witness_satisfies_q71, witness_satisfies_q72, witness_satisfies_q73⟩

end FormalSumma.Models.I_II_Q71_Q73_DeVitiisEtPeccatisModel
