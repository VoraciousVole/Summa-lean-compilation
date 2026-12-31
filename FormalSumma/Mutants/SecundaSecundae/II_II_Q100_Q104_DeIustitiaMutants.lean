import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q100_Q104_DeIustitia

/-!
@provenance st_id="II-II.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simonia", "Pietas", "Observantia", "Dulia", "Latria", "Obedientia", "Imperium", "Lex", "Ius", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant suite for II_II_Q100_Q104_DeIustitia: six distinct objection and historical counter-position mutants (simony, piety, dulia/latria collapse, unlimited obedience, fideist exemption from secular law, and Disputatio bijective collapse), each dual-proven refuted by RespondeoBody and counterfeit-satisfiable over a self-contained Ω₀-grounded base state."
-/

namespace FormalSumma.Mutants.II_II_Q100_Q104_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q100_Q104_DeIustitia
open FormalSumma.Adjudicated.II_II_Q100_Q104_DeIustitia

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

private def baseResolvit (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Prop :=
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

/-- Self-contained `Ω₀`-grounded baseline state for surgical mutant flipping. -/
private def baseCounterState : II_II_Q100_Q104_DeIustitiaState where
  ip := defaultIP
  causalitasDeiSacramentalis := .causaPrincipalis
  causalitasMinistrorumSacramentalis := .causaInstrumentalis
  ordoMinistrorumEpiscopus := .episcopus
  causalitasSimoniaeInAnnexis := .perSe
  causalitasSubventionisPietatis := .perAccidens
  qualVenditioSustentationis := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x =>
      r = ratio_ProSustentationeExStatuto ∧ x = .stipendiumSustentationisMinistrorum
  }
  qualAnnexumVendibile := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x =>
      r = ratio_NonUtAnnexumSpirituali ∧ x = .annexumOrdinatumAdSpirituale
  }
  qualSubventioPietatis := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x =>
      r = ratio_AccidentaliterExNecessitate ∧ x = .pietasErgaParentesInNecessitate
  }
  qualOmissioPietatis := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x =>
      r = ratio_ImpediensCultumDei ∧ x = .pietasInPraeceptoDivinoContrario
  }
  qualComparatioObservantiaePietatis := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x =>
      r = ratio_InGubernationePublica ∧ x = .observantiaErgaDignitates
  }
  qualHonorCorporalis := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x =>
      r = ratio_CoramHominibusPerSigna ∧ x = .honorCorporalisEtSignificatio
  }
  qualObedientiaPraelatis := {
    simpliciter := fun _ => omega0Neg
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
    estOrdinatioRationis := 1 < Ω₀.agents.length
    adBonumCommune := petrusViator ≠ paulusViator
    aCuraCommunitatis := petrusViator ∈ Ω₀.agents
    promulgatio := paulusViator ∈ Ω₀.agents
    praecipit := fun x => x = .lexSaecularisAdBonumCommune
  }
  speciesIurisObedientiae := .iusNaturale

  simoniaEstStudiosaVoluntasEmendiVelVendendiSpirituale := omega0Pos
  resSpiritualisEstMateriaIndebitaVenditionis := omega0Pos
  praelatusEstDispensatorNonDominusSpiritualium := omega0Pos
  simoniaEstLicitusContractusSecundumSe := omega0Neg
  acciperePecuniamProGratiaSacramentaliEstSimonia := omega0Pos
  stipendiumSustentationisMinistrorumLicitum := omega0Pos
  consuetudoPraevaletLegiDivinaeInSacramentis := omega0Neg
  vendereActusSpiritualesEstSimonia := omega0Pos
  exigereDebitaStatutaPostGratuiteCollataLicitum := omega0Pos
  detinereSpiritualiaAdExtorquendumPecuniamLicitum := omega0Neg
  annexumDependensASpiritualiNulloModoVendibile := omega0Pos
  annexumOrdinatumAdSpiritualeVendibileNonUtAnnexum := omega0Pos
  iusPatronatusVendibileUtAnnexumSpirituali := omega0Neg
  muneraSimoniacaTria := fun _ => omega0Pos
  munusALinguaEtAbObsequioFaciuntSimoniacum := omega0Pos
  solumMunusAManuFacitSimoniacum := omega0Neg
  simoniacusNonPotestRetinereAcquisita := omega0Pos
  poenaPrivationisEtDegradationisConveniens := omega0Pos
  simoniacusRetinetBeneficiumLicitum := omega0Neg

  pietasExtenditurAdParentesEtPatriamPostDeum := omega0Pos
  pietasIncluditConsanguineosEtConcives := omega0Pos
  pietasSoliDeoVelUniversaliHumanitatiExclusiva := omega0Neg
  pietasExhibetReverentiamEtCultumPerSe := omega0Pos
  pietasExhibetSubventionemInNecessitatePerAccidens := omega0Pos
  pietasNumquamObligatAdSubventionemParentum := omega0Neg
  pietasEstVirtusSpecialisDistincta := omega0Pos
  pietasRespicitPrincipiumConnaturalisEssendi := omega0Pos
  pietasNonEstVirtusSpecialis := omega0Neg
  nullaVirtusAlteriusVirtutisContraria := omega0Pos
  religioPraeponderatSiPietasImpeditCultumDei := omega0Pos
  pietasNonOmittendaNisiContraDeum := omega0Pos
  pietasEtReligioSemperIncompatibiles := omega0Neg

  observantiaEstVirtusSpecialisDistincta := omega0Pos
  personaeInDignitateSuntPrincipiaGubernationis := omega0Pos
  observantiaIdemSpecieCumPietate := omega0Neg
  observantiaExhibetHonoremPropterExcellentiam := omega0Pos
  observantiaExhibetCultumPropterGubernationem := omega0Pos
  observantiaExcluditObedientiamEtServitium := omega0Neg
  pietasEstMaiorVirtusQuamObservantiaSimpliciter := omega0Pos
  servitiumProBonoCommuniPertinetAdPietatem := omega0Pos
  observantiaEstMaiorPietateSimpliciter := omega0Neg

  honorEstTestificatioExcellentiae := omega0Pos
  honorCoramHominibusConsistitInSignisCorporalibus := omega0Pos
  honorCoramDeoSufficitMotusCordis := omega0Pos
  honorNumquamSignificaturCorporaliter := omega0Neg
  honorDebeturPropterAliquamExcellentiam := omega0Pos
  honoratusNonSemperMaiorOmniModoHonorante := omega0Pos
  honorDebeturInferioribusSineUllaExcellentia := omega0Neg
  duliaEstVirtusSpecialisDistinctaALatria := omega0Pos
  duliaEstSpeciesObservantiae := omega0Pos
  duliaEtLatriaHabentEandemRationemDominii := omega0Neg
  duliaStrictaEstSpeciesUnicaSubObservantia := omega0Pos
  duliaLateSumptaHabetPluresSpecies := omega0Pos
  duliaStrictaDividiturInPluresSpeciesVirtutum := omega0Neg

  inferioresTenenturObedireSuperioribusExOrdineIuris := omega0Pos
  obedireEstMoveriPerImperiumSuperioris := omega0Pos
  homoNulliHominiTeneturObedire := omega0Neg
  obedientiaEstVirtusSpecialis := omega0Pos
  obiectumPropriumObedientiaeEstPraeceptum := omega0Pos
  obedientiaNonHabetPropriumObiectumVirtutis := omega0Neg
  obedientiaEstMaximaInterVirtutesMorales := omega0Pos
  virtutesTheologicaeSuntMaioresObedientia := omega0Pos
  ordoBonorumRelictorumInObedientia := fun _ => omega0Pos
  obedientiaEstMaiorVirtutibusTheologicis := omega0Neg
  deoEstObediendumInOmnibus := omega0Pos
  deusEstPrimusMotorOmniumVoluntatum := omega0Pos
  necessitasIustitiaeObediendiDeo := omega0Pos
  voluntasHumanaEximiturAbImperioDivino := omega0Neg
  subditiNonTenenturObedirePraelatisInOmnibus := omega0Pos
  praeceptumDeiSemperPraevaletPraeceptoHumano := omega0Pos
  actusInternusVoluntatisEtNaturaCorporisExempti := omega0Pos
  subditiTenenturObedireInExterioribusIntraSphaeram := omega0Pos
  subditiTenenturObedirePraelatisInOmnibusSineLimite := omega0Neg
  fidesChristiNonTollitOrdinemIustitiae := omega0Pos
  fidelesTenenturObedirePotestatibusSaecularibus := omega0Pos
  fidesExcusatFidelesAbObedientiaSaeculari := omega0Neg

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
  resolvit := baseResolvit
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q101_a2 ∨ aid = id_II_II_q104_a5

/-! ### Mutant 1: Simony Restricted Exclusively to `Munus a Manu` (`II-II.q100.a5`) -/

/-- Objection mutant restricting simony solely to monetary bribes (`munus a manu`) and excusing `munus a lingua` and `munus ab obsequio`. -/
def OBJ_Simonia_MunusAManuOnly (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.solumMunusAManuFacitSimoniacum ∧ ¬ M.munusALinguaEtAbObsequioFaciuntSimoniacum

theorem OBJ_Simonia_MunusAManuOnly_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Simonia_MunusAManuOnly M := by
  intro M hB hMut
  exact (thm_II_II_q100_a5 M hB).2.2.2.2.2 hMut.1

theorem OBJ_Simonia_MunusAManuOnly_counterfeit_sat :
    ∃ M_counter, OBJ_Simonia_MunusAManuOnly M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            solumMunusAManuFacitSimoniacum := petrusViator ≠ paulusViator
            munusALinguaEtAbObsequioFaciuntSimoniacum := petrusViator = paulusViator },
          ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact (thm_II_II_q100_a5 _ hB).2.2.2.2.2 omega0_non_trivial_agents

/-! ### Mutant 2: Piety and Religion Always Incompatible (`II-II.q101.a4`, `q101.a2`) -/

/-- Counter-position claiming piety and divine religion are always incompatible and piety never obliges parental support. -/
def MUT_Pietas_IncompatibilisCumReligione (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.pietasEtReligioSemperIncompatibiles ∧ M.pietasNumquamObligatAdSubventionemParentum

theorem MUT_Pietas_IncompatibilisCumReligione_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Pietas_IncompatibilisCumReligione M := by
  intro M hB hMut
  exact (thm_II_II_q101_a4 M hB).2.2.2.2.1 hMut.1

theorem MUT_Pietas_IncompatibilisCumReligione_counterfeit_sat :
    ∃ M_counter, MUT_Pietas_IncompatibilisCumReligione M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            pietasEtReligioSemperIncompatibiles := petrusViator ≠ paulusViator
            pietasNumquamObligatAdSubventionemParentum := Ω₀.agents.length = 2 },
          ⟨omega0_non_trivial_agents, by decide⟩, ?_⟩
  intro hB
  exact (thm_II_II_q101_a4 _ hB).2.2.2.2.1 omega0_non_trivial_agents

/-! ### Mutant 3: Univocal Collapse of `Dulia` into `Latria` (`II-II.q103.a3`) -/

/-- Historical counter-position collapsing `dulia` and `latria` onto the same formal ratio of lordship. -/
def MUT_Dulia_LatriaCollapse (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.duliaEtLatriaHabentEandemRationemDominii ∧ ¬ M.duliaEstVirtusSpecialisDistinctaALatria

theorem MUT_Dulia_LatriaCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Dulia_LatriaCollapse M := by
  intro M hB hMut
  exact (thm_II_II_q103_a3 M hB).2.2.2.1 hMut.1

theorem MUT_Dulia_LatriaCollapse_counterfeit_sat :
    ∃ M_counter, MUT_Dulia_LatriaCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            duliaEtLatriaHabentEandemRationemDominii :=
              omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
            duliaEstVirtusSpecialisDistinctaALatria :=
              omega0Ontologia.gradus (.homo petrusViator) = .actusPurusDeus },
          ⟨rfl, by simp [omega0Ontologia, gradusOf]⟩, ?_⟩
  intro hB
  exact (thm_II_II_q103_a3 _ hB).2.2.2.1 rfl

/-! ### Mutant 4: Unlimited Obedience to Human Superiors (`II-II.q104.a5`) -/

/-- Objection mutant asserting subjects must obey human superiors unconditionally in all matters without sphere limits. -/
def OBJ_Obedientia_UnlimitedHumanPrelates (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.subditiTenenturObedirePraelatisInOmnibusSineLimite ∧
  M.qualObedientiaPraelatis.simpliciter .praeceptumSuperiorisHumani

theorem OBJ_Obedientia_UnlimitedHumanPrelates_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Obedientia_UnlimitedHumanPrelates M := by
  intro M hB hMut
  exact (thm_II_II_q104_a5 M hB).2.2.2.2.2.1 hMut.1

theorem OBJ_Obedientia_UnlimitedHumanPrelates_counterfeit_sat :
    ∃ M_counter, OBJ_Obedientia_UnlimitedHumanPrelates M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            subditiTenenturObedirePraelatisInOmnibusSineLimite := petrusViator ≠ paulusViator
            qualObedientiaPraelatis := {
              baseCounterState.qualObedientiaPraelatis with
              simpliciter := fun _ => petrusViator ≠ paulusViator
            } },
          ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact (thm_II_II_q104_a5 _ hB).2.2.2.2.2.1 omega0_non_trivial_agents

/-! ### Mutant 5: Faith Excuses Christians from Secular Obedience (`II-II.q104.a6`) -/

/-- Objection mutant claiming Christian faith abolishes the natural order of justice and excuses believers from obeying secular powers. -/
def OBJ_Obedientia_FidesExcusatSaeculari (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.fidesExcusatFidelesAbObedientiaSaeculari ∧ ¬ M.fidesChristiNonTollitOrdinemIustitiae

theorem OBJ_Obedientia_FidesExcusatSaeculari_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Obedientia_FidesExcusatSaeculari M := by
  intro M hB hMut
  exact (thm_II_II_q104_a6 M hB).2.2.2.1 hMut.1

theorem OBJ_Obedientia_FidesExcusatSaeculari_counterfeit_sat :
    ∃ M_counter, OBJ_Obedientia_FidesExcusatSaeculari M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            fidesExcusatFidelesAbObedientiaSaeculari := petrusViator ∈ Ω₀.agents
            fidesChristiNonTollitOrdinemIustitiae := petrusViator = paulusViator },
          ⟨by decide, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact (thm_II_II_q104_a6 _ hB).2.2.2.1 (by decide)

/-! ### Mutant 6: Bijective Collapse of Non-Bijective `Disputatio` (`II-II.q104.a5`) -/

/-- Topology mutant erroneously classifying `II-II.q104.a5` (`RES_2 -> OBJ_1, OBJ_2, OBJ_3`) as a bijective article. -/
def OBJ_Disputatio_Q104A5_BijectiveCollapse (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q104_a5

theorem OBJ_Disputatio_Q104A5_BijectiveCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Disputatio_Q104A5_BijectiveCollapse M := by
  intro M hB hMut
  exact hMut (disputatio_II_II_q104_a5_non_bijective M hB).1

theorem OBJ_Disputatio_Q104A5_BijectiveCollapse_counterfeit_sat :
    ∃ M_counter, OBJ_Disputatio_Q104A5_BijectiveCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            estArticulusNonBijectivus := fun aid => aid = id_II_II_q101_a2 },
          ?_, ?_⟩
  · intro hEq
    exact absurd hEq (by decide)
  · intro hB
    have hNB := (disputatio_II_II_q104_a5_non_bijective _ hB).1
    exact absurd hNB (by decide)

end FormalSumma.Mutants.II_II_Q100_Q104_DeIustitiaMutants
