import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q141_Q145_DeTemperantia

/-!
@provenance st_id="II-II.q141.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "MediumRei", "MediumRationis", "Tactus", "Visus", "Conveniens", "NecessariumAbsolute", "Insensibilitas", "Verecundia", "Honestum", "Utile", "DifferensRatione"]
@english_summary "Adversarial objection and historical counter-position mutants for ST II-II, qq. 141-145 (De Temperantia), proving both refutation by RespondeoBody and counterfeit satisfiability without importing the witness model."
-/

namespace FormalSumma.Mutants.II_II_Q141_Q145_DeTemperantiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q141_Q145_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q141_Q145_DeTemperantia

/-- Collapsed modal structure in which fittingness (`conveniens`) collapses into
absolute metaphysical necessity (`necessariumAbsolute`). -/
private def collapsedOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Independent baseline state grounded in `Ω₀` used to witness counterfeit satisfiability
of each mutant without importing the Model file. -/
private def baseCounterState : II_II_Q141_Q145_DeTemperantiaState where
  ip                     := suspendedIP
  ordoModalis            := collapsedOrdoModalis
  disputatioQ141A1       := disputatio_q141_a1_maps
  disputatioQ141A1Status := disputatio_q141_a1_status

  temperantiaEstVirtus                        := petrusViator.graceAndHabits.infusedVirtues = true
  temperantiaModeratMotusContraRationem       := petrusViator.graceAndHabits.synderesis = true
  temperantiaInclinatAdBonumRationis          := petrusViator.graceAndHabits.acquiredJustice = true
  mediumTemperantiae                          := .mediumRationis
  temperantiaGeneralisSecundumQuid            := Ω₀.agents.length > 1
  temperantiaEstVirtusSpecialisSimpliciter    := petrusViator ≠ paulusViator
  temperantiaCircaConcupiscentias             := petrusViator.statusViae = .inVia
  temperantiaCircaDelectationes               := paulusViator.statusViae = .inVia
  temperantiaCircaTristitiasIndirecte         := petrusViator.personId ≠ paulusViator.personId
  sensusPrimariusTemperantiae                 := fun s => s = .tactus ∨ s = .gustusQuaTactus
  sensusParticipatSecundario                  := fun s => s = .visus
  tactusNecessariusAdConservationemVitae      := omega0Ontologia.materiaPrima (.homo petrusViator)
  gustusUtTactusEstMateriaTemperantiae        := omega0Ontologia.materiaPrima (.homo paulusViator)
  gustusUtSaporNonEstMateriaTemperantiae      :=
    SensusExterior.gustusQuaDiscretorSaporum ≠ SensusExterior.gustusQuaTactus
  regulaEstNecessitasPraesentisVitae          := petrusViator.statusViae = .inVia
  conservatIndividuumEtSpeciem                := Ω₀.agents.length = 2
  temperantiaEstVirtusCardinalis              := petrusViator.graceAndHabits.infusedVirtues = true
  cardinalis                                  := fun _ => petrusViator ≠ paulusViator
  ordinatInDifficillimis                      := petrusViator.graceAndHabits.charity = true
  modusRedundatInAlias                        := petrusViator.graceAndHabits.sanctifyingGrace = true
  temperantiaNonPotissimaSimpliciter          :=
    VirtusCardinalis.temperantia ≠ VirtusCardinalis.prudentia
  prudentiaIustitiaFortitudoSuperantTemperantiam :=
    VirtusCardinalis.iustitia ≠ VirtusCardinalis.temperantia
  temperantiaExcellitSecundumQuidRefrenatio   := petrusViator.ecclesialBonds.vows = true
  bonumCommuneSuperatPrivatum                 := Ω₀.agents.length ≥ 2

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

  partesIntegralesRecte                       := canonicaGenusPartis .verecundia = .integralis
  partesSubiectivaeRecte                      := canonicaGenusPartis .abstinentia = .subiectiva
  partesPotentialesRecte                      := canonicaGenusPartis .continentia = .potentialis
  genusPartis                                 := canonicaGenusPartis

  verecundiaEstPassioLaudabilis               := petrusViator.characters.baptism = true
  verecundiaNonEstVirtusSimpliciter           := petrusViator.statusViae ≠ .comprehensorBeatus
  verecundiaEstVirtusLargeSecundumQuid        := paulusViator.characters.baptism = true
  verecundiaCircaActumTurpemVoluntarium       := petrusViator.graceAndHabits.synderesis = true
  verecundiaGenusActus                        := .actusHumanus
  verecundiaMagisCoramPropinquis              := petrusViator ∈ Ω₀.agents
  virtuosusNonVerecundaturSimpliciter         := petrusViator.graceAndHabits.charity = true
  virtuosusVerecundaturExSuppositione         :=
    (stepActus petrusViator false false).personId = petrusViator.personId

  honestasEstStatusHonorabilis                := petrusViator.characters.confirmation = true
  honestasIdemReCumVirtute                    :=
    omega0Ontologia.gradus (.homo petrusViator) = omega0Ontologia.gradus (.homo paulusViator)
  honestasDifferensRationeAVirtute            := RatioBoni.honestum ≠ RatioBoni.delectabile
  honestasEstDecorSpiritualis                 := omega0Ontologia.formaSubstantialis (.homo petrusViator)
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

/-! ### Mutant 1: `II-II.q141.a1` objection denying that temperance is a virtue -/

def OBJ_q141_a1_TemperantiaNonEstVirtus (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  ¬ M.temperantiaEstVirtus

theorem OBJ_q141_a1_TemperantiaNonEstVirtus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q141_a1_TemperantiaNonEstVirtus M := by
  intro M hB hMut
  exact hMut hB.2.2.1.1.1

theorem OBJ_q141_a1_TemperantiaNonEstVirtus_counterfeit_sat :
    ∃ M_counter, OBJ_q141_a1_TemperantiaNonEstVirtus M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with temperantiaEstVirtus := paulusViator.graceAndHabits.charity = true }, ?_, ?_⟩
  · intro h; exact Bool.noConfusion h
  · intro hB
    exact OBJ_q141_a1_TemperantiaNonEstVirtus_refuted _ hB (fun h => Bool.noConfusion h)

/-! ### Mutant 2: `II-II.q141.a1` collapse of `mediumRationis` into justice's `mediumRei` -/

def MUT_q141_a1_MediumReiProRationis (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  M.mediumTemperantiae = .mediumRei

theorem MUT_q141_a1_MediumReiProRationis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q141_a1_MediumReiProRationis M := by
  intro M hB hMut
  dsimp [MUT_q141_a1_MediumReiProRationis] at hMut
  have hMed : M.mediumTemperantiae = .mediumRationis := hB.2.2.1.1.2.2.2
  rw [hMed] at hMut
  exact nomatch hMut

theorem MUT_q141_a1_MediumReiProRationis_counterfeit_sat :
    ∃ M_counter, MUT_q141_a1_MediumReiProRationis M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with mediumTemperantiae := .mediumRei }, rfl, ?_⟩
  intro hB
  exact MUT_q141_a1_MediumReiProRationis_refuted _ hB rfl

/-! ### Mutant 3: `II-II.q141.a4` objection placing sight as primary proper matter of temperance -/

def OBJ_q141_a4_VisusPrimarius (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  M.sensusPrimariusTemperantiae .visus

theorem OBJ_q141_a4_VisusPrimarius_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q141_a4_VisusPrimarius M := by
  intro M hB hMut
  exact hB.2.2.1.2.2.2.1.2.2.1 hMut

theorem OBJ_q141_a4_VisusPrimarius_counterfeit_sat :
    ∃ M_counter, OBJ_q141_a4_VisusPrimarius M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
    sensusPrimariusTemperantiae := fun s => s = .tactus ∨ s = .visus }, Or.inr rfl, ?_⟩
  intro hB
  exact OBJ_q141_a4_VisusPrimarius_refuted _ hB (Or.inr rfl)

/-! ### Mutant 4: `II-II.q141.a6` modal collapse of fitting life-necessity into absolute necessity -/

def MUT_q141_a6_RegulaNecessitasAbsoluta (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  M.ordoModalis.necessariumAbsolute M.regulaEstNecessitasPraesentisVitae

theorem MUT_q141_a6_RegulaNecessitasAbsoluta_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q141_a6_RegulaNecessitasAbsoluta M := by
  intro M hB hMut
  exact hB.2.2.1.2.2.2.2.2.1.2.2.2 hMut

theorem MUT_q141_a6_RegulaNecessitasAbsoluta_counterfeit_sat :
    ∃ M_counter, MUT_q141_a6_RegulaNecessitasAbsoluta M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨baseCounterState, rfl, ?_⟩
  intro hB
  exact MUT_q141_a6_RegulaNecessitasAbsoluta_refuted _ hB rfl

/-! ### Mutant 5: `II-II.q142.a1` Stoic/rigorist objection denying insensibility is a vice -/

def OBJ_q142_a1_InsensibilitasNonEstVitium (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  ¬ M.insensibilitasEstVitium

theorem OBJ_q142_a1_InsensibilitasNonEstVitium_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q142_a1_InsensibilitasNonEstVitium M := by
  intro M hB hMut
  exact hMut hB.2.2.2.1.1.1

theorem OBJ_q142_a1_InsensibilitasNonEstVitium_counterfeit_sat :
    ∃ M_counter, OBJ_q142_a1_InsensibilitasNonEstVitium M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
    insensibilitasEstVitium := omega0Ontologia.esseIdemCumEssentia .panisSubstantia }, ?_, ?_⟩
  · intro h; exact EntitasUniversi.noConfusion h
  · intro hB
    exact OBJ_q142_a1_InsensibilitasNonEstVitium_refuted _ hB
      (fun h => EntitasUniversi.noConfusion h)

/-! ### Mutant 6: `II-II.q144.a1` objection claiming shamefacedness is a full virtue *simpliciter* -/

def OBJ_q144_a1_VerecundiaEstVirtusSimpliciter (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  ¬ M.verecundiaNonEstVirtusSimpliciter

theorem OBJ_q144_a1_VerecundiaEstVirtusSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q144_a1_VerecundiaEstVirtusSimpliciter M := by
  intro M hB hMut
  exact hMut hB.2.2.2.2.2.1.1.2.1

theorem OBJ_q144_a1_VerecundiaEstVirtusSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q144_a1_VerecundiaEstVirtusSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
    verecundiaNonEstVirtusSimpliciter := paulusViator.statusViae = .comprehensorBeatus }, ?_, ?_⟩
  · intro h; exact StatusViae.noConfusion h
  · intro hB
    exact OBJ_q144_a1_VerecundiaEstVirtusSimpliciter_refuted _ hB
      (fun h => StatusViae.noConfusion h)

/-! ### Mutant 7: `II-II.q145.a3` conflating `honestum` and `utile` conceptually -/

def MUT_q145_a3_HonestumUtileNonDifferensRatione (M : II_II_Q141_Q145_DeTemperantiaState) : Prop :=
  ¬ M.distinctioBonorum.differensRatione .honestum .utile

theorem MUT_q145_a3_HonestumUtileNonDifferensRatione_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q145_a3_HonestumUtileNonDifferensRatione M := by
  intro M hB hMut
  exact hMut hB.2.2.2.2.2.2.2.2.1.2.2.1

theorem MUT_q145_a3_HonestumUtileNonDifferensRatione_counterfeit_sat :
    ∃ M_counter, MUT_q145_a3_HonestumUtileNonDifferensRatione M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
    distinctioBonorum :=
      { idemRe := fun _ _ =>
          omega0Ontologia.gradus (.homo petrusViator) = omega0Ontologia.gradus (.homo paulusViator)
        differensRatione := fun a b => a = b } }, ?_, ?_⟩
  · intro h; exact RatioBoni.noConfusion h
  · intro hB
    exact MUT_q145_a3_HonestumUtileNonDifferensRatione_refuted _ hB (fun h => RatioBoni.noConfusion h)

end FormalSumma.Mutants.II_II_Q141_Q145_DeTemperantiaMutants
