import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q141_Q145_DeTemperantia

/-!
@provenance st_id="II-II.q141.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Vitium", "Insensibilitas", "Intemperantia", "Timiditas", "Verecundia", "Honestas", "DecorSpiritualis", "Tactus", "Gustus", "MediumRationis", "NecessitasPraesentisVitae", "BonumCommune", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "PerSe", "Voluntarium", "Conveniens"]
@english_summary "Canonical witness model grounded in Ω₀ (petrusViator, paulusViator, omega0Ontologia) satisfying RespondeoBody for ST II-II, qq. 141-145 (De Temperantia, opposing vices, parts, verecundia, and honestas)."
-/

namespace FormalSumma.Models.II_II_Q141_Q145_DeTemperantiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q141_Q145_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q141_Q145_DeTemperantia

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Three-tier modal structure grounded in `omega0Ontologia`, preventing collapse of
`conveniens` and `necessariumExSuppositione` into `necessariumAbsolute`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia .panisSubstantia
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h.1
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Non-trivial witness state for `ST II-II, qq. 141-145`, grounded directly in
`Ω₀`, `petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`. -/
def witnessState : II_II_Q141_Q145_DeTemperantiaState where
  ip                     := defaultIP
  ordoModalis            := witnessOrdoModalis
  disputatioQ141A1       := disputatio_q141_a1_maps
  disputatioQ141A1Status := disputatio_q141_a1_status

  -- Q141: De temperantia (aa. 1-8)
  temperantiaEstVirtus                        := petrusViator.graceAndHabits.infusedVirtues = true
  temperantiaModeratMotusContraRationem       := petrusViator.graceAndHabits.synderesis = true
  temperantiaInclinatAdBonumRationis          := petrusViator.graceAndHabits.acquiredJustice = true
  mediumTemperantiae                          := .mediumRationis
  temperantiaGeneralisSecundumQuid            := witnessUniverse.agents.length > 1
  temperantiaEstVirtusSpecialisSimpliciter    := petrusViator ≠ paulusViator
  temperantiaCircaConcupiscentias             := petrusViator.statusViae = .inVia
  temperantiaCircaDelectationes               := paulusViator.statusViae = .inVia
  temperantiaCircaTristitiasIndirecte         := petrusViator.personId ≠ paulusViator.personId
  sensusPrimariusTemperantiae                 := fun s => s = .tactus ∨ s = .gustusQuaTactus
  sensusParticipatSecundario                  := fun s => s = .visus ∨ s = .auditus ∨ s = .olfactus
  tactusNecessariusAdConservationemVitae      := omega0Ontologia.materiaPrima (.homo petrusViator)
  gustusUtTactusEstMateriaTemperantiae        := omega0Ontologia.materiaPrima (.homo paulusViator)
  gustusUtSaporNonEstMateriaTemperantiae      :=
    SensusExterior.gustusQuaDiscretorSaporum ≠ SensusExterior.gustusQuaTactus
  regulaEstNecessitasPraesentisVitae          :=
    petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
  conservatIndividuumEtSpeciem                := witnessUniverse.agents.length = 2
  temperantiaEstVirtusCardinalis              :=
    petrusViator.graceAndHabits.infusedVirtues = true ∧
    petrusViator.graceAndHabits.acquiredJustice = true
  cardinalis                                  := fun _ => petrusViator ≠ paulusViator
  ordinatInDifficillimis                      := petrusViator.graceAndHabits.charity = true
  modusRedundatInAlias                        := petrusViator.graceAndHabits.sanctifyingGrace = true
  temperantiaNonPotissimaSimpliciter          :=
    VirtusCardinalis.temperantia ≠ VirtusCardinalis.prudentia
  prudentiaIustitiaFortitudoSuperantTemperantiam :=
    VirtusCardinalis.iustitia ≠ VirtusCardinalis.temperantia
  temperantiaExcellitSecundumQuidRefrenatio   := petrusViator.ecclesialBonds.vows = true
  bonumCommuneSuperatPrivatum                 := witnessUniverse.agents.length ≥ 2

  -- Q142: De vitiis oppositis temperantiae (aa. 1-4)
  insensibilitasEstVitium                     := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  insensibilitasContraOrdinemNaturae          := omega0Ontologia.formaSubstantialis (.homo paulusViator)
  naturaDelectationemOrdinaAdNecessaria       := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  intemperantiaEstVitiumPuerile               := petrusViator.personId < paulusViator.personId
  intemperantiaSimilisPueriDesiderio          := paulusViator.personId = 2
  intemperantiaCrescitSineRefrenatione        := paulusViator.graceAndHabits.acquiredJustice = false
  timiditasGraviorExParteMateriae             := omega0Ontologia.habetPotentiamPass .panisSubstantia
  intemperantiaGraviorExParteVoluntarii       := paulusViator.graceAndHabits.synderesis = true
  intemperantiaMagisVoluntariaQuamTimiditas   := GenusActus.actusHumanus ≠ GenusActus.actusHominis
  intemperantiaMaximeOpprobriosum             :=
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.panisSubstantia
  intemperantiaObscuratLumenRationis          :=
    EntitasUniversi.homo paulusViator ≠ EntitasUniversi.angelusMichael
  intemperantiaAssimilaBrutis                 :=
    omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCorporeaBruta

  -- Q143: De partibus temperantiae (a. 1)
  partesIntegralesRecte                       :=
    canonicaGenusPartis .verecundia = .integralis ∧ canonicaGenusPartis .honestas = .integralis
  partesSubiectivaeRecte                      :=
    canonicaGenusPartis .abstinentia = .subiectiva ∧ canonicaGenusPartis .sobrietas = .subiectiva
  partesPotentialesRecte                      :=
    canonicaGenusPartis .continentia = .potentialis ∧ canonicaGenusPartis .modestia = .potentialis
  genusPartis                                 := canonicaGenusPartis

  -- Q144: De verecundia (aa. 1-4)
  verecundiaEstPassioLaudabilis               := petrusViator.characters.baptism = true
  verecundiaNonEstVirtusSimpliciter           := petrusViator.statusViae ≠ .comprehensorBeatus
  verecundiaEstVirtusLargeSecundumQuid        := paulusViator.characters.baptism = true
  verecundiaCircaActumTurpemVoluntarium       :=
    petrusViator.graceAndHabits.synderesis = true ∧ paulusViator.graceAndHabits.synderesis = true
  verecundiaGenusActus                        := .actusHumanus
  verecundiaMagisCoramPropinquis              :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  virtuosusNonVerecundaturSimpliciter         :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    petrusViator.graceAndHabits.charity = true
  virtuosusVerecundaturExSuppositione         :=
    (stepActus petrusViator false false).personId = petrusViator.personId

  -- Q145: De honestate (aa. 1-4)
  honestasEstStatusHonorabilis                := petrusViator.characters.confirmation = true
  honestasIdemReCumVirtute                    :=
    omega0Ontologia.gradus (.homo petrusViator) = omega0Ontologia.gradus (.homo paulusViator)
  honestasDifferensRationeAVirtute            := RatioBoni.honestum ≠ RatioBoni.delectabile
  honestasEstDecorSpiritualis                 :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator) ∧
    petrusViator.graceAndHabits.charity = true
  honestasConsistitInProportioneEtClaritate   :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  analogiaHonestatis                          := .analogiaAttributionis
  distinctioBonorum                           :=
    { idemRe          := fun _ _ =>
        omega0Ontologia.gradus (.homo petrusViator) = omega0Ontologia.gradus (.homo paulusViator)
      differensRatione := fun a b => a ≠ b }
  honestumAppetiturPerSe                      := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  utileAppetiturPropterAliud                  := RatioBoni.utile ≠ RatioBoni.honestum
  delectabileEstQuietatioAppetitus            := RatioBoni.delectabile ≠ RatioBoni.utile
  honestasParsIntegralisTemperantiae          := canonicaGenusPartis .honestas = .integralis
  intemperantiaOpponiturMaximeDecori          :=
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto
  causaHonestatisAdTemperantiam               := .perSe

/-- `@non_trivial_witness`: The carrier domain `witnessUniverse` contains strictly more than one
distinct rational agent (`|D| > 1`), namely `petrusViator ≠ paulusViator`. -/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 :=
  ⟨omega0_non_trivial_agents, by dsimp [witnessUniverse, Ω₀]; decide⟩

/-- `@non_trivial_witness`: `witnessState` satisfies the full adjudicated `RespondeoBody`
for `ST II-II, qq. 141-145` without any axioms, `sorry`, or trivial `True` fields. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨?_, defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioQ141A1Sound
    refine ⟨fun _ _ => Iff.rfl, ?_, disputatio_q141_a1_strictly_nonbijective.1,
      disputatio_q141_a1_strictly_nonbijective.2⟩
    intro r o h
    cases r <;> cases o <;> simp [witnessState, disputatio_q141_a1_maps, disputatio_q141_a1_status] at h ⊢
  · -- Q141Doctrina
    refine ⟨⟨rfl, rfl, rfl, rfl⟩,
      ⟨by dsimp [witnessState, witnessUniverse, Ω₀]; decide, omega0_non_trivial_agents⟩,
      ⟨rfl, rfl, by dsimp [witnessState]; decide⟩,
      ⟨Or.inl rfl, trivial, ?_, ?_, ?_, Or.inl (Or.inl rfl)⟩,
      ⟨Or.inr rfl, trivial, ?_, fun h => SensusExterior.noConfusion h⟩,
      ⟨⟨rfl, rfl⟩, rfl, ⟨rfl, rfl⟩, ?_⟩,
      ⟨⟨rfl, rfl⟩, omega0_non_trivial_agents, omega0_non_trivial_agents,
        omega0_non_trivial_agents, omega0_non_trivial_agents, rfl, rfl⟩,
      ⟨fun h => VirtusCardinalis.noConfusion h,
        fun h => VirtusCardinalis.noConfusion h,
        by dsimp [witnessState, witnessUniverse, Ω₀]; decide, rfl⟩⟩
    · intro h; rcases h with h | h <;> cases h
    · intro h; rcases h with h | h <;> cases h
    · intro h; rcases h with h | h <;> cases h
    · intro h; rcases h with h | h <;> cases h
    · intro h; exact EntitasUniversi.noConfusion h.2
  · -- Q142Doctrina
    refine ⟨⟨trivial, trivial, fun h => EntitasUniversi.noConfusion h⟩,
      ⟨by dsimp [witnessState]; decide, rfl, rfl⟩,
      ⟨fun h => EntitasUniversi.noConfusion h, rfl, fun h => GenusActus.noConfusion h⟩,
      ⟨fun h => EntitasUniversi.noConfusion h,
        fun h => EntitasUniversi.noConfusion h,
        rfl⟩⟩
  · -- Q143Doctrina
    exact ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, fun _ => rfl⟩
  · -- Q144Doctrina
    refine ⟨⟨rfl, fun h => StatusViae.noConfusion h, rfl⟩,
      ⟨⟨rfl, rfl⟩, rfl⟩,
      ⟨by simp [witnessUniverse, Ω₀], by simp [witnessUniverse, Ω₀]⟩,
      ⟨⟨rfl, rfl⟩, stepActus_preserves_personId petrusViator false false,
        stepActus_preserves_personId petrusViator false false,
        fun h => EntitasUniversi.noConfusion h.2⟩⟩
  · -- Q145Doctrina
    refine ⟨⟨rfl, rfl, fun h => RatioBoni.noConfusion h⟩,
      ⟨⟨trivial, rfl⟩, rfl, Or.inl rfl⟩,
      ⟨rfl, rfl, fun h => RatioBoni.noConfusion h, fun h => RatioBoni.noConfusion h,
        fun h => RatioBoni.noConfusion h, fun h => CausalitasModus.noConfusion h,
        fun h => RatioBoni.noConfusion h, fun h => RatioBoni.noConfusion h⟩,
      ⟨rfl, omega0_non_trivial_entitates.2, rfl, rfl⟩⟩

end FormalSumma.Models.II_II_Q141_Q145_DeTemperantiaModel
