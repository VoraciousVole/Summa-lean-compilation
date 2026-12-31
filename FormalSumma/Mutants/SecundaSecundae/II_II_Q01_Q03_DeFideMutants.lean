import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q01_Q03_DeFide

/-!
@provenance st_id="II-II.q1.a3" locus="objectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Falsum", "Scientia", "Fides", "PerSeNotum", "Substantia", "ArticulusFidei", "FidesInformis", "ConfessioFidei", "Disputatio"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP adversarial mutant suite for ST II-II, qq. 1–3 (De Fide), defining 8 independent first-order structural countermodels over EntitasUniversi (Ω₀, omega0Ontologia, omega0OrdoModalis) with zero bare-Prop flips and zero Model import, each dual-proven refuted by RespondeoBody and counterfeit-satisfiable."
-/
namespace FormalSumma.Mutants.II_II_Q01_Q03_DeFideMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q01_Q03_DeFide
open FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide

/-- Self-contained divine law instance grounded in `Ω₀` without importing `II_II_Q01_Q03_DeFideModel`. -/
private def counterfeitLexDivina : Lex GenusPraecepti where
  estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  adBonumCommune       := petrusViator ∈ Ω₀.agents ∧ paulusViator ∈ Ω₀.agents
  aCuraCommunitatis    := petrusViator.characters.baptism = true
  promulgatio          := paulusViator.graceAndHabits.synderesis = true
  praecipit            := fun g => g = .negativum ∨ g = .affirmativum

/-- Self-contained neutral baseline state over `EntitasUniversi` grounded in `Ω₀`, `omega0Ontologia`,
    and `omega0OrdoModalis` without importing `II_II_Q01_Q03_DeFideModel`. -/
private def baseCounterState : II_II_Q01_Q03_DeFideState EntitasUniversi where
  ip :=
    { ip_0011_cognitumPerModumCognoscentis                 := omega0Ontologia.formaSubstantialis (.homo petrusViator)
      ip_0012_habitusPerRationemFormalem                   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      ip_0013_evidensNecessitatAssensum                    := petrusViator.statusViae = .inVia
      ip_0014_naturaSubordinataIndigetPerfectioneSuperiori := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
      ip_0015_actusExteriorEtPraeceptumAffirmativum        := petrusViator.characters.baptism = true }
  ontologia   := omega0Ontologia
  ordoModalis := omega0OrdoModalis
  lexDivina   := counterfeitLexDivina

  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  numResponsiones := canonNumResponsiones
  disputatioEdge  := canonDisputatioEdge
  directRespondeo := canonDirectRespondeo
  q1a1Ledger      := disputatioMapQ1A1
  q2a2Ledger      := disputatioMapQ2A2

  habitusFideiFormatae := .habitusQualitasInhaerens
  habitusFideiInformis := .albedoInhaerens
  habitusCorridor := fun h =>
    match h with
    | .albedoInhaerens =>
      { subiectum       := .homo paulusViator
        facultas        := .intellectusSubImperioVoluntatis
        ratioFormalis   := ⟨"veritasPrimaCounter"⟩
        origo           := .infususADeo
        medium          := .mediumRationis
        habetCaritatem  := false
        habetPrudentiam := false }
    | _ =>
      { subiectum       := .homo petrusViator
        facultas        := .intellectusSubImperioVoluntatis
        ratioFormalis   := ⟨"veritasPrimaCounter"⟩
        origo           := .infususADeo
        medium          := .mediumRationis
        habetCaritatem  := true
        habetPrudentiam := true }

  actusCredendiFormatus := .habitusQualitasInhaerens
  actusCredendiInformis := .albedoInhaerens
  actusConfessionis     := .homo petrusViator
  actusNegationisFidei  := .homo paulusViator
  actusCorridor := fun a =>
    match a with
    | .animalIrrationaleBrutum =>
      { agens                := .homo paulusViator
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
    | .homo s =>
      if s == paulusViator then
        { agens                := .homo paulusViator
          genus                := .actusHumanus
          obiectumExterius     := .negatioFideiExterior
          finisOperantis       := .evasioPericuliTemporalis
          qualObiecti          := .malum
          qualCircumstantiae   := .bonum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := false }
      else
        { agens                := .homo petrusViator
          genus                := .actusHumanus
          obiectumExterius     := .confessioVeritatisDivinae
          finisOperantis       := .utilitasProximiInFide
          qualObiecti          := .bonum
          qualCircumstantiae   := .bonum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := true }
    | _ =>
      { agens                := .homo petrusViator
        genus                := .actusHumanus
        obiectumExterius     := .assensusVeritatiPrimae
        finisOperantis       := .beatitudoAeternaEtHonorDei
        qualObiecti          := .bonum
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }

  deusVeritasPrima        := .deusActusPurus
  effectusOrdinatusAdDeum := .angelusMichael
  resSaecularisExtraDeum  := .corpusNaturaleLapideum
  ratioVeritatisPrimae    := ⟨"veritasPrimaCounter"⟩
  cognitioFidei           := fun x => ⟨x, ⟨"veritasPrimaCounter"⟩⟩
  estVeritasPrimaRatio    := fun r => r = ⟨"veritasPrimaCounter"⟩
  estRevelataADeoRatio    := fun r => r = ⟨"veritasPrimaCounter"⟩
  estRatioFormalisFidei   := fun r => r = ⟨"veritasPrimaCounter"⟩
  subestFideiMaterialiter := fun x => x = .deusActusPurus ∨ x = .angelusMichael
  ordinaturAdDeum         := fun x => x = .angelusMichael

  enuntiabileArticuli       := .habitusQualitasInhaerens
  enuntiabileFalsumErroneum := .panisSubstantia
  complexitasObiecti :=
    { simpliciter  := fun x => x = .habitusQualitasInhaerens
      secundumQuid := fun r x =>
        match r with
        | .exParteReiCreditae             => x = .habitusQualitasInhaerens
        | .exParteIntellectusCognoscentis => x = .deusActusPurus ∨ x = .habitusQualitasInhaerens }
  terminaturAssensusAd := fun e res => e = .habitusQualitasInhaerens ∧ res = .deusActusPurus
  subestFideiModo := fun p m =>
    match m with
    | .perSe       => p = .habitusQualitasInhaerens
    | .perAccidens => p = .panisSubstantia
  estEnuntiabileFalsum       := fun p => p = .panisSubstantia
  estOpinioErroneaExtraFidem := fun p => p = .panisSubstantia

  viatorFidelis          := .homo petrusViator
  viatorDemonstrans      := .homo paulusViator
  comprehensorPatriae    := .homo christusComprehensorHumanitas
  principiumPerSeNotum   := .angelusMichael
  praeambulumDeumEsse    := .habitusQualitasInhaerens
  mysteriumSupraRationem := .speciesEucharisticaSineSubiecto
  statusViaeSubiecti := fun x =>
    match x with
    | .homo s => s.statusViae
    | _       => .inVia
  visumAb    := fun s x => s = .homo christusComprehensorHumanitas ∧ x = .speciesEucharisticaSineSubiecto
  scitumAb   := fun s x => s = .homo paulusViator ∧ x = .habitusQualitasInhaerens
  creditumAb := fun s x =>
    s = .homo petrusViator ∧ (x = .speciesEucharisticaSineSubiecto ∨ x = .habitusQualitasInhaerens)
  scibileEtCredibileDiversis := fun s₁ s₂ x =>
    s₁ ≠ s₂ ∧ (s₁ = .homo paulusViator ∧ x = .habitusQualitasInhaerens) ∧
    (s₂ = .homo petrusViator ∧ (x = .speciesEucharisticaSineSubiecto ∨ x = .habitusQualitasInhaerens))
  compatibilitasScientiaeQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r x =>
        match r with
        | .idemSubiectumEodemTempore => petrusViator = paulusViator
        | .diversaSubiecta           => x = .habitusQualitasInhaerens }
  perSeNotumStatus := fun x =>
    match x with
    | .angelusMichael => ⟨True, True⟩
    | .deusActusPurus | .habitusQualitasInhaerens => ⟨True, False⟩
    | _ => ⟨False, False⟩
  estDemonstrabileRatione := fun x => x = .habitusQualitasInhaerens

  distinctioArticulorum :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x => r = .quoadNosSpecialisDifficultas ∧ x = .deusActusPurus }
  divisibilisInArticulos := fun x => x = .habitusQualitasInhaerens
  incrementumArticulorum :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ => r = .quantumAdExplicationem }
  contineturInSubstantiaPrimorum := fun _ => True
  explicatioArticulorum := fun
    | .antePeccatum             => 1
    | .postPeccatumAnteChristum => 7
    | .postGratiamRevelatam     => 14

  symbolumFidei  := .habitusQualitasInhaerens
  summusPontifex := .homo petrusViator
  numArticuliPartis := fun _ => 7
  numArticuliTotales := fun _ => 14
  articulusImplicatPersonam := fun _ p => p = .pater ∨ p = .filius ∨ p = .spiritusSanctus
  ordinaturAdBeatitudinem       := fun x => x = .habitusQualitasInhaerens
  estCompendiumRegulaeFidei     := fun x => x = .habitusQualitasInhaerens
  servatSubstantiamFidei        := fun x => x = .habitusQualitasInhaerens
  habetAuctoritatemUniversalem  := fun x => x = .homo petrusViator
  habetPotestatemEdendiSymbolum := fun x => x = .homo petrusViator

  habetCogitationemInquisitivam := fun
    | .dubitatio | .suspicio | .opinio | .fides => True
    | _                                         => False
  habetAssensumFirmum := fun
    | .intellectusPrincipiorum | .scientiaDemonstrativa | .visioBeata | .fides => True
    | _                                                                        => False
  moveturAbObiectoViso := fun
    | .intellectusPrincipiorum | .scientiaDemonstrativa | .visioBeata => True
    | _                                                               => False
  moveturAbImperioVoluntatis := fun a => a = .habitusQualitasInhaerens
  distinctioTriplexActus :=
    { idemRe           := fun _ _ => True
      differensRatione := fun r₁ r₂ => r₁ ≠ r₂ }
  unusActusEtHabitusFidei    := fun a => a = .habitusQualitasInhaerens
  aspectusActusFidei         := fun a _ => a = .habitusQualitasInhaerens
  respicitRationemFormalem   := fun a => a = .habitusQualitasInhaerens
  respicitObiectumMateriale  := fun a => a = .habitusQualitasInhaerens
  ordinaturAdFinemVoluntatis := fun a => a = .habitusQualitasInhaerens

  subordinaturBeatitudiniSupernaturali := fun x => x = .homo petrusViator
  participatScientiamDivinam           := fun x => x = .homo petrusViator
  necessariumCredereAdSalutem          := fun _ => True
  relictumSoliRationi                  := fun _ => True
  cognosciturAPaucis                   := fun _ => True
  cognosciturPostLongumTempus          := fun _ => True
  cognosciturCumAdmixtioneErroris      := fun _ => True
  confertRationePraeambuli             := fun _ _ => True
  articulusSecundarius                 := .albedoInhaerens
  teneturCredereQual :=
    { simpliciter  := fun x => x = .speciesEucharisticaSineSubiecto
      secundumQuid := fun _ _ => True }

  habetOfficiumDocendi      := fun g => g = .maiorPraelatus
  subordinaturInFideMaiorum := fun g => g = .minorSimplex
  mensuraExplicationis := fun
    | .maiorPraelatus => 14
    | .minorSimplex   => 7
  teneturExpliciteChristum := fun t g =>
    t = .postGratiamRevelatam ∨ (t = .postPeccatumAnteChristum ∧ g = .maiorPraelatus)
  teneturExpliciteTrinitatem := fun t g =>
    t = .postGratiamRevelatam ∨ (t = .postPeccatumAnteChristum ∧ g = .maiorPraelatus)
  explicitaChristiSineTrinitate := fun _ => False

  actusSineLiberoArbitrio := .animalIrrationaleBrutum
  habetLiberumArbitrium   := fun a => a = .habitusQualitasInhaerens ∨ a = .albedoInhaerens
  estActusMeritorius      := fun a => a = .habitusQualitasInhaerens
  ratioHumanaPraecedensRefutans := .albedoInhaerens
  ratioHumanaConsequensAmans    := .habitusQualitasInhaerens
  ordoRationisHumanae := fun r =>
    if r == .habitusQualitasInhaerens then .consequensAssensum else .praecedensAssensum
  refutatCredereSineRatione := fun r => r = .albedoInhaerens
  inquirereExAmoreVeritatis := fun r => r = .habitusQualitasInhaerens
  diminuitMeritumFidei      := fun r => r = .albedoInhaerens
  augetMeritumFidei         := fun r => r = .habitusQualitasInhaerens

  confessioQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r a => r = .actusExteriorConfessio ∧ a = .homo petrusViator }
  manifestatVeritatemDivinam        := fun a => a = .homo petrusViator
  praeceptumObligatSemper           := fun _ => True
  praeceptumObligatAdSemper         := fun g => g = .negativum
  locusPersecutionisPublicae        := .panisSubstantia
  locusTranquillusPrivatus          := .corpusNaturaleLapideum
  estTempusEtLocus                  := fun l => l = .panisSubstantia ∨ l = .corpusNaturaleLapideum
  omissioDetrahitHonoriVelUtilitati := fun l => l = .panisSubstantia
  obligatConfessioProLocoEtTempore  := fun l => l = .panisSubstantia
  compatibilisCumSalute             := fun a => a = .homo petrusViator

/-! ### Mutant 1: Falsehood Falling *Per Se* Under Faith (`ST II-II, q. 1, a. 3, obj. 1–3`) -/

def OBJ_II_II_q1_a3_falsumSubestFideiPerSe {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  ∃ p : U, M.subestFideiModo p .perSe ∧ M.estEnuntiabileFalsum p

theorem OBJ_II_II_q1_a3_falsumSubestFideiPerSe_refuted {U : Type} :
    ∀ (M : II_II_Q01_Q03_DeFideState U), RespondeoBody M →
      ¬ OBJ_II_II_q1_a3_falsumSubestFideiPerSe M := by
  intro M hB ⟨p, hPS, hF⟩
  exact (thm_II_II_q1_a3 M hB).1 p hPS hF

theorem OBJ_II_II_q1_a3_falsumSubestFideiPerSe_counterfeit_sat :
    ∃ (M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi),
      OBJ_II_II_q1_a3_falsumSubestFideiPerSe M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi :=
    { baseCounterState with
      subestFideiModo := fun p _ => p = .panisSubstantia }
  have hM : OBJ_II_II_q1_a3_falsumSubestFideiPerSe M_counter := ⟨.panisSubstantia, rfl, rfl⟩
  exact ⟨M_counter, hM, fun hB => OBJ_II_II_q1_a3_falsumSubestFideiPerSe_refuted M_counter hB hM⟩

/-! ### Mutant 2: Simultaneous *Scientia* and *Fides* in One Subject (`ST II-II, q. 1, a. 5, obj. 3–4`) -/

def OBJ_II_II_q1_a5_scitumEtCreditumEodemSubiecto {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  ∃ s x : U, M.scitumAb s x ∧ M.creditumAb s x

theorem OBJ_II_II_q1_a5_scitumEtCreditumEodemSubiecto_refuted {U : Type} :
    ∀ (M : II_II_Q01_Q03_DeFideState U), RespondeoBody M →
      ¬ OBJ_II_II_q1_a5_scitumEtCreditumEodemSubiecto M := by
  intro M hB ⟨s, x, hS, hC⟩
  exact (thm_II_II_q1_a5 M hB).2.2.2.1 s s x hS hC rfl

theorem OBJ_II_II_q1_a5_scitumEtCreditumEodemSubiecto_counterfeit_sat :
    ∃ (M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi),
      OBJ_II_II_q1_a5_scitumEtCreditumEodemSubiecto M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi :=
    { baseCounterState with
      scitumAb   := fun s x => s = .homo petrusViator ∧ x = .habitusQualitasInhaerens
      creditumAb := fun s x => s = .homo petrusViator ∧ x = .habitusQualitasInhaerens }
  have hM : OBJ_II_II_q1_a5_scitumEtCreditumEodemSubiecto M_counter :=
    ⟨.homo petrusViator, .habitusQualitasInhaerens, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  exact ⟨M_counter, hM, fun hB => OBJ_II_II_q1_a5_scitumEtCreditumEodemSubiecto_refuted M_counter hB hM⟩

/-! ### Mutant 3: Wave-2 Conflation Treating *Per Se Nota Quoad Nos* Principles as Demonstrable (`ST II-II, q. 1, a. 5`) -/

def MUT_II_II_q1_a5_perSeNotumQuoadNosDemonstrabile {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  ∃ p : U, (M.perSeNotumStatus p).quoadNos ∧ M.estDemonstrabileRatione p

theorem MUT_II_II_q1_a5_perSeNotumQuoadNosDemonstrabile_refuted {U : Type} :
    ∀ (M : II_II_Q01_Q03_DeFideState U), RespondeoBody M →
      ¬ MUT_II_II_q1_a5_perSeNotumQuoadNosDemonstrabile M := by
  intro M hB ⟨p, hQN, hDem⟩
  exact (thm_II_II_q1_a5 M hB).2.2.1 p hQN hDem

theorem MUT_II_II_q1_a5_perSeNotumQuoadNosDemonstrabile_counterfeit_sat :
    ∃ (M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi),
      MUT_II_II_q1_a5_perSeNotumQuoadNosDemonstrabile M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi :=
    { baseCounterState with
      estDemonstrabileRatione := fun x => x = .angelusMichael ∨ x = .habitusQualitasInhaerens }
  have hM : MUT_II_II_q1_a5_perSeNotumQuoadNosDemonstrabile M_counter :=
    ⟨.angelusMichael, trivial, Or.inl rfl⟩
  exact ⟨M_counter, hM, fun hB => MUT_II_II_q1_a5_perSeNotumQuoadNosDemonstrabile_refuted M_counter hB hM⟩

/-! ### Mutant 4: Substantial Growth and Historical Regression of Articles (`ST II-II, q. 1, a. 7`) -/

def MUT_II_II_q1_a7_incrementumSubstantialeEtRegressio {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  M.incrementumArticulorum.simpliciter M.symbolumFidei ∧
  M.explicatioArticulorum .postGratiamRevelatam < M.explicatioArticulorum .antePeccatum

theorem MUT_II_II_q1_a7_incrementumSubstantialeEtRegressio_refuted {U : Type} :
    ∀ (M : II_II_Q01_Q03_DeFideState U), RespondeoBody M →
      ¬ MUT_II_II_q1_a7_incrementumSubstantialeEtRegressio M := by
  intro M hB ⟨hSimp, _⟩
  exact (thm_II_II_q1_a7 M hB).2.2.2.1.1 hSimp

theorem MUT_II_II_q1_a7_incrementumSubstantialeEtRegressio_counterfeit_sat :
    ∃ (M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi),
      MUT_II_II_q1_a7_incrementumSubstantialeEtRegressio M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi :=
    { baseCounterState with
      incrementumArticulorum :=
        { simpliciter  := fun s => s = .habitusQualitasInhaerens
          secundumQuid := fun _ s => s = .habitusQualitasInhaerens }
      explicatioArticulorum := fun
        | .antePeccatum             => 14
        | .postPeccatumAnteChristum => 7
        | .postGratiamRevelatam     => 1 }
  have hM : MUT_II_II_q1_a7_incrementumSubstantialeEtRegressio M_counter := ⟨rfl, by decide⟩
  exact ⟨M_counter, hM, fun hB => MUT_II_II_q1_a7_incrementumSubstantialeEtRegressio_refuted M_counter hB hM⟩

/-! ### Mutant 5: Twelve Articles Omitting the Holy Spirit (`ST II-II, q. 1, a. 8`) -/

def MUT_II_II_q1_a8_duodecimArticuliSineSpirituSancto {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  M.numArticuliTotales M.symbolumFidei = 12 ∧
  ¬ M.articulusImplicatPersonam M.symbolumFidei .spiritusSanctus

theorem MUT_II_II_q1_a8_duodecimArticuliSineSpirituSancto_refuted {U : Type} :
    ∀ (M : II_II_Q01_Q03_DeFideState U), RespondeoBody M →
      ¬ MUT_II_II_q1_a8_duodecimArticuliSineSpirituSancto M := by
  intro M hB ⟨h12, _⟩
  have h14 := (thm_II_II_q1_a8 M hB).2.2.1
  omega

theorem MUT_II_II_q1_a8_duodecimArticuliSineSpirituSancto_counterfeit_sat :
    ∃ (M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi),
      MUT_II_II_q1_a8_duodecimArticuliSineSpirituSancto M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi :=
    { baseCounterState with
      numArticuliPartis := fun _ => 6
      numArticuliTotales := fun _ => 12
      articulusImplicatPersonam := fun _ p => p = .pater ∨ p = .filius }
  have hM : MUT_II_II_q1_a8_duodecimArticuliSineSpirituSancto M_counter :=
    ⟨rfl, by decide⟩
  exact ⟨M_counter, hM, fun hB => MUT_II_II_q1_a8_duodecimArticuliSineSpirituSancto_refuted M_counter hB hM⟩

/-! ### Mutant 6: Equal Explicit-Faith Measure Between *Minores* and *Maiores* (`ST II-II, q. 2, a. 6, obj. 1–3`) -/

def OBJ_II_II_q2_a6_aequalisMensuraMinorumEtMaiorum {U : Type} (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  M.mensuraExplicationis .minorSimplex = M.mensuraExplicationis .maiorPraelatus ∧
  M.habetOfficiumDocendi .minorSimplex

theorem OBJ_II_II_q2_a6_aequalisMensuraMinorumEtMaiorum_refuted {U : Type} :
    ∀ (M : II_II_Q01_Q03_DeFideState U), RespondeoBody M →
      ¬ OBJ_II_II_q2_a6_aequalisMensuraMinorumEtMaiorum M := by
  intro M hB ⟨hEq, _⟩
  exact (thm_II_II_q2_a6 M hB).2.2.2.2.1 hEq

theorem OBJ_II_II_q2_a6_aequalisMensuraMinorumEtMaiorum_counterfeit_sat :
    ∃ (M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi),
      OBJ_II_II_q2_a6_aequalisMensuraMinorumEtMaiorum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi :=
    { baseCounterState with
      mensuraExplicationis := fun _ => 14
      habetOfficiumDocendi := fun g => g = .maiorPraelatus ∨ g = .minorSimplex }
  have hM : OBJ_II_II_q2_a6_aequalisMensuraMinorumEtMaiorum M_counter := ⟨rfl, Or.inr rfl⟩
  exact ⟨M_counter, hM, fun hB => OBJ_II_II_q2_a6_aequalisMensuraMinorumEtMaiorum_refuted M_counter hB hM⟩

/-! ### Mutant 7: Unformed Infused Faith as Perfect Virtue & Meritorious (`ST II-II, q. 2, a. 9`) -/

def MUT_II_II_q2_a9_fidesInformisVirtusPerfectaEtMeritoria {U : Type}
    (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  estVirtusPerfectaSimpliciter (M.habitusCorridor M.habitusFideiInformis) ∧
  M.estActusMeritorius M.actusCredendiInformis

theorem MUT_II_II_q2_a9_fidesInformisVirtusPerfectaEtMeritoria_refuted {U : Type} :
    ∀ (M : II_II_Q01_Q03_DeFideState U), RespondeoBody M →
      ¬ MUT_II_II_q2_a9_fidesInformisVirtusPerfectaEtMeritoria M := by
  intro M hB ⟨hPerf, _⟩
  exact (thm_II_II_q2_a9 M hB).2.2.2.1 hPerf

theorem MUT_II_II_q2_a9_fidesInformisVirtusPerfectaEtMeritoria_counterfeit_sat :
    ∃ (M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi),
      MUT_II_II_q2_a9_fidesInformisVirtusPerfectaEtMeritoria M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi :=
    { baseCounterState with
      habitusCorridor := fun _ =>
        { subiectum       := .homo paulusViator
          facultas        := .intellectusSubImperioVoluntatis
          ratioFormalis   := ⟨"veritasPrimaCounter"⟩
          origo           := .infususADeo
          medium          := .mediumRationis
          habetCaritatem  := true
          habetPrudentiam := true }
      estActusMeritorius := fun a => a = .habitusQualitasInhaerens ∨ a = .albedoInhaerens }
  have hM : MUT_II_II_q2_a9_fidesInformisVirtusPerfectaEtMeritoria M_counter :=
    ⟨⟨rfl, rfl⟩, Or.inr rfl⟩
  exact ⟨M_counter, hM, fun hB =>
    MUT_II_II_q2_a9_fidesInformisVirtusPerfectaEtMeritoria_refuted M_counter hB hM⟩

/-! ### Mutant 8: Exterior Denial Excused by Temporal End & Spurious Bijective `q1.a1` Reply (`ST II-II, q. 3, a. 2` & `q. 1, a. 1`) -/

def MUT_II_II_q3_a2_negatioExcusataFineEtSpuriaBijectioQ1A1 {U : Type}
    (M : II_II_Q01_Q03_DeFideState U) : Prop :=
  estActusBonusSimpliciter (M.actusCorridor M.actusNegationisFidei) ∧
  M.disputatioEdge .q1_a1 2 2 = some .refutedPremise

theorem MUT_II_II_q3_a2_negatioExcusataFineEtSpuriaBijectioQ1A1_refuted {U : Type} :
    ∀ (M : II_II_Q01_Q03_DeFideState U), RespondeoBody M →
      ¬ MUT_II_II_q3_a2_negatioExcusataFineEtSpuriaBijectioQ1A1 M := by
  intro M hB ⟨hBon, _⟩
  exact (thm_II_II_q3_a2 M hB).2.2.2.1.2 hBon

theorem MUT_II_II_q3_a2_negatioExcusataFineEtSpuriaBijectioQ1A1_counterfeit_sat :
    ∃ (M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi),
      MUT_II_II_q3_a2_negatioExcusataFineEtSpuriaBijectioQ1A1 M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q01_Q03_DeFideState EntitasUniversi :=
    { baseCounterState with
      actusCorridor := fun _ =>
        { agens                := .homo paulusViator
          genus                := .actusHumanus
          obiectumExterius     := .negatioFideiExterior
          finisOperantis       := .evasioPericuliTemporalis
          qualObiecti          := .bonum
          qualCircumstantiae   := .bonum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := true }
      disputatioEdge := fun a r o =>
        if a == .q1_a1 && r == 2 && o == 2 then some .refutedPremise else canonDisputatioEdge a r o }
  have hBon : estActusBonusSimpliciter (M_counter.actusCorridor M_counter.actusNegationisFidei) :=
    ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩
  have hM : MUT_II_II_q3_a2_negatioExcusataFineEtSpuriaBijectioQ1A1 M_counter := ⟨hBon, rfl⟩
  exact ⟨M_counter, hM, fun hB =>
    MUT_II_II_q3_a2_negatioExcusataFineEtSpuriaBijectioQ1A1_refuted M_counter hB hM⟩

end FormalSumma.Mutants.II_II_Q01_Q03_DeFideMutants
