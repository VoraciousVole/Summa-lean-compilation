import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q151_Q154_DeTemperantia

/-!
@provenance st_id="II-II.q151.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Ratio", "Virtus", "Vitium", "Natura", "Motus", "Persona", "Accidens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "SecundumSe", "Conveniens", "BonumCommune", "Consilium", "Circumstantia", "PeccatumMortale", "Determinatio", "Consensus", "Castitas", "Pudicitia", "Virginitas", "Luxuria"]
@english_summary "Non-trivial canonical witness model grounded in Omega_0 proving consistency and satisfiability of RespondeoBody for ST II-II qq. 151-154 (De Temperantia: chastity, purity, virginity, lust, and the species of lust across all 26 articles)."
-/
namespace FormalSumma.Models.II_II_Q151_Q154_DeTemperantiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q151_Q154_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q151_Q154_DeTemperantia

/-- Canonical universe alias grounded in `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- `@non_trivial_witness`: `witnessUniverse` (`Ω₀`) has domain cardinality `|D| > 1` with distinct rational agents (`petrusViator ≠ paulusViator`) and distinct ontological grades in `omega0Ontologia`. -/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · decide
  · intro h
    cases h

private def expectedObjResCount (a : ArticulusId) : Nat :=
  if a.stId == "II-II.q151.a1" || a.stId == "II-II.q152.a1" ||
     a.stId == "II-II.q153.a5" || a.stId == "II-II.q154.a7" ||
     a.stId == "II-II.q154.a12" then 4
  else if a.stId == "II-II.q152.a3" then 5
  else if a.stId == "II-II.q154.a1" || a.stId == "II-II.q154.a2" then 6
  else 3

private def expectedSedContraCount (a : ArticulusId) : Nat :=
  if a.stId == "II-II.q153.a3" || a.stId == "II-II.q154.a4" then 2
  else if a.stId == "II-II.q154.a2" then 3
  else 1

private def expectedModus (a : ArticulusId) (k : Nat) : ModusResolutionis :=
  if (a.stId == "II-II.q151.a3" && k == 3) ||
     (a.stId == "II-II.q152.a1" && (k == 3 || k == 4)) ||
     (a.stId == "II-II.q152.a2" && k == 1) ||
     (a.stId == "II-II.q152.a5" && k == 2) ||
     (a.stId == "II-II.q153.a2" && (k == 1 || k == 2)) ||
     (a.stId == "II-II.q153.a4" && k == 3) ||
     (a.stId == "II-II.q153.a5" && k == 4) ||
     (a.stId == "II-II.q154.a1" && k == 2) ||
     (a.stId == "II-II.q154.a6" && k == 3) ||
     (a.stId == "II-II.q154.a8" && k == 3) ||
     (a.stId == "II-II.q154.a9" && k == 3)
  then .distinguishedSecundumQuid
  else .refutedPremise

/-- Canonical witness state grounded in `Ω₀`, `petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`. -/
def witnessState : II_II_Q151_Q154_DeTemperantiaState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens                := fun p => p
    possibile                 := fun p => p
    abs_impl_supp             := fun _ h => h
    supp_impl_poss            := fun _ h => False.elim h
    conv_impl_poss            := fun _ h => h
  }
  lexMatrimonii := {
    estOrdinatioRationis := paulusViator.ecclesialBonds.matrimony = true
    adBonumCommune       := witnessUniverse.agents.length > 1
    aCuraCommunitatis    := petrusViator ≠ paulusViator
    promulgatio          := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    praecipit            := fun r => r = ratio_Matrimonium
  }
  mediumCastitatis := .mediumRationis
  distCastitasPudicitia := {
    idemRe           := fun r1 r2 => r1 = r2
    differensRatione := fun r1 r2 => r1.nomen ≠ r2.nomen
  }
  distVirginitasCastitas := {
    idemRe           := fun r1 r2 => r1 = r2
    differensRatione := fun r1 r2 => r1.nomen ≠ r2.nomen
  }
  qualCastitasGenerale := {
    simpliciter  := fun r => r = ratio_CastitasSpiritualis
    secundumQuid := fun s r => s = .metaphoriceSpiritualis ∧ r = ratio_CastitasSpiritualis
  }
  qualVirginitasMaxime := {
    simpliciter  := fun _ => False
    secundumQuid := fun m r => m = .inGenereCastitatis ∧ r = ratio_Virginitas
  }
  qualTactusEtOscula := {
    simpliciter  := fun _ => False
    secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_TactusEtOscula
  }
  qualNocturnaPollutio := {
    simpliciter  := fun _ => False
    secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_NocturnaPollutio
  }
  genusActusCastitatis    := .actusHumanus
  genusActusPollutioSomno := .actusHominis
  speciesIurisMatrimonii  := .iusNaturale

  -- Quaestio 151
  q151_a1_castitasEstVirtus                                := petrusViator ≠ paulusViator
  q151_a1_ratioCastigatConcupiscentiamUtPuerum             := petrusViator ≠ paulusViator
  q151_a1_subiectumInAnimaMateriaInCorpore                 := petrusViator ≠ paulusViator
  q151_a1_virtusModerataSecundumRationem                   := petrusViator ≠ paulusViator
  q151_a1_castitasEstMeraDispositioCorporisSineAnima       := petrusViator = paulusViator

  q151_a2_proprieEstSpecialisVirtusCircaVenerea            := petrusViator ≠ paulusViator
  q151_a2_metaphoriceEstVirtusGeneralisUtCastitasSpiritualis := petrusViator ≠ paulusViator
  q151_a2_spiritualisPrincipaliterInCaritateEtTheologicis  := petrusViator ≠ paulusViator
  q151_a2_antonomasticeDeConcupiscentiisVenereis           := petrusViator ≠ paulusViator
  q151_a2_proprieEstVirtusGeneralis                        := petrusViator = paulusViator

  q151_a3_castitasDistinguiturAbAbstinentia                := petrusViator ≠ paulusViator
  q151_a3_delectationesProportionanturOperationibus        := petrusViator ≠ paulusViator
  q151_a3_abstinentiaConservatNaturamIndividui             := petrusViator ≠ paulusViator
  q151_a3_castitasConservatNaturamSpeciei                  := petrusViator ≠ paulusViator
  q151_a3_unaVirtusSufficitQuiaUnusSensusTactus            := petrusViator = paulusViator

  q151_a4_pudicitiaSpecialiterPertinetAdCastitatem         := petrusViator ≠ paulusViator
  q151_a4_pudicitiaAPudoreCircaSignaVenereorum             := petrusViator ≠ paulusViator
  q151_a4_exprimitCircumstantiamCastitatisNonVirtusDistincta := petrusViator ≠ paulusViator
  q151_a4_motusGenitaliumNonSubditurImperioRationis        := petrusViator ≠ paulusViator
  q151_a4_pudicitiaEstVirtusOmninoDistinctaACastitate      := petrusViator = paulusViator

  -- Quaestio 152
  q152_a1_propositumPerpetuumEstFormaleEtCompletivum       := petrusViator.ecclesialBonds.vows = true
  q152_a1_immunitasADelectationeResolutionisEstMateriale   := petrusViator ≠ paulusViator
  q152_a1_integritasMembriCorporalisEstAccidentalis        := petrusViator ≠ paulusViator
  q152_a1_corruptioSineConsensuVelInSomnoNonTollit         := petrusViator ≠ paulusViator
  q152_a1_elementumFormale                                 := .formalePropositumPerpetuum
  q152_a1_elementumMateriale                               := .materialeImmunitasADelectatione
  q152_a1_elementumAccidentale                             := .accidentaleIntegritasOrgani
  q152_a1_integritasMembriEstFormaleVirginitatis           := petrusViator = paulusViator

  q152_a2_virginitasEstLicitaEtLaudabilis                  := petrusViator.ecclesialBonds.vows = true
  q152_a2_abstinentiaPropterContemplationemVeritatis       := petrusViator ≠ paulusViator
  q152_a2_praeceptumGenerationisObligatMultitudinemNonSingulos := witnessUniverse.agents.length > 1
  q152_a2_mediumVirtutisSecundumRectamRationemNonQuantitatem := petrusViator ≠ paulusViator
  q152_a2_virginitasEstIllicitaContraPraeceptumNaturae     := petrusViator = paulusViator

  q152_a3_virginitasEstSpecialisVirtus                     := petrusViator ≠ paulusViator
  q152_a3_comparaturAdCastitatemSicutMagnificentiaAdLiberalitatem := petrusViator ≠ paulusViator
  q152_a3_propositumConsecratumDeoPerVotum                 := petrusViator.ecclesialBonds.vows = true
  q152_a3_recuperaturPerPaenitentiamQuoadFormaleNonMateriale := petrusViator ≠ paulusViator
  q152_a3_virginitasEstNaturalisANativitateSineVirtute     := petrusViator = paulusViator

  q152_a4_virginitasEstPotiorMatrimonio                    := petrusViator ≠ paulusViator
  q152_a4_bonumDivinumEtAnimaeEtContemplationisPraecellit  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q152_a4_matrimoniumOrdinaturAdBonumCorporisEtActivaeVitae := paulusViator.ecclesialBonds.matrimony = true
  q152_a4_bonumPrivatumMeliorisGenerisPraeferturBonoCommuniInferiori := petrusViator ≠ paulusViator
  q152_a4_matrimoniumPotiusVelAequaleVirginitateSimpliciter := petrusViator = paulusViator

  q152_a5_maximaInGenereCastitatis                         := petrusViator ≠ paulusViator
  q152_a5_nonEstMaximaVirtutumSimpliciter                  := petrusViator ≠ paulusViator
  q152_a5_theologicaeEtReligioEtMartyriumPraecellunt       := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q152_a5_finisSemperPraecellitEaQuaeSuntAdFinem           := petrusViator ≠ paulusViator
  q152_a5_virginitasEstMaximaVirtutumSimpliciter           := petrusViator = paulusViator

  -- Quaestio 153
  q153_a1_luxuriaPrincipaliterCircaConcupiscentiasVenereas := petrusViator ≠ paulusViator
  q153_a1_venereaMaximeSolvuntAnimumHominis                := petrusViator ≠ paulusViator
  q153_a1_secundarioPerSimilitudinemAdAliosExcessus        := petrusViator ≠ paulusViator
  q153_a1_luxuriaAequaliterRespicitOmnemExcessum           := petrusViator = paulusViator

  q153_a2_actusVenereusPotestEsseSinePeccato               := paulusViator.ecclesialBonds.matrimony = true
  q153_a2_ordinatusSecundumRationemAdConservationemSpeciei := petrusViator ≠ paulusViator
  q153_a2_excessusDelectationisNonOpponiturMedioVirtutisSiOrdinatus := petrusViator ≠ paulusViator
  q153_a2_inobedientiaConcupiscentiaeEstPoenaPrimiPeccati  := petrusViator ≠ paulusViator
  q153_a2_omnisConcubitusEstIntrinsecePeccatum             := petrusViator = paulusViator

  q153_a3_luxuriaEstPeccatum                               := petrusViator ≠ paulusViator
  q153_a3_quantoNecessariumTantoObservandusOrdoRationis    := petrusViator ≠ paulusViator
  q153_a3_semenEstSuperfluumNecessariumAdGenerationem      := petrusViator ≠ paulusViator
  q153_a3_iniuriaFitDeoSupremoDominoCorporisNostri         := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q153_a3_emissioSeminisIndifferensSicutAliaeSuperfluitates := petrusViator = paulusViator

  q153_a4_luxuriaEstVitiumCapitale                         := petrusViator ≠ paulusViator
  q153_a4_finisMaximeAppetibilisMovetAdMultaPeccata         := petrusViator ≠ paulusViator
  q153_a4_gulaAdministratMateriamNonFinaliterUtCapitalis   := petrusViator ≠ paulusViator
  q153_a4_luxuriaNonEstVitiumCapitale                      := petrusViator = paulusViator

  q153_a5_filiaeLuxuriaeConvenienterAssignantur            := petrusViator ≠ paulusViator
  q153_a5_vehementiaConcupiscentiaeImpeditQuattuorActusRationis := petrusViator ≠ paulusViator
  q153_a5_caecitasMentisPraecipitatioInconsideratioInconstantia := petrusViator ≠ paulusViator
  q153_a5_amorSuiOdiumDeiAffectusPraesentisDesperatioFuturi := petrusViator ≠ paulusViator
  q153_a5_filiaeDebentConvenireInMateriaCumLuxuria         := petrusViator = paulusViator

  -- Quaestio 154
  q154_a1_sexSpeciesLuxuriaeConvenienterAssignantur        := petrusViator ≠ paulusViator
  q154_a1_speciesSumunturExObiectoEtMateriaNonCircumstantia := petrusViator ≠ paulusViator
  q154_a1_repugnantiaAdFinemGenerationisEtEducationis      := petrusViator ≠ paulusViator
  q154_a1_repugnantiaAdAliamPersonamEtPotestatem           := petrusViator ≠ paulusViator
  q154_a1_speciesDifferuntTantumPerCircumstantiam          := petrusViator = paulusViator

  q154_a2_fornicatioSimplexEstPeccatumMortale              := petrusViator ≠ paulusViator
  q154_a2_indeterminatusConcubitusLaeditEducationemProlis  := petrusViator ≠ paulusViator
  q154_a2_matrimoniumEstDeLegeNaturaliEtDeterminaturLege   := paulusViator.ecclesialBonds.matrimony = true
  q154_a2_exGenereActusNonExcusaturInCasuParticulari       := petrusViator ≠ paulusViator
  q154_a2_fornicatioSimplexEstVenialeVelLicitaSiProlesNutriatur := petrusViator = paulusViator

  q154_a3_fornicatioNonEstMaximumPeccatorum                := petrusViator ≠ paulusViator
  q154_a3_graviorPeccatisContraBonaExterioraUtFurto        := petrusViator ≠ paulusViator
  q154_a3_leviorPeccatisDirecteContraDeumEtHomicidio       := petrusViator ≠ paulusViator
  q154_a3_vehementiaPassionisInSensitivoAppetituMinuitCulpam := petrusViator ≠ paulusViator
  q154_a3_fornicatioEstGraviorHomicidioEtPeccatisContraDeum := petrusViator = paulusViator

  q154_a4_tactusEtOsculaNonSuntMortaleExSpecie             := petrusViator ≠ paulusViator
  q154_a4_suntMortaleExCausaConsentienteDelectationiLibidinosae := petrusViator ≠ paulusViator
  q154_a4_consensusInDelectationemPeccatiMortalisEstMortale := petrusViator ≠ paulusViator
  q154_a4_omnisTactusEtOsculumEstMortaleExSpecie           := petrusViator = paulusViator

  q154_a5_nocturnaPollutioSecundumSeNonEstPeccatum         := petrusViator ≠ paulusViator
  q154_a5_inSomnoNonEstLiberumIudiciumRationis             := petrusViator ≠ paulusViator
  q154_a5_potestHabereRationemPeccatiExCausaPraecedenti    := petrusViator ≠ paulusViator
  q154_a5_triplexCausaCorporalisAnimalisSpiritualitas      := petrusViator ≠ paulusViator
  q154_a5_nocturnaPollutioSecundumSeEstPeccatumMortale     := petrusViator = paulusViator

  q154_a6_stuprumEstDeterminataSpeciesLuxuriae             := petrusViator ≠ paulusViator
  q154_a6_illicitaDefloratioVirginisSubPatrisCustodia      := petrusViator ≠ paulusViator
  q154_a6_specialisDeformitasCumDupliciIniustitia          := petrusViator ≠ paulusViator
  q154_a6_stuprumNonDistinguiturAFornicationeSimplici      := petrusViator = paulusViator

  q154_a7_raptusEstSpeciesLuxuriaeDistinctaAStupre         := petrusViator ≠ paulusViator
  q154_a7_importatViolentiamInAbductioneMulieris           := petrusViator ≠ paulusViator
  q154_a7_potestEsseRaptusSineStupreEtStuprumSineRaptu     := petrusViator ≠ paulusViator
  q154_a7_nonCommittiturRaptusInSponsamDePraesenti         := petrusViator ≠ paulusViator
  q154_a7_raptusEtStuprumSemperCoinciduntSineDistinctione  := petrusViator = paulusViator

  q154_a8_adulteriumEstDeterminataSpeciesLuxuriae          := petrusViator ≠ paulusViator
  q154_a8_accessusAdAlienumTorumContraFidemMatrimonii      := petrusViator ≠ paulusViator
  q154_a8_duplexDeformitasContraBonumPropriaeEtAlienorumProlis := petrusViator ≠ paulusViator
  q154_a8_distinguiturAStupreQuiaUxorSubPotestateViri      := petrusViator ≠ paulusViator
  q154_a8_adulteriumNonDistinguiturAStupre                 := petrusViator = paulusViator

  q154_a9_incestusEstDeterminataSpeciesLuxuriae            := petrusViator ≠ paulusViator
  q154_a9_concubitusCumConsanguineisVelAffinibus           := petrusViator ≠ paulusViator
  q154_a9_triplexIndecentiaReverentiaeCohabitationisAmicitiae := petrusViator ≠ paulusViator
  q154_a9_directeParentesContraRationemNaturalemSecundumSe :=(petrusViator ≠ paulusViator)
  q154_a9_incestusNonDiffertSpecieAbAliisSpeciebus         := petrusViator = paulusViator

  q154_a10_sacrilegiumPotestEsseSpeciesLuxuriae            := petrusViator ≠ paulusViator
  q154_a10_actusOrdinatusAdFinemAlteriusVitiiTransitInSpeciemEius := petrusViator ≠ paulusViator
  q154_a10_violatioPersonaeDeoConsecrataeEstAdulteriumSpirituale := petrusViator ≠ paulusViator
  q154_a10_sacrilegiumNunquamConcurritCumLuxuria           := petrusViator = paulusViator

  q154_a11_vitiumContraNaturamEstSpeciesLuxuriae           := petrusViator ≠ paulusViator
  q154_a11_repugnatOrdiniNaturaliVenereiActus              := petrusViator ≠ paulusViator
  q154_a11_quattuorModiMollitiesBestialitasSodomiaInordinatus := petrusViator ≠ paulusViator
  q154_a11_speciesContraNaturamExemplar                  := .bestialitas
  q154_a11_vitiumContraNaturamExcluditurALuxuria           := petrusViator = paulusViator

  q154_a12_vitiumContraNaturamEstGravissimumInterSpeciesLuxuriae := petrusViator ≠ paulusViator
  q154_a12_corruptioPrincipiiInUnoquoqueGenereEstPessima   := petrusViator ≠ paulusViator
  q154_a12_ordoGravitatisContraNaturamUsqueAdFornicationem :=(petrusViator ≠ paulusViator)
  q154_a12_gradatioInterContraNaturamBestialitasMaxime     := petrusViator ≠ paulusViator
  q154_a12_iniuriaFitDeoAuctoriNaturae                     := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q154_a12_fornicatioVelSacrilegiumGraviusVitioContraNaturam := petrusViator = paulusViator

  numObiectiones            := expectedObjResCount
  numSedContra              := expectedSedContraCount
  numResponsiones           := expectedObjResCount
  resolvit                  := fun a o r m => o = r ∧ m = expectedModus a o
  estArticulusNonBijectivus := fun _ => False

/-- Witness verification: `witnessState` satisfies the full 26-article `RespondeoBody`. -/
theorem witness_satisfies_body :
    RespondeoBody witnessState := by
  have hNe : petrusViator ≠ paulusViator := omega0_non_trivial_agents
  have hLen : witnessUniverse.agents.length > 1 := witness_domain_non_trivial.2.1
  have hVow : petrusViator.ecclesialBonds.vows = true := rfl
  have hMat : paulusViator.ecclesialBonds.matrimony = true := rfl
  have hDeus : omega0Ontologia.esseIdemCumEssentia .deusActusPurus := rfl
  refine ⟨defaultIP_all_hold, ?_⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q151_a1
    refine ⟨rfl, rfl, hNe, hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q151_a2
    refine ⟨hNe, hNe, hNe, hNe, hNe, ?_, ⟨rfl, rfl⟩, ?_⟩
    · dsimp [witnessState]; decide
    · exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q151_a3
    refine ⟨hNe, hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q151_a4
    refine ⟨hNe, hNe, hNe, hNe, hNe, rfl, ?_, ?_⟩
    · dsimp [witnessState]; decide
    · exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q152_a1
    refine ⟨hVow, hNe, hNe, hNe, rfl, rfl, rfl, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q152_a2
    refine ⟨hVow, hNe, hLen, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q152_a3
    refine ⟨hNe, hNe, hVow, hNe, hNe, ?_, ?_⟩
    · dsimp [witnessState]; decide
    · exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q152_a4
    refine ⟨hNe, hDeus, hMat, hNe, hNe, hNe, id, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q152_a5
    refine ⟨hNe, hNe, hDeus, hNe, hNe, id, ⟨rfl, rfl⟩, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q153_a1
    refine ⟨hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q153_a2
    refine ⟨hMat, hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q153_a3
    refine ⟨hNe, hNe, hNe, hDeus, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q153_a4
    refine ⟨hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q153_a5
    refine ⟨hNe, hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q154_a1
    refine ⟨hNe, hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q154_a2
    refine ⟨⟨hMat, hLen, hNe, hDeus⟩, rfl, hNe, hNe, hMat, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q154_a3
    refine ⟨hNe, hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q154_a4
    refine ⟨hNe, hNe, hNe, hNe, id, ⟨rfl, rfl⟩, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q154_a5
    refine ⟨rfl, hNe, hNe, hNe, hNe, hNe, id, ⟨rfl, rfl⟩, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q154_a6
    refine ⟨hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q154_a7
    refine ⟨hNe, hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q154_a8
    refine ⟨hNe, hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q154_a9
    refine ⟨hNe, hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q154_a10
    refine ⟨hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q154_a11
    refine ⟨hNe, hNe, hNe, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · -- q154_a12
    refine ⟨hNe, hNe, hNe, hNe, hDeus, hNe, ?_⟩
    exact ⟨id, rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩

end FormalSumma.Models.II_II_Q151_Q154_DeTemperantiaModel
