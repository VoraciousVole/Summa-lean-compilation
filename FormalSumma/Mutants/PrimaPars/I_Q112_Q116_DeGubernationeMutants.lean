import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q112_Q116_DeGubernatione

/-!
@provenance st_id="I.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Virtus", "Imperium", "Ratio", "Viator", "Voluntarium", "Natura", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "CorpusCaeleste"]
@english_summary "Adversarial mutant suite for ST I, qq. 112-116 (I_Q112_Q116_DeGubernatione) proving dual refutation (RespondeoBody → ¬ Mutant) and non-vacuous counterfeit satisfiability (∃ M_counter, Mutant M_counter ∧ ¬ RespondeoBody M_counter) across qq. 112-116 without importing the model witness."
-/

namespace FormalSumma.Mutants.I_Q112_Q116_DeGubernationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q112_Q116_DeGubernatione
open FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione

/-- Minimal modal witness for constructing counterfeit states independently of the Model module. -/
private def counterModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Baseline counterfactual state grounded in `CanonicalUniverse` (`EntitasUniversi`, `omega0Ontologia`, `petrusViator`). -/
private def baseCounterState : I_Q112_Q116_DeGubernationeState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := counterModalis
  deus := .deusActusPurus
  angelusCustos := .angelusMichael
  angelusSupremus := .angelusMichael
  angelusMinistrans := .angelusMichael
  homoViator := .homo petrusViator
  daemon := .angelusMichael
  corpusInferius := .corpusNaturaleLapideum
  corpusCaeleste := .panisSubstantia
  providentiaOrd := .deusActusPurus
  fatumOrd := .panisSubstantia
  distinctioProvFatum :=
    { idemRe := fun _ _ => True
      differensRatione := fun x y => x ≠ y }
  hasObjection := fun _ _ => False
  hasSedContra := fun _ _ => False
  hasReply := fun _ _ => False
  replyResolvesObjection := fun _ _ _ _ => False
  directRespondeoResolves := fun _ _ => False
  -- q. 112
  aliquiAngeliMittuntur := True
  missioEstMinisteriumSubImperioDei := True
  virtusAngelicaFinitaApplicaturCorpori := True
  missioNonObscuratContemplationem := True
  omnesAngeliMittuntur := False
  primaHierarchiaNonMittiturExterius := True
  angelusAssisterePred := ⟨fun _ => False, fun _ _ => False⟩
  omnesBeatiAssistuntSecundumQuid := True
  supremiAssistuntSimpliciter := True
  ordoMittitur := fun _ => False
  ordoGratiaeNonPraetermittitur := True
  -- q. 113
  hominesAbAngelisCustodiuntur := True
  variabileRegiturPerImmutabile := True
  singulisHominibusSinguliAngeliCustodes := True
  animaRationalisIndividueIncorruptibilis := True
  custodiaPertinetAdUltimumOrdinem := True
  omniHominiInViaEstAngelusCustos := True
  statusCustodiae := petrusViator.statusViae
  comprehensoresNonIndigentCustodia := True
  custodiaIncipitANativitate := True
  inUteroCustoditurPerMatrisAngelum := True
  angelusCustosNumquamTotaliterDeserit := True
  angelusDoleatDePerditioneCustoditi := False
  voluntasBeatiAdhaeretIustitiaeDivinae := True
  interAngelosEstDiscordiaVoluntatis := False
  resistentiaSignificatConsultationem := True
  -- q. 114
  hominesADaemonibusImpugnantur := True
  malitiaImpugnationisADaemone := True
  ordinatioImpugnationisADeo := True
  tentareAdMalumPropriumDiaboli := True
  deusTentatAdManifestationemVirtutis := True
  causalitasDiaboliInOmnePeccatum := .perAccidens
  omniaPeccataPerSeExDaemone := False
  actusHumanusPotestPeccareSineDaemone := fun _ => True
  daemonesPossuntVeraMiraculaSimpliciter := False
  prodigiaDaemonumMirabiliaQuoadNos := ⟨True, False⟩
  prodigiaDaemonumPerRationesSeminales := True
  daemonSuperatusExHocArceturSemper := False
  impugnatioCoerceturExClementiaDivina := True
  -- q. 115
  aliquodCorpusEstActivum := True
  agereSequiturEsseInActu := True
  solaMateriaPrimaPurePassiva := True
  formaSubstantialisAgitPerQualitates := True
  occasionalismusEtAtomismusRefutati := True
  rationesSeminalesInCorporibus := fun _ => True
  corporaCaelestiaCausaGenerationis := True
  corporaCaelestiaAguntPerMotumLocalem := True
  corporaCaelestiaCausaDirectaActusHum := False
  corporaCaelestiaAguntPerAccidensPass := True
  intellectusEtVoluntasImmunitasACorpore := True
  daemonesSubdunturActioniCaelesti := False
  daemonesSuntSubstantiaeIncorporeae := True
  corporaCaelestiaImponuntNecessitatem := False
  effectusCorporalesContingentes := True
  -- q. 116
  fatumAstrologicumNecessariumEst := False
  ensPerAccidensHabetCausamPerSe := False
  fatumUtOrdinatioCausarumSecundarumEst := True
  fatumEstInRebusCreatis := True
  providentiaEstInIntellectuDivino := True
  fatumImmobileExParteSecundarumCausarum := False
  fatumImmobileExSuppositioneProvidentiae := True
  fatumNonImponitNecessitatemAbsolutam := True
  omniaSubsuntFato := False
  eaQuaeFiuntPerSecundasCausasSubsuntFato := True
  immediataDivinaSupraFatum := True

/-! ## Mutant 1 (`ST I, q. 112, aa. 2–3`, obj.): Universal Angelic Mission & Unqualified Assistance -/

/-- Objection mutant claiming all angels (including Seraphim) are sent in external ministry
and collapsing *secundum quid* into *simpliciter* assistance for administering angels. -/
def OBJ_Q112_A2_A3_AllAngelsSentAndEqualAssistance (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  M.omnesAngeliMittuntur ∧
  M.ordoMittitur .seraphim ∧
  M.angelusAssisterePred.simpliciter M.angelusMinistrans

theorem OBJ_Q112_A2_A3_AllAngelsSentAndEqualAssistance_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione.RespondeoBody M →
      ¬ OBJ_Q112_A2_A3_AllAngelsSentAndEqualAssistance M := by
  intro M hB hMut
  exact (thm_I_q112_a2 M hB).1 hMut.1

theorem OBJ_Q112_A2_A3_AllAngelsSentAndEqualAssistance_counterfeit_sat :
    ∃ M_counter, OBJ_Q112_A2_A3_AllAngelsSentAndEqualAssistance M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q112_Q116_DeGubernationeState :=
    { baseCounterState with
      omnesAngeliMittuntur := True
      ordoMittitur := fun _ => True
      angelusAssisterePred := ⟨fun _ => True, fun _ _ => True⟩ }
  have hMut : OBJ_Q112_A2_A3_AllAngelsSentAndEqualAssistance M_counter := ⟨trivial, trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_Q112_A2_A3_AllAngelsSentAndEqualAssistance_refuted M_counter hB hMut⟩

/-! ## Mutant 2 (`ST I, q. 113, aa. 7–8`, obj.): Angelic Grief & Discord of Wills -/

/-- Objection mutant attributing grief over the perdition of guarded humans and discord of wills
to good guardian angels. -/
def OBJ_Q113_A7_A8_AngelicGriefAndDiscordOfWills (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  M.angelusDoleatDePerditioneCustoditi ∧
  M.interAngelosEstDiscordiaVoluntatis

theorem OBJ_Q113_A7_A8_AngelicGriefAndDiscordOfWills_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione.RespondeoBody M →
      ¬ OBJ_Q113_A7_A8_AngelicGriefAndDiscordOfWills M := by
  intro M hB hMut
  exact (thm_I_q113_a7 M hB).1 hMut.1

theorem OBJ_Q113_A7_A8_AngelicGriefAndDiscordOfWills_counterfeit_sat :
    ∃ M_counter, OBJ_Q113_A7_A8_AngelicGriefAndDiscordOfWills M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q112_Q116_DeGubernationeState :=
    { baseCounterState with
      angelusDoleatDePerditioneCustoditi := True
      interAngelosEstDiscordiaVoluntatis := True }
  have hMut : OBJ_Q113_A7_A8_AngelicGriefAndDiscordOfWills M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_Q113_A7_A8_AngelicGriefAndDiscordOfWills_refuted M_counter hB hMut⟩

/-! ## Mutant 3 (`ST I, q. 114, aa. 3–4`): Per Se Demonic Sin Causation & Demonic Miracles -/

/-- Counter-position claiming the devil is the *per se* cause of every sin and that demons can
perform true miracles *simpliciter*. -/
def MUT_Q114_A3_A4_PerSeDemonicSinAndTrueMiracles (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  M.causalitasDiaboliInOmnePeccatum = CausalitasModus.perSe ∧
  M.omniaPeccataPerSeExDaemone ∧
  M.daemonesPossuntVeraMiraculaSimpliciter

theorem MUT_Q114_A3_A4_PerSeDemonicSinAndTrueMiracles_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione.RespondeoBody M →
      ¬ MUT_Q114_A3_A4_PerSeDemonicSinAndTrueMiracles M := by
  intro M hB hMut
  exact (thm_I_q114_a3 M hB).2.1 hMut.1

theorem MUT_Q114_A3_A4_PerSeDemonicSinAndTrueMiracles_counterfeit_sat :
    ∃ M_counter, MUT_Q114_A3_A4_PerSeDemonicSinAndTrueMiracles M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q112_Q116_DeGubernationeState :=
    { baseCounterState with
      causalitasDiaboliInOmnePeccatum := CausalitasModus.perSe
      omniaPeccataPerSeExDaemone := True
      daemonesPossuntVeraMiraculaSimpliciter := True }
  have hMut : MUT_Q114_A3_A4_PerSeDemonicSinAndTrueMiracles M_counter := ⟨rfl, trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_Q114_A3_A4_PerSeDemonicSinAndTrueMiracles_refuted M_counter hB hMut⟩

/-! ## Mutant 4 (`ST I, q. 115, aa. 1, 4, 6`): Occasionalism & Celestial Compulsion of Will -/

/-- Historical counter-position (Avicebron's occasionalism combined with astrological determinism)
denying corporeal activity while making heavenly bodies direct, necessitating causes of human acts. -/
def MUT_Q115_A1_A4_OccasionalismAndCelestialNecessitation (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  ¬ M.aliquodCorpusEstActivum ∧
  M.corporaCaelestiaCausaDirectaActusHum ∧
  M.corporaCaelestiaImponuntNecessitatem

theorem MUT_Q115_A1_A4_OccasionalismAndCelestialNecessitation_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione.RespondeoBody M →
      ¬ MUT_Q115_A1_A4_OccasionalismAndCelestialNecessitation M := by
  intro M hB hMut
  exact hMut.1 (thm_I_q115_a1 M hB).1

theorem MUT_Q115_A1_A4_OccasionalismAndCelestialNecessitation_counterfeit_sat :
    ∃ M_counter, MUT_Q115_A1_A4_OccasionalismAndCelestialNecessitation M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q112_Q116_DeGubernationeState :=
    { baseCounterState with
      aliquodCorpusEstActivum := False
      corporaCaelestiaCausaDirectaActusHum := True
      corporaCaelestiaImponuntNecessitatem := True }
  have hMut : MUT_Q115_A1_A4_OccasionalismAndCelestialNecessitation M_counter := ⟨id, trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_Q115_A1_A4_OccasionalismAndCelestialNecessitation_refuted M_counter hB hMut⟩

/-! ## Mutant 5 (`ST I, q. 116, aa. 1, 3, 4`): Stoic Fatalism & Universal Absolute Necessity -/

/-- Historical counter-position (Stoic/astrological fatalism) affirming necessary stellar fate,
immutability in second causes, and universal subjection of all things to fate. -/
def MUT_Q116_A1_A3_StoicFatalismAndUniversalFate (M : I_Q112_Q116_DeGubernationeState) : Prop :=
  M.fatumAstrologicumNecessariumEst ∧
  M.fatumImmobileExParteSecundarumCausarum ∧
  M.omniaSubsuntFato

theorem MUT_Q116_A1_A3_StoicFatalismAndUniversalFate_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione.RespondeoBody M →
      ¬ MUT_Q116_A1_A3_StoicFatalismAndUniversalFate M := by
  intro M hB hMut
  exact (thm_I_q116_a1 M hB).1 hMut.1

theorem MUT_Q116_A1_A3_StoicFatalismAndUniversalFate_counterfeit_sat :
    ∃ M_counter, MUT_Q116_A1_A3_StoicFatalismAndUniversalFate M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q112_Q116_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q112_Q116_DeGubernationeState :=
    { baseCounterState with
      fatumAstrologicumNecessariumEst := True
      fatumImmobileExParteSecundarumCausarum := True
      omniaSubsuntFato := True }
  have hMut : MUT_Q116_A1_A3_StoicFatalismAndUniversalFate M_counter := ⟨trivial, trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_Q116_A1_A3_StoicFatalismAndUniversalFate_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_Q112_Q116_DeGubernationeMutants
