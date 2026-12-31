import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q01_Q03_DeFide

/-!
@provenance st_id="II-II.q1.a3" locus="objectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Falsum", "Scientia", "Fides", "Substantia", "ArticulusFidei", "FidesInformis", "ConfessioFidei", "Disputatio"]
@english_summary "Adversarial mutant suite for ST II-II, qq. 1–3 (De Fide) defining 8 independent doctrinal and structural counter-positions (OBJ_* and MUT_*), each proven both refuted by RespondeoBody and counterfeit-satisfiable without importing the Model file."
-/
namespace FormalSumma.Mutants.II_II_Q01_Q03_DeFideMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q01_Q03_DeFide
open FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide

/-- Self-contained modal order for constructing counterfeit-satisfiable mutant states. -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Self-contained divine law instance grounded in `Ω₀` for counterfeit-satisfiable mutant states. -/
private def counterfeitLexDivina : Lex GenusPraecepti where
  estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  adBonumCommune       := petrusViator ∈ Ω₀.agents ∧ paulusViator ∈ Ω₀.agents
  aCuraCommunitatis    := petrusViator.characters.baptism = true
  promulgatio          := paulusViator.graceAndHabits.synderesis = true
  praecipit            := fun g => g = .negativum ∨ g = .affirmativum

/-- Self-contained base state (does not import the Model module) used solely to instantiate counterfeit states. -/
private def baseCounterState : II_II_Q01_Q03_DeFideState where
  ratioFidei           := ⟨"counterfeitBase"⟩
  ordoModalis          := counterfeitOrdoModalis
  lexDivina            := counterfeitLexDivina
  statusArticulationis := ⟨omega0Ontologia.esseIdemCumEssentia .deusActusPurus, False⟩
  distinctioTriplexActus :=
    { idemRe           := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      differensRatione := fun r₁ r₂ => r₁ ≠ r₂ }
  cognitioFidei :=
    { quodIntelligitur := .obiectumMateriale
      quoIntelligitur  := ⟨"counterfeitBase"⟩ }
  ip :=
    { ip_0011_cognitumPerModumCognoscentis                 := omega0Ontologia.formaSubstantialis (.homo petrusViator)
      ip_0012_habitusPerRationemFormalem                   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      ip_0013_evidensNecessitatAssensum                    := petrusViator.statusViae = .inVia
      ip_0014_naturaSubordinataIndigetPerfectioneSuperiori := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
      ip_0015_actusExteriorEtPraeceptumAffirmativum        := petrusViator.characters.baptism = true }
  disputatio_q1_a1 := disputatio_II_II_q1_a1
  disputatio_q2_a2 := disputatio_II_II_q2_a2
  obiectumFormaleEstVeritasPrimaRevelata := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  obiectumMaterialeInOrdineAdDeum        := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  nihilSubFideNisiPerVeritatemPrimam     := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  obiectumComplexumExParteRei               := False
  resCreditaEstIncomplexa                   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  enuntiabileComplexumExParteCredentis      := omega0Ontologia.materiaPrima (.homo petrusViator)
  actusCredendiTerminaturAdRemNonEnuntiabile := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  falsumSubestFideiPerSe     := False
  veritasPrimaExcluditFalsum := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  falsumTantumPerAccidens    := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  opinioErroneaExtraFidem    := paulusViator.graceAndHabits.infusedVirtues = false
  assensusFideiPerVoluntatemInVia    := petrusViator.statusViae = .inVia
  visumEtCreditumSimulEodemSubiecto  := False
  visioBeataExcluditFidem            := StatusViae.comprehensorBeatus ≠ StatusViae.inVia
  scientiaExPrincipiisVisis           := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  perSeNotumDemonstrabileQuoadNos     := False
  scitumEtCreditumSimulEodemSubiecto  := False
  scitumEtCreditumInDiversisSubiectis := petrusViator ≠ paulusViator
  divisioInArticulos                                := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  distinctioArticulorumSecundumSe                   := False
  distinctioArticulorumQuoadNosSpecialisDifficultas := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  substantiaArticulorumInvarians          := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  creveruntArticuliQuantumAdSubstantiam   := False
  creveruntArticuliQuantumAdExplicationem := petrusViator.personId < paulusViator.personId
  contineturInPrimisPrincipiis            := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  explicatioArticulorum                   := fun
    | .antePeccatum            => 1
    | .postPeccatumAnteChristum => 7
    | .postGratiamRevelatam    => 14
  articuliOrdinanturAdBeatitudinem     := petrusViator.statusViae = .inVia
  partitioDivinitasVelHumanitasChristi := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  numArticuliDivinitatis               := 7
  numArticuliHumanitatis               := 7
  numArticuliTotales                   := 14
  trinitasArticulusPersonam            := fun p => p = .pater ∨ p = .filius ∨ p = .spiritusSanctus
  collectioInSymbolo          := Ω₀.agents.length > 1
  breveEtClarumCompendium     := petrusViator.characters.baptism = true
  regulaUnitatisContraErrores := paulusViator.characters.baptism = true
  servatSubstantiamFidei      := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  summusPontifexHabetAuctoritatemUniversalem := petrusViator.characters.orders = some .presbyter
  potestasOrdinandiSymbolumSummiPontificis   := petrusViator.ecclesialBonds.jurisdiction = true
  novaEditioContraErroresServatSubstantiam   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  cogitatioActus := fun
    | .dubitatio | .suspicio | .opinio | .fides => petrusViator.statusViae = .inVia
    | _                                         => False
  assensusFirmusActus := fun
    | .intellectusPrincipiorum | .scientiaDemonstrativa | .visioBeata | .fides => petrusViator.statusViae = .inVia
    | _                                                                        => False
  motusAbObiectoViso := fun
    | .intellectusPrincipiorum | .scientiaDemonstrativa | .visioBeata => petrusViator.statusViae = .inVia
    | _                                                               => False
  credereMotusAbImperioVoluntatis := petrusViator.graceAndHabits.synderesis = true
  unusActusUnusHabitusFidei       := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  credereDeoEstRatioFormalis      := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  credereDeumEstObiectumMateriale := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  credereInDeumEstFinisVoluntatis := petrusViator.graceAndHabits.charity = true
  naturaHumanaSubordinataAdBeatitudinemSupernaturalem := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  participatioScientiaeDivinae                        := petrusViator.graceAndHabits.infusedVirtues = true
  credereSupraRationemNecessariumAdSalutem            := petrusViator.statusViae = .inVia
  crederePraeambulaNecessariumAdSalutem  := paulusViator.statusViae = .inVia
  confertRationePraeambuli               := fun r => r = .citius ∨ r = .communius ∨ r = .certius
  relictumSoliRationiTriplexInconveniens := paulusViator.graceAndHabits.infusedVirtues = false
  primaCredibiliaExpliciteNecessitateMedii          := petrusViator.characters.baptism = true
  secundariaCredibiliaExpliciteSimpliciter          := False
  secundariaCredibiliaImpliciteInPraeparationeAnimi := paulusViator.characters.baptism = true
  secundariaVirtuteInPrimisPrincipiis               := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  omnesAequaliterTenenturExplicite  := False
  maioresHabentOfficiumDocendi      := petrusViator.characters.orders = some .presbyter
  minoresHabentOfficiumDocendi      := False
  minoresSubordinanturInFideMaiorum := paulusViator.characters.orders = none
  mensuraExplicationis              := fun
    | .maiorPraelatus => 14
    | .minorSimplex   => 7
  fidesChristiNecessitateMediiSemper    := petrusViator.characters.baptism = true
  explicitaChristiPostGratiamProOmnibus := petrusViator.characters.baptism = true
  explicitaChristiAnteChristum          := fun g => g = .maiorPraelatus
  implicitaChristiAnteChristumMinores   := paulusViator.characters.orders = none
  trinitasImplicatPersonam                 := fun p => p = .pater ∨ p = .filius ∨ p = .spiritusSanctus
  explicitaChristiImplicatTrinitatem       := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  explicitaChristiSineTrinitate            := False
  explicitaTrinitatisPostGratiamProOmnibus := petrusViator.characters.baptism = true
  explicitaTrinitatisAnteChristum          := fun g => g = .maiorPraelatus
  implicitaTrinitatisAnteChristumMinores   := paulusViator.characters.orders = none
  genusActusCredendi                             := GenusActus.actusHumanus
  actusCredendiEstIntellectusImperatusAVoluntate := petrusViator.graceAndHabits.synderesis = true
  fidesFormataCumGratiaEtLiberoMeritoria         := petrusViator.graceAndHabits.charity = true
  fidesInformisMeritoria                         := False
  actusSineLiberoArbitrioMeritorius              := False
  ratioDiminuitMeritum              := fun o => o = .praecedensAssensum
  ratioPraecedensCompellensDiminuit := petrusViator.statusViae = .inVia
  refutatCredereSineRatione         := paulusViator.graceAndHabits.infusedVirtues = false
  ratioConsequensAugetMeritum       := petrusViator.graceAndHabits.charity = true
  ratioConsequensExAmoreVeritatis   := petrusViator.graceAndHabits.charity = true
  confessioEstActusExterior             := petrusViator.ecclesialBonds.jurisdiction = true
  confessioEstActusInteriorCredere      := False
  confessioOrdinaturAdFinemFidei        := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  confessioEstActusFidei                := petrusViator.characters.baptism = true
  confessioManifestatioVeritatisDivinae := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  confessioElicitusVelImperatus         := petrusViator.characters.confirmation = true
  praeceptumObligatSemper                       := fun g => g = .negativum ∨ g = .affirmativum
  praeceptumObligatAdSemper                     := fun g => g = .negativum
  negatioFideiCompatibilisCumSalute             := False
  confessioProLocoEtTemporeHonorisVelUtilitatis := petrusViator.characters.confirmation = true

/-! ### Mutant 1: Falsehood falls *per se* under faith (`ST II-II, q. 1, a. 3`) -/

/-- Objection claiming that something false can fall *per se* under genuine faith. -/
def OBJ_II_II_q1_a3_falsumSubestFidei (M : II_II_Q01_Q03_DeFideState) : Prop :=
  M.falsumSubestFideiPerSe

theorem OBJ_II_II_q1_a3_falsumSubestFidei_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M →
      ¬ OBJ_II_II_q1_a3_falsumSubestFidei M := by
  intro M hB hMut
  exact (thm_II_II_q1_a3 M hB).1 hMut

theorem OBJ_II_II_q1_a3_falsumSubestFidei_counterfeit_sat :
    ∃ M_counter, OBJ_II_II_q1_a3_falsumSubestFidei M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with falsumSubestFideiPerSe := omega0Ontologia.esseIdemCumEssentia .deusActusPurus }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q1_a3 _ hB).1 rfl

/-! ### Mutant 2: Simultaneous *scientia* and *fides* in the same subject (`ST II-II, q. 1, a. 5`) -/

/-- Objection claiming that the same subject can simultaneously hold demonstrative science and faith of the same object. -/
def OBJ_II_II_q1_a5_scitumEtCreditumSimul (M : II_II_Q01_Q03_DeFideState) : Prop :=
  M.scitumEtCreditumSimulEodemSubiecto

theorem OBJ_II_II_q1_a5_scitumEtCreditumSimul_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M →
      ¬ OBJ_II_II_q1_a5_scitumEtCreditumSimul M := by
  intro M hB hMut
  exact (thm_II_II_q1_a5 M hB).2.2.2.1 hMut

theorem OBJ_II_II_q1_a5_scitumEtCreditumSimul_counterfeit_sat :
    ∃ M_counter, OBJ_II_II_q1_a5_scitumEtCreditumSimul M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with scitumEtCreditumSimulEodemSubiecto := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q1_a5 _ hB).2.2.2.1 rfl

/-! ### Mutant 3: Growth of articles *quantum ad substantiam* (`ST II-II, q. 1, a. 7`) -/

/-- Counter-position claiming that the articles of faith increase in their very substance across history rather than only in explication. -/
def MUT_II_II_q1_a7_creveruntArticuliSubstantia (M : II_II_Q01_Q03_DeFideState) : Prop :=
  M.creveruntArticuliQuantumAdSubstantiam

theorem MUT_II_II_q1_a7_creveruntArticuliSubstantia_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M →
      ¬ MUT_II_II_q1_a7_creveruntArticuliSubstantia M := by
  intro M hB hMut
  exact (thm_II_II_q1_a7 M hB).2.2.2.2.1 hMut

theorem MUT_II_II_q1_a7_creveruntArticuliSubstantia_counterfeit_sat :
    ∃ M_counter, MUT_II_II_q1_a7_creveruntArticuliSubstantia M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M_counter := by
  have hlt : petrusViator.personId < paulusViator.personId := by decide
  refine ⟨{ baseCounterState with creveruntArticuliQuantumAdSubstantiam := petrusViator.personId < paulusViator.personId }, hlt, ?_⟩
  intro hB
  exact (thm_II_II_q1_a7 _ hB).2.2.2.2.1 hlt

/-! ### Mutant 4: Twelve total articles instead of fourteen (`ST II-II, q. 1, a. 8`) -/

/-- Counter-position asserting twelve total articles instead of Aquinas's 7+7=14 division. -/
def MUT_II_II_q1_a8_duodecimArticuli (M : II_II_Q01_Q03_DeFideState) : Prop :=
  M.numArticuliTotales = 12

theorem MUT_II_II_q1_a8_duodecimArticuli_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M →
      ¬ MUT_II_II_q1_a8_duodecimArticuli M := by
  intro M hB hMut
  have h14 : M.numArticuliTotales = 14 := (thm_II_II_q1_a8 M hB).2.2.2.1
  unfold MUT_II_II_q1_a8_duodecimArticuli at hMut
  omega

theorem MUT_II_II_q1_a8_duodecimArticuli_counterfeit_sat :
    ∃ M_counter, MUT_II_II_q1_a8_duodecimArticuli M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with numArticuliTotales := 12 }, rfl, ?_⟩
  intro hB
  have h14 := (thm_II_II_q1_a8 _ hB).2.2.2.1
  change (12 : Nat) = 14 at h14
  omega

/-! ### Mutant 5: Equal explicit-faith obligation for all believers (`ST II-II, q. 2, a. 6`) -/

/-- Counter-position claiming that *maiores* and *minores* are equally bound to explicit faith in every article. -/
def MUT_II_II_q2_a6_aequalitasExplicitaOmnium (M : II_II_Q01_Q03_DeFideState) : Prop :=
  M.omnesAequaliterTenenturExplicite

theorem MUT_II_II_q2_a6_aequalitasExplicitaOmnium_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M →
      ¬ MUT_II_II_q2_a6_aequalitasExplicitaOmnium M := by
  intro M hB hMut
  exact (thm_II_II_q2_a6 M hB).2.1 hMut

theorem MUT_II_II_q2_a6_aequalitasExplicitaOmnium_counterfeit_sat :
    ∃ M_counter, MUT_II_II_q2_a6_aequalitasExplicitaOmnium M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with omnesAequaliterTenenturExplicite := petrusViator.characters.baptism = true }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q2_a6 _ hB).2.1 rfl

/-! ### Mutant 6: Unformed faith as meritorious (`ST II-II, q. 2, a. 9`) -/

/-- Counter-position claiming that unformed faith without charity is meritorious. -/
def MUT_II_II_q2_a9_fidesInformisMeritoria (M : II_II_Q01_Q03_DeFideState) : Prop :=
  M.fidesInformisMeritoria

theorem MUT_II_II_q2_a9_fidesInformisMeritoria_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M →
      ¬ MUT_II_II_q2_a9_fidesInformisMeritoria M := by
  intro M hB hMut
  exact (thm_II_II_q2_a9 M hB).2.2.2.2.1 hMut

theorem MUT_II_II_q2_a9_fidesInformisMeritoria_counterfeit_sat :
    ∃ M_counter, MUT_II_II_q2_a9_fidesInformisMeritoria M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with fidesInformisMeritoria := paulusViator.graceAndHabits.synderesis = true }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q2_a9 _ hB).2.2.2.2.1 rfl

/-! ### Mutant 7: Exterior denial of faith compatible with salvation (`ST II-II, q. 3, a. 2`) -/

/-- Counter-position claiming that denying the faith is compatible with salvation, relaxing the negative precept binding *semper et ad semper*. -/
def MUT_II_II_q3_a2_negatioCompatibilisCumSalute (M : II_II_Q01_Q03_DeFideState) : Prop :=
  M.negatioFideiCompatibilisCumSalute

theorem MUT_II_II_q3_a2_negatioCompatibilisCumSalute_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M →
      ¬ MUT_II_II_q3_a2_negatioCompatibilisCumSalute M := by
  intro M hB hMut
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNegNotCompat, _⟩
  exact hNegNotCompat hMut

theorem MUT_II_II_q3_a2_negatioCompatibilisCumSalute_counterfeit_sat :
    ∃ M_counter, MUT_II_II_q3_a2_negatioCompatibilisCumSalute M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with negatioFideiCompatibilisCumSalute := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNegNotCompat, _⟩
  exact hNegNotCompat rfl

/-! ### Mutant 8: Collapsed bijective Disputatio topology (`II-II.q1.a1`) -/

/-- Structural mutant flattening the non-bijective `II-II.q1.a1` Disputatio graph into an equal-count bijection (`numObj = numRes`). -/
def MUT_II_II_q1_a1_disputatioBijectiva (M : II_II_Q01_Q03_DeFideState) : Prop :=
  M.disputatio_q1_a1.numObj = M.disputatio_q1_a1.numRes

theorem MUT_II_II_q1_a1_disputatioBijectiva_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M →
      ¬ MUT_II_II_q1_a1_disputatioBijectiva M := by
  intro M hB hMut
  have h1 := thm_II_II_q1_a1 M hB
  have hObj : M.disputatio_q1_a1.numObj = 3 := h1.2.2.2.1
  have hRes : M.disputatio_q1_a1.numRes = 2 := h1.2.2.2.2.2.1
  unfold MUT_II_II_q1_a1_disputatioBijectiva at hMut
  omega

theorem MUT_II_II_q1_a1_disputatioBijectiva_counterfeit_sat :
    ∃ M_counter, MUT_II_II_q1_a1_disputatioBijectiva M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with disputatio_q1_a1 := { disputatio_II_II_q1_a1 with numRes := 3, directRespObj := [] } }, rfl, ?_⟩
  intro hB
  have hRes := (thm_II_II_q1_a1 _ hB).2.2.2.2.2.1
  change (3 : Nat) = 2 at hRes
  omega

end FormalSumma.Mutants.II_II_Q01_Q03_DeFideMutants
