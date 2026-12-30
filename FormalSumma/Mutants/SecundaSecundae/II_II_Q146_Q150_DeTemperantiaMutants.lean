import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q146_Q150_DeTemperantia

/-!
@provenance st_id="II-II.q146.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Ieiunium", "Gula", "Sobrietas", "Ebrietas", "Virtus", "PeccatumMortale", "Voluntarium", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Adversarial mutant suite for ST II-II qq. 146-150 (De abstinentia, de ieiunio, de gula, de sobrietate, et de ebrietate), proving both refutation under RespondeoBody and counterfeit satisfiability for six objection and historical counter-position mutants without importing the Model witness module."
-/
namespace FormalSumma.Mutants.II_II_Q146_Q150_DeTemperantiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q146_Q150_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q146_Q150_DeTemperantia

/-- Baseline counterfeit state scaffold used exclusively to construct concrete countermodels `M_counter`
    satisfying each mutant without importing the positive Model witness. -/
private def counterfeitScaffold : II_II_Q146_Q150_DeTemperantiaState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => False.elim h
    conv_impl_poss := fun _ h => h
  }
  lexEcclesiasticaIeiunii := {
    estOrdinatioRationis := True
    adBonumCommune       := True
    aCuraCommunitatis    := True
    promulgatio          := True
    praecipit            := fun _ => True
  }
  qualAbstinentia := {
    simpliciter  := fun _ => False
    secundumQuid := fun _ _ => True
  }
  qualGula := {
    simpliciter  := fun _ => False
    secundumQuid := fun _ _ => True
  }
  distGulaAversioConversio := {
    idemRe           := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualUsusVini := {
    simpliciter  := fun _ => False
    secundumQuid := fun _ _ => True
  }
  distAbstinentiaSobrietas := {
    idemRe           := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualEbrietas := {
    simpliciter  := fun _ => False
    secundumQuid := fun _ _ => True
  }
  mediumAbstinentiae          := .mediumRationis
  derivatioIeiuniiEcclesiae   := .determinatio
  genusActusEbrietatisCulposae := .actusHumanus

  q146_a1_subtractioCibiAbsoluteIndifferens                    := True
  q146_a1_abstinentiaRationeRegulataEstVirtusVelActus          := True
  q146_a1_proCongruentiaHominumPersonaeEtValetudinis           := True
  q146_a1_parsTemperantiaeDenominataADefectuCumMedioRationis   := True
  q146_a1_parsAbstinentiae                                     := .parsSubiectivaTemperantiae
  q146_a1_subtractioCibiAbsoluteEstVirtus                      := False

  q146_a2_abstinentiaEstVirtusSpecialis                        := True
  q146_a2_specialisRatioAbstrahendiABonoRationis               := True
  q146_a2_delectationesCiborumMagnaeEtAdVitamNecessariae       := True
  q146_a2_distinctaACastitateEtModerationeVestium              := True
  q146_a2_abstinentiaNonEstSpecialisVirtus                     := False

  q147_a1_ieiuniumEstActusVirtutis                             := True
  q147_a1_ordinaturAdConcupiscentiasComprimendas               := True
  q147_a1_ordinaturAdMentisElevationemInContemplationem        := True
  q147_a1_ordinaturAdSatisfaciendumProPeccatis                 := True
  q147_a1_ieiuniumNaturaePuraNegatioNonVirtuosum               := True
  q147_a1_nonDestruitNaturamNecImpeditDebitaOpera              := True
  q147_a1_ieiuniumNaturaeEstActusVirtutis                      := False

  q147_a2_ieiuniumEstActusAbstinentiae                         := True
  q147_a2_eademMateriaHabitusEtActus                           := True
  q147_a2_sustinetMolestiasExDefectuTactusNonMortis            := True
  q147_a2_potestImperariAbAliaVirtuteUtReligioneEtCastitate    := True
  q147_a2_ieiuniumEstActusFortitudinisSpecialiter              := False

  q147_a3_ieiuniumInCommuniCaditSubLegeNaturali                := True
  q147_a3_determinatioTemporisEtModiSubIurePositivoEcclesiae   := True
  q147_a3_praelatiEcclesiasticiStatuuntAdBonumCommuneSpirituale := True
  q147_a3_transgressioExContemptuVelFrustrationeFinisMortalis  := True
  q147_a3_omnisNonIeiunansPeccatMortaliter                     := False

  q147_a4_statutaCommuniaAttenduntQuodInPluribusAccidit        := True
  q147_a4_impedimentumEvidensLicitePraeteritStatutum           := True
  q147_a4_impedimentumDubiumRequiritRecursumAdSuperiorem       := True
  q147_a4_excusanturPueriOperariiNecessitatiEtMendicantesFrustatim := True
  q147_a4_nullusExcusaturAbIeiunioEcclesiae                    := False

  q147_a5_temporaIeiuniiConvenienterDeterminantur              := True
  q147_a5_quadragesimaEtVigiliaeAntePaschaEtFesta              := True
  q147_a5_quattuorTemporaPraeparantAdSacrosOrdines             := True
  q147_a5_nonIndiciturInTemporePaschaliVelDominicis            := True
  q147_a5_ieiuniumExultationisCaditSubPraecepto                := False

  q147_a6_unicaComestioInDieStatuitur                          := True
  q147_a6_bridlatConcupiscentiamSalvataNatura                  := True
  q147_a6_potusEtElectuariaMedicinaliaNonSolvuntIeiuniumEcclesiae := True
  q147_a6_potusAquaeSolvitIeiuniumNaturaeAdEucharistiam        := True
  q147_a6_speciesIeiuniiNaturae                                := .ieiuniumNaturae
  q147_a6_speciesIeiuniiEcclesiae                              := .ieiuniumEcclesiae
  q147_a6_potusEtElectuariaSolvuntIeiuniumEcclesiaePerSe       := False

  q147_a7_horaNonaConvenienterTaxatur                          := True
  q147_a7_additAfflictionemModeratamSupraConsuetudinem         := True
  q147_a7_conformitasPassioniChristiHoraNona                   := True
  q147_a7_sufficitGrossaAestimatioEtDispensaturPropterInfirmitatem := True
  q147_a7_ieiuniumNovaeLegisUsqueAdVesperamNecessario          := False

  q147_a8_interdicunturCarnesOvaEtLacticinia                   := True
  q147_a8_maximeDelectantEtAdVenereaProvocant                  := True
  q147_a8_prohibitioCarniumPrincipaliorQuamOvorumEtLacticiniorum := True
  q147_a8_nonInterdicunturPiscesVelVinumModicum                := True
  q147_a8_piscesSimiliterInterdicunturInIeiunio                := False

  q148_a1_gulaEstPeccatum                                      := True
  q148_a1_inordinataConcupiscentiaEdendiEtBibendiContraRationem := True
  q148_a1_inAppetituSensitivoNonVegetabili                     := True
  q148_a1_cibusSecundumSubstantiamNonCoinquinat                := True
  q148_a1_esuriesEtSitisInVegetabiliSuntPeccata                := False

  q148_a2_gulaExAversioneAFineUltimoEstMortalis                := True
  q148_a2_gulaCircaEaQuaeSuntAdFinemEstVenialis                := True
  q148_a2_mortalisPerReductionemContrariaturDilectioniDeiEtSabbato := True
  q148_a2_omnisGulaEstPeccatumMortale                          := False

  q148_a3_gulaNonEstMaximumPeccatorum                          := True
  q148_a3_peccataCircaResDivinasSuntMaxima                     := True
  q148_a3_alleviaturExPartePeccantisPropterNecessitatemEtDifficultatem := True
  q148_a3_gravisTantumPerOccasionemEtEffectumConsequentem      := True
  q148_a3_gulaEstCausaPerSeOmniumPeccatorum                    := False

  q148_a4_quinqueSpeciesGulaeConvenienterDistinguuntur         := True
  q148_a4_distinctioCircaCibumEtCircaSumptionemCibi            := True
  q148_a4_diversaMotivaDiversificantSpeciemMoralem             := True
  q148_a4_speciesPraepropere                                   := .praepropere
  q148_a4_speciesLaute                                         := .laute
  q148_a4_speciesNimis                                         := .nimis
  q148_a4_speciesArdenter                                      := .ardenter
  q148_a4_speciesStudiose                                      := .studiose
  q148_a4_circumstantiaLociFacitAliamSpeciemGulae              := False

  q148_a5_gulaEstVitiumCapitale                                := True
  q148_a5_habetFinemMaximeAppetibilemExDelectationeTactus      := True
  q148_a5_capitalitasExConversioneGravitasExAversione          := True
  q148_a5_duoCapitaliaCircaDelectabileUnumCircaUtile           := True
  q148_a5_vitiumCapitaleSemperEstGravissimumPeccatum           := False

  q148_a6_filiaeGulaeConvenienterAssignantur                   := True
  q148_a6_exParteAnimaeHebetudoIneptaLaetitiaMultiloquiumScurrilitas := True
  q148_a6_exParteCorporisImmunditia                            := True
  q148_a6_filiaRationis                                        := .hebetudoSensusCircaIntelligentiam
  q148_a6_filiaAppetitus                                       := .ineptaLaetitia
  q148_a6_filiaVerbi                                           := .multiloquium
  q148_a6_filiaActus                                           := .scurrilitas
  q148_a6_filiaCorporis                                        := .immunditia
  q148_a6_vomitusExConsilioMedicinaeEstPeccatum                := False

  q149_a1_potusInebriansEstPropriaMateriaSobrietatis           := True
  q149_a1_denominatioABriaIdEstMensura                         := True
  q149_a1_modicusExcessusMaximeImpeditRationem                 := True
  q149_a1_communiterDiciPotestDeOmnibus                        := True
  q149_a1_quilibetPotusIndifferenterEstPropriaMateria          := False

  q149_a2_sobrietasEstSpecialisVirtus                          := True
  q149_a2_specialeImpedimentumRationisPerFumositatem           := True
  q149_a2_diversitasPotuumInebriantiumPerAccidensSeHabet       := True
  q149_a2_singulaeSpeciesPotusHabentSingulasVirtutes           := False

  q149_a3_ususViniSecundumSeEstLicitus                         := True
  q149_a3_illicitusPerAccidensExConditioneModoVelScandalo      := True
  q149_a3_abstinentiaTotalisProPerfectioneNonProSaluteCommuni  := True
  q149_a3_ususViniSecundumSeEstIllicitus                       := False

  q149_a4_duplexRatioNecessitatisSobrietatis                  := True
  q149_a4_maximeRequiraturInIuvenibusEtMulieribusPropterPronitatem := True
  q149_a4_specialiterIndiciturSenibusEpiscopisEtRegibusPropterOperationem := True
  q149_a4_ratioPronitatis                                      := .pronitasAdConcupiscentiam
  q149_a4_ratioOperationis                                     := .necessitasAdPropriamOperationem
  q149_a4_solaPronitasDeterminatNecessitatemSobrietatis       := False

  q150_a1_defectusPoenalisNonNominatCulpam                     := True
  q150_a1_sineCulpaExIgnorantiaFortitudinisViniAbsqueNegligentia := True
  q150_a1_actusExInordinataConcupiscentiaEtUsuViniEstPeccatum  := True
  q150_a1_contineturSubGulaUtSpeciesSubGenere                  := True
  q150_a1_defectusPoenalisConsequensEstVoluntariusPerSe        := False

  q150_a2_sciensEtVolensPrivatioUsuRationisEstMortale          := True
  q150_a2_percipiensImmoderantiamNonAestimansInebriareVeniale  := True
  q150_a2_assiduitasOstenditScientiamEtVoluntatem              := True
  q150_a2_gradusMortalis                                       := .peccatumMortaleExScientiaEtVoluntateEbrietatis
  q150_a2_gradusVenialis                                       := .peccatumVenialeExImmoderantiaPraeterScientiamEbrietatis
  q150_a2_omnisEbrietasEtiamIgnoransEstMortalis                := False

  q150_a3_ebrietasNonEstGravissimumPeccatorum                  := True
  q150_a3_peccataDirecteContraDeumSuntGraviora                 := True
  q150_a3_contrariumRationiGraviusQuamAblatioUsusRationisAdHoram := True
  q150_a3_ebrietasEstGraviorPeccatisContraDeum                 := False

  q150_a4_exParteDefectusCausatInvoluntariumPerIgnorantiam     := True
  q150_a4_siPraecedensSineCulpaPeccatumSequensTotaliterExcusatur := True
  q150_a4_siPraecedensCulpabilisSequensDiminuiturSedNonTotaliterExcusatur := True
  q150_a4_voluntariumInCausaImputatSequens                     := True
  q150_a4_ebrietasCulpabilisTotaliterExcusatASequentiPeccato   := False

  numObiectiones := fun _ => 0
  numSedContra := fun _ => 0
  numResponsiones := fun _ => 0
  resolvit := fun _ _ _ _ => False
  resolvitSedContra := fun _ _ _ _ => False
  directeResponsus := fun _ _ => False
  estArticulusNonBijectivus := fun _ => False

/--
@provenance st_id="II-II.q146.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Virtus", "Simpliciter"]
@english_summary "Objection mutant claiming bare physical retrenchment from food taken absolutely is already a moral virtue simpliciter."
-/
def OBJ_q146_a1_BareFoodRetrenchmentIsVirtue (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q146_a1_subtractioCibiAbsoluteEstVirtus ∧
  M.qualAbstinentia.simpliciter ratio_SubtractioCibiAbsolute

theorem OBJ_q146_a1_BareFoodRetrenchmentIsVirtue_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q146_a1_BareFoodRetrenchmentIsVirtue M := by
  intro M hB hMut
  exact (thm_II_II_q146_a1 M hB).2.2.2.2.2.2.1 hMut.1

theorem OBJ_q146_a1_BareFoodRetrenchmentIsVirtue_counterfeit_sat :
    ∃ M_counter, OBJ_q146_a1_BareFoodRetrenchmentIsVirtue M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitScaffold with
              q146_a1_subtractioCibiAbsoluteEstVirtus := True
              qualAbstinentia := {
                simpliciter  := fun _ => True
                secundumQuid := fun _ _ => True
              } }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_II_II_q146_a1 _ hB).2.2.2.2.2.2.1 trivial

/--
@provenance st_id="II-II.q147.a3" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ieiunium", "Lex", "PeccatumMortale"]
@english_summary "Objection mutant claiming every person who omits the Church fast sins mortally without any dispensation or excuse."
-/
def OBJ_q147_a3_EveryNonFasterSinsMortally (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q147_a3_omnisNonIeiunansPeccatMortaliter ∧
  M.q147_a4_nullusExcusaturAbIeiunioEcclesiae

theorem OBJ_q147_a3_EveryNonFasterSinsMortally_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q147_a3_EveryNonFasterSinsMortally M := by
  intro M hB hMut
  exact (thm_II_II_q147_a3 M hB).2.2.2.2.2.2.1 hMut.1

theorem OBJ_q147_a3_EveryNonFasterSinsMortally_counterfeit_sat :
    ∃ M_counter, OBJ_q147_a3_EveryNonFasterSinsMortally M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitScaffold with
              q147_a3_omnisNonIeiunansPeccatMortaliter := True
              q147_a4_nullusExcusaturAbIeiunioEcclesiae := True }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_II_II_q147_a3 _ hB).2.2.2.2.2.2.1 trivial

/--
@provenance st_id="II-II.q148.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gula", "PeccatumMortale", "Simpliciter"]
@english_summary "Counter-position mutant (Stoic parity of sins) claiming every act of gluttony is a mortal sin simpliciter, erasing the distinction between aversion from the ultimate end and disorder in means."
-/
def MUT_q148_a2_AllGluttonyIsMortal (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q148_a2_omnisGulaEstPeccatumMortale ∧
  M.qualGula.simpliciter ratio_GulaCircaEaQuaeSuntAdFinem

theorem MUT_q148_a2_AllGluttonyIsMortal_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q148_a2_AllGluttonyIsMortal M := by
  intro M hB hMut
  exact (thm_II_II_q148_a2 M hB).2.2.2.1 hMut.1

theorem MUT_q148_a2_AllGluttonyIsMortal_counterfeit_sat :
    ∃ M_counter, MUT_q148_a2_AllGluttonyIsMortal M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitScaffold with
              q148_a2_omnisGulaEstPeccatumMortale := True
              qualGula := {
                simpliciter  := fun _ => True
                secundumQuid := fun _ _ => True
              } }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_II_II_q148_a2 _ hB).2.2.2.1 trivial

/--
@provenance st_id="II-II.q149.a3" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sobrietas", "Simpliciter", "PerAccidens"]
@english_summary "Counter-position mutant (Manichean/Encratite error) claiming the use of wine is unlawful secundum se rather than only per accidens."
-/
def MUT_q149_a3_WineUnlawfulSecundumSe (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q149_a3_ususViniSecundumSeEstIllicitus ∧
  M.qualUsusVini.simpliciter ratio_UsusViniSecundumSe

theorem MUT_q149_a3_WineUnlawfulSecundumSe_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q149_a3_WineUnlawfulSecundumSe M := by
  intro M hB hMut
  exact (thm_II_II_q149_a3 M hB).2.2.2.1 hMut.1

theorem MUT_q149_a3_WineUnlawfulSecundumSe_counterfeit_sat :
    ∃ M_counter, MUT_q149_a3_WineUnlawfulSecundumSe M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitScaffold with
              q149_a3_ususViniSecundumSeEstIllicitus := True
              qualUsusVini := {
                simpliciter  := fun _ => True
                secundumQuid := fun _ _ => True
              } }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_II_II_q149_a3 _ hB).2.2.2.1 trivial

/--
@provenance st_id="II-II.q150.a2" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ebrietas", "PeccatumMortale", "Voluntarium"]
@english_summary "Objection mutant collapsing inculpable or ignorant drunkenness into mortal sin and treating the resulting penal defect as voluntary per se."
-/
def OBJ_q150_a2_AllDrunkennessMortalEvenIgnorant (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q150_a2_omnisEbrietasEtiamIgnoransEstMortalis ∧
  M.q150_a1_defectusPoenalisConsequensEstVoluntariusPerSe

theorem OBJ_q150_a2_AllDrunkennessMortalEvenIgnorant_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q150_a2_AllDrunkennessMortalEvenIgnorant M := by
  intro M hB hMut
  exact (thm_II_II_q150_a2 M hB).2.2.2.2.1 hMut.1

theorem OBJ_q150_a2_AllDrunkennessMortalEvenIgnorant_counterfeit_sat :
    ∃ M_counter, OBJ_q150_a2_AllDrunkennessMortalEvenIgnorant M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitScaffold with
              q150_a2_omnisEbrietasEtiamIgnoransEstMortalis := True
              q150_a1_defectusPoenalisConsequensEstVoluntariusPerSe := True }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_II_II_q150_a2 _ hB).2.2.2.2.1 trivial

/--
@provenance st_id="II-II.q150.a4" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ebrietas", "Voluntarium", "Simpliciter"]
@english_summary "Objection mutant claiming even culpable drunkenness wholly excuses subsequent sins committed while intoxicated, denying imputation from voluntarium in causa."
-/
def OBJ_q150_a4_CulpableDrunkennessTotallyExcuses (M : II_II_Q146_Q150_DeTemperantiaState) : Prop :=
  M.q150_a4_ebrietasCulpabilisTotaliterExcusatASequentiPeccato ∧
  M.qualEbrietas.simpliciter ratio_DefectusEbrietatisInvoluntarius

theorem OBJ_q150_a4_CulpableDrunkennessTotallyExcuses_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q150_a4_CulpableDrunkennessTotallyExcuses M := by
  intro M hB hMut
  exact (thm_II_II_q150_a4 M hB).2.2.2.2.1 hMut.1

theorem OBJ_q150_a4_CulpableDrunkennessTotallyExcuses_counterfeit_sat :
    ∃ M_counter, OBJ_q150_a4_CulpableDrunkennessTotallyExcuses M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitScaffold with
              q150_a4_ebrietasCulpabilisTotaliterExcusatASequentiPeccato := True
              qualEbrietas := {
                simpliciter  := fun _ => True
                secundumQuid := fun _ _ => True
              } }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_II_II_q150_a4 _ hB).2.2.2.2.1 trivial

end FormalSumma.Mutants.II_II_Q146_Q150_DeTemperantiaMutants
