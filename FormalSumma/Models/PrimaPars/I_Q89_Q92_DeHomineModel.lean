import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q89_Q92_DeHomine

/-!
@provenance st_id="I.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Esse", "Essentia", "Natura", "Substantia", "Accidens", "Ens", "ActusPurus", "Habitus", "Virtus", "Ratio", "Simpliciter", "SecundumQuid", "Conveniens", "Sacramentum", "QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Constructive canonical witness model for I_Q89_Q92_DeHomine (ST I, qq. 89-92) grounded in the orthogonal Thomistic product-state universe Ω₀, omega0Ontologia, petrusViator, and paulusViator, proving non-vacuous satisfaction of RespondeoBody alongside non-triviality (|D| > 1)."
-/

namespace FormalSumma.Models.I_Q89_Q92_DeHomineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q89_Q92_DeHomine
open FormalSumma.Adjudicated.I_Q89_Q92_DeHomine

/-- Canonical Thomistic universe witness grounded directly in `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity equating `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Canonical `OrdoModalis` witness preserving `conveniens → possibile` without modal collapse. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/--
Constructive canonical state `witnessState` instantiating `I_Q89_Q92_DeHomineState`
over `EntitasUniversi`, `omega0Ontologia`, `petrusViator`, and `paulusViator` from `Ω₀`.
-/
def witnessState : I_Q89_Q92_DeHomineState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := witnessOrdoModalis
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
  -- Question 89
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
  -- Question 90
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
  -- Question 91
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
  -- Question 92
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

/--
Proof that `witnessState` satisfies the full restrictive `RespondeoBody` across all 20 articles
of `I_Q89_Q92_DeHomine`, including `IP-0891`..`IP-0895`, the many-to-many *Disputatio* graph,
and all theses of `ST I, qq. 89–92`.
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q89_Q92_DeHomine.RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    dsimp [witnessState]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [disputatioOf, ObjectionTag.toNat] at hO <;>
        first
        | exact Or.inr (by decide)
        | exact Or.inl ⟨.res1, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res1, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res2, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res2, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res3, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res3, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res4, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res4, .distinguishedSecundumQuid, by decide, by decide⟩
    · intro _ _ _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide⟩
    · exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide⟩
  · -- CoreQ89_DeCognitioneAnimaeSeparatae
    exact ⟨⟨rfl, rfl, rfl, trivial, trivial, trivial, trivial, trivial, trivial, id, trivial,
        (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨trivial, trivial, trivial, id, trivial, id⟩,
      ⟨trivial, id, trivial, id, (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨trivial, id, trivial, trivial, id⟩,
      ⟨trivial, trivial, id, trivial, id⟩,
      ⟨trivial, (by dsimp [witnessState]; decide), trivial, id, trivial, trivial⟩,
      ⟨id, trivial, id, trivial⟩,
      ⟨id, trivial, trivial, id, (fun h => by cases h), ⟨rfl, rfl⟩⟩⟩
  · -- CoreQ90_DeProductioneAnimae
    exact ⟨⟨rfl, rfl, (fun h => EntitasUniversi.noConfusion h),
        (fun h => EntitasUniversi.noConfusion h), trivial, id, trivial, trivial, trivial⟩,
      ⟨trivial, id, trivial, id, id⟩,
      ⟨trivial, id, trivial, trivial⟩,
      ⟨trivial, id, trivial, id, trivial⟩⟩
  · -- CoreQ91_DeProductioneCorporisPrimiHominis
    exact ⟨⟨trivial, id, id, trivial, trivial⟩,
      ⟨trivial, id, id, trivial, id, trivial⟩,
      ⟨trivial, trivial, id, trivial, trivial, (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨trivial, trivial, id, trivial, id⟩⟩
  · -- CoreQ92_DeProductioneMulieris
    exact ⟨⟨trivial, trivial, trivial, id, id, (fun h => by cases h), ⟨rfl, rfl⟩,
        (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, id⟩,
      ⟨trivial, trivial, trivial, trivial, id, id⟩,
      ⟨trivial, id, trivial, trivial, trivial⟩⟩

/--
`@non_trivial_witness`: The carrier domain `witnessUniverse` (`Ω₀`) and `witnessState` satisfy
`|D| > 1` with strictly distinct rational agents (`petrusViator ≠ paulusViator`) and strictly
distinct ontological grades (`deus ≠ animaConiuncta`, `homoPrimus ≠ mulierPrima`,
`animaConiuncta ≠ animaSeparata`).
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    witnessState.deus ≠ witnessState.animaConiuncta ∧
    witnessState.homoPrimus ≠ witnessState.mulierPrima ∧
    witnessState.animaConiuncta ≠ witnessState.animaSeparata := by
  refine ⟨omega0_non_trivial_agents, by decide, ?_, ?_, ?_⟩
  · intro h; exact EntitasUniversi.noConfusion h
  · intro h; cases h
  · intro h
    have hStatus : petrusViator.statusViae = (stepMors petrusViator .animaSeparataBeata).statusViae := by
      injection h with hAgent
      exact congrArg RationalAgentState.statusViae hAgent
    exact StatusViae.noConfusion hStatus

end FormalSumma.Models.I_Q89_Q92_DeHomineModel
