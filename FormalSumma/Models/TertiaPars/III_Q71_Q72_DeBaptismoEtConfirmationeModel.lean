import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q71_Q72_DeBaptismoEtConfirmatione

/-!
@provenance st_id="III.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Esse", "Virtus", "Gratia", "Motus", "Conveniens", "Ratio", "Natura", "CharacterSacramentalis", "CausaPrincipalis", "CausaInstrumentalis", "OrdoSacramentalis", "NecessariumExSuppositione", "Simpliciter", "SecundumQuid"]
@english_summary "Canonical witness model instantiating III_Q71_Q72_DeBaptismoEtConfirmationeState over Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving RespondeoBody across all 16 articles of ST III, qq. 71-72 with explicit non-triviality (|D| > 1)."
-/

namespace FormalSumma.Models.III_Q71_Q72_DeBaptismoEtConfirmationeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q71_Q72_DeBaptismoEtConfirmatione
open FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione

/-- Canonical universe witness bound directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming the witness inhabits `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` contains at least two distinct rational agents (`petrusViator ≠ paulusViator`,
so `|D| > 1`), ensuring non-degenerate predication across baptismal/confirmation characters,
sanctifying grace, and hierarchical orders.
-/
theorem witness_domain_gt_one : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

/-- Additional ontological distinctness witness from `Ω₀` (`|D_entitas| > 1`). -/
theorem witness_entities_distinct :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto :=
  omega0_non_trivial_entitates

/-- List of all 16 canonical `ArticulusId` entries from the cluster census. -/
def clusterArticleIds : List ArticulusId :=
  censusCluster.map (·.articulus)

/-- Resolution mode assigned to each canonical `(articulus, objIndex)` edge matching the 16 articles. -/
def edgeModus (a : ArticulusId) (i : Nat) : ModusResolutionis :=
  if (a = id_III_q72_a2 ∧ i = 2) ∨
     (a = id_III_q72_a3 ∧ i = 2) ∨
     (a = id_III_q72_a9 ∧ i = 3) then
    ModusResolutionis.distinguishedSecundumQuid
  else
    ModusResolutionis.refutedPremise

/-- Canonical `OrdoModalis` witness grounded in `Ω₀` keeping fittingness (`conveniens`) and
suppositional necessity distinct from absolute necessity. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p ∧ Ω₀.eucharistia = true
  conveniens                := fun p => p ∧ Ω₀.dimensioSust = true
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => ⟨h.1, rfl⟩
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h.1

/-- Canonical `DistinctioReEtRatione` witness grounded in `Ω₀` separating common sanctifying
grace (`idem re`) from the distinct rational aspects of baptismal and confirmational grace. -/
def witnessDistinctioGratiae : DistinctioReEtRatione Ratio where
  idemRe           := fun a b =>
    (a = b ∨ b = ⟨"gratia_baptismi_et_confirmationis"⟩) ∧
    petrusViator.graceAndHabits.sanctifyingGrace = true
  differensRatione := fun a b =>
    a ≠ b ∧ petrusViator.characters.baptism = true

/-- Canonical witness instantiation of `III_Q71_Q72_DeBaptismoEtConfirmationeState` grounded in `Ω₀`,
`petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`. -/
def witnessState : FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.III_Q71_Q72_DeBaptismoEtConfirmationeState where
  ip := defaultIP
  ordoModalis := witnessOrdoModalis
  distinctioGratiae := witnessDistinctioGratiae
  modusExorcismiCausalis := CausalitasModus.perSe
  analogiaSacramentalium := AnalogiaEntis.analogiaAttributionis

  -- Question 71: Preparatory Rites for Baptism (aa. 1-4)
  baptismusEstSacramentumFidei       := petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true
  catechismusPraecedereDebet         := Ω₀.agents.length = 2
  fidesExAudituAdultorum             := petrusViator ∈ Ω₀.agents ∧ paulusViator ∈ Ω₀.agents
  ecclesiaSuppletVicariamFidem       := fun g =>
    (g = CatechizandusGenus.infansSineUsuRationis ∨ g = CatechizandusGenus.adultusRationeUtens) ∧
    paulusViator ∈ Ω₀.agents

  exorcismusPraecedereDebet          := Ω₀.eucharistia = true
  opusSapiensPriusRemovetObex        := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  exorcismusComprimitDaemonem        := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus .angelusMichael
  exorcismusDispensabilisInCasu      := paulusViator.graceAndHabits.synderesis = true

  exorcismusNonEstSignumTantum       := Ω₀.dimensioSust = true
  exorcismusEfficitRemotionem        := fun _ => omega0Ontologia.habetPotentiamPass .panisSubstantia
  genusExorcismi                     := GenusSacramentalisActus.sacramentalePraeparatorium
  exorcismusConfertGratiamPrincip    := petrusViator = paulusViator

  catechizareEtExorcizareSacerdotis  := petrusViator.characters.orders = some OrdoSacramentalis.presbyter
  ministerUtInstrumentumSecundarium  := fun m =>
    m = ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    petrusViator.characters.orders = some OrdoSacramentalis.presbyter
  ministriInferioresSubSacerdote     := OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.presbyter

  -- Question 72: The Sacrament of Confirmation (aa. 1-12)
  confirmatioEstVerumSacramentum     := petrusViator.characters.confirmation = true
  distinctaAGenerationePerAugment    := petrusViator.characters.confirmation ≠ paulusViator.characters.confirmation
  confirmatioConfertRoburSpiritus    := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  necessitasConfirmationisQual       := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusSacramentalis.necessitasAdPerfectionemSalutis ∧
      x = RespectusSacramentalis.necessitasConfirmationis
  }

  chrismaEstConveniensMateria        := omega0Ontologia.materiaPrima .panisSubstantia
  chrismaComponiturEx                := fun c =>
    (c = ComponentumChrismatis.oleumOlivae ∨ c = ComponentumChrismatis.balsamum) ∧
    Ω₀.dimensioSust = true
  materiaConfirmationisQual          := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusSacramentalis.materiaCompositaChrismatis ∧
      x = RespectusSacramentalis.chrismaUtMateria
  }

  consecratioChrismatisNecessaria    := Ω₀.eucharistia = true
  christusNonUsusUnctioneVisibili    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  chrismaRequiritFormamInstrumenti   := omega0Ontologia.formaSubstantialis .panisSubstantia
  consecratioChrismatisQual          := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusSacramentalis.consecratioPraeambulaUtInstrumentum ∧
      x = RespectusSacramentalis.consecratioChrismatis
  }

  formaConfirmationisConveniens      := omega0Ontologia.formaSubstantialis .angelusMichael
  formaExprimit                      := fun _ => petrusViator.characters.confirmation = true
  verbaFormaeSpecificant             := petrusViator ∈ Ω₀.agents

  confirmatioImprimitCharacterem     := petrusViator.characters.confirmation = true
  characterPotentiaAdPugnam          := petrusViator.graceAndHabits.infusedVirtues = true
  characterConfirmationisIndeleb     := ∀ g m,
    (stepActus petrusViator g m).characters.confirmation = petrusViator.characters.confirmation

  characterPraesupponitBaptismum     := petrusViator.characters.baptism = true
  augmentumPraesupponitGen           := paulusViator.characters.baptism = true
  potestasDeiNonAlligaturSacr        := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  validitasConfirmationisSubiecti    := fun s =>
    s ≠ SubiectumConfirmationis.nonBaptizatus ∧ Ω₀.eucharistia = true

  confirmatioConfertGratiam          := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  missioSpiritusSemperCumGratia      := (stepGratia paulusViator).graceAndHabits.charity = true
  additSpecialemGratiamRoboris       := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true

  confirmatioDandaOmnibusBapt        := petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true
  competitSubiecto                   := fun s =>
    s ≠ SubiectumConfirmationis.nonBaptizatus ∧ Ω₀.dimensioSust = true
  animaIndifferensAetatiEtSexui      := omega0Ontologia.formaSubstantialis (.homo petrusViator)

  confirmatioDandaInFronte           := petrusViator.characters.confirmation = true
  fronsSedesPudorisEtTimoris         := petrusViator.graceAndHabits.charity = true
  locusUnctionisQual                 := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusSacramentalis.locusFrontisPropterPudoremEtTimorem ∧
      x = RespectusSacramentalis.unctioConfirmationis
  }

  confirmandusIndigetPatrino         := Ω₀.agents.length = 2
  patrinusIpseConfirmatusDebet       := petrusViator.characters.confirmation = true
  sustentatioUtTironisInMilitia      := petrusViator.ecclesialBonds.vows = true

  confirmatioPerSolosEpiscoposOrd    := OrdoSacramentalis.episcopus ≠ OrdoSacramentalis.presbyter
  ultimaConsummatioSupremaeArti      := OrdoSacramentalis.episcopus ≠ OrdoSacramentalis.diaconus
  ministerConfirmationisOrdo         := fun o => o = OrdoSacramentalis.episcopus
  dispensatioPapalisQual             := {
    simpliciter  := fun r => r = RespectusSacramentalis.potestasOrdinariaEpiscopi
    secundumQuid := fun r x =>
      r = RespectusSacramentalis.plenitudoPotestatisPapalis ∧
      x = RespectusSacramentalis.plenitudoPotestatisPapalis
  }

  ritusConfirmationisConveniens      := Ω₀.eucharistia = true
  praesentiaChristiPromissa          := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  elementumRitusServatur             := fun _ => Ω₀.eucharistia = true

  -- Dialectical Disputatio state
  respondeoHold := fun a => a ∈ clusterArticleIds
  sedContraHold := fun a n => a ∈ clusterArticleIds ∧ n = 1
  responsioHold := fun a j => a ∈ clusterArticleIds ∧ 1 ≤ j ∧ j ≤ 4
  obiectioHold  := fun _ _ => petrusViator = paulusViator
  nexusResolvit := fun n =>
    n.resIndex = some n.objIndex ∧
    1 ≤ n.objIndex ∧
    n.objIndex ≤ 4 ∧
    n.modus = edgeModus n.articulus n.objIndex ∧
    n.articulus ∈ clusterArticleIds

private theorem witness_disputatio_sound : DisputatioSoundness witnessState := by
  refine ⟨?_, ?_, ?_⟩
  · intro a i j h
    rcases h with ⟨hRes, hLo, hHi, _, hMem⟩
    have hij : j = i := Option.some.inj hRes
    subst hij
    exact ⟨⟨hMem, hLo, hHi⟩, omega0_non_trivial_agents⟩
  · intro a i j h
    rcases h with ⟨hRes, hLo, hHi, _, hMem⟩
    have hij : j = i := Option.some.inj hRes
    subst hij
    exact ⟨⟨hMem, hLo, hHi⟩, omega0_non_trivial_agents⟩
  · intro a i h
    rcases h with ⟨hNone, _⟩
    cases hNone

private theorem witness_ip_active : ImplicitPremisesActive witnessState :=
  defaultIP_all_hold

private theorem w_resp (a : ArticulusId) (h : a ∈ clusterArticleIds) :
    witnessState.respondeoHold a := h

private theorem w_sed (a : ArticulusId) (h : a ∈ clusterArticleIds) :
    witnessState.sedContraHold a 1 := ⟨h, rfl⟩

private theorem w_edge (a : ArticulusId) (i : Nat) (m : ModusResolutionis)
    (hLo : 1 ≤ i) (hHi : i ≤ 4) (hMod : m = edgeModus a i) (hMem : a ∈ clusterArticleIds) :
    witnessState.nexusResolvit ⟨a, i, some i, m⟩ :=
  ⟨rfl, hLo, hHi, hMod, hMem⟩

/-- Main soundness theorem: `witnessState` (grounded in `Ω₀`) satisfies the restrictive
cluster-wide `RespondeoBody` across all 16 articles of `ST III, qq. 71-72`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody witnessState := by
  refine ⟨witness_disputatio_sound, witness_ip_active,
    ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- III.q71.a1
  · exact ⟨⟨rfl, rfl⟩, rfl, ⟨by simp [Ω₀], by simp [Ω₀]⟩,
      ⟨Or.inl rfl, by simp [Ω₀]⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q71.a2
  · exact ⟨rfl, rfl, (by intro h; cases h), rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q71.a3
  · exact ⟨rfl, (by intro h; cases h), (by intro h; cases h), rfl, omega0_non_trivial_agents, rfl, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q71.a4
  · exact ⟨rfl, ⟨rfl, rfl⟩, (by intro h; cases h.1), (by intro h; cases h),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q72.a1
  · exact ⟨rfl, (by dsimp [witnessState]; decide), rfl,
      omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      ⟨rfl, rfl⟩, (fun h => omega0_non_trivial_agents h.2),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q72.a2
  · exact ⟨trivial, ⟨Or.inl rfl, rfl⟩, ⟨Or.inr rfl, rfl⟩, omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q72.a3
  · exact ⟨rfl, rfl, trivial, omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q72.a4
  · exact ⟨trivial, rfl, rfl, rfl, (by dsimp [witnessState]; decide),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q72.a5
  · exact ⟨rfl, rfl, (fun g m => congrArg (·.confirmation) (stepActus_preserves_characters petrusViator g m)),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q72.a6
  · exact ⟨rfl, rfl, rfl, ⟨(by intro h; cases h), rfl⟩, ⟨(by intro h; cases h), rfl⟩, (fun h => h.1 rfl),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q72.a7
  · exact ⟨rfl, rfl, rfl, ⟨Or.inr rfl, rfl⟩, ⟨(by dsimp [witnessState, witnessDistinctioGratiae]; decide), rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q72.a8
  · exact ⟨⟨rfl, rfl⟩, ⟨(by intro h; cases h), rfl⟩, ⟨(by intro h; cases h), rfl⟩, ⟨(by intro h; cases h), rfl⟩,
      (fun h => h.1 rfl), trivial,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q72.a9
  · exact ⟨rfl, rfl, omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q72.a10
  · exact ⟨rfl, rfl, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q72.a11
  · exact ⟨(by intro h; cases h), (by intro h; cases h), rfl, (by intro h; cases h), (by intro h; cases h),
      rfl, ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q72.a12
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩

end FormalSumma.Models.III_Q71_Q72_DeBaptismoEtConfirmationeModel
