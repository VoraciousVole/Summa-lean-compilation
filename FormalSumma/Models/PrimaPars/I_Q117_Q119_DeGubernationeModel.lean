import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q117_Q119_DeGubernatione

/-!
@provenance st_id="I.q117.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "AnimaSeparata", "PerSe", "Conveniens", "Virtus", "Substantia", "Ens", "Ratio", "Simpliciter", "SecundumQuid", "MateriaSignata", "Possibile", "CognitioMedium"]
@english_summary "Constructive model witness for FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione grounded directly in the canonical orthogonal Thomistic universe Ω₀ (petrusViator, paulusViator, omega0Ontologia). Verifies that RespondeoBody is non-vacuously satisfiable over a multi-agent universe (|D| > 1) spanning all 9 articles of ST I, qq. 117-119."
-/

namespace FormalSumma.Models.I_Q117_Q119_DeGubernationeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q117_Q119_DeGubernatione
open FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione

/-- Canonical universe witness grounded directly in `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Proof that `witnessUniverse` is definitionally `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Constructive modal order over `Prop` distinguishing absolute necessity from fittingness (`conveniens`). -/
private def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Constructive distinction of reason (*caro secundum speciem* vs. *caro secundum materiam*). -/
private def witnessDistinctioCarnis : DistinctioReEtRatione Ratio where
  idemRe := fun _ _ => True
  differensRatione := fun a b => a ≠ b

/--
Constructive canonical state `witnessState` instantiating `I_Q117_Q119_DeGubernationeState`
over `EntitasUniversi` and `omega0Ontologia` with `petrusViator` as `homoMagister`,
`paulusViator` as `homoDiscipulus`, and `stepMors petrusViator .animaSeparataBeata` for `animaSeparata`.
-/
def witnessState : I_Q117_Q119_DeGubernationeState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := witnessOrdoModalis
  distinctioCarnis := witnessDistinctioCarnis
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

/-- Proof that the Ω₀-grounded `witnessState` satisfies every conjunct of `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q117_Q119_DeGubernatione.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [witnessState, disputatioOf, ObjectionTag.toNat] at hO <;>
        first
        | exact Or.inl ⟨.res1, .refutedPremise, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
        | exact Or.inl ⟨.res1, .distinguishedSecundumQuid, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
        | exact Or.inl ⟨.res2, .refutedPremise, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
        | exact Or.inl ⟨.res2, .distinguishedSecundumQuid, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
        | exact Or.inl ⟨.res3, .refutedPremise, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
        | exact Or.inl ⟨.res3, .distinguishedSecundumQuid, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
        | exact Or.inl ⟨.res4, .refutedPremise, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
        | exact Or.inl ⟨.res4, .distinguishedSecundumQuid, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
        | exact Or.inl ⟨.res5, .refutedPremise, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
        | exact Or.inl ⟨.res5, .distinguishedSecundumQuid, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
    · intro _ _ _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro a; cases a <;> exact ⟨rfl, rfl⟩
  · -- CoreQ117_DeActioneHominis
    exact ⟨⟨rfl, rfl, rfl, rfl, trivial, trivial, trivial, trivial, trivial, trivial,
        id, id, id, id, id, rfl⟩,
      ⟨rfl, trivial, trivial, trivial, id, id, id, id, rfl⟩,
      ⟨rfl, trivial, trivial, trivial, trivial, id, id⟩,
      ⟨rfl, trivial, trivial, trivial, trivial, id, id⟩⟩
  · -- CoreQ118_DeTraductioneAnimae
    exact ⟨⟨rfl, trivial, trivial, trivial, fun _ _ => trivial, id, id, id, rfl⟩,
      ⟨trivial, trivial, trivial, trivial, fun _ _ => trivial, id, id, id, id, rfl⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, id, id, id⟩⟩
  · -- CoreQ119_DePropagationeCorporis
    exact ⟨⟨trivial, by dsimp [witnessState, witnessDistinctioCarnis]; decide, trivial, trivial, trivial, trivial, id, id, id, rfl⟩,
      ⟨fun _ _ => trivial, trivial, trivial, trivial, trivial, id, id, id, rfl⟩⟩

/--
@non_trivial_witness
Non-triviality and domain-distinctness witness (`|D| > 1`): `witnessUniverse` (`Ω₀`) contains
distinct rational agents (`petrusViator ≠ paulusViator`), and `witnessState` separates
`homoMagister`, `homoDiscipulus`, `animaSeparata`, `deus`, `angelus`, and `animalBrutum`
across distinct `EntitasUniversi` constructors.
-/
theorem witness_non_trivial :
    witnessUniverse.agents.length > 1 ∧
    petrusViator ≠ paulusViator ∧
    witnessState.homoMagister ≠ witnessState.homoDiscipulus ∧
    witnessState.homoMagister ≠ witnessState.animaSeparata ∧
    witnessState.deus ≠ witnessState.angelus := by
  refine ⟨by decide, omega0_non_trivial_agents, ?_, ?_, ?_⟩
  · dsimp [witnessState]; decide
  · dsimp [witnessState]; decide
  · dsimp [witnessState]; decide

end FormalSumma.Models.I_Q117_Q119_DeGubernationeModel
