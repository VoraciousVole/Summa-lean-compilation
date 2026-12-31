import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q42_Q46_DePassionibus

/-!
@provenance st_id="I-II.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Ratio", "Natura", "Iustitia", "Possibile"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for cluster I_II_Q42_Q46_DePassionibus (ST I-II, qq. 42-46: 3 OBJ-* objection mutants and 3 MUT-* historical counter-position mutants). For every mutant, proves both refutation under RespondeoBody and counterfeit satisfiability with ¬ RespondeoBody, without importing the Model witness."
-/

namespace FormalSumma.Mutants.I_II_Q42_Q46_DePassionibusMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q42_Q46_DePassionibus
open FormalSumma.Adjudicated.I_II_Q42_Q46_DePassionibus

/-! ## Standalone Base State for Minimal Single-Point Counterfeit Witnesses -/

/--
Standalone base `I_II_Q42_Q46_DePassionibusState` over `Ω₀` used solely to construct minimal
counterfeit witnesses (`Mutant M ∧ ¬ RespondeoBody M`) independently of `I_II_Q42_Q46_DePassionibusModel`.
-/
private def baseState : I_II_Q42_Q46_DePassionibusState where
  ip := defaultIP
  ResJustice := RationalAgentState × RationalAgentState
  LexType := CanonicalThomisticUniverse
  relatioIurisIrae :=
    { ipsaResIusta := fun p => p.1 ≠ p.2
      ratioIuris   := fun u p => p.1 ∈ u.agents ∧ p.2 ∈ u.agents
      species      := fun _ => .iusNaturale
      estAlteritas := fun p => p.1 ≠ p.2 }
  resVindictae := (petrusViator, paulusViator)
  distinctioMalumEtPrivatio :=
    ⟨fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus, fun a b => a ≠ b⟩

  timorObiectumBonumQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .utPrivatioBoniAmati ∨ r = .utCausaPotensNocere }
  timorMalumCulpaeQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .exCausaExtrinsecaInclinante }
  timorTimorisQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .exCausaExtrinsecaUtPassio }
  timorConsiliativusQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .sollicitudoQuaerendiConsilium }
  timorImpeditOpusQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ =>
        r = .defectusInstrumentiCorporalis ∨ r = .perturbatioRationisExExcessu }
  iraPassioGeneralisQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .perConcursumCausarum }
  iraNaturaliorConcupiscentiaQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ =>
        r = .secundumNaturamSpecificamRationalem ∨ r = .secundumComplexionemIndividualem }

  hasDisputatioEdge  := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode  := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts   := fun a => ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_II_q42_a1  := disputatioOf .I_II_q42_a1
  target_q42_a1      := disputatioTarget_Res0
  directResp_q42_a1  := fun o => o = .obj1 ∨ o = .obj2 ∨ o = .obj3
  graph_I_II_q42_a4  := disputatioOf .I_II_q42_a4
  target_q42_a4      := disputatioTarget_I_II_q42_a4
  graph_I_II_q44_a2  := disputatioOf .I_II_q44_a2
  target_q44_a2      := disputatioTarget_Res2_skip1
  directResp_q44_a2  := fun o => o = .obj1
  graph_I_II_q44_a3  := disputatioOf .I_II_q44_a3
  target_q44_a3      := disputatioTarget_Res2_skip2
  directResp_q44_a3  := fun o => o = .obj2
  graph_I_II_q44_a4  := disputatioOf .I_II_q44_a4
  target_q44_a4      := disputatioTarget_Res2_skip1
  directResp_q44_a4  := fun o => o = .obj1
  graph_I_II_q46_a2  := disputatioOf .I_II_q46_a2
  target_q46_a2      := disputatioTarget_Res0
  directResp_q46_a2  := fun o => o = .obj1 ∨ o = .obj2 ∨ o = .obj3

  timorEstFugaAppetitus                        := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  timorPerSeRespicitMalum                      := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  bonumSubHabitudineAdMalumTimetur             := paulusViator.graceAndHabits.sanctifyingGrace = false
  bonumPerSeUtBonumEstObiectumTimoris          := petrusViator = paulusViator

  malumNaturaeEstMalumCorruptivum              := omega0Ontologia.materiaPrima (.homo petrusViator)
  timorExPhantasiaFuturiMali                   := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  malumNaturaeTimeturUtPropinquumCumSpeEvasionis := paulusViator.statusViae = .inVia
  malumRemotumVelInevitabileTimetur            := paulusViator.statusViae = .comprehensorBeatus

  obiectumTimorisExCausaExtrinseca             := petrusViator ≠ paulusViator
  voluntasEstPropriaCausaCulpae                := (stepActus petrusViator false true).graceAndHabits.charity = false
  malumCulpaeProprieTimetur                    := omega0Ontologia.habetPotentiamPass .deusActusPurus

  timorPartimExExtrinsecoPartimSubVoluntate    := Ω₀.agents.length > 1
  timorUtPassioImminensTimetur                 := petrusViator ∈ Ω₀.agents
  timorSubiectusRationiTimetur                 := paulusViator.graceAndHabits.charity = true

  repentinaApparentMaiora                      := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  praemeditatioDiminuitMagnitudinemMali        := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  repentinaAuferuntRemedia                     := paulusViator.graceAndHabits.acquiredJustice = false
  repentinaMinuuntTimorem                      := petrusViator = paulusViator

  diuturnitasAugetMalum                        := paulusViator.statusViae = .inVia
  irremeabiliaApparentPerpetua                 := (stepMors paulusViator .inVia).statusViae = .inVia
  irremeabiliaMagisTimentur                    := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  irremeabiliaMinuuntTimorem                   := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)

  obiectumPassionisEstUtForma                 := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  causaObiectiEstCausaPassionis                := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  amorEstCausaTimorisMaterialisDispositive     := petrusViator.graceAndHabits.charity = true
  timorPraeceditOmnemAmorem                    := paulusViator.graceAndHabits.sanctifyingGrace = true

  defectusPotentiaePerSeCausaMaterialisTimoris := omega0Ontologia.materiaPrima (.homo paulusViator)
  defectusTimorisCumMensura                    := petrusViator.graceAndHabits.acquiredJustice = true
  virtusEtRoburPerSeCausaEfficiensTimoris      := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  defectusAgentisPerAccidensCausaTimoris       := CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  defectusAgentisPerSeCausaTimoris             := petrusViator = paulusViator

  motusAppetitivusFormaleTransmutatioMateriale :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator) ∧ omega0Ontologia.materiaPrima (.homo petrusViator)
  timorCausatContractionemAppetitus            := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  contractioCorporalisProportionaturAppetitivae := omega0Ontologia.materiaPrima (.homo paulusViator)
  timorCausatDilatationem                      := omega0Ontologia.gradus .habitusQualitasInhaerens = .substantiaCompositaRationalis

  passioMagnificatVelMinuitApparens            := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  passioImpeditBeneConsiliari                  := paulusViator.graceAndHabits.acquiredJustice = false

  contractioFrigidatExteriora                  := omega0Ontologia.materiaPrima (.homo petrusViator)
  tremorExDefectuVirtutisMotivis               := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  timorStabilitMembraExteriora                 := petrusViator = paulusViator

  animaPrimumMovensMembraInstrumenta           := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  timorModeratusAdiuvatSollicitudine           := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  timorSemperAdiuvatSineImpedimento            := paulusViator.graceAndHabits.charity = true

  contrariaMaximeDistant                       := petrusViator ≠ paulusViator
  timorRefugitVictusAudaciaAggrediturVincens   := Ω₀.agents.length > 1
  audaciaEstContrariaTimori                    := GradusEntis.actusPurusDeus ≠ GradusEntis.accidensInhaerens
  audaciaNonOpponiturTimori                    := petrusViator = paulusViator

  motusPerAccidensSequiturMotumPerSe           := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  audaciaSequiturSpem                          := petrusViator.statusViae = .inVia
  desperatioSequiturTimorem                    := paulusViator.graceAndHabits.sanctifyingGrace = false
  audaciaPerSePraeceditSpem                    := omega0Ontologia.habetPotentiamPass .deusActusPurus

  causaAudaciaeExcitandoSpemVelTollendoTimorem := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  existimatioPossibilitatisVictoriaeCausatAudaciam := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  defectusSineSpeCausatAudaciam                := petrusViator = paulusViator

  apprehensioSensitivaInstantaneaNonCollativa  := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta
  ratioDiscutitDifficultates                   := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  audacesPromptioresInPrincipioQuamInPericulo  := paulusViator ∈ Ω₀.agents
  fortesPerseverantPropterBonumVirtutis        := petrusViator.graceAndHabits.acquiredJustice = true
  audacesPerseverantMagisQuamFortes            := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCompositaRationalis

  iraEstPassioSpecialisPerPraedicationem       := omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens
  iraNonEstCausaAliarumPassionum               := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  iraRequiritTristitiamDesideriumEtSpemVindictae := paulusViator.statusViae = .inVia

  apprehensioComplexaFundatIram                := omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  iraRespicitVindictamUtBonum                  := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  iraRespicitNocentemUtMalum                   := (stepActus petrusViator false true).graceAndHabits.charity = false
  iraSemperRespicitDuoObiecta                  := Ω₀.agents.length > 1
  iraRespicitTantumUnumObiectum                := petrusViator = paulusViator

  irascibilisRespicitBonumEtMalumArduum        := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  obiectaIraeHabentArduitatem                  := petrusViator ≠ paulusViator
  iraEstInIrascibili                           := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta
  iraEstInConcupiscibili                       := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCompositaRationalis

  vindictaImportatCollationemPoenaeAdNocumentum := petrusViator.graceAndHabits.acquiredJustice = true
  collatioEstActusRationis                     := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  iraRequiritActumRationis                     := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  iraFitSineOmniActuRationis                   := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)

  concupiscentiaNaturaliorExObiectoEtGenereAnimali := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta
  iraNaturaliorExSpecieRationali               := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  iraNaturaliorExComplexioneIndividuali        := omega0Ontologia.materiaPrima (.homo paulusViator)
  concupiscentiaNaturaliorSecundumRationemSpecificam := petrusViator = paulusViator

  iraEtOdiumIdemObiectumMateriale              := petrusViator ≠ paulusViator
  iraAppetitMalumSubRationeIustiVindicativi    := petrusViator.graceAndHabits.acquiredJustice = true
  odiumAppetitMalumUtMalumSimpliciter          := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  odiumEstGraviusIra                           := (stepActus petrusViator false true).graceAndHabits.charity = false
  iraEstGraviorOdio                            := paulusViator.graceAndHabits.charity = true

  vindictaEstActusIustitiaeNocumentumIniustitiae := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  iraSolumAdIllosAdQuosEstIustitiaVelIniustitia := petrusViator ≠ paulusViator
  iraEstAdIndifferentesSineOmniRationeIuris    := petrusViator = paulusViator

  speciesIraeSecundumAugmentumAssignantur      := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  speciesIraeTres                              := fun _ => petrusViator.statusViae = .inVia
  speciesIraeSuntTantumDuae                    := paulusViator.graceAndHabits.sanctifyingGrace = true

/-! ## Objection Mutants (`OBJ-*`) -/

/--
`OBJ_BonumPerSeObiectumTimoris` (`ST I-II, q. 42, a. 1, obj. 1-2`):
Collapses the *simpliciter* vs. *secundum quid* qualification on fear's relation to good,
claiming that good *simpliciter* and *per se* as good is the proper object of fear.
-/
def OBJ_BonumPerSeObiectumTimoris (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.timorObiectumBonumQual.simpliciter () ∧ M.bonumPerSeUtBonumEstObiectumTimoris

theorem OBJ_BonumPerSeObiectumTimoris_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_BonumPerSeObiectumTimoris M := by
  intro M hB hMut
  exact (thm_I_II_q42_a1 M hB).2.2.2.2.1.1 hMut.1

theorem OBJ_BonumPerSeObiectumTimoris_counterfeit_sat :
    ∃ M_counter, OBJ_BonumPerSeObiectumTimoris M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q42_Q46_DePassionibusState :=
    { baseState with
      timorObiectumBonumQual :=
        { baseState.timorObiectumBonumQual with
          simpliciter := fun _ => omega0Ontologia.habetPotentiamPass (.homo petrusViator) }
      bonumPerSeUtBonumEstObiectumTimoris := petrusViator.statusViae = .inVia }
  have hMut : OBJ_BonumPerSeObiectumTimoris M_counter :=
    ⟨fun h => EntitasUniversi.noConfusion h, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_BonumPerSeObiectumTimoris_refuted M_counter hB hMut

/--
`OBJ_TimorConsiliativusSimpliciter` (`ST I-II, q. 44, a. 2, obj. 1-2`):
Claims that fear makes men able to take good counsel *simpliciter* without impeding
evaluative judgment.
-/
def OBJ_TimorConsiliativusSimpliciter (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.timorConsiliativusQual.simpliciter () ∧ ¬ M.passioImpeditBeneConsiliari

theorem OBJ_TimorConsiliativusSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_TimorConsiliativusSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q44_a2 M hB).2.2.1.1 hMut.1

theorem OBJ_TimorConsiliativusSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_TimorConsiliativusSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q42_Q46_DePassionibusState :=
    { baseState with
      timorConsiliativusQual :=
        { baseState.timorConsiliativusQual with
          simpliciter := fun _ => petrusViator.graceAndHabits.synderesis = true }
      passioImpeditBeneConsiliari := paulusViator.graceAndHabits.sanctifyingGrace = true }
  have hMut : OBJ_TimorConsiliativusSimpliciter M_counter := ⟨rfl, fun h => Bool.noConfusion h⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_TimorConsiliativusSimpliciter_refuted M_counter hB hMut

/--
`OBJ_IraTantumUnumObiectumEtSineRatione` (`ST I-II, q. 46, a. 2, obj. 1` & `q. 46, a. 4, obj. 1-2`):
Claims that anger regards only a single object and arises entirely without an act of reason.
-/
def OBJ_IraTantumUnumObiectumEtSineRatione (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.iraRespicitTantumUnumObiectum ∧ M.iraFitSineOmniActuRationis

theorem OBJ_IraTantumUnumObiectumEtSineRatione_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_IraTantumUnumObiectumEtSineRatione M := by
  intro M hB hMut
  exact (thm_I_II_q46_a2 M hB).2.2.2.2.1 hMut.1

theorem OBJ_IraTantumUnumObiectumEtSineRatione_counterfeit_sat :
    ∃ M_counter, OBJ_IraTantumUnumObiectumEtSineRatione M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q42_Q46_DePassionibusState :=
    { baseState with
      iraRespicitTantumUnumObiectum :=
        omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta
      iraFitSineOmniActuRationis :=
        omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens }
  have hMut : OBJ_IraTantumUnumObiectumEtSineRatione M_counter := ⟨rfl, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_IraTantumUnumObiectumEtSineRatione_refuted M_counter hB hMut

/-! ## Historical Counter-Position Mutants (`MUT-*`) -/

/--
`MUT_FatalisticTimorSineSpeEtAudaciaIrrationalis` (`ST I-II, q. 42, a. 2`, `q. 45, a. 3-4`):
Claims that remote or inevitable evils are feared, that defect without hope causes daring,
and that merely daring impulses persevere more steadfastly than rational fortitude.
-/
def MUT_FatalisticTimorSineSpeEtAudaciaIrrationalis
    (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.malumRemotumVelInevitabileTimetur ∧
  M.defectusSineSpeCausatAudaciam ∧
  M.audacesPerseverantMagisQuamFortes

theorem MUT_FatalisticTimorSineSpeEtAudaciaIrrationalis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_FatalisticTimorSineSpeEtAudaciaIrrationalis M := by
  intro M hB hMut
  exact (thm_I_II_q42_a2 M hB).2.2.2.1 hMut.1

theorem MUT_FatalisticTimorSineSpeEtAudaciaIrrationalis_counterfeit_sat :
    ∃ M_counter, MUT_FatalisticTimorSineSpeEtAudaciaIrrationalis M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q42_Q46_DePassionibusState :=
    { baseState with
      malumRemotumVelInevitabileTimetur := paulusViator.statusViae = .inVia
      defectusSineSpeCausatAudaciam :=
        omega0Ontologia.habetPotentiamPass (.homo petrusViator)
      audacesPerseverantMagisQuamFortes :=
        (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true }
  have hMut : MUT_FatalisticTimorSineSpeEtAudaciaIrrationalis M_counter :=
    ⟨rfl, fun h => EntitasUniversi.noConfusion h, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_FatalisticTimorSineSpeEtAudaciaIrrationalis_refuted M_counter hB hMut

/--
`MUT_IraGraviorOdioContraIP0425` (`ST I-II, q. 46, a. 6` & `IP-0425`):
Rejects `IP-0425`, denies that hatred is graver than anger, and asserts that anger
(seeking evil *sub ratione iusti vindicativi*) is graver than hatred.
-/
def MUT_IraGraviorOdioContraIP0425 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  ¬ M.ip.ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia ∧
  ¬ M.odiumEstGraviusIra ∧
  M.iraEstGraviorOdio

theorem MUT_IraGraviorOdioContraIP0425_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_IraGraviorOdioContraIP0425 M := by
  intro M hB hMut
  exact hMut.1 hB.1.2.2.2.2

theorem MUT_IraGraviorOdioContraIP0425_counterfeit_sat :
    ∃ M_counter, MUT_IraGraviorOdioContraIP0425 M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q42_Q46_DePassionibusState :=
    { baseState with
      ip :=
        { defaultIP with
          ip_0425_ira_concursus_obiectum_duplex_ratio_et_iustitia := petrusViator = paulusViator
          bridge_ip_0425_ira_et_iustitia := fun h => absurd h omega0_non_trivial_agents }
      odiumEstGraviusIra := paulusViator.graceAndHabits.charity = true
      iraEstGraviorOdio := petrusViator.graceAndHabits.charity = true }
  have hMut : MUT_IraGraviorOdioContraIP0425 M_counter :=
    ⟨omega0_non_trivial_agents, fun h => Bool.noConfusion h, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_IraGraviorOdioContraIP0425_refuted M_counter hB hMut

/--
`MUT_BijectiveDisputatioCollapseQ42A4` (Dialectical flattening):
Flattens the non-bijective *Disputatio* structure of `I-II.q42.a4`
(`2 OBJ, 2 SC, 3 RES`, where `RES_3 -> SC_1` *qualifiedSedContra*) into a bijective signature.
-/
def MUT_BijectiveDisputatioCollapseQ42A4 (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  M.graph_I_II_q42_a4.bijective = true

theorem MUT_BijectiveDisputatioCollapseQ42A4_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_BijectiveDisputatioCollapseQ42A4 M := by
  intro M hB hMut
  have hF := (thm_I_II_q42_a4 M hB).2.2.2.2.1
  rw [hMut] at hF
  cases hF

theorem MUT_BijectiveDisputatioCollapseQ42A4_counterfeit_sat :
    ∃ M_counter, MUT_BijectiveDisputatioCollapseQ42A4 M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q42_Q46_DePassionibusState :=
    { baseState with
      graph_I_II_q42_a4 := { disputatioOf .I_II_q42_a4 with bijective := true } }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact MUT_BijectiveDisputatioCollapseQ42A4_refuted M_counter hB rfl

/--
`MUT_Q44A3_GalenicCoolingDeniedUnderElementalPhysics` (`ST I-II, q. 44, a. 3` & `IP-PHYS-0421`):
Asserts 13th-century elemental physics (`elementaQuattuorLocusNat`) while denying that
contraction chills outer bodily members (`contractioFrigidatExteriora`).
-/
def MUT_Q44A3_GalenicCoolingDeniedUnderElementalPhysics
    (M : I_II_Q42_Q46_DePassionibusState) : Prop :=
  @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
  ¬ M.contractioFrigidatExteriora

theorem MUT_Q44A3_GalenicCoolingDeniedUnderElementalPhysics_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q44A3_GalenicCoolingDeniedUnderElementalPhysics M := by
  intro M hB hMut
  exact hMut.2 ((thm_I_II_q44_a3 M hB).1 AristotelianPtolemaicCosmology hMut.1)

theorem MUT_Q44A3_GalenicCoolingDeniedUnderElementalPhysics_counterfeit_sat :
    ∃ M_counter, MUT_Q44A3_GalenicCoolingDeniedUnderElementalPhysics M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q42_Q46_DePassionibusState :=
    { baseState with contractioFrigidatExteriora := paulusViator.graceAndHabits.charity = true }
  have hMut : MUT_Q44A3_GalenicCoolingDeniedUnderElementalPhysics M_counter :=
    ⟨trivial, fun h => Bool.noConfusion h⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_Q44A3_GalenicCoolingDeniedUnderElementalPhysics_refuted M_counter hB hMut

end FormalSumma.Mutants.I_II_Q42_Q46_DePassionibusMutants
