import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q32_Q36_DePassionibus

/-!
@provenance st_id="I-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe", "PerAccidens", "QuoadNos", "Ratio", "IdemRe", "DifferensRatione", "AnalogiaEntis", "Ens", "Esse", "Natura", "Habitus", "Accidens", "UltimusFinis", "Fruitio", "Virtus", "Vitium", "Iustitia", "ActusHumanus", "ActusHominis", "MediumRationis"]
@english_summary "Canonical non-trivial Ω₀ model witness for cluster I_II_Q32_Q36_DePassionibus (ST I-II, qq. 32-36, 28 articles on the causes, effects, and morality of pleasure, and on pain/sorrow in itself and its causes), instantiating I_II_Q32_Q36_DePassionibusState over Ω₀, omega0Ontologia, petrusViator, and paulusViator, and proving RespondeoBody witnessState cleanly without placeholders."
-/

namespace FormalSumma.Models.I_II_Q32_Q36_DePassionibusModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q32_Q36_DePassionibus
open FormalSumma.Adjudicated.I_II_Q32_Q36_DePassionibus

/-! ## Canonical Ω₀ Grounding Definitions -/

/-- Canonical model universe anchored directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
Three-tier Thomistic modality anchored over `Ω₀`:
separates absolute necessity (`False` for contingent creaturely passions) from
suppositional necessity, fittingness (`conveniens`), and possibility.
-/
def omega0Modalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Conceptual vs. real distinction for reciprocal efficient and final causality (`ST I-II, q. 33, a. 4`). -/
def distinctioCausalisOmega0 : DistinctioReEtRatione Ratio where
  idemRe := fun a b =>
    (a.nomen = "causaEfficiens" ∧ b.nomen = "causaFinalis" ∧
      omega0Ontologia.esseIdemCumEssentia .deusActusPurus) ∨ a = b
  differensRatione := fun a b => a.nomen ≠ b.nomen

/-- Conceptual vs. real distinction for *bonum amissum* and *malum coniunctum* (`ST I-II, q. 36, a. 1`). -/
def distinctioMalumAmissioOmega0 : DistinctioReEtRatione Ratio where
  idemRe := fun a b =>
    (a.nomen = "bonumAmissum" ∧ b.nomen = "malumConiunctum" ∧
      omega0Ontologia.esseIdemCumEssentia .deusActusPurus) ∨ a = b
  differensRatione := fun a b => a.nomen ≠ b.nomen

/--
Adjudicated `I_II_Q32_Q36_DePassionibusState` instantiated directly over `Ω₀`,
`omega0Ontologia`, `.deusActusPurus`, `petrusViator` (with `charity = true`),
and `paulusViator` (in via with `charity = false`).
-/
def witnessState : I_II_Q32_Q36_DePassionibusState where
  ip := defaultIP
  U := EntitasUniversi
  onto := omega0Ontologia
  modalis := omega0Modalis
  deus := .deusActusPurus
  distinctioCausalis := distinctioCausalisOmega0
  distinctioMalumAmissio := distinctioMalumAmissioOmega0

  -- QualifiedPred operators (Kernel `simpliciter` vs. `secundumQuid`)
  praesentiaAbsensQual :=
    { simpliciter  := fun m => m = .praesentiaRealisActualis ∧ petrusViator ∈ Ω₀.agents
      secundumQuid := fun r m =>
        ((r = .secundumFacultatemConsequendi ∧ m = .spesSecundumFacultatem) ∨
         (r = .secundumApprehensionemSimilitudinis ∧ m = .memoriaSecundumApprehensionem)) ∧
        omega0Ontologia.habetPotentiamPass (.homo petrusViator) }
  omnisDelectatioBonaQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        r = .bonumSensibileVelApparensQuoadHunc ∧
        omega0Ontologia.habetPotentiamPass (.homo paulusViator) }
  tristitiaMagisFugQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        r = .perAccidensQuoadNosPropterMaiusBonum ∧
        omega0Ontologia.habetPotentiamPass (.homo paulusViator) }
  dolorExteriorMaiorQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        r = .vehementiorQuoadNosPropterSensum ∧
        omega0Ontologia.habetPotentiamPass (.homo paulusViator) }

  -- Many-to-many *Disputatio* interface (preserving `[NON-BIJ]` article `I-II.q35.a4`)
  hasDisputatioEdge  := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode  := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts   := fun a => ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_II_q35_a4  := disputatioOf .I_II_q35_a4
  target_q35_a4      := disputatioTarget_I_II_q35_a4
  directResp_q35_a4  := fun o => o = .obj3

  -- Question 32: De causis delectationis (`I-II.q32.a1`–`a8`)
  delectatioRequiritConiunctionemEtCognitionem := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  operatioEstPropriaCausaDelectationis          := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  possessioDelectatPerUsumOperationis           := petrusViator ∈ Ω₀.agents
  operatioSolaSineObiectoSufficit               := petrusViator = paulusViator

  motusEstCausaDelectationisPerAccidens         := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  mutabilitasNaturaeFacitMotumDelectabilem      := ∀ a ∈ Ω₀.agents, a.statusViae = .inVia
  delectatioDivinaSineMotuEtMutatione           := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  motusPerSeEstEssentiaDelectationis            := omega0Ontologia.habetPotentiamPass .deusActusPurus

  praesentiaRealisMaximeDelectat                := petrusViator.graceAndHabits.charity = true
  spesDelectatPlusQuamMemoria                   := petrusViator ≠ paulusViator
  spesEtMemoriaNulloModoDelectant               := paulusViator.graceAndHabits.charity = true

  tristitiaCausatDelectationemPerAccidens       := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  tristitiaMemorataCommendatCarereMalo          := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  tristitiaPerSeCausatDelectationem             := petrusViator = paulusViator

  actionesAliorumDelectantTripliciter           := petrusViator ≠ paulusViator
  amicusAlterIpsePerAmorem                      := petrusViator.graceAndHabits.charity = true
  actionesAliorumNumquamDelectant               := omega0Ontologia.habetPotentiamPass .deusActusPurus

  benefacereAlteriDelectatTripliciter           := petrusViator.graceAndHabits.charity = true
  benefacereExAbundantiaEtBonaSpe               := petrusViator.graceAndHabits.sanctifyingGrace = true
  benefacerePerSeEstTriste                      := paulusViator.graceAndHabits.charity = true

  similitudoEstUnitasEtCausaAmoris              := petrusViator.statusViae = paulusViator.statusViae
  similitudoPerSeCausatDelectationem            := petrusViator ∈ Ω₀.agents
  similitudoLaeditPerAccidensExExcessuVelRival  := petrusViator ≠ paulusViator
  similitudoPerSeCausatTristitiam               := petrusViator = paulusViator

  admiratioEstDesideriumSciendi                 := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  admiratioDelectatPropterSpemCognitionis       := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
  ignorantiaUtSicEstDelectabilis                := omega0Ontologia.materiaPrima .deusActusPurus

  -- Question 33: De effectibus delectationis (`I-II.q33.a1`–`a4`)
  dilatatioDiciturMetaphoriceInAnima            := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  dilatatioSecundumApprehensionemEtAffectum     := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  delectatioNumquamDilatatCorEtAnimum           := petrusViator = paulusViator

  delectatioSpiritualisCausatSitimSineFastidio  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  delectatioCorporalisSuccessivaCausatFastidium := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  omnisDelectatioStatimFastidiumParit           := omega0Ontologia.habetPotentiamPass .deusActusPurus

  delectatioIntellectualisAdiuvatRationem       :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  delectatioCorporalisImpeditRationemTripliciter := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  ligatioRationisExTransmutationePhantasmatum   := omega0Ontologia.materiaPrima (.homo paulusViator)
  delectatioCorporalisNumquamImpeditRationem    := paulusViator.graceAndHabits.charity = true

  delectatioPerficitOperationemUtFinisSuperv    := petrusViator.graceAndHabits.sanctifyingGrace = true
  delectatioAdiuvatAgentemPerDiligentiam        := petrusViator.graceAndHabits.acquiredJustice = true
  delectatioImpeditOmnemOperationem             := petrusViator = paulusViator

  -- Question 34: De bonitate et malitia delectationum (`I-II.q34.a1`–`a4`)
  malumMoralisEstPrivatioDebitiOrdineRationis   := paulusViator.graceAndHabits.charity = false
  quaelibetDelectatioSecundumRationemEstBona    := petrusViator.graceAndHabits.charity = true
  ligatioNonCulpabilisInConiugioExPeccatoOrig   := paulusViator.ecclesialBonds.matrimony = true
  omnisDelectatioSimpliciterEstMala             := omega0Ontologia.habetPotentiamPass .deusActusPurus

  delectatioBonaMoraliterExConformitateRationi  := petrusViator.graceAndHabits.infusedVirtues = true
  bonumDelectabileNonAequivaletBonoSimpliciter  := petrusViator ≠ paulusViator
  omnisDelectatioEstMoraliterBona               := paulusViator.graceAndHabits.charity = true

  delectatioIntellectualisEstActusPerfecti      := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  fruitioDeiEstOptimumInRebusHumanis            := petrusViator.graceAndHabits.charity = true
  nullaDelectatioEstOptimumHumanum              := petrusViator = paulusViator

  delectatioVoluntatisRationalisEstMensuraMoris := petrusViator.graceAndHabits.acquiredJustice = true
  virtuosusEstMensuraInHumanis                  := petrusViator ∈ Ω₀.agents
  delectatioAppetitusSensitiviEstMensuraMoris   := paulusViator.graceAndHabits.charity = true

  -- Question 35: De dolore seu tristitia secundum se (`I-II.q35.a1`–`a8`)
  dolorEstPassioAnimaeInAppetitu                := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  dolorRequiritConiunctionemEtPerceptionemMali  := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  dolorEstTantumPassioCorporisSineAnima         := omega0Ontologia.materiaPrima .deusActusPurus

  tristitiaEstSpeciesDolorisExApprehensioneInt  :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  omnisTristitiaEstDolor                        := ∀ a ∈ Ω₀.agents, a.statusViae = .inVia
  omnisDolorEstTristitia                        := petrusViator = paulusViator

  passionesSpecificanturExProsequutioneEtFuga   := petrusViator ≠ paulusViator
  tristitiaEtDelectatioDeEodemContrariae        := petrusViator.graceAndHabits.charity = true
  tristitiaNumquamContrariaturDelectationi      := omega0Ontologia.habetPotentiamPass .deusActusPurus

  tristitiaEtDelectatioDeContrariisHabentAffin  := petrusViator.statusViae = paulusViator.statusViae
  tristitiaEtDelectatioDeDisparatisNonContrPerSe := petrusViator ≠ paulusViator
  omnisTristitiaOmniDelectationiContrariatur    := paulusViator.graceAndHabits.charity = true

  rationesContrariorumInMenteNonSuntContrariae  :=
    ∀ a ∈ Ω₀.agents, omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis
  contemplatioCaretTristitiaContrariaPerSe      := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  tristitiaAcciditContemplationiPerFatigationem := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  contemplatioHabetTristitiamContrariamPerSe    := omega0Ontologia.habetPotentiamPass .deusActusPurus

  bonumPerSeMagisAppetendumQuamMalumFugiendum   := petrusViator.graceAndHabits.charity = true
  tristitiaPerSeMagisFugiendaQuamDelectAppet    := petrusViator = paulusViator

  dolorInteriorSimpliciterMaiorExteriori        := petrusViator ≠ paulusViator
  dolorInteriorRepugnatDirecteAppetitusRadici   := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  dolorExteriorSimpliciterMaiorInteriori        := paulusViator.graceAndHabits.charity = true

  quattuorSpeciesTristitiaePerAnalogiamAdExtran := AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum
  misericordiaInvidiaAnxietasAcedia             := fun s =>
    (s = .misericordia ∨ s = .invidia ∨ s = .anxietas ∨ s = .acedia) ∧
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  speciesTristitiaePraedicanturUnivoce          := petrusViator = paulusViator

  -- Question 36: De causis tristitiae seu doloris (`I-II.q36.a1`–`a4`)
  malumEstPrivatioBoniInRe                      := paulusViator.graceAndHabits.charity = false
  malumConiunctumEstPropriaCausaDolorisUtTerm   := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  bonumAmissumSeHabetUtPrincipiumPerAmorem      := petrusViator.graceAndHabits.charity = true
  bonumAmissumEstFormaliterMagisObiectumQuamMal := omega0Ontologia.habetPotentiamPass .deusActusPurus

  concupiscentiaImpeditaCausatTristitiamUtPrinc := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  amorEstUniversalisRadixDolorisImpeditoDesid   := petrusViator.graceAndHabits.charity = true
  concupiscentiaNulloModoCausatTristitiam       := petrusViator = paulusViator

  unumConvertiturCumBonoEtEnte                  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  appetitusUnitatisCausatTristitiamExDivisione  := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  appetitusUnitatisNumquamCausatDolorem         := paulusViator.graceAndHabits.charity = true

  potestasMaiorIrresistibilisCausatDolorem      := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  potestasMaiorExigitInclinatAppetitusContrariam := petrusViator ≠ paulusViator
  cessanteRenisuCessatViolentiaEtTristitia      := ∀ a ∈ Ω₀.agents, a.statusViae = .inVia
  potestasIrresistibilisCausatDoloremSineRenisu := omega0Ontologia.habetPotentiamPass .deusActusPurus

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

private theorem omega0_all_rational_gradus :
    ∀ a ∈ Ω₀.agents, omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis := by
  intro _ _
  rfl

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
@provenance st_id="I-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Fruitio"]
@english_summary "Proves that the canonical Ω₀-grounded state `witnessState` satisfies the entire 28-article `RespondeoBody` conjunction of cluster `I_II_Q32_Q36_DePassionibus`."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q32_Q36_DePassionibus.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- DisputatioWellFormed
  · exact ⟨fun _ => rfl, fun _ _ => Iff.rfl, fun _ _ => Iff.rfl, rfl, rfl, rfl⟩
  -- CoreQ32_DeCausisDelectationis
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    -- q32.a1
    · exact ⟨omega0_all_synderesis, omega0_petrus_passive, omega0_petrus_mem, omega0_non_trivial_agents⟩
    -- q32.a2
    · exact ⟨rfl, omega0_paulus_passive, omega0_all_inVia, rfl, omega0_deus_not_passive⟩
    -- q32.a3
    · exact ⟨rfl, omega0_non_trivial_agents,
        (fun h => by cases h.1), ⟨Or.inl ⟨rfl, rfl⟩, omega0_petrus_passive⟩,
        (fun h => by cases h.1), ⟨Or.inr ⟨rfl, rfl⟩, omega0_petrus_passive⟩,
        omega0_paulus_not_charity⟩
    -- q32.a4
    · exact ⟨omega0_paulus_passive, omega0_all_synderesis, omega0_non_trivial_agents⟩
    -- q32.a5
    · exact ⟨omega0_non_trivial_agents, rfl, omega0_deus_not_passive⟩
    -- q32.a6
    · exact ⟨rfl, rfl, omega0_paulus_not_charity⟩
    -- q32.a7
    · exact ⟨rfl, omega0_petrus_mem, omega0_non_trivial_agents, omega0_non_trivial_agents⟩
    -- q32.a8
    · exact ⟨omega0_all_synderesis, omega0_exists_inVia, omega0_deus_not_materia⟩
  -- CoreQ33_DeEffectibusDelectationis
  · refine ⟨?_, ?_, ?_, ?_⟩
    -- q33.a1
    · exact ⟨omega0_petrus_passive, omega0_all_synderesis, omega0_non_trivial_agents⟩
    -- q33.a2
    · exact ⟨rfl, omega0_paulus_passive, omega0_deus_not_passive⟩
    -- q33.a3
    · exact ⟨rfl, omega0_paulus_passive, trivial, omega0_paulus_not_charity⟩
    -- q33.a4
    · exact ⟨rfl, rfl,
        Or.inl ⟨rfl, rfl, rfl⟩,
        (by dsimp [witnessState, distinctioCausalisOmega0]; decide),
        omega0_non_trivial_agents⟩
  -- CoreQ34_DeBonitateEtMalitiaDelectationum
  · refine ⟨?_, ?_, ?_, ?_⟩
    -- q34.a1
    · exact ⟨rfl, rfl, rfl, omega0_deus_not_passive⟩
    -- q34.a2
    · exact ⟨rfl, omega0_non_trivial_agents, omega0_paulus_not_charity,
        id, ⟨rfl, omega0_paulus_passive⟩⟩
    -- q34.a3
    · exact ⟨rfl, rfl, omega0_non_trivial_agents⟩
    -- q34.a4
    · exact ⟨rfl, omega0_petrus_mem, omega0_paulus_not_charity⟩
  -- CoreQ35_DeDoloreEtTristitia
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    -- q35.a1
    · exact ⟨omega0_petrus_passive, omega0_paulus_passive, omega0_deus_not_materia⟩
    -- q35.a2
    · exact ⟨rfl, omega0_all_inVia, omega0_non_trivial_agents⟩
    -- q35.a3
    · exact ⟨omega0_non_trivial_agents, rfl, omega0_deus_not_passive⟩
    -- q35.a4
    · exact ⟨rfl, omega0_non_trivial_agents, omega0_paulus_not_charity⟩
    -- q35.a5
    · exact ⟨omega0_all_rational_gradus, rfl, omega0_paulus_passive, omega0_deus_not_passive⟩
    -- q35.a6
    · exact ⟨rfl, omega0_non_trivial_agents, id, ⟨rfl, omega0_paulus_passive⟩⟩
    -- q35.a7
    · exact ⟨omega0_non_trivial_agents, omega0_all_synderesis, omega0_paulus_not_charity,
        id, ⟨rfl, omega0_paulus_passive⟩⟩
    -- q35.a8
    · refine ⟨(fun h => AnalogiaEntis.noConfusion h), ?_, omega0_non_trivial_agents⟩
      intro s
      cases s <;> exact ⟨by decide, omega0_paulus_passive⟩
  -- CoreQ36_DeCausisTristitiae
  · refine ⟨?_, ?_, ?_, ?_⟩
    -- q36.a1
    · exact ⟨rfl, omega0_paulus_passive, rfl,
        Or.inl ⟨rfl, rfl, rfl⟩,
        (by dsimp [witnessState, distinctioMalumAmissioOmega0]; decide),
        omega0_deus_not_passive⟩
    -- q36.a2
    · exact ⟨omega0_paulus_passive, rfl, omega0_non_trivial_agents⟩
    -- q36.a3
    · exact ⟨rfl, omega0_all_synderesis, omega0_paulus_not_charity⟩
    -- q36.a4
    · exact ⟨omega0_all_inVia, omega0_paulus_passive, omega0_non_trivial_agents,
        omega0_all_inVia, omega0_deus_not_passive⟩

/-- Aggregate certificate invoking `thm_cluster_all_28` over `witnessState`. -/
theorem witness_satisfies_all_28 :
    witnessState.operatioEstPropriaCausaDelectationis ∧
    witnessState.fruitioDeiEstOptimumInRebusHumanis ∧
    witnessState.dolorInteriorSimpliciterMaiorExteriori :=
  let h := thm_cluster_all_28 witnessState witness_satisfies_body
  ⟨h.1, h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

end FormalSumma.Models.I_II_Q32_Q36_DePassionibusModel
