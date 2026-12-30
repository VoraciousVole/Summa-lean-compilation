import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q89_Q92_DeHomine

/-!
@provenance st_id="I.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Substantia", "ActusPurus", "Natura", "FormaSubstantialis", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant suite for I_Q89_Q92_DeHomine (ST I, qq. 89-92) defining five objector and historical counter-positions (I.q89.a1, I.q90.a1, I.q90.a3, I.q91.a1, I.q92.a1), proving each strictly refuted by RespondeoBody and independently counterfeit-satisfiable over CanonicalUniverse Ω₀."
-/

namespace FormalSumma.Mutants.I_Q89_Q92_DeHomineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q89_Q92_DeHomine
open FormalSumma.Adjudicated.I_Q89_Q92_DeHomine

/-- Base `OrdoModalis` for constructing counterfeit states grounded in `Ω₀`. -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/--
Baseline carrier state grounded in `Ω₀` (`omega0Ontologia`, `petrusViator`, `paulusViator`)
for constructing targeted counterfeit models without importing the Model module.
-/
private def baseCounterfeitState : I_Q89_Q92_DeHomineState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := counterfeitOrdoModalis
  distinctioActus := ⟨fun _ _ => True, fun a b => a ≠ b⟩
  mediumAnimaeSeparatae :=
    ⟨.homo (stepMors petrusViator .animaSeparataBeata), ⟨"speciesParticipataExLumineDivino"⟩⟩
  deus := .deusActusPurus
  animaConiuncta := .homo petrusViator
  animaSeparata := .homo (stepMors petrusViator .animaSeparataBeata)
  animaBeata := .homo (stepMors paulusViator .animaSeparataBeata)
  homoPrimus := .homo petrusViator
  mulierPrima := .homo paulusViator
  intelligereSinePhantasmatibus :=
    ⟨fun _ => False,
     fun r x => x = .homo (stepMors petrusViator .animaSeparataBeata) ∧ r = .inStatuSeparationis⟩
  cognitioNaturaliumAnimaeSeparatae :=
    ⟨fun _ => False,
     fun r x => x = .homo (stepMors petrusViator .animaSeparataBeata) ∧ r = .cognitioConfusaInCommuni⟩
  cognitioActuumVivorum :=
    ⟨fun _ => False,
     fun r x => x = .homo (stepMors paulusViator .animaSeparataBeata) ∧ r = .secundumGloriamEtRevelationem⟩
  dispositioCorporisHumani :=
    ⟨fun _ => False,
     fun r x => x = .homo petrusViator ∧ r = .secundumOrdinemAdAnimamRationalem⟩
  productioMulierisOccasionata :=
    ⟨fun _ => False,
     fun r x => x = .homo paulusViator ∧ r = .secundumNaturamParticularem⟩
  subiectioMulieris :=
    ⟨fun _ => False,
     fun r x => x = .homo paulusViator ∧ r = .oeconomicaVelCivilisAdBonum⟩
  hasObjection := fun a o => o.toNat ≤ (disputatioOf a).objectionCount
  hasSedContra := fun a s => s.toNat ≤ (disputatioOf a).sedContraCount
  hasReply := fun a r => r.toNat ≤ (disputatioOf a).replyCount
  replyResolves := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  animaSeparataPotestIntelligere := True
  modusOperandiSequiturModumEssendi := True
  naturaAnimaeInvariataInSeparatione := True
  unioCorporisPerSeNonPerAccidens := True
  intelligerePerPhantasmataNaturale := True
  intelligerePerSpeciesParticipatasExLumineDivino := True
  animaSeparataNihilOmninoIntelligit := False
  unioCorporisPropterMeliusAnimae := True
  animaSeparataIntelligitSeipsamPerSeipsam := True
  animaSeparataPerfecteCognoscitAliasAnimasSeparatas := True
  animaSeparataImperfecteCognoscitAngelosNaturaliter := True
  animaSeparataPerfecteCognoscitAngelosNaturaliter := False
  modusSubstantiaeAnimaeInfraAngelum := True
  ultimaFelicitasInSolaCognitioneAngelorum := False
  animaSeparataCognoscitOmniaNaturaliaInCommuni := True
  animaSeparataCognoscitOmniaNaturaliaProprie := False
  angeliCognoscuntOmniaNaturaliaPerfectePerSpecies := True
  studiumHicAcquisitumFrustraEst := False
  animaSeparataCognoscitAliquaSingularia := True
  animaSeparataCognoscitOmniaSingulariaPraesentia := False
  cognitioSingulariumDeterminaturPerHabitudinem := True
  receptumInAliquoSecundumModumRecipientis := True
  intellectusDirectePerAbstractionemCognoscitSingularia := False
  habitusScientiaeRemanetInIntellectuPossibili := True
  habitusScientiaeFormaliterInIntellectuMaterialiterInSensu := True
  habitusSensitivusRemanetInAnimaSeparata := False
  intellectusPossibilisLocusSpecierumIncorruptibilis := True
  speciesIntelligibilesCorruptibilesPerContrarium := False
  actusScientiaeAcquisitaeRemanetSecundumSpeciem := True
  actusScientiaeAcquisitaeRemanetSecundumEundemModum := False
  speciesActusExObiectoEtModusExVirtuteAgentis := True
  animaSeparataUtiPotestHabituScientiaeAcquisitae := True
  distantiaLocalisImpeditCognitionemAnimaeSeparatae := False
  lumenDivinumAequaliterSeHabetAdPropinquumEtDistans := True
  cognitioAnimaeSeparataeFitPerAbstractionemASensibilibus := False
  distantiaTemporisFuturaNonSuntEntiaInActu := True
  animaeSeparataeNaturaliterCognoscuntQuaeHicAguntur := False
  animaeMortuorumSegregataeAConversationeViventium := True
  animaeBeatorumVidentesDeumProbabiliusCognoscuntHicActa := True
  curaDeViventibusExigitCognitionemPraesentium := False
  animaHumanaFactaEstNonDeSubstantiaDei := True
  animaEstDeSubstantiaDei := False
  animaQuandoqueInPotentiaEtDiversasPotentiasHabet := True
  solusDeusActusPurusSinePotentiaEtDiversitate := True
  animaEstEnsPerParticipationemNonSuumEsse := True
  animaRationalisProduciturPerCreationem := True
  animaEduciturDePotentiaMateriae := False
  animaEstFormaSubsistensCuiProprieCompetitEsse := True
  accidensEtFormaNonSubsistensProprieFiuntPerSe := False
  animaFactaExMateriaCorporaliVelSpirituali := False
  animaRationalisProduciturImmediateADeo := True
  animaProduciturMediantibusAngelis := False
  solusDeusPotestCreareSinePraesupposito := True
  agensSecundumAgitTransmutandoPraesuppositum := True
  animaHumanaCreataSimulCumCorpore := True
  animaHumanaProductaAnteCorpus := False
  animaParsHumanaeNaturaeFormaCorporis := True
  animaHabetPerfectionemNaturalemSineCorpore := False
  deusInstituitResInPerfectoStatuNaturae := True
  corpusPrimiHominisFormatumExLimoTerrae := True
  corpusPrimiHominisFormatumExNihilo := False
  corpusHumanumExQuintaEssentiaMaterialiter := False
  homoMinorMundusMediumInterSpiritualiaEtCorporalia := True
  tactusFundamentumAliorumSensuumExigitAequalemComplexionem := True
  primaFormatioCorporisHumaniImmediateADeo := True
  primaFormatioCorporisHumaniPerVirtutemCreatam := False
  formaMaterialisPerSeFitSineComposito := False
  agensDebetEsseSimileEffectui := True
  angeliPossuntFormareCorpusSineSeminibus := False
  solusDeusProducitMateriamEtFormamSinePraecedentiForma := True
  corpusHumanumOptimeDispositumProFineSuo := True
  corpusHumanumOptimeDispositumSimpliciterAbsqueDefectu := False
  finisProximusCorporisAnimaRationalisEtOperationesEius := True
  staturaRectaEtManusOrganumOrganorumConveniuntRationi := True
  productioCorporisConvenienterInScripturaDescribitur := True
  specialisModusLoquendiPropterDignitatemImaginisDei := True
  faciamusHominemDictumAdAngelos := False
  spiraculumVitaeEstAnimaFormaCorporis := True
  corpusPrimiHominisPriusTemporeSineAnimaFormatum := False
  mulierDebuitProduciInPrimaRerumProductione := True
  mulierFactaInAdiutoriumGenerationis := True
  distinctioSexuumInHominePropterNobiliusOpusIntelligendi := True
  mulierOccasionataSecundumNaturamUniversalem := False
  subiectioServilisAntePeccatum := False
  mulierConveniensFieriDeViro := True
  primusHomoPrincipiumTotiusSpecieiAdSimilitudinemDei := True
  commansioPerTotamVitamEtVitaDomestica := True
  significatioSacramentalisEcclesiaeExChristo := True
  evaFuitFiliaAdaePerGenerationemNaturalem := False
  mulierConvenienterFormataDeCostaViri := True
  significatioSocialisConiunctionisNecDominatioNecDespectio := True
  sacramentumFluxusSanguinisEtAquaeExLatereChristi := True
  multiplicatioMateriaeAbsqueRarefactioneVelAdditione := False
  dolorInSeparationeCostaeAntePeccatum := False
  mulierFormataImmediateADeo := True
  mulierFormataPerAngelosVelNaturalemGenerationem := False
  generatioNaturalisHominisExDeterminatoSemine := True
  solusDeusAuctorNaturaeOperaturPraeterNaturam := True
  corpusMulierisPraeextititInRationibusCausalibusPassive := True

/-! ## Mutant 1: `OBJ_I_q89_a1_AnimaSeparataNihilIntelligit` (`I.q89.a1` Objections 1–3) -/

/--
Objector thesis (`I.q89.a1` obj. 1–3): Because the soul's natural mode of understanding requires
phantasms, the separated soul cannot understand at all and knows nothing after death.
-/
def OBJ_I_q89_a1_AnimaSeparataNihilIntelligit (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.animaSeparataNihilOmninoIntelligit ∧ ¬ M.animaSeparataPotestIntelligere

theorem OBJ_I_q89_a1_AnimaSeparataNihilIntelligit_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q89_Q92_DeHomine.RespondeoBody M →
      ¬ OBJ_I_q89_a1_AnimaSeparataNihilIntelligit M := by
  intro M hB hMut
  exact hMut.2 hB.2.2.1.1.2.2.2.1

theorem OBJ_I_q89_a1_AnimaSeparataNihilIntelligit_counterfeit_sat :
    ∃ M_counter, OBJ_I_q89_a1_AnimaSeparataNihilIntelligit M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q89_Q92_DeHomine.RespondeoBody M_counter := by
  let M_c : I_Q89_Q92_DeHomineState :=
    { baseCounterfeitState with
      animaSeparataNihilOmninoIntelligit := True
      animaSeparataPotestIntelligere := False }
  refine ⟨M_c, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact hB.2.2.1.1.2.2.2.1

/-! ## Mutant 2: `MUT_I_q90_a1_EmanatioDeSubstantiaDei` (`I.q90.a1` Stoic/Manichaean Emanationism) -/

/--
Historical counter-position (`I.q90.a1`, Manichaean/Stoic emanationism): The human soul is of
the divine substance rather than a created participant in being.
-/
def MUT_I_q90_a1_EmanatioDeSubstantiaDei (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.animaEstDeSubstantiaDei ∧ ¬ M.animaHumanaFactaEstNonDeSubstantiaDei

theorem MUT_I_q90_a1_EmanatioDeSubstantiaDei_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q89_Q92_DeHomine.RespondeoBody M →
      ¬ MUT_I_q90_a1_EmanatioDeSubstantiaDei M := by
  intro M hB hMut
  exact hB.2.2.2.1.1.2.2.2.2.2.1 hMut.1

theorem MUT_I_q90_a1_EmanatioDeSubstantiaDei_counterfeit_sat :
    ∃ M_counter, MUT_I_q90_a1_EmanatioDeSubstantiaDei M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q89_Q92_DeHomine.RespondeoBody M_counter := by
  let M_c : I_Q89_Q92_DeHomineState :=
    { baseCounterfeitState with
      animaEstDeSubstantiaDei := True
      animaHumanaFactaEstNonDeSubstantiaDei := False }
  refine ⟨M_c, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact hB.2.2.2.1.1.2.2.2.2.1

/-! ## Mutant 3: `MUT_I_q90_a3_AngeliCreantAnimas` (`I.q90.a3` Avicennian Mediation) -/

/--
Historical counter-position (`I.q90.a3`, Avicennian/Platonic mediation): Rational souls are
produced by angels as secondary intelligences rather than immediately by God.
-/
def MUT_I_q90_a3_AngeliCreantAnimas (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.animaProduciturMediantibusAngelis ∧ ¬ M.animaRationalisProduciturImmediateADeo

theorem MUT_I_q90_a3_AngeliCreantAnimas_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q89_Q92_DeHomine.RespondeoBody M →
      ¬ MUT_I_q90_a3_AngeliCreantAnimas M := by
  intro M hB hMut
  exact hMut.2 hB.2.2.2.1.2.2.1.1

theorem MUT_I_q90_a3_AngeliCreantAnimas_counterfeit_sat :
    ∃ M_counter, MUT_I_q90_a3_AngeliCreantAnimas M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q89_Q92_DeHomine.RespondeoBody M_counter := by
  let M_c : I_Q89_Q92_DeHomineState :=
    { baseCounterfeitState with
      animaProduciturMediantibusAngelis := True
      animaRationalisProduciturImmediateADeo := False }
  refine ⟨M_c, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact hB.2.2.2.1.2.2.1.1

/-! ## Mutant 4: `OBJ_I_q91_a1_CorpusExQuintaEssentia` (`I.q91.a1` Objection 2) -/

/--
Objector thesis (`I.q91.a1` obj. 2): The human body is formed materially from the celestial fifth
essence rather than from earthly matter (*limus terrae*).
-/
def OBJ_I_q91_a1_CorpusExQuintaEssentia (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.corpusHumanumExQuintaEssentiaMaterialiter ∧ ¬ M.corpusPrimiHominisFormatumExLimoTerrae

theorem OBJ_I_q91_a1_CorpusExQuintaEssentia_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q89_Q92_DeHomine.RespondeoBody M →
      ¬ OBJ_I_q91_a1_CorpusExQuintaEssentia M := by
  intro M hB hMut
  exact hMut.2 hB.2.2.2.2.1.1.1

theorem OBJ_I_q91_a1_CorpusExQuintaEssentia_counterfeit_sat :
    ∃ M_counter, OBJ_I_q91_a1_CorpusExQuintaEssentia M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q89_Q92_DeHomine.RespondeoBody M_counter := by
  let M_c : I_Q89_Q92_DeHomineState :=
    { baseCounterfeitState with
      corpusHumanumExQuintaEssentiaMaterialiter := True
      corpusPrimiHominisFormatumExLimoTerrae := False }
  refine ⟨M_c, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact hB.2.2.2.2.1.1.1

/-! ## Mutant 5: `MUT_I_q92_a1_MulierOccasionataUniversaliter` (`I.q92.a1` Objection 1) -/

/--
Objector thesis (`I.q92.a1` obj. 1): Woman is *occasionata* (defective) with respect to universal
human nature and ought not to have been produced in the first creation of things.
-/
def MUT_I_q92_a1_MulierOccasionataUniversaliter (M : I_Q89_Q92_DeHomineState) : Prop :=
  M.mulierOccasionataSecundumNaturamUniversalem ∧ ¬ M.mulierDebuitProduciInPrimaRerumProductione

theorem MUT_I_q92_a1_MulierOccasionataUniversaliter_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q89_Q92_DeHomine.RespondeoBody M →
      ¬ MUT_I_q92_a1_MulierOccasionataUniversaliter M := by
  intro M hB hMut
  exact hMut.2 hB.2.2.2.2.2.1.1

theorem MUT_I_q92_a1_MulierOccasionataUniversaliter_counterfeit_sat :
    ∃ M_counter, MUT_I_q92_a1_MulierOccasionataUniversaliter M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q89_Q92_DeHomine.RespondeoBody M_counter := by
  let M_c : I_Q89_Q92_DeHomineState :=
    { baseCounterfeitState with
      mulierOccasionataSecundumNaturamUniversalem := True
      mulierDebuitProduciInPrimaRerumProductione := False }
  refine ⟨M_c, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact hB.2.2.2.2.2.1.1

end FormalSumma.Mutants.I_Q89_Q92_DeHomineMutants
