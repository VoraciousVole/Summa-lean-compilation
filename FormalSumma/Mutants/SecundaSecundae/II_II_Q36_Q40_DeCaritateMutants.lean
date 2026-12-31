import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q36_Q40_DeCaritate

/-!
@provenance st_id="II-II.q36.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Tristitia", "PeccatumMortale", "PeccatumVeniale", "Vitium", "Discordia", "Concordia", "Contentio", "InanisGloria", "Schisma", "Infidelitas", "CharacterSacramentalis", "Excommunicatio", "BellumIustum", "AuctoritasPrincipis", "BonumCommune", "Intentio", "Insidiae", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 36-40 comprising 6 OBJ-* objection mutants and 4 MUT-* historical counter-position mutants. Each mutant is proved both refuted by RespondeoBody and counterfeit-satisfiable via a surgical mutation of a valid Ω₀-compatible base state without importing the Model module."
-/
namespace FormalSumma.Mutants.II_II_Q36_Q40_DeCaritateMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q36_Q40_DeCaritate
open FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate

/-! ### Surgical Base State (Valid `RespondeoBody` Witness for Adversarial Mutations) -/

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

private def baseState : II_II_Q36_Q40_DeCaritateState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  distDiscordiaEtOpinio := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualGravitasSchismatis := {
    simpliciter := fun x => x = .infidelitasContraFidem
    secundumQuid := fun r x =>
      r = ratio_ExCircumstantiaContemptus ∧ x = .schismaContraUnitatem
  }
  qualBellumInFestis := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x =>
      r = ratio_ExNecessitateSalutis ∧ x = .bellumIustumPublicum
  }
  qualInvidiaMortalis := {
    simpliciter := fun x => x = .invidiaUtTristitia
    secundumQuid := fun r x =>
      r = ratio_ExImperfectioneActus ∧ x = .invidiaUtTristitia
  }
  lexBelliIusti := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune := Ω₀.agents.length > 1
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := paulusViator ∈ Ω₀.agents
    praecipit := fun x => x = .bellumIustumPublicum
  }
  actusMoralis := .actusHumanus
  causalitasInvidiae := .perSe
  ordoSacramentalisSchismatici := .presbyter
  causalitasCharacteris := .causaInstrumentalis
  invidiaEstTristitiaDeAlienoBono := omega0Pos
  invidiaEstimatBonumAlienumUtMalumProprium := omega0Pos
  invidiaEstIdemQuodZelusVelNemesis := omega0Neg
  invidiaEstPeccatum := omega0Pos
  tristitiaExTimoreNocumentiEstInvidia := omega0Neg
  invidiaOpponiturCaritatiGaudereDeBono := omega0Pos
  invidiaExGenereEstPeccatumMortale := omega0Pos
  invidiaEstSemperPeccatumVenialeTantum := omega0Neg
  invidiaPotestEsseVenialisExImperfectione := omega0Pos
  invidiaEstVitiumCapitale := omega0Pos
  invidiaNonHabetFilias := omega0Neg
  quinqueFiliaeInvidiaeOrdinatae := fun _ => omega0Pos
  discordiaEstPeccatum := omega0Pos
  discordiaOpponiturConcordiaeVoluntatum := omega0Pos
  dissensioInOpinionePerAccidensEstDiscordia := omega0Neg
  discordiaEstFiliaInanisGloria := omega0Pos
  humilitasFovetConcordiam := omega0Pos
  discordiaOriturExSolaCaritate := omega0Neg
  contentioEstContrarietasVerborum := omega0Pos
  contentioContraVeritatemEstMortale := omega0Pos
  modestaDefensioVeritatisEstPeccatum := omega0Neg
  contentioEstFiliaInanisGloria := omega0Pos
  contentioInanisGloriaePropria := omega0Pos
  contentioEstFiliaTemperantiae := omega0Neg
  schismaEstSpecialePeccatum := omega0Pos
  schismaScinditUnitatemEcclesiae := omega0Pos
  schismaEstIdemSpecieQuodInfidelitas := omega0Neg
  infidelitasEstPerSeGraviorSchismate := omega0Pos
  schismaEstPerSeGraviusInfidelitate := omega0Neg
  schismaticiRetinentCharacteremOrdinis := omega0Pos
  schismaticiAmittuntPotestatemIurisdictionis := omega0Pos
  schismaticiLiciteUtunturPotestateOrdinis := omega0Neg
  schismaticiConveniensPuniunturExcommunicatione := omega0Pos
  excommunicatioRespondetScissioniUnitatis := omega0Pos
  excommunicatioSchismaticorumEstIniqua := omega0Neg
  aliquodBellumEstLiciteIustum := omega0Pos
  omneBellumEstSemperPeccatum := omega0Neg
  requiriturAuctoritasPrincipis := omega0Pos
  requiriturCausaIusta := omega0Pos
  requiriturIntentioRectaAdPacem := omega0Pos
  clericisEtEpiscopisEstIllicitumBellare := omega0Pos
  clericisEstLiciteBellarePropriaManu := omega0Neg
  clericiPossuntSpiritualiterConsulere := omega0Pos
  insidiaePerOccultationemSuntLicitae := omega0Pos
  mendaciumVelFallereFidemEstLicitum := omega0Neg
  bellumInFestisLicitumExNecessitate := omega0Pos
  bellumInFestisLicitumSineNecessitate := omega0Neg
  numObiectiones := fun aid =>
    if aid = id_II_II_q36_a1 ∨ aid = id_II_II_q36_a2 ∨ aid = id_II_II_q38_a1 ∨
       aid = id_II_II_q40_a1 ∨ aid = id_II_II_q40_a2 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q36_a1 ∨ aid = id_II_II_q36_a2 ∨ aid = id_II_II_q38_a1 ∨
       aid = id_II_II_q40_a1 ∨ aid = id_II_II_q40_a2 then 4
    else if aid = id_II_II_q36_a3 then 2
    else if aid = id_II_II_q39_a3 ∨ aid = id_II_II_q40_a3 ∨ aid = id_II_II_q40_a4 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q36_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q36_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q36_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q36_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q37_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q37_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q38_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q38_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q39_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q39_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q39_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q40_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q40_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q36_a3 ∧ obj = 2) ∨
    (aid = id_II_II_q39_a3 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q40_a3 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q40_a4 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3))
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q36_a3 ∨ aid = id_II_II_q39_a3 ∨ aid = id_II_II_q40_a3 ∨ aid = id_II_II_q40_a4

/-! ### Objection Mutants (`OBJ-*`, 6 Mutants) -/

/-- `ST II-II, q. 36, a. 1, obj. 1-3`: Conflates envy with zeal or nemesis and denies that envy esteems another's good as one's own evil. -/
def OBJ_InvidiaIdemQuodZelus (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.invidiaEstIdemQuodZelusVelNemesis ∧
  ¬ M.invidiaEstimatBonumAlienumUtMalumProprium

theorem OBJ_InvidiaIdemQuodZelus_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M →
      ¬ OBJ_InvidiaIdemQuodZelus M := by
  intro M hB hM
  exact (thm_II_II_q36_a1 M hB).2.2.2.1 hM.1

theorem OBJ_InvidiaIdemQuodZelus_counterfeit_sat :
    ∃ M_counter, OBJ_InvidiaIdemQuodZelus M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q36_Q40_DeCaritateState := {
    baseState with
    invidiaEstIdemQuodZelusVelNemesis := petrusViator.statusViae = .inVia
    invidiaEstimatBonumAlienumUtMalumProprium := petrusViator = paulusViator
  }
  have hMut : OBJ_InvidiaIdemQuodZelus M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_InvidiaIdemQuodZelus_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 36, a. 3, obj. 1-3`: Claims envy is always only a venial sin and not mortal ex genere suo. -/
def OBJ_InvidiaSemperVenialis (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.invidiaEstSemperPeccatumVenialeTantum ∧
  ¬ M.invidiaExGenereEstPeccatumMortale

theorem OBJ_InvidiaSemperVenialis_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M →
      ¬ OBJ_InvidiaSemperVenialis M := by
  intro M hB hM
  exact (thm_II_II_q36_a3 M hB).2.2.1 hM.1

theorem OBJ_InvidiaSemperVenialis_counterfeit_sat :
    ∃ M_counter, OBJ_InvidiaSemperVenialis M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q36_Q40_DeCaritateState := {
    baseState with
    invidiaEstSemperPeccatumVenialeTantum := petrusViator.statusViae = .inVia
    invidiaExGenereEstPeccatumMortale := petrusViator = paulusViator
  }
  have hMut : OBJ_InvidiaSemperVenialis M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_InvidiaSemperVenialis_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 37, a. 1, obj. 1-3`: Reduces accidental disagreement in speculative opinion to the sin of discord. -/
def OBJ_DiscordiaExOpinione (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.dissensioInOpinionePerAccidensEstDiscordia ∧
  M.distDiscordiaEtOpinio.idemRe .discordiaVoluntatis .contentioVerborum

theorem OBJ_DiscordiaExOpinione_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M →
      ¬ OBJ_DiscordiaExOpinione M := by
  intro M hB hM
  exact (thm_II_II_q37_a1 M hB).2.2.2.1 hM.1

theorem OBJ_DiscordiaExOpinione_counterfeit_sat :
    ∃ M_counter, OBJ_DiscordiaExOpinione M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q36_Q40_DeCaritateState := {
    baseState with
    dissensioInOpinionePerAccidensEstDiscordia := petrusViator.statusViae = .inVia
    distDiscordiaEtOpinio := {
      baseState.distDiscordiaEtOpinio with
      idemRe := fun _ _ => petrusViator.statusViae = .inVia
    }
  }
  have hMut : OBJ_DiscordiaExOpinione M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_DiscordiaExOpinione_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 39, a. 2, obj. 1-3`: Claims schism is per se and simpliciter graver than unbelief. -/
def OBJ_SchismaGraviusInfidelitate (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.schismaEstPerSeGraviusInfidelitate ∧
  M.qualGravitasSchismatis.simpliciter .schismaContraUnitatem

theorem OBJ_SchismaGraviusInfidelitate_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M →
      ¬ OBJ_SchismaGraviusInfidelitate M := by
  intro M hB hM
  exact (thm_II_II_q39_a2 M hB).2.2.1 hM.1

theorem OBJ_SchismaGraviusInfidelitate_counterfeit_sat :
    ∃ M_counter, OBJ_SchismaGraviusInfidelitate M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q36_Q40_DeCaritateState := {
    baseState with
    schismaEstPerSeGraviusInfidelitate := petrusViator.statusViae = .inVia
    qualGravitasSchismatis := {
      baseState.qualGravitasSchismatis with
      simpliciter := fun x => x = .schismaContraUnitatem
    }
  }
  have hMut : OBJ_SchismaGraviusInfidelitate M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_SchismaGraviusInfidelitate_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 40, a. 1, obj. 1-4`: Claims all war is always a sin and no war can be justly lawful. -/
def OBJ_BellumSemperPeccatum (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.omneBellumEstSemperPeccatum ∧ ¬ M.aliquodBellumEstLiciteIustum

theorem OBJ_BellumSemperPeccatum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M →
      ¬ OBJ_BellumSemperPeccatum M := by
  intro M hB hM
  exact (thm_II_II_q40_a1 M hB).2.2.1 hM.1

theorem OBJ_BellumSemperPeccatum_counterfeit_sat :
    ∃ M_counter, OBJ_BellumSemperPeccatum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q36_Q40_DeCaritateState := {
    baseState with
    omneBellumEstSemperPeccatum := petrusViator.statusViae = .inVia
    aliquodBellumEstLiciteIustum := petrusViator = paulusViator
  }
  have hMut : OBJ_BellumSemperPeccatum M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_BellumSemperPeccatum_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 40, a. 2, obj. 1-4`: Claims clerics and bishops may lawfully fight in war by their own hand. -/
def OBJ_ClericiLiciteBellant (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.clericisEstLiciteBellarePropriaManu ∧
  ¬ M.clericisEtEpiscopisEstIllicitumBellare

theorem OBJ_ClericiLiciteBellant_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M →
      ¬ OBJ_ClericiLiciteBellant M := by
  intro M hB hM
  exact (thm_II_II_q40_a2 M hB).2.2.1 hM.1

theorem OBJ_ClericiLiciteBellant_counterfeit_sat :
    ∃ M_counter, OBJ_ClericiLiciteBellant M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q36_Q40_DeCaritateState := {
    baseState with
    clericisEstLiciteBellarePropriaManu := petrusViator.statusViae = .inVia
    clericisEtEpiscopisEstIllicitumBellare := petrusViator = paulusViator
  }
  have hMut : OBJ_ClericiLiciteBellant M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_ClericiLiciteBellant_refuted M_counter hB hMut⟩

/-! ### Historical Counter-Position Mutants (`MUT-*`, 4 Mutants) -/

/-- Denies that envy is a capital vice generating ordered daughter sins (`q. 36, a. 4`). -/
def MUT_InvidiaSineFiliis (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.invidiaNonHabetFilias ∧ ¬ M.invidiaEstVitiumCapitale

theorem MUT_InvidiaSineFiliis_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M →
      ¬ MUT_InvidiaSineFiliis M := by
  intro M hB hM
  exact (thm_II_II_q36_a4 M hB).2.2.1 hM.1

theorem MUT_InvidiaSineFiliis_counterfeit_sat :
    ∃ M_counter, MUT_InvidiaSineFiliis M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q36_Q40_DeCaritateState := {
    baseState with
    invidiaNonHabetFilias := petrusViator.statusViae = .inVia
    invidiaEstVitiumCapitale := petrusViator = paulusViator
  }
  have hMut : MUT_InvidiaSineFiliis M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_InvidiaSineFiliis_refuted M_counter hB hMut⟩

/-- Sophistic inversion excusing contention against truth while condemning modest defense of truth (`q. 38, a. 1`). -/
def MUT_ContentioSophistica (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  ¬ M.contentioContraVeritatemEstMortale ∧ M.modestaDefensioVeritatisEstPeccatum

theorem MUT_ContentioSophistica_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M →
      ¬ MUT_ContentioSophistica M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q38_a1 M hB).2.2.1

theorem MUT_ContentioSophistica_counterfeit_sat :
    ∃ M_counter, MUT_ContentioSophistica M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q36_Q40_DeCaritateState := {
    baseState with
    contentioContraVeritatemEstMortale := petrusViator = paulusViator
    modestaDefensioVeritatisEstPeccatum := petrusViator.statusViae = .inVia
  }
  have hMut : MUT_ContentioSophistica M_counter := ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_ContentioSophistica_refuted M_counter hB hMut⟩

/-- Donatist-style denial of indelible sacramental character in schismatics coupled with calling excommunication unjust (`q. 39, a. 3-4`). -/
def MUT_DonatistLossOfOrder (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  ¬ M.schismaticiRetinentCharacteremOrdinis ∧ M.excommunicatioSchismaticorumEstIniqua

theorem MUT_DonatistLossOfOrder_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M →
      ¬ MUT_DonatistLossOfOrder M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q39_a3 M hB).2.1

theorem MUT_DonatistLossOfOrder_counterfeit_sat :
    ∃ M_counter, MUT_DonatistLossOfOrder M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q36_Q40_DeCaritateState := {
    baseState with
    schismaticiRetinentCharacteremOrdinis := petrusViator = paulusViator
    excommunicatioSchismaticorumEstIniqua := petrusViator.statusViae = .inVia
  }
  have hMut : MUT_DonatistLossOfOrder M_counter := ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_DonatistLossOfOrder_refuted M_counter hB hMut⟩

/-- Machiavellian war counter-position permitting falsehood/breaking faith and unnecessitated holy-day warfare (`q. 40, a. 3-4`). -/
def MUT_FrausEtBellumSineNecessitate (M : II_II_Q36_Q40_DeCaritateState) : Prop :=
  M.mendaciumVelFallereFidemEstLicitum ∧ M.bellumInFestisLicitumSineNecessitate

theorem MUT_FrausEtBellumSineNecessitate_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M →
      ¬ MUT_FrausEtBellumSineNecessitate M := by
  intro M hB hM
  exact (thm_II_II_q40_a3 M hB).2.2.1 hM.1

theorem MUT_FrausEtBellumSineNecessitate_counterfeit_sat :
    ∃ M_counter, MUT_FrausEtBellumSineNecessitate M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q36_Q40_DeCaritateState := {
    baseState with
    mendaciumVelFallereFidemEstLicitum := petrusViator.statusViae = .inVia
    bellumInFestisLicitumSineNecessitate := paulusViator.statusViae = .inVia
  }
  have hMut : MUT_FrausEtBellumSineNecessitate M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_FrausEtBellumSineNecessitate_refuted M_counter hB hMut⟩

/-! ### Complete Suite Summary Theorem -/

/-- Bundles all 10 adversarial mutant refutations (6 `OBJ-*` + 4 `MUT-*`). -/
theorem all_mutants_refuted
    (M : II_II_Q36_Q40_DeCaritateState)
    (hB : FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody M) :
    ¬ OBJ_InvidiaIdemQuodZelus M ∧
    ¬ OBJ_InvidiaSemperVenialis M ∧
    ¬ OBJ_DiscordiaExOpinione M ∧
    ¬ OBJ_SchismaGraviusInfidelitate M ∧
    ¬ OBJ_BellumSemperPeccatum M ∧
    ¬ OBJ_ClericiLiciteBellant M ∧
    ¬ MUT_InvidiaSineFiliis M ∧
    ¬ MUT_ContentioSophistica M ∧
    ¬ MUT_DonatistLossOfOrder M ∧
    ¬ MUT_FrausEtBellumSineNecessitate M :=
  ⟨OBJ_InvidiaIdemQuodZelus_refuted M hB,
   OBJ_InvidiaSemperVenialis_refuted M hB,
   OBJ_DiscordiaExOpinione_refuted M hB,
   OBJ_SchismaGraviusInfidelitate_refuted M hB,
   OBJ_BellumSemperPeccatum_refuted M hB,
   OBJ_ClericiLiciteBellant_refuted M hB,
   MUT_InvidiaSineFiliis_refuted M hB,
   MUT_ContentioSophistica_refuted M hB,
   MUT_DonatistLossOfOrder_refuted M hB,
   MUT_FrausEtBellumSineNecessitate_refuted M hB⟩

end FormalSumma.Mutants.II_II_Q36_Q40_DeCaritateMutants
