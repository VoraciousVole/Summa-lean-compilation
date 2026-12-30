import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q146_Q150_DeTemperantia

/-!
@provenance st_id="II-II.q146.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Ieiunium", "Gula", "Sobrietas", "Ebrietas", "Temperantia", "Virtus", "Habitus", "Ratio", "MediumRationis", "MediumRei", "Lex", "LexNaturalis", "Determinatio", "BonumCommune", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "UltimusFinis", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Conveniens", "GenusActus"]
@english_summary "Constructive canonical Ω₀ model witness for ST II-II qq. 146-150 (De abstinentia, de ieiunio, de gula, de sobrietate, et de ebrietate, 24 articles), proving RespondeoBody satisfiability and domain non-triviality (|D| > 1) without axioms."
-/
namespace FormalSumma.Models.II_II_Q146_Q150_DeTemperantiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q146_Q150_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q146_Q150_DeTemperantia

/-- Canonical Thomistic product-state universe `Ω₀` instantiating the model witness. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Distinctness theorem certifying `|D| > 1` in `witnessUniverse` (`Ω₀`):
`petrusViator` and `paulusViator` are distinct rational agents in `Ω₀.agents`,
and `omega0Ontologia` distinguishes `ActusPurus` from created rational substances.
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · decide
  · decide

/-- Canonical `Disputatio` resolution relation matching the 21 bijective and 3 non-bijective articles of qq. 146-150. -/
private def witnessResolvit (aid : ArticulusId) (res obj : Nat) (m : ModusResolutionis) : Prop :=
  match aid.stId, res, obj, m with
  | "II-II.q146.a1", 1, 1, .refutedPremise            => True
  | "II-II.q146.a1", 2, 2, .refutedPremise            => True
  | "II-II.q146.a1", 3, 3, .refutedPremise            => True
  | "II-II.q146.a1", 4, 4, .refutedPremise            => True
  | "II-II.q146.a2", 1, 1, .refutedPremise            => True
  | "II-II.q146.a2", 2, 2, .refutedPremise            => True
  | "II-II.q146.a2", 3, 3, .refutedPremise            => True
  | "II-II.q147.a1", 1, 1, .refutedPremise            => True
  | "II-II.q147.a1", 2, 2, .refutedPremise            => True
  | "II-II.q147.a1", 3, 3, .refutedPremise            => True
  | "II-II.q147.a2", 1, 1, .refutedPremise            => True
  | "II-II.q147.a2", 2, 2, .refutedPremise            => True
  | "II-II.q147.a2", 3, 3, .refutedPremise            => True
  | "II-II.q147.a3", 1, 1, .distinguishedSecundumQuid => True
  | "II-II.q147.a3", 2, 2, .refutedPremise            => True
  | "II-II.q147.a3", 3, 3, .refutedPremise            => True
  | "II-II.q147.a4", 1, 1, .distinguishedSecundumQuid => True
  | "II-II.q147.a4", 2, 2, .refutedPremise            => True
  | "II-II.q147.a4", 3, 3, .distinguishedSecundumQuid => True
  | "II-II.q147.a4", 4, 4, .refutedPremise            => True
  | "II-II.q147.a5", 1, 1, .refutedPremise            => True
  | "II-II.q147.a5", 2, 2, .refutedPremise            => True
  | "II-II.q147.a5", 3, 3, .refutedPremise            => True
  | "II-II.q147.a6", 1, 1, .refutedPremise            => True
  | "II-II.q147.a6", 2, 2, .refutedPremise            => True
  | "II-II.q147.a6", 3, 3, .refutedPremise            => True
  | "II-II.q147.a7", 1, 1, .refutedPremise            => True
  | "II-II.q147.a7", 2, 2, .refutedPremise            => True
  | "II-II.q147.a7", 3, 3, .refutedPremise            => True
  | "II-II.q147.a8", 1, 1, .refutedPremise            => True
  | "II-II.q147.a8", 2, 2, .refutedPremise            => True
  | "II-II.q147.a8", 3, 3, .refutedPremise            => True
  | "II-II.q148.a1", 1, 1, .refutedPremise            => True
  | "II-II.q148.a1", 2, 2, .refutedPremise            => True
  | "II-II.q148.a1", 3, 3, .distinguishedSecundumQuid => True
  | "II-II.q148.a2", 1, 1, .refutedPremise            => True
  | "II-II.q148.a2", 2, 2, .refutedPremise            => True
  | "II-II.q148.a2", 3, 3, .refutedPremise            => True
  | "II-II.q148.a3", 1, 1, .refutedPremise            => True
  | "II-II.q148.a3", 2, 2, .distinguishedSecundumQuid => True
  | "II-II.q148.a3", 3, 3, .distinguishedSecundumQuid => True
  | "II-II.q148.a4", 1, 1, .refutedPremise            => True
  | "II-II.q148.a4", 2, 2, .refutedPremise            => True
  | "II-II.q148.a4", 3, 3, .refutedPremise            => True
  | "II-II.q148.a5", 1, 1, .refutedPremise            => True
  | "II-II.q148.a5", 2, 2, .refutedPremise            => True
  | "II-II.q148.a5", 3, 3, .refutedPremise            => True
  | "II-II.q148.a6", 1, 1, .refutedPremise            => True
  | "II-II.q148.a6", 2, 2, .refutedPremise            => True
  | "II-II.q148.a6", 3, 3, .refutedPremise            => True
  | "II-II.q149.a1", 1, 1, .refutedPremise            => True
  | "II-II.q149.a1", 2, 2, .refutedPremise            => True
  | "II-II.q149.a1", 3, 3, .refutedPremise            => True
  | "II-II.q149.a2", 1, 1, .refutedPremise            => True
  | "II-II.q149.a2", 2, 2, .refutedPremise            => True
  | "II-II.q149.a2", 3, 3, .distinguishedSecundumQuid => True
  | "II-II.q149.a3", 1, 1, .distinguishedSecundumQuid => True
  | "II-II.q149.a3", 2, 2, .distinguishedSecundumQuid => True
  | "II-II.q149.a3", 3, 3, .refutedPremise            => True
  | "II-II.q150.a1", 1, 1, .refutedPremise            => True
  | "II-II.q150.a1", 2, 2, .refutedPremise            => True
  | "II-II.q150.a1", 3, 3, .refutedPremise            => True
  | "II-II.q150.a1", 4, 4, .refutedPremise            => True
  | "II-II.q150.a2", 1, 1, .refutedPremise            => True
  | "II-II.q150.a2", 2, 2, .refutedPremise            => True
  | "II-II.q150.a2", 3, 3, .refutedPremise            => True
  | "II-II.q150.a3", 1, 1, .refutedPremise            => True
  | "II-II.q150.a3", 2, 2, .distinguishedSecundumQuid => True
  | "II-II.q150.a3", 3, 3, .refutedPremise            => True
  | "II-II.q150.a4", 1, 1, .distinguishedSecundumQuid => True
  | "II-II.q150.a4", 2, 2, .refutedPremise            => True
  | "II-II.q150.a4", 3, 3, .refutedPremise            => True
  | _, _, _, _                                        => False

/-- Canonical `Sed Contra` resolution relation matching `II-II.q147.a4` and `II-II.q148.a2`. -/
private def witnessResolvitSedContra (aid : ArticulusId) (res sc : Nat) (m : ModusResolutionis) : Prop :=
  (aid = id_II_II_q147_a4 ∧ res = 5 ∧ sc = 1 ∧ m = .qualifiedSedContra) ∨
  (aid = id_II_II_q148_a2 ∧ res = 4 ∧ sc = 1 ∧ m = .qualifiedSedContra)

/--
@provenance st_id="II-II.q146.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Ieiunium", "Gula", "Sobrietas", "Ebrietas", "Temperantia", "Virtus", "MediumRationis", "Lex", "Determinatio"]
@english_summary "Constructive witness state for II_II_Q146_Q150_DeTemperantiaState grounded in Ω₀, petrusViator, paulusViator, omega0Ontologia, and defaultIP."
-/
def witnessState : II_II_Q146_Q150_DeTemperantiaState where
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
    estOrdinatioRationis := petrusViator ≠ paulusViator
    adBonumCommune       := 1 < witnessUniverse.agents.length
    aCuraCommunitatis    := petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
    promulgatio          := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    praecipit            := fun r => r = ratio_AbstinentiaSecundumRationem
  }
  qualAbstinentia := {
    simpliciter  := fun _ => False
    secundumQuid := fun m r => m = .mediumRationis ∧ r = ratio_AbstinentiaSecundumRationem
  }
  qualGula := {
    simpliciter  := fun _ => False
    secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_GulaExAversioneAFineUltimo
  }
  distGulaAversioConversio := {
    idemRe           := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualUsusVini := {
    simpliciter  := fun _ => False
    secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_UsusViniIllicitusExCircumstantia
  }
  distAbstinentiaSobrietas := {
    idemRe           := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualEbrietas := {
    simpliciter  := fun _ => False
    secundumQuid := fun g r => g = .actusHumanus ∧ r = ratio_ActusImmoderatusInCausaVoluntarius
  }
  mediumAbstinentiae          := .mediumRationis
  derivatioIeiuniiEcclesiae   := .determinatio
  genusActusEbrietatisCulposae := .actusHumanus

  -- Quaestio 146: De abstinentia
  q146_a1_subtractioCibiAbsoluteIndifferens                  := petrusViator.statusViae = .inVia
  q146_a1_abstinentiaRationeRegulataEstVirtusVelActus        := petrusViator.graceAndHabits.infusedVirtues = true
  q146_a1_proCongruentiaHominumPersonaeEtValetudinis         := petrusViator ≠ paulusViator
  q146_a1_parsTemperantiaeDenominataADefectuCumMedioRationis := petrusViator.graceAndHabits.synderesis = true
  q146_a1_parsAbstinentiae                                   := .parsSubiectivaTemperantiae
  q146_a1_subtractioCibiAbsoluteEstVirtus                    := False

  q146_a2_abstinentiaEstVirtusSpecialis                      := petrusViator.graceAndHabits.infusedVirtues = true ∧ petrusViator ≠ paulusViator
  q146_a2_specialisRatioAbstrahendiABonoRationis             := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  q146_a2_delectationesCiborumMagnaeEtAdVitamNecessariae     := paulusViator.statusViae = .inVia
  q146_a2_distinctaACastitateEtModerationeVestium            := petrusViator.personId ≠ paulusViator.personId
  q146_a2_abstinentiaNonEstSpecialisVirtus                   := False

  -- Quaestio 147: De ieiunio
  q147_a1_ieiuniumEstActusVirtutis                           := petrusViator.graceAndHabits.infusedVirtues = true
  q147_a1_ordinaturAdConcupiscentiasComprimendas             := petrusViator.ecclesialBonds.vows = true
  q147_a1_ordinaturAdMentisElevationemInContemplationem      := petrusViator.graceAndHabits.charity = true
  q147_a1_ordinaturAdSatisfaciendumProPeccatis               := petrusViator.graceAndHabits.sanctifyingGrace = true
  q147_a1_ieiuniumNaturaePuraNegatioNonVirtuosum             := petrusViator.characters ≠ paulusViator.characters
  q147_a1_nonDestruitNaturamNecImpeditDebitaOpera            := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  q147_a1_ieiuniumNaturaeEstActusVirtutis                    := False

  q147_a2_ieiuniumEstActusAbstinentiae                       := petrusViator.graceAndHabits.infusedVirtues = true
  q147_a2_eademMateriaHabitusEtActus                         := petrusViator.graceAndHabits.acquiredJustice = true
  q147_a2_sustinetMolestiasExDefectuTactusNonMortis          := petrusViator.statusViae = .inVia
  q147_a2_potestImperariAbAliaVirtuteUtReligioneEtCastitate  := petrusViator.graceAndHabits.charity = true
  q147_a2_ieiuniumEstActusFortitudinisSpecialiter            := False

  q147_a3_ieiuniumInCommuniCaditSubLegeNaturali              := petrusViator.graceAndHabits.synderesis = true
  q147_a3_determinatioTemporisEtModiSubIurePositivoEcclesiae := 1 < witnessUniverse.agents.length
  q147_a3_praelatiEcclesiasticiStatuuntAdBonumCommuneSpirituale := petrusViator.ecclesialBonds.jurisdiction = true
  q147_a3_transgressioExContemptuVelFrustrationeFinisMortalis := paulusViator.graceAndHabits.synderesis = true
  q147_a3_omnisNonIeiunansPeccatMortaliter                   := False

  q147_a4_statutaCommuniaAttenduntQuodInPluribusAccidit      := 1 < witnessUniverse.agents.length
  q147_a4_impedimentumEvidensLicitePraeteritStatutum         := petrusViator ≠ paulusViator
  q147_a4_impedimentumDubiumRequiritRecursumAdSuperiorem     := petrusViator.ecclesialBonds.jurisdiction = true
  q147_a4_excusanturPueriOperariiNecessitatiEtMendicantesFrustatim := petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  q147_a4_nullusExcusaturAbIeiunioEcclesiae                  := False

  q147_a5_temporaIeiuniiConvenienterDeterminantur            := witnessUniverse.eucharistia = true
  q147_a5_quadragesimaEtVigiliaeAntePaschaEtFesta            := petrusViator.characters.baptism = true
  q147_a5_quattuorTemporaPraeparantAdSacrosOrdines           := petrusViator.characters.orders = some .presbyter
  q147_a5_nonIndiciturInTemporePaschaliVelDominicis          := petrusViator.graceAndHabits.charity = true
  q147_a5_ieiuniumExultationisCaditSubPraecepto              := False

  q147_a6_unicaComestioInDieStatuitur                        := petrusViator.statusViae = .inVia
  q147_a6_bridlatConcupiscentiamSalvataNatura                := petrusViator.graceAndHabits.infusedVirtues = true
  q147_a6_potusEtElectuariaMedicinaliaNonSolvuntIeiuniumEcclesiae := petrusViator ≠ paulusViator
  q147_a6_potusAquaeSolvitIeiuniumNaturaeAdEucharistiam      := witnessUniverse.eucharistia = true
  q147_a6_speciesIeiuniiNaturae                              := .ieiuniumNaturae
  q147_a6_speciesIeiuniiEcclesiae                            := .ieiuniumEcclesiae
  q147_a6_potusEtElectuariaSolvuntIeiuniumEcclesiaePerSe     := False

  q147_a7_horaNonaConvenienterTaxatur                        := petrusViator.statusViae = .inVia
  q147_a7_additAfflictionemModeratamSupraConsuetudinem       := petrusViator ≠ paulusViator
  q147_a7_conformitasPassioniChristiHoraNona                 := witnessUniverse.eucharistia = true
  q147_a7_sufficitGrossaAestimatioEtDispensaturPropterInfirmitatem := petrusViator.ecclesialBonds.jurisdiction = true
  q147_a7_ieiuniumNovaeLegisUsqueAdVesperamNecessario        := False

  q147_a8_interdicunturCarnesOvaEtLacticinia                 := petrusViator.ecclesialBonds.vows = true
  q147_a8_maximeDelectantEtAdVenereaProvocant                := petrusViator.statusViae = .inVia
  q147_a8_prohibitioCarniumPrincipaliorQuamOvorumEtLacticiniorum := petrusViator ≠ paulusViator
  q147_a8_nonInterdicunturPiscesVelVinumModicum              := omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  q147_a8_piscesSimiliterInterdicunturInIeiunio              := False

  -- Quaestio 148: De gula
  q148_a1_gulaEstPeccatum                                    := paulusViator.graceAndHabits.synderesis = true
  q148_a1_inordinataConcupiscentiaEdendiEtBibendiContraRationem := petrusViator ≠ paulusViator
  q148_a1_inAppetituSensitivoNonVegetabili                   := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  q148_a1_cibusSecundumSubstantiamNonCoinquinat              := omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  q148_a1_esuriesEtSitisInVegetabiliSuntPeccata              := False

  q148_a2_gulaExAversioneAFineUltimoEstMortalis              := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  q148_a2_gulaCircaEaQuaeSuntAdFinemEstVenialis              := paulusViator.statusViae = .inVia
  q148_a2_mortalisPerReductionemContrariaturDilectioniDeiEtSabbato := petrusViator.graceAndHabits.charity = true
  q148_a2_omnisGulaEstPeccatumMortale                        := False

  q148_a3_gulaNonEstMaximumPeccatorum                        := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus .panisSubstantia
  q148_a3_peccataCircaResDivinasSuntMaxima                   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q148_a3_alleviaturExPartePeccantisPropterNecessitatemEtDifficultatem := petrusViator.statusViae = .inVia
  q148_a3_gravisTantumPerOccasionemEtEffectumConsequentem    := petrusViator ≠ paulusViator
  q148_a3_gulaEstCausaPerSeOmniumPeccatorum                  := False

  q148_a4_quinqueSpeciesGulaeConvenienterDistinguuntur       := 1 < witnessUniverse.agents.length
  q148_a4_distinctioCircaCibumEtCircaSumptionemCibi          := petrusViator ≠ paulusViator
  q148_a4_diversaMotivaDiversificantSpeciemMoralem           := petrusViator.graceAndHabits.synderesis = true
  q148_a4_speciesPraepropere                                 := .praepropere
  q148_a4_speciesLaute                                       := .laute
  q148_a4_speciesNimis                                       := .nimis
  q148_a4_speciesArdenter                                    := .ardenter
  q148_a4_speciesStudiose                                    := .studiose
  q148_a4_circumstantiaLociFacitAliamSpeciemGulae            := False

  q148_a5_gulaEstVitiumCapitale                              := paulusViator.statusViae = .inVia
  q148_a5_habetFinemMaximeAppetibilemExDelectationeTactus    := petrusViator ≠ paulusViator
  q148_a5_capitalitasExConversioneGravitasExAversione        := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  q148_a5_duoCapitaliaCircaDelectabileUnumCircaUtile         := 1 < witnessUniverse.agents.length
  q148_a5_vitiumCapitaleSemperEstGravissimumPeccatum         := False

  q148_a6_filiaeGulaeConvenienterAssignantur                 := 1 < witnessUniverse.agents.length
  q148_a6_exParteAnimaeHebetudoIneptaLaetitiaMultiloquiumScurrilitas := petrusViator ≠ paulusViator
  q148_a6_exParteCorporisImmunditia                          := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  q148_a6_filiaRationis                                      := .hebetudoSensusCircaIntelligentiam
  q148_a6_filiaAppetitus                                     := .ineptaLaetitia
  q148_a6_filiaVerbi                                         := .multiloquium
  q148_a6_filiaActus                                         := .scurrilitas
  q148_a6_filiaCorporis                                      := .immunditia
  q148_a6_vomitusExConsilioMedicinaeEstPeccatum              := False

  -- Quaestio 149: De sobrietate
  q149_a1_potusInebriansEstPropriaMateriaSobrietatis         := petrusViator.statusViae = .inVia
  q149_a1_denominatioABriaIdEstMensura                       := petrusViator ≠ paulusViator
  q149_a1_modicusExcessusMaximeImpeditRationem               := petrusViator.graceAndHabits.synderesis = true
  q149_a1_communiterDiciPotestDeOmnibus                      := 1 < witnessUniverse.agents.length
  q149_a1_quilibetPotusIndifferenterEstPropriaMateria        := False

  q149_a2_sobrietasEstSpecialisVirtus                        := petrusViator.graceAndHabits.infusedVirtues = true
  q149_a2_specialeImpedimentumRationisPerFumositatem         := petrusViator ≠ paulusViator
  q149_a2_diversitasPotuumInebriantiumPerAccidensSeHabet     := omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  q149_a2_singulaeSpeciesPotusHabentSingulasVirtutes         := False

  q149_a3_ususViniSecundumSeEstLicitus                       := omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  q149_a3_illicitusPerAccidensExConditioneModoVelScandalo    := petrusViator ≠ paulusViator
  q149_a3_abstinentiaTotalisProPerfectioneNonProSaluteCommuni := petrusViator.ecclesialBonds.vows = true
  q149_a3_ususViniSecundumSeEstIllicitus                     := False

  q149_a4_duplexRatioNecessitatisSobrietatis                := 1 < witnessUniverse.agents.length
  q149_a4_maximeRequiraturInIuvenibusEtMulieribusPropterPronitatem := paulusViator.statusViae = .inVia
  q149_a4_specialiterIndiciturSenibusEpiscopisEtRegibusPropterOperationem := petrusViator.characters.orders = some .presbyter
  q149_a4_ratioPronitatis                                    := .pronitasAdConcupiscentiam
  q149_a4_ratioOperationis                                   := .necessitasAdPropriamOperationem
  q149_a4_solaPronitasDeterminatNecessitatemSobrietatis      := False

  -- Quaestio 150: De ebrietate
  q150_a1_defectusPoenalisNonNominatCulpam                   := petrusViator.statusViae = .inVia
  q150_a1_sineCulpaExIgnorantiaFortitudinisViniAbsqueNegligentia := petrusViator ≠ paulusViator
  q150_a1_actusExInordinataConcupiscentiaEtUsuViniEstPeccatum := paulusViator.graceAndHabits.synderesis = true
  q150_a1_contineturSubGulaUtSpeciesSubGenere                := 1 < witnessUniverse.agents.length
  q150_a1_defectusPoenalisConsequensEstVoluntariusPerSe      := False

  q150_a2_sciensEtVolensPrivatioUsuRationisEstMortale        := petrusViator.graceAndHabits.synderesis = true
  q150_a2_percipiensImmoderantiamNonAestimansInebriareVeniale := paulusViator.statusViae = .inVia
  q150_a2_assiduitasOstenditScientiamEtVoluntatem            := petrusViator ≠ paulusViator
  q150_a2_gradusMortalis                                     := .peccatumMortaleExScientiaEtVoluntateEbrietatis
  q150_a2_gradusVenialis                                     := .peccatumVenialeExImmoderantiaPraeterScientiamEbrietatis
  q150_a2_omnisEbrietasEtiamIgnoransEstMortalis              := False

  q150_a3_ebrietasNonEstGravissimumPeccatorum                := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  q150_a3_peccataDirecteContraDeumSuntGraviora               := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q150_a3_contrariumRationiGraviusQuamAblatioUsusRationisAdHoram := petrusViator ≠ paulusViator
  q150_a3_ebrietasEstGraviorPeccatisContraDeum               := False

  q150_a4_exParteDefectusCausatInvoluntariumPerIgnorantiam   := paulusViator.statusViae = .inVia
  q150_a4_siPraecedensSineCulpaPeccatumSequensTotaliterExcusatur := petrusViator.graceAndHabits.synderesis = true
  q150_a4_siPraecedensCulpabilisSequensDiminuiturSedNonTotaliterExcusatur := petrusViator ≠ paulusViator
  q150_a4_voluntariumInCausaImputatSequens                   := 1 < witnessUniverse.agents.length
  q150_a4_ebrietasCulpabilisTotaliterExcusatASequentiPeccato := False

  -- Disputatio topology (21 bijective, 3 non-bijective: q147.a4, q148.a2, q149.a4)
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
  resolvit := witnessResolvit
  resolvitSedContra := witnessResolvitSedContra
  directeResponsus := fun aid obj => aid = id_II_II_q149_a4 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q147_a4 ∨ aid = id_II_II_q148_a2 ∨ aid = id_II_II_q149_a4

/-- Helper proving `estArticulusNonBijectivus` fails for any bijective article identifier. -/
private theorem witness_not_nonBijectivus {aid : ArticulusId}
    (h1 : aid ≠ id_II_II_q147_a4) (h2 : aid ≠ id_II_II_q148_a2) (h3 : aid ≠ id_II_II_q149_a4) :
    ¬ witnessState.estArticulusNonBijectivus aid := by
  intro h
  rcases h with rfl | rfl | rfl
  · exact h1 rfl
  · exact h2 rfl
  · exact h3 rfl

/--
@provenance st_id="II-II.q146.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Abstinentia", "Ieiunium", "Gula", "Sobrietas", "Ebrietas"]
@english_summary "Constructive proof that the Ω₀-grounded witnessState satisfies RespondeoBody across all 24 articles, IP-1461..IP-1465, and both bijective and non-bijective Disputatio structures."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨?_, ⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩,
          ⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩
  · exact ⟨defaultIP_1461_holds, defaultIP_1462_holds, defaultIP_1463_holds,
           defaultIP_1464_holds, defaultIP_1465_holds⟩
  · -- clause_q146_a1
    refine ⟨rfl, rfl, rfl, rfl, omega0_non_trivial_agents, rfl, id, id, ⟨rfl, rfl⟩,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial, trivial⟩
  · -- clause_q146_a2
    refine ⟨⟨rfl, omega0_non_trivial_agents⟩, witnessUniverse_non_trivial_domain.2.2,
            rfl, ?_, id, witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
    dsimp only [witnessState]; decide
  · -- clause_q147_a1
    refine ⟨rfl, rfl, rfl, rfl, ?_, rfl, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
    dsimp only [witnessState]; decide
  · -- clause_q147_a2
    refine ⟨rfl, rfl, rfl, rfl, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q147_a3
    refine ⟨⟨omega0_non_trivial_agents, witnessUniverse_non_trivial_domain.2.1, ⟨?_, ?_⟩, rfl⟩,
            rfl, rfl, witnessUniverse_non_trivial_domain.2.1, rfl, rfl, id,
            witnessUniverse_non_trivial_domain.2.1, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
    · simp [witnessUniverse, Ω₀]
    · simp [witnessUniverse, Ω₀]
  · -- clause_q147_a4 (non-bijective: 4 OBJ, 1 SC, 5 RES; RES_5 -> SC_1)
    refine ⟨witnessUniverse_non_trivial_domain.2.1, omega0_non_trivial_agents, rfl,
            ⟨?_, ?_⟩, id, Or.inl rfl, rfl, rfl, rfl,
            trivial, trivial, trivial, trivial, Or.inl ⟨rfl, rfl, rfl, rfl⟩⟩
    · simp [witnessUniverse, Ω₀]
    · simp [witnessUniverse, Ω₀]
  · -- clause_q147_a5
    refine ⟨rfl, rfl, rfl, rfl, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q147_a6
    refine ⟨rfl, rfl, omega0_non_trivial_agents, rfl, rfl, rfl, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q147_a7
    refine ⟨rfl, omega0_non_trivial_agents, rfl, rfl, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q147_a8
    refine ⟨rfl, rfl, omega0_non_trivial_agents, rfl, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q148_a1
    refine ⟨rfl, omega0_non_trivial_agents, rfl, rfl, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q148_a2 (non-bijective: 3 OBJ, 1 SC, 4 RES; RES_4 -> SC_1)
    refine ⟨witnessUniverse_non_trivial_domain.2.2, rfl, rfl, id, id, ⟨rfl, rfl⟩,
            Or.inr (Or.inl rfl), rfl, rfl, rfl,
            trivial, trivial, trivial, Or.inr ⟨rfl, rfl, rfl, rfl⟩⟩
  · -- clause_q148_a3
    refine ⟨?_, rfl, rfl, omega0_non_trivial_agents, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
    dsimp only [witnessState]; decide
  · -- clause_q148_a4
    refine ⟨witnessUniverse_non_trivial_domain.2.1, omega0_non_trivial_agents, rfl,
            rfl, rfl, rfl, rfl, rfl, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q148_a5
    refine ⟨rfl, omega0_non_trivial_agents, witnessUniverse_non_trivial_domain.2.2,
            witnessUniverse_non_trivial_domain.2.1, rfl, ?_, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
    dsimp only [witnessState]; decide
  · -- clause_q148_a6
    refine ⟨witnessUniverse_non_trivial_domain.2.1, omega0_non_trivial_agents, rfl,
            rfl, rfl, rfl, rfl, rfl, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q149_a1
    refine ⟨rfl, omega0_non_trivial_agents, rfl, witnessUniverse_non_trivial_domain.2.1, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q149_a2
    refine ⟨rfl, omega0_non_trivial_agents, rfl, rfl, ?_, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
    dsimp only [witnessState]; decide
  · -- clause_q149_a3
    refine ⟨rfl, omega0_non_trivial_agents, rfl, id, id, ⟨rfl, rfl⟩,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q149_a4 (non-bijective: 3 OBJ, 1 SC, 0 RES; DirectResp OBJ_1..OBJ_3)
    refine ⟨witnessUniverse_non_trivial_domain.2.1, rfl, rfl, rfl, rfl, id,
            Or.inr (Or.inr rfl), rfl, rfl, rfl,
            ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, Or.inr (Or.inr rfl)⟩⟩
  · -- clause_q150_a1
    refine ⟨rfl, rfl, omega0_non_trivial_agents, rfl, witnessUniverse_non_trivial_domain.2.1,
            id, id, ⟨rfl, rfl⟩,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial, trivial⟩
  · -- clause_q150_a2
    refine ⟨rfl, rfl, omega0_non_trivial_agents, rfl, rfl, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q150_a3
    refine ⟨witnessUniverse_non_trivial_domain.2.2, rfl, omega0_non_trivial_agents, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q150_a4
    refine ⟨rfl, rfl, omega0_non_trivial_agents, witnessUniverse_non_trivial_domain.2.1, id,
            witness_not_nonBijectivus (by decide) (by decide) (by decide),
            rfl, rfl, rfl, trivial, trivial, trivial⟩

end FormalSumma.Models.II_II_Q146_Q150_DeTemperantiaModel
