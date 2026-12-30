import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q117_Q119_DeGubernatione

/-!
@provenance st_id="I.q117.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "AnimaSeparata", "PerSe", "Conveniens", "Virtus", "Substantia", "Ens", "Ratio", "Simpliciter", "SecundumQuid", "MateriaSignata", "Possibile"]
@english_summary "Adversarial verifier and counterfeit-satisfiability suite for FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione across 5 doctrinal mutants (Averroist monopsychism, human illumination of angels, traducianism of the intellectual soul, Origenist pre-creation of souls, and non-substantial mixture in nutrition). Independently grounded in Ω₀ without importing the Model module."
-/

namespace FormalSumma.Mutants.I_Q117_Q119_DeGubernationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q117_Q119_DeGubernatione
open FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione

/-- Baseline state grounded in `Ω₀` / `omega0Ontologia` used to build counterfeit witnesses by flipping target fields. -/
private def counterfeitBase : I_Q117_Q119_DeGubernationeState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  distinctioCarnis := {
    idemRe := fun _ _ => True
    differensRatione := fun a b => a ≠ b
  }
  mediumDoctrinae := ⟨EntitasUniversi.homo paulusViator, ⟨"signaSensibiliaEtOrdoPrincipiorum"⟩⟩
  deus := EntitasUniversi.deusActusPurus
  angelus := EntitasUniversi.angelusMichael
  homoMagister := EntitasUniversi.homo petrusViator
  homoDiscipulus := EntitasUniversi.homo paulusViator
  animaSeparata := EntitasUniversi.homo (stepMors petrusViator .animaSeparataBeata)
  animalBrutum := EntitasUniversi.panisSubstantia
  scientiaPropriaDiscipuli := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .cognitioInCommuniPerPrincipia
  }
  actioHominisInAngelum := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .manifestatioCogitationumCordis
  }
  subsistentiaAnimaeSensitivae := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .virtualiterUtInstrumentum
  }
  generatioHominisAGenerante := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .perDispositionemMateriae
  }
  permanenciaAlimentiInCorpore := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .secundumSpeciemPerConversionem
  }
  generatioExSubstantiaGenerantis := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .inPotentiaEtVirtuteFormae
  }
  hasObjection := fun a o => o.toNat ≤ (disputatioOf a).objectionCount
  hasSedContra := fun a s => s.toNat ≤ (disputatioOf a).sedContraCount
  hasReply := fun a r => r.toNat ≤ (disputatioOf a).replyCount
  replyResolves := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  homoPotestDocereAliumCausandoScientiam := True
  docensAgitUtPrincipiumExteriusCoadiuvans := True
  intellectusPossibilisInPotentiaPuraAdIntelligibilia := True
  intellectusDiscipuliEtMagistriMultiplicati := True
  docensProponitSignaEtOrdinemPrincipiorumAdConclusiones := True
  omnesIntellectusHumaniEiusdemGradusNaturalis := True
  unusIntellectusPossibilisOmniumHominum := False
  addiscereEstTantumReminisci := False
  magisterCausatLumenIntellectusAutSpeciesDirecte := False
  scientiaInMagistroEstQualitasActivaNaturalis := False
  maximiHominesSubiciunturMinimorumAngelorumGradui := True
  homoPotestManifestareAngelisCogitationesCordisPerLocutionem := True
  solusDeusNovitAbsconditaCordis := True
  angeliIlluminanturAbHominibusDeRebusDivinis := False
  homoInViaActualiterMaiorAngelo := False
  apostoliDocueruntAngelosIlluminandoDeDivinitate := False
  materiaCorporalisObeditAdNutumSoliDeo := True
  agensNaturaleAdFormamCompositumExMateriaEtForma := True
  animaHumanaImmutatExterioremMateriamTantumMediantibusCorporibus := True
  sanctiFaciuntMiraculaVirtuteGratiaeNonNaturae := True
  materiaCorporalisNaturaliterObeditSubstantiaeSpirituali := False
  animaPerSolamApprehensionemSineCorporeImmutatExterioremMateriam := False
  animaUnitaMovetCorpusTantumUtVivificatum := True
  nullumCorpusVivificaturAbAnimaSeparata := True
  virtusAnimaeNaturaliterDeterminataAdCorpusProprium := True
  animaSeparataVirtuteDivinaExceditLimitesNaturales := True
  animaSeparataNaturaliVirtutePotestMovereCorpusLocaliter := False
  daemonesVereSuntAnimaeMortuorumInNecromantia := False
  animaSensitivaTraduciturCumSemine := True
  animaSensitivaNonEstFormaSubsistensPerSe := True
  fieriProprieCompetitCompositisNonFormisInhaerentibus := True
  virtusActivaInSemineEstInstrumentumDerivatumAbAnimaGenerantis := True
  animaSensitivaBrutorumCreaturImmediateADeo := False
  virtusSeminalisIpsaFitAnimaSensitiva := False
  virtusActivaInMateriaNonProducitEffectumImmaterialem := True
  animaIntellectivaTranscenditMateriamOperatioSineOrgano := True
  animaIntellectivaEstFormaSubsistensCuiCompetitEsseEtFieri := True
  animaIntellectivaProduciturSolumPerCreationemADeo := True
  virtusSeminalisDisponitMateriamUtAgensInferiusSubDeo := True
  animaIntellectivaTraduciturCumSemine := False
  tresAnimaeDistinctaeSimultaneaeInHomine := False
  animaVegetativaPerMutationemGradualemFitIntellectiva := False
  animaeHumanaeCreanturSimulCumInfusioneInCorpora := True
  unioAnimaeAdCorpusEstNaturalisEtPerSe := True
  nonEstConveniensDeumIncipereAbImperfectisEtPraeterNaturam := True
  quiesSeptimiDieiExcluditNovasSpeciesNonNovaIndividua := True
  animaeHumanaePraecreataeSimulAbInitioMundi := False
  unioAnimaeAdCorpusEstPerAccidensVelPoenalis := False
  animaSolaEstHomo := False
  unumquodqueSeHabetAdVeritatemSicutAdEsse := True
  alimentumVereConvertiturInVeritatemHumanaeNaturae := True
  naturaIndividualisIncluditMateriamSignatamEtFormamIndividuatam := True
  multiplicatioMateriaeFitPerConversionemAlteriusNonExNihilo := True
  formaHumanaRestrictaEstAdUnamMateriamPrimamIndividuam := False
  nutritioEstTantumMixturaSineConversioneSubstantiali := False
  semenEstDeSuperfluoAlimentiAnteConversionemInMembra := True
  semenEstTotumInPotentiaHabensVirtutemAdTotumCorpus := True
  reductioDePotentiaAdActumFitGradatim := True
  similitudoGeneratiSequiturFormamAgentisNonMateriam := True
  christusInAdamSecundumSubstantiamCorporeamNonVirtutemSeminalem := True
  semenEstDecisioExMembrisIamFormatis := False
  semenEstParvumAnimalInActu := False

/-! ## Mutant 1: Averroist Monopsychism (`I.q117.a1`) -/

/-- Counter-position (Averroes): a single possible intellect is shared by all humans, denying multiplied intellects. -/
def MUT_Averroes_UnusIntellectus (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.unusIntellectusPossibilisOmniumHominum ∧
  ¬ M.intellectusDiscipuliEtMagistriMultiplicati

theorem MUT_Averroes_UnusIntellectus_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione.RespondeoBody M →
      ¬ MUT_Averroes_UnusIntellectus M := by
  intro M hB hMut
  obtain ⟨_, _, hQ117, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, hNoAv, _⟩ := hQ117.1
  exact hNoAv hMut.1

theorem MUT_Averroes_UnusIntellectus_counterfeit_sat :
    ∃ M_counter, MUT_Averroes_UnusIntellectus M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q117_Q119_DeGubernationeState :=
    { counterfeitBase with
      unusIntellectusPossibilisOmniumHominum := True
      intellectusDiscipuliEtMagistriMultiplicati := False }
  refine ⟨M_counter, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact MUT_Averroes_UnusIntellectus_refuted M_counter hB ⟨trivial, id⟩

/-! ## Mutant 2: Human Enlightenment of Angels (`I.q117.a2`, Objections 1–3) -/

/-- Objection mutant: men illuminate angels on divine truths (*simpliciter*), denying angelic superiority. -/
def OBJ_I_q117_a2_IlluminatioAngelorum (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.angeliIlluminanturAbHominibusDeRebusDivinis ∧
  M.actioHominisInAngelum.simpliciter M.homoMagister

theorem OBJ_I_q117_a2_IlluminatioAngelorum_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione.RespondeoBody M →
      ¬ OBJ_I_q117_a2_IlluminatioAngelorum M := by
  intro M hB hMut
  obtain ⟨_, _, hQ117, _, _⟩ := hB
  obtain ⟨_, _, _, _, hNoIll, _⟩ := hQ117.2.1
  exact hNoIll hMut.1

theorem OBJ_I_q117_a2_IlluminatioAngelorum_counterfeit_sat :
    ∃ M_counter, OBJ_I_q117_a2_IlluminatioAngelorum M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q117_Q119_DeGubernationeState :=
    { counterfeitBase with
      angeliIlluminanturAbHominibusDeRebusDivinis := True
      actioHominisInAngelum := {
        simpliciter := fun _ => True
        secundumQuid := fun _ _ => True
      } }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact OBJ_I_q117_a2_IlluminatioAngelorum_refuted M_counter hB ⟨trivial, trivial⟩

/-! ## Mutant 3: Traducianism of the Intellectual Soul (`I.q118.a2`) -/

/-- Counter-position (Traducianism): the intellectual soul is transmitted with semen rather than created immediately by God. -/
def MUT_Traducianismus_AnimaeIntellectivae (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.animaIntellectivaTraduciturCumSemine ∧
  ¬ M.animaIntellectivaProduciturSolumPerCreationemADeo

theorem MUT_Traducianismus_AnimaeIntellectivae_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione.RespondeoBody M →
      ¬ MUT_Traducianismus_AnimaeIntellectivae M := by
  intro M hB hMut
  obtain ⟨_, _, _, hQ118, _⟩ := hB
  obtain ⟨_, _, _, _, _, hNoTrad, _⟩ := hQ118.2.1
  exact hNoTrad hMut.1

theorem MUT_Traducianismus_AnimaeIntellectivae_counterfeit_sat :
    ∃ M_counter, MUT_Traducianismus_AnimaeIntellectivae M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q117_Q119_DeGubernationeState :=
    { counterfeitBase with
      animaIntellectivaTraduciturCumSemine := True
      animaIntellectivaProduciturSolumPerCreationemADeo := False }
  refine ⟨M_counter, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact MUT_Traducianismus_AnimaeIntellectivae_refuted M_counter hB ⟨trivial, id⟩

/-! ## Mutant 4: Origenist Pre-Creation & Punitive Embodiment (`I.q118.a3`) -/

/-- Counter-position (Origenism): human souls were pre-created simultaneously at the beginning and united per accidens. -/
def MUT_Origenes_PraecreatioAnimarum (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.animaeHumanaePraecreataeSimulAbInitioMundi ∧
  M.unioAnimaeAdCorpusEstPerAccidensVelPoenalis

theorem MUT_Origenes_PraecreatioAnimarum_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione.RespondeoBody M →
      ¬ MUT_Origenes_PraecreatioAnimarum M := by
  intro M hB hMut
  obtain ⟨_, _, _, hQ118, _⟩ := hB
  obtain ⟨_, _, _, _, _, hNoPrae, _⟩ := hQ118.2.2
  exact hNoPrae hMut.1

theorem MUT_Origenes_PraecreatioAnimarum_counterfeit_sat :
    ∃ M_counter, MUT_Origenes_PraecreatioAnimarum M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q117_Q119_DeGubernationeState :=
    { counterfeitBase with
      animaeHumanaePraecreataeSimulAbInitioMundi := True
      unioAnimaeAdCorpusEstPerAccidensVelPoenalis := True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact MUT_Origenes_PraecreatioAnimarum_refuted M_counter hB ⟨trivial, trivial⟩

/-! ## Mutant 5: Nutrition as Mere Mixture Without Substantial Conversion (`I.q119.a1`) -/

/-- Objection mutant: nutrition is only a mechanical mixture without substantial conversion into human nature. -/
def OBJ_I_q119_a1_NutritioSineConversione (M : I_Q117_Q119_DeGubernationeState) : Prop :=
  M.nutritioEstTantumMixturaSineConversioneSubstantiali ∧
  ¬ M.alimentumVereConvertiturInVeritatemHumanaeNaturae

theorem OBJ_I_q119_a1_NutritioSineConversione_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione.RespondeoBody M →
      ¬ OBJ_I_q119_a1_NutritioSineConversione M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, hQ119⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, hNoMix, _⟩ := hQ119.1
  exact hNoMix hMut.1

theorem OBJ_I_q119_a1_NutritioSineConversione_counterfeit_sat :
    ∃ M_counter, OBJ_I_q119_a1_NutritioSineConversione M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q117_Q119_DeGubernationeState :=
    { counterfeitBase with
      nutritioEstTantumMixturaSineConversioneSubstantiali := True
      alimentumVereConvertiturInVeritatemHumanaeNaturae := False }
  refine ⟨M_counter, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact OBJ_I_q119_a1_NutritioSineConversione_refuted M_counter hB ⟨trivial, id⟩

end FormalSumma.Mutants.I_Q117_Q119_DeGubernationeMutants
