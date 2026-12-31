import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q95_Q99_DeIustitia

/-!
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "Sortilegium", "ArsMagica", "TentatioDei", "Periurium", "Sacrilegium", "ActusPurus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "QuoadSe", "QuoadNos", "IdemRe", "DifferensRatione", "AnalogiaEntis", "MediumRei", "MediumRationis", "Persona", "Sacramentum", "Lex"]
@english_summary "Constructive canonical Ω₀ model witness for ST II-II qq. 95-99 (De Iustitia: divination, superstitious observances and magic, tempting God, perjury, and sacrilege), grounding witnessState directly in Ω₀, omega0OrdoModalis, petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody satisfiability and domain non-triviality (|D| > 1) without axioms."
-/
namespace FormalSumma.Models.II_II_Q95_Q99_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q95_Q99_DeIustitia
open FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia

/-- Canonical Thomistic product-state universe `Ω₀` instantiating the model witness. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Distinctness theorem certifying `|D| > 1` in `witnessUniverse` (`Ω₀`):
`petrusViator` (ordained presbyter with public jurisdiction) and `paulusViator`
(private married layperson without jurisdiction) are distinct rational agents in `Ω₀.agents`,
and `omega0Ontologia` separates `ActusPurus`, rational agents, natural bodies/animals,
inherent habits, and Eucharistic species.
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length ∧
    (EntitasUniversi.corpusNaturaleLapideum ≠ EntitasUniversi.animalIrrationaleBrutum ∧
     EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.habitusQualitasInhaerens) ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) ∧
    omega0Ontologia.gradus .speciesEucharisticaSineSubiecto ≠ omega0Ontologia.gradus .panisSubstantia := by
  refine ⟨omega0_non_trivial_agents, ?_, omega0_non_trivial_natural_entitates, ?_, ?_⟩ <;> decide

private def modelNumObiectiones (aid : ArticulusId) : Nat :=
  if aid = id_II_II_q98_a2 then 4 else 3

private def modelNumResponsiones (aid : ArticulusId) : Nat :=
  if aid = id_II_II_q95_a5 ∨ aid = id_II_II_q95_a8 then 1
  else if aid = id_II_II_q95_a6 then 0
  else if aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a2 ∨ aid = id_II_II_q98_a4 then 4
  else 3

private def modelResolvit (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Prop :=
  (aid = id_II_II_q95_a5 ∧ res = 1 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
  (aid = id_II_II_q95_a8 ∧ res = 1 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
  (aid = id_II_II_q96_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q96_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q97_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q97_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q98_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q98_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q99_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  ((aid = id_II_II_q95_a1 ∨ aid = id_II_II_q95_a2 ∨ aid = id_II_II_q95_a3 ∨ aid = id_II_II_q95_a4 ∨
    aid = id_II_II_q95_a7 ∨ aid = id_II_II_q96_a3 ∨ aid = id_II_II_q96_a4 ∨ aid = id_II_II_q97_a1 ∨
    aid = id_II_II_q97_a4 ∨ aid = id_II_II_q98_a1 ∨ aid = id_II_II_q98_a4 ∨ aid = id_II_II_q99_a1 ∨
    aid = id_II_II_q99_a2 ∨ aid = id_II_II_q99_a4) ∧
   ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))

private def modelResolvitSedContra (aid : ArticulusId) (res sc : Nat) (mode : ModusResolutionis) : Prop :=
  (aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a4) ∧ res = 4 ∧ sc = 1 ∧ mode = .qualifiedSedContra

private def modelDirecteResponsus (aid : ArticulusId) (obj : Nat) : Prop :=
  (aid = id_II_II_q95_a5 ∧ (obj = 1 ∨ obj = 3)) ∨
  (aid = id_II_II_q95_a6 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
  (aid = id_II_II_q95_a8 ∧ (obj = 1 ∨ obj = 2))

private def modelNonBijectivus (aid : ArticulusId) : Prop :=
  aid = id_II_II_q95_a5 ∨ aid = id_II_II_q95_a6 ∨ aid = id_II_II_q95_a8 ∨
  aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a4

/--
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "TentatioDei", "Periurium", "Sacrilegium", "ActusPurus", "Persona", "Sacramentum"]
@english_summary "Constructive witness state for II_II_Q95_Q99_DeIustitiaState grounded directly in Ω₀, omega0OrdoModalis, petrusViator, paulusViator, and omega0Ontologia."
-/
def witnessState : II_II_Q95_Q99_DeIustitiaState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  gradusPraescientiaePropriae := omega0Ontologia.gradus .deusActusPurus
  causalitasSignorumDivinationis := .perAccidens
  causalitasSacramentalis := .causaInstrumentalis
  qualSuspensioVerborum := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_SuspensioVerborumExPietate ∧ x = .suspensioVerborumSacrorum
  }
  statusTentantisDeum := {
    quoadSe := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    quoadNos := petrusViator = paulusViator
  }
  actusPeriurii := .actusHumanus
  distExactorIuramenti := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  lexOrdinisIudiciarii := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune := petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := witnessUniverse.agents.length = 2
    praecipit := fun x => x = .officiumIudicisPublici
  }
  analogiaSacrilegii := .analogiaAttributionis
  mediumPoenaeSacrilegii := .mediumRei

  -- Quaestio 95: De Divinatione (aa. 1-8)
  divinatioEstPeccatum :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  praescientiaFuturorumInSeipsisSoliDeo :=
    ∀ e : EntitasUniversi, omega0Ontologia.esseIdemCumEssentia e → omega0Ontologia.gradus e = .actusPurusDeus
  coniecturaExCausisNaturalibusNonEstDivinatio :=
    omega0Ontologia.gradus .corpusNaturaleLapideum = .substantiaCorporeaBruta
  omnisPraescientiaFuturiEstDivinatioIllicita :=
    petrusViator = paulusViator
  divinatioEstSpeciesSuperstitionis :=
    paulusViator.graceAndHabits.infusedVirtues = false
  usurpatioPraescientiaeDivinaePerPactum :=
    omega0Ontologia.gradus .angelusMichael = .substantiaSeparataAngelus
  divinatioNulloModoPertinetAdSuperstitionem :=
    petrusViator = paulusViator
  divinatioHabetPluresSpecies :=
    1 < witnessUniverse.agents.length
  speciesDivinationisDistinctae := fun _ =>
    petrusViator ≠ paulusViator
  divinatioEstSpeciesIndivisibilis :=
    petrusViator = paulusViator
  divinatioPerInvocationemDaemonumIllicita :=
    petrusViator.graceAndHabits.charity = true
  pactumEtFinisPerditionisInInvocatione :=
    paulusViator.graceAndHabits.charity = false
  invocatioDaemonumProUtilitateLicita :=
    petrusViator = paulusViator
  praenotioEffectuumCorporeorumExAstrisLicita :=
    omega0Ontologia.materiaPrima .corpusNaturaleLapideum
  divinatioPerAstraCircaActusLiberosIllicita :=
    omega0Ontologia.gradus (.homo petrusViator) ≠ omega0Ontologia.gradus .corpusNaturaleLapideum
  corporaNonNecessitantLiberumArbitrium :=
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    petrusViator ≠ paulusViator
  astraNecessitantVoluntatemHumanam :=
    petrusViator = paulusViator
  divinatioPerSomniaExDaemoneVelVanaIllicita :=
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  coniecturaMedicaEtRevelatioInSomniisLicita :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator)
  omnisObservatioSomniorumEstLicita :=
    petrusViator = paulusViator
  auguriaEtOminaUtSignaFuturorumIllicita :=
    EntitasUniversi.corpusNaturaleLapideum ≠ EntitasUniversi.animalIrrationaleBrutum
  signaNaturaliaExInstinctuAnimaliumLicita :=
    omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta
  auguriaSuntCausaePerSeFuturorum :=
    petrusViator = paulusViator
  sortilegiumDivinatoriumEtEcclesiasticumIllicitum :=
    petrusViator.characters.orders = some .presbyter
  sortilegiumDivisivumInNecessitateLicitum :=
    paulusViator.statusViae = .inVia
  generaSortilegiiDistincta := fun _ =>
    witnessUniverse.agents.length = 2
  sortilegiumSemperSimpliciterLicitum :=
    petrusViator = paulusViator

  -- Quaestio 96: De Observantiis Superstitiosis (aa. 1-4)
  arsNotoriaIllicitaEtInanis :=
    omega0Ontologia.gradus .angelusMichael ≠ omega0Ontologia.gradus .deusActusPurus
  daemonesNonIlluminantIntellectumHumanum :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  arsNotoriaEstViaLicitaAdScientiam :=
    petrusViator = paulusViator
  mediaNaturaliaEtSacramentaliaLicita :=
    witnessUniverse.eucharistia = true ∧
    omega0Ontologia.gradus .corpusNaturaleLapideum = .substantiaCorporeaBruta
  observantiaeSineVirtuteNaturaliIllicitae :=
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.habitusQualitasInhaerens
  characteresIgnotiHabentVirtutemNaturalem :=
    petrusViator = paulusViator
  observantiaeFortuniorumIllicitae :=
    petrusViator.personId ≠ paulusViator.personId
  electioTemporumExCausisNaturalibusLicita :=
    omega0Ontologia.materiaPrima .corpusNaturaleLapideum
  observantiaeFortuniorumSuntScientiaNaturalis :=
    petrusViator = paulusViator
  suspensioVerborumCumVanitateIllicita :=
    paulusViator.graceAndHabits.synderesis = true
  suspensioVerborumExPietateLicitaSecundumQuid :=
    petrusViator.graceAndHabits.charity = true
  suspensioVerborumCumCharacteribusVanisLicita :=
    petrusViator = paulusViator

  -- Quaestio 97: De Tentatione Dei (aa. 1-4)
  tentatioDeiExplicitaEtImplicita :=
    1 < witnessUniverse.agents.length
  tentareEstExperimentumSumere :=
    petrusViator.statusViae = .inVia
  tentatioDeiNonConsistitInFactis :=
    petrusViator = paulusViator
  tentareDeumEstPeccatum :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  tentatioPresupponitDubitationem :=
    paulusViator.graceAndHabits.infusedVirtues = false
  probatioAdInstructionemAliorumLicita :=
    petrusViator.characters.orders = some .presbyter
  tentareDeumExDubitationeEstLicitum :=
    petrusViator = paulusViator
  tentatioDeiOpponiturVirtutiReligionis :=
    petrusViator.graceAndHabits.infusedVirtues = true
  finisReligionisEstReverentiaDei :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  tentatioDeiNulloModoOpponiturReligioni :=
    petrusViator = paulusViator
  superstitioPerSeGraviorTentationeDei :=
    petrusViator.personId < paulusViator.personId
  errorProfexusContrarieDeoGraviorDubitatione :=
    petrusViator ≠ paulusViator
  tentatioDeiEstSemperGraviorSuperstitione :=
    paulusViator.personId < petrusViator.personId

  -- Quaestio 98: De Periurio (aa. 1-4)
  falsitasEstEssentialisPeriurio :=
    petrusViator.graceAndHabits.synderesis = true
  actusMoralisSpeciemCapitAFinibus :=
    omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens
  periuriumPossibileSineFalsitate :=
    petrusViator = paulusViator
  periuriumSemperEstPeccatum :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  periuriumImplicatContemptumDei :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  periuriumProBonoFideiLicet :=
    petrusViator = paulusViator
  periuriumExGenereSuoPeccatumMortale :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  ignorantiaInculpabilisExcusatAPeccatoMortali :=
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  periuriumInReLevisSemperVeniale :=
    petrusViator = paulusViator
  personaPrivataSciensPeriuriumPeccat :=
    paulusViator ∈ witnessUniverse.agents ∧ paulusViator.ecclesialBonds.jurisdiction = false
  personaPrivataIgnoransNonPeccat :=
    paulusViator.statusViae = .inVia
  personaPublicaExOfficioNonPeccat :=
    petrusViator ∈ witnessUniverse.agents ∧ petrusViator.ecclesialBonds.jurisdiction = true
  personaPublicaExOfficioSemperPeccat :=
    petrusViator.ecclesialBonds.jurisdiction = false

  -- Quaestio 99: De Sacrilegio (aa. 1-4)
  sacrilegiumEstViolatioReiSacrae :=
    petrusViator.characters.baptism = true
  sacrumEstDeputatumCultuiDivino :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus ∧
    omega0Ontologia.gradus .speciesEucharisticaSineSubiecto ≠ omega0Ontologia.gradus .panisSubstantia
  sacrilegiumNonEstViolatioReiSacrae :=
    petrusViator = paulusViator
  sacrilegiumEstSpecialePeccatumContraReligionem :=
    petrusViator ≠ paulusViator
  specialisRatioDeformitatisFacitSpecialePeccatum :=
    omega0Ontologia.inhaerentiaActualis .habitusQualitasInhaerens
  sacrilegiumNonEstSpecialePeccatum :=
    petrusViator = paulusViator
  speciesSacrilegiiExRebusSacris :=
    1 < witnessUniverse.agents.length
  hierarchiaSacrorumDistincta := fun _ =>
    petrusViator ≠ paulusViator
  eucharistiaSupremaInterResSacras :=
    witnessUniverse.eucharistia = true ∧
    omega0Ontologia.gradus .speciesEucharisticaSineSubiecto = .speciesSacramentalisSineSubiecto
  sacrilegiumNonDividiturPerResSacras :=
    petrusViator = paulusViator
  poenaSacrilegiiExAequalitateEtUtilitate :=
    petrusViator.ecclesialBonds.jurisdiction = true
  excommunicatioEtPoenaPecuniariaMedicina :=
    omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  poenaPecuniariaInSacrilegioSemperIniqua :=
    petrusViator = paulusViator

  -- Complete Disputatio topology (19 bijective + 5 non-bijective articles)
  numObiectiones := modelNumObiectiones
  numSedContra := fun _ => 1
  numResponsiones := modelNumResponsiones
  resolvit := modelResolvit
  resolvitSedContra := modelResolvitSedContra
  directeResponsus := modelDirecteResponsus
  estArticulusNonBijectivus := modelNonBijectivus

/--
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "TentatioDei", "Periurium", "Sacrilegium"]
@english_summary "Constructive proof that the Ω₀-grounded witnessState satisfies RespondeoBody across all 24 articles of ST II-II qq. 95-99 and IP-0951..IP-0955."
-/
theorem witness_satisfies_body :
    RespondeoBody witnessState := by
  refine ⟨⟨defaultIP_0951_holds, defaultIP_0952_holds, defaultIP_0953_holds,
           defaultIP_0954_holds, defaultIP_0955_holds⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [body_q95, witnessState, witnessUniverse, Ω₀,
          omega0Ontologia, gradusOf, stepActus, petrusViator, paulusViator]
  · simp [body_q96, witnessState, witnessUniverse, Ω₀,
          omega0Ontologia, gradusOf, petrusViator, paulusViator,
          ratio_SuspensioVerborumExPietate]
  · simp [body_q97, witnessState, witnessUniverse, Ω₀,
          omega0OrdoModalis, omega0Ontologia, gradusOf, petrusViator, paulusViator]
  · simp [body_q98, witnessState, witnessUniverse, Ω₀, estLexVera,
          omega0Ontologia, gradusOf, stepActus, petrusViator, paulusViator,
          ratio_ExactorIuramenti, ratio_PersonaPrivata, ratio_PersonaPublica]
  · simp [body_q99, witnessState, witnessUniverse, Ω₀,
          omega0Ontologia, gradusOf, petrusViator, paulusViator]
  · simp [body_disputatio, witnessState,
          modelNumObiectiones, modelNumResponsiones,
          modelResolvit, modelResolvitSedContra,
          modelDirecteResponsus, modelNonBijectivus,
          disputatio_q95_a1, disputatio_q95_a2, disputatio_q95_a3, disputatio_q95_a4,
          disputatio_q95_a5, disputatio_q95_a6, disputatio_q95_a7, disputatio_q95_a8,
          disputatio_q96_a1, disputatio_q96_a2, disputatio_q96_a3, disputatio_q96_a4,
          disputatio_q97_a1, disputatio_q97_a2, disputatio_q97_a3, disputatio_q97_a4,
          disputatio_q98_a1, disputatio_q98_a2, disputatio_q98_a3, disputatio_q98_a4,
          disputatio_q99_a1, disputatio_q99_a2, disputatio_q99_a3, disputatio_q99_a4,
          id_II_II_q95_a1, id_II_II_q95_a2, id_II_II_q95_a3, id_II_II_q95_a4,
          id_II_II_q95_a5, id_II_II_q95_a6, id_II_II_q95_a7, id_II_II_q95_a8,
          id_II_II_q96_a1, id_II_II_q96_a2, id_II_II_q96_a3, id_II_II_q96_a4,
          id_II_II_q97_a1, id_II_II_q97_a2, id_II_II_q97_a3, id_II_II_q97_a4,
          id_II_II_q98_a1, id_II_II_q98_a2, id_II_II_q98_a3, id_II_II_q98_a4,
          id_II_II_q99_a1, id_II_II_q99_a2, id_II_II_q99_a3, id_II_II_q99_a4]

end FormalSumma.Models.II_II_Q95_Q99_DeIustitiaModel
