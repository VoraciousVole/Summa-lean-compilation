import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae

/-!
@provenance st_id="III.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Esse", "Substantia", "Concomitantia", "Sacramentum", "SanguisChristi", "Natura", "Accidens", "SecundumSe", "PerSe", "PerAccidens", "Persona", "Conveniens", "Intentio", "Virtus"]
@english_summary "Canonical witness model instantiating III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState over Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving RespondeoBody across all 14 articles of ST III, qq. 76 and 78 with explicit non-triviality (|D| > 1)."
-/

namespace FormalSumma.Models.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae
open FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae

/-- Canonical universe witness bound directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming the witness inhabits `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` contains at least two distinct rational agents (`petrusViator ≠ paulusViator`,
so `|D| > 1`), ensuring non-degenerate predication across Eucharistic presence, concomitance,
and sacramental form.
-/
theorem witness_domain_gt_one : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

/-- Additional ontological distinctness witness from `Ω₀` (`|D_entitas| > 1`). -/
theorem witness_entities_distinct :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto :=
  omega0_non_trivial_entitates

/-- List of all 14 canonical `ArticulusId` entries from the cluster census. -/
def clusterArticleIds : List ArticulusId :=
  censusCluster.map (·.articulus)

/-- Resolution mode assigned to each canonical `(articulus, objIndex)` edge matching the 14 articles. -/
def edgeModus (a : ArticulusId) (i : Nat) : ModusResolutionis :=
  if (a = id_III_q76_a2 ∧ i = 3) ∨
     (a = id_III_q76_a4 ∧ i = 1) ∨
     (a = id_III_q76_a6 ∧ i = 1) ∨
     (a = id_III_q76_a8 ∧ i = 2) ∨
     (a = id_III_q78_a3 ∧ i = 1) ∨
     (a = id_III_q78_a3 ∧ i = 3) ∨
     (a = id_III_q78_a6 ∧ i = 2) then
    ModusResolutionis.distinguishedSecundumQuid
  else
    ModusResolutionis.refutedPremise

/-- Canonical `OrdoModalis` witness grounded in `Ω₀` keeping fittingness and possibility
distinct from absolute necessity. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p ∧ Ω₀.eucharistia = true
  conveniens                := fun p => p ∧ Ω₀.dimensioSust = true
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => ⟨h.1, rfl⟩
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h.1

private def entCorpusChristi : EntitasUniversi := .homo { petrusViator with personId := 10 }
private def entSanguisChristi : EntitasUniversi := .homo { petrusViator with personId := 11 }
private def entAnimaChristi : EntitasUniversi := .homo { petrusViator with personId := 12 }
private def entDimensioChristi : EntitasUniversi := .homo { petrusViator with personId := 13 }
private def entSpeciesVini : EntitasUniversi := .homo { paulusViator with personId := 14 }
private def entFormaPanis : EntitasUniversi := .homo { paulusViator with personId := 15 }
private def entFormaVini : EntitasUniversi := .homo { paulusViator with personId := 16 }

private def witnessStatusConsecrationis : StatusConsecrationis EntitasUniversi where
  substantiaPanisAnte      := omega0Ontologia.materiaPrima .panisSubstantia
  substantiaPanisPost      := omega0Ontologia.inhaerentiaActualis .speciesEucharisticaSineSubiecto
  corpusChristiVerumPost   := Ω₀.eucharistia = true
  annihilatioPanis         := petrusViator = paulusViator
  accidentiaPanisRemanent  := omega0Ontologia.aptitudoAdSubiectum .speciesEucharisticaSineSubiecto
  dimensioQuantitativaSust := Ω₀.dimensioSust = true
  estConversioTotalis      := Ω₀.eucharistia = true

/-- Canonical witness instantiation of `III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState`
grounded in `Ω₀`, `petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`. -/
def witnessState :
    FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeState where
  ip               := defaultIP
  U                := EntitasUniversi
  ontologia        := omega0Ontologia
  ordoModalis      := witnessOrdoModalis
  statusPanis      := witnessStatusConsecrationis
  statusVini       := witnessStatusConsecrationis
  mediumCognitivum := ⟨entCorpusChristi, .speciesEucharisticaSineSubiecto⟩

  corpusChristiVerum      := entCorpusChristi
  sanguisChristi          := entSanguisChristi
  animaChristi            := entAnimaChristi
  divinitasChristi        := .deusActusPurus
  dimensioCorporisChristi := entDimensioChristi
  speciesPanis            := .speciesEucharisticaSineSubiecto
  speciesVini             := entSpeciesVini
  formaPanis              := entFormaPanis
  formaVini               := entFormaVini
  sacramentum             := .panisSubstantia

  esseChristi         := ⟨.deusActusPurus⟩
  naturaHumanaChristi := ⟨.homo petrusViator⟩
  suppositumChristi   := ⟨.deusActusPurus⟩

  predConcomitantiaSanguinis := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusQ76Q78.quoadRealemConcomitantiam ∧ x = entSanguisChristi
  }
  predDimensioChristi := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusQ76Q78.quoadModumSubstantiae ∧ x = entDimensioChristi
  }
  predMotusChristi := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusQ76Q78.quoadMotumSpecierumPerAccidens ∧ x = entCorpusChristi
  }
  predApparitioMiraculosa := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusQ76Q78.quoadSpeciemMiraculosamExteriorem ∧ x = entCorpusChristi
  }
  predFormaCalicis := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusQ76Q78.quoadContinensProContento ∧ x = entFormaVini
  }
  predClausulaeVini := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusQ76Q78.quoadExpositionemEffectusEtPassionis ∧ x = entFormaVini
  }
  predEffectusPriorPanis := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusQ76Q78.quoadEffectumPropriumInstantaneum ∧ x = entFormaPanis
  }

  parsSpecieiConsecrata := fun p =>
    p = .speciesEucharisticaSineSubiecto ∨ p = entSpeciesVini

  -- Question 76, Article 1
  totusChristusSubSacramento   := Ω₀.eucharistia = true
  unioHypostaticaInseparabilis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  praesentiaSubSpecie          := fun sp ent mod =>
    (sp = SpeciesEucharistica.speciesPanis ∧ ent = entCorpusChristi ∧
      mod = ModusExistentiaeInSacramento.exViSacramenti) ∨
    (sp = SpeciesEucharistica.speciesPanis ∧ ent = entAnimaChristi ∧
      mod = ModusExistentiaeInSacramento.exNaturaliConcomitantia) ∨
    (sp = SpeciesEucharistica.speciesPanis ∧ ent = .deusActusPurus ∧
      mod = ModusExistentiaeInSacramento.exNaturaliConcomitantia) ∨
    (sp = SpeciesEucharistica.speciesPanis ∧ ent = entSanguisChristi ∧
      mod = ModusExistentiaeInSacramento.exNaturaliConcomitantia) ∨
    (sp = SpeciesEucharistica.speciesVini ∧ ent = entSanguisChristi ∧
      mod = ModusExistentiaeInSacramento.exViSacramenti) ∨
    (sp = SpeciesEucharistica.speciesVini ∧ ent = entCorpusChristi ∧
      mod = ModusExistentiaeInSacramento.exNaturaliConcomitantia)

  -- Question 76, Article 2
  totusChristusSubUtraqueSpecie := fun _ => Ω₀.eucharistia = true
  distinctioViEtConcomitantia   := petrusViator ≠ paulusViator

  -- Question 76, Article 3
  totusChristusSubQualibetParteSpecierum     := Ω₀.eucharistia = true ∧ Ω₀.dimensioSust = true
  totusChristusInParte                        := fun p =>
    p = .speciesEucharisticaSineSubiecto ∨ p = entSpeciesVini
  conversionisTerminusEstSubstantiaNonDimensio := omega0Ontologia.formaSubstantialis .panisSubstantia
  corpusChristiInPartibusPerModumQuantitatis   := petrusViator = paulusViator
  anteFractionemInPartibusPotentiaNonActu      := omega0Ontologia.habetPotentiamPass .panisSubstantia

  -- Question 76, Article 4
  dimensioCorporisChristiTotaInSacramento := Ω₀.dimensioSust = true
  praesentiaDimensionisChristi            := fun m =>
    m = ModusExistentiaeInSacramento.exNaturaliConcomitantia ∨
    m = ModusExistentiaeInSacramento.perModumSubstantiae

  -- Question 76, Article 5
  corpusChristiInSacramentoLocaliter           := petrusViator = paulusViator
  corpusChristiInSacramentoPerModumSubstantiae := Ω₀.eucharistia = true
  commensuratioLociEtDimensionumChristi        := petrusViator = paulusViator
  corpusChristiInCaeloLocaliter                := Ω₀.agents.length = 2
  pluraLocaCircumscriptiveSimul                := fun _ => petrusViator = paulusViator

  -- Question 76, Article 6
  corpusChristiMoveturPerSe                   := petrusViator = paulusViator
  corpusChristiMoveturPerAccidensSecundumSpecies := Ω₀.eucharistia = true
  modusMotusSacramentalis                     := CausalitasModus.perAccidens
  corpusChristiImmobileInCaelo                := omega0Ontologia.esseIdemCumEssentia .deusActusPurus

  -- Question 76, Article 7
  corpusChristiSubSacramentoVideturOculoCorporali   :=
    omega0Ontologia.inhaerentiaActualis .speciesEucharisticaSineSubiecto
  corpusChristiSubSacramentoVideturOculoGlorificato :=
    omega0Ontologia.inhaerentiaActualis .speciesEucharisticaSineSubiecto
  corpusChristiSubSacramentoVideturOculoIntellectivo :=
    petrusViator.graceAndHabits.synderesis = true
  oculusCorporalisVidetTantumAccidentiaExteriora    :=
    omega0Ontologia.aptitudoAdSubiectum .speciesEucharisticaSineSubiecto

  -- Question 76, Article 8
  verumCorpusChristiRemanetInApparitioneMiraculosa := Ω₀.eucharistia = true
  modusApparitionisValet := fun m =>
    m = ModusApparitionisMiraculosae.immutatioOculiVidentis ∨
    m = ModusApparitionisMiraculosae.formatioSpecieiExteriorisMiraculosa
  speciesSacramentalesPropriaeTollunturInApparitione := petrusViator = paulusViator

  -- Question 78, Article 1
  formaEucharistiaeEstVerbaConsecrationis             := Ω₀.eucharistia = true
  formaConsecrationisPanisEstHocEstCorpusMeum         := Ω₀.eucharistia = true
  formaConsecrationisViniEstHicEstCalixSanguinisMei   := Ω₀.eucharistia = true
  sacramentumPerficiturInConsecrationeNonTantumInUsu  :=
    petrusViator.characters.orders = some OrdoSacramentalis.presbyter
  verbaProferunturExPersonaChristi                    :=
    petrusViator.characters.orders = some OrdoSacramentalis.presbyter

  -- Question 78, Article 2
  formaPanisConveniens                     := Ω₀.dimensioSust = true
  significatioConversionisPanisCompleta    := Ω₀.eucharistia = true
  particulaEnimDeEssentiaFormaePanis       := petrusViator = paulusViator
  verbumSubstantivumEstSignificatPraesens := Ω₀.eucharistia = true

  -- Question 78, Article 3
  formaViniConveniens                       := Ω₀.dimensioSust = true
  calixSignificatContentumPerMetonymiam     := Ω₀.eucharistia = true
  parsEssentialisFormaeVini                 := Ω₀.eucharistia = true
  clausulaeAdditaeExplicantEffectumPassionis := Ω₀.eucharistia = true

  -- Question 78, Article 4
  virtusCreataInstrumentalisInVerbisFormae := omega0Ontologia.habetPotentiamPass .panisSubstantia
  virtusVerborumModus                      := ModusCausalitatisSacramentalis.causaInstrumentalis
  virtusInVerbisDerivaturADivinitateChristi := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  verbaSuntTantumSignaNudaSineVirtute      := petrusViator = paulusViator
  virtusInVerbisTransitCumProlatione       := omega0Ontologia.habetPotentiamPass .panisSubstantia

  -- Question 78, Article 5
  locutionesConsecrationisSuntVerae             := Ω₀.eucharistia = true
  modusLocutionisEst                            := fun m =>
    m = ModusLocutionisVeritatis.enuntiatioFactivaVeritatis
  pronomenHocDemonstratSubstantiamIndeterminate := omega0Ontologia.materiaPrima .panisSubstantia
  veritasLocutionisPraeceditUltimumInstans      := petrusViator = paulusViator
  veritasEfficiturInUltimoInstantiProlationis   := Ω₀.eucharistia = true

  -- Question 78, Article 6
  formaPanisConsecratAnteFormamVini            := Ω₀.eucharistia = true
  unaquaequeFormaHabetPropriamVirtutemInstantaneam := Ω₀.eucharistia = true
  formaPanisExpectatFormamViniAdSuumEffectum   := petrusViator = paulusViator
  ambaeFormaePertinentAdIntegritatemSacrificii := Ω₀.eucharistia = true ∧ Ω₀.dimensioSust = true

  -- Dialectical Disputatio state
  obiectioHold  := fun _ _ => petrusViator = paulusViator
  sedContraHold := fun a n => a ∈ clusterArticleIds ∧ n = 1
  respondeoHold := fun a => a ∈ clusterArticleIds
  responsioHold := fun a j => a ∈ clusterArticleIds ∧ 1 ≤ j ∧ j ≤ 9
  nexusResolvit := fun n =>
    n.resIndex = n.objIndex ∧
    1 ≤ n.objIndex ∧
    n.objIndex ≤ 9 ∧
    n.modus = edgeModus n.articulus n.objIndex ∧
    n.articulus ∈ clusterArticleIds

private theorem witness_ip_active : ImplicitPremisesActive witnessState :=
  defaultIP_all_hold

private theorem witness_disputatio_sound : DisputatioSound witnessState := by
  refine ⟨?_, ?_⟩
  · intro a i j h
    rcases h with ⟨hRes, hLo, hHi, _, hMem⟩
    dsimp [witnessState] at hRes hLo hHi hMem
    rw [hRes]
    exact ⟨⟨hMem, hLo, hHi⟩, omega0_non_trivial_agents⟩
  · intro a i j h
    rcases h with ⟨hRes, hLo, hHi, _, hMem⟩
    dsimp [witnessState] at hRes hLo hHi hMem
    rw [hRes]
    exact ⟨⟨hMem, hLo, hHi⟩, omega0_non_trivial_agents⟩

private theorem w_resp (a : ArticulusId) (h : a ∈ clusterArticleIds) :
    witnessState.respondeoHold a := h

private theorem w_sed (a : ArticulusId) (h : a ∈ clusterArticleIds) :
    witnessState.sedContraHold a 1 := ⟨h, rfl⟩

private theorem w_edge (a : ArticulusId) (i : Nat) (m : ModusResolutionis)
    (hLo : 1 ≤ i) (hHi : i ≤ 9) (hMod : m = edgeModus a i) (hMem : a ∈ clusterArticleIds) :
    witnessState.nexusResolvit ⟨a, i, i, m⟩ :=
  ⟨rfl, hLo, hHi, hMod, hMem⟩

/-- Main soundness theorem: `witnessState` (grounded in `Ω₀`) satisfies the restrictive
cluster-wide `RespondeoBody` across all 14 articles of `ST III, qq. 76 and 78`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiae.RespondeoBody witnessState := by
  refine ⟨witness_ip_active, witness_disputatio_sound,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- III.q76.a1
  · exact ⟨rfl, rfl, rfl,
      Or.inl ⟨rfl, rfl, rfl⟩,
      Or.inr (Or.inl ⟨rfl, rfl, rfl⟩),
      Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)),
      (by simp [witnessState, entCorpusChristi, entAnimaChristi, entSanguisChristi, petrusViator]),
      (by simp [witnessState, entCorpusChristi, entAnimaChristi, entSanguisChristi, petrusViator]),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q76.a2
  · exact ⟨rfl, rfl, omega0_non_trivial_agents,
      Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)))),
      Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))),
      (by simp [witnessState, entCorpusChristi, entSanguisChristi, entAnimaChristi, petrusViator]),
      Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)))),
      (by simp [witnessState, entCorpusChristi, entSanguisChristi, entAnimaChristi, petrusViator]),
      omega0_non_trivial_agents, ⟨rfl, rfl⟩, (by rintro ⟨h, _⟩; cases h),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q76.a3
  · exact ⟨⟨rfl, rfl⟩, fun _ hp => hp, trivial, omega0_non_trivial_agents, (by intro h; cases h),
      fun _ hp => hp,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q76.a4
  · exact ⟨rfl, Or.inl rfl, (by rintro (h | h) <;> cases h), Or.inr rfl, (by rintro (h | h) <;> cases h),
      omega0_non_trivial_agents, ⟨rfl, rfl⟩, (by rintro ⟨h, _⟩; cases h),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q76.a5
  · exact ⟨omega0_non_trivial_agents, rfl, omega0_non_trivial_agents, rfl, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q76.a6
  · exact ⟨omega0_non_trivial_agents, rfl, rfl, (by decide), rfl,
      omega0_non_trivial_agents, ⟨rfl, rfl⟩, (by rintro ⟨h, _⟩; cases h),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q76.a7
  · exact ⟨(by intro h; cases h), (by intro h; cases h), rfl, trivial, (by intro h; cases h),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q76.a8
  · exact ⟨rfl, (by simp [witnessState]), (by rintro (h | h) <;> cases h), omega0_non_trivial_agents,
      omega0_non_trivial_agents, ⟨rfl, rfl⟩, (by rintro ⟨h, _⟩; cases h),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q78.a1
  · exact ⟨rfl, rfl, rfl, rfl, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q78.a2
  · exact ⟨rfl, ⟨rfl, rfl⟩, rfl, omega0_non_trivial_agents, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 5 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q78.a3
  · exact ⟨rfl, ⟨rfl, rfl⟩, rfl, rfl, rfl,
      omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 5 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 6 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 7 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 8 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 9 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q78.a4
  · exact ⟨(by intro h; cases h), rfl, by decide, rfl, omega0_non_trivial_agents, (by intro h; cases h),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q78.a5
  · exact ⟨rfl, rfl, (by intro h; cases h), (by intro h; cases h), trivial,
      omega0_non_trivial_agents, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q78.a6
  · exact ⟨rfl, rfl, omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      omega0_non_trivial_agents, ⟨rfl, rfl⟩, (by rintro ⟨h, _⟩; cases h),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩

end FormalSumma.Models.III_Q76_Q78_ModusExistentiaeEtFormaEucharistiaeModel
