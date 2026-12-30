import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q64_DeAngelis

/-!
@provenance st_id="I.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Intellectus", "Voluntas", "LiberumArbitrium", "Passio", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "Adversarial mutant suite for ST I, q. 64 (I_Q64_DeAngelis) proving dual refutation (RespondeoBody → ¬ Mutant) and non-vacuous counterfeit satisfiability (∃ M_counter, Mutant M_counter ∧ ¬ RespondeoBody M_counter) across all 4 articles without importing the model witness."
-/

namespace FormalSumma.Mutants.I_Q64_DeAngelisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q64_DeAngelis
open FormalSumma.Adjudicated.I_Q64_DeAngelis

/-- Minimal modal witness for constructing counterfeit states independently of the Model module. -/
private def counterModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

/-- Baseline counterfactual state grounded in `CanonicalUniverse` (`EntitasUniversi`, `omega0Ontologia`, `petrusViator`). -/
private def baseCounterState : I_Q64_DeAngelisState where
  ip                                   := defaultIP
  U                                    := EntitasUniversi
  onto                                 := omega0Ontologia
  modalis                              := counterModalis
  daemon                               := .angelusMichael
  angelusBonus                         := .angelusMichael
  homo                                 := .homo petrusViator
  statusAngeliBoni                     := .comprehensorBeatus
  statusDaemonis                       := .damnatus
  statusHominisInVia                   := petrusViator.statusViae
  hasObjection                         := fun _ _ => False
  hasSedContra                         := fun _ _ => False
  hasReply                             := fun _ _ => False
  replyResolves                        := fun _ _ _ _ => False
  cognitioInDaemoneAblata              := fun _ => False
  cognitioInDaemoneDiminuta            := fun _ => False
  potestSubtrahiExNaturaAngeli         := False
  donaNaturaliaIntegraManent           := True
  privatiCaritate                      := True
  revelatioDivinaPerAngelosVelEffectus := True
  revelatioPlenaInVerbo                := fun _ => False
  cognitioNaturalisEssentiaeDei        := fun _ => False
  puritasNaturae                       := fun _ => True
  puritasGratiae                       := fun _ => False
  habetModumCognitionis                := fun _ _ => False
  cognitioPerSubtilitatemNaturae       := True
  cognitioPerRevelationemAngelorum     := True
  cognitioPerLongamExperientiam        := True
  positioOrigenisDeFlexibilitate       := False
  tollitStabilitatemBeatitudinis       := True
  confirmataInBono                     := fun _ => True
  obstinataInMalo                      := fun _ => True
  obstinatioExGravitateCulpae          := False
  obstinatioExConditioneNaturaeEtStatus := True
  appetitusProportionaturApprehensivo  := True
  apprehenditImmobiliter               := fun _ => True
  apprehenditMobiliterDiscurrendo      := fun _ => True
  flexibileAnteElectionem              := fun _ => True
  flexibilePostElectionem              := fun _ => False
  adhaeretImmobiliterPostElectionem    := fun _ => True
  capaxPoenitentiae                    := fun _ => False
  actusDeliberatusSemperMalus          := fun _ => True
  actusNaturalisBonus                  := fun _ => True
  dolorQual                            := ⟨fun _ => False, fun _ _ => False⟩
  timorQual                            := ⟨fun _ => False, fun _ _ => False⟩
  gaudiumQual                          := ⟨fun _ => False, fun _ _ => False⟩
  appetitusSensitivusInOrganoCorporali := True
  habetOrganumCorporale                := fun _ => False
  dolorUtRenisusVoluntatis             := True
  multaVellentNonEsseQuaeSunt          := True
  poenaRepugnatVoluntati               := True
  privatiBeatitudineNaturaliterAppetita := True
  iniquaVoluntasCohibetur              := True
  dolorPropterPeccatum                 := fun _ => False
  dolorPropterPoenam                   := fun _ => True
  testaturBonitatemVoluntatis          := True
  testaturBonitatemNaturae             := True
  angeliMediiInterDeumEtHomines        := True
  providentiaProcureturInferioraPerSup := True
  procuratioBoniHumaniDirecta          := True
  procuratioBoniHumaniIndirecta        := True
  procuratioIndirectaCausalitas        := CausalitasModus.perAccidens
  debeturLocusPoenalis                 := fun _ => True
  aerCaliginosusUsqueAdIudicium        := True
  omnesMaliInInfernoPostIudicium      := True
  omnesBoniInCaeloPostIudicium         := True
  locusMutatNaturamAngeli              := False
  locusContristatVoluntatem            := True
  poenaDiminutaInAere                  := False

/-! ## Mutant 1 (`ST I, q. 64, a. 1`, obj. 1–2): Total Loss of Natural Intellectual Knowledge -/

/-- Objection mutant asserting that demons' natural knowledge of truth is abolished or diminished
and that natural gifts are not preserved entire. -/
def OBJ_Q64_A1_TotalIntellectualBlindness (M : I_Q64_DeAngelisState) : Prop :=
  M.cognitioInDaemoneAblata .naturalis ∧
  M.cognitioInDaemoneDiminuta .naturalis ∧
  ¬ M.donaNaturaliaIntegraManent

theorem OBJ_Q64_A1_TotalIntellectualBlindness_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q64_A1_TotalIntellectualBlindness M := by
  intro M hB hMut
  exact (thm_I_q64_a1 M hB).2.1 hMut.1

theorem OBJ_Q64_A1_TotalIntellectualBlindness_counterfeit_sat :
    ∃ M_counter, OBJ_Q64_A1_TotalIntellectualBlindness M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q64_DeAngelisState :=
    { baseCounterState with
      cognitioInDaemoneAblata   := fun g => g = .naturalis
      cognitioInDaemoneDiminuta := fun g => g = .naturalis
      donaNaturaliaIntegraManent := False }
  have hMut : OBJ_Q64_A1_TotalIntellectualBlindness M_counter := ⟨rfl, rfl, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_Q64_A1_TotalIntellectualBlindness_refuted M_counter hB hMut⟩

/-! ## Mutant 2 (`ST I, q. 64, a. 2`): Origen's Thesis of Post-Fall Flexibility & Repentance -/

/-- Historical counter-position (Origen) claiming the demonic will remains flexible after choice
and capable of repentance. -/
def MUT_Q64_A2_OrigenesUniversalFlexibility (M : I_Q64_DeAngelisState) : Prop :=
  M.positioOrigenisDeFlexibilitate ∧
  M.flexibilePostElectionem M.daemon ∧
  M.capaxPoenitentiae M.daemon

theorem MUT_Q64_A2_OrigenesUniversalFlexibility_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q64_A2_OrigenesUniversalFlexibility M := by
  intro M hB hMut
  exact (thm_I_q64_a2 M hB).2.2.2.1 hMut.1

theorem MUT_Q64_A2_OrigenesUniversalFlexibility_counterfeit_sat :
    ∃ M_counter, MUT_Q64_A2_OrigenesUniversalFlexibility M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q64_DeAngelisState :=
    { baseCounterState with
      positioOrigenisDeFlexibilitate := True
      flexibilePostElectionem        := fun _ => True
      capaxPoenitentiae              := fun _ => True }
  have hMut : MUT_Q64_A2_OrigenesUniversalFlexibility M_counter := ⟨trivial, trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_Q64_A2_OrigenesUniversalFlexibility_refuted M_counter hB hMut⟩

/-! ## Mutant 3 (`ST I, q. 64, a. 3`, obj. 1–3): Sorrow as Sensitive Passion & Penitent Sorrow -/

/-- Objection mutant collapsing *secundum quid* volitional sorrow into *simpliciter* sensitive
passion and attributing penitent sorrow for sin itself (`dolorPropterPeccatum`) to demons. -/
def OBJ_Q64_A3_SensitivePassionAndPenitentSorrow (M : I_Q64_DeAngelisState) : Prop :=
  M.dolorQual.simpliciter M.daemon ∧
  M.dolorQual.secundumQuid .utPassioAppetitusSensitivi M.daemon ∧
  M.dolorPropterPeccatum M.daemon

theorem OBJ_Q64_A3_SensitivePassionAndPenitentSorrow_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q64_A3_SensitivePassionAndPenitentSorrow M := by
  intro M hB hMut
  exact (thm_I_q64_a3 M hB).2.1 hMut.1

theorem OBJ_Q64_A3_SensitivePassionAndPenitentSorrow_counterfeit_sat :
    ∃ M_counter, OBJ_Q64_A3_SensitivePassionAndPenitentSorrow M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q64_DeAngelisState :=
    { baseCounterState with
      dolorQual            := ⟨fun _ => True, fun r _ => r = .utPassioAppetitusSensitivi⟩
      dolorPropterPeccatum := fun _ => True }
  have hMut : OBJ_Q64_A3_SensitivePassionAndPenitentSorrow M_counter := ⟨trivial, rfl, trivial⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_Q64_A3_SensitivePassionAndPenitentSorrow_refuted M_counter hB hMut⟩

/-! ## Mutant 4 (`ST I, q. 64, a. 4`, obj. 1–3): Per Se Demonic Service & Diminished Aerial Penalty -/

/-- Counter-position claiming demons procure human good *per se*, have their punishment lessened in
the darksome atmosphere, and suffer natural alteration from spatial locus. -/
def MUT_Q64_A4_PerSeDivineCooperationAndInertLocus (M : I_Q64_DeAngelisState) : Prop :=
  M.procuratioIndirectaCausalitas = CausalitasModus.perSe ∧
  M.poenaDiminutaInAere ∧
  M.locusMutatNaturamAngeli

theorem MUT_Q64_A4_PerSeDivineCooperationAndInertLocus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q64_A4_PerSeDivineCooperationAndInertLocus M := by
  intro M hB hMut
  have hNotPerSe := (thm_I_q64_a4 M hB).2.2.2.2.2.2.2.1
  exact hNotPerSe hMut.1

theorem MUT_Q64_A4_PerSeDivineCooperationAndInertLocus_counterfeit_sat :
    ∃ M_counter, MUT_Q64_A4_PerSeDivineCooperationAndInertLocus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q64_DeAngelisState :=
    { baseCounterState with
      procuratioIndirectaCausalitas := CausalitasModus.perSe
      poenaDiminutaInAere           := True
      locusMutatNaturamAngeli       := True }
  have hMut : MUT_Q64_A4_PerSeDivineCooperationAndInertLocus M_counter := ⟨rfl, trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_Q64_A4_PerSeDivineCooperationAndInertLocus_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_Q64_DeAngelisMutants
