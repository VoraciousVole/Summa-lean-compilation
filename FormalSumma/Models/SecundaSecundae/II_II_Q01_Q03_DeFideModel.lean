import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.CorridorProjection
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q01_Q03_DeFide

/-!
@provenance st_id="II-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "VeritasPrima", "RatioFormalis", "Enuntiabile", "Credere", "ArticulusFidei", "Symbolum", "SummusPontifex", "FidesInformis", "ConfessioFidei", "LexDivina", "Habitus", "Assensus", "StatusViae"]
@english_summary "Canonical Ω₀-grounded first-order witness model for ST II-II, qq. 1–3 (De Fide), grounding witnessState over CarrierFidei in omega0Ontologia, omega0OrdoModalis, petrusViator, paulusViator, christusComprehensorHumanitas, and CorridorProjection across all 22 articles and the total negatively-guarded Disputatio table."
-/
namespace FormalSumma.Models.II_II_Q01_Q03_DeFideModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Models.CorridorProjection
open FormalSumma.ImplicitPremises.II_II_Q01_Q03_DeFide
open FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide

/-- Canonical Thomistic universe `Ω₀` anchoring the `De Fide` witness model. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identity between `witnessUniverse` and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Accidental epistemic/ecclesial fibers inhering in `Ω₀` agents and mapped to `omega0Ontologia` at `.habitusQualitasInhaerens`. -/
inductive FibraFidei where
  | habitusFidesFormataPetri
  | habitusFidesInformisPauli
  | actusCredendiFormatusPetri
  | actusCredendiInformisPauli
  | actusSineLiberoReflexus
  | actusConfessionisPetri
  | actusNegationisExMetuPauli
  | enuntiabileArticuliPrimarii
  | enuntiabileArticuliSecundarii
  | enuntiabileFalsumErroneum
  | principiumNonContradictionis
  | praeambulumDeumEsse
  | mysteriumTrinitatisEtIncarnationis
  | symbolumApostolicumEtNicaenum
  | ratioPraecedensRefutansPauli
  | ratioConsequensExAmorePetri
  | locusPersecutionisPublicae
  | locusTranquillusPrivatus
  deriving DecidableEq, Repr

/-- Sigma-fibered first-order carrier extending `EntitasUniversi` with epistemic, habitual, and juridical fibers. -/
inductive CarrierFidei where
  | univ (e : EntitasUniversi)
  | fibra (f : FibraFidei)
  deriving DecidableEq, Repr

/-- Projection onto `EntitasUniversi` preserving all six `GradusEntis` grades of `omega0Ontologia`. -/
def toEntitasUniversi : CarrierFidei → EntitasUniversi
  | .univ e  => e
  | .fibra _ => .habitusQualitasInhaerens

/-- Canonical `OntologiaPrima` over `CarrierFidei` induced directly by `omega0Ontologia`. -/
def carrierOntologia : OntologiaPrima CarrierFidei where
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

/-- `paulusViator` after acquiring civic natural knowledge/justice without sanctifying grace or charity. -/
def paulusDemonstrans : RationalAgentState := stepActus paulusViator true false

/--
`@non_trivial_witness`: `witnessUniverse` (`Ω₀`) carries distinct rational agents (`petrusViator ≠ paulusViator`,
`|agents| > 1`), distinct ontological grades in `omega0Ontologia`, and cross-treatise `CorridorProjection` separation.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    witnessUniverse.agents.length > 1 ∧
    carrierOntologia.gradus (.univ .deusActusPurus) ≠ carrierOntologia.gradus (.univ (.homo petrusViator)) ∧
    estVirtusPerfectaSimpliciter omega0HabitusCaritas ∧
    ¬ estVirtusPerfectaSimpliciter omega0HabitusIustitiaAcquisitaSineCaritate := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, by decide, by decide,
    omega0_corridor_separation.2.2.2.2.1, omega0_corridor_separation.2.2.2.2.2.2.1⟩
  · simp [witnessUniverse, Ω₀]
  · simp [witnessUniverse, Ω₀]

/-- Canonical divine law instance grounded in `Ω₀` satisfying all four conditions of `estLexVera`. -/
def canonicalLexDivina : Lex GenusPraecepti where
  estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  adBonumCommune       := petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  aCuraCommunitatis    := petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true
  promulgatio          := petrusViator.graceAndHabits.synderesis = true ∧ paulusViator.graceAndHabits.synderesis = true
  praecipit            := fun g => g = .negativum ∨ g = .affirmativum

/-- Explicit implicit-premise bundle (`IP-0011`..`IP-0015`) grounded in `Ω₀` and `omega0Ontologia`. -/
def canonicalImplicitPremises : ImplicitPremisesII_II_Q01_Q03_DeFide where
  ip_0011_cognitumPerModumCognoscentis                 := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  ip_0012_habitusPerRationemFormalem                   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  ip_0013_evidensNecessitatAssensum                    := petrusViator.statusViae = .inVia
  ip_0014_naturaSubordinataIndigetPerfectioneSuperiori := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  ip_0015_actusExteriorEtPraeceptumAffirmativum        := petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true

private def modelRatioVeritatisPrimae : Ratio := ⟨"veritasPrimaRevelataADeo"⟩

private def modelOrdinaturAdDeum : CarrierFidei → Prop
  | .univ .deusActusPurus                       => True
  | .univ (.homo s)                             => s.characters.baptism = true ∨ s.statusViae = .comprehensorBeatus
  | .fibra .enuntiabileArticuliPrimarii         => True
  | .fibra .enuntiabileArticuliSecundarii       => True
  | .fibra .praeambulumDeumEsse                 => True
  | .fibra .mysteriumTrinitatisEtIncarnationis  => True
  | .fibra .symbolumApostolicumEtNicaenum       => True
  | _                                           => False

private def modelVisumAb : CarrierFidei → CarrierFidei → Prop
  | .univ (.homo s), .fibra .mysteriumTrinitatisEtIncarnationis =>
      s.statusViae = .comprehensorBeatus
  | _, _ => False

private def modelScitumAb : CarrierFidei → CarrierFidei → Prop
  | .univ (.homo s), .fibra .praeambulumDeumEsse =>
      s = paulusDemonstrans ∧ s.statusViae = .inVia
  | _, _ => False

private def modelCreditumAb : CarrierFidei → CarrierFidei → Prop
  | .univ (.homo s), .fibra .mysteriumTrinitatisEtIncarnationis =>
      s = petrusViator ∧ s.statusViae = .inVia
  | .univ (.homo s), .fibra .praeambulumDeumEsse =>
      s = petrusViator ∧ s.statusViae = .inVia
  | _, _ => False

/--
`@non_trivial_witness`: Concrete `II_II_Q01_Q03_DeFideState CarrierFidei` grounded in `Ω₀`,
`omega0Ontologia`, `omega0OrdoModalis`, `petrusViator`, `paulusViator`,
`christusComprehensorHumanitas`, and `CorridorProjection`.
-/
def witnessState : II_II_Q01_Q03_DeFideState CarrierFidei where
  ip          := canonicalImplicitPremises
  ontologia   := carrierOntologia
  ordoModalis := omega0OrdoModalis
  lexDivina   := canonicalLexDivina

  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  numResponsiones := canonNumResponsiones
  disputatioEdge  := canonDisputatioEdge
  directRespondeo := canonDirectRespondeo
  q1a1Ledger      := disputatioMapQ1A1
  q2a2Ledger      := disputatioMapQ2A2

  habitusFideiFormatae := .fibra .habitusFidesFormataPetri
  habitusFideiInformis := .fibra .habitusFidesInformisPauli
  habitusCorridor := fun h =>
    match h with
    | .fibra .habitusFidesInformisPauli =>
      { subiectum       := .univ (.homo paulusViator)
        facultas        := .intellectusSubImperioVoluntatis
        ratioFormalis   := modelRatioVeritatisPrimae
        origo           := omega0HabitusCaritas.origo
        medium          := omega0HabitusCaritas.medium
        habetCaritatem  := paulusViator.graceAndHabits.charity
        habetPrudentiam := paulusViator.graceAndHabits.infusedVirtues }
    | _ =>
      { subiectum       := .univ (.homo omega0HabitusCaritas.subiectum)
        facultas        := .intellectusSubImperioVoluntatis
        ratioFormalis   := modelRatioVeritatisPrimae
        origo           := omega0HabitusCaritas.origo
        medium          := omega0HabitusCaritas.medium
        habetCaritatem  := omega0HabitusCaritas.habetCaritatem
        habetPrudentiam := omega0HabitusCaritas.habetPrudentiam }

  actusCredendiFormatus := .fibra .actusCredendiFormatusPetri
  actusCredendiInformis := .fibra .actusCredendiInformisPauli
  actusConfessionis     := .fibra .actusConfessionisPetri
  actusNegationisFidei  := .fibra .actusNegationisExMetuPauli
  actusCorridor := fun a =>
    match a with
    | .fibra .actusSineLiberoReflexus =>
      { agens                := .univ (.homo paulusViator)
        genus                := .actusHominis
        obiectumExterius     := .assensusVeritatiPrimae
        finisOperantis       := .beatitudoAeternaEtHonorDei
        qualObiecti          := .indifferensInSpecie
        qualCircumstantiae   := .indifferensInSpecie
        qualFinis            := .indifferensInSpecie
        modusEffectus        := .praeterIntentionem
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }
    | .fibra .actusConfessionisPetri =>
      { agens                := .univ (.homo omega0ActusDefensioLicita.agens)
        genus                := omega0ActusDefensioLicita.genus
        obiectumExterius     := .confessioVeritatisDivinae
        finisOperantis       := .utilitasProximiInFide
        qualObiecti          := omega0ActusDefensioLicita.qualObiecti
        qualCircumstantiae   := omega0ActusDefensioLicita.qualCircumstantiae
        qualFinis            := omega0ActusDefensioLicita.qualFinis
        modusEffectus        := .perSeIntentum
        conscientia          := omega0ActusDefensioLicita.conscientia
        sequiturConscientiam := omega0ActusDefensioLicita.sequiturConscientiam
        proportioDebita      := true }
    | .fibra .actusNegationisExMetuPauli =>
      { agens                := .univ (.homo omega0ActusMendaciumOfficiosum.agens)
        genus                := omega0ActusMendaciumOfficiosum.genus
        obiectumExterius     := .negatioFideiExterior
        finisOperantis       := .evasioPericuliTemporalis
        qualObiecti          := omega0ActusMendaciumOfficiosum.qualObiecti
        qualCircumstantiae   := omega0ActusMendaciumOfficiosum.qualCircumstantiae
        qualFinis            := omega0ActusMendaciumOfficiosum.qualFinis
        modusEffectus        := omega0ActusMendaciumOfficiosum.modusEffectus
        conscientia          := omega0ActusMendaciumOfficiosum.conscientia
        sequiturConscientiam := omega0ActusMendaciumOfficiosum.sequiturConscientiam
        proportioDebita      := false }
    | _ =>
      { agens                := .univ (.homo omega0ActusDefensioLicita.agens)
        genus                := omega0ActusDefensioLicita.genus
        obiectumExterius     := .assensusVeritatiPrimae
        finisOperantis       := .beatitudoAeternaEtHonorDei
        qualObiecti          := omega0ActusDefensioLicita.qualObiecti
        qualCircumstantiae   := omega0ActusDefensioLicita.qualCircumstantiae
        qualFinis            := omega0ActusDefensioLicita.qualFinis
        modusEffectus        := .perSeIntentum
        conscientia          := omega0ActusDefensioLicita.conscientia
        sequiturConscientiam := omega0ActusDefensioLicita.sequiturConscientiam
        proportioDebita      := true }

  deusVeritasPrima        := .univ .deusActusPurus
  effectusOrdinatusAdDeum := .univ (.homo petrusViator)
  resSaecularisExtraDeum  := .univ .corpusNaturaleLapideum
  ratioVeritatisPrimae    := modelRatioVeritatisPrimae
  cognitioFidei           := fun x => ⟨x, modelRatioVeritatisPrimae⟩
  estVeritasPrimaRatio    := fun r => r = modelRatioVeritatisPrimae
  estRevelataADeoRatio    := fun r => r = modelRatioVeritatisPrimae
  estRatioFormalisFidei   := fun r => r = modelRatioVeritatisPrimae ∧ r = modelRatioVeritatisPrimae
  subestFideiMaterialiter := fun x =>
    x = .univ .deusActusPurus ∨ modelOrdinaturAdDeum x
  ordinaturAdDeum         := modelOrdinaturAdDeum

  enuntiabileArticuli       := .fibra .enuntiabileArticuliPrimarii
  enuntiabileFalsumErroneum := .fibra .enuntiabileFalsumErroneum
  complexitasObiecti :=
    { simpliciter  := fun x => x = .fibra .enuntiabileArticuliPrimarii
      secundumQuid := fun r x =>
        match r with
        | .exParteReiCreditae => x = .fibra .enuntiabileArticuliPrimarii
        | .exParteIntellectusCognoscentis =>
            x = .univ .deusActusPurus ∨ x = .fibra .enuntiabileArticuliPrimarii }
  terminaturAssensusAd := fun e res =>
    e = .fibra .enuntiabileArticuliPrimarii ∧ res = .univ .deusActusPurus
  subestFideiModo := fun p m =>
    match m with
    | .perSe       => p = .fibra .enuntiabileArticuliPrimarii
    | .perAccidens => p = .fibra .enuntiabileFalsumErroneum
  estEnuntiabileFalsum       := fun p => p = .fibra .enuntiabileFalsumErroneum
  estOpinioErroneaExtraFidem := fun p => p = .fibra .enuntiabileFalsumErroneum

  viatorFidelis          := .univ (.homo petrusViator)
  viatorDemonstrans      := .univ (.homo paulusDemonstrans)
  comprehensorPatriae    := .univ (.homo christusComprehensorHumanitas)
  principiumPerSeNotum   := .fibra .principiumNonContradictionis
  praeambulumDeumEsse    := .fibra .praeambulumDeumEsse
  mysteriumSupraRationem := .fibra .mysteriumTrinitatisEtIncarnationis
  statusViaeSubiecti := fun x =>
    match x with
    | .univ (.homo s) => s.statusViae
    | _               => .inVia
  visumAb    := modelVisumAb
  scitumAb   := modelScitumAb
  creditumAb := modelCreditumAb
  scibileEtCredibileDiversis := fun s₁ s₂ x =>
    s₁ ≠ s₂ ∧ modelScitumAb s₁ x ∧ modelCreditumAb s₂ x
  compatibilitasScientiaeQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r x =>
        match r with
        | .idemSubiectumEodemTempore => petrusViator = paulusViator
        | .diversaSubiecta           => x = .fibra .praeambulumDeumEsse ∧ petrusViator ≠ paulusDemonstrans }
  perSeNotumStatus := fun x =>
    match x with
    | .fibra .principiumNonContradictionis =>
        ⟨omega0Ontologia.esseIdemCumEssentia .deusActusPurus,
         petrusViator.graceAndHabits.synderesis = true⟩
    | .univ .deusActusPurus | .fibra .praeambulumDeumEsse =>
        ⟨omega0Ontologia.esseIdemCumEssentia .deusActusPurus,
         omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)⟩
    | _ => ⟨False, False⟩
  estDemonstrabileRatione := fun x => x = .fibra .praeambulumDeumEsse

  distinctioArticulorum :=
    { simpliciter  := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
      secundumQuid := fun r x =>
        match r with
        | .secundumSe                   => omega0Ontologia.habetPotentiamPass .deusActusPurus
        | .quoadNosSpecialisDifficultas => x = .univ .deusActusPurus }
  divisibilisInArticulos := fun x => x = .fibra .enuntiabileArticuliPrimarii
  incrementumArticulorum :=
    { simpliciter  := fun _ => petrusViator.personId = paulusViator.personId
      secundumQuid := fun r s =>
        match r with
        | .quantumAdSubstantiam   => petrusViator.personId = paulusViator.personId
        | .quantumAdExplicationem => s = .fibra .symbolumApostolicumEtNicaenum }
  contineturInSubstantiaPrimorum := fun x =>
    x = .fibra .enuntiabileArticuliPrimarii ∨ x = .fibra .enuntiabileArticuliSecundarii
  explicatioArticulorum := fun
    | .antePeccatum             => 1
    | .postPeccatumAnteChristum => 7
    | .postGratiamRevelatam     => 14

  symbolumFidei  := .fibra .symbolumApostolicumEtNicaenum
  summusPontifex := .univ (.homo petrusViator)
  numArticuliPartis := fun
    | .maiestasDivinitatis        => 7
    | .mysteriumHumanitatisChristi => 7
  numArticuliTotales := fun _ => 14
  articulusImplicatPersonam := fun x p =>
    (x = .fibra .symbolumApostolicumEtNicaenum ∨ x = .fibra .mysteriumTrinitatisEtIncarnationis) ∧
    (p = .pater ∨ p = .filius ∨ p = .spiritusSanctus)
  ordinaturAdBeatitudinem       := fun x => x = .fibra .symbolumApostolicumEtNicaenum
  estCompendiumRegulaeFidei     := fun x => x = .fibra .symbolumApostolicumEtNicaenum
  servatSubstantiamFidei        := fun x => x = .fibra .symbolumApostolicumEtNicaenum
  habetAuctoritatemUniversalem  := fun x =>
    x = .univ (.homo petrusViator) ∧ petrusViator.ecclesialBonds.jurisdiction = true
  habetPotestatemEdendiSymbolum := fun x =>
    x = .univ (.homo petrusViator) ∧ petrusViator.ecclesialBonds.jurisdiction = true

  habetCogitationemInquisitivam := fun
    | .dubitatio | .suspicio | .opinio | .fides => petrusViator.statusViae = .inVia
    | _                                         => False
  habetAssensumFirmum := fun
    | .intellectusPrincipiorum | .scientiaDemonstrativa | .visioBeata | .fides => petrusViator.statusViae = .inVia
    | _                                                                        => False
  moveturAbObiectoViso := fun
    | .intellectusPrincipiorum | .scientiaDemonstrativa | .visioBeata => petrusViator.statusViae = .inVia
    | _                                                               => False
  moveturAbImperioVoluntatis := fun a => a = .fibra .actusCredendiFormatusPetri
  distinctioTriplexActus :=
    { idemRe           := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      differensRatione := fun r₁ r₂ => r₁ ≠ r₂ }
  unusActusEtHabitusFidei    := fun a => a = .fibra .actusCredendiFormatusPetri
  aspectusActusFidei         := fun a _ => a = .fibra .actusCredendiFormatusPetri
  respicitRationemFormalem   := fun a => a = .fibra .actusCredendiFormatusPetri
  respicitObiectumMateriale  := fun a => a = .fibra .actusCredendiFormatusPetri
  ordinaturAdFinemVoluntatis := fun a => a = .fibra .actusCredendiFormatusPetri

  subordinaturBeatitudiniSupernaturali := fun x =>
    x = .univ (.homo petrusViator) ∧ omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  participatScientiamDivinam := fun x =>
    x = .univ (.homo petrusViator) ∧ petrusViator.graceAndHabits.infusedVirtues = true
  necessariumCredereAdSalutem := fun x =>
    x = .fibra .mysteriumTrinitatisEtIncarnationis ∨ x = .fibra .praeambulumDeumEsse
  relictumSoliRationi             := fun x => x = .fibra .praeambulumDeumEsse
  cognosciturAPaucis              := fun x => x = .fibra .praeambulumDeumEsse
  cognosciturPostLongumTempus     := fun x => x = .fibra .praeambulumDeumEsse
  cognosciturCumAdmixtioneErroris := fun x => x = .fibra .praeambulumDeumEsse
  confertRationePraeambuli        := fun x _ => x = .fibra .praeambulumDeumEsse
  articulusSecundarius            := .fibra .enuntiabileArticuliSecundarii
  teneturCredereQual :=
    { simpliciter  := fun x => x = .fibra .mysteriumTrinitatisEtIncarnationis
      secundumQuid := fun r x =>
        match r with
        | .primaCredibiliaExplicite                  => x = .fibra .mysteriumTrinitatisEtIncarnationis
        | .secundariaCredibiliaInPraeparationeAnimi  => x = .fibra .enuntiabileArticuliSecundarii }

  habetOfficiumDocendi      := fun g => g = .maiorPraelatus
  subordinaturInFideMaiorum := fun g => g = .minorSimplex
  mensuraExplicationis := fun
    | .maiorPraelatus => 14
    | .minorSimplex   => 7
  teneturExpliciteChristum := fun t g =>
    t = .postGratiamRevelatam ∨ (t = .postPeccatumAnteChristum ∧ g = .maiorPraelatus)
  teneturExpliciteTrinitatem := fun t g =>
    t = .postGratiamRevelatam ∨ (t = .postPeccatumAnteChristum ∧ g = .maiorPraelatus)
  explicitaChristiSineTrinitate := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus

  actusSineLiberoArbitrio := .fibra .actusSineLiberoReflexus
  habetLiberumArbitrium := fun a =>
    a = .fibra .actusCredendiFormatusPetri ∨ a = .fibra .actusCredendiInformisPauli
  estActusMeritorius := fun a =>
    a = .fibra .actusCredendiFormatusPetri ∧ petrusViator.graceAndHabits.charity = true
  ratioHumanaPraecedensRefutans := .fibra .ratioPraecedensRefutansPauli
  ratioHumanaConsequensAmans    := .fibra .ratioConsequensExAmorePetri
  ordoRationisHumanae := fun r =>
    match r with
    | .fibra .ratioConsequensExAmorePetri => .consequensAssensum
    | _                                   => .praecedensAssensum
  refutatCredereSineRatione := fun r => r = .fibra .ratioPraecedensRefutansPauli
  inquirereExAmoreVeritatis := fun r => r = .fibra .ratioConsequensExAmorePetri
  diminuitMeritumFidei      := fun r => r = .fibra .ratioPraecedensRefutansPauli
  augetMeritumFidei         := fun r => r = .fibra .ratioConsequensExAmorePetri

  confessioQual :=
    { simpliciter  := fun _ => petrusViator.ecclesialBonds.matrimony = true
      secundumQuid := fun r a =>
        match r with
        | .actusInteriorCredere   => a = .fibra .actusCredendiFormatusPetri
        | .actusExteriorConfessio => a = .fibra .actusConfessionisPetri }
  manifestatVeritatemDivinam := fun a => a = .fibra .actusConfessionisPetri
  praeceptumObligatSemper    := fun g => g = .negativum ∨ g = .affirmativum
  praeceptumObligatAdSemper  := fun g => g = .negativum
  locusPersecutionisPublicae := .fibra .locusPersecutionisPublicae
  locusTranquillusPrivatus   := .fibra .locusTranquillusPrivatus
  estTempusEtLocus := fun l =>
    l = .fibra .locusPersecutionisPublicae ∨ l = .fibra .locusTranquillusPrivatus
  omissioDetrahitHonoriVelUtilitati := fun l => l = .fibra .locusPersecutionisPublicae
  obligatConfessioProLocoEtTempore  := fun l => l = .fibra .locusPersecutionisPublicae
  compatibilisCumSalute             := fun a => a = .fibra .actusConfessionisPetri

private theorem disp_sound : DisputatioClusterSound witnessState :=
  ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ _ _ => rfl, fun _ _ => rfl,
   fun _ => rfl, fun _ => rfl⟩

private theorem ip_sound : ImplicitPremisesSound witnessState :=
  ⟨trivial, rfl, rfl, (fun h => EntitasUniversi.noConfusion h), ⟨rfl, rfl⟩⟩

private theorem corridor_sound : CorridorFideiSound witnessState :=
  ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
   ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩

private theorem q1_holds : Q1Doctrina witnessState := by
  dsimp only [Q1Doctrina, witnessState]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q1.a1
    refine ⟨rfl, fun _ => Iff.rfl, ⟨rfl, rfl⟩, ?_, Or.inl rfl, Or.inr (Or.inl rfl), id, by decide⟩
    intro x
    exact ⟨fun h => ⟨rfl, ⟨rfl, rfl⟩, h⟩, fun ⟨_, _, h⟩ => h⟩
  · -- q1.a2
    exact ⟨rfl, (by decide), (by decide), Or.inl rfl, Or.inr rfl,
      ⟨rfl, rfl⟩, (by decide)⟩
  · -- q1.a3
    refine ⟨?_, ?_, rfl, rfl, rfl, rfl⟩
    · intro _ hPS hF; rw [hPS] at hF; cases hF
    · rintro ⟨_, hPS, hF⟩; rw [hPS] at hF; cases hF
  · -- q1.a4
    have hNoVisCred : ∀ s x : CarrierFidei, ¬ (modelVisumAb s x ∧ modelCreditumAb s x) := by
      intro s x ⟨hV, hC⟩
      cases s with
      | fibra _ => exact False.elim hV
      | univ e =>
        cases e with
        | homo st =>
          cases x with
          | univ _ => exact False.elim hV
          | fibra fx =>
            cases fx <;> try exact False.elim hV
            dsimp [modelVisumAb] at hV
            dsimp [modelCreditumAb] at hC
            rw [hC.2] at hV
            cases hV
        | _ => exact False.elim hV
    refine ⟨rfl, rfl, rfl, ⟨rfl, rfl⟩, rfl, hNoVisCred, hNoVisCred, ?_⟩
    intro s x hComp hC
    cases s with
    | fibra _ => cases hComp
    | univ e =>
      cases e with
      | homo st =>
        cases x with
        | univ _ => exact False.elim hC
        | fibra fx =>
          cases fx <;> try exact False.elim hC
          · dsimp [modelCreditumAb] at hC
            change st.statusViae = .comprehensorBeatus at hComp
            rw [hC.2] at hComp; cases hComp
          · dsimp [modelCreditumAb] at hC
            change st.statusViae = .comprehensorBeatus at hComp
            rw [hC.2] at hComp; cases hComp
      | _ => cases hComp
  · -- q1.a5
    have hSep : ∀ s₁ s₂ x : CarrierFidei, modelScitumAb s₁ x → modelCreditumAb s₂ x → s₁ ≠ s₂ := by
      intro s₁ s₂ x hS hC hEq
      rw [← hEq] at hC
      cases s₁ with
      | fibra _ => exact False.elim hS
      | univ e =>
        cases e with
        | homo st =>
          cases x with
          | univ _ => exact False.elim hS
          | fibra fx =>
            cases fx <;> try exact False.elim hS
            dsimp [modelScitumAb] at hS
            dsimp [modelCreditumAb] at hC
            rw [hS.1] at hC
            exact absurd hC.1 (by decide)
        | _ => exact False.elim hS
    refine ⟨rfl, rfl, ?_, rfl, (fun h => EntitasUniversi.noConfusion h), hSep, ?_, fun _ _ _ => Iff.rfl,
      (by decide), (by decide), ⟨rfl, (by decide)⟩⟩
    · intro p hpQN hDem
      rw [hDem] at hpQN
      cases hpQN
    · intro s x ⟨hS, hC⟩
      exact hSep s s x hS hC rfl
  · -- q1.a6 & q1.a7
    exact ⟨rfl, (fun h => EntitasUniversi.noConfusion h), rfl, fun h => h rfl, fun h => h rfl, rfl,
      Or.inl rfl, (by decide), (by decide), rfl, (by decide), (by decide), (by decide)⟩
  · -- q1.a8, q1.a9, q1.a10
    have hTrin : ∀ p : PersonaDivina, p = .pater ∨ p = .filius ∨ p = .spiritusSanctus := by
      intro p; cases p
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr rfl)
    exact ⟨rfl, rfl, rfl, rfl, ⟨rfl, rfl, rfl⟩, fun p => ⟨Or.inl rfl, hTrin p⟩,
      rfl, rfl, ⟨rfl, rfl⟩, fun _ => Iff.rfl⟩

private theorem q2_holds : Q2Doctrina witnessState := by
  dsimp only [Q2Doctrina, witnessState, omega0OrdoModalis]
  have hTrin : ∀ p : PersonaDivina, p = .pater ∨ p = .filius ∨ p = .spiritusSanctus := by
    intro p; cases p
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr rfl)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q2.a1
    exact ⟨rfl, id, id, rfl, id, id, rfl, id, id, id, rfl, rfl, id, rfl, rfl, id, rfl, rfl, rfl, rfl, id, rfl⟩
  · -- q2.a2
    exact ⟨rfl, fun _ _ => rfl, fun _ _ h => h, fun _ _ => ⟨Iff.rfl, Iff.rfl, Iff.rfl⟩, rfl, rfl, rfl⟩
  · -- q2.a3 & q2.a4
    exact ⟨⟨rfl, (fun h => EntitasUniversi.noConfusion h)⟩, fun _ => ⟨rfl, rfl⟩, Or.inl rfl, id, Or.inr rfl,
      fun _ => rfl, rfl, fun _ hD _ => ⟨hD, hD, hD⟩⟩
  · -- q2.a5 & q2.a6
    have hLex : estLexVera canonicalLexDivina := by
      refine ⟨rfl, ?_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
      dsimp [canonicalLexDivina, witnessUniverse, Ω₀]
      decide
    exact ⟨hLex, rfl, rfl, (by decide), rfl, Or.inr rfl, rfl, (by decide), rfl, (by decide)⟩
  · -- q2.a7 & q2.a8
    exact ⟨fun _ => Or.inl rfl, Or.inr ⟨rfl, rfl⟩, (by decide),
      fun p => ⟨Or.inr rfl, hTrin p⟩, fun _ h => h rfl,
      fun _ => Or.inl rfl, Or.inr ⟨rfl, rfl⟩, (by decide)⟩
  · -- q2.a9 & q2.a10
    refine ⟨Or.inl rfl, Or.inr rfl, (by decide),
      rfl, ⟨rfl, rfl⟩, (by decide), (by decide),
      rfl, rfl, rfl, rfl, fun _ _ => Iff.rfl, ?_⟩
    intro r hOrd
    refine ⟨?_, Iff.rfl⟩
    intro hDim
    rw [hDim] at hOrd
    cases hOrd

private theorem q3_holds : Q3Doctrina witnessState := by
  dsimp only [Q3Doctrina, witnessState, omega0OrdoModalis, canonicalLexDivina]
  have hPraec : ∀ g : GenusPraecepti, g = .negativum ∨ g = .affirmativum := by
    intro g; cases g
    · exact Or.inl rfl
    · exact Or.inr rfl
  exact ⟨⟨rfl, (by decide), (by decide), rfl, rfl⟩,
    ⟨hPraec, rfl, (by decide), Or.inl rfl, Or.inr rfl,
     Or.inl rfl, rfl, Or.inr rfl, (by decide), (by decide),
     fun _ h => h.2, (by decide), (by decide)⟩⟩

/-- Proof that the canonical `Ω₀`-grounded `witnessState` satisfies the full `RespondeoBody` of `ST II-II, qq. 1–3`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody witnessState :=
  ⟨disp_sound, ip_sound, corridor_sound, q1_holds, q2_holds, q3_holds⟩

end FormalSumma.Models.II_II_Q01_Q03_DeFideModel
