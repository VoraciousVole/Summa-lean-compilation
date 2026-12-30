import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q128_Q132_DeFortitudine

/-!
@provenance st_id="II-II.q128.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Magnanimitas", "Fiducia", "Securitas", "Praesumptio", "Ambitio", "Gloria", "InanisGloria", "Virtus", "Vitium", "PeccatumMortale", "MediumRationis", "Habitus", "Esse", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "ActusHumanus", "Conveniens", "UltimusFinis"]
@english_summary "Canonical Ω₀ witness model for II_II_Q128_Q132_DeFortitudine proving non-vacuity of RespondeoBody (all 18 articles across ST II-II qq. 128-132, including the non-bijective Disputatio at II-II.q129.a5) over distinct rational agents petrusViator and paulusViator."
-/
namespace FormalSumma.Models.II_II_Q128_Q132_DeFortitudineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q128_Q132_DeFortitudine
open FormalSumma.Adjudicated.II_II_Q128_Q132_DeFortitudine

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) has strictly more than one rational agent (`|D| > 1`:
`petrusViator ≠ paulusViator` and `witnessUniverse.agents.length = 2 > 1`)
and separates uncreated `ActusPurus` from composite rational creatures in `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus .deusActusPurus ≠
      omega0Ontologia.gradus (.homo petrusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · decide
  · decide

private def witnessNumObiectiones (a : ArticulusId) : Nat :=
  if a = id_II_II_q128_a1 then 7
  else if a = id_II_II_q129_a3 then 5
  else 3

private def witnessNumSedContra (a : ArticulusId) : Nat :=
  if a = id_II_II_q128_a1 then 0 else 1

private def witnessNumResponsiones (a : ArticulusId) : Nat :=
  if a = id_II_II_q128_a1 then 7
  else if a = id_II_II_q129_a3 then 5
  else 3

private def witnessResolvitBool (a : ArticulusId) (res obj : Nat) (m : ModusResolutionis) : Bool :=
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

/-- Canonical `II_II_Q128_Q132_DeFortitudineState` witness grounded in `Ω₀`, `petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`. -/
def witnessState : II_II_Q128_Q132_DeFortitudineState where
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

  -- Quaestio 128 (positive assertions grounded in Ω₀ / petrusViator; negated assertions false in Ω₀)
  q128_a1_partesFortitudinisIntegralesEtPotentiales := witnessUniverse.agents.length = 2
  q128_a1_nullaePartesSubiectivaeObMateriamMortis   := petrusViator ≠ paulusViator
  q128_a1_aggrediPerFiduciamEtMagnificentiam        := petrusViator.graceAndHabits.acquiredJustice = true
  q128_a1_sustinerePerPatientiamEtPerseverantiam    := petrusViator.graceAndHabits.infusedVirtues = true
  q128_a1_quinqueModiAristotelisDeficiuntAVirtute   := paulusViator.graceAndHabits.charity = false
  q128_a1_fortitudoHabetPartesSubiectivas           := petrusViator = paulusViator
  q128_a1_quinqueModiAristotelisSuntVeraVirtusSimpliciter := paulusViator.graceAndHabits.charity = true

  -- Quaestio 129
  q129_a1_magnanimitasImportatExtensionemAdMagna    := witnessUniverse.agents.length = 2
  q129_a1_honorEstMaximumBonorumExteriorum          := petrusViator.statusViae = .inVia
  q129_a1_magnanimitasEstCircaHonores               := petrusViator.graceAndHabits.acquiredJustice = true
  q129_a1_magnanimitasNonEstCircaHonores            := petrusViator = paulusViator

  q129_a2_virtusEstPerfectioTendensInMaximum        := witnessUniverse.agents.length = 2
  q129_a2_magnanimitasPrincipaliterCircaMagnosHonores := petrusViator.graceAndHabits.infusedVirtues = true
  q129_a2_utiturModeratisHonoribusExConsequenti     := petrusViator.graceAndHabits.synderesis = true
  q129_a2_magnanimitasTenditAdParvosHonoresUtFinemProprium := petrusViator = paulusViator

  q129_a3_virtusHumanaServatBonumRationis           := petrusViator.graceAndHabits.synderesis = true
  q129_a3_magnanimitasEstVirtusMoralis              := petrusViator.graceAndHabits.acquiredJustice = true
  q129_a3_magnanimitasCompatibilisCumHumilitate     := petrusViator.graceAndHabits.charity = true
  q129_a3_magnanimitasOpponiturHumilitati           := petrusViator = paulusViator

  q129_a4_virtusSpecialisPonitModumInDeterminataMateria := witnessUniverse.agents.length = 2
  q129_a4_magnanimitasEstVirtusSpecialis            := petrusViator.graceAndHabits.acquiredJustice = true
  q129_a4_distinguiturAVirtuteCircaHonoresMediocres := petrusViator ≠ paulusViator
  q129_a4_magnanimitasEstVirtusGeneralisSineMateriaPropria := petrusViator = paulusViator

  q129_a5_principalisVirtusHabetPraecipuamDifficultatem := witnessUniverse.agents.length = 2
  q129_a5_magnanimitasEstParsPotentialisFortitudinis := petrusViator.graceAndHabits.acquiredJustice = true
  q129_a5_communicatInFirmitateAnimiInArduis        := petrusViator.graceAndHabits.infusedVirtues = true
  q129_a5_parsMagnanimitatis                        := .parsPotentialis
  q129_a5_magnanimitasEstParsSubiectivaFortitudinis := petrusViator = paulusViator

  q129_a6_fiduciaAssumiturExFide                    := petrusViator.characters.baptism = true
  q129_a6_fiduciaImportatRoburSpeiInArduis          := petrusViator.graceAndHabits.infusedVirtues = true
  q129_a6_fiduciaPertinetAdMagnanimitatem           := witnessUniverse.agents.length = 2
  q129_a6_fiduciaEstIdemQuodFidesTheologica         := petrusViator = paulusViator

  q129_a7_timorFacitConsiliativosSecundumRhetoricam := witnessUniverse.agents.length = 2
  q129_a7_securitasExcluditTimoremPerturbantem      := petrusViator.graceAndHabits.synderesis = true
  q129_a7_securitasPertinetAdMagnanimitatem         := petrusViator.graceAndHabits.acquiredJustice = true
  q129_a7_securitasExcluditOmnemPrudentiamConsilii  := petrusViator = paulusViator

  q129_a8_magnanimitasRespicitHonoremEtMagnaOpera   := petrusViator.graceAndHabits.acquiredJustice = true
  q129_a8_bonaFortunaeConferuntOrganicePerAccidens  := witnessUniverse.eucharistia = true
  q129_a8_virtuosusSineFortunaManetMagnanimus       := petrusViator ≠ paulusViator
  q129_a8_bonaFortunaeSuntDeEssentiaMagnanimitatis  := petrusViator = paulusViator

  -- Quaestio 130
  q130_a1_naturaOrdinaturARationeDivina             := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q130_a1_actusDebetProportionariVirtutiAgentis     := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  q130_a1_praesumptioEstPeccatum                    := paulusViator.graceAndHabits.charity = false
  q130_a1_praesumptioEstActusVirtuosusMagnanimitatis := petrusViator = paulusViator

  q130_a2_magnanimitasObservatMediumRationis        := petrusViator.graceAndHabits.acquiredJustice = true
  q130_a2_praesumptioExceditProportionemPropriaeVirtutis := paulusViator.graceAndHabits.acquiredJustice = false
  q130_a2_praesumptioOpponiturMagnanimitatiPerExcessum := witnessUniverse.agents.length = 2
  q130_a2_modusOppositionisPraesumptionis           := .perExcessum
  q130_a2_praesumptioOpponiturPerDefectum           := petrusViator = paulusViator

  -- Quaestio 131
  q131_a1_honorTestificaturExcellentiam             := petrusViator.graceAndHabits.acquiredJustice = true
  q131_a1_ambitioEstInordinatusAppetitusHonoris     := paulusViator.graceAndHabits.charity = false
  q131_a1_ambitioEstPeccatum                        := paulusViator.graceAndHabits.sanctifyingGrace = false
  q131_a1_ambitioEstSemperLicita                    := petrusViator = paulusViator

  q131_a2_ambitioOpponiturMagnanimitatiPerExcessum  := witnessUniverse.agents.length = 2
  q131_a2_pusillanimitasOpponiturPerDefectum        := petrusViator ≠ paulusViator
  q131_a2_modusOppositionisAmbitionis               := .perExcessum
  q131_a2_ambitioOpponiturPerDefectum               := petrusViator = paulusViator

  -- Quaestio 132
  q132_a1_gloriaSignificatClaritatemNotitiae        := witnessUniverse.agents.length = 2
  q132_a1_appetitusGloriaeOrdinatusAdDeumVelProximumLicitus := petrusViator.graceAndHabits.charity = true
  q132_a1_inanisGloriaEstPeccatum                   := paulusViator.graceAndHabits.charity = false
  q132_a1_omnisAppetitusGloriaeEstPeccatum          := petrusViator = paulusViator

  q132_a2_gloriaEstEffectusHonorisEtLaudis          := witnessUniverse.agents.length = 2
  q132_a2_inanisGloriaOpponiturIndirecteMagnanimitati := petrusViator ≠ paulusViator
  q132_a2_inanisGloriaNulloModoOpponiturMagnanimitati := petrusViator = paulusViator

  q132_a3_peccatumMortaleExGenereOpponiturCaritati  := petrusViator.graceAndHabits.charity = true
  q132_a3_inanisGloriaNonSemperEstMortale           := paulusViator.graceAndHabits.synderesis = true
  q132_a3_inanisGloriaFitMortaleQuandoPraeferturDeo := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q132_a3_inanisGloriaSemperEstPeccatumMortale      := petrusViator = paulusViator

  q132_a4_inanisGloriaEstVitiumCapitale             := witnessUniverse.agents.length = 2
  q132_a4_distinguiturASuperbiaSecundumGregorium    := petrusViator ≠ paulusViator
  q132_a4_ordinatAliosActusAdOstentationem          := paulusViator.graceAndHabits.charity = false
  q132_a4_inanisGloriaNonEstVitiumCapitale          := petrusViator = paulusViator

  q132_a5_filiaeOriunturExFineOstentationis        := witnessUniverse.agents.length = 2
  q132_a5_septemFiliaeConvenienterAssignantur       := petrusViator.graceAndHabits.synderesis = true
  q132_a5_modusOstentationisIactantiae              := .directeInVerbisVelFactis
  q132_a5_modusOstentationisPertinaciae             := .indirectePerNonCessionem
  q132_a5_filiaeInanisGloriaeNonRedundantesAdOstentationem := petrusViator = paulusViator

  -- Disputatio topology
  numObiectiones            := witnessNumObiectiones
  numSedContra              := witnessNumSedContra
  numResponsiones           := witnessNumResponsiones
  resolvit                  := fun a r o m => witnessResolvitBool a r o m = true
  estArticulusNonBijectivus := fun a => (a == id_II_II_q129_a5) = true

/-- Non-vacuity witness: `witnessState` satisfies every article clause and Disputatio constraint in `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q128.a1
    refine ⟨rfl, rfl, omega0_non_trivial_agents, rfl, rfl, rfl, omega0_non_trivial_agents,
      fun h => Bool.noConfusion h, by exact id, ⟨rfl, rfl⟩,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q129.a1
    refine ⟨rfl, rfl, rfl, omega0_non_trivial_agents,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q129.a2
    refine ⟨rfl, rfl, rfl, omega0_non_trivial_agents, by exact id, ⟨rfl, rfl⟩,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q129.a3
    refine ⟨rfl, rfl, rfl, omega0_non_trivial_agents, rfl, rfl, by exact id,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q129.a4
    refine ⟨rfl, rfl, omega0_non_trivial_agents, omega0_non_trivial_agents,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q129.a5 (non-bijective Disputatio)
    refine ⟨rfl, rfl, rfl, rfl, omega0_non_trivial_agents, rfl, by dsimp [witnessState]; decide,
      ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q129.a6
    refine ⟨rfl, rfl, rfl, omega0_non_trivial_agents,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q129.a7
    refine ⟨rfl, rfl, rfl, omega0_non_trivial_agents,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q129.a8
    refine ⟨rfl, rfl, omega0_non_trivial_agents, omega0_non_trivial_agents, rfl, by exact id, ⟨rfl, rfl⟩,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q130.a1
    refine ⟨rfl, fun h => EntitasUniversi.noConfusion h, rfl, omega0_non_trivial_agents, rfl,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q130.a2
    refine ⟨rfl, rfl, rfl, rfl, omega0_non_trivial_agents,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q131.a1
    refine ⟨rfl, rfl, rfl, omega0_non_trivial_agents,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q131.a2
    refine ⟨rfl, omega0_non_trivial_agents, rfl, omega0_non_trivial_agents,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q132.a1
    refine ⟨rfl, rfl, rfl, omega0_non_trivial_agents, by exact id, ⟨rfl, rfl⟩,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q132.a2
    refine ⟨rfl, omega0_non_trivial_agents, omega0_non_trivial_agents,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q132.a3
    refine ⟨rfl, rfl, rfl, omega0_non_trivial_agents, rfl, by exact id, ⟨rfl, rfl⟩,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q132.a4
    refine ⟨rfl, omega0_non_trivial_agents, rfl, omega0_non_trivial_agents,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- q132.a5
    refine ⟨rfl, rfl, rfl, rfl, omega0_non_trivial_agents,
      ⟨fun h => Bool.noConfusion h, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩

end FormalSumma.Models.II_II_Q128_Q132_DeFortitudineModel
