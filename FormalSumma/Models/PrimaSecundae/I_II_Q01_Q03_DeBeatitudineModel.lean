import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q01_Q03_DeBeatitudine

/-!
@provenance st_id="I-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Ratio", "CausaFinalis", "Determinatio", "Motus", "ActusHumanus", "Accidens", "PerSe", "PerAccidens", "Possibile", "UltimusFinis", "Intentio", "Consilium", "Simpliciter", "SecundumSe", "Beatitudo", "Essentia", "Participatio", "Conveniens", "Virtus", "Habitus", "Fruitio", "ActusSecundus"]
@english_summary "Canonical non-trivial Ω₀ model witness for I_II_Q01_Q03_DeBeatitudine (ST I-II, qq. 1-3), grounding every doctrinal thesis, modal distinction, IP-0011..IP-0015 premise, and non-bijective Disputatio record in Ω₀, petrusViator, paulusViator, and omega0Ontologia."
-/

namespace FormalSumma.Models.I_II_Q01_Q03_DeBeatitudineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q01_Q03_DeBeatitudine
open FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Canonical `OrdoModalis` instance grounded in `Ω₀`, preserving separation between
absolute necessity, suppositional necessity, and *ex convenientia* fittingness. -/
def omega0Modalis : OrdoModalis where
  necessariumAbsolute       := fun p => petrusViator = paulusViator ∧ p
  necessariumExSuppositione := fun p => Ω₀.eucharistia = true ∧ p
  conveniens                := fun p => Ω₀.dimensioSust = true ∧ p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ ⟨hEq, _⟩ => absurd hEq omega0_non_trivial_agents
  supp_impl_poss            := fun _ ⟨_, hp⟩ => hp
  conv_impl_poss            := fun _ ⟨_, hp⟩ => hp

/-- Canonical non-bijective `Disputatio` witness for `I-II.q1.a8` (3 OBJ, 1 SC, 0 separate RES). -/
def omega0DisputatioQ1A8 : DisputatioQ1A8 where
  obicitur                     := fun _ => omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus
  sedContra                    := petrusViator ≠ paulusViator
  respondeo                    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  directaInRespondeo           := fun _ => Ω₀.agents.length = 2
  numerusObiectionum           := 3
  numerusSedContra             := 1
  numerusResponsionumSeparatum := 0
  mappa                        := disputatioMap_I_II_q1_a8

/-- Canonical non-bijective `Disputatio` witness for `I-II.q3.a2` (6 OBJ, 1 SC, 4 RES, DirectResp OBJ_5, OBJ_6). -/
def omega0DisputatioQ3A2 : DisputatioQ3A2 where
  obicitur                     := fun _ => omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  sedContra                    := GenusOperationis.operatioImmanens ≠ GenusOperationis.actioTransiens
  respondeo                    := StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  solvitPerResponsionem        := fun r o m => mappa_q3_a2 r = (o, m)
  directaInRespondeo           := fun o => directaInCorpore_q3_a2 o = true
  numerusObiectionum           := 6
  numerusSedContra             := 1
  numerusResponsionumSeparatum := 4
  mappa                        := disputatioMap_I_II_q3_a2

/-- Canonical adjudicated state witness grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState :
    FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.I_II_Q01_Q03_DeBeatitudineState where
  ip                                               := defaultIP
  modalis                                          := omega0Modalis

  -- Question 1 (I-II.q1.a1..a8)
  actusHumanusExVoluntateDeliberata                := GenusActus.actusHumanus ≠ GenusActus.actusHominis
  omnisActusHumanusPropterFinem                    := ∀ a ∈ Ω₀.agents, a.personId > 0
  actusHominisHabetDominium                        := GenusActus.actusHominis = GenusActus.actusHumanus

  omneAgensAgitPropterFinem                        := Ω₀.agents.length > 1
  rationalisMovetSeAdFinem                         := petrusViator ∈ Ω₀.agents ∧ paulusViator ∈ Ω₀.agents
  irrationalisDirigiturAbAlio                      := omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCorporeaBruta
  rationalisTantumAgitPropterFinem                 := petrusViator = paulusViator

  actusDatSpeciemInOrdineMorali                    := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  finisPerSeDatSpeciemMoralem                      := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  finisPerAccidensDatSpeciem                       := CausalitasModus.perSe = CausalitasModus.perAccidens
  ratioFinisDeterminatSpeciemMoralem               := petrusViator.graceAndHabits.synderesis = true

  proceditInInfinitumIntentionePerSe               := Ω₀.agents.length = 0
  proceditInInfinitumExecutionePerSe               := petrusViator.personId = paulusViator.personId
  daturUltimusFinisVitaeHumanae                    := omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus

  uniusHominisUnicusUltimusFinis                   := ∃ g : EntitasUniversi, omega0Ontologia.gradus g = GradusEntis.actusPurusDeus ∧ ∀ g' : EntitasUniversi, omega0Ontologia.gradus g' = GradusEntis.actusPurusDeus → g' = g
  ultimusFinisQuietatTotaliterAppetitum            := ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  pluresUltimiFinesReDistincti                     := ∃ g₁ g₂ : EntitasUniversi, g₁ ≠ g₂ ∧ omega0Ontologia.gradus g₁ = GradusEntis.actusPurusDeus ∧ omega0Ontologia.gradus g₂ = GradusEntis.actusPurusDeus

  omneVolitumSubRationeBoni                        := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  omniaVolitaOrdinanturInUltimumFinem              := ∀ a ∈ Ω₀.agents, a.statusViae = StatusViae.inVia
  ultimusFinisMovetAppetitumPrimum                 := omega0Ontologia.esseIdemCumEssentia .deusActusPurus

  conveniuntOmnesSecundumRationemFinis             := petrusViator.statusViae = paulusViator.statusViae
  conveniuntOmnesSimpliciterInObjectoFinis         := petrusViator.graceAndHabits = paulusViator.graceAndHabits
  diversitasInIdInQuoInvenitur                     := petrusViator.graceAndHabits ≠ paulusViator.graceAndHabits
  recteDispositiInBonoIncreato                     := petrusViator.graceAndHabits.charity = true

  omnesCreaturaeConveniuntFinisCuius               := ∀ x : EntitasUniversi, x = .deusActusPurus ∨ omega0Ontologia.habetPotentiamPass x
  rationalesAttinguntCognoscendoEtAmando           := omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.substantiaCompositaRationalis
  irrationalesAttinguntPerSimilitudinem            := omega0Ontologia.gradus .panisSubstantia ≠ GradusEntis.substantiaCompositaRationalis
  irrationalesConveniuntInFinisQuoRationali        := omega0Ontologia.gradus .panisSubstantia = GradusEntis.substantiaCompositaRationalis

  -- Question 2 (I-II.q2.a1..a8)
  divitiaeNaturalesOrdinanturAdNaturam             := omega0Ontologia.materiaPrima .panisSubstantia
  divitiaeArtificialesOrdinanturAdNaturales        := omega0Ontologia.gradus .albedoInhaerens = GradusEntis.accidensInhaerens
  inDivitiisNaturalibus                            := omega0Ontologia.gradus .panisSubstantia = GradusEntis.actusPurusDeus
  inDivitiisArtificialibus                         := omega0Ontologia.gradus .albedoInhaerens = GradusEntis.actusPurusDeus

  honorEstSignumExcellentiae                       := omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  honorEstIpsaExcellentia                          := omega0Ontologia.gradus .albedoInhaerens = GradusEntis.substantiaCompositaRationalis
  inHonoribus                                      := GenusBoni.honor = GenusBoni.bonumIncreatumDeus

  famaEstNotitiaHumanaMutabilis                    := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  famaCausatBonumRei                               := omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)
  notitiaDivinaCausatBonum                         := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  inFamaGloria                                     := GenusBoni.famaGloria = GenusBoni.bonumIncreatumDeus

  potestasHabetRationemPrincipii                   := petrusViator.ecclesialBonds.jurisdiction = true
  potestasIndifferensAdBonumEtMalum                := petrusViator.ecclesialBonds.jurisdiction = true ∧ paulusViator.ecclesialBonds.jurisdiction = false
  inPotestate                                      := GenusBoni.potestas = GenusBoni.bonumIncreatumDeus

  homoEstSummumBonum                               := omega0Ontologia.gradus (.homo petrusViator) = GradusEntis.actusPurusDeus
  bonumCorporisSubordinaturAnimae                  := omega0Ontologia.gradus (.homo petrusViator) ≠ GradusEntis.substantiaCorporeaBruta
  inBonoCorporis                                   := GenusBoni.bonumCorporis = GenusBoni.bonumIncreatumDeus

  delectatioEstPerSeAccidensBeatitudinis           := omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  delectatioEstQuiesInBonoHabito                   := petrusViator.graceAndHabits.charity = true ∧ petrusViator.graceAndHabits.sanctifyingGrace = true
  inVoluptateUtEssentia                            := GenusBoni.voluptasDelectatio = GenusBoni.bonumIncreatumDeus

  animaEstInPotentiaAdPerfectionem                 := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  inBonoAnimaeUtFinisCuius                         := GenusBoni.bonumAnimae = GenusBoni.bonumIncreatumDeus
  beatitudoUtFinisQuoPertinetAdAnimam              := omega0Ontologia.gradus (.homo paulusViator) = GradusEntis.substantiaCompositaRationalis

  omneBonumCreatumEstParticipatum                  := ∀ x : EntitasUniversi, x ≠ .deusActusPurus → omega0Ontologia.habetPotentiamPass x
  inAliquoBonoCreato                               := GenusBoni.aliudBonumCreatum = GenusBoni.bonumIncreatumDeus
  solumBonumIncreatumQuietatVoluntatem             := ∀ x : EntitasUniversi, omega0Ontologia.esseIdemCumEssentia x ↔ x = .deusActusPurus
  inBonoIncreatoUtFinisCuius                       := omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus

  -- Question 3 (I-II.q3.a1..a8)
  beatitudoUtFinisCuiusEstIncreata                 := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  beatitudoUtFinisQuoEstCreata                     := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  beatitudoUtFinisQuoEstIncreata                   := ModusFinis.finisQuo = ModusFinis.finisCuius

  beatitudoCreataEstOperatioImmanens               := GenusOperationis.operatioImmanens ≠ GenusOperationis.actioTransiens
  beatitudoCreataEstActusPrimusTantum              := GenusOperationis.operatioImmanens = GenusOperationis.actioTransiens
  beatitudoPerfectaEstOperatioContinua             := (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  beatitudoImperfectaEstContinua                   := petrusViator.statusViae = .comprehensorBeatus

  intellectivaPertinetEssentialiter                := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  sensitivaPertinetEssentialiter                   := PotentiaAnimae.sensitiva = PotentiaAnimae.intellectusSpeculativus
  vegetativaPertinetEssentialiter                  := PotentiaAnimae.vegetativa = PotentiaAnimae.intellectusSpeculativus
  sensitivaPertinetAntecedenterInVia               := ModusPertinentiaeAdBeatitudinem.antecedenter ≠ ModusPertinentiaeAdBeatitudinem.essentialiter
  sensitivaPertinetConsequenterInPatria            := ModusPertinentiaeAdBeatitudinem.consequenter ≠ ModusPertinentiaeAdBeatitudinem.essentialiter

  intellectusRedditFinemPraesentem                 := ModusAssimilatio.cognoscendoEtAmando ≠ ModusAssimilatio.participandoSimilitudinem
  intellectusPertinetEssentialiter                 := PotentiaAnimae.intellectusSpeculativus ≠ PotentiaAnimae.voluntas
  voluntasPertinetEssentialiter                    := PotentiaAnimae.voluntas = PotentiaAnimae.intellectusSpeculativus
  voluntasPertinetConsequenterFruitio              := (stepGratia paulusViator).graceAndHabits.charity = true

  intellectusSpeculativusEssentialiter             := PotentiaAnimae.intellectusSpeculativus ≠ PotentiaAnimae.intellectusPracticus
  intellectusPracticusEssentialiter                := PotentiaAnimae.intellectusPracticus = PotentiaAnimae.intellectusSpeculativus
  contemplatioDivinaPropterSe                      := omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus
  obiectumDivinumOperabileAbHomine                 := omega0Ontologia.materiaPrima .deusActusPurus

  scientiaeSpeculativaeExSensibilibus              := omega0Ontologia.materiaPrima .panisSubstantia
  scientiaeSpeculativaeAttinguntEssentiamDei       := omega0Ontologia.esseIdemCumEssentia .panisSubstantia
  beatitudoPerfectaInScientiisSpeculativis         := ModusCognoscendiDeum.scientiaSpeculativa = ModusCognoscendiDeum.visioEssentiaeDivinae
  beatitudoImperfectaParticipatScientias           := GradusBeatitudinis.beatitudoPerfecta ≠ GradusBeatitudinis.beatitudoImperfecta

  substantiaeSeparataeHabentVeritatemParticipatam  := omega0Ontologia.habetPotentiamPass .angelusMichael
  cognitioAngelorumAttingitEssentiamDei            := omega0Ontologia.esseIdemCumEssentia .angelusMichael
  beatitudoPerfectaInCognitioneAngelorum           := ModusCognoscendiDeum.cognitioSubstantiaeSeparatae = ModusCognoscendiDeum.visioEssentiaeDivinae
  beatitudoImperfectaParticipatCognitionemAngelorum := omega0Ontologia.gradus .angelusMichael = GradusEntis.substantiaSeparataAngelus

  desideriumNaturaleIntellectusNonInane            := ∃ s : RationalAgentState, s ∈ Ω₀.agents ∧ (stepMors s .comprehensorBeatus).statusViae = .comprehensorBeatus
  cognitioTantumQuiaEstQuietatIntellectum          := omega0Ontologia.gradus .angelusMichael = GradusEntis.actusPurusDeus
  visioEssentiaeDivinaeQuietatIntellectum          := ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  solaVisioEssentiaeDivinaeEstBeatitudoPerfecta    := omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus ∧ ModusCognoscendiDeum.visioEssentiaeDivinae ≠ ModusCognoscendiDeum.scientiaSpeculativa
  visioBeatificaConvenienterElevata                := ∀ s ∈ Ω₀.agents, (stepMors (stepGratia s) .comprehensorBeatus).graceAndHabits.sanctifyingGrace = true

  disputatio_q1_a8                                 := omega0DisputatioQ1A8
  disputatio_q3_a2                                 := omega0DisputatioQ3A2

/-- Main soundness theorem proving `witnessState` satisfies the full `RespondeoBody` of `ST I-II, qq. 1-3`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_⟩
  · -- RespondeoQ1
    dsimp [RespondeoQ1, witnessState, omega0Modalis, omega0Ontologia, gradusOf]
    refine ⟨by decide, ?_, by decide, by decide, ⟨rfl, by decide⟩, ?_, rfl,
      omega0_non_trivial_agents, trivial, by decide, by decide, rfl, by decide, by decide,
      rfl, ?_, ?_, ?_, ?_, ?_, rfl, rfl, ?_, ?_, rfl, ?_, rfl, by decide, by decide⟩
    · intro a ha
      simp only [Ω₀, List.mem_cons, List.not_mem_nil, or_false] at ha
      rcases ha with rfl | rfl <;> decide
    · exact ⟨by simp [Ω₀], by simp [Ω₀]⟩
    · refine ⟨.deusActusPurus, rfl, ?_⟩
      intro g hg
      cases g <;> simp at hg ⊢
    · intro h
      exact h rfl
    · rintro ⟨g₁, g₂, hne, h₁, h₂⟩
      cases g₁ <;> cases g₂ <;> simp at h₁ h₂
      exact hne rfl
    · intro a ha
      simp only [Ω₀, List.mem_cons, List.not_mem_nil, or_false] at ha
      rcases ha with rfl | rfl <;> rfl
    · intro a ha
      simp only [Ω₀, List.mem_cons, List.not_mem_nil, or_false] at ha
      rcases ha with rfl | rfl <;> rfl
    · decide
    · decide
    · intro x
      cases x with
      | deusActusPurus => exact Or.inl rfl
      | angelusMichael => exact Or.inr (fun h => EntitasUniversi.noConfusion h)
      | homo _ => exact Or.inr (fun h => EntitasUniversi.noConfusion h)
      | panisSubstantia => exact Or.inr (fun h => EntitasUniversi.noConfusion h)
      | corpusNaturaleLapideum => exact Or.inr (fun h => EntitasUniversi.noConfusion h)
      | animalIrrationaleBrutum => exact Or.inr (fun h => EntitasUniversi.noConfusion h)
      | albedoInhaerens => exact Or.inr (fun h => EntitasUniversi.noConfusion h)
      | habitusQualitasInhaerens => exact Or.inr (fun h => EntitasUniversi.noConfusion h)
      | speciesEucharisticaSineSubiecto => exact Or.inr (fun h => EntitasUniversi.noConfusion h)
  · -- RespondeoQ2
    dsimp [RespondeoQ2, witnessState, omega0Ontologia, gradusOf]
    refine ⟨trivial, rfl, by decide, by decide, trivial, by decide, by decide,
      by decide, by decide, rfl, by decide, rfl, ⟨rfl, rfl⟩, by decide,
      by decide, by decide, by decide, rfl, ⟨rfl, rfl⟩, by decide, by decide,
      by decide, rfl, ?_, by decide, ?_, rfl⟩
    · intro x hx
      exact hx
    · intro x
      exact Iff.rfl
  · -- RespondeoQ3
    dsimp [RespondeoQ3, witnessState, omega0Modalis, omega0Ontologia, gradusOf]
    refine ⟨rfl, by decide, by decide, by decide, by decide, rfl, by decide,
      trivial, by decide, by decide, by decide, by decide, by decide, by decide,
      by decide, rfl, by decide, by decide, rfl, id, trivial, by decide, by decide,
      by decide, by decide, by decide, by decide, rfl, ?_, by decide,
      fun h => h rfl, ⟨rfl, by decide⟩, ?_, ⟨rfl, ?_⟩⟩
    · exact ⟨petrusViator, by simp [Ω₀], rfl⟩
    · intro s hs
      simp only [Ω₀, List.mem_cons, List.not_mem_nil, or_false] at hs
      rcases hs with rfl | rfl <;> rfl
    · intro s hs
      simp only [Ω₀, List.mem_cons, List.not_mem_nil, or_false] at hs
      rcases hs with rfl | rfl <;> rfl
  · -- disputatioQ1A8_sound
    dsimp [disputatioQ1A8_sound, witnessState, omega0DisputatioQ1A8, omega0Ontologia, gradusOf]
    refine ⟨rfl, rfl, rfl, omega0_non_trivial_agents, rfl, ?_, rfl⟩
    intro _
    exact ⟨rfl, rfl⟩
  · -- disputatioQ3A2_sound
    dsimp [disputatioQ3A2_sound, witnessState, omega0DisputatioQ3A2, omega0Ontologia, gradusOf]
    refine ⟨rfl, rfl, rfl, by decide, by decide, ?_, ?_, ?_, rfl⟩
    · intro _
      decide
    · intro r
      cases r <;> rfl
    · intro _
      exact Iff.rfl

/-- `@non_trivial_witness`: `Ω₀` contains distinct rational agents (`|D| > 1`,
`petrusViator ≠ paulusViator`), distinct ontological grades separating `ActusPurus` from
created beings, and distinct habitual dispositions across pilgrims. -/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧
    Ω₀.agents.length > 1 ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia ∧
    petrusViator.graceAndHabits ≠ paulusViator.graceAndHabits := by
  refine ⟨omega0_non_trivial_agents, by decide, omega0_non_trivial_entitates.1, by decide⟩

end FormalSumma.Models.I_II_Q01_Q03_DeBeatitudineModel
