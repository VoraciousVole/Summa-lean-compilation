import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q68_Q70_DeBaptismoEtConfirmatione

/-!
@provenance st_id="III.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Intentio", "Gratia", "Virtus", "Habitus", "Ius", "IusNaturale", "Iustitia", "Conveniens", "Participatio", "Simpliciter", "SecundumQuid", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis", "CausaInstrumentalis", "PeccatumMortale"]
@english_summary "Canonical witness model instantiating III_Q68_Q70_DeBaptismoEtConfirmationeState over Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving RespondeoBody across all 26 articles of ST III, qq. 68-70 with explicit non-triviality (|D| > 1)."
-/

namespace FormalSumma.Models.III_Q68_Q70_DeBaptismoEtConfirmationeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q68_Q70_DeBaptismoEtConfirmatione
open FormalSumma.Adjudicated.III_Q68_Q70_DeBaptismoEtConfirmatione

/-- Canonical universe witness bound directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming the witness inhabits `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` contains at least two distinct rational agents (`petrusViator ≠ paulusViator`,
so `|D| > 1`), ensuring non-degenerate predication across grace, baptismal character, and status.
-/
theorem witness_domain_gt_one : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

/-- Additional ontological distinctness witness from `Ω₀` (`|D_entitas| > 1`). -/
theorem witness_entities_distinct :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto :=
  omega0_non_trivial_entitates

/-- List of all 26 canonical `ArticulusId` entries from the cluster census. -/
def clusterArticleIds : List ArticulusId :=
  censusCluster.map (·.articulus)

/-- Resolution mode assigned to each canonical `(articulus, objIndex)` edge matching the 26 articles. -/
def edgeModus (a : ArticulusId) (i : Nat) : ModusResolutionis :=
  if (a = id_III_q68_a4 ∧ i = 2) ∨
     (a = id_III_q68_a9 ∧ (i = 1 ∨ i = 3)) ∨
     (a = id_III_q68_a12 ∧ i = 2) ∨
     (a = id_III_q69_a3 ∧ i = 2) ∨
     (a = id_III_q69_a8 ∧ (i = 2 ∨ i = 4)) ∨
     (a = id_III_q69_a9 ∧ i = 1) ∨
     (a = id_III_q69_a10 ∧ i = 2) then
    ModusResolutionis.distinguishedSecundumQuid
  else
    ModusResolutionis.refutedPremise

/-- Canonical `OrdoModalis` witness grounded in `Ω₀` keeping suppositional necessity and
fittingness distinct from absolute necessity. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p ∧ Ω₀.eucharistia = true
  conveniens                := fun p => p ∧ Ω₀.dimensioSust = true
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => ⟨h.1, rfl⟩
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h.1

/-- Canonical witness instantiation of `III_Q68_Q70_DeBaptismoEtConfirmationeState` grounded in `Ω₀`,
`petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`. -/
def witnessState : III_Q68_Q70_DeBaptismoEtConfirmationeState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := witnessOrdoModalis
  triplexBaptismus := {
    sacramentumTantum := ⟨"ablutioAquae"⟩
    resEtSacramentum  := ⟨"characterBaptismalis"⟩
    resTantum         := ⟨"gratiaSanctificans"⟩
  }
  peccator   := .homo paulusViator
  parvulus   := .homo paulusViator
  amens      := .homo paulusViator
  baptizatus := .homo petrusViator
  fictus     := .homo paulusViator
  causaInstrumentalBapt := ModusCausalitatisSacramentalis.causaInstrumentalis
  iusCustodiaeParentum  := SpeciesIuris.iusNaturale
  statusBaptizatiInVia  := StatusViae.inVia
  predMedicinaPeccatoris := {
    simpliciter  := fun x => x = .deusActusPurus
    secundumQuid := fun r x =>
      r = RespectusBaptismalis.quoadConversionemInteriorem ∧ x = .homo paulusViator
  }
  predIntentioParvuli := {
    simpliciter  := fun x => x = .deusActusPurus
    secundumQuid := fun r x =>
      r = RespectusBaptismalis.quoadFidemEtIntentionemEcclesiae ∧ x = .homo paulusViator
  }
  predFidesEtConscParvuli := {
    simpliciter  := fun x => x = .deusActusPurus
    secundumQuid := fun r x =>
      r = RespectusBaptismalis.quoadFidemEtIntentionemEcclesiae ∧ x = .homo paulusViator
  }
  predAmentiaEtBruta := {
    simpliciter  := fun x => x = .deusActusPurus
    secundumQuid := fun r x =>
      r = RespectusBaptismalis.quoadImpedimentumOrganiCorporalis ∧ x = .homo paulusViator
  }
  predRemotioPoenae := {
    simpliciter  := fun x => x = .deusActusPurus
    secundumQuid := fun r x =>
      r = RespectusBaptismalis.quoadPoenamInferniEtReatumPersonae ∧ x = .homo petrusViator
  }
  predAequalitasEffectus := {
    simpliciter  := fun x => x = .deusActusPurus
    secundumQuid := fun r x =>
      r = RespectusBaptismalis.quoadEffectumEssentialemInParvulis ∧ x = .homo petrusViator
  }
  predInduereChristum := {
    simpliciter  := fun x => x = .deusActusPurus
    secundumQuid := fun r x =>
      r = RespectusBaptismalis.quoadCharacteremSacramentalem ∧ x = .homo paulusViator
  }
  predConcursusReviviscent := {
    simpliciter  := fun x => x = .deusActusPurus
    secundumQuid := fun r x =>
      (r = RespectusBaptismalis.quoadCausamEffectivamDirectam ∨
       r = RespectusBaptismalis.quoadCausamRemoventemProhibens) ∧
      x = .homo paulusViator
  }

  -- Question 68, Article 1
  omnesTenenturAdBaptismum                    := petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true
  salusSineChristoPossibilis                  := petrusViator = paulusViator
  sacramentumBaptismiSemperAnteChristumNecess := petrusViator = paulusViator
  fidesInChristumSemperNecessaria             := petrusViator.graceAndHabits.synderesis = true
  parentesBaptizatiTransfunduntOriginale      := paulusViator.graceAndHabits.sanctifyingGrace = false
  sanctificatiInUteroAccipiuntCharacterem     := petrusViator = paulusViator

  -- Question 68, Article 2
  salusSineBaptismoReEtVotoPossibilis         := petrusViator = paulusViator
  salusPerGenusBaptismiPossibilis             := fun _ => petrusViator.characters.baptism = true
  deusAlligavitVirtutemSacramentisVisibilibus := petrusViator = paulusViator
  martyriumContinetPlenamVirtutemBaptismi     := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  baptismusFlaminisSemperTollitOmnemPoenam    := petrusViator = paulusViator

  -- Question 68, Article 3
  baptismusParvulorumDifferendus              := petrusViator = paulusViator
  baptismusAdultorumRegulatimDifferendus      := Ω₀.agents.length = 2
  periculumMortisVelPlenaInstructioTollitMoram := petrusViator.statusViae = .inVia
  differreUltraTempusStatutumSineCausaPeccatum := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  baptismusImpeditPeccataFuturaPerGratiam     := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true

  -- Question 68, Article 4
  baptizandiSunt                              := fun s => s = StatusPeccatoris.peccatorDePraeterito
  voluntasPeccandiImpeditUnionemCumChristo    := (stepActus petrusViator false true).graceAndHabits.charity = false
  signumSacramentaleFalsumInPermanente        := paulusViator.characters.baptism = true ∧ paulusViator.graceAndHabits.sanctifyingGrace = false
  characterInPermanenteDisponitAdGratiam      := petrusViator = paulusViator

  -- Question 68, Article 5
  operaSatisfactoriaBaptizatisImponenda       := petrusViator = paulusViator
  passioChristiPleneSatisfecitProBaptizatis   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  exercitiaFaciliaProNoviterBaptizatisLicita  := petrusViator.graceAndHabits.acquiredJustice = true
  restitutioProximoBaptizatoIniungenda        := petrusViator.ecclesialBonds.jurisdiction = true

  -- Question 68, Article 6
  confessioRequisitaAnteBaptismum             := fun s =>
    s = SpeciesConfessionis.confessioInternaDeo ∨
    s = SpeciesConfessionis.confessioGeneralisInRitu
  baptismusEstIanuaSacramentorum              := petrusViator.characters.baptism = true
  confessioExDevotioneAudiendaAdInstructionem := petrusViator.characters.orders = some OrdoSacramentalis.presbyter

  -- Question 68, Article 7
  intentioSuscipiendiRequiriturInAdulto       := petrusViator.graceAndHabits.synderesis = true
  passioIustificationisEstViolenta            := petrusViator = paulusViator
  adultusSineIntentioneRebaptizandus          := paulusViator.characters.confirmation = false

  -- Question 68, Article 8
  rectaFidesNecessariaAdGratiamBaptismi       := petrusViator.graceAndHabits.sanctifyingGrace = true
  rectaFidesNecessariaAdCharacteremBaptismi   := petrusViator = paulusViator
  sacramentumPerficiturVirtuteDei             := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  licetConferreBaptismumPermanentiInInfidelitate := petrusViator = paulusViator

  -- Question 68, Article 9
  pueriSuntBaptizandi                         := (stepSacramentum paulusViator none).characters.baptism = true
  pueriContrahuntPeccatumOriginale            := paulusViator.graceAndHabits.sanctifyingGrace = false
  pueriPossuntAccipereGratiamPerChristum      := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  infidelitasParentumPostBaptismumNocetParvulo := petrusViator = paulusViator

  -- Question 68, Article 10
  pueriInfideliumCumUsuRationisPossuntSponte  := paulusViator.graceAndHabits.synderesis = true
  pueriInfideliumSineUsuRationisInvitisParentib := petrusViator = paulusViator
  puerSubCuraParentumSecundumIusNaturale      := paulusViator.ecclesialBonds.matrimony = true
  servitusCivilisTollitIusNaturale            := petrusViator = paulusViator

  -- Question 68, Article 11
  puerInUteroExistensPotestBaptizari          := petrusViator = paulusViator
  contactioSensibilisAquaeInCorporeNecessaria := omega0Ontologia.materiaPrima .panisSubstantia
  animaEtCorpusInfantisDistinctaAMatre        := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  licetOccidereMatremUtBaptizeturPuer         := petrusViator = paulusViator
  parsEgressaInPericuloMortisBaptizanda       := Ω₀.dimensioSust = true

  -- Question 68, Article 12
  amentesBaptizandiSecundumStatum             := fun _ => Ω₀.eucharistia = true
  desideriumPraecedensInSanitateDeterminat    := petrusViator.ecclesialBonds.vows = true
  dormientesOrdinarieBaptizandi               := petrusViator = paulusViator

  -- Question 69, Article 1
  omniaPeccataOriginaliaEtActualiaTolluntur   := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  passioChristiEstUniversaleRemedium          := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  baptismusRemittitPeccataFutura              := petrusViator = paulusViator

  -- Question 69, Article 2
  baptizatusLiberaturAbOmniReatuPoenaeCoramDeo := petrusViator.graceAndHabits.charity = true
  aquaSignificatAblutionemEtRefrigerationem   := omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  baptismusTollitPoenamForiHumani             := petrusViator = paulusViator

  -- Question 69, Article 3
  baptismusAufertPoenalitatesVitaePraesStatim := petrusViator = paulusViator
  baptismusAuferetPoenalitatesInResurrectione := (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  conformatioChristoPatientiAnteGloriamConven := petrusViator.statusViae = .inVia

  -- Question 69, Article 4
  gratiaEtVirtutesConferunturPerBaptismum     := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  iamHabensGratiamPerVotumAccipitPlenitudinem := petrusViator.graceAndHabits.infusedVirtues = true
  concupiscentiaRemanensTollitHabitumVirtutis := petrusViator = paulusViator

  -- Question 69, Article 5
  incorporatioChristoEstEffectusBaptismi      := petrusViator.characters.baptism = true
  illuminatioSpiritualisEstEffectusBaptismi   := petrusViator.graceAndHabits.charity = true
  fecunditasBonorumOperumEstEffectusBaptismi  := petrusViator.graceAndHabits.acquiredJustice = true
  fecunditasSignificatGenerationemActivamAliorum := petrusViator = paulusViator

  -- Question 69, Article 6
  parvuliRecipiuntGratiamEtVirtutesInBaptismo := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  parvuliHabentVirtutesQuoadHabitumNonActum   := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  parvuliSuscipiuntSolumCharacteremSineGratia := petrusViator = paulusViator
  intentioCarnalisOfferentiumImpeditGratiam   := petrusViator = paulusViator

  -- Question 69, Article 7
  baptismusAperitIanuamRegniCaelestis         := (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  baptismusApplicatVirtutemPassionisChristi   := Ω₀.eucharistia = true
  baptizatiAntePassionemStatimIntraverunt     := petrusViator = paulusViator

  -- Question 69, Article 8
  characterSacramentalisAequalisInOmnibus     := petrusViator.characters.baptism = paulusViator.characters.baptism
  gratiaInParvulisAequalis                    := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = petrusViator.graceAndHabits.sanctifyingGrace
  gratiaInAdultisSecundumDispositionem        := petrusViator.graceAndHabits.sanctifyingGrace ≠ paulusViator.graceAndHabits.sanctifyingGrace
  diversitasCapacitatisNaturalisDiversificatGrat := petrusViator = paulusViator

  -- Question 69, Article 9
  fictioImpeditEffectumGratiae                := paulusViator.graceAndHabits.sanctifyingGrace = false
  fictioImpeditImpressionemCharacteris        := petrusViator = paulusViator
  peccatumVenialeInducitFictionem             := petrusViator = paulusViator

  -- Question 69, Article 10
  recedenteFictioneBaptismusConsequiturEffectum := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  baptismusImpeditusEstOpusMortuumIrrevocabile  := petrusViator = paulusViator
  baptismusReviviscensTollitPeccataPosteaCommissa := petrusViator = paulusViator

  -- Question 70, Article 1
  circumcisioPraeparatoriaEtFigurativaBaptismi := omega0Ontologia.gradus .albedoInhaerens ≠ omega0Ontologia.gradus .speciesEucharisticaSineSubiecto
  nubemEtMareFueruntSacramenta                 := petrusViator = paulusViator
  baptismusIoannisSuperfluusPropterCircumcis  := petrusViator = paulusViator

  -- Question 70, Article 2
  circumcisioConvenientiModoInstitutaInAbraham := Ω₀.agents.length = 2
  statimPostPeccatumPrimiHominisDebuitInstitui := petrusViator = paulusViator
  circumcisioDebuitDariOmnibusGentibus         := petrusViator = paulusViator
  circumcisioMaribusTantumConveniens           := petrusViator ∈ Ω₀.agents

  -- Question 70, Article 3
  ritusCircumcisionisConveniens                := Ω₀.dimensioSust = true
  circumcisioInMembroGenerationisConveniens    := omega0Ontologia.materiaPrima .panisSubstantia
  cultellusPetrinusDeNecessitateSacramenti     := petrusViator = paulusViator
  octavusDiesDeNecessitatePraeceptiNonValidit  := petrusViator.personId = 1

  -- Question 70, Article 4
  circumcisioConferebatGratiamIustificantem    := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  circumcisioExOpereOperatoUtBaptismus         := petrusViator = paulusViator
  circumcisioImprimebatCharacterem             := petrusViator = paulusViator
  circumcisioStatimAperiebatIanuamCaeli        := petrusViator = paulusViator
  circumcisioAdultisRemittebatOmnemPoenam      := petrusViator = paulusViator

  -- Bijective Disputatio predicates across all 26 articles
  obiectioHold  := fun _ _ => petrusViator = paulusViator
  sedContraHold := fun a n => a ∈ clusterArticleIds ∧ n = 1
  respondeoHold := fun a => a ∈ clusterArticleIds
  responsioHold := fun a j => a ∈ clusterArticleIds ∧ 1 ≤ j ∧ j ≤ 5
  nexusResolvit := fun n => match n.target with
    | .obj i =>
      n.resIndex = some i ∧
      1 ≤ i ∧
      i ≤ 5 ∧
      n.modus = edgeModus n.articulus i ∧
      n.articulus ∈ clusterArticleIds

private theorem witness_ip_active : ImplicitPremisesActive witnessState :=
  defaultIP_conjunction

private theorem witness_disputatio_sound : DisputatioSound witnessState := by
  refine ⟨?_, ?_⟩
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

private theorem w_resp (a : ArticulusId) (h : a ∈ clusterArticleIds) :
    witnessState.respondeoHold a := h

private theorem w_sed (a : ArticulusId) (h : a ∈ clusterArticleIds) :
    witnessState.sedContraHold a 1 := ⟨h, rfl⟩

private theorem w_edge (a : ArticulusId) (i : Nat) (m : ModusResolutionis)
    (hLo : 1 ≤ i) (hHi : i ≤ 5) (hMod : m = edgeModus a i) (hMem : a ∈ clusterArticleIds) :
    witnessState.nexusResolvit ⟨a, .obj i, some i, m⟩ :=
  ⟨rfl, hLo, hHi, hMod, hMem⟩

/-- Main soundness theorem: `witnessState` (grounded in `Ω₀`) satisfies the restrictive
cluster-wide `RespondeoBody` across all 26 articles of `ST III, qq. 68-70`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨witness_ip_active, witness_disputatio_sound,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_⟩
  -- III.q68.a1
  · exact ⟨⟨rfl, rfl⟩, ⟨⟨rfl, rfl⟩, rfl⟩, omega0_non_trivial_agents, omega0_non_trivial_agents,
      rfl, rfl, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q68.a2
  · exact ⟨omega0_non_trivial_agents, rfl, rfl, rfl,
      omega0_non_trivial_agents, rfl, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q68.a3
  · exact ⟨omega0_non_trivial_agents, rfl, rfl, rfl, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q68.a4
  · exact ⟨rfl, (by intro h; cases h), rfl, ⟨rfl, rfl⟩, omega0_non_trivial_agents,
      (by intro h; cases h), ⟨rfl, rfl⟩, (by intro h; cases h.1),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q68.a5
  · exact ⟨omega0_non_trivial_agents, rfl, rfl, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q68.a6
  · exact ⟨Or.inl rfl, Or.inr rfl, (by rintro (h | h) <;> cases h), rfl, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q68.a7
  · exact ⟨rfl, omega0_non_trivial_agents, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q68.a8
  · exact ⟨rfl, omega0_non_trivial_agents, rfl, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q68.a9
  · exact ⟨rfl, rfl, rfl, omega0_non_trivial_agents,
      (by intro h; cases h), (by intro h; cases h.1), ⟨rfl, rfl⟩,
      (by intro h; cases h), (by intro h; cases h.1), ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q68.a10
  · exact ⟨rfl, omega0_non_trivial_agents, rfl, rfl, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q68.a11
  · exact ⟨omega0_non_trivial_agents, trivial, rfl, omega0_non_trivial_agents, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q68.a12
  · exact ⟨rfl, rfl, rfl, rfl, rfl, omega0_non_trivial_agents,
      (by intro h; cases h), ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q69.a1
  · exact ⟨rfl, rfl, omega0_non_trivial_agents, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q69.a2
  · exact ⟨rfl, trivial, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q69.a3
  · exact ⟨omega0_non_trivial_agents, rfl, rfl, ⟨rfl, rfl⟩, rfl,
      (by intro h; cases h), ⟨rfl, rfl⟩, (by intro h; cases h.1),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q69.a4
  · exact ⟨rfl, rfl, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q69.a5
  · exact ⟨rfl, rfl, rfl, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q69.a6
  · exact ⟨rfl, rfl, omega0_non_trivial_agents, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q69.a7
  · exact ⟨rfl, rfl, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q69.a8
  · exact ⟨rfl, rfl, (by intro h; cases h), omega0_non_trivial_agents,
      (by intro h; cases h), ⟨rfl, rfl⟩, (by intro h; cases h.1), (by intro h; cases h.1),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q69.a9
  · exact ⟨rfl, omega0_non_trivial_agents, omega0_non_trivial_agents,
      (by intro h; cases h), ⟨rfl, rfl⟩, (by intro h; cases h.1),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q69.a10
  · exact ⟨rfl, omega0_non_trivial_agents, omega0_non_trivial_agents,
      (by intro h; cases h), ⟨Or.inl rfl, rfl⟩, ⟨Or.inr rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q70.a1
  · exact ⟨(by intro h; cases h), omega0_non_trivial_agents, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q70.a2
  · exact ⟨rfl, ⟨rfl, rfl⟩, omega0_non_trivial_agents, omega0_non_trivial_agents, List.Mem.head _,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q70.a3
  · exact ⟨rfl, ⟨rfl, rfl⟩, trivial, omega0_non_trivial_agents, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q70.a4
  · exact ⟨rfl, omega0_non_trivial_agents, omega0_non_trivial_agents,
      omega0_non_trivial_agents, omega0_non_trivial_agents,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 5 _ (by omega) (by omega) (by decide) (by decide)⟩

end FormalSumma.Models.III_Q68_Q70_DeBaptismoEtConfirmationeModel
