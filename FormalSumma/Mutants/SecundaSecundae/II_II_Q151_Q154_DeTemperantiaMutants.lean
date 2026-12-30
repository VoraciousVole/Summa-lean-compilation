import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q151_Q154_DeTemperantia

/-!
@provenance st_id="II-II.q151.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Castitas", "Pudicitia", "Virginitas", "Luxuria", "Virtus", "Vitium", "Ratio", "Natura", "PeccatumMortale", "BonumCommune", "Consensus", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial verification suite for ST II-II qq. 151-154 (De Temperantia) defining distinct historical counter-positions and objection mutants, each proved both refuted by RespondeoBody and counterfeit-satisfiable."
-/
namespace FormalSumma.Mutants.II_II_Q151_Q154_DeTemperantiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q151_Q154_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q151_Q154_DeTemperantia

/-- Local baseline state grounded in `Ω₀` and `defaultIP` used to construct counterfeit models without importing the witness Model module. -/
private def counterfeitBaseState : II_II_Q151_Q154_DeTemperantiaState where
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
    adBonumCommune       := Ω₀.agents.length > 1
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
  q152_a2_praeceptumGenerationisObligatMultitudinemNonSingulos := Ω₀.agents.length > 1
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
  q154_a9_directeParentesContraRationemNaturalemSecundumSe := petrusViator ≠ paulusViator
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
  q154_a12_ordoGravitatisContraNaturamUsqueAdFornicationem := petrusViator ≠ paulusViator
  q154_a12_gradatioInterContraNaturamBestialitasMaxime     := petrusViator ≠ paulusViator
  q154_a12_iniuriaFitDeoAuctoriNaturae                     := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q154_a12_fornicatioVelSacrilegiumGraviusVitioContraNaturam := petrusViator = paulusViator

  numObiectiones            := fun _ => 3
  numSedContra              := fun _ => 1
  numResponsiones           := fun _ => 3
  resolvit                  := fun _ o r m => o = r ∧ m = .refutedPremise
  estArticulusNonBijectivus := fun _ => False

/-! ### Objection Mutants & Historical Counter-Positions -/

/-- `ST II-II, q. 151, a. 1, obj. 1`: reduces chastity to a bodily disposition without residence in the rational soul as a virtue. -/
def OBJ_q151_a1_chastity_mere_bodily_disposition (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q151_a1_castitasEstMeraDispositioCorporisSineAnima ∧
  ¬ M.q151_a1_castitasEstVirtus

theorem OBJ_q151_a1_chastity_mere_bodily_disposition_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q151_a1_chastity_mere_bodily_disposition M := by
  intro M hB hMut
  exact (thm_II_II_q151_a1 M hB).2.2.2.2.1 hMut.1

theorem OBJ_q151_a1_chastity_mere_bodily_disposition_counterfeit_sat :
    ∃ M_counter, OBJ_q151_a1_chastity_mere_bodily_disposition M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q151_Q154_DeTemperantiaState := {
    counterfeitBaseState with
    q151_a1_castitasEstMeraDispositioCorporisSineAnima := petrusViator ≠ paulusViator
    q151_a1_castitasEstVirtus                          := petrusViator = paulusViator
  }
  have hMut : OBJ_q151_a1_chastity_mere_bodily_disposition M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q151_a1_chastity_mere_bodily_disposition_refuted M_counter hB hMut⟩

/-- Physicalist counter-position (`ST II-II, q. 152, a. 1`): equates virginity formally with bodily organ integrity rather than perpetual purpose. -/
def MUT_q152_a1_physicalist_virginity (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q152_a1_integritasMembriEstFormaleVirginitatis ∧
  M.q152_a1_elementumFormale = .accidentaleIntegritasOrgani

theorem MUT_q152_a1_physicalist_virginity_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q152_a1_physicalist_virginity M := by
  intro M hB hMut
  exact (thm_II_II_q152_a1 M hB).2.2.2.2.2.2.1 hMut.1

theorem MUT_q152_a1_physicalist_virginity_counterfeit_sat :
    ∃ M_counter, MUT_q152_a1_physicalist_virginity M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q151_Q154_DeTemperantiaState := {
    counterfeitBaseState with
    q152_a1_integritasMembriEstFormaleVirginitatis := petrusViator ≠ paulusViator
    q152_a1_elementumFormale                       := .accidentaleIntegritasOrgani
  }
  have hMut : MUT_q152_a1_physicalist_virginity M_counter := ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q152_a1_physicalist_virginity_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 152, a. 5, obj. 1-3`: collapses the `secundum quid` / `simpliciter` distinction by declaring virginity greatest of all virtues *simpliciter*. -/
def MUT_q152_a5_virginity_greatest_simpliciter (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q152_a5_virginitasEstMaximaVirtutumSimpliciter ∧
  M.qualVirginitasMaxime.simpliciter ratio_Virginitas

theorem MUT_q152_a5_virginity_greatest_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q152_a5_virginity_greatest_simpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q152_a5 M hB).2.2.2.2.1 hMut.1

theorem MUT_q152_a5_virginity_greatest_simpliciter_counterfeit_sat :
    ∃ M_counter, MUT_q152_a5_virginity_greatest_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q151_Q154_DeTemperantiaState := {
    counterfeitBaseState with
    q152_a5_virginitasEstMaximaVirtutumSimpliciter := petrusViator ≠ paulusViator
    qualVirginitasMaxime := {
      counterfeitBaseState.qualVirginitasMaxime with
      simpliciter := fun r => r = ratio_Virginitas
    }
  }
  have hMut : MUT_q152_a5_virginity_greatest_simpliciter M_counter := ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q152_a5_virginity_greatest_simpliciter_refuted M_counter hB hMut⟩

/-- Encratite / Manichaean objection (`ST II-II, q. 153, a. 2, obj. 1-3`): asserts that every venereal act is intrinsically sinful. -/
def OBJ_q153_a2_all_intercourse_sinful (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q153_a2_omnisConcubitusEstIntrinsecePeccatum ∧
  ¬ M.q153_a2_actusVenereusPotestEsseSinePeccato

theorem OBJ_q153_a2_all_intercourse_sinful_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q153_a2_all_intercourse_sinful M := by
  intro M hB hMut
  exact (thm_II_II_q153_a2 M hB).2.2.2.2.1 hMut.1

theorem OBJ_q153_a2_all_intercourse_sinful_counterfeit_sat :
    ∃ M_counter, OBJ_q153_a2_all_intercourse_sinful M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q151_Q154_DeTemperantiaState := {
    counterfeitBaseState with
    q153_a2_omnisConcubitusEstIntrinsecePeccatum := petrusViator ≠ paulusViator
    q153_a2_actusVenereusPotestEsseSinePeccato     := petrusViator = paulusViator
  }
  have hMut : OBJ_q153_a2_all_intercourse_sinful M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q153_a2_all_intercourse_sinful_refuted M_counter hB hMut⟩

/-- Consequentialist / casuistic objection (`ST II-II, q. 154, a. 2, obj. 1-6`): excuses simple fornication as venial or lawful whenever particular provision is made for offspring. -/
def MUT_q154_a2_fornication_excused_by_case (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q154_a2_fornicatioSimplexEstVenialeVelLicitaSiProlesNutriatur ∧
  ¬ M.q154_a2_fornicatioSimplexEstPeccatumMortale

theorem MUT_q154_a2_fornication_excused_by_case_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q154_a2_fornication_excused_by_case M := by
  intro M hB hMut
  exact (thm_II_II_q154_a2 M hB).2.2.2.2.1 hMut.1

theorem MUT_q154_a2_fornication_excused_by_case_counterfeit_sat :
    ∃ M_counter, MUT_q154_a2_fornication_excused_by_case M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q151_Q154_DeTemperantiaState := {
    counterfeitBaseState with
    q154_a2_fornicatioSimplexEstVenialeVelLicitaSiProlesNutriatur := petrusViator ≠ paulusViator
    q154_a2_fornicatioSimplexEstPeccatumMortale                   := petrusViator = paulusViator
  }
  have hMut : MUT_q154_a2_fornication_excused_by_case M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q154_a2_fornication_excused_by_case_refuted M_counter hB hMut⟩

/-- Gravity-inversion counter-position (`ST II-II, q. 154, a. 12, obj. 1-4`): ranks simple fornication or sacrilege above the unnatural vice, inverting the *ordo naturae* priority principle. -/
def MUT_q154_a12_gravity_inversion (M : II_II_Q151_Q154_DeTemperantiaState) : Prop :=
  M.q154_a12_fornicatioVelSacrilegiumGraviusVitioContraNaturam ∧
  ¬ M.q154_a12_vitiumContraNaturamEstGravissimumInterSpeciesLuxuriae

theorem MUT_q154_a12_gravity_inversion_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q154_a12_gravity_inversion M := by
  intro M hB hMut
  exact (thm_II_II_q154_a12 M hB).2.2.2.2.2.1 hMut.1

theorem MUT_q154_a12_gravity_inversion_counterfeit_sat :
    ∃ M_counter, MUT_q154_a12_gravity_inversion M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q151_Q154_DeTemperantiaState := {
    counterfeitBaseState with
    q154_a12_fornicatioVelSacrilegiumGraviusVitioContraNaturam     := petrusViator ≠ paulusViator
    q154_a12_vitiumContraNaturamEstGravissimumInterSpeciesLuxuriae := petrusViator = paulusViator
  }
  have hMut : MUT_q154_a12_gravity_inversion M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q154_a12_gravity_inversion_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.II_II_Q151_Q154_DeTemperantiaMutants
