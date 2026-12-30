import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q49_Q53_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Qualitas", "Natura", "Motus", "Conveniens", "Determinatio", "Ratio", "PerSe", "PerAccidens", "Substantia", "Accidens", "Ens", "Esse", "ActusPurus", "MateriaPrima", "FormaSubstantialis", "PotentiaPassiva", "Habitualiter", "Simpliciter", "SecundumQuid", "SecundumSe", "Possibile", "Beatitudo", "Virtus", "IdemRe", "DifferensRatione", "AnalogiaEntis"]
@english_summary "Canonical non-trivial Ω₀ model witness for I_II_Q49_Q53_DeHabitibusEtVirtutibus (ST I-II, qq. 49-53, 20 articles), grounding all doctrinal theses, IP-0491..IP-0495 bridge premises, QualifiedPred distinctions, and all 4 non-bijective Disputatio structures in Ω₀, petrusViator, paulusViator, and omega0Ontologia."
-/

namespace FormalSumma.Models.I_II_Q49_Q53_DeHabitibusEtVirtutibusModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q49_Q53_DeHabitibusEtVirtutibus
open FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-triviality certificate (`|D| > 1`) confirming `witnessUniverse` contains strictly distinct
rational agents (`petrusViator ≠ paulusViator`, `|agents| > 1`) as well as distinct ontological grades.
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.albedoInhaerens := by
  refine ⟨omega0_non_trivial_agents, by decide, by decide⟩

/-- Canonical `OrdoModalis` instance grounded in `Ω₀`, preserving modal separation between
absolute necessity, suppositional necessity, and *ex convenientia* fittingness. -/
def omega0Modalis : OrdoModalis where
  necessariumAbsolute       := fun p => petrusViator = paulusViator ∧ p
  necessariumExSuppositione := fun p => Ω₀.eucharistia = true ∧ p
  conveniens                := fun p => Ω₀.dimensioSust = true ∧ p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ ⟨hEq, _⟩ => absurd hEq omega0_non_trivial_agents
  supp_impl_poss            := fun _ ⟨_, hp⟩ => hp
  conv_impl_poss            := fun _ ⟨_, hp⟩ => hp

/-- Canonical *idem re, differens ratione* relation grounded in `Ω₀` for habit intensity vs. essence. -/
def omega0DistinctioHabitus : DistinctioReEtRatione Ratio where
  idemRe           := fun _ _ => Ω₀.agents.length = 2
  differensRatione := fun r₁ r₂ => r₁.nomen ≠ r₂.nomen

/-- Canonical adjudicated state witness grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState :
    FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.I_II_Q49_Q53_DeHabitibusEtVirtutibusState where
  ip                                 := defaultIP

  U                                  := EntitasUniversi
  onto                               := omega0Ontologia
  modalis                            := omega0Modalis
  deus                               := .deusActusPurus
  habitusExemplar                    := .albedoInhaerens
  distinctioHabitusInSeEtParticipatio := omega0DistinctioHabitus

  habitusInCorporeQual               :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r m =>
        (r = .secundarioUtInstrumentumAnimae ∧ m = .dispositioAdOperationem) ∨
        (r = .imperfecteQuiaCausaeMutabiles ∧ m = .dispositioAdFormamAnimam) }
  habitusInEssentiaAnimaeQual        :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ =>
        r = .perParticipationemNaturaeDivinaeGratia ∧
        petrusViator.graceAndHabits.sanctifyingGrace = true }
  augmentumPerAdditionemQual         :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r m =>
        r = .extensioAdPluraObiecta ∧ m = .secundumFormamInSe }

  hasDisputatioEdge                  := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode                  := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts                   := fun a =>
    ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_II_q49_a2                  := disputatioOf .I_II_q49_a2
  target_q49_a2                      := disputatioTarget_I_II_q49_a2
  directResp_q49_a2                  := fun o => o = .obj2
  graph_I_II_q51_a3                  := disputatioOf .I_II_q51_a3
  target_q51_a3                      := disputatioTarget_Res0
  directResp_q51_a3                  := fun o => o = .obj1 ∨ o = .obj2 ∨ o = .obj3
  graph_I_II_q51_a4                  := disputatioOf .I_II_q51_a4
  rel_q51_a4                         := disputatioRel_I_II_q51_a4
  graph_I_II_q52_a3                  := disputatioOf .I_II_q52_a3
  target_q52_a3                      := disputatioTarget_Res0
  directResp_q52_a3                  := fun o => o = .obj1 ∨ o = .obj2 ∨ o = .obj3

  -- Question 49 (I-II.q49.a1..a4)
  habitusDerivaturAbHabendo          := fun _ => omega0Ontologia.gradus .albedoInhaerens = GradusEntis.accidensInhaerens
  habitusMoralisEstQualitas          := omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  habitusTantumPraedicamentumVestitus := petrusViator = paulusViator

  qualitasImplicatModumSubstantiae   := omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  distinctioSpeciesQualitatis        := fun _ => Ω₀.agents.length = 2
  habitusEtDispositioInPrimaSpecie   := petrusViator.graceAndHabits.acquiredJustice = true
  habitusDiffertADispDifficileMobile := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  habitusConveniensNaturaeBonus      := petrusViator.graceAndHabits.charity = true
  habitusNonConveniensNaturaeMalus   := paulusViator.graceAndHabits.charity = false

  habitusImportatOrdinemAdActum      := GenusActus.actusHumanus ≠ GenusActus.actusHominis
  naturaOrdinaturAdOperationem       := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  habitusInPotentiaPrincipaliterAdAct := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  habitusCarensOmniOrdineAdActum     := omega0Ontologia.habetPotentiamPass .deusActusPurus

  conditioNecessitatisHabitus        := fun _ => omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  necessariumEstAliquibusHabereHab   := ∃ a ∈ Ω₀.agents, omega0Ontologia.habetPotentiamPass (.homo a)
  habitusInActuPuroDeo               := omega0Ontologia.habetPotentiamPass .deusActusPurus

  -- Question 50 (I-II.q50.a1..a6)
  nullusHabitusOpPrincipaliterInCorp := omega0Ontologia.gradus (.homo petrusViator) ≠ GradusEntis.substantiaCorporeaBruta
  habitusFormaeUtSanitasImperfecti   := omega0Ontologia.materiaPrima .panisSubstantia
  alexanderNegavitHabitusInCorpore   := omega0Ontologia.gradus .panisSubstantia = GradusEntis.actusPurusDeus

  habitusOperativusInPotentiisAnimae := petrusViator.graceAndHabits.synderesis = true
  gratiaUtHabitusInEssentiaAnimae    := petrusViator.graceAndHabits.sanctifyingGrace = true
  habitusHumanusNatInEssentiaAnimae  := paulusViator.graceAndHabits.sanctifyingGrace = true

  habitusInPotentiaSensitiva         := fun m =>
    m = .exImperioRationis ∧
    omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.substantiaCompositaRationalis
  brutaHabentHabitusProprieDictos    := omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCompositaRationalis

  intellectusPossibilisUnicusAverr   := petrusViator.personId = paulusViator.personId
  habitusScientiaeInIntellectuPoss   := petrusViator ∈ Ω₀.agents ∧ paulusViator ∈ Ω₀.agents
  intelligereEstPropriusActusIntell  := omega0Ontologia.gradus (.homo paulusViator) = GradusEntis.substantiaCompositaRationalis

  voluntasPotentiaRationalisAdMulta  := petrusViator.graceAndHabits ≠ paulusViator.graceAndHabits
  habitusEstQuoQuisUtiturCumVoluerit := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  habitusInVoluntate                 := petrusViator.graceAndHabits.charity = true

  angeliCarensPotentiaMateriali      := ¬ omega0Ontologia.materiaPrima .angelusMichael
  angeliHabentPotentiamIntellectivam := omega0Ontologia.habetPotentiamPass .angelusMichael
  habitusOperativiInAngelis          := omega0Ontologia.gradus .angelusMichael = GradusEntis.substantiaSeparataAngelus
  habitusAdEsseNaturaleInAngelis     := omega0Ontologia.materiaPrima .angelusMichael

  -- Question 51 (I-II.q51.a1..a4)
  origoNaturalisHabitus              := fun o => o ≠ .totaliterANaturaInHomine ∧ Ω₀.agents.length = 2
  intellectusPrincipiorumInchoative  := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  seminaVirtutumNaturaliaInAppetitu  := paulusViator.graceAndHabits.synderesis = true

  agensMereActivumAcquiritHabitum    := omega0Ontologia.habetPotentiamPass .deusActusPurus
  habitusExActibusInMoventeMoto      := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  multiplicitasActuumCausatHabitum   := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true

  activumDebetTotaliterVincerePass   := omega0Ontologia.formaSubstantialis (.homo paulusViator)
  virtusMoralisGeneraturUnoActu      := paulusViator.graceAndHabits.acquiredJustice = true
  scientiaPotestGenerariUnoActuInt   := petrusViator.graceAndHabits.synderesis = true
  opinioEtMemoriaGeneranturUnoActu   := paulusViator.graceAndHabits.charity = true

  habitusInfusiADeo                  := fun _ => (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  habitusAdBeatitudinemExceduntNat   := (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  deusPotestProducereSineSecCausis   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus

  -- Question 52 (I-II.q52.a1..a3)
  augmentumTransferturAnalogice      := AnalogiaEntis.analogiaProportionalitatis ≠ AnalogiaEntis.univocum
  formaSubstantialisEtIndivRecMagMin := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  habitusAugentur                    := fun _ => petrusViator.graceAndHabits.charity = true

  augmentumPerAdditionemFormae       := petrusViator = paulusViator
  augmentumPerProfundioremPartic     := (stepGratia paulusViator).graceAndHabits.charity = true

  similesActusSimilesHabitusCausant  := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  quilibetActusAugetHabitum          := (stepActus paulusViator false false).graceAndHabits.acquiredJustice = true
  actusProportionatusAugetAutDisp    := (stepActus petrusViator true false).graceAndHabits.acquiredJustice = true
  actusRemissiorDisponitAdDiminut    := (stepActus petrusViator false true).graceAndHabits.charity = false

  -- Question 53 (I-II.q53.a1..a3)
  corruptioHabitusModi               := fun _ => CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  habitusCorporalesCorrumpUtroque    := omega0Ontologia.materiaPrima (.homo petrusViator)
  habitusScientiaeCorruptioPerFalsam := petrusViator.personId ≠ paulusViator.personId
  habitusAppetitiviPerIudiciumContr  := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  habitusPrimorumPrincipIncorrupt    := ∀ a ∈ Ω₀.agents, (stepActus a false true).graceAndHabits.synderesis = true

  habitusDiminuiturUtAugetur         := Ω₀.agents.length = 2
  diminutioEstViaAdCorruptionem      := (stepActus petrusViator false true).graceAndHabits.charity = false
  habitusPrimorumPrincipDiminuitur   := (stepActus petrusViator false true).graceAndHabits.synderesis = false

  cessatioAbActuCorrumpitPerSe       := CausalitasModus.perSe = CausalitasModus.perAccidens
  cessatioAbActuPerAccidensRemovens  := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  cessatioExponitPassionesEtPhantasm := paulusViator.graceAndHabits.acquiredJustice = false

/-- Soundness proof establishing that `witnessState` satisfies `RespondeoBody` for `ST I-II, qq. 49-53`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q49_Q53_DeHabitibusEtVirtutibus.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    dsimp [DisputatioWellFormed, witnessState]
    refine ⟨fun _ => rfl, fun _ _ => Iff.rfl, fun _ _ => Iff.rfl,
      rfl, rfl, rfl, rfl, rfl, Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl),
      rfl, rfl, rfl, rfl, Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl)⟩
  · -- CoreQ49_DeHabitibusInGenerali
    dsimp [CoreQ49_DeHabitibusInGenerali,
      Thesis_I_II_q49_a1, Thesis_I_II_q49_a2, Thesis_I_II_q49_a3, Thesis_I_II_q49_a4,
      witnessState, omega0Ontologia, gradusOf]
    refine ⟨⟨fun _ => rfl, rfl, rfl, omega0_non_trivial_agents⟩,
      ⟨trivial, fun _ => rfl, rfl, rfl, rfl, rfl⟩,
      ⟨by decide, trivial, by decide, fun h => h rfl⟩,
      ⟨rfl, fun _ => by decide, ⟨petrusViator, by simp [Ω₀], by decide⟩, fun h => h rfl⟩⟩
  · -- CoreQ50_DeSubiectoHabituum
    dsimp [CoreQ50_DeSubiectoHabituum,
      Thesis_I_II_q50_a1, Thesis_I_II_q50_a2, Thesis_I_II_q50_a3,
      Thesis_I_II_q50_a4, Thesis_I_II_q50_a5, Thesis_I_II_q50_a6,
      witnessState, omega0Ontologia, gradusOf]
    refine ⟨⟨by decide, trivial, by decide, omega0_non_trivial_agents,
        Or.inl ⟨rfl, rfl⟩, omega0_non_trivial_agents, Or.inr ⟨rfl, rfl⟩⟩,
      ⟨rfl, rfl, by decide, omega0_non_trivial_agents, ⟨rfl, rfl⟩⟩,
      ⟨fun ⟨h, _⟩ => ModusPotentiaeSensitivae.noConfusion h, ⟨rfl, rfl⟩, by decide⟩,
      ⟨by decide, ⟨by simp [Ω₀], by simp [Ω₀]⟩, rfl⟩,
      ⟨by decide, rfl, rfl⟩,
      ⟨id, by decide, rfl, id⟩⟩
  · -- CoreQ51_DeCausaHabituum
    dsimp [CoreQ51_DeCausaHabituum,
      Thesis_I_II_q51_a1, Thesis_I_II_q51_a2, Thesis_I_II_q51_a3, Thesis_I_II_q51_a4,
      witnessState, omega0Modalis, omega0Ontologia, gradusOf]
    refine ⟨⟨fun ⟨h, _⟩ => h rfl, ⟨by decide, rfl⟩, ⟨by decide, rfl⟩, ?_, rfl⟩,
      ⟨fun h => h rfl, by decide, rfl⟩,
      ⟨trivial, by decide, rfl, by decide⟩,
      ⟨rfl, rfl, rfl, rfl, ⟨rfl, rfl⟩⟩⟩
    intro a ha
    simp only [Ω₀, List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl <;> rfl
  · -- CoreQ52_DeAugmentoHabituum
    dsimp [CoreQ52_DeAugmentoHabituum,
      Thesis_I_II_q52_a1, Thesis_I_II_q52_a2, Thesis_I_II_q52_a3,
      witnessState, omega0DistinctioHabitus, omega0Ontologia, gradusOf]
    refine ⟨⟨by decide, by decide, rfl, rfl, rfl, by decide⟩,
      ⟨omega0_non_trivial_agents, rfl, omega0_non_trivial_agents, ⟨rfl, rfl⟩⟩,
      ⟨rfl, by decide, rfl, rfl⟩⟩
  · -- CoreQ53_DeCorruptioneHabituum
    dsimp [CoreQ53_DeCorruptioneHabituum,
      Thesis_I_II_q53_a1, Thesis_I_II_q53_a2, Thesis_I_II_q53_a3,
      witnessState, omega0Ontologia, gradusOf]
    refine ⟨⟨by decide, by decide, trivial, by decide, rfl, ?_⟩,
      ⟨rfl, rfl, by decide⟩,
      ⟨by decide, by decide, rfl⟩⟩
    intro a ha
    simp only [Ω₀, List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl <;> rfl

end FormalSumma.Models.I_II_Q49_Q53_DeHabitibusEtVirtutibusModel
