import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.CorridorProjection
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q123_Q127_DeFortitudine

/-!
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusCardinalis", "Fortitudo", "Timor", "Audacia", "Sustinere", "Aggredi", "Martyrium", "Caritas", "Fides", "Intimiditas", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "BonumCommune", "Beatitudo", "Habitus", "Habitualiter", "Imperium", "Ratio", "Simpliciter", "SecundumSe", "Vitium", "Iustitia", "Esse", "Essentia", "Motus", "Persona"]
@english_summary "Concrete Ω₀-grounded first-order witness model for ST II-II, qq. 123–127 (De Fortitudine, Martyrio, Timore, Intimiditate, et Audacia), instantiating witnessState over CarrierFortitudinis via omega0Ontologia, omega0OrdoModalis, petrusViator, paulusViator, CorridorProjection, and defaultIP across all 25 articles and the total negatively-guarded Disputatio table."
-/
namespace FormalSumma.Models.II_II_Q123_Q127_DeFortitudineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Models.CorridorProjection
open FormalSumma.ImplicitPremises.II_II_Q123_Q127_DeFortitudine
open FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine

/-- Canonical Thomistic universe `Ω₀` instantiating the fortitude domain. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Accidental habits, courageous/vicious acts, passions, and ends inhering in `Ω₀` rational agents. -/
inductive FibraFortitudinis where
  | habitusFortitudoInfusaPetri
  | habitusFortitudoAcquisitaPauli
  | habitusIustitiaCardinalisPauli
  | habitusCaritasImperansPetri
  | actusSustinendiBellicusPetri
  | actusAggrediendiModeratusPetri
  | actusPericuliPrivatiPetri
  | actusMartyriiConsummatusPetri
  | passioConfessorisSineMortePetri
  | actusTransgressionisExMetuPauli
  | actusTimorisVenialisPauli
  | actusExMetuTollenteRationemPauli
  | actusIntimiditatisSuperbaePauli
  | actusFiduciaeSpeiPetri
  | actusAudaciaeExcessivaePauli
  | operatioRepentinaPetri
  | operatioPraemeditataPetri
  | periculumMortisGrave
  | malumCorporaleMinus
  | finisProximusBonumHabitus
  | passioIraeModeratae
  | passioIraeImmoderatae
  | passioTimorisOrdinati
  | passioTimorisMortalis
  | passioTimorisVenialis
  | passioTimorisTollensRationem
  | passioAudaciaeSecundumSe
  deriving DecidableEq, Repr

/-- First-order carrier extending `EntitasUniversi` with accidental fortitude, martyrdom, and passion fibers. -/
inductive CarrierFortitudinis where
  | univ (e : EntitasUniversi)
  | fibra (f : FibraFortitudinis)
  deriving DecidableEq, Repr

/-- Projection onto `EntitasUniversi` preserving all six ontological grades of `omega0Ontologia`. -/
def toEntitasUniversi : CarrierFortitudinis → EntitasUniversi
  | .univ e  => e
  | .fibra _ => .habitusQualitasInhaerens

/-- Canonical `OntologiaPrima` over `CarrierFortitudinis` induced directly by `omega0Ontologia`. -/
def carrierOntologia : OntologiaPrima CarrierFortitudinis where
  gradus                 := fun x => omega0Ontologia.gradus (toEntitasUniversi x)
  esseIdemCumEssentia    := fun x => omega0Ontologia.esseIdemCumEssentia (toEntitasUniversi x)
  habetPotentiamPass     := fun x => omega0Ontologia.habetPotentiamPass (toEntitasUniversi x)
  materiaPrima           := fun x => omega0Ontologia.materiaPrima (toEntitasUniversi x)
  formaSubstantialis     := fun x => omega0Ontologia.formaSubstantialis (toEntitasUniversi x)
  aptitudoAdSubiectum    := fun x => omega0Ontologia.aptitudoAdSubiectum (toEntitasUniversi x)
  inhaerentiaActualis    := fun x => omega0Ontologia.inhaerentiaActualis (toEntitasUniversi x)
  actusPurus_simplicitas := fun x hx => omega0Ontologia.actusPurus_simplicitas (toEntitasUniversi x) hx
  accidens_aptitudo      := fun x hx => omega0Ontologia.accidens_aptitudo (toEntitasUniversi x) hx
  inhaerens_actualis     := fun x hx => omega0Ontologia.inhaerens_actualis (toEntitasUniversi x) hx
  species_sine_subiecto  := fun x hx => omega0Ontologia.species_sine_subiecto (toEntitasUniversi x) hx

/-- Civic state of `paulusViator` after acquiring civic virtue without infused charity. -/
def paulusCivicusSineCaritate : RationalAgentState := stepActus paulusViator true false

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) has domain cardinality `|agents| > 1` witnessed by distinct rational
agents `petrusViator ≠ paulusViator`, distinct ontological grades in `omega0Ontologia`, and
cross-treatise `CorridorProjection` separation.
-/
theorem witness_distinct_agents : petrusViator ≠ paulusViator := omega0_non_trivial_agents

theorem witness_domain_card_gt_one : witnessUniverse.agents.length > 1 := by decide

theorem witness_corridor_non_trivial :
    estVirtusPerfectaSimpliciter omega0HabitusCaritas ∧
    estVirtusImperfectaSecundumQuid omega0HabitusIustitiaAcquisitaSineCaritate ∧
    ¬ estVirtusPerfectaSimpliciter omega0HabitusIustitiaAcquisitaSineCaritate :=
  ⟨omega0_corridor_separation.2.2.2.2.1,
   omega0_corridor_separation.2.2.2.2.2.1,
   omega0_corridor_separation.2.2.2.2.2.2.1⟩

/-- Canonical cardinal-virtue ranking *simpliciter*: prudence < justice < fortitude < temperance. -/
private def canonicalOrdo : CardinalVirtue → Nat
  | .prudentia   => 1
  | .iustitia    => 2
  | .fortitudo   => 3
  | .temperantia => 4

/-- Canonical divine law instance over `CarrierFortitudinis` grounded in `Ω₀`. -/
private def canonicalLexDivina : Lex CarrierFortitudinis where
  estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  adBonumCommune       := petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  aCuraCommunitatis    := petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true
  promulgatio          := petrusViator.graceAndHabits.synderesis = true ∧ paulusViator.graceAndHabits.synderesis = true
  praecipit            := fun a =>
    a = .fibra .actusSustinendiBellicusPetri ∨ a = .fibra .actusMartyriiConsummatusPetri

private def modelEstHabitusFortitudinis : CarrierFortitudinis → Prop
  | .fibra .habitusFortitudoInfusaPetri
  | .fibra .habitusFortitudoAcquisitaPauli => True
  | _                                      => False

private def modelEstActusFortitudinis : CarrierFortitudinis → Prop
  | .fibra .actusSustinendiBellicusPetri
  | .fibra .actusAggrediendiModeratusPetri => True
  | _                                      => False

/--
@non_trivial_witness
Concrete `II_II_Q123_Q127_DeFortitudineState CarrierFortitudinis` grounded in `Ω₀`, `petrusViator`,
`paulusViator`, `omega0Ontologia`, `omega0OrdoModalis`, `CorridorProjection`, and `defaultIP`.
-/
def witnessState : II_II_Q123_Q127_DeFortitudineState CarrierFortitudinis where
  ip          := defaultIP
  ontologia   := carrierOntologia
  ordoModalis := omega0OrdoModalis
  lexDivina   := canonicalLexDivina
  regestum    := RegestumLogicum.S3_ACTION_LAW_VIRTUE

  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  numResponsiones := canonNumResponsiones
  disputatioEdge  := canonDisputatioEdge
  directRespondeo := canonDirectRespondeo

  habitusFortitudinisInfusus    := .fibra .habitusFortitudoInfusaPetri
  habitusFortitudinisAcquisitus := .fibra .habitusFortitudoAcquisitaPauli
  habitusIustitiaeCardinalis    := .fibra .habitusIustitiaCardinalisPauli
  habitusCaritatisImperans      := .fibra .habitusCaritasImperansPetri
  estHabitusFortitudinis        := modelEstHabitusFortitudinis
  habitusCorridor := fun h =>
    match h with
    | .fibra .habitusFortitudoAcquisitaPauli =>
      { subiectum       := .univ (.homo paulusCivicusSineCaritate)
        facultas        := .appetitusIrascibilis
        ratioFormalis   := ⟨"firmitasContraPericulaMortis"⟩
        origo           := omega0HabitusIustitiaAcquisitaSineCaritate.origo
        medium          := .mediumRationis
        habetCaritatem  := omega0HabitusIustitiaAcquisitaSineCaritate.habetCaritatem
        habetPrudentiam := omega0HabitusIustitiaAcquisitaSineCaritate.habetPrudentiam }
    | .fibra .habitusIustitiaCardinalisPauli =>
      { subiectum       := .univ (.homo omega0HabitusIustitiaAcquisitaSineCaritate.subiectum)
        facultas        := .voluntas
        ratioFormalis   := omega0HabitusIustitiaAcquisitaSineCaritate.ratioFormalis
        origo           := omega0HabitusIustitiaAcquisitaSineCaritate.origo
        medium          := omega0HabitusIustitiaAcquisitaSineCaritate.medium
        habetCaritatem  := omega0HabitusIustitiaAcquisitaSineCaritate.habetCaritatem
        habetPrudentiam := omega0HabitusIustitiaAcquisitaSineCaritate.habetPrudentiam }
    | .fibra .habitusCaritasImperansPetri =>
      { subiectum       := .univ (.homo omega0HabitusCaritas.subiectum)
        facultas        := .voluntas
        ratioFormalis   := omega0HabitusCaritas.ratioFormalis
        origo           := omega0HabitusCaritas.origo
        medium          := omega0HabitusCaritas.medium
        habetCaritatem  := omega0HabitusCaritas.habetCaritatem
        habetPrudentiam := omega0HabitusCaritas.habetPrudentiam }
    | _ =>
      { subiectum       := .univ (.homo omega0HabitusCaritas.subiectum)
        facultas        := .appetitusIrascibilis
        ratioFormalis   := ⟨"firmitasContraPericulaMortis"⟩
        origo           := omega0HabitusCaritas.origo
        medium          := .mediumRationis
        habetCaritatem  := omega0HabitusCaritas.habetCaritatem
        habetPrudentiam := omega0HabitusCaritas.habetPrudentiam }

  actusSustinendiBellicus     := .fibra .actusSustinendiBellicusPetri
  actusAggrediendiModeratus   := .fibra .actusAggrediendiModeratusPetri
  actusMartyriiConsummatus    := .fibra .actusMartyriiConsummatusPetri
  passioConfessorisSineMorte  := .fibra .passioConfessorisSineMortePetri
  actusTransgressionisExMetu  := .fibra .actusTransgressionisExMetuPauli
  actusTimorisVenialis        := .fibra .actusTimorisVenialisPauli
  actusExMetuTollenteRationem := .fibra .actusExMetuTollenteRationemPauli
  actusIntimiditatisSuperbae  := .fibra .actusIntimiditatisSuperbaePauli
  actusFiduciaeSpei           := .fibra .actusFiduciaeSpeiPetri
  actusAudaciaeExcessivae     := .fibra .actusAudaciaeExcessivaePauli
  actusCorridor := fun a =>
    match a with
    | .fibra .actusAggrediendiModeratusPetri =>
      { agens                := .univ (.homo omega0ActusDefensioLicita.agens)
        genus                := omega0ActusDefensioLicita.genus
        obiectumExterius     := .aggressioModerataHostis
        finisOperantis       := .bonumHabitusEtBeatitudoDivina
        qualObiecti          := omega0ActusDefensioLicita.qualObiecti
        qualCircumstantiae   := omega0ActusDefensioLicita.qualCircumstantiae
        qualFinis            := omega0ActusDefensioLicita.qualFinis
        modusEffectus        := .perSeIntentum
        conscientia          := omega0ActusDefensioLicita.conscientia
        sequiturConscientiam := omega0ActusDefensioLicita.sequiturConscientiam
        proportioDebita      := true }
    | .fibra .actusMartyriiConsummatusPetri =>
      { agens                := .univ (.homo omega0ActusDefensioLicita.agens)
        genus                := omega0ActusDefensioLicita.genus
        obiectumExterius     := .sustinentiaMortisInTestimoniumFidei
        finisOperantis       := .testimoniumVeritatisEtCaritasDei
        qualObiecti          := omega0ActusDefensioLicita.qualObiecti
        qualCircumstantiae   := omega0ActusDefensioLicita.qualCircumstantiae
        qualFinis            := omega0ActusDefensioLicita.qualFinis
        modusEffectus        := .perSeIntentum
        conscientia          := omega0ActusDefensioLicita.conscientia
        sequiturConscientiam := omega0ActusDefensioLicita.sequiturConscientiam
        proportioDebita      := true }
    | .fibra .actusTransgressionisExMetuPauli =>
      { agens                := .univ (.homo omega0ActusMendaciumOfficiosum.agens)
        genus                := omega0ActusMendaciumOfficiosum.genus
        obiectumExterius     := .transgressioLegisDivinaeExMetuMortis
        finisOperantis       := .evasioMortisCorporalis
        qualObiecti          := omega0ActusMendaciumOfficiosum.qualObiecti
        qualCircumstantiae   := omega0ActusMendaciumOfficiosum.qualCircumstantiae
        qualFinis            := omega0ActusMendaciumOfficiosum.qualFinis
        modusEffectus        := omega0ActusMendaciumOfficiosum.modusEffectus
        conscientia          := omega0ActusMendaciumOfficiosum.conscientia
        sequiturConscientiam := omega0ActusMendaciumOfficiosum.sequiturConscientiam
        proportioDebita      := false }
    | .fibra .actusExMetuTollenteRationemPauli =>
      { agens                := .univ (.homo paulusViator)
        genus                := .actusHominis
        obiectumExterius     := .recessusInordinatusCitraLegem
        finisOperantis       := .evasioMortisCorporalis
        qualObiecti          := .indifferensInSpecie
        qualCircumstantiae   := .indifferensInSpecie
        qualFinis            := .indifferensInSpecie
        modusEffectus        := .praeterIntentionem
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := false }
    | .fibra .actusIntimiditatisSuperbaePauli =>
      { agens                := .univ (.homo paulusViator)
        genus                := .actusHumanus
        obiectumExterius     := .contemptusSuperbusPericuliSineAmore
        finisOperantis       := .ostentatioSuperbiaeVelPraesumptio
        qualObiecti          := .malum
        qualCircumstantiae   := .malum
        qualFinis            := .malum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := false }
    | .fibra .actusAudaciaeExcessivaePauli =>
      { agens                := .univ (.homo paulusViator)
        genus                := .actusHumanus
        obiectumExterius     := .incursusTemerariusUltraRationem
        finisOperantis       := .ostentatioSuperbiaeVelPraesumptio
        qualObiecti          := .malum
        qualCircumstantiae   := .malum
        qualFinis            := .malum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := false }
    | _ =>
      { agens                := .univ (.homo omega0ActusDefensioLicita.agens)
        genus                := omega0ActusDefensioLicita.genus
        obiectumExterius     := .sustinentiaPericuliMortisBoniCommunis
        finisOperantis       := .bonumHabitusEtBeatitudoDivina
        qualObiecti          := omega0ActusDefensioLicita.qualObiecti
        qualCircumstantiae   := omega0ActusDefensioLicita.qualCircumstantiae
        qualFinis            := omega0ActusDefensioLicita.qualFinis
        modusEffectus        := .perSeIntentum
        conscientia          := omega0ActusDefensioLicita.conscientia
        sequiturConscientiam := omega0ActusDefensioLicita.sequiturConscientiam
        proportioDebita      := true }

  firmitasAnimiInBonoRationis := modelEstHabitusFortitudinis
  bonumFacitHabentemEtOpus    := modelEstHabitusFortitudinis
  fortitudoPraedicata :=
    { simpliciter  := modelEstHabitusFortitudinis
      secundumQuid := fun r h =>
        match r with
        | .generalisConditioOmnisVirtutis =>
            modelEstHabitusFortitudinis h ∨ h = .fibra .habitusIustitiaCardinalisPauli
        | .specialisCircaPericulaMortis =>
            modelEstHabitusFortitudinis h }
  periculumMortis     := .fibra .periculumMortisGrave
  malumCorporaleMinus := .fibra .malumCorporaleMinus
  circaPericulaModo := fun h p m =>
    modelEstHabitusFortitudinis h ∧
    match m with
    | .perSe       => p = .fibra .periculumMortisGrave
    | .perAccidens => p = .fibra .malumCorporaleMinus
  principaliterCircaPassio := fun h p => modelEstHabitusFortitudinis h ∧ p = .timor
  secundarioCircaPassio    := fun h p => modelEstHabitusFortitudinis h ∧ p = .audacia
  ambitusBellicusQual :=
    { simpliciter  := fun a => a = .fibra .actusSustinendiBellicusPetri
      secundumQuid := fun r a =>
        match r with
        | .bellumProBonoCommuniProprie             => a = .fibra .actusSustinendiBellicusPetri
        | .periculumMortisParticularePerAnalogiam  => a = .fibra .actusPericuliPrivatiPetri }
  actusPericuliPrivati    := .fibra .actusPericuliPrivatiPetri
  ordinaturAdBonumCommune := fun a => a = .fibra .actusSustinendiBellicusPetri

  estActusFortitudinis := modelEstActusFortitudinis
  speciesActusFortitudinis := fun a =>
    match a with
    | .fibra .actusSustinendiBellicusPetri   => some .sustinere
    | .fibra .actusAggrediendiModeratusPetri => some .aggredi
    | _                                      => none
  praecipuusActusSpeciei := fun s => s = .sustinere
  difficiliusEtNobilius  := fun a b =>
    a = .fibra .actusSustinendiBellicusPetri ∧ b = .fibra .actusAggrediendiModeratusPetri
  finisActus := fun a o f =>
    modelEstActusFortitudinis a ∧
    match o with
    | .finisProximus => f = .fibra .finisProximusBonumHabitus
    | .finisUltimus  => f = .univ .deusActusPurus
  estBonumPropriumHabitus := fun f => f = .fibra .finisProximusBonumHabitus
  estDeusIpse             := fun f => f = .univ .deusActusPurus
  estBeatitudoUltima      := fun f => f = .univ .deusActusPurus
  distinctioActusEtFinis :=
    { idemRe           := fun a b => a = b
      differensRatione := fun a b => a ≠ b }
  habetDelectationemSpiritualem := fun a => a = .fibra .actusSustinendiBellicusPetri
  patiturDoloremCorporalem      := fun a => a = .fibra .actusSustinendiBellicusPetri
  delectatioVincitTristitiam    := fun a => a = .fibra .actusSustinendiBellicusPetri
  impeditFruitionemSensibilem   := fun a => a = .fibra .actusSustinendiBellicusPetri
  operatioRepentina             := .fibra .operatioRepentinaPetri
  operatioPraemeditata          := .fibra .operatioPraemeditataPetri
  sinePraemeditatione           := fun x => x = .fibra .operatioRepentinaPetri
  exDeliberataElectione         := fun x => x = .fibra .operatioPraemeditataPetri
  valetSubAspectuRepentino := fun x asp =>
    match asp with
    | .exParteOperisEtManifestationis   => x = .fibra .operatioRepentinaPetri
    | .exPartePraemeditationisEtRationis => x = .fibra .operatioPraemeditataPetri
  manifestatHabitumPraeexistentem := fun x => x = .fibra .operatioRepentinaPetri
  praeparatioAnimi                := fun x => x = .fibra .operatioPraemeditataPetri
  secundumRationemRectam := fun x =>
    x = .fibra .operatioPraemeditataPetri ∨ x = .fibra .actusAggrediendiModeratusPetri
  passioIraeModeratae   := .fibra .passioIraeModeratae
  passioIraeImmoderatae := .fibra .passioIraeImmoderatae
  estIraModerataRatione := fun i => i = .fibra .passioIraeModeratae
  subImperioRationis := fun a i =>
    a = .fibra .actusAggrediendiModeratusPetri ∧ i = .fibra .passioIraeModeratae
  utiturIraInstrumentali := fun a i =>
    a = .fibra .actusAggrediendiModeratusPetri ∧ i = .fibra .passioIraeModeratae

  estVirtusCardinalis := fun _ => petrusViator.graceAndHabits.infusedVirtues = true
  ordoCardinalium     := canonicalOrdo
  habetDirectionemRationis := fun c => c = .prudentia
  habetOrdinationemAdBonumCommune := fun c => c = .iustitia
  excellitCardinalisSubiectum :=
    { simpliciter  := fun _ => CardinalVirtue.fortitudo = CardinalVirtue.prudentia
      secundumQuid := fun r s =>
        r = Ratio.mk "firmitasContraTimoremMortis" ∧
        s = SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes" }

  estActusMartyrii      := fun m => m = .fibra .actusMartyriiConsummatusPetri
  eliciturAFortitudine  := fun m => m = .fibra .actusMartyriiConsummatusPetri
  imperaturACaritate    := fun m => m = .fibra .actusMartyriiConsummatusPetri
  distinctioRationum :=
    { idemRe           := fun a b => a = b
      differensRatione := fun a b => a ≠ b }
  perfectioMartyriiAxis := fun m _ => m = .fibra .actusMartyriiConsummatusPetri
  praestatCaritatiSubiectum :=
    { simpliciter  := fun _ => omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
      secundumQuid := fun r s =>
        r = Ratio.mk "excellensGenusActusFortitudinis" ∧
        s = SubiectumFortitudinis.mk "martyriumPraestatCaritati" }
  martyriumSecundumMortem :=
    { simpliciter  := fun m => m = .fibra .actusMartyriiConsummatusPetri
      secundumQuid := fun r m =>
        match r with
        | .morsActualisSimpliciter           => m = .fibra .actusMartyriiConsummatusPetri
        | .passioNonMortalisPerSimilitudinem => m = .fibra .passioConfessorisSineMortePetri }
  habetMortemActualem := fun m =>
    m = .fibra .actusMartyriiConsummatusPetri ∧
    (stepMors petrusViator .comprehensorBeatus).statusViae ≠ petrusViator.statusViae
  causaVeritatisFideiAdDeum := fun m => m = .fibra .actusMartyriiConsummatusPetri

  passioTimorisOrdinati        := .fibra .passioTimorisOrdinati
  passioTimorisMortalis        := .fibra .passioTimorisMortalis
  passioTimorisVenialis        := .fibra .passioTimorisVenialis
  passioTimorisTollensRationem := .fibra .passioTimorisTollensRationem
  estPassioTimoris := fun t =>
    t = .fibra .passioTimorisOrdinati ∨
    t = .fibra .passioTimorisMortalis ∨
    t = .fibra .passioTimorisVenialis ∨
    t = .fibra .passioTimorisTollensRationem
  estInordinatusContraRationem := fun t =>
    t = .fibra .passioTimorisMortalis ∨ t = .fibra .passioTimorisVenialis
  estPeccatumPassioVelActus := fun x =>
    x = .fibra .passioTimorisMortalis ∨
    x = .fibra .passioTimorisVenialis ∨
    x = .fibra .actusTransgressionisExMetuPauli ∨
    x = .fibra .actusIntimiditatisSuperbaePauli ∨
    x = .fibra .actusAudaciaeExcessivaePauli
  opponiturFortitudiniSubAxe := fun a ax =>
    match ax with
    | .excessusTimoris            => a = .fibra .actusTransgressionisExMetuPauli
    | .defectusTimorisIntimiditas => a = .fibra .actusIntimiditatisSuperbaePauli
    | .excessusAudaciae           => a = .fibra .actusAudaciaeExcessivaePauli
  gravitasTimorisActus := fun a =>
    match a with
    | .fibra .actusTransgressionisExMetuPauli => some .mortaleContraCaritatemEtLegem
    | .fibra .actusTimorisVenialisPauli       => some .venialeCitraLegemDivinam
    | _                                       => none
  agiturExMetu := fun act t =>
    (act = .fibra .actusTransgressionisExMetuPauli ∧ t = .fibra .passioTimorisMortalis) ∨
    (act = .fibra .actusExMetuTollenteRationemPauli ∧ t = .fibra .passioTimorisTollensRationem)
  voluntariumExMetu :=
    { simpliciter  := fun a => a = .fibra .actusTransgressionisExMetuPauli
      secundumQuid := fun r a =>
        r = .involuntariumMixtumSecundumQuid ∧ a = .fibra .actusTransgressionisExMetuPauli }
  excusatAPeccatoExMetu :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r a =>
        r = .cumTollitUsumRationis ∧ a = .fibra .actusExMetuTollenteRationemPauli }
  diminuitVoluntarium := fun a => a = .fibra .actusTransgressionisExMetuPauli
  diminuitPeccatum    := fun a => a = .fibra .actusTransgressionisExMetuPauli
  tollitUsumRationis  := fun t => t = .fibra .passioTimorisTollensRationem

  causaIntimiditatisActus := fun a =>
    match a with
    | .fibra .actusIntimiditatisSuperbaePauli => some .superbiaPraesumptuosa
    | .fibra .actusFiduciaeSpeiPetri          => some .fiduciaSpeiDivinae
    | _                                       => none
  passioAudaciaeSecundumSe := .fibra .passioAudaciaeSecundumSe
  estPassioAudaciae        := fun p => p = .fibra .passioAudaciaeSecundumSe
  audaciaPeccatumSubiectum :=
    { simpliciter  := fun _ => AnalogiaEntis.univocum = AnalogiaEntis.analogiaAttributionis
      secundumQuid := fun r s =>
        r = Ratio.mk "excessusUltraMediumRationis" ∧
        s = SubiectumFortitudinis.mk "audaciaPassioEstPeccatum" }

private theorem disp_sound : DisputatioClusterSound witnessState :=
  ⟨rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ _ _ => rfl, fun _ _ => rfl⟩

private theorem corridor_sound : CorridorFortitudinisSound witnessState := by
  refine ⟨?_, ?_⟩
  · refine ⟨trivial, trivial, id, ?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    intro h hh
    cases h with
    | univ _ => exact False.elim hh
    | fibra f =>
      cases f <;> try exact False.elim hh
      all_goals exact ⟨rfl, rfl⟩
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      rfl, rfl, rfl, rfl, rfl,
      rfl, rfl, rfl, rfl, rfl⟩

private theorem q123_holds : Q123Doctrina witnessState := by
  dsimp only [Q123Doctrina, witnessState, omega0OrdoModalis]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- q123.a1 & a2
    refine ⟨?_, id, Or.inr rfl, id⟩
    intro h hh
    exact ⟨hh, hh, hh, Or.inl hh, hh⟩
  · -- q123.a3, a4, a5
    refine ⟨?_, rfl, rfl, rfl, (by decide), rfl⟩
    intro h hh
    exact ⟨⟨hh, rfl⟩, (fun ⟨_, hc⟩ => PassioIrascibilis.noConfusion hc), ⟨hh, rfl⟩,
      ⟨hh, rfl⟩, (fun ⟨_, hc⟩ => CarrierFortitudinis.noConfusion hc (FibraFortitudinis.noConfusion)), ⟨hh, rfl⟩⟩
  · -- q123.a6 & a7
    refine ⟨trivial, trivial, rfl, rfl, rfl, (by decide),
      ⟨rfl, rfl⟩, (by decide), ?_⟩
    intro a ha _
    exact ⟨.fibra .finisProximusBonumHabitus, .univ .deusActusPurus,
      ⟨ha, rfl⟩, rfl, ⟨ha, rfl⟩, Or.inl rfl, rfl, (by decide)⟩
  · -- q123.a8, a9, a10
    refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, fun _ h _ => h, rfl, rfl,
      fun _ h _ => ⟨h, Or.inl h⟩, rfl, (by decide),
      ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, Or.inr rfl, ⟨rfl, rfl⟩, id, ?_, ?_⟩
    · intro a _ hSust ⟨hAgg, _⟩
      rw [hAgg] at hSust
      cases hSust
    · intro _ _ hNotMod ⟨_, hMod⟩
      exact hNotMod hMod
  · -- q123.a11 & a12
    exact ⟨fun _ => rfl, (by decide), (by decide), (by decide), rfl, rfl,
      (by decide), ⟨rfl, rfl⟩⟩

private theorem q124_holds : Q124Doctrina witnessState := by
  dsimp only [Q124Doctrina, witnessState]
  refine ⟨?_, ?_, ?_⟩
  · exact ⟨rfl, (by decide), rfl, rfl, rfl, (by decide)⟩
  · exact ⟨rfl, rfl, (fun h => EntitasUniversi.noConfusion h), ⟨rfl, rfl⟩⟩
  · refine ⟨⟨rfl, (by decide)⟩, (by decide), ?_, rfl,
      (by decide), rfl, rfl⟩
    intro m
    exact ⟨fun hm => ⟨hm, hm, (by decide)⟩, fun ⟨hm, _⟩ => hm⟩

private theorem q125_127_holds : Q125Ad127Doctrina witnessState := by
  dsimp only [Q125Ad127Doctrina, witnessState, canonicalLexDivina]
  have hLex : estLexVera canonicalLexDivina := by
    refine ⟨rfl, ?_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
    dsimp [canonicalLexDivina, witnessUniverse, Ω₀]
    decide
  refine ⟨?_, ?_, ?_⟩
  · -- q125.a1..a3
    refine ⟨hLex, Or.inl rfl,
      Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr (Or.inl rfl)), Or.inr (Or.inr (Or.inr rfl)),
      (by decide),
      Or.inl rfl, Or.inr rfl, ?_, rfl, rfl, rfl⟩
    intro t ht
    rcases ht with rfl | rfl | rfl | rfl
    · exact ⟨(by decide), (by decide)⟩
    · exact ⟨fun _ => Or.inl rfl, fun _ => Or.inl rfl⟩
    · exact ⟨fun _ => Or.inr rfl, fun _ => Or.inr (Or.inl rfl)⟩
    · exact ⟨(by decide), (by decide)⟩
  · -- q125.a4
    refine ⟨Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩, (by decide), rfl,
      rfl, ⟨rfl, rfl⟩, rfl, fun _ h => h, (by decide),
      (by decide), ?_⟩
    intro act t hAg hToll
    rcases hAg with ⟨_, ht⟩ | ⟨hAct, _⟩
    · rw [ht] at hToll; cases hToll
    · exact ⟨rfl, hAct⟩
  · -- q126..q127
    exact ⟨rfl, rfl,
      Or.inr (Or.inr (Or.inr (Or.inl rfl))),
      (by decide),
      rfl, rfl,
      (by decide),
      Or.inr (Or.inr (Or.inr (Or.inr rfl))),
      (by decide), ⟨rfl, rfl⟩, rfl⟩

/--
@non_trivial_witness
Proves that `witnessState`, grounded in `Ω₀` (`petrusViator ≠ paulusViator`), `omega0Ontologia`,
`omega0OrdoModalis`, and `CorridorProjection`, satisfies the full restrictive `RespondeoBody`
of `II_II_Q123_Q127_DeFortitudine`.
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody witnessState :=
  ⟨disp_sound, defaultIP_all_hold, corridor_sound, q123_holds, q124_holds, q125_127_holds⟩

/-- End-to-end witness confirming `witnessUniverse = Ω₀`, `|agents| > 1`, and `RespondeoBody witnessState`. -/
theorem witness_sound_and_non_trivial :
    witnessUniverse = Ω₀ ∧
    petrusViator ≠ paulusViator ∧
    FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine.RespondeoBody witnessState :=
  ⟨witnessUniverse_eq_omega0, witness_distinct_agents, witness_satisfies_body⟩

end FormalSumma.Models.II_II_Q123_Q127_DeFortitudineModel
