import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q32_Q36_DePassionibus

/-!
@provenance st_id="I-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "QuoadNos", "Ratio", "AnalogiaEntis", "Fruitio"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for cluster I_II_Q32_Q36_DePassionibus (ST I-II, qq. 32-36: 3 OBJ-* objection mutants and 4 MUT-* historical counter-position mutants). For every mutant, proves both refutation under RespondeoBody and counterfeit satisfiability with ¬ RespondeoBody, without importing the Model witness."
-/

namespace FormalSumma.Mutants.I_II_Q32_Q36_DePassionibusMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q32_Q36_DePassionibus
open FormalSumma.Adjudicated.I_II_Q32_Q36_DePassionibus

/-! ## Standalone Base State for Minimal Single-Point Counterfeit Witnesses -/

private def baseModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/--
Standalone base `I_II_Q32_Q36_DePassionibusState` over `Ω₀` used solely to construct minimal
counterfeit witnesses (`Mutant M ∧ ¬ RespondeoBody M`) independently of `I_II_Q32_Q36_DePassionibusModel`.
-/
private def baseState : I_II_Q32_Q36_DePassionibusState where
  ip := defaultIP
  U := EntitasUniversi
  onto := omega0Ontologia
  modalis := baseModalis
  deus := .deusActusPurus
  distinctioCausalis :=
    ⟨fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus, fun a b => a ≠ b⟩
  distinctioMalumAmissio :=
    ⟨fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus, fun a b => a ≠ b⟩

  praesentiaAbsensQual :=
    { simpliciter  := fun m => m = .praesentiaRealisActualis
      secundumQuid := fun r m =>
        (r = .secundumFacultatemConsequendi ∧ m = .spesSecundumFacultatem) ∨
        (r = .secundumApprehensionemSimilitudinis ∧ m = .memoriaSecundumApprehensionem) }
  omnisDelectatioBonaQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .bonumSensibileVelApparensQuoadHunc }
  tristitiaMagisFugQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .perAccidensQuoadNosPropterMaiusBonum }
  dolorExteriorMaiorQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .vehementiorQuoadNosPropterSensum }

  hasDisputatioEdge  := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode  := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts   := fun a => ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_II_q35_a4  := disputatioOf .I_II_q35_a4
  target_q35_a4      := disputatioTarget_I_II_q35_a4
  directResp_q35_a4  := fun o => o = .obj3

  delectatioRequiritConiunctionemEtCognitionem := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  operatioEstPropriaCausaDelectationis          := (stepGratia paulusViator).graceAndHabits.charity = true
  possessioDelectatPerUsumOperationis           := petrusViator.graceAndHabits.charity = true
  operatioSolaSineObiectoSufficit               := petrusViator = paulusViator

  motusEstCausaDelectationisPerAccidens         := CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  mutabilitasNaturaeFacitMotumDelectabilem      := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  delectatioDivinaSineMotuEtMutatione           := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  motusPerSeEstEssentiaDelectationis            := omega0Ontologia.habetPotentiamPass .deusActusPurus

  praesentiaRealisMaximeDelectat                := christusComprehensorHumanitas.statusViae = .comprehensorBeatus
  spesDelectatPlusQuamMemoria                   := petrusViator.statusViae = .inVia
  spesEtMemoriaNulloModoDelectant               := christusComprehensorHumanitas.statusViae = .inVia

  tristitiaCausatDelectationemPerAccidens       := CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  tristitiaMemorataCommendatCarereMalo          := paulusViator.graceAndHabits.synderesis = true
  tristitiaPerSeCausatDelectationem             := petrusViator = paulusViator

  actionesAliorumDelectantTripliciter           := Ω₀.agents.length > 1
  amicusAlterIpsePerAmorem                      := petrusViator ≠ paulusViator
  actionesAliorumNumquamDelectant               := paulusViator.graceAndHabits.charity = true

  benefacereAlteriDelectatTripliciter           := petrusViator.graceAndHabits.charity = true
  benefacereExAbundantiaEtBonaSpe               := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  benefacerePerSeEstTriste                      := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)

  similitudoEstUnitasEtCausaAmoris              := petrusViator.statusViae = paulusViator.statusViae
  similitudoPerSeCausatDelectationem            := petrusViator ∈ Ω₀.agents
  similitudoLaeditPerAccidensExExcessuVelRival  := paulusViator ∈ Ω₀.agents
  similitudoPerSeCausatTristitiam               := petrusViator = paulusViator

  admiratioEstDesideriumSciendi                 := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  admiratioDelectatPropterSpemCognitionis       := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  ignorantiaUtSicEstDelectabilis                := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCompositaRationalis

  dilatatioDiciturMetaphoriceInAnima            := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  dilatatioSecundumApprehensionemEtAffectum     := petrusViator.graceAndHabits.charity = true
  delectatioNumquamDilatatCorEtAnimum           := paulusViator.graceAndHabits.sanctifyingGrace = true

  delectatioSpiritualisCausatSitimSineFastidio  := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  delectatioCorporalisSuccessivaCausatFastidium := omega0Ontologia.materiaPrima (.homo paulusViator)
  omnisDelectatioStatimFastidiumParit           := petrusViator = paulusViator

  delectatioIntellectualisAdiuvatRationem       := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  delectatioCorporalisImpeditRationemTripliciter := omega0Ontologia.materiaPrima (.homo petrusViator)
  ligatioRationisExTransmutationePhantasmatum   := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  delectatioCorporalisNumquamImpeditRationem    := omega0Ontologia.gradus .habitusQualitasInhaerens = .substantiaCompositaRationalis

  delectatioPerficitOperationemUtFinisSuperv    := omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens
  delectatioAdiuvatAgentemPerDiligentiam        := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  delectatioImpeditOmnemOperationem             := petrusViator = paulusViator

  malumMoralisEstPrivatioDebitiOrdineRationis   := (stepActus petrusViator false true).graceAndHabits.charity = false
  quaelibetDelectatioSecundumRationemEstBona    := petrusViator.graceAndHabits.synderesis = true
  ligatioNonCulpabilisInConiugioExPeccatoOrig   := paulusViator.ecclesialBonds.matrimony = true
  omnisDelectatioSimpliciterEstMala             := paulusViator.graceAndHabits.charity = true

  delectatioBonaMoraliterExConformitateRationi  := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  bonumDelectabileNonAequivaletBonoSimpliciter  := petrusViator ≠ paulusViator
  omnisDelectatioEstMoraliterBona               := petrusViator = paulusViator

  delectatioIntellectualisEstActusPerfecti      := christusComprehensorHumanitas.statusViae = .comprehensorBeatus
  fruitioDeiEstOptimumInRebusHumanis            := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  nullaDelectatioEstOptimumHumanum              := christusComprehensorHumanitas.statusViae = .inVia

  delectatioVoluntatisRationalisEstMensuraMoris := petrusViator.graceAndHabits.acquiredJustice = true
  virtuosusEstMensuraInHumanis                  := (stepActus petrusViator true false).graceAndHabits.acquiredJustice = true
  delectatioAppetitusSensitiviEstMensuraMoris   := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCompositaRationalis

  dolorEstPassioAnimaeInAppetitu                := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  dolorRequiritConiunctionemEtPerceptionemMali  := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  dolorEstTantumPassioCorporisSineAnima         := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)

  tristitiaEstSpeciesDolorisExApprehensioneInt  := omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  omnisTristitiaEstDolor                        := petrusViator.statusViae = .inVia
  omnisDolorEstTristitia                        := petrusViator = paulusViator

  passionesSpecificanturExProsequutioneEtFuga   := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  tristitiaEtDelectatioDeEodemContrariae        := petrusViator ≠ paulusViator
  tristitiaNumquamContrariaturDelectationi      := paulusViator.graceAndHabits.sanctifyingGrace = true

  tristitiaEtDelectatioDeContrariisHabentAffin  := Ω₀.agents.length > 1
  tristitiaEtDelectatioDeDisparatisNonContrPerSe := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  omnisTristitiaOmniDelectationiContrariatur    := petrusViator = paulusViator

  rationesContrariorumInMenteNonSuntContrariae  := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  contemplatioCaretTristitiaContrariaPerSe      := christusComprehensorHumanitas.graceAndHabits.sanctifyingGrace = true
  tristitiaAcciditContemplationiPerFatigationem := omega0Ontologia.materiaPrima (.homo petrusViator)
  contemplatioHabetTristitiamContrariamPerSe    := omega0Ontologia.habetPotentiamPass .deusActusPurus

  bonumPerSeMagisAppetendumQuamMalumFugiendum   := (stepGratia paulusViator).graceAndHabits.charity = true
  tristitiaPerSeMagisFugiendaQuamDelectAppet    := petrusViator = paulusViator

  dolorInteriorSimpliciterMaiorExteriori        := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  dolorInteriorRepugnatDirecteAppetitusRadici   := (stepActus petrusViator false true).graceAndHabits.charity = false
  dolorExteriorSimpliciterMaiorInteriori        := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCompositaRationalis

  quattuorSpeciesTristitiaePerAnalogiamAdExtran := AnalogiaEntis.analogiaProportionalitatis ≠ AnalogiaEntis.univocum
  misericordiaInvidiaAnxietasAcedia             := fun _ => omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  speciesTristitiaePraedicanturUnivoce          := petrusViator = paulusViator

  malumEstPrivatioBoniInRe                      := paulusViator.graceAndHabits.sanctifyingGrace = false
  malumConiunctumEstPropriaCausaDolorisUtTerm   := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  bonumAmissumSeHabetUtPrincipiumPerAmorem      := petrusViator.graceAndHabits.charity = true
  bonumAmissumEstFormaliterMagisObiectumQuamMal := petrusViator = paulusViator

  concupiscentiaImpeditaCausatTristitiamUtPrinc := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  amorEstUniversalisRadixDolorisImpeditoDesid   := (stepGratia paulusViator).graceAndHabits.charity = true
  concupiscentiaNulloModoCausatTristitiam       := paulusViator.graceAndHabits.charity = true

  unumConvertiturCumBonoEtEnte                  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  appetitusUnitatisCausatTristitiamExDivisione  := petrusViator ≠ paulusViator
  appetitusUnitatisNumquamCausatDolorem         := petrusViator = paulusViator

  potestasMaiorIrresistibilisCausatDolorem      := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  potestasMaiorExigitInclinatAppetitusContrariam := omega0Ontologia.formaSubstantialis (.homo paulusViator)
  cessanteRenisuCessatViolentiaEtTristitia      := paulusViator.statusViae = .inVia
  potestasIrresistibilisCausatDoloremSineRenisu := omega0Ontologia.gradus .habitusQualitasInhaerens = .substantiaCompositaRationalis

/-! ## Objection Mutants (`OBJ-*`) -/

/--
`OBJ_MotusPerSeEssentiaDelectationis` (`ST I-II, q. 32, a. 2, obj. 1–3`):
Claims that movement *per se* constitutes the essence of pleasure and denies
that immutable *ActusPurus* enjoys delight without motion.
-/
def OBJ_MotusPerSeEssentiaDelectationis (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.motusPerSeEstEssentiaDelectationis ∧ ¬ M.delectatioDivinaSineMotuEtMutatione

theorem OBJ_MotusPerSeEssentiaDelectationis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_MotusPerSeEssentiaDelectationis M := by
  intro M hB hMut
  exact hB.2.2.1.2.1.2.2.2.2 hMut.1

theorem OBJ_MotusPerSeEssentiaDelectationis_counterfeit_sat :
    ∃ M_counter, OBJ_MotusPerSeEssentiaDelectationis M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q32_Q36_DePassionibusState :=
    { baseState with
      motusPerSeEstEssentiaDelectationis := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
      delectatioDivinaSineMotuEtMutatione := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator) }
  have hMut : OBJ_MotusPerSeEssentiaDelectationis M_counter :=
    ⟨fun h => EntitasUniversi.noConfusion h, fun h => EntitasUniversi.noConfusion h⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_MotusPerSeEssentiaDelectationis_refuted M_counter hB hMut

/--
`OBJ_SpesEtMemoriaNulloModoDelectant` (`ST I-II, q. 32, a. 3, obj. 1–3`):
Claims that hope and memory in no way cause pleasure, rejecting their *secundum quid*
intentional presence by cognitive likeness or faculty of attainment.
-/
def OBJ_SpesEtMemoriaNulloModoDelectant (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.spesEtMemoriaNulloModoDelectant ∧
  ¬ M.praesentiaAbsensQual.secundumQuid .secundumFacultatemConsequendi .spesSecundumFacultatem

theorem OBJ_SpesEtMemoriaNulloModoDelectant_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_SpesEtMemoriaNulloModoDelectant M := by
  intro M hB hMut
  exact hB.2.2.1.2.2.1.2.2.2.2.2.2 hMut.1

theorem OBJ_SpesEtMemoriaNulloModoDelectant_counterfeit_sat :
    ∃ M_counter, OBJ_SpesEtMemoriaNulloModoDelectant M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q32_Q36_DePassionibusState :=
    { baseState with
      spesEtMemoriaNulloModoDelectant := petrusViator.statusViae = .inVia
      praesentiaAbsensQual :=
        { baseState.praesentiaAbsensQual with
          secundumQuid := fun _ _ => petrusViator = paulusViator } }
  have hMut : OBJ_SpesEtMemoriaNulloModoDelectant M_counter :=
    ⟨rfl, omega0_non_trivial_agents⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_SpesEtMemoriaNulloModoDelectant_refuted M_counter hB hMut

/--
`OBJ_DolorExteriorSimpliciterMaior` (`ST I-II, q. 35, a. 7, obj. 1–3`):
Collapses sensory vehemence *quoad nos* into *simpliciter* superiority, claiming
outward bodily pain is *simpliciter* greater than interior sorrow.
-/
def OBJ_DolorExteriorSimpliciterMaior (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.dolorExteriorSimpliciterMaiorInteriori ∧
  M.dolorExteriorMaiorQual.simpliciter () ∧
  ¬ M.dolorInteriorSimpliciterMaiorExteriori

theorem OBJ_DolorExteriorSimpliciterMaior_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_DolorExteriorSimpliciterMaior M := by
  intro M hB hMut
  exact hB.2.2.2.2.2.1.2.2.2.2.2.2.1.2.2.1 hMut.1

theorem OBJ_DolorExteriorSimpliciterMaior_counterfeit_sat :
    ∃ M_counter, OBJ_DolorExteriorSimpliciterMaior M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q32_Q36_DePassionibusState :=
    { baseState with
      dolorExteriorSimpliciterMaiorInteriori :=
        omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta
      dolorExteriorMaiorQual :=
        { baseState.dolorExteriorMaiorQual with
          simpliciter := fun _ => omega0Ontologia.materiaPrima (.homo petrusViator) }
      dolorInteriorSimpliciterMaiorExteriori :=
        paulusViator.graceAndHabits.sanctifyingGrace = true }
  have hMut : OBJ_DolorExteriorSimpliciterMaior M_counter :=
    ⟨rfl, trivial, fun h => Bool.noConfusion h⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_DolorExteriorSimpliciterMaior_refuted M_counter hB hMut

/-! ## Historical Counter-Position Mutants (`MUT-*`) -/

/--
`MUT_StoicOmnisDelectatioSimpliciterMala` (Stoic anti-pleasure rigorism, `ST I-II, q. 34, a. 1`):
Claims every pleasure is *simpliciter* morally evil and denies that pleasure ordered
according to reason is good.
-/
def MUT_StoicOmnisDelectatioSimpliciterMala (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.omnisDelectatioSimpliciterEstMala ∧
  ¬ M.quaelibetDelectatioSecundumRationemEstBona

theorem MUT_StoicOmnisDelectatioSimpliciterMala_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_StoicOmnisDelectatioSimpliciterMala M := by
  intro M hB hMut
  exact hB.2.2.2.2.1.1.2.2.2 hMut.1

theorem MUT_StoicOmnisDelectatioSimpliciterMala_counterfeit_sat :
    ∃ M_counter, MUT_StoicOmnisDelectatioSimpliciterMala M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q32_Q36_DePassionibusState :=
    { baseState with
      omnisDelectatioSimpliciterEstMala :=
        (stepActus petrusViator false true).graceAndHabits.charity = false
      quaelibetDelectatioSecundumRationemEstBona :=
        paulusViator.graceAndHabits.charity = true }
  have hMut : MUT_StoicOmnisDelectatioSimpliciterMala M_counter :=
    ⟨rfl, fun h => Bool.noConfusion h⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_StoicOmnisDelectatioSimpliciterMala_refuted M_counter hB hMut

/--
`MUT_EpicureanOmnisDelectatioMoraliterBona` (Hedonist collapse, `ST I-II, q. 34, a. 2`):
Collapses *bonum delectabile* into *bonum simpliciter*, rejecting `IP-0323` and asserting
that every pleasure is morally good *simpliciter*.
-/
def MUT_EpicureanOmnisDelectatioMoraliterBona (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  ¬ M.ip.ip_0323_mensura_moralis_voluntatis_et_fruitio_optimum ∧
  M.omnisDelectatioEstMoraliterBona ∧
  M.omnisDelectatioBonaQual.simpliciter ()

theorem MUT_EpicureanOmnisDelectatioMoraliterBona_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_EpicureanOmnisDelectatioMoraliterBona M := by
  intro M hB hMut
  exact hMut.1 hB.1.2.2.1

theorem MUT_EpicureanOmnisDelectatioMoraliterBona_counterfeit_sat :
    ∃ M_counter, MUT_EpicureanOmnisDelectatioMoraliterBona M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q32_Q36_DePassionibusState :=
    { baseState with
      ip :=
        { defaultIP with
          ip_0323_mensura_moralis_voluntatis_et_fruitio_optimum := petrusViator = paulusViator
          bridge_ip_0323_actus_humanus_et_bonum_simpliciter :=
            fun h => absurd h omega0_non_trivial_agents }
      omnisDelectatioEstMoraliterBona :=
        (stepGratia paulusViator).graceAndHabits.charity = true
      omnisDelectatioBonaQual :=
        { baseState.omnisDelectatioBonaQual with
          simpliciter := fun _ =>
            omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens } }
  have hMut : MUT_EpicureanOmnisDelectatioMoraliterBona M_counter :=
    ⟨omega0_non_trivial_agents, rfl, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_EpicureanOmnisDelectatioMoraliterBona_refuted M_counter hB hMut

/--
`MUT_UnivocalContrarietyAndSorrowCollapse` (`ST I-II, q. 35, aa. 4, 5, 8`):
Claims every sorrow is contrary to every pleasure, attributes *per se* contrary sorrow
to intellectual contemplation, and collapses Damascene's analogical species into univocity.
-/
def MUT_UnivocalContrarietyAndSorrowCollapse (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.omnisTristitiaOmniDelectationiContrariatur ∧
  M.contemplatioHabetTristitiamContrariamPerSe ∧
  M.speciesTristitiaePraedicanturUnivoce

theorem MUT_UnivocalContrarietyAndSorrowCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_UnivocalContrarietyAndSorrowCollapse M := by
  intro M hB hMut
  exact hB.2.2.2.2.2.1.2.2.2.1.2.2 hMut.1

theorem MUT_UnivocalContrarietyAndSorrowCollapse_counterfeit_sat :
    ∃ M_counter, MUT_UnivocalContrarietyAndSorrowCollapse M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q32_Q36_DePassionibusState :=
    { baseState with
      omnisTristitiaOmniDelectationiContrariatur := petrusViator ≠ paulusViator
      contemplatioHabetTristitiamContrariamPerSe :=
        omega0Ontologia.habetPotentiamPass (.homo petrusViator)
      speciesTristitiaePraedicanturUnivoce :=
        omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis }
  have hMut : MUT_UnivocalContrarietyAndSorrowCollapse M_counter :=
    ⟨omega0_non_trivial_agents, fun h => EntitasUniversi.noConfusion h, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_UnivocalContrarietyAndSorrowCollapse_refuted M_counter hB hMut

/--
`MUT_BijectiveDisputatioCollapseQ35A4` (Dialectical flattening):
Flattens the `[NON-BIJ]` *Disputatio* structure of `I-II.q35.a4`
(`3 OBJ, 1 SC, 2 RES | DirectResp: OBJ_3`) into a bijective signature.
-/
def MUT_BijectiveDisputatioCollapseQ35A4 (M : I_II_Q32_Q36_DePassionibusState) : Prop :=
  M.graph_I_II_q35_a4.bijective = true

theorem MUT_BijectiveDisputatioCollapseQ35A4_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_BijectiveDisputatioCollapseQ35A4 M := by
  intro M hB hMut
  dsimp [MUT_BijectiveDisputatioCollapseQ35A4] at hMut
  have hEq : M.graph_I_II_q35_a4 = disputatioOf .I_II_q35_a4 := hB.2.1.2.2.2.1
  rw [hEq] at hMut
  cases hMut

theorem MUT_BijectiveDisputatioCollapseQ35A4_counterfeit_sat :
    ∃ M_counter, MUT_BijectiveDisputatioCollapseQ35A4 M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q32_Q36_DePassionibusState :=
    { baseState with
      graph_I_II_q35_a4 := { disputatioOf .I_II_q35_a4 with bijective := true } }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact MUT_BijectiveDisputatioCollapseQ35A4_refuted M_counter hB rfl

end FormalSumma.Mutants.I_II_Q32_Q36_DePassionibusMutants
