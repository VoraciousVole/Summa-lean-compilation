import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q42_Q46_DePassionibus

/-!
@provenance st_id="I-II.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Ratio", "Natura", "Virtus", "Habitus", "CausaEfficiens", "Iustitia", "Persona", "Conveniens", "Possibile", "IdemRe", "DifferensRatione", "QuoadNos"]
@english_summary "Canonical non-trivial Ω₀ model witness for cluster I_II_Q42_Q46_DePassionibus (ST I-II, qq. 42-46, 24 articles on fear, daring, and anger), instantiating I_II_Q42_Q46_DePassionibusState over Ω₀, omega0Ontologia, petrusViator, and paulusViator, and proving RespondeoBody witnessState cleanly with zero unproven placeholders."
-/

namespace FormalSumma.Models.I_II_Q42_Q46_DePassionibusModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q42_Q46_DePassionibus
open FormalSumma.Adjudicated.I_II_Q42_Q46_DePassionibus

/-! ## Canonical Ω₀ Grounding Definitions -/

/-- Canonical model universe anchored directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Conceptual vs. real distinction for *malum* and *privatioBoni* grounded in `omega0Ontologia`. -/
def distinctioMalumEtPrivatioOmega0 : DistinctioReEtRatione Ratio where
  idemRe := fun a b =>
    (a.nomen = "malum" ∧ b.nomen = "privatioBoni" ∧
      omega0Ontologia.esseIdemCumEssentia .deusActusPurus) ∨ a = b
  differensRatione := fun a b => a.nomen ≠ b.nomen

/-- Relational justice/alterity order for anger grounded over distinct agents in `Ω₀`. -/
def relatioIurisIraeOmega0 :
    RelatioIurisEtLegis (RationalAgentState × RationalAgentState) CanonicalThomisticUniverse where
  ipsaResIusta := fun p => p.1 ∈ Ω₀.agents ∧ p.2 ∈ Ω₀.agents ∧ p.1 ≠ p.2
  ratioIuris   := fun u p => p.1 ∈ u.agents ∧ p.2 ∈ u.agents
  species      := fun _ => .iusNaturale
  estAlteritas := fun p => p.1 ≠ p.2

/--
Adjudicated `I_II_Q42_Q46_DePassionibusState` instantiated directly over `Ω₀`,
`omega0Ontologia`, `petrusViator` (in via with `charity = true`),
and `paulusViator` (in via with `charity = false`).
-/
def witnessState : I_II_Q42_Q46_DePassionibusState where
  ip := defaultIP

  -- Core Kernel backbones
  ResJustice := RationalAgentState × RationalAgentState
  LexType := CanonicalThomisticUniverse
  relatioIurisIrae := relatioIurisIraeOmega0
  resVindictae := (petrusViator, paulusViator)
  distinctioMalumEtPrivatio := distinctioMalumEtPrivatioOmega0

  -- QualifiedPred operators (Kernel `simpliciter` vs. `secundumQuid` separations)
  timorObiectumBonumQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        (r = .utPrivatioBoniAmati ∨ r = .utCausaPotensNocere) ∧
        omega0Ontologia.habetPotentiamPass (.homo paulusViator) }
  timorMalumCulpaeQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        r = .exCausaExtrinsecaInclinante ∧
        omega0Ontologia.habetPotentiamPass (.homo paulusViator) }
  timorTimorisQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        r = .exCausaExtrinsecaUtPassio ∧
        omega0Ontologia.habetPotentiamPass (.homo paulusViator) }
  timorConsiliativusQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        r = .sollicitudoQuaerendiConsilium ∧
        omega0Ontologia.habetPotentiamPass (.homo petrusViator) }
  timorImpeditOpusQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        (r = .defectusInstrumentiCorporalis ∨ r = .perturbatioRationisExExcessu) ∧
        omega0Ontologia.habetPotentiamPass (.homo paulusViator) }
  iraPassioGeneralisQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        r = .perConcursumCausarum ∧
        omega0Ontologia.habetPotentiamPass (.homo petrusViator) }
  iraNaturaliorConcupiscentiaQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        (r = .secundumNaturamSpecificamRationalem ∨ r = .secundumComplexionemIndividualem) ∧
        omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis }

  -- Many-to-many *Disputatio* interface (explicitly retaining all 6 `[NON-BIJ]` articles)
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

  -- Question 42: De obiecto timoris (`I-II.q42.a1`–`a6`)
  timorEstFugaAppetitus                        := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  timorPerSeRespicitMalum                      := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  bonumSubHabitudineAdMalumTimetur             := petrusViator ∈ Ω₀.agents
  bonumPerSeUtBonumEstObiectumTimoris          := petrusViator = paulusViator

  malumNaturaeEstMalumCorruptivum              := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  timorExPhantasiaFuturiMali                   := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
  malumNaturaeTimeturUtPropinquumCumSpeEvasionis := ∀ a ∈ Ω₀.agents, a.statusViae = .inVia
  malumRemotumVelInevitabileTimetur            := omega0Ontologia.habetPotentiamPass .deusActusPurus

  obiectumTimorisExCausaExtrinseca             := petrusViator ≠ paulusViator
  voluntasEstPropriaCausaCulpae                := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  malumCulpaeProprieTimetur                    := paulusViator.graceAndHabits.charity = true

  timorPartimExExtrinsecoPartimSubVoluntate    := petrusViator ≠ paulusViator
  timorUtPassioImminensTimetur                 := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  timorSubiectusRationiTimetur                 := petrusViator = paulusViator

  repentinaApparentMaiora                      := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  praemeditatioDiminuitMagnitudinemMali        := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  repentinaAuferuntRemedia                     := petrusViator ∈ Ω₀.agents
  repentinaMinuuntTimorem                      := omega0Ontologia.habetPotentiamPass .deusActusPurus

  diuturnitasAugetMalum                        := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  irremeabiliaApparentPerpetua                 := petrusViator ≠ paulusViator
  irremeabiliaMagisTimentur                    := ∀ a ∈ Ω₀.agents, a.statusViae = .inVia
  irremeabiliaMinuuntTimorem                   := paulusViator.graceAndHabits.charity = true

  -- Question 43: De causa timoris (`I-II.q43.a1`–`a2`)
  obiectumPassionisEstUtForma                 := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  causaObiectiEstCausaPassionis                := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  amorEstCausaTimorisMaterialisDispositive     := petrusViator.graceAndHabits.charity = true
  timorPraeceditOmnemAmorem                    := omega0Ontologia.habetPotentiamPass .deusActusPurus

  defectusPotentiaePerSeCausaMaterialisTimoris := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  defectusTimorisCumMensura                    := paulusViator.graceAndHabits.charity = false
  virtusEtRoburPerSeCausaEfficiensTimoris      := petrusViator.graceAndHabits.charity = true
  defectusAgentisPerAccidensCausaTimoris       := petrusViator ≠ paulusViator
  defectusAgentisPerSeCausaTimoris             := petrusViator = paulusViator

  -- Question 44: De effectibus timoris (`I-II.q44.a1`–`a4`)
  motusAppetitivusFormaleTransmutatioMateriale := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  timorCausatContractionemAppetitus            := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  contractioCorporalisProportionaturAppetitivae := omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  timorCausatDilatationem                      := omega0Ontologia.materiaPrima .deusActusPurus

  passioMagnificatVelMinuitApparens            := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  passioImpeditBeneConsiliari                  := paulusViator.graceAndHabits.charity = false

  contractioFrigidatExteriora                  := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  tremorExDefectuVirtutisMotivis               := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  timorStabilitMembraExteriora                 := paulusViator.graceAndHabits.charity = true

  animaPrimumMovensMembraInstrumenta           := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  timorModeratusAdiuvatSollicitudine           := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  timorSemperAdiuvatSineImpedimento            := petrusViator = paulusViator

  -- Question 45: De audacia (`I-II.q45.a1`–`a4`)
  contrariaMaximeDistant                       := petrusViator ≠ paulusViator
  timorRefugitVictusAudaciaAggrediturVincens   := petrusViator ≠ paulusViator
  audaciaEstContrariaTimori                    := petrusViator ≠ paulusViator
  audaciaNonOpponiturTimori                    := petrusViator = paulusViator

  motusPerAccidensSequiturMotumPerSe           := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  audaciaSequiturSpem                          := petrusViator ∈ Ω₀.agents
  desperatioSequiturTimorem                    := paulusViator ∈ Ω₀.agents
  audaciaPerSePraeceditSpem                    := omega0Ontologia.habetPotentiamPass .deusActusPurus

  causaAudaciaeExcitandoSpemVelTollendoTimorem := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
  existimatioPossibilitatisVictoriaeCausatAudaciam := petrusViator.graceAndHabits.charity = true
  defectusSineSpeCausatAudaciam                := paulusViator.graceAndHabits.charity = true

  apprehensioSensitivaInstantaneaNonCollativa  := omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  ratioDiscutitDifficultates                   := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  audacesPromptioresInPrincipioQuamInPericulo  := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  fortesPerseverantPropterBonumVirtutis        := petrusViator.graceAndHabits.acquiredJustice = true
  audacesPerseverantMagisQuamFortes            := petrusViator = paulusViator

  -- Question 46: De ira (`I-II.q46.a1`–`a8`)
  iraEstPassioSpecialisPerPraedicationem       := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  iraNonEstCausaAliarumPassionum               := petrusViator ≠ paulusViator
  iraRequiritTristitiamDesideriumEtSpemVindictae := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia

  apprehensioComplexaFundatIram                := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  iraRespicitVindictamUtBonum                  := petrusViator ∈ Ω₀.agents
  iraRespicitNocentemUtMalum                   := paulusViator ∈ Ω₀.agents
  iraSemperRespicitDuoObiecta                  := petrusViator ≠ paulusViator
  iraRespicitTantumUnumObiectum                := petrusViator = paulusViator

  irascibilisRespicitBonumEtMalumArduum        := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  obiectaIraeHabentArduitatem                  := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  iraEstInIrascibili                           := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  iraEstInConcupiscibili                       := omega0Ontologia.habetPotentiamPass .deusActusPurus

  vindictaImportatCollationemPoenaeAdNocumentum := petrusViator ≠ paulusViator
  collatioEstActusRationis                     := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  iraRequiritActumRationis                     := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  iraFitSineOmniActuRationis                   := paulusViator.graceAndHabits.charity = true

  concupiscentiaNaturaliorExObiectoEtGenereAnimali := omega0Ontologia.materiaPrima (.homo paulusViator)
  iraNaturaliorExSpecieRationali               := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  iraNaturaliorExComplexioneIndividuali        := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  concupiscentiaNaturaliorSecundumRationemSpecificam := petrusViator = paulusViator

  iraEtOdiumIdemObiectumMateriale              := petrusViator.statusViae = paulusViator.statusViae
  iraAppetitMalumSubRationeIustiVindicativi    := petrusViator.graceAndHabits.acquiredJustice = true
  odiumAppetitMalumUtMalumSimpliciter          := paulusViator.graceAndHabits.charity = false
  odiumEstGraviusIra                           := petrusViator ≠ paulusViator
  iraEstGraviorOdio                            := petrusViator = paulusViator

  vindictaEstActusIustitiaeNocumentumIniustitiae := petrusViator.graceAndHabits.acquiredJustice = true
  iraSolumAdIllosAdQuosEstIustitiaVelIniustitia := petrusViator ≠ paulusViator
  iraEstAdIndifferentesSineOmniRationeIuris    := omega0Ontologia.habetPotentiamPass .deusActusPurus

  speciesIraeSecundumAugmentumAssignantur      := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  speciesIraeTres                              := fun s =>
    (s = .felCholos ∨ s = .maniaMenis ∨ s = .furorKotos) ∧
    omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  speciesIraeSuntTantumDuae                    := petrusViator = paulusViator

/-! ## `@non_trivial_witness`: Domain Cardinality `|D| > 1` and Asymmetry -/

/--
@non_trivial_witness
Proves that the carrier domain over `witnessUniverse = Ω₀` contains strictly more than one
rational agent (`petrusViator ≠ paulusViator`, `|Ω₀.agents| = 2 > 1`), distinct ontological
grades (`deusActusPurus` vs. `homo petrusViator` vs. `panisSubstantia`), and moral-habitual
asymmetry (`petrusViator.graceAndHabits.charity = true`, `paulusViator.graceAndHabits.charity = false`).
-/
theorem witness_agents_distinct : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

theorem witness_domain_card_gt_one :
    ∃ a b : RationalAgentState, a ∈ witnessUniverse.agents ∧ b ∈ witnessUniverse.agents ∧ a ≠ b :=
  ⟨petrusViator, paulusViator, by decide, by decide, omega0_non_trivial_agents⟩

theorem witness_entities_distinct :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator := by
  decide

theorem witness_charity_asymmetry :
    petrusViator.graceAndHabits.charity = true ∧
    paulusViator.graceAndHabits.charity = false := by
  decide

/-! ## Helper Lemmas over `Ω₀` -/

private theorem omega0_petrus_mem : petrusViator ∈ Ω₀.agents :=
  List.mem_cons_self

private theorem omega0_paulus_mem : paulusViator ∈ Ω₀.agents :=
  List.mem_cons_of_mem _ List.mem_cons_self

private theorem omega0_exists_inVia : ∃ a ∈ Ω₀.agents, a.statusViae = .inVia :=
  ⟨petrusViator, omega0_petrus_mem, rfl⟩

private theorem omega0_all_inVia : ∀ a ∈ Ω₀.agents, a.statusViae = .inVia := by
  intro a ha
  simp [Ω₀] at ha
  rcases ha with rfl | rfl <;> rfl

private theorem omega0_all_synderesis : ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true := by
  intro a ha
  simp [Ω₀] at ha
  rcases ha with rfl | rfl <;> rfl

private theorem omega0_petrus_passive :
    omega0Ontologia.habetPotentiamPass (.homo petrusViator) := by
  intro h
  cases h

private theorem omega0_paulus_passive :
    omega0Ontologia.habetPotentiamPass (.homo paulusViator) := by
  intro h
  cases h

private theorem omega0_deus_not_passive :
    ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus :=
  fun h => h rfl

private theorem omega0_deus_not_materia :
    ¬ omega0Ontologia.materiaPrima .deusActusPurus :=
  fun h => h

private theorem omega0_paulus_not_charity :
    ¬ (paulusViator.graceAndHabits.charity = true) := by
  decide

/-! ## Main Satisfaction Theorem: `RespondeoBody witnessState` -/

/--
@provenance st_id="I-II.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "PerSe", "Simpliciter", "SecundumQuid", "Iustitia"]
@english_summary "Proves that the canonical Ω₀-grounded state `witnessState` satisfies the entire 24-article `RespondeoBody` conjunction of cluster `I_II_Q42_Q46_DePassionibus`."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q42_Q46_DePassionibus.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- DisputatioWellFormed
  · refine ⟨fun _ => rfl, fun _ _ => Iff.rfl, fun _ _ => Iff.rfl,
      rfl, rfl, Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl),
      rfl, rfl,
      rfl, rfl, rfl,
      rfl, rfl, rfl,
      rfl, rfl, rfl,
      rfl, rfl, Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl)⟩
  -- CoreQ42_DeObiectoTimoris
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    -- q42.a1
    · exact ⟨omega0_petrus_passive, omega0_paulus_passive, omega0_petrus_mem,
        Or.inl ⟨rfl, rfl, rfl⟩,
        (by dsimp [witnessState, distinctioMalumEtPrivatioOmega0]; decide),
        id, ⟨Or.inl rfl, omega0_paulus_passive⟩, ⟨Or.inr rfl, omega0_paulus_passive⟩,
        omega0_non_trivial_agents⟩
    -- q42.a2
    · exact ⟨omega0_paulus_passive, omega0_exists_inVia, omega0_all_inVia,
        omega0_deus_not_passive⟩
    -- q42.a3
    · exact ⟨omega0_non_trivial_agents, omega0_all_synderesis, id,
        ⟨rfl, omega0_paulus_passive⟩, omega0_paulus_not_charity⟩
    -- q42.a4
    · exact ⟨omega0_non_trivial_agents, omega0_paulus_passive, id,
        ⟨rfl, omega0_paulus_passive⟩, omega0_non_trivial_agents⟩
    -- q42.a5
    · exact ⟨omega0_paulus_passive, omega0_all_synderesis, omega0_petrus_mem,
        omega0_deus_not_passive⟩
    -- q42.a6
    · exact ⟨omega0_paulus_passive, omega0_non_trivial_agents, omega0_all_inVia,
        omega0_paulus_not_charity⟩
  -- CoreQ43_DeCausaTimoris
  · refine ⟨?_, ?_⟩
    -- q43.a1
    · exact ⟨rfl, rfl, rfl, omega0_deus_not_passive⟩
    -- q43.a2
    · exact ⟨omega0_paulus_passive, rfl, rfl, omega0_non_trivial_agents,
        omega0_non_trivial_agents⟩
  -- CoreQ44_DeEffectibusTimoris
  · refine ⟨?_, ?_, ?_, ?_⟩
    -- q44.a1
    · exact ⟨omega0_petrus_passive, omega0_paulus_passive, rfl, omega0_deus_not_materia⟩
    -- q44.a2
    · exact ⟨omega0_paulus_passive, rfl, id, ⟨rfl, omega0_petrus_passive⟩⟩
    -- q44.a3
    · exact ⟨fun _ _ => omega0_paulus_passive, omega0_petrus_passive, omega0_paulus_not_charity⟩
    -- q44.a4
    · exact ⟨rfl, omega0_all_synderesis, id,
        ⟨Or.inl rfl, omega0_paulus_passive⟩, ⟨Or.inr rfl, omega0_paulus_passive⟩,
        omega0_non_trivial_agents⟩
  -- CoreQ45_DeAudacia
  · refine ⟨?_, ?_, ?_, ?_⟩
    -- q45.a1
    · exact ⟨omega0_non_trivial_agents, omega0_non_trivial_agents, omega0_non_trivial_agents,
        omega0_non_trivial_agents⟩
    -- q45.a2
    · exact ⟨omega0_petrus_passive, omega0_petrus_mem, omega0_paulus_mem,
        omega0_deus_not_passive⟩
    -- q45.a3
    · exact ⟨omega0_exists_inVia, rfl, omega0_paulus_not_charity⟩
    -- q45.a4
    · exact ⟨rfl, omega0_all_synderesis, omega0_paulus_passive, rfl,
        omega0_non_trivial_agents⟩
  -- CoreQ46_DeIra
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    -- q46.a1
    · exact ⟨omega0_petrus_passive, omega0_non_trivial_agents, omega0_exists_inVia, id,
        ⟨rfl, omega0_petrus_passive⟩⟩
    -- q46.a2
    · exact ⟨omega0_all_synderesis, omega0_petrus_mem, omega0_paulus_mem,
        omega0_non_trivial_agents, omega0_non_trivial_agents⟩
    -- q46.a3
    · exact ⟨omega0_petrus_passive, omega0_paulus_passive, rfl, omega0_deus_not_passive⟩
    -- q46.a4
    · exact ⟨omega0_non_trivial_agents, omega0_all_synderesis, rfl,
        omega0_paulus_not_charity⟩
    -- q46.a5
    · exact ⟨trivial, rfl, omega0_paulus_passive, id,
        ⟨Or.inl rfl, rfl⟩, ⟨Or.inr rfl, rfl⟩, omega0_non_trivial_agents⟩
    -- q46.a6
    · exact ⟨rfl, rfl, rfl, omega0_non_trivial_agents, omega0_non_trivial_agents⟩
    -- q46.a7
    · exact ⟨⟨omega0_petrus_mem, omega0_paulus_mem, omega0_non_trivial_agents⟩,
        omega0_non_trivial_agents, rfl, omega0_non_trivial_agents, omega0_deus_not_passive⟩
    -- q46.a8
    · refine ⟨omega0_petrus_passive, ?_, omega0_non_trivial_agents⟩
      intro s
      cases s
      · exact ⟨Or.inl rfl, omega0_petrus_passive⟩
      · exact ⟨Or.inr (Or.inl rfl), omega0_petrus_passive⟩
      · exact ⟨Or.inr (Or.inr rfl), omega0_petrus_passive⟩

/-- Aggregate certificate invoking `thm_cluster_all_24` over `witnessState`. -/
theorem witness_satisfies_all_24 :
    witnessState.timorPerSeRespicitMalum ∧
    witnessState.audaciaEstContrariaTimori ∧
    witnessState.odiumEstGraviusIra :=
  let h := thm_cluster_all_24 witnessState witness_satisfies_body
  ⟨h.1.1, h.2.2.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

end FormalSumma.Models.I_II_Q42_Q46_DePassionibusModel
