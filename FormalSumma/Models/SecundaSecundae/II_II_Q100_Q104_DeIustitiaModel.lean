import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q100_Q104_DeIustitia

/-!
@provenance st_id="II-II.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simonia", "Pietas", "Observantia", "Honor", "Dulia", "Latria", "Obedientia", "Imperium", "Ius", "Lex", "Gratia", "Natura", "Intentio", "BonumCommune", "Persona", "Virtus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Constructive witness model for II_II_Q100_Q104_DeIustitia grounded in the canonical Thomistic universe Ω₀, omega0OrdoModalis, petrusViator, paulusViator, and omega0Ontologia, proving joint satisfiability of RespondeoBody across all 23 articles and both non-bijective Disputatio topologies."
-/

namespace FormalSumma.Models.II_II_Q100_Q104_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q100_Q104_DeIustitia
open FormalSumma.Adjudicated.II_II_Q100_Q104_DeIustitia

/-- Canonical universe instantiation for `II_II_Q100_Q104_DeIustitia`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming `witnessUniverse` equals `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) has at least two distinct rational agents (`petrusViator ≠ paulusViator`,
`Ω₀.agents.length > 1`) and distinct ontological grades in `omega0Ontologia` separating
`actusPurusDeus` from created rational substances.
-/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) := by
  decide

/-- Model-local Disputatio edge relation covering all 23 articles (21 bijective + 2 non-bijective). -/
private def witnessResolvit (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Prop :=
  (aid = id_II_II_q100_a1 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨
     (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise) ∨
     (res = 7 ∧ obj = 7 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q100_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
     (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨
     (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q100_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q100_a4 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q100_a5 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q100_a6 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
     (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨
     (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise) ∨
     (res = 7 ∧ obj = 7 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q101_a1 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q101_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q101_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q101_a4 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q102_a1 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q102_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q102_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q103_a1 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q103_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q103_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q103_a4 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q104_a1 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q104_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q104_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q104_a4 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q104_a5 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q104_a6 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid)))

/--
@provenance st_id="II-II.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simonia", "Pietas", "Observantia", "Dulia", "Obedientia", "Persona"]
@english_summary "Constructive II_II_Q100_Q104_DeIustitiaState witness grounded directly in Ω₀, omega0OrdoModalis, petrusViator, paulusViator, and omega0Ontologia."
-/
def witnessState : II_II_Q100_Q104_DeIustitiaState where
  ip := defaultIP
  causalitasDeiSacramentalis := .causaPrincipalis
  causalitasMinistrorumSacramentalis := .causaInstrumentalis
  ordoMinistrorumEpiscopus := .episcopus
  causalitasSimoniaeInAnnexis := .perSe
  causalitasSubventionisPietatis := .perAccidens
  qualVenditioSustentationis := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_ProSustentationeExStatuto ∧ x = .stipendiumSustentationisMinistrorum
  }
  qualAnnexumVendibile := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_NonUtAnnexumSpirituali ∧ x = .annexumOrdinatumAdSpirituale
  }
  qualSubventioPietatis := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_AccidentaliterExNecessitate ∧ x = .pietasErgaParentesInNecessitate
  }
  qualOmissioPietatis := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_ImpediensCultumDei ∧ x = .pietasInPraeceptoDivinoContrario
  }
  qualComparatioObservantiaePietatis := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_InGubernationePublica ∧ x = .observantiaErgaDignitates
  }
  qualHonorCorporalis := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_CoramHominibusPerSigna ∧ x = .honorCorporalisEtSignificatio
  }
  qualObedientiaPraelatis := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_IntraSphaeramPraelationis ∧ x = .praeceptumSuperiorisHumani
  }
  distDuliaEtLatria := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  gradusDeiSupremus := omega0Ontologia.gradus .deusActusPurus
  genusActusObedientiae := .actusHumanus
  ordoModalisObedientiae := omega0OrdoModalis
  lexPotestatisSaecularis := {
    estOrdinatioRationis := witnessUniverse.agents.length > 1
    adBonumCommune := petrusViator ≠ paulusViator
    aCuraCommunitatis := petrusViator ∈ witnessUniverse.agents
    promulgatio := paulusViator ∈ witnessUniverse.agents
    praecipit := fun x => x = .lexSaecularisAdBonumCommune
  }
  speciesIurisObedientiae := .iusNaturale

  -- Quaestio 100 (De Simonia, aa. 1-6)
  simoniaEstStudiosaVoluntasEmendiVelVendendiSpirituale :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  resSpiritualisEstMateriaIndebitaVenditionis :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  praelatusEstDispensatorNonDominusSpiritualium :=
    petrusViator.characters.orders = some .presbyter ∧
    omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  simoniaEstLicitusContractusSecundumSe := petrusViator = paulusViator
  acciperePecuniamProGratiaSacramentaliEstSimonia :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  stipendiumSustentationisMinistrorumLicitum :=
    petrusViator.statusViae = .inVia
  consuetudoPraevaletLegiDivinaeInSacramentis :=
    omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  vendereActusSpiritualesEstSimonia :=
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  exigereDebitaStatutaPostGratuiteCollataLicitum :=
    petrusViator.personId ≠ paulusViator.personId
  detinereSpiritualiaAdExtorquendumPecuniamLicitum :=
    petrusViator.personId = paulusViator.personId
  annexumDependensASpiritualiNulloModoVendibile :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  annexumOrdinatumAdSpiritualeVendibileNonUtAnnexum :=
    paulusViator.statusViae = .inVia
  iusPatronatusVendibileUtAnnexumSpirituali :=
    omega0Ontologia.gradus (.homo paulusViator) = .actusPurusDeus
  muneraSimoniacaTria := fun _ => witnessUniverse.agents.length = 2
  munusALinguaEtAbObsequioFaciuntSimoniacum := petrusViator ≠ paulusViator
  solumMunusAManuFacitSimoniacum := petrusViator = paulusViator
  simoniacusNonPotestRetinereAcquisita := petrusViator.characters.baptism = true
  poenaPrivationisEtDegradationisConveniens := petrusViator.ecclesialBonds.jurisdiction = true
  simoniacusRetinetBeneficiumLicitum := paulusViator.characters.baptism = false

  -- Quaestio 101 (De Pietate, aa. 1-4)
  pietasExtenditurAdParentesEtPatriamPostDeum := witnessUniverse.agents.length > 1
  pietasIncluditConsanguineosEtConcives := paulusViator ∈ witnessUniverse.agents
  pietasSoliDeoVelUniversaliHumanitatiExclusiva := witnessUniverse.agents.length = 0
  pietasExhibetReverentiamEtCultumPerSe := petrusViator.graceAndHabits.acquiredJustice = true
  pietasExhibetSubventionemInNecessitatePerAccidens := paulusViator.graceAndHabits.synderesis = true
  pietasNumquamObligatAdSubventionemParentum := petrusViator.graceAndHabits.acquiredJustice = false
  pietasEstVirtusSpecialisDistincta := petrusViator ≠ paulusViator
  pietasRespicitPrincipiumConnaturalisEssendi :=
    omega0Ontologia.materiaPrima (.homo petrusViator)
  pietasNonEstVirtusSpecialis := petrusViator = paulusViator
  nullaVirtusAlteriusVirtutisContraria := petrusViator.graceAndHabits.charity = true
  religioPraeponderatSiPietasImpeditCultumDei :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  pietasNonOmittendaNisiContraDeum := petrusViator.graceAndHabits.infusedVirtues = true
  pietasEtReligioSemperIncompatibiles := petrusViator.graceAndHabits.charity = false

  -- Quaestio 102 (De Observantia, aa. 1-3)
  observantiaEstVirtusSpecialisDistincta := petrusViator ≠ paulusViator
  personaeInDignitateSuntPrincipiaGubernationis := petrusViator.ecclesialBonds.jurisdiction = true
  observantiaIdemSpecieCumPietate := paulusViator.ecclesialBonds.jurisdiction = true
  observantiaExhibetHonoremPropterExcellentiam := petrusViator ∈ witnessUniverse.agents
  observantiaExhibetCultumPropterGubernationem := paulusViator ∈ witnessUniverse.agents
  observantiaExcluditObedientiamEtServitium := petrusViator = paulusViator
  pietasEstMaiorVirtusQuamObservantiaSimpliciter := petrusViator.personId < paulusViator.personId
  servitiumProBonoCommuniPertinetAdPietatem := witnessUniverse.agents.length = 2
  observantiaEstMaiorPietateSimpliciter := paulusViator.personId < petrusViator.personId

  -- Quaestio 103 (De Dulia, aa. 1-4)
  honorEstTestificatioExcellentiae := petrusViator ≠ paulusViator
  honorCoramHominibusConsistitInSignisCorporalibus :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator)
  honorCoramDeoSufficitMotusCordis :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  honorNumquamSignificaturCorporaliter := petrusViator = paulusViator
  honorDebeturPropterAliquamExcellentiam := witnessUniverse.agents.length > 1
  honoratusNonSemperMaiorOmniModoHonorante := petrusViator.personId ≠ paulusViator.personId
  honorDebeturInferioribusSineUllaExcellentia := petrusViator.personId = paulusViator.personId
  duliaEstVirtusSpecialisDistinctaALatria :=
    omega0Ontologia.gradus (.homo petrusViator) ≠ omega0Ontologia.gradus .deusActusPurus
  duliaEstSpeciesObservantiae := paulusViator ∈ witnessUniverse.agents
  duliaEtLatriaHabentEandemRationemDominii :=
    omega0Ontologia.gradus (.homo petrusViator) = omega0Ontologia.gradus .deusActusPurus
  duliaStrictaEstSpeciesUnicaSubObservantia := petrusViator.statusViae = .inVia
  duliaLateSumptaHabetPluresSpecies := witnessUniverse.agents.length = 2
  duliaStrictaDividiturInPluresSpeciesVirtutum := petrusViator = paulusViator

  -- Quaestio 104 (De Obedientia, aa. 1-6)
  inferioresTenenturObedireSuperioribusExOrdineIuris := witnessUniverse.agents.length > 1
  obedireEstMoveriPerImperiumSuperioris :=
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  homoNulliHominiTeneturObedire := witnessUniverse.agents.length = 0
  obedientiaEstVirtusSpecialis := petrusViator.graceAndHabits.synderesis = true
  obiectumPropriumObedientiaeEstPraeceptum := petrusViator ≠ paulusViator
  obedientiaNonHabetPropriumObiectumVirtutis := petrusViator = paulusViator
  obedientiaEstMaximaInterVirtutesMorales := petrusViator.ecclesialBonds.vows = true
  virtutesTheologicaeSuntMaioresObedientia := petrusViator.graceAndHabits.charity = true
  ordoBonorumRelictorumInObedientia := fun _ => petrusViator ∈ witnessUniverse.agents
  obedientiaEstMaiorVirtutibusTheologicis := paulusViator.graceAndHabits.charity = true
  deoEstObediendumInOmnibus := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  deusEstPrimusMotorOmniumVoluntatum := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  necessitasIustitiaeObediendiDeo := petrusViator.graceAndHabits.acquiredJustice = true
  voluntasHumanaEximiturAbImperioDivino :=
    omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  subditiNonTenenturObedirePraelatisInOmnibus := petrusViator ≠ paulusViator
  praeceptumDeiSemperPraevaletPraeceptoHumano :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo paulusViator)
  actusInternusVoluntatisEtNaturaCorporisExempti :=
    omega0Ontologia.materiaPrima (.homo paulusViator)
  subditiTenenturObedireInExterioribusIntraSphaeram := paulusViator ∈ witnessUniverse.agents
  subditiTenenturObedirePraelatisInOmnibusSineLimite := petrusViator = paulusViator
  fidesChristiNonTollitOrdinemIustitiae :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    petrusViator.graceAndHabits.acquiredJustice = true
  fidelesTenenturObedirePotestatibusSaecularibus := paulusViator.graceAndHabits.synderesis = true
  fidesExcusatFidelesAbObedientiaSaeculari := petrusViator.personId = paulusViator.personId

  -- Disputatio topology (all 23 articles; non-bijective II-II.q101.a2 and II-II.q104.a5)
  numObiectiones := fun aid =>
    if aid = id_II_II_q100_a1 ∨ aid = id_II_II_q100_a6 then 7
    else if aid = id_II_II_q100_a2 then 6
    else if aid = id_II_II_q100_a3 ∨ aid = id_II_II_q100_a5 ∨ aid = id_II_II_q101_a4 ∨
            aid = id_II_II_q103_a2 ∨ aid = id_II_II_q104_a2 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q100_a1 ∨ aid = id_II_II_q100_a6 then 7
    else if aid = id_II_II_q100_a2 then 6
    else if aid = id_II_II_q100_a3 ∨ aid = id_II_II_q100_a5 ∨ aid = id_II_II_q101_a4 ∨
            aid = id_II_II_q103_a2 ∨ aid = id_II_II_q104_a2 then 4
    else 3
  resolvit := witnessResolvit
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q101_a2 ∨ aid = id_II_II_q104_a5

/--
@provenance st_id="II-II.q104.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simonia", "Pietas", "Observantia", "Dulia", "Obedientia"]
@english_summary "Constructive proof that witnessState grounded in Ω₀ satisfies RespondeoBody across all 23 articles."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨⟨defaultIP_1001_holds, defaultIP_1002_holds, defaultIP_1003_holds,
           defaultIP_1004_holds, defaultIP_1005_holds⟩, ?_⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [body_q100, witnessState, witnessUniverse, ratio_ProSustentationeExStatuto,
          ratio_NonUtAnnexumSpirituali, omega0Ontologia, gradusOf,
          Ω₀, petrusViator, paulusViator]
  · simp [body_q101, witnessState, witnessUniverse, ratio_AccidentaliterExNecessitate,
          ratio_ImpediensCultumDei, omega0Ontologia, gradusOf,
          Ω₀, petrusViator, paulusViator]
  · simp [body_q102, witnessState, witnessUniverse, ratio_InGubernationePublica,
          Ω₀, petrusViator, paulusViator]
  · simp [body_q103, witnessState, witnessUniverse, ratio_CoramHominibusPerSigna,
          omega0Ontologia, gradusOf, Ω₀, petrusViator, paulusViator]
  · simp [body_q104, witnessState, witnessUniverse, estLexVera, ratio_IntraSphaeramPraelationis,
          omega0OrdoModalis, omega0Ontologia, gradusOf, Ω₀, petrusViator, paulusViator]
  · simp [body_disputatio,
          disputatio_q100_a1, disputatio_q100_a2, disputatio_q100_a3,
          disputatio_q100_a4, disputatio_q100_a5, disputatio_q100_a6,
          disputatio_q101_a1, disputatio_q101_a2, disputatio_q101_a3, disputatio_q101_a4,
          disputatio_q102_a1, disputatio_q102_a2, disputatio_q102_a3,
          disputatio_q103_a1, disputatio_q103_a2, disputatio_q103_a3, disputatio_q103_a4,
          disputatio_q104_a1, disputatio_q104_a2, disputatio_q104_a3,
          disputatio_q104_a4, disputatio_q104_a5, disputatio_q104_a6,
          witnessState, witnessResolvit,
          id_II_II_q100_a1, id_II_II_q100_a2, id_II_II_q100_a3,
          id_II_II_q100_a4, id_II_II_q100_a5, id_II_II_q100_a6,
          id_II_II_q101_a1, id_II_II_q101_a2, id_II_II_q101_a3, id_II_II_q101_a4,
          id_II_II_q102_a1, id_II_II_q102_a2, id_II_II_q102_a3,
          id_II_II_q103_a1, id_II_II_q103_a2, id_II_II_q103_a3, id_II_II_q103_a4,
          id_II_II_q104_a1, id_II_II_q104_a2, id_II_II_q104_a3,
          id_II_II_q104_a4, id_II_II_q104_a5, id_II_II_q104_a6]

end FormalSumma.Models.II_II_Q100_Q104_DeIustitiaModel
