import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q128_Q132_DeFortitudine

/-!
@provenance st_id="II-II.q128.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Magnanimitas", "Praesumptio", "Ambitio", "InanisGloria", "PeccatumMortale", "PerSe", "PerAccidens", "MediumRationis"]
@english_summary "Adversarial objection and counter-position mutants for II_II_Q128_Q132_DeFortitudine (ST II-II qq. 128-132), each dual-proven refuted by RespondeoBody and counterfeit-satisfiable without importing the Model witness module."
-/
namespace FormalSumma.Mutants.II_II_Q128_Q132_DeFortitudineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q128_Q132_DeFortitudine
open FormalSumma.Adjudicated.II_II_Q128_Q132_DeFortitudine

private def mutantNumObiectiones (a : ArticulusId) : Nat :=
  if a = id_II_II_q128_a1 then 7
  else if a = id_II_II_q129_a3 then 5
  else 3

private def mutantNumSedContra (a : ArticulusId) : Nat :=
  if a = id_II_II_q128_a1 then 0 else 1

private def mutantNumResponsiones (a : ArticulusId) : Nat :=
  if a = id_II_II_q128_a1 then 7
  else if a = id_II_II_q129_a3 then 5
  else 3

private def mutantResolvitBool (a : ArticulusId) (res obj : Nat) (m : ModusResolutionis) : Bool :=
  match a.stId with
  | "II-II.q128.a1" =>
    (res == 1 && obj == 1 && m == .refutedPremise) ||
    (res == 2 && obj == 2 && m == .refutedPremise) ||
    (res == 3 && obj == 3 && m == .refutedPremise) ||
    (res == 4 && obj == 4 && m == .refutedPremise) ||
    (res == 5 && obj == 5 && m == .refutedPremise) ||
    (res == 6 && obj == 6 && m == .distinguishedSecundumQuid) ||
    (res == 7 && obj == 7 && m == .distinguishedSecundumQuid)
  | "II-II.q129.a1" =>
    (res == 1 && obj == 1 && m == .distinguishedSecundumQuid) ||
    (res == 2 && obj == 2 && m == .refutedPremise) ||
    (res == 3 && obj == 3 && m == .refutedPremise)
  | "II-II.q129.a2" =>
    (res == 1 && obj == 1 && m == .distinguishedSecundumQuid) ||
    (res == 2 && obj == 2 && m == .refutedPremise) ||
    (res == 3 && obj == 3 && m == .refutedPremise)
  | "II-II.q129.a3" =>
    (res == 1 && obj == 1 && m == .refutedPremise) ||
    (res == 2 && obj == 2 && m == .distinguishedSecundumQuid) ||
    (res == 3 && obj == 3 && m == .refutedPremise) ||
    (res == 4 && obj == 4 && m == .refutedPremise) ||
    (res == 5 && obj == 5 && m == .refutedPremise)
  | "II-II.q129.a5" =>
    (res == 1 && obj == 1 && m == .refutedPremise) ||
    (res == 2 && obj == 1 && m == .distinguishedSecundumQuid) ||
    (res == 2 && obj == 2 && m == .distinguishedSecundumQuid) ||
    (res == 2 && obj == 3 && m == .distinguishedSecundumQuid) ||
    (res == 3 && obj == 3 && m == .distinguishedSecundumQuid)
  | "II-II.q130.a2" =>
    (res == 1 && obj == 1 && m == .refutedPremise) ||
    (res == 2 && obj == 2 && m == .refutedPremise) ||
    (res == 3 && obj == 3 && m == .distinguishedSecundumQuid)
  | "II-II.q132.a1" =>
    (res == 1 && obj == 1 && m == .refutedPremise) ||
    (res == 2 && obj == 2 && m == .refutedPremise) ||
    (res == 3 && obj == 3 && m == .distinguishedSecundumQuid)
  | "II-II.q132.a3" =>
    (res == 1 && obj == 1 && m == .distinguishedSecundumQuid) ||
    (res == 2 && obj == 2 && m == .refutedPremise) ||
    (res == 3 && obj == 3 && m == .refutedPremise)
  | _ =>
    (res == 1 && obj == 1 && m == .refutedPremise) ||
    (res == 2 && obj == 2 && m == .refutedPremise) ||
    (res == 3 && obj == 3 && m == .refutedPremise)

private def baseCounterfeitState : II_II_Q128_Q132_DeFortitudineState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens                := fun p => p
    possibile                 := fun p => p
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  genusActusFortitudinis    := .actusHumanus
  mediumMagnanimitatis      := .mediumRationis
  causalitasBonorumFortunae := .perAccidens
  analogiaMensuraeDivinae   := .analogiaAttributionis
  gradusUltimiFinis         := omega0Ontologia.gradus .deusActusPurus
  qualQuinqueModiAristotelis := {
    simpliciter  := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_QuinqueModiAristotelis
  }
  qualMagnanimitasHonores := {
    simpliciter  := fun _ => False
    secundumQuid := fun m r => m = .perSe ∧ r = ratio_MagnanimitasCircaHonores
  }
  qualBonaFortunae := {
    simpliciter  := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_BonaFortunaeAdMagnanimitatem
  }
  qualAppetitusGloriae := {
    simpliciter  := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_AppetitusGloriaeOrdinatus
  }
  qualInanisGloriaMortale := {
    simpliciter  := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_InanisGloriaExGenere
  }
  distFortitudoMagnanimitas := {
    idemRe          := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  q128_a1_partesFortitudinisIntegralesEtPotentiales := Ω₀.agents.length = 2
  q128_a1_nullaePartesSubiectivaeObMateriamMortis   := petrusViator ≠ paulusViator
  q128_a1_aggrediPerFiduciamEtMagnificentiam        := petrusViator.graceAndHabits.acquiredJustice = true
  q128_a1_sustinerePerPatientiamEtPerseverantiam    := petrusViator.graceAndHabits.infusedVirtues = true
  q128_a1_quinqueModiAristotelisDeficiuntAVirtute   := paulusViator.graceAndHabits.charity = false
  q128_a1_fortitudoHabetPartesSubiectivas           := petrusViator = paulusViator
  q128_a1_quinqueModiAristotelisSuntVeraVirtusSimpliciter := paulusViator.graceAndHabits.charity = true
  q129_a1_magnanimitasImportatExtensionemAdMagna    := Ω₀.agents.length = 2
  q129_a1_honorEstMaximumBonorumExteriorum          := petrusViator.statusViae = .inVia
  q129_a1_magnanimitasEstCircaHonores               := petrusViator.graceAndHabits.acquiredJustice = true
  q129_a1_magnanimitasNonEstCircaHonores            := petrusViator = paulusViator
  q129_a2_virtusEstPerfectioTendensInMaximum        := Ω₀.agents.length = 2
  q129_a2_magnanimitasPrincipaliterCircaMagnosHonores := petrusViator.graceAndHabits.infusedVirtues = true
  q129_a2_utiturModeratisHonoribusExConsequenti     := petrusViator.graceAndHabits.synderesis = true
  q129_a2_magnanimitasTenditAdParvosHonoresUtFinemProprium := petrusViator = paulusViator
  q129_a3_virtusHumanaServatBonumRationis           := petrusViator.graceAndHabits.synderesis = true
  q129_a3_magnanimitasEstVirtusMoralis              := petrusViator.graceAndHabits.acquiredJustice = true
  q129_a3_magnanimitasCompatibilisCumHumilitate     := petrusViator.graceAndHabits.charity = true
  q129_a3_magnanimitasOpponiturHumilitati           := petrusViator = paulusViator
  q129_a4_virtusSpecialisPonitModumInDeterminataMateria := Ω₀.agents.length = 2
  q129_a4_magnanimitasEstVirtusSpecialis            := petrusViator.graceAndHabits.acquiredJustice = true
  q129_a4_distinguiturAVirtuteCircaHonoresMediocres := petrusViator ≠ paulusViator
  q129_a4_magnanimitasEstVirtusGeneralisSineMateriaPropria := petrusViator = paulusViator
  q129_a5_principalisVirtusHabetPraecipuamDifficultatem := Ω₀.agents.length = 2
  q129_a5_magnanimitasEstParsPotentialisFortitudinis := petrusViator.graceAndHabits.acquiredJustice = true
  q129_a5_communicatInFirmitateAnimiInArduis        := petrusViator.graceAndHabits.infusedVirtues = true
  q129_a5_parsMagnanimitatis                        := .parsPotentialis
  q129_a5_magnanimitasEstParsSubiectivaFortitudinis := petrusViator = paulusViator
  q129_a6_fiduciaAssumiturExFide                    := petrusViator.characters.baptism = true
  q129_a6_fiduciaImportatRoburSpeiInArduis          := petrusViator.graceAndHabits.infusedVirtues = true
  q129_a6_fiduciaPertinetAdMagnanimitatem           := Ω₀.agents.length = 2
  q129_a6_fiduciaEstIdemQuodFidesTheologica         := petrusViator = paulusViator
  q129_a7_timorFacitConsiliativosSecundumRhetoricam := Ω₀.agents.length = 2
  q129_a7_securitasExcluditTimoremPerturbantem      := petrusViator.graceAndHabits.synderesis = true
  q129_a7_securitasPertinetAdMagnanimitatem         := petrusViator.graceAndHabits.acquiredJustice = true
  q129_a7_securitasExcluditOmnemPrudentiamConsilii  := petrusViator = paulusViator
  q129_a8_magnanimitasRespicitHonoremEtMagnaOpera   := petrusViator.graceAndHabits.acquiredJustice = true
  q129_a8_bonaFortunaeConferuntOrganicePerAccidens  := Ω₀.eucharistia = true
  q129_a8_virtuosusSineFortunaManetMagnanimus       := petrusViator ≠ paulusViator
  q129_a8_bonaFortunaeSuntDeEssentiaMagnanimitatis  := petrusViator = paulusViator
  q130_a1_naturaOrdinaturARationeDivina             := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q130_a1_actusDebetProportionariVirtutiAgentis     := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  q130_a1_praesumptioEstPeccatum                    := paulusViator.graceAndHabits.charity = false
  q130_a1_praesumptioEstActusVirtuosusMagnanimitatis := petrusViator = paulusViator
  q130_a2_magnanimitasObservatMediumRationis        := petrusViator.graceAndHabits.acquiredJustice = true
  q130_a2_praesumptioExceditProportionemPropriaeVirtutis := paulusViator.graceAndHabits.acquiredJustice = false
  q130_a2_praesumptioOpponiturMagnanimitatiPerExcessum := Ω₀.agents.length = 2
  q130_a2_modusOppositionisPraesumptionis           := .perExcessum
  q130_a2_praesumptioOpponiturPerDefectum           := petrusViator = paulusViator
  q131_a1_honorTestificaturExcellentiam             := petrusViator.graceAndHabits.acquiredJustice = true
  q131_a1_ambitioEstInordinatusAppetitusHonoris     := paulusViator.graceAndHabits.charity = false
  q131_a1_ambitioEstPeccatum                        := paulusViator.graceAndHabits.sanctifyingGrace = false
  q131_a1_ambitioEstSemperLicita                    := petrusViator = paulusViator
  q131_a2_ambitioOpponiturMagnanimitatiPerExcessum  := Ω₀.agents.length = 2
  q131_a2_pusillanimitasOpponiturPerDefectum        := petrusViator ≠ paulusViator
  q131_a2_modusOppositionisAmbitionis               := .perExcessum
  q131_a2_ambitioOpponiturPerDefectum               := petrusViator = paulusViator
  q132_a1_gloriaSignificatClaritatemNotitiae        := Ω₀.agents.length = 2
  q132_a1_appetitusGloriaeOrdinatusAdDeumVelProximumLicitus := petrusViator.graceAndHabits.charity = true
  q132_a1_inanisGloriaEstPeccatum                   := paulusViator.graceAndHabits.charity = false
  q132_a1_omnisAppetitusGloriaeEstPeccatum          := petrusViator = paulusViator
  q132_a2_gloriaEstEffectusHonorisEtLaudis          := Ω₀.agents.length = 2
  q132_a2_inanisGloriaOpponiturIndirecteMagnanimitati := petrusViator ≠ paulusViator
  q132_a2_inanisGloriaNulloModoOpponiturMagnanimitati := petrusViator = paulusViator
  q132_a3_peccatumMortaleExGenereOpponiturCaritati  := petrusViator.graceAndHabits.charity = true
  q132_a3_inanisGloriaNonSemperEstMortale           := paulusViator.graceAndHabits.synderesis = true
  q132_a3_inanisGloriaFitMortaleQuandoPraeferturDeo := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q132_a3_inanisGloriaSemperEstPeccatumMortale      := petrusViator = paulusViator
  q132_a4_inanisGloriaEstVitiumCapitale             := Ω₀.agents.length = 2
  q132_a4_distinguiturASuperbiaSecundumGregorium    := petrusViator ≠ paulusViator
  q132_a4_ordinatAliosActusAdOstentationem          := paulusViator.graceAndHabits.charity = false
  q132_a4_inanisGloriaNonEstVitiumCapitale          := petrusViator = paulusViator
  q132_a5_filiaeOriunturExFineOstentationis        := Ω₀.agents.length = 2
  q132_a5_septemFiliaeConvenienterAssignantur       := petrusViator.graceAndHabits.synderesis = true
  q132_a5_modusOstentationisIactantiae              := .directeInVerbisVelFactis
  q132_a5_modusOstentationisPertinaciae             := .indirectePerNonCessionem
  q132_a5_filiaeInanisGloriaeNonRedundantesAdOstentationem := petrusViator = paulusViator
  numObiectiones            := mutantNumObiectiones
  numSedContra              := mutantNumSedContra
  numResponsiones           := mutantNumResponsiones
  resolvit                  := fun a r o m => mutantResolvitBool a r o m = true
  estArticulusNonBijectivus := fun a => a = id_II_II_q129_a5

/-! ### Mutant 1: `ST II-II, q. 128, a. 1` — Fortitude Divided Into Subjective Parts -/

/-- Objection mutant (`ST II-II, q. 128, a. 1`): claims fortitude admits subjective parts. -/
def OBJ_q128_a1_FortitudeHasSubjectiveParts (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q128_a1_fortitudoHabetPartesSubiectivas

theorem OBJ_q128_a1_FortitudeHasSubjectiveParts_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q128_a1_FortitudeHasSubjectiveParts M := by
  intro M hB hMut
  exact (thm_II_II_q128_a1 M hB).2.2.2.2.2.2.1 hMut

theorem OBJ_q128_a1_FortitudeHasSubjectiveParts_counterfeit_sat :
    ∃ M_counter, OBJ_q128_a1_FortitudeHasSubjectiveParts M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfeitState with q128_a1_fortitudoHabetPartesSubiectivas := Ω₀.agents.length = 2 },
    rfl, ?_⟩
  intro hB
  exact (thm_II_II_q128_a1 _ hB).2.2.2.2.2.2.1 rfl

/-! ### Mutant 2: `ST II-II, q. 129, a. 3` — Magnanimity Incompatible With Humility -/

/-- Objection mutant (`ST II-II, q. 129, a. 3, obj. 4`): claims magnanimity is opposed to humility. -/
def OBJ_q129_a3_MagnanimityOpposesHumility (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q129_a3_magnanimitasOpponiturHumilitati

theorem OBJ_q129_a3_MagnanimityOpposesHumility_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q129_a3_MagnanimityOpposesHumility M := by
  intro M hB hMut
  exact (thm_II_II_q129_a3 M hB).2.2.2.1 hMut

theorem OBJ_q129_a3_MagnanimityOpposesHumility_counterfeit_sat :
    ∃ M_counter, OBJ_q129_a3_MagnanimityOpposesHumility M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfeitState with q129_a3_magnanimitasOpponiturHumilitati := petrusViator ≠ paulusViator },
    omega0_non_trivial_agents, ?_⟩
  intro hB
  exact (thm_II_II_q129_a3 _ hB).2.2.2.1 omega0_non_trivial_agents

/-! ### Mutant 3: `ST II-II, q. 129, a. 5` — Magnanimity as Subjective Part of Fortitude -/

/-- Objection mutant (`ST II-II, q. 129, a. 5`): claims magnanimity is a subjective part of fortitude. -/
def OBJ_q129_a5_MagnanimityIsSubjectivePart (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q129_a5_parsMagnanimitatis = .parsSubiectiva ∧
  M.q129_a5_magnanimitasEstParsSubiectivaFortitudinis

theorem OBJ_q129_a5_MagnanimityIsSubjectivePart_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q129_a5_MagnanimityIsSubjectivePart M := by
  intro M hB hMut
  exact (thm_II_II_q129_a5 M hB).2.2.2.2.1 hMut.1

theorem OBJ_q129_a5_MagnanimityIsSubjectivePart_counterfeit_sat :
    ∃ M_counter, OBJ_q129_a5_MagnanimityIsSubjectivePart M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfeitState with
    q129_a5_parsMagnanimitatis := .parsSubiectiva
    q129_a5_magnanimitasEstParsSubiectivaFortitudinis := Ω₀.agents.length = 2 },
    ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q129_a5 _ hB).2.2.2.2.1 rfl

/-! ### Mutant 4: `ST II-II, q. 129, a. 8` — Goods of Fortune Essential to Magnanimity -/

/-- Historical counter-position (`ST II-II, q. 129, a. 8`): claims goods of fortune belong essentially (`perSe`) to magnanimity. -/
def MUT_q129_a8_GoodsOfFortuneEssential (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q129_a8_bonaFortunaeSuntDeEssentiaMagnanimitatis ∧
  M.causalitasBonorumFortunae = .perSe

theorem MUT_q129_a8_GoodsOfFortuneEssential_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q129_a8_GoodsOfFortuneEssential M := by
  intro M hB hMut
  exact (thm_II_II_q129_a8 M hB).2.2.2.1 hMut.1

theorem MUT_q129_a8_GoodsOfFortuneEssential_counterfeit_sat :
    ∃ M_counter, MUT_q129_a8_GoodsOfFortuneEssential M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfeitState with
    q129_a8_bonaFortunaeSuntDeEssentiaMagnanimitatis := Ω₀.agents.length = 2
    causalitasBonorumFortunae := .perSe },
    ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q129_a8 _ hB).2.2.2.1 rfl

/-! ### Mutant 5: `ST II-II, qq. 130-131, a. 2` — Presumption and Ambition Opposed by Defect -/

/-- Counter-position (`ST II-II, q. 130, a. 2`; `q. 131, a. 2`): flips excess opposition into opposition by defect. -/
def MUT_q130_a2_PresumptionAndAmbitionByDefect (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q130_a2_praesumptioOpponiturPerDefectum ∧
  M.q131_a2_modusOppositionisAmbitionis = .perDefectum

theorem MUT_q130_a2_PresumptionAndAmbitionByDefect_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q130_a2_PresumptionAndAmbitionByDefect M := by
  intro M hB hMut
  exact (thm_II_II_q130_a2 M hB).2.2.2.2.2.1 hMut.1

theorem MUT_q130_a2_PresumptionAndAmbitionByDefect_counterfeit_sat :
    ∃ M_counter, MUT_q130_a2_PresumptionAndAmbitionByDefect M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfeitState with
    q130_a2_praesumptioOpponiturPerDefectum := Ω₀.agents.length = 2
    q131_a2_modusOppositionisAmbitionis := .perDefectum },
    ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q130_a2 _ hB).2.2.2.2.2.1 rfl

/-! ### Mutant 6: `ST II-II, q. 132, a. 3` — Vainglory Always a Mortal Sin -/

/-- Rigorist objection mutant (`ST II-II, q. 132, a. 3`): claims vainglory is always a mortal sin *ex genere*. -/
def OBJ_q132_a3_VaingloryAlwaysMortalSin (M : II_II_Q128_Q132_DeFortitudineState) : Prop :=
  M.q132_a3_inanisGloriaSemperEstPeccatumMortale

theorem OBJ_q132_a3_VaingloryAlwaysMortalSin_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q132_a3_VaingloryAlwaysMortalSin M := by
  intro M hB hMut
  exact (thm_II_II_q132_a3 M hB).2.2.2.1 hMut

theorem OBJ_q132_a3_VaingloryAlwaysMortalSin_counterfeit_sat :
    ∃ M_counter, OBJ_q132_a3_VaingloryAlwaysMortalSin M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfeitState with q132_a3_inanisGloriaSemperEstPeccatumMortale := Ω₀.agents.length = 2 },
    rfl, ?_⟩
  intro hB
  exact (thm_II_II_q132_a3 _ hB).2.2.2.1 rfl

end FormalSumma.Mutants.II_II_Q128_Q132_DeFortitudineMutants
