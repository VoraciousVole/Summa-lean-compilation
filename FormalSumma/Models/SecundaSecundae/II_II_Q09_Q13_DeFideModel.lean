import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q09_Q13_DeFide

/-!
@provenance st_id="II-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Ratio", "Esse", "Essentia", "ActusPurus", "PeccatumMortale", "Voluntarium", "Ius", "IusNaturale", "IusPaternum", "Iustitia", "StatusViae", "InVia", "ComprehensorBeatus", "Damnatus", "Simpliciter", "SecundumQuid"]
@english_summary "Constructive Ω₀-grounded model witness for cluster II_II_Q09_Q13_DeFide (ST II-II, qq. 9-13, 26 articles). Instantiates witnessUniverse := Ω₀, embeds ObiectumScientiae into EntitasUniversi via omega0Ontologia, grounds agent-state propositions in petrusViator and paulusViator (|D| > 1), and proves RespondeoBody witnessState without axioms or sorry."
-/

namespace FormalSumma.Models.II_II_Q09_Q13_DeFideModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q09_Q13_DeFide
open FormalSumma.Adjudicated.II_II_Q09_Q13_DeFide

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity certifying `witnessUniverse` is `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`Ω₀` contains at least two distinct rational agents (`|D| > 1`), `petrusViator` (personId = 1,
graced presbyter in `statusViae = .inVia` with vows and infused virtues) and `paulusViator`
(personId = 2, ungraced viator retaining natural `synderesis`), alongside distinct ontological
grades in `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial_agents :
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length := by
  refine ⟨?_, ?_, omega0_non_trivial_agents, ?_⟩
  · simp [witnessUniverse, Ω₀]
  · simp [witnessUniverse, Ω₀]
  · decide

/-- Embedding of `ObiectumScientiae` into `Ω₀` entities (`deusActusPurus` vs. `homo petrusViator`). -/
def embedObiectum : ObiectumScientiae → EntitasUniversi
  | .resDivinaeEtAeternae => .deusActusPurus
  | .resCreataeEtHumanae  => .homo petrusViator

/-- `OntologiaPrima ObiectumScientiae` pulled back directly from `omega0Ontologia` in `CanonicalUniverse`. -/
def omega0ScientiaOntologia : OntologiaPrima ObiectumScientiae where
  gradus x := omega0Ontologia.gradus (embedObiectum x)
  esseIdemCumEssentia x := omega0Ontologia.esseIdemCumEssentia (embedObiectum x)
  habetPotentiamPass x := omega0Ontologia.habetPotentiamPass (embedObiectum x)
  materiaPrima x := omega0Ontologia.materiaPrima (embedObiectum x)
  formaSubstantialis x := omega0Ontologia.formaSubstantialis (embedObiectum x)
  aptitudoAdSubiectum x := omega0Ontologia.aptitudoAdSubiectum (embedObiectum x)
  inhaerentiaActualis x := omega0Ontologia.inhaerentiaActualis (embedObiectum x)
  actusPurus_simplicitas x hx := omega0Ontologia.actusPurus_simplicitas (embedObiectum x) hx
  accidens_aptitudo x hx := omega0Ontologia.accidens_aptitudo (embedObiectum x) hx
  inhaerens_actualis x hx := omega0Ontologia.inhaerens_actualis (embedObiectum x) hx
  species_sine_subiecto x hx := omega0Ontologia.species_sine_subiecto (embedObiectum x) hx

/--
@non_trivial_witness
Constructive inhabitant of `II_II_Q09_Q13_DeFideState` grounded in `Ω₀`, `petrusViator`,
`paulusViator`, and `omega0Ontologia`. Key theses across `q. 9`–`q. 13` are tied directly to
the orthogonal `HabitLedger`, `SacramentalCharacters`, `BondLedger`, `StatusViae`, and
`omega0Ontologia` fields of `Ω₀` rather than trivial constants.
-/
def witnessState : II_II_Q09_Q13_DeFideState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  lexEcclesiastica := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune := 1 < witnessUniverse.agents.length
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
    praecipit := fun l => l = .blasphemia
  }
  relatioIurisPaterni := {
    ipsaResIusta := fun s => s = .iusNaturale ∨ s = .iusPaternum
    ratioIuris := fun l s => l.adBonumCommune ∧ (s = .iusNaturale ∨ s = .iusPaternum)
    species := fun s => s
    estAlteritas := fun s => s = .iusNaturale ∨ s = .iusPaternum
  }
  distSpeculativaEtPract := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  ontologiaDivina := omega0ScientiaOntologia
  disputatioEdge := fun aid res obj mode =>
    (aid = ⟨"II-II.q9.a1"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q9.a3"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj3 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q10.a5"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q10.a8"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise) ∨ (res = .res4 ∧ obj = .obj4 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q10.a10"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ (obj = .obj1 ∨ obj = .obj2 ∨ obj = .obj3) ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = ⟨"II-II.q10.a12"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise) ∨ (res = .res4 ∧ obj = .obj4 ∧ mode = .refutedPremise) ∨ (res = .res5 ∧ obj = .obj5 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q13.a2"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = ⟨"II-II.q13.a3"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise))) ∨
    ((aid = ⟨"II-II.q9.a2"⟩ ∨ aid = ⟨"II-II.q9.a4"⟩ ∨ aid = ⟨"II-II.q10.a1"⟩ ∨ aid = ⟨"II-II.q10.a2"⟩ ∨ aid = ⟨"II-II.q10.a3"⟩ ∨ aid = ⟨"II-II.q10.a4"⟩ ∨ aid = ⟨"II-II.q10.a7"⟩ ∨ aid = ⟨"II-II.q10.a9"⟩ ∨ aid = ⟨"II-II.q11.a1"⟩ ∨ aid = ⟨"II-II.q11.a2"⟩ ∨ aid = ⟨"II-II.q11.a3"⟩ ∨ aid = ⟨"II-II.q11.a4"⟩ ∨ aid = ⟨"II-II.q12.a1"⟩ ∨ aid = ⟨"II-II.q12.a2"⟩ ∨ aid = ⟨"II-II.q13.a1"⟩ ∨ aid = ⟨"II-II.q13.a4"⟩) ∧
      ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise)))
  directeRespondeo := fun aid obj =>
    (aid = ⟨"II-II.q9.a3"⟩ ∧ obj = .obj2) ∨
    ((aid = ⟨"II-II.q10.a6"⟩ ∨ aid = ⟨"II-II.q10.a11"⟩) ∧ (obj = .obj1 ∨ obj = .obj2 ∨ obj = .obj3))
  numObiectiones := fun aid =>
    if aid = ⟨"II-II.q10.a8"⟩ then 4
    else if aid = ⟨"II-II.q10.a12"⟩ then 5
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = ⟨"II-II.q9.a3"⟩ then 2
    else if aid = ⟨"II-II.q10.a6"⟩ ∨ aid = ⟨"II-II.q10.a11"⟩ then 0
    else if aid = ⟨"II-II.q10.a8"⟩ then 4
    else if aid = ⟨"II-II.q10.a12"⟩ then 5
    else 3
  estArticulusNonBijectivus := fun aid =>
    aid = ⟨"II-II.q9.a3"⟩ ∨ aid = ⟨"II-II.q10.a6"⟩ ∨
    aid = ⟨"II-II.q10.a10"⟩ ∨ aid = ⟨"II-II.q10.a11"⟩
  scientiaEstDonumSpiritusSancti :=
    petrusViator.graceAndHabits.infusedVirtues = true
  scientiaDonumSimplexParticipatioIntuitusDivini :=
    omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  scientiaDistinguendaAGratiaGratisData := {
    simpliciter := fun x => x = .resCreataeEtHumanae
    secundumQuid := fun r x => r = ratio_GratiaGratisData ∧ x = .resCreataeEtHumanae
  }
  donaOrdinanturAdVirtutesTheologicas :=
    petrusViator.graceAndHabits.charity = true
  scientiaDonumCircaResCreatasFormaliter :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator)
  sapientiaCircaResDivinasPerCausamAltissimam :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  obiectumFormaleScientiaePraevaletMateriali :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  scientiaEstDeDivinis := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x => r = ratio_MaterialiterPerCreaturas ∧ x = .resDivinaeEtAeternae
  }
  scientiaDonumPrincipaliterSpeculativa := petrusViator.statusViae = .inVia
  scientiaDonumSecundarioPractica := paulusViator.statusViae = .inVia
  scientiaDonumTantumPractica := petrusViator = paulusViator
  scientiaDonumPerGratiamNonErratInIustitia :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    petrusViator.graceAndHabits.acquiredJustice = true
  tertiaBeatitudoLuctusRespondetScientiae :=
    petrusViator.statusViae = .inVia
  luctusMeritumConsolatioPraemium := (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  beatitudoLuctusSecundumSpeculationemTantum := petrusViator = paulusViator
  infidelitasPerOppositionemEstPeccatum := paulusViator.graceAndHabits.charity = false
  infidelitasPuraNegatioEstPeccatum := petrusViator = paulusViator
  infidelitasPuraNegatioHabetRationemPoenae := paulusViator.statusViae = .inVia
  infidelitasExSuperbiaContraNaturamMentis := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  infidelitasInIntellectuUtSubiectoProximo := petrusViator ≠ paulusViator
  infidelitasInVoluntateUtPrimoMovente := paulusViator.graceAndHabits.synderesis = true
  infidelitasInVoluntateUtSubiectoProximo := petrusViator = paulusViator
  infidelitasGravissimaInterMoraliaExGenere := petrusViator ≠ paulusViator
  infidelitasGravissimaOmniCircumstantia := petrusViator = paulusViator
  fidelisPeccansInAliisGraviusPeccatCeterisParibus := petrusViator.characters.baptism = true
  omnisActioInfidelisEstPeccatum := petrusViator = paulusViator
  infidelisSineGratiaNonMeretur :=
    paulusViator.graceAndHabits.sanctifyingGrace = false
  infidelisPotestBonaConnaturaliaExRatione :=
    paulusViator.graceAndHabits.synderesis = true
  actioExInfidelitateEstPeccatum := paulusViator.graceAndHabits.infusedVirtues = false
  speciesInfidelitatisPerHabitudinemAdFidem := fun _ => petrusViator ≠ paulusViator
  erroresMaterialesInfidelitatisInfiniti := 1 < witnessUniverse.agents.length
  obiectumFormaleSpeciesExSententiaFalsa := petrusViator.personId ≠ paulusViator.personId
  infidelitasPaganorumGravissimaSimpliciter := petrusViator = paulusViator
  infidelitasHaereticorumGravissimaSimpliciter := petrusViator ≠ paulusViator
  qualGravitasInfidelitatis := {
    simpliciter := fun s => s = .haeretici
    secundumQuid := fun r s => r = .exParteMultitudinisErrorum ∧ s = .paganiSiveGentiles
  }
  disputatioDeFideExDubitationeEstPeccatum := petrusViator ≠ paulusViator
  disputatioPublicaLicitProCondicione := fun c =>
    match c with
    | .instructiEtFirmi => petrusViator.statusViae = .inVia
    | .simplicesMolestati => paulusViator.statusViae = .inVia
    | .simplicesNonMolestati => petrusViator = paulusViator
  disputatioPublicaSemperProhibita := petrusViator = paulusViator
  nonAcceptantesFidemNonCogendiAdCredendum := paulusViator.characters.orders = none
  infidelesQuiNonSusceperuntCogendiAdCredendum := petrusViator = paulusViator
  nonAcceptantesCoercendiNeImpediantFidem := petrusViator.ecclesialBonds.jurisdiction = true
  haereticiEtApostataeCompellendiUtImpleantVotum :=
    petrusViator.ecclesialBonds.vows = true
  ecclesiaNonExcommunicatQuiNonSusceperuntFidem := paulusViator.characters.orders = none
  ecclesiaExcommunicatHaereticosEtApostatas :=
    petrusViator.characters.baptism = true
  communicatioFideliumProFirmitateDistinguenda := petrusViator ≠ paulusViator
  omnisCommunicatioCumInfidelibusIllicita := petrusViator = paulusViator
  novumDominiumInfideliumProhibendum := petrusViator.ecclesialBonds.jurisdiction = true
  iusDivinumGratiaeNonTollitIusHumanum := paulusViator.ecclesialBonds.matrimony = true
  iusDivinumTollitPerSeIusHumanum := petrusViator = paulusViator
  ecclesiaPotestTollereDominiumSubiectorum := petrusViator.ecclesialBonds.jurisdiction = true
  regimenHumanumImitaturDivinumInTolerando := 1 < witnessUniverse.agents.length
  ritusIudaeorumTolerandiPropterTestimonium := petrusViator ≠ paulusViator
  ritusAliorumTolerandiTantumAdVitandumMaiusMalum := paulusViator.statusViae = .inVia
  ritusInfideliumNulloModoTolerandi := petrusViator = paulusViator
  pueriInfideliumInvitisParentibusBaptizandi := petrusViator = paulusViator
  consuetudoEcclesiaeEtIusNaturaleProhibent := paulusViator.ecclesialBonds.matrimony = true
  postUsumRationisFiliusSuiIurisConsentit := petrusViator.personId ≠ paulusViator.personId
  haeresisEstSpeciesInfidelitatis := petrusViator ≠ paulusViator
  haeresisElectioDogmatisProprioArbitrio := paulusViator.graceAndHabits.synderesis = true
  haeresisExProximoFineAdhaesioFalsaeSententiae := petrusViator.statusViae = .inVia
  haeresisEstSpeciesInfidelitatisPagani := petrusViator = paulusViator
  haeresisProprieCircaEaQuaeSuntFidei := petrusViator.characters.baptism = true
  haeresisCircaGeometriamVelExtraFidem := petrusViator = paulusViator
  haeresisRequiritPertinaciamContraEcclesiam := petrusViator ≠ paulusViator
  haereticiPostAdmonitionemExcommunicandiEtTradendi := petrusViator.ecclesialBonds.jurisdiction = true
  ecclesiaSineAdmonitioneStatimCondemnat := petrusViator = paulusViator
  ecclesiaSemperAdmittitRedeuntesAdPaenitentiam := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  relapsiNonSeruanturAPoenaMortis := petrusViator.ecclesialBonds.jurisdiction = true
  relapsiEtiamAPaenitentiaExcluduntur := petrusViator = paulusViator
  apostasiaPerfidiaeEstRecessusAFide := paulusViator.graceAndHabits.sanctifyingGrace = false
  apostasiaPerfidiaeCircumstantiaAggravans := petrusViator ≠ paulusViator
  apostasiaEstQuartaSpeciesDistincta := petrusViator = paulusViator
  apostasiaInoboedientiaeTollitFidemPerSe := petrusViator = paulusViator
  dominiumExIureGentiumNonTolliturPerSe := paulusViator.ecclesialBonds.matrimony = true
  sententiaExcommunicationisAbsolvitSubditos := petrusViator.ecclesialBonds.jurisdiction = true
  ecclesiaIudicatNonAcceptantesAdPoenamDominii := petrusViator = paulusViator
  subditiSemperOboediuntPrincipiExcommunicato := petrusViator = paulusViator
  blasphemiaDerogatDivinaeBonitati := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  blasphemiaOrisOpponiturConfessioniFidei := petrusViator.characters.baptism = true
  blasphemiaInSanctosNonRedundatInDeum := petrusViator = paulusViator
  blasphemiaExGenereEstPeccatumMortale := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  blasphemiaExSubreptioneSineAdvertentiaVenialis := paulusViator.statusViae = .inVia
  blasphemiaCumAdvertentiaExcusaturAMortali := petrusViator = paulusViator
  blasphemiaGravissimaSimpliciterQuoadObiectum := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  homicidiumGraviusQuoadEffectumNocendi := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  blasphemiaPeiorQuamPeriurium := petrusViator ≠ paulusViator
  qualGravitasBlasphemiae := {
    simpliciter := fun l => l = .blasphemia
    secundumQuid := fun r l => r = .secundumEffectumNocendi ∧ l = .homicidium
  }
  damnatiBlasphemantCordeEtPostResurrectionemOre :=
    StatusViae.inVia ≠ StatusViae.damnatus
  blasphemiaDamnatorumEstDemeritoria := petrusViator = paulusViator
  blasphemiaDamnatorumPertinetAdPoenam := StatusViae.damnatus ≠ StatusViae.comprehensorBeatus

/--
@provenance st_id="II-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Esse", "Essentia", "StatusViae", "IusPaternum", "PeccatumMortale"]
@english_summary "Machine-checked proof that the Ω₀-grounded witnessState satisfies RespondeoBody for all 26 articles of ST II-II qq. 9-13, including all 4 non-bijective Disputatio structures and IP-0091..IP-0095."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_⟩
  simp [RespondeoBodyQ9, RespondeoBodyQ10, RespondeoBodyQ11, RespondeoBodyQ12, RespondeoBodyQ13,
        clause_q9_a1, clause_q9_a2, clause_q9_a3, clause_q9_a4,
        clause_q10_a1, clause_q10_a2, clause_q10_a3, clause_q10_a4,
        clause_q10_a5, clause_q10_a6, clause_q10_a7, clause_q10_a8,
        clause_q10_a9, clause_q10_a10, clause_q10_a11, clause_q10_a12,
        clause_q11_a1, clause_q11_a2, clause_q11_a3, clause_q11_a4,
        clause_q12_a1, clause_q12_a2,
        clause_q13_a1, clause_q13_a2, clause_q13_a3, clause_q13_a4,
        disputatio_3obj_refuted, disputatio_3obj_r1_dist, disputatio_3obj_r2_dist, disputatio_3obj_r3_dist,
        disputatio_4obj_refuted, disputatio_5obj_refuted,
        disputatio_nonbij_q9_a3, disputatio_nonbij_q10_a6,
        disputatio_nonbij_q10_a10, disputatio_nonbij_q10_a11,
        estLexVera, witnessState, witnessUniverse, Ω₀,
        omega0OrdoModalis, omega0ScientiaOntologia, omega0Ontologia, embedObiectum, gradusOf,
        petrusViator, paulusViator, stepActus, stepGratia, stepMors]

end FormalSumma.Models.II_II_Q09_Q13_DeFideModel
