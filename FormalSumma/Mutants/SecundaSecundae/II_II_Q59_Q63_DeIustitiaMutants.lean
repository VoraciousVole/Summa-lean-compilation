import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q59_Q63_DeIustitia

/-!
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "BonumCommune", "Ius", "IusNaturale", "IusPositivum", "Lex", "IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Simpliciter", "Voluntarium", "Virtus", "Habitus"]
@english_summary "Adversarial mutant suite for ST II-II qq. 59-63 (De Iustitia) proving refutation under RespondeoBody and counterfeit satisfiability over Ω₀-grounded counter-states for six distinct objections and historical counter-positions (without importing the Model file)."
-/

namespace FormalSumma.Mutants.II_II_Q59_Q63_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q59_Q63_DeIustitia
open FormalSumma.Adjudicated.II_II_Q59_Q63_DeIustitia

/-! ### Self-Contained Counter-State Skeleton (No Model Import) -/

private def counterFactPos : Prop := petrusViator ≠ paulusViator
private def counterFactNeg : Prop := petrusViator = paulusViator

private def counterIP : ImplicitPremisesII_II_Q59_Q63_DeIustitia where
  ip0591_illegalitas_bonum_commune          := ratioLegalis ≠ ratioParticularis
  ip0592_volenti_non_fit_iniuria            := counterFactPos
  ip0593_epikeia_defectus_legis_universalis := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  ip0594_commensurabilitas_medii_rei        := petrusViator.graceAndHabits.synderesis = true
  ip0595_restitutio_dominium_salus          := paulusViator.statusViae = .inVia
  bridge_ip0591_illegalitas                 := fun _ => ⟨⟨fun _ _ => True, fun a b => a ≠ b⟩, by decide⟩
  bridge_ip0592_volenti                     := fun _ =>
    ⟨by decide, ⟨⟨fun _ => False, fun c _ => c = CausalitasModus.perAccidens⟩, id, rfl⟩⟩
  bridge_ip0593_epikeia                     := fun _ => ⟨by decide, by decide⟩
  bridge_ip0594_commensurabilitas           := fun _ => by decide
  bridge_ip0595_restitutio                  := fun _ =>
    ⟨fun O _ h => O.supp_impl_poss _ h,
     ⟨{ necessariumAbsolute := fun _ => False
        necessariumExSuppositione := fun p => p
        conveniens := fun p => p
        possibile := fun p => p
        abs_impl_supp := fun _ h => False.elim h
        supp_impl_poss := fun _ h => h
        conv_impl_poss := fun _ h => h }, True, trivial, id⟩⟩

private def counterOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ counterFactNeg
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h.1
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

private def counterLexHumana : Lex Ratio where
  estOrdinatioRationis := counterFactPos
  adBonumCommune       := petrusViator.graceAndHabits.acquiredJustice = true
  aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
  promulgatio          := paulusViator.statusViae = .inVia
  praecipit            := fun r => r = ratioLegalis

private def counterDistRatio : DistinctioReEtRatione Ratio where
  idemRe           := fun _ _ => counterFactPos
  differensRatione := fun r₁ r₂ => r₁ ≠ r₂

private def counterRelatioIuris : RelatioIurisEtLegis Ratio Ratio where
  ipsaResIusta := fun r => r = ratioParticularis
  ratioIuris   := fun l r => l = ratioLegalis ∧ r = ratioParticularis
  species      := fun _ => .iusNaturale
  estAlteritas := fun _ => counterFactPos

private def counterBase : II_II_Q59_Q63_DeIustitiaState where
  ip := counterIP
  ordoModalis             := counterOrdoModalis
  lexHumana               := counterLexHumana
  distRatioIniustitiae    := counterDistRatio
  relatioIurisLegis       := counterRelatioIuris
  derivatioLegisHumanae   := .conclusioExPrincipiis
  genusActusIudicii       := .actusHumanus
  genusActusIniustitiae   := .actusHumanus
  causalitasExHabitu      := .perSe
  causalitasSineHabitu    := .perAccidens
  mediumCommutativae      := .mediumRei
  mediumDistributivae     := .mediumRei
  proportionalitasComm    := .arithmetica
  proportionalitasDist    := .geometrica
  qualIniusteAgere        := ⟨fun r => r = ratioParticularis, fun _ _ => counterFactPos⟩
  qualPatiVolens          := ⟨fun _ => counterFactNeg, fun _ _ => counterFactPos⟩
  qualIniustitiaMortale   := ⟨fun r => r = ratioParticularis, fun _ _ => counterFactPos⟩
  qualContrapassum        := ⟨fun _ => counterFactNeg, fun _ _ => counterFactPos⟩
  qualRestitutioImmediata := ⟨fun r => r = ratioParticularis, fun _ _ => counterFactPos⟩

  q59_a1_iniustitiaEstVitiumAdAlterum                := counterFactPos
  q59_a1_iniustitiaParticularisEstVitiumSpeciale     := counterFactPos
  q59_a1_iniustitiaLegalisEstVitiumGenerale          := counterFactPos
  q59_a1_iniustitiaLegalisContemnitBonumCommune      := counterFactPos
  q59_a1_iniustitiaTantumGenerale                    := counterFactNeg
  q59_a1_modusParticularis                           := .vitiumSpeciale
  q59_a1_modusLegalis                                := .vitiumGenerale
  q59_a2_voluntariumExElectioneEtHabituEstIniustusSimp := counterFactPos
  q59_a2_sineElectioneVelHabituEstIniustusPerAccidens  := counterFactPos
  q59_a2_omnisQuiAgitIniustumHabetHabitum              := counterFactNeg
  q59_a3_nemoPatiturIniustumVolensSimpliciter        := counterFactPos
  q59_a3_patiNocumentumVolensEstPerAccidens          := counterFactPos
  q59_a3_patiIniustumContraVoluntatem                := counterFactPos
  q59_a3_aliquisPatiturIniustumVolensSimpliciter     := counterFactNeg
  q59_a4_iniustitiaExGenereEstPeccatumMortale        := counterFactPos
  q59_a4_iniustitiaOpponiturCaritatiEtAequalitati    := counterFactPos
  q59_a4_parvitasMateriaeRedditVeniale               := counterFactPos
  q59_a4_imperfectioActusRedditVeniale               := counterFactPos
  q59_a4_omnisIniustitiaSemperActuMortale            := counterFactNeg

  q60_a1_iudiciumEstActusRationis                    := counterFactPos
  q60_a1_iudiciumDeterminatIus                       := counterFactPos
  q60_a1_iudiciumRectumExInclinationeIustitiae       := counterFactPos
  q60_a1_iudiciumPropriePertinetAdIustitiam          := counterFactPos
  q60_a2_iudiciumLicitumExTribusCondicionibus        := counterFactPos
  q60_a2_defectusInclinationisFacitIniquum           := counterFactPos
  q60_a2_defectusAuctoritatisFacitUsurpatum          := counterFactPos
  q60_a2_defectusPrudentiaeFacitTemerarium           := counterFactPos
  q60_a2_statusDefectusInclinationis                 := .iudiciumIniquum
  q60_a2_statusDefectusAuctoritatis                  := .iudiciumUsurpatum
  q60_a2_statusDefectusPrudentiae                    := .iudiciumTemerarium
  q60_a2_iudicareSemperIllicitum                     := counterFactNeg
  q60_a3_iudiciumExSuspicioneEstTemerarium           := counterFactPos
  q60_a3_iudiciumExSuspicioneEstIllicitumEtIniustum  := counterFactPos
  q60_a3_iudiciumRectumExigitIndiciaCerta            := counterFactPos
  q60_a3_statusSuspicionis                           := .iudiciumTemerarium
  q60_a4_dubiaInMelioremPartemInterpretanda          := counterFactPos
  q60_a4_sineIndiciisContrariisLaeditFamam           := counterFactPos
  q60_a4_cautioPracticaNonEstIudiciumDefinitivum     := counterFactPos
  q60_a5_secundumLegemScriptamIustamIudicandum       := counterFactPos
  q60_a5_contraIusNaturaleNonEstLexVera              := counterFactPos
  q60_a5_epikeiaInDefectuLegisUniversalis            := counterFactPos
  q60_a5_semperSecundumLitteramEtiamContraIus        := counterFactNeg
  q60_a6_iudiciumUsurpatumEstPerversum               := counterFactPos
  q60_a6_iudiciumUsurpatumCarensAuctoritatePublica   := counterFactPos
  q60_a6_iudiciumUsurpatumNonObligatEtEstIniustum    := counterFactPos
  q60_a6_etiamMaterialiterVerumEstIllicitum          := counterFactPos

  q61_a1_duaeSpeciesIustitiaeParticularis            := counterFactPos
  q61_a1_commutativaOrdinatPartemAdPartem            := counterFactPos
  q61_a1_distributivaOrdinatTotumAdPartem            := counterFactPos
  q61_a1_speciesCommutativa                          := .iustitiaCommutativa
  q61_a1_speciesDistributiva                         := .iustitiaDistributiva
  q61_a2_commutativaAequalitasArithmetica            := counterFactPos
  q61_a2_distributivaAequalitasGeometrica            := counterFactPos
  q61_a2_utraqueObservatMediumRei                    := counterFactPos
  q61_a3_materiaRemotaCommunisResPersonaeActus       := counterFactPos
  q61_a3_materiaProximaCommutativaVoluntariaEtInvol  := counterFactPos
  q61_a3_materiaProximaDistributivaBonaCommunia      := counterFactPos
  q61_a3_materiaProximaEademOmnino                   := counterFactNeg
  q61_a4_iustumNonEstSimpliciterContrapassum         := counterFactPos
  q61_a4_contrapassumNonHabetLocumInDistributiva     := counterFactPos
  q61_a4_contrapassumAequivalensInCommutativaSecQuid := counterFactPos
  q61_a4_iustumEstSimpliciterContrapassum            := counterFactNeg

  q62_a1_restitutioEstActusCommutativae              := counterFactPos
  q62_a1_restitutioReinstauratAequalitatemRei        := counterFactPos
  q62_a1_restitutioEstActusDistributivae             := counterFactNeg
  q62_a1_actusPertinetAd                             := .iustitiaCommutativa
  q62_a2_restitutioNecessariaAdSalutemExSuppositione := counterFactPos
  q62_a2_remissioDominiTollitNecessitatem            := counterFactPos
  q62_a2_inImpossibilitateSufficitVotumRestituendi   := counterFactPos
  q62_a2_restitutioNecessariaAbsolute                := counterFactNeg
  q62_a3_restitutioSimplexSufficitIustitiae          := counterFactPos
  q62_a3_restitutioMultiplicataEstPoenaIudicialis    := counterFactPos
  q62_a3_multiplicatumSemperDebeturSineSententia     := counterFactNeg
  q62_a3_modusRestitutionisDebitae                   := .restitutioSimplex
  q62_a3_modusPoenaeIudicialis                       := .restitutioMultiplicataPoenalis
  q62_a4_teneturQuiCausavitDamnumSineAcceptione      := counterFactPos
  q62_a4_compensatioAequivalensExDamno               := counterFactPos
  q62_a4_sineAcceptioneEtSineDamnoNonTenetur         := counterFactPos
  q62_a4_modusCompensationis                         := .compensatioAequivalens
  q62_a5_regulariterReddendumVeroDomino              := counterFactPos
  q62_a5_inPericuloGraviRetinendumVelPiiUsus         := counterFactPos
  q62_a6_ablatorEtPossessorTenenturRestituere        := counterFactPos
  q62_a6_obligatioRationeReiVelAcceptionisIniustae   := counterFactPos
  q62_a7_cooperatioPositivaObligat                   := fun _ => counterFactPos
  q62_a7_cooperatioNegativaExOfficioObligat          := fun _ => counterFactPos
  q62_a7_solaOmissioSineOfficioNonObligat            := counterFactPos
  q62_a7_obligatioCooperatorisEstSubsidiaria         := counterFactPos
  q62_a7_plenaRestitutioUniusLiberatAlios            := counterFactPos
  q62_a8_restitutioDebeturStatim                     := counterFactPos
  q62_a8_excusaturDilatioPerCondiciones              := fun _ => counterFactPos
  q62_a8_dilatioIniustaAggravatDamnum                := counterFactPos

  q63_a1_acceptioPersonarumEstPeccatum               := counterFactPos
  q63_a1_opponiturIustitiaeDistributivae             := counterFactPos
  q63_a1_exCondicioneIrrelevanti                     := counterFactPos
  q63_a1_liberalitasExPropriisNonEstAcceptio         := counterFactPos
  q63_a1_causaAcceptionis                            := .condicioIrrelevans
  q63_a2_inSpiritualibusLocumHabetAcceptio           := counterFactPos
  q63_a2_praeferreMinusDignumEstPeccatum             := counterFactPos
  q63_a2_sacramentaIdoneoEtGratiaNonSuntAcceptio     := counterFactPos
  q63_a2_speciesBoni                                 := .bonumSpirituale
  q63_a3_honorRationeVirtutisAutOfficiiNonEstAcceptio := counterFactPos
  q63_a3_honorExCondicioneExtrinsecaEstAcceptio       := counterFactPos
  q63_a3_speciesBoni                                  := .honor
  q63_a3_causaDebitaHonoris                           := .virtusEtOfficium
  q63_a4_inIudiciisLocumHabetAcceptio                := counterFactPos
  q63_a4_praeterMeritaCausaeEstPeccatum              := counterFactPos
  q63_a4_corrompitDistributivamEtCommutativam        := counterFactPos
  q63_a4_sententiaAcceptaEstIniquaEtPerversa         := counterFactPos
  q63_a4_speciesBoni                                 := .sententiaIudicialis
  q63_a4_statusSententiae                            := .iudiciumIniquum

  sampleToken           := ratioParticularis
  sampleLexToken        := ratioLegalis
  estVoluntarium        := fun r => r = ratioParticularis
  deficitInCasu         := fun l r => l = ratioLegalis ∧ r = ratioParticularis
  estCommutatio         := fun r => r = ratioParticularis
  estDistributio        := fun r => r = ratioLegalis
  aequalitasArithmetica := fun r => r = ratioParticularis
  aequalitasGeometrica  := fun r => r = ratioLegalis
  mediumOf              := fun _ => .mediumRei
  ablatumRetentum       := fun r => r = ratioParticularis
  nonRemissum           := fun r => r = ratioParticularis
  restitutioAdSalutem   := fun r => r = ratioParticularis

  numObiectiones            := fun _ => 0
  numSedContra              := fun _ => 0
  numResponsiones           := fun _ => 0
  resolvit                  := fun _ _ _ _ => counterFactNeg
  directeResponsus          := fun _ _ => counterFactNeg
  estArticulusNonBijectivus := fun _ => counterFactNeg
  sedContraValida           := fun _ => counterFactNeg
  respondeoValida           := fun _ => counterFactNeg
  obiectioRefutata          := fun _ _ => counterFactNeg
  concessumSecundumQuid     := fun _ _ => counterFactNeg

/-! ### Mutant 1: `OBJ_q59_a1_iniustitiaTantumGenerale` -/

/-- Objection (`ST II-II, q. 59, a. 1`): injustice is solely a general vice, denying particular injustice. -/
def OBJ_q59_a1_iniustitiaTantumGenerale (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.q59_a1_iniustitiaTantumGenerale

theorem OBJ_q59_a1_iniustitiaTantumGenerale_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q59_a1_iniustitiaTantumGenerale M := by
  intro M hB hMut
  exact (thm_II_II_q59_a1 M hB).2.2.2.2.2.1 hMut

theorem OBJ_q59_a1_iniustitiaTantumGenerale_counterfeit_sat :
    ∃ M_counter, OBJ_q59_a1_iniustitiaTantumGenerale M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : II_II_Q59_Q63_DeIustitiaState :=
    { counterBase with q59_a1_iniustitiaTantumGenerale := counterFactPos }
  have hMut : OBJ_q59_a1_iniustitiaTantumGenerale M_c := omega0_non_trivial_agents
  exact ⟨M_c, hMut, fun hB => OBJ_q59_a1_iniustitiaTantumGenerale_refuted M_c hB hMut⟩

/-! ### Mutant 2: `OBJ_q59_a3_volensPatiturIniustum` -/

/-- Objection (`ST II-II, q. 59, a. 3`): denies *volenti non fit iniuria*, asserting willing injustice *simpliciter*. -/
def OBJ_q59_a3_volensPatiturIniustum (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.q59_a3_aliquisPatiturIniustumVolensSimpliciter

theorem OBJ_q59_a3_volensPatiturIniustum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q59_a3_volensPatiturIniustum M := by
  intro M hB hMut
  exact (thm_II_II_q59_a3 M hB).2.2.2.2.1 hMut

theorem OBJ_q59_a3_volensPatiturIniustum_counterfeit_sat :
    ∃ M_counter, OBJ_q59_a3_volensPatiturIniustum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : II_II_Q59_Q63_DeIustitiaState :=
    { counterBase with q59_a3_aliquisPatiturIniustumVolensSimpliciter := counterFactPos }
  have hMut : OBJ_q59_a3_volensPatiturIniustum M_c := omega0_non_trivial_agents
  exact ⟨M_c, hMut, fun hB => OBJ_q59_a3_volensPatiturIniustum_refuted M_c hB hMut⟩

/-! ### Mutant 3: `MUT_q60_a5_legalismStrictLetter` -/

/-- Counter-position (`ST II-II, q. 60, a. 5`): rigid legalism rejecting *epikeia* and natural right. -/
def MUT_q60_a5_legalismStrictLetter (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.q60_a5_semperSecundumLitteramEtiamContraIus

theorem MUT_q60_a5_legalismStrictLetter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q60_a5_legalismStrictLetter M := by
  intro M hB hMut
  exact (thm_II_II_q60_a5 M hB).2.2.2.2.2.1 hMut

theorem MUT_q60_a5_legalismStrictLetter_counterfeit_sat :
    ∃ M_counter, MUT_q60_a5_legalismStrictLetter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : II_II_Q59_Q63_DeIustitiaState :=
    { counterBase with q60_a5_semperSecundumLitteramEtiamContraIus := counterFactPos }
  have hMut : MUT_q60_a5_legalismStrictLetter M_c := omega0_non_trivial_agents
  exact ⟨M_c, hMut, fun hB => MUT_q60_a5_legalismStrictLetter_refuted M_c hB hMut⟩

/-! ### Mutant 4: `MUT_q61_a4_pythagoreanContrapassum` -/

/-- Historical counter-position (`ST II-II, q. 61, a. 4`): Pythagorean identification of the just with retaliation *simpliciter*. -/
def MUT_q61_a4_pythagoreanContrapassum (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.q61_a4_iustumEstSimpliciterContrapassum

theorem MUT_q61_a4_pythagoreanContrapassum_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q61_a4_pythagoreanContrapassum M := by
  intro M hB hMut
  exact (thm_II_II_q61_a4 M hB).2.2.2.2.1 hMut

theorem MUT_q61_a4_pythagoreanContrapassum_counterfeit_sat :
    ∃ M_counter, MUT_q61_a4_pythagoreanContrapassum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : II_II_Q59_Q63_DeIustitiaState :=
    { counterBase with q61_a4_iustumEstSimpliciterContrapassum := counterFactPos }
  have hMut : MUT_q61_a4_pythagoreanContrapassum M_c := omega0_non_trivial_agents
  exact ⟨M_c, hMut, fun hB => MUT_q61_a4_pythagoreanContrapassum_refuted M_c hB hMut⟩

/-! ### Mutant 5: `MUT_q62_a1_restitutioDistributiva` -/

/-- Counter-position (`ST II-II, q. 62, a. 1`): assigns restitution to distributive rather than commutative justice. -/
def MUT_q62_a1_restitutioDistributiva (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.q62_a1_restitutioEstActusDistributivae

theorem MUT_q62_a1_restitutioDistributiva_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q62_a1_restitutioDistributiva M := by
  intro M hB hMut
  exact (thm_II_II_q62_a1 M hB).2.2.2.1 hMut

theorem MUT_q62_a1_restitutioDistributiva_counterfeit_sat :
    ∃ M_counter, MUT_q62_a1_restitutioDistributiva M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : II_II_Q59_Q63_DeIustitiaState :=
    { counterBase with
      q62_a1_restitutioEstActusDistributivae := counterFactPos
      q62_a1_actusPertinetAd := .iustitiaDistributiva }
  have hMut : MUT_q62_a1_restitutioDistributiva M_c := omega0_non_trivial_agents
  exact ⟨M_c, hMut, fun hB => MUT_q62_a1_restitutioDistributiva_refuted M_c hB hMut⟩

/-! ### Mutant 6: `OBJ_q62_a2_restitutioNecessariaAbsolute` -/

/-- Objection (`ST II-II, q. 62, a. 2`): collapses suppositional necessity of restitution into absolute necessity. -/
def OBJ_q62_a2_restitutioNecessariaAbsolute (M : II_II_Q59_Q63_DeIustitiaState) : Prop :=
  M.q62_a2_restitutioNecessariaAbsolute

theorem OBJ_q62_a2_restitutioNecessariaAbsolute_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q62_a2_restitutioNecessariaAbsolute M := by
  intro M hB hMut
  exact (thm_II_II_q62_a2 M hB).2.2.2.2.1 hMut

theorem OBJ_q62_a2_restitutioNecessariaAbsolute_counterfeit_sat :
    ∃ M_counter, OBJ_q62_a2_restitutioNecessariaAbsolute M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : II_II_Q59_Q63_DeIustitiaState :=
    { counterBase with q62_a2_restitutioNecessariaAbsolute := counterFactPos }
  have hMut : OBJ_q62_a2_restitutioNecessariaAbsolute M_c := omega0_non_trivial_agents
  exact ⟨M_c, hMut, fun hB => OBJ_q62_a2_restitutioNecessariaAbsolute_refuted M_c hB hMut⟩

end FormalSumma.Mutants.II_II_Q59_Q63_DeIustitiaMutants
