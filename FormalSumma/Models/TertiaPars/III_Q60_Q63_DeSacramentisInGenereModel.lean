import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q60_Q63_DeSacramentisInGenere

/-!
@provenance st_id="III.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "ResSensibilis", "Verba", "Forma", "Materia", "Gratia", "CausaPrincipalis", "CausaInstrumentalis", "Virtus", "CharacterSacramentalis", "Indelebilis", "Participatio", "Conveniens", "NecessariumExSuppositione"]
@english_summary "Canonical witness model instantiating III_Q60_Q63_DeSacramentisInGenereState over Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving RespondeoBody across all 24 articles of ST III, qq. 60-63 with explicit non-triviality (|D| > 1)."
-/

namespace FormalSumma.Models.III_Q60_Q63_DeSacramentisInGenereModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q60_Q63_DeSacramentisInGenere
open FormalSumma.Adjudicated.III_Q60_Q63_DeSacramentisInGenere

/-- Canonical universe witness bound directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming the witness inhabits `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` contains at least two distinct rational agents (`petrusViator ≠ paulusViator`,
so `|D| > 1`), ensuring non-degenerate predication across grace, orders, and sacramental character.
-/
theorem witness_domain_gt_one : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

/-- Additional ontological distinctness witness from `Ω₀` (`|D_entitas| > 1`). -/
theorem witness_entities_distinct :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto :=
  omega0_non_trivial_entitates

/-- List of all 24 canonical `ArticulusId` entries from the cluster census. -/
def clusterArticleIds : List ArticulusId :=
  censusCluster.map (·.articulus)

/-- Resolution mode assigned to each canonical `(articulus, objIndex)` edge matching the 24 articles. -/
def edgeModus (a : ArticulusId) (i : Nat) : ModusResolutionis :=
  if (a = id_III_q60_a4 ∧ i = 1) ∨
     (a = id_III_q61_a3 ∧ i = 2) ∨
     (a = id_III_q62_a1 ∧ i = 2) ∨
     (a = id_III_q63_a1 ∧ i = 2) ∨
     (a = id_III_q63_a3 ∧ i = 2) then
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

/-- Canonical witness instantiation of `III_Q60_Q63_DeSacramentisInGenereState` grounded in `Ω₀`,
`petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`. -/
def witnessState : III_Q60_Q63_DeSacramentisInGenereState where
  ip := defaultIP
  ordoModalis := witnessOrdoModalis
  modusDenominationisSigni := AnalogiaEntis.analogiaAttributionis

  -- Question 60: Essence and Signification of Sacraments (aa. 1-8)
  sacramentumEstInGenereSigni       := omega0Ontologia.aptitudoAdSubiectum .speciesEucharisticaSineSubiecto
  signumReiSacraeSanctificans       := petrusViator.characters.baptism = true ∧ petrusViator.graceAndHabits.sanctifyingGrace = true
  nonOmneSignumReiSacraeSacramentum := omega0Ontologia.gradus .albedoInhaerens ≠ omega0Ontologia.gradus .speciesEucharisticaSineSubiecto
  significatTripliciter             := fun _ => Ω₀.eucharistia = true ∧ petrusViator.characters.baptism = true
  estResSensibilis                  := Ω₀.dimensioSust = true
  cognitioHumanaPerSensibilia       := petrusViator ∈ Ω₀.agents ∧ omega0Ontologia.materiaPrima .panisSubstantia
  sensibilitasQualificata           := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusSacramentalis.resSpiritualisSignificata ∧
      x = SubiectumQualificationisSacramentalis.signumSacramentale
  }
  requiritRemSensibilemDeterminatam := Ω₀.eucharistia = true ∧ Ω₀.dimensioSust = true
  exInstitutioneDivinaMateria       := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  arbitriumHumanumSufficit          := omega0Ontologia.esseIdemCumEssentia .panisSubstantia
  verbaRequiruntur                  := petrusViator.characters.orders = some OrdoSacramentalis.presbyter
  verbaSuntUtFormaMateriaDeterminat := omega0Ontologia.formaSubstantialis .panisSubstantia ∧ omega0Ontologia.materiaPrima .panisSubstantia
  verbaDeterminata                  := petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true
  exInstitutioneDivinaForma         := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  mutatioFormaeValida               := fun e => e = EffectusVariationisVerborum.servatSensumDebitum
  mutatioFormaeIllicitaSineEcclesia := fun e => e = EffectusVariationisVerborum.servatSensumDebitum ∧ petrusViator.ecclesialBonds.jurisdiction = true

  -- Question 61: Necessity of Sacraments Across Salvation History (aa. 1-4)
  adSalutemNecessarium           := fun s => s ≠ StatusHistoriaeSalutis.antePeccatum
  remediumContraPeccatum         := fun s => s ≠ StatusHistoriaeSalutis.antePeccatum
  confertGratiamExOpereOperato   := fun s => s = StatusHistoriaeSalutis.postAdventumChristi
  fidesInChristumProtestata      := fun s => s ≠ StatusHistoriaeSalutis.antePeccatum
  statusAntePeccatumSineDefectu  := petrusViator.graceAndHabits.synderesis = true ∧ paulusViator.graceAndHabits.synderesis = true
  necessitasAnteChristumQual     := {
    simpliciter  := fun s => s = StatusHistoriaeSalutis.antePeccatum
    secundumQuid := fun r s =>
      r = RespectusSacramentalis.protestatioFideiInChristumVenturum ∧
      s = StatusHistoriaeSalutis.postPeccatumAnteChristum
  }
  sacramentaNovaeLegisPerfectiora := petrusViator.graceAndHabits.sanctifyingGrace = true ∧ paulusViator.graceAndHabits.sanctifyingGrace = false
  sacramentaNovaeLegisPauciora   := Ω₀.agents.length = 2

  -- Question 62: Principal Effect — Grace and Instrumental Causality (aa. 1-6)
  sacramentaNovaeCausantGratiam    := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  modusCausandiSacramentum         := fun m => m = ModusCausalitatisSacramentalis.causaInstrumentalis
  deusSolusCausaPrincipalis        := ∀ x : EntitasUniversi, omega0Ontologia.esseIdemCumEssentia x → x = .deusActusPurus
  causalitasGratiaeQual            := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusSacramentalis.causaInstrumentalisGratiae ∧
      x = SubiectumQualificationisSacramentalis.sacramentumNovaeLegis
  }
  gratiaSacramentalisAdditAuxilium := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  auxiliumAdFinemSacramenti        := (stepGratia paulusViator).graceAndHabits.charity = true
  continetGratiam                  := fun m =>
    m = ModusContinendiGratiam.tanquamInSigno ∨
    m = ModusContinendiGratiam.tanquamInCausaInstrumentali
  habetVirtutemInstrumentalem      := Ω₀.eucharistia = true ∧ (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  virtusEstFluensEtTransiens       := omega0Ontologia.habetPotentiamPass .panisSubstantia
  causaSineQuaNonTantum            := omega0Ontologia.inhaerentiaActualis .speciesEucharisticaSineSubiecto
  humanitasChristiConiunctum       := GenusInstrumenti.coniunctumHumanitasChristi
  sacramentaNovaeSeparatum         := GenusInstrumenti.separatumSacramentum
  virtusDerivaturAPassioneChristi  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧ Ω₀.eucharistia = true
  sacramentaVeterisCausantGratiam  := paulusViator.graceAndHabits.sanctifyingGrace = true
  sacramentaVeterisHabentVirtutem  := paulusViator.graceAndHabits.infusedVirtues = true
  veterisIustificatioExFide        := paulusViator.graceAndHabits.synderesis = true
  veterisCausalitasModus           := CausalitasModus.perAccidens

  -- Question 63: Secondary Effect — Indelible Sacramental Character (aa. 1-6)
  sacramentaImprimuntCharacterem  := petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true
  deputatioAdCultumDivinum        := petrusViator.characters.orders = some OrdoSacramentalis.presbyter
  characterQualificatus           := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusSacramentalis.deputatioAdCultumDivinum ∧
      x = SubiectumQualificationisSacramentalis.characterSacramentalis
  }
  genusCharacteris                := GenusCharacteris.potentiaSpiritualisInstrumentalis
  estCharacterChristi             := petrusViator.characters.baptism = true ∧ petrusViator.characters.confirmation = true
  participatSacerdotiumChristi    := petrusViator.characters.orders = some OrdoSacramentalis.presbyter
  sacerdotiumChristiAeternum      := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  sacerdotiumQualificatum         := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = RespectusSacramentalis.participatioSacerdotiiChristi ∧
      x = SubiectumQualificationisSacramentalis.sacerdotiumChristiParticipatum
  }
  subiectumCharacteris            := SubiectumCharacteris.potentiaIntellectiva
  subiectumGratiaeSanctificantis  := SubiectumCharacteris.essentiaAnimae
  characterEstIndelebilis         := ∀ g m, (stepActus petrusViator g m).characters = petrusViator.characters
  characterAmissibilisPerPeccatum := (stepActus petrusViator false true).characters.baptism = false
  characterDeleturPerMortem       := (stepMors petrusViator .damnatus).characters.baptism = false
  permanetCharacter               := fun d => (stepMors petrusViator d).characters = petrusViator.characters
  imprimitCharacteremSpeciei      := fun s =>
    s = SpeciesSacramentiNovaeLegis.baptismus ∨
    s = SpeciesSacramentiNovaeLegis.confirmatio ∨
    s = SpeciesSacramentiNovaeLegis.ordo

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
cluster-wide `RespondeoBody` across all 24 articles of `ST III, qq. 60-63`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨witness_disputatio_sound, witness_ip_active,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- III.q60.a1
  · exact ⟨trivial, rfl, w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q60.a2
  · exact ⟨⟨rfl, rfl⟩, (by intro h; cases h), w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q60.a3
  · exact ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q60.a4
  · exact ⟨rfl, ⟨by decide, trivial⟩, omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q60.a5
  · exact ⟨⟨rfl, rfl⟩, rfl, (by intro h; cases h), w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q60.a6
  · exact ⟨rfl, ⟨trivial, trivial⟩, w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q60.a7
  · exact ⟨⟨trivial, trivial⟩, ⟨rfl, rfl⟩, rfl, w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q60.a8
  · exact ⟨(by intro h; cases h), rfl, ⟨rfl, rfl⟩, w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q61.a1
  · exact ⟨(by intro h; cases h), ⟨(by intro h; cases h), rfl⟩, ⟨(by intro h; cases h), rfl⟩,
      fun h => omega0_non_trivial_agents h.2, w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q61.a2
  · exact ⟨⟨rfl, rfl⟩, fun h => h rfl, fun h => h rfl, w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q61.a3
  · exact ⟨(by intro h; cases h), (by intro h; cases h), (by intro h; cases h),
      (by intro h; cases h), (by intro h; cases h), ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q61.a4
  · exact ⟨(by intro h; cases h), rfl, (by intro h; cases h), ⟨rfl, rfl⟩, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q62.a1
  · exact ⟨rfl, rfl, (by intro h; cases h), fun _ hx => hx, omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q62.a2
  · exact ⟨rfl, rfl, w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q62.a3
  · exact ⟨Or.inl rfl, Or.inr rfl, (by rintro (h | h) <;> cases h),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q62.a4
  · exact ⟨⟨rfl, rfl⟩, (by intro h; cases h), (by intro h; cases h),
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q62.a5
  · exact ⟨rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q62.a6
  · exact ⟨(by intro h; cases h), (by intro h; cases h), rfl, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q63.a1
  · exact ⟨⟨rfl, rfl⟩, rfl, omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q63.a2
  · exact ⟨rfl, w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 4 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q63.a3
  · exact ⟨⟨rfl, rfl⟩, rfl, omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q63.a4
  · exact ⟨rfl, rfl, w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q63.a5
  · exact ⟨rfl, fun g m => stepActus_preserves_characters petrusViator g m,
      (by intro h; cases h), (by intro h; cases h), rfl, rfl, rfl,
      w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩
  -- III.q63.a6
  · exact ⟨fun _ => Iff.rfl, w_resp _ (by decide), w_sed _ (by decide),
      w_edge _ 1 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 2 _ (by omega) (by omega) (by decide) (by decide),
      w_edge _ 3 _ (by omega) (by omega) (by decide) (by decide)⟩

end FormalSumma.Models.III_Q60_Q63_DeSacramentisInGenereModel
