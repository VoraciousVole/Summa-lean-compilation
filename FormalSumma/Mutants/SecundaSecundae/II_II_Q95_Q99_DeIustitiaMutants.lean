import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q95_Q99_DeIustitia

/-!
@provenance st_id="II-II.q95.a5" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "TentatioDei", "Periurium", "Sacrilegium", "Simpliciter", "SecundumQuid", "MediumRei", "MediumRationis", "PeccatumMortale"]
@english_summary "Adversarial mutant suite for ST II-II qq. 95-99 (De Iustitia: divination, superstitious observances, tempting God, perjury, and sacrilege), proving both refutation under RespondeoBody and counterfeit satisfiability over a self-contained Ω₀-grounded base state."
-/
namespace FormalSumma.Mutants.II_II_Q95_Q99_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q95_Q99_DeIustitia
open FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

private def baseNumObiectiones (aid : ArticulusId) : Nat :=
  if aid = id_II_II_q98_a2 then 4 else 3

private def baseNumResponsiones (aid : ArticulusId) : Nat :=
  if aid = id_II_II_q95_a5 ∨ aid = id_II_II_q95_a8 then 1
  else if aid = id_II_II_q95_a6 then 0
  else if aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a2 ∨ aid = id_II_II_q98_a4 then 4
  else 3

private def baseResolvit (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Prop :=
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

private def baseResolvitSedContra (aid : ArticulusId) (res sc : Nat) (mode : ModusResolutionis) : Prop :=
  (aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a4) ∧ res = 4 ∧ sc = 1 ∧ mode = .qualifiedSedContra

private def baseDirecteResponsus (aid : ArticulusId) (obj : Nat) : Prop :=
  (aid = id_II_II_q95_a5 ∧ (obj = 1 ∨ obj = 3)) ∨
  (aid = id_II_II_q95_a6 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
  (aid = id_II_II_q95_a8 ∧ (obj = 1 ∨ obj = 2))

private def baseNonBijectivus (aid : ArticulusId) : Prop :=
  aid = id_II_II_q95_a5 ∨ aid = id_II_II_q95_a6 ∨ aid = id_II_II_q95_a8 ∨
  aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a4

/-- Self-contained `Ω₀`-grounded baseline state for surgical mutant flipping. -/
private def baseCounterState : II_II_Q95_Q99_DeIustitiaState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  gradusPraescientiaePropriae := omega0Ontologia.gradus .deusActusPurus
  causalitasSignorumDivinationis := .perAccidens
  causalitasSacramentalis := .causaInstrumentalis
  qualSuspensioVerborum := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x =>
      r = ratio_SuspensioVerborumExPietate ∧ x = .suspensioVerborumSacrorum
  }
  statusTentantisDeum := {
    quoadSe := omega0Pos
    quoadNos := omega0Neg
  }
  actusPeriurii := .actusHumanus
  distExactorIuramenti := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  lexOrdinisIudiciarii := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune := 1 < Ω₀.agents.length
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := paulusViator ∈ Ω₀.agents
    praecipit := fun x => x = .officiumIudicisPublici
  }
  analogiaSacrilegii := .analogiaAttributionis
  mediumPoenaeSacrilegii := .mediumRei

  divinatioEstPeccatum := omega0Pos
  praescientiaFuturorumInSeipsisSoliDeo := omega0Pos
  coniecturaExCausisNaturalibusNonEstDivinatio := omega0Pos
  omnisPraescientiaFuturiEstDivinatioIllicita := omega0Neg
  divinatioEstSpeciesSuperstitionis := omega0Pos
  usurpatioPraescientiaeDivinaePerPactum := omega0Pos
  divinatioNulloModoPertinetAdSuperstitionem := omega0Neg
  divinatioHabetPluresSpecies := omega0Pos
  speciesDivinationisDistinctae := fun _ => omega0Pos
  divinatioEstSpeciesIndivisibilis := omega0Neg
  divinatioPerInvocationemDaemonumIllicita := omega0Pos
  pactumEtFinisPerditionisInInvocatione := omega0Pos
  invocatioDaemonumProUtilitateLicita := omega0Neg
  praenotioEffectuumCorporeorumExAstrisLicita := omega0Pos
  divinatioPerAstraCircaActusLiberosIllicita := omega0Pos
  corporaNonNecessitantLiberumArbitrium := omega0Pos
  astraNecessitantVoluntatemHumanam := omega0Neg
  divinatioPerSomniaExDaemoneVelVanaIllicita := omega0Pos
  coniecturaMedicaEtRevelatioInSomniisLicita := omega0Pos
  omnisObservatioSomniorumEstLicita := omega0Neg
  auguriaEtOminaUtSignaFuturorumIllicita := omega0Pos
  signaNaturaliaExInstinctuAnimaliumLicita := omega0Pos
  auguriaSuntCausaePerSeFuturorum := omega0Neg
  sortilegiumDivinatoriumEtEcclesiasticumIllicitum := omega0Pos
  sortilegiumDivisivumInNecessitateLicitum := omega0Pos
  generaSortilegiiDistincta := fun _ => omega0Pos
  sortilegiumSemperSimpliciterLicitum := omega0Neg

  arsNotoriaIllicitaEtInanis := omega0Pos
  daemonesNonIlluminantIntellectumHumanum := omega0Pos
  arsNotoriaEstViaLicitaAdScientiam := omega0Neg
  mediaNaturaliaEtSacramentaliaLicita := omega0Pos
  observantiaeSineVirtuteNaturaliIllicitae := omega0Pos
  characteresIgnotiHabentVirtutemNaturalem := omega0Neg
  observantiaeFortuniorumIllicitae := omega0Pos
  electioTemporumExCausisNaturalibusLicita := omega0Pos
  observantiaeFortuniorumSuntScientiaNaturalis := omega0Neg
  suspensioVerborumCumVanitateIllicita := omega0Pos
  suspensioVerborumExPietateLicitaSecundumQuid := omega0Pos
  suspensioVerborumCumCharacteribusVanisLicita := omega0Neg

  tentatioDeiExplicitaEtImplicita := omega0Pos
  tentareEstExperimentumSumere := omega0Pos
  tentatioDeiNonConsistitInFactis := omega0Neg
  tentareDeumEstPeccatum := omega0Pos
  tentatioPresupponitDubitationem := omega0Pos
  probatioAdInstructionemAliorumLicita := omega0Pos
  tentareDeumExDubitationeEstLicitum := omega0Neg
  tentatioDeiOpponiturVirtutiReligionis := omega0Pos
  finisReligionisEstReverentiaDei := omega0Pos
  tentatioDeiNulloModoOpponiturReligioni := omega0Neg
  superstitioPerSeGraviorTentationeDei := omega0Pos
  errorProfexusContrarieDeoGraviorDubitatione := omega0Pos
  tentatioDeiEstSemperGraviorSuperstitione := omega0Neg

  falsitasEstEssentialisPeriurio := omega0Pos
  actusMoralisSpeciemCapitAFinibus := omega0Pos
  periuriumPossibileSineFalsitate := omega0Neg
  periuriumSemperEstPeccatum := omega0Pos
  periuriumImplicatContemptumDei := omega0Pos
  periuriumProBonoFideiLicet := omega0Neg
  periuriumExGenereSuoPeccatumMortale := omega0Pos
  ignorantiaInculpabilisExcusatAPeccatoMortali := omega0Pos
  periuriumInReLevisSemperVeniale := omega0Neg
  personaPrivataSciensPeriuriumPeccat := omega0Pos
  personaPrivataIgnoransNonPeccat := omega0Pos
  personaPublicaExOfficioNonPeccat := omega0Pos
  personaPublicaExOfficioSemperPeccat := omega0Neg

  sacrilegiumEstViolatioReiSacrae := omega0Pos
  sacrumEstDeputatumCultuiDivino := omega0Pos
  sacrilegiumNonEstViolatioReiSacrae := omega0Neg
  sacrilegiumEstSpecialePeccatumContraReligionem := omega0Pos
  specialisRatioDeformitatisFacitSpecialePeccatum := omega0Pos
  sacrilegiumNonEstSpecialePeccatum := omega0Neg
  speciesSacrilegiiExRebusSacris := omega0Pos
  hierarchiaSacrorumDistincta := fun _ => omega0Pos
  eucharistiaSupremaInterResSacras := omega0Pos
  sacrilegiumNonDividiturPerResSacras := omega0Neg
  poenaSacrilegiiExAequalitateEtUtilitate := omega0Pos
  excommunicatioEtPoenaPecuniariaMedicina := omega0Pos
  poenaPecuniariaInSacrilegioSemperIniqua := omega0Neg

  numObiectiones := baseNumObiectiones
  numSedContra := fun _ => 1
  numResponsiones := baseNumResponsiones
  resolvit := baseResolvit
  resolvitSedContra := baseResolvitSedContra
  directeResponsus := baseDirecteResponsus
  estArticulusNonBijectivus := baseNonBijectivus

/--
@provenance st_id="II-II.q95.a5" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "CorpusCaeleste"]
@english_summary "Objection mutant (astral fatalism) claiming celestial bodies necessitate human free will."
-/
def OBJ_q95_a5_AstrologicalDeterminism (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.astraNecessitantVoluntatemHumanam ∧ ¬ M.corporaNonNecessitantLiberumArbitrium

theorem OBJ_q95_a5_AstrologicalDeterminism_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q95_a5_AstrologicalDeterminism M := by
  intro M hB hMut
  exact (thm_II_II_q95_a5 M hB).2.2.2.2 hMut.1

theorem OBJ_q95_a5_AstrologicalDeterminism_counterfeit_sat :
    ∃ M_counter, OBJ_q95_a5_AstrologicalDeterminism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q95_Q99_DeIustitiaState :=
    { baseCounterState with
      astraNecessitantVoluntatemHumanam := petrusViator ≠ paulusViator
      corporaNonNecessitantLiberumArbitrium := petrusViator = paulusViator }
  have hMut : OBJ_q95_a5_AstrologicalDeterminism M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q95_a5_AstrologicalDeterminism_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q96.a4" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacramentum", "Simpliciter", "SecundumQuid"]
@english_summary "Objection mutant claiming wearing sacred words at the neck with vain characters is lawful simpliciter."
-/
def OBJ_q96_a4_SacredAmuletsLawfulSimpliciter (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.suspensioVerborumCumCharacteribusVanisLicita ∧
  M.qualSuspensioVerborum.simpliciter .suspensioVerborumSacrorum

theorem OBJ_q96_a4_SacredAmuletsLawfulSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q96_a4_SacredAmuletsLawfulSimpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q96_a4 M hB).2.2.2.1 hMut.1

theorem OBJ_q96_a4_SacredAmuletsLawfulSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q96_a4_SacredAmuletsLawfulSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q95_Q99_DeIustitiaState :=
    { baseCounterState with
      suspensioVerborumCumCharacteribusVanisLicita := petrusViator ≠ paulusViator
      qualSuspensioVerborum :=
        { baseCounterState.qualSuspensioVerborum with
          simpliciter := fun x => x = .suspensioVerborumSacrorum } }
  have hMut : OBJ_q96_a4_SacredAmuletsLawfulSimpliciter M_counter :=
    ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q96_a4_SacredAmuletsLawfulSimpliciter_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q97.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["TentatioDei", "Superstitio", "PerSe"]
@english_summary "Historical counter-position mutant inverting comparative irreligion by claiming tempting God is always graver than superstition."
-/
def MUT_q97_a4_TemptingGodGraverThanSuperstition (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.tentatioDeiEstSemperGraviorSuperstitione ∧ ¬ M.superstitioPerSeGraviorTentationeDei

theorem MUT_q97_a4_TemptingGodGraverThanSuperstition_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q97_a4_TemptingGodGraverThanSuperstition M := by
  intro M hB hMut
  exact (thm_II_II_q97_a4 M hB).2.2.2 hMut.1

theorem MUT_q97_a4_TemptingGodGraverThanSuperstition_counterfeit_sat :
    ∃ M_counter, MUT_q97_a4_TemptingGodGraverThanSuperstition M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q95_Q99_DeIustitiaState :=
    { baseCounterState with
      tentatioDeiEstSemperGraviorSuperstitione := petrusViator ≠ paulusViator
      superstitioPerSeGraviorTentationeDei := petrusViator = paulusViator }
  have hMut : MUT_q97_a4_TemptingGodGraverThanSuperstition M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q97_a4_TemptingGodGraverThanSuperstition_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q98.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Periurium", "PeccatumMortale"]
@english_summary "Historical counter-position mutant claiming perjury in trivial or jocose matters is always venial rather than ex genere suo a mortal sin."
-/
def MUT_q98_a3_MinorPerjuryAlwaysVenial (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.periuriumInReLevisSemperVeniale ∧ ¬ M.periuriumExGenereSuoPeccatumMortale

theorem MUT_q98_a3_MinorPerjuryAlwaysVenial_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q98_a3_MinorPerjuryAlwaysVenial M := by
  intro M hB hMut
  exact (thm_II_II_q98_a3 M hB).2.2.2.1 hMut.1

theorem MUT_q98_a3_MinorPerjuryAlwaysVenial_counterfeit_sat :
    ∃ M_counter, MUT_q98_a3_MinorPerjuryAlwaysVenial M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q95_Q99_DeIustitiaState :=
    { baseCounterState with
      periuriumInReLevisSemperVeniale := petrusViator ≠ paulusViator
      periuriumExGenereSuoPeccatumMortale := petrusViator = paulusViator }
  have hMut : MUT_q98_a3_MinorPerjuryAlwaysVenial M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q98_a3_MinorPerjuryAlwaysVenial_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q99.a4" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacrilegium", "MediumRei", "MediumRationis"]
@english_summary "Objection mutant claiming pecuniary penalties for sacrilege are always unjust and replacing mediumRei with mediumRationis."
-/
def OBJ_q99_a4_PecuniaryFineAlwaysUnjust (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.poenaPecuniariaInSacrilegioSemperIniqua ∧ M.mediumPoenaeSacrilegii = .mediumRationis

theorem OBJ_q99_a4_PecuniaryFineAlwaysUnjust_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q99_a4_PecuniaryFineAlwaysUnjust M := by
  intro M hB hMut
  exact (thm_II_II_q99_a4 M hB).2.2.2.1 hMut.1

theorem OBJ_q99_a4_PecuniaryFineAlwaysUnjust_counterfeit_sat :
    ∃ M_counter, OBJ_q99_a4_PecuniaryFineAlwaysUnjust M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q95_Q99_DeIustitiaState :=
    { baseCounterState with
      poenaPecuniariaInSacrilegioSemperIniqua := petrusViator ≠ paulusViator
      mediumPoenaeSacrilegii := .mediumRationis }
  have hMut : OBJ_q99_a4_PecuniaryFineAlwaysUnjust M_counter :=
    ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q99_a4_PecuniaryFineAlwaysUnjust_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q95.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio"]
@english_summary "Structural Disputatio mutant collapsing the non-bijective resolution graph of II-II.q95.a6 (3 OBJ, 0 RES) into a bijective 3-to-3 correspondence."
-/
def MUT_q95_a6_DisputatioBijectiveCollapse (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q95_a6 ∧ M.numResponsiones id_II_II_q95_a6 = 3

theorem MUT_q95_a6_DisputatioBijectiveCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q95_a6_DisputatioBijectiveCollapse M := by
  intro M hB hMut
  exact hMut.1 (disputatio_II_II_q95_a6_non_bijective M hB).1

theorem MUT_q95_a6_DisputatioBijectiveCollapse_counterfeit_sat :
    ∃ M_counter, MUT_q95_a6_DisputatioBijectiveCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q95_Q99_DeIustitiaState :=
    { baseCounterState with
      estArticulusNonBijectivus := fun aid =>
        aid = id_II_II_q95_a5 ∨ aid = id_II_II_q95_a8 ∨ aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a4
      numResponsiones := fun aid =>
        if aid = id_II_II_q95_a6 then 3 else baseNumResponsiones aid }
  have hMut : MUT_q95_a6_DisputatioBijectiveCollapse M_counter := by
    refine ⟨?_, rfl⟩
    intro h
    simp [M_counter, id_II_II_q95_a6, id_II_II_q95_a5, id_II_II_q95_a8, id_II_II_q96_a4, id_II_II_q98_a4] at h
  exact ⟨M_counter, hMut, fun hB => MUT_q95_a6_DisputatioBijectiveCollapse_refuted M_counter hB hMut⟩

/-- Summary theorem bundling all 6 adversarial mutant refutations. -/
theorem all_mutants_refuted
    (M : II_II_Q95_Q99_DeIustitiaState)
    (hB : RespondeoBody M) :
    ¬ OBJ_q95_a5_AstrologicalDeterminism M ∧
    ¬ OBJ_q96_a4_SacredAmuletsLawfulSimpliciter M ∧
    ¬ MUT_q97_a4_TemptingGodGraverThanSuperstition M ∧
    ¬ MUT_q98_a3_MinorPerjuryAlwaysVenial M ∧
    ¬ OBJ_q99_a4_PecuniaryFineAlwaysUnjust M ∧
    ¬ MUT_q95_a6_DisputatioBijectiveCollapse M :=
  ⟨OBJ_q95_a5_AstrologicalDeterminism_refuted M hB,
   OBJ_q96_a4_SacredAmuletsLawfulSimpliciter_refuted M hB,
   MUT_q97_a4_TemptingGodGraverThanSuperstition_refuted M hB,
   MUT_q98_a3_MinorPerjuryAlwaysVenial_refuted M hB,
   OBJ_q99_a4_PecuniaryFineAlwaysUnjust_refuted M hB,
   MUT_q95_a6_DisputatioBijectiveCollapse_refuted M hB⟩

end FormalSumma.Mutants.II_II_Q95_Q99_DeIustitiaMutants
