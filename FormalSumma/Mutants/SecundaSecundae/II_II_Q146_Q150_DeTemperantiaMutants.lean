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

/-- Self-contained `Disputatio` resolution table matching the 21 bijective and 3 non-bijective articles of qq. 146-150 (no Model import). -/
private def counterfeitResolvit (aid : ArticulusId) (res obj : Nat) (m : ModusResolutionis) : Prop :=
  match aid.stId, res, obj, m with
  | "II-II.q146.a1", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q146.a1", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q146.a1", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q146.a1", 4, 4, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q146.a2", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q146.a2", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q146.a2", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a1", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a1", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a1", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a2", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a2", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a2", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a3", 1, 1, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q147.a3", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a3", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a4", 1, 1, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q147.a4", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a4", 3, 3, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q147.a4", 4, 4, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a5", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a5", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a5", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a6", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a6", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a6", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a7", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a7", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a7", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a8", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a8", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q147.a8", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a1", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a1", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a1", 3, 3, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q148.a2", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a2", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a2", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a3", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a3", 2, 2, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q148.a3", 3, 3, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q148.a4", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a4", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a4", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a5", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a5", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a5", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a6", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a6", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q148.a6", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q149.a1", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q149.a1", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q149.a1", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q149.a2", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q149.a2", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q149.a2", 3, 3, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q149.a3", 1, 1, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q149.a3", 2, 2, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q149.a3", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q150.a1", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q150.a1", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q150.a1", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q150.a1", 4, 4, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q150.a2", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q150.a2", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q150.a2", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q150.a3", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q150.a3", 2, 2, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q150.a3", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q150.a4", 1, 1, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q150.a4", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q150.a4", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | _, _, _, _                                        => petrusViator = paulusViator

/-- Self-contained `Sed Contra` resolution relation matching `II-II.q147.a4` and `II-II.q148.a2`. -/
private def counterfeitResolvitSedContra (aid : ArticulusId) (res sc : Nat) (m : ModusResolutionis) : Prop :=
  (aid = id_II_II_q147_a4 ∧ res = 5 ∧ sc = 1 ∧ m = .qualifiedSedContra) ∨
  (aid = id_II_II_q148_a2 ∧ res = 4 ∧ sc = 1 ∧ m = .qualifiedSedContra)

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

/-- Baseline counterfeit state scaffold grounded in `Ω₀` used exclusively to construct concrete
    countermodels `M_counter` satisfying each mutant without importing the positive Model witness. -/
private def counterfeitScaffold : II_II_Q146_Q150_DeTemperantiaState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  lexEcclesiasticaIeiunii := {
    estOrdinatioRationis := petrusViator ≠ paulusViator
    adBonumCommune       := 1 < Ω₀.agents.length
    aCuraCommunitatis    := petrusViator ∈ Ω₀.agents ∧ paulusViator ∈ Ω₀.agents
    promulgatio          := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    praecipit            := fun r => r = ratio_AbstinentiaSecundumRationem
  }
  qualAbstinentia := {
    simpliciter  := fun _ => omega0Neg
    secundumQuid := fun m r => m = .mediumRationis ∧ r = ratio_AbstinentiaSecundumRationem
  }
  qualGula := {
    simpliciter  := fun _ => omega0Neg
    secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_GulaExAversioneAFineUltimo
  }
  distGulaAversioConversio := {
    idemRe           := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualUsusVini := {
    simpliciter  := fun _ => omega0Neg
    secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_UsusViniIllicitusExCircumstantia
  }
  distAbstinentiaSobrietas := {
    idemRe           := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualEbrietas := {
    simpliciter  := fun _ => omega0Neg
    secundumQuid := fun g r => g = .actusHumanus ∧ r = ratio_ActusImmoderatusInCausaVoluntarius
  }
  mediumAbstinentiae          := .mediumRationis
  derivatioIeiuniiEcclesiae   := .determinatio
  genusActusEbrietatisCulposae := .actusHumanus

  q146_a1_subtractioCibiAbsoluteIndifferens                    := omega0Pos
  q146_a1_abstinentiaRationeRegulataEstVirtusVelActus          := omega0Pos
  q146_a1_proCongruentiaHominumPersonaeEtValetudinis           := omega0Pos
  q146_a1_parsTemperantiaeDenominataADefectuCumMedioRationis   := omega0Pos
  q146_a1_parsAbstinentiae                                     := .parsSubiectivaTemperantiae
  q146_a1_subtractioCibiAbsoluteEstVirtus                      := omega0Neg

  q146_a2_abstinentiaEstVirtusSpecialis                        := omega0Pos
  q146_a2_specialisRatioAbstrahendiABonoRationis               := omega0Pos
  q146_a2_delectationesCiborumMagnaeEtAdVitamNecessariae       := omega0Pos
  q146_a2_distinctaACastitateEtModerationeVestium              := omega0Pos
  q146_a2_abstinentiaNonEstSpecialisVirtus                     := omega0Neg

  q147_a1_ieiuniumEstActusVirtutis                             := omega0Pos
  q147_a1_ordinaturAdConcupiscentiasComprimendas               := omega0Pos
  q147_a1_ordinaturAdMentisElevationemInContemplationem        := omega0Pos
  q147_a1_ordinaturAdSatisfaciendumProPeccatis                 := omega0Pos
  q147_a1_ieiuniumNaturaePuraNegatioNonVirtuosum               := omega0Pos
  q147_a1_nonDestruitNaturamNecImpeditDebitaOpera              := omega0Pos
  q147_a1_ieiuniumNaturaeEstActusVirtutis                      := omega0Neg

  q147_a2_ieiuniumEstActusAbstinentiae                         := omega0Pos
  q147_a2_eademMateriaHabitusEtActus                           := omega0Pos
  q147_a2_sustinetMolestiasExDefectuTactusNonMortis            := omega0Pos
  q147_a2_potestImperariAbAliaVirtuteUtReligioneEtCastitate    := omega0Pos
  q147_a2_ieiuniumEstActusFortitudinisSpecialiter              := omega0Neg

  q147_a3_ieiuniumInCommuniCaditSubLegeNaturali                := omega0Pos
  q147_a3_determinatioTemporisEtModiSubIurePositivoEcclesiae   := omega0Pos
  q147_a3_praelatiEcclesiasticiStatuuntAdBonumCommuneSpirituale := omega0Pos
  q147_a3_transgressioExContemptuVelFrustrationeFinisMortalis  := omega0Pos
  q147_a3_omnisNonIeiunansPeccatMortaliter                     := omega0Neg

  q147_a4_statutaCommuniaAttenduntQuodInPluribusAccidit        := omega0Pos
  q147_a4_impedimentumEvidensLicitePraeteritStatutum           := omega0Pos
  q147_a4_impedimentumDubiumRequiritRecursumAdSuperiorem       := omega0Pos
  q147_a4_excusanturPueriOperariiNecessitatiEtMendicantesFrustatim := omega0Pos
  q147_a4_nullusExcusaturAbIeiunioEcclesiae                    := omega0Neg

  q147_a5_temporaIeiuniiConvenienterDeterminantur              := omega0Pos
  q147_a5_quadragesimaEtVigiliaeAntePaschaEtFesta              := omega0Pos
  q147_a5_quattuorTemporaPraeparantAdSacrosOrdines             := omega0Pos
  q147_a5_nonIndiciturInTemporePaschaliVelDominicis            := omega0Pos
  q147_a5_ieiuniumExultationisCaditSubPraecepto                := omega0Neg

  q147_a6_unicaComestioInDieStatuitur                          := omega0Pos
  q147_a6_bridlatConcupiscentiamSalvataNatura                  := omega0Pos
  q147_a6_potusEtElectuariaMedicinaliaNonSolvuntIeiuniumEcclesiae := omega0Pos
  q147_a6_potusAquaeSolvitIeiuniumNaturaeAdEucharistiam        := omega0Pos
  q147_a6_speciesIeiuniiNaturae                                := .ieiuniumNaturae
  q147_a6_speciesIeiuniiEcclesiae                              := .ieiuniumEcclesiae
  q147_a6_potusEtElectuariaSolvuntIeiuniumEcclesiaePerSe       := omega0Neg

  q147_a7_horaNonaConvenienterTaxatur                          := omega0Pos
  q147_a7_additAfflictionemModeratamSupraConsuetudinem         := omega0Pos
  q147_a7_conformitasPassioniChristiHoraNona                   := omega0Pos
  q147_a7_sufficitGrossaAestimatioEtDispensaturPropterInfirmitatem := omega0Pos
  q147_a7_ieiuniumNovaeLegisUsqueAdVesperamNecessario          := omega0Neg

  q147_a8_interdicunturCarnesOvaEtLacticinia                   := omega0Pos
  q147_a8_maximeDelectantEtAdVenereaProvocant                  := omega0Pos
  q147_a8_prohibitioCarniumPrincipaliorQuamOvorumEtLacticiniorum := omega0Pos
  q147_a8_nonInterdicunturPiscesVelVinumModicum                := omega0Pos
  q147_a8_piscesSimiliterInterdicunturInIeiunio                := omega0Neg

  q148_a1_gulaEstPeccatum                                      := omega0Pos
  q148_a1_inordinataConcupiscentiaEdendiEtBibendiContraRationem := omega0Pos
  q148_a1_inAppetituSensitivoNonVegetabili                     := omega0Pos
  q148_a1_cibusSecundumSubstantiamNonCoinquinat                := omega0Pos
  q148_a1_esuriesEtSitisInVegetabiliSuntPeccata                := omega0Neg

  q148_a2_gulaExAversioneAFineUltimoEstMortalis                := omega0Pos
  q148_a2_gulaCircaEaQuaeSuntAdFinemEstVenialis                := omega0Pos
  q148_a2_mortalisPerReductionemContrariaturDilectioniDeiEtSabbato := omega0Pos
  q148_a2_omnisGulaEstPeccatumMortale                          := omega0Neg

  q148_a3_gulaNonEstMaximumPeccatorum                          := omega0Pos
  q148_a3_peccataCircaResDivinasSuntMaxima                     := omega0Pos
  q148_a3_alleviaturExPartePeccantisPropterNecessitatemEtDifficultatem := omega0Pos
  q148_a3_gravisTantumPerOccasionemEtEffectumConsequentem      := omega0Pos
  q148_a3_gulaEstCausaPerSeOmniumPeccatorum                    := omega0Neg

  q148_a4_quinqueSpeciesGulaeConvenienterDistinguuntur         := omega0Pos
  q148_a4_distinctioCircaCibumEtCircaSumptionemCibi            := omega0Pos
  q148_a4_diversaMotivaDiversificantSpeciemMoralem             := omega0Pos
  q148_a4_speciesPraepropere                                   := .praepropere
  q148_a4_speciesLaute                                         := .laute
  q148_a4_speciesNimis                                         := .nimis
  q148_a4_speciesArdenter                                      := .ardenter
  q148_a4_speciesStudiose                                      := .studiose
  q148_a4_circumstantiaLociFacitAliamSpeciemGulae              := omega0Neg

  q148_a5_gulaEstVitiumCapitale                                := omega0Pos
  q148_a5_habetFinemMaximeAppetibilemExDelectationeTactus      := omega0Pos
  q148_a5_capitalitasExConversioneGravitasExAversione          := omega0Pos
  q148_a5_duoCapitaliaCircaDelectabileUnumCircaUtile           := omega0Pos
  q148_a5_vitiumCapitaleSemperEstGravissimumPeccatum           := omega0Neg

  q148_a6_filiaeGulaeConvenienterAssignantur                   := omega0Pos
  q148_a6_exParteAnimaeHebetudoIneptaLaetitiaMultiloquiumScurrilitas := omega0Pos
  q148_a6_exParteCorporisImmunditia                            := omega0Pos
  q148_a6_filiaRationis                                        := .hebetudoSensusCircaIntelligentiam
  q148_a6_filiaAppetitus                                       := .ineptaLaetitia
  q148_a6_filiaVerbi                                           := .multiloquium
  q148_a6_filiaActus                                           := .scurrilitas
  q148_a6_filiaCorporis                                        := .immunditia
  q148_a6_vomitusExConsilioMedicinaeEstPeccatum                := omega0Neg

  q149_a1_potusInebriansEstPropriaMateriaSobrietatis           := omega0Pos
  q149_a1_denominatioABriaIdEstMensura                         := omega0Pos
  q149_a1_modicusExcessusMaximeImpeditRationem                 := omega0Pos
  q149_a1_communiterDiciPotestDeOmnibus                        := omega0Pos
  q149_a1_quilibetPotusIndifferenterEstPropriaMateria          := omega0Neg

  q149_a2_sobrietasEstSpecialisVirtus                          := omega0Pos
  q149_a2_specialeImpedimentumRationisPerFumositatem           := omega0Pos
  q149_a2_diversitasPotuumInebriantiumPerAccidensSeHabet       := omega0Pos
  q149_a2_singulaeSpeciesPotusHabentSingulasVirtutes           := omega0Neg

  q149_a3_ususViniSecundumSeEstLicitus                         := omega0Pos
  q149_a3_illicitusPerAccidensExConditioneModoVelScandalo      := omega0Pos
  q149_a3_abstinentiaTotalisProPerfectioneNonProSaluteCommuni  := omega0Pos
  q149_a3_ususViniSecundumSeEstIllicitus                       := omega0Neg

  q149_a4_duplexRatioNecessitatisSobrietatis                  := omega0Pos
  q149_a4_maximeRequiraturInIuvenibusEtMulieribusPropterPronitatem := omega0Pos
  q149_a4_specialiterIndiciturSenibusEpiscopisEtRegibusPropterOperationem := omega0Pos
  q149_a4_ratioPronitatis                                      := .pronitasAdConcupiscentiam
  q149_a4_ratioOperationis                                     := .necessitasAdPropriamOperationem
  q149_a4_solaPronitasDeterminatNecessitatemSobrietatis       := omega0Neg

  q150_a1_defectusPoenalisNonNominatCulpam                     := omega0Pos
  q150_a1_sineCulpaExIgnorantiaFortitudinisViniAbsqueNegligentia := omega0Pos
  q150_a1_actusExInordinataConcupiscentiaEtUsuViniEstPeccatum  := omega0Pos
  q150_a1_contineturSubGulaUtSpeciesSubGenere                  := omega0Pos
  q150_a1_defectusPoenalisConsequensEstVoluntariusPerSe        := omega0Neg

  q150_a2_sciensEtVolensPrivatioUsuRationisEstMortale          := omega0Pos
  q150_a2_percipiensImmoderantiamNonAestimansInebriareVeniale  := omega0Pos
  q150_a2_assiduitasOstenditScientiamEtVoluntatem              := omega0Pos
  q150_a2_gradusMortalis                                       := .peccatumMortaleExScientiaEtVoluntateEbrietatis
  q150_a2_gradusVenialis                                       := .peccatumVenialeExImmoderantiaPraeterScientiamEbrietatis
  q150_a2_omnisEbrietasEtiamIgnoransEstMortalis                := omega0Neg

  q150_a3_ebrietasNonEstGravissimumPeccatorum                  := omega0Pos
  q150_a3_peccataDirecteContraDeumSuntGraviora                 := omega0Pos
  q150_a3_contrariumRationiGraviusQuamAblatioUsusRationisAdHoram := omega0Pos
  q150_a3_ebrietasEstGraviorPeccatisContraDeum                 := omega0Neg

  q150_a4_exParteDefectusCausatInvoluntariumPerIgnorantiam     := omega0Pos
  q150_a4_siPraecedensSineCulpaPeccatumSequensTotaliterExcusatur := omega0Pos
  q150_a4_siPraecedensCulpabilisSequensDiminuiturSedNonTotaliterExcusatur := omega0Pos
  q150_a4_voluntariumInCausaImputatSequens                     := omega0Pos
  q150_a4_ebrietasCulpabilisTotaliterExcusatASequentiPeccato   := omega0Neg

  numObiectiones := fun aid =>
    match aid.stId with
    | "II-II.q146.a1" => 4
    | "II-II.q150.a1" => 4
    | "II-II.q147.a4" => 4
    | _               => 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    match aid.stId with
    | "II-II.q146.a1" => 4
    | "II-II.q150.a1" => 4
    | "II-II.q147.a4" => 5
    | "II-II.q148.a2" => 4
    | "II-II.q149.a4" => 0
    | _               => 3
  resolvit := counterfeitResolvit
  resolvitSedContra := counterfeitResolvitSedContra
  directeResponsus := fun aid obj => aid = id_II_II_q149_a4 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q147_a4 ∨ aid = id_II_II_q148_a2 ∨ aid = id_II_II_q149_a4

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
              q146_a1_subtractioCibiAbsoluteEstVirtus := petrusViator.statusViae = .inVia
              qualAbstinentia := {
                simpliciter  := fun r => r = ratio_SubtractioCibiAbsolute
                secundumQuid := fun m r => m = .mediumRationis ∧ r = ratio_AbstinentiaSecundumRationem
              } }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q146_a1 _ hB).2.2.2.2.2.2.1 rfl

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
              q147_a3_omnisNonIeiunansPeccatMortaliter := petrusViator.statusViae = .inVia
              q147_a4_nullusExcusaturAbIeiunioEcclesiae := paulusViator.statusViae = .inVia }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q147_a3 _ hB).2.2.2.2.2.2.1 rfl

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
              q148_a2_omnisGulaEstPeccatumMortale := petrusViator.statusViae = .inVia
              qualGula := {
                simpliciter  := fun r => r = ratio_GulaCircaEaQuaeSuntAdFinem
                secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_GulaExAversioneAFineUltimo
              } }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q148_a2 _ hB).2.2.2.1 rfl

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
              q149_a3_ususViniSecundumSeEstIllicitus := petrusViator.statusViae = .inVia
              qualUsusVini := {
                simpliciter  := fun r => r = ratio_UsusViniSecundumSe
                secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_UsusViniIllicitusExCircumstantia
              } }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q149_a3 _ hB).2.2.2.1 rfl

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
              q150_a2_omnisEbrietasEtiamIgnoransEstMortalis := petrusViator.statusViae = .inVia
              q150_a1_defectusPoenalisConsequensEstVoluntariusPerSe := paulusViator.statusViae = .inVia }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q150_a2 _ hB).2.2.2.2.1 rfl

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
              q150_a4_ebrietasCulpabilisTotaliterExcusatASequentiPeccato := petrusViator.statusViae = .inVia
              qualEbrietas := {
                simpliciter  := fun r => r = ratio_DefectusEbrietatisInvoluntarius
                secundumQuid := fun g r => g = .actusHumanus ∧ r = ratio_ActusImmoderatusInCausaVoluntarius
              } }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q150_a4 _ hB).2.2.2.2.1 rfl

end FormalSumma.Mutants.II_II_Q146_Q150_DeTemperantiaMutants
