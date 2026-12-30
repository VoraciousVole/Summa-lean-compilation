import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q04_Q06_DeIncarnatione

/-!
@provenance st_id="III.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Esse", "Suppositum", "Hypostasis", "PerSe", "Conveniens", "Ratio", "CorpusCaeleste", "Substantia", "FormaSubstantialis", "Simpliciter", "SecundumQuid", "Intentio", "Gratia"]
@english_summary "Concrete, non-trivial model witness for ST III, qq. 4-6 (III_Q04_Q06_DeIncarnatione) instantiated directly over the canonical Thomistic universe Ω₀, proving RespondeoBody witnessState, exact Ω₀ unification theorems by rfl, and |D| > 1 distinctness."
-/

namespace FormalSumma.Models.III_Q04_Q06_DeIncarnationeModel

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q04_Q06_DeIncarnatione
open FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione
open FormalSumma.Models

/-! ### Canonical Universe Anchor, Non-Collapsing Modality & Trinitarian System -/

/-- Direct link to the shared canonical Thomistic universe `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Non-collapsing Thomistic modality separating `conveniens` from `necessariumAbsolute`
(`ST III, q. 1, a. 2`), preventing trivial modal collapse in the model witness. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

/-- Canonical `SystemaTrinitarium` grounded in `EntitasUniversi.deusActusPurus` with
pairwise distinct constitutive relations of origin. -/
def witnessTrinitas : SystemaTrinitarium EntitasUniversi where
  essentiaUnica    := .deusActusPurus
  essentiaPersonae := fun _ => .deusActusPurus
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva := fun
    | .pater          => .paternitas
    | .filius         => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := by
    intro p q hpq
    cases p <;> cases q
    · exact absurd rfl hpq
    · decide
    · decide
    · decide
    · exact absurd rfl hpq
    · decide
    · decide
    · decide
    · exact absurd rfl hpq

/-! ### Exact 49-Edge *Disputatio* Graph (`III.q4.a1`..`III.q6.a6`) -/

/-- Complete list of the 49 directed resolution edges matching `censusCluster` across
all 16 articles of `ST III, qq. 4-6`. -/
def canonicalNexus : List NexusDisputationis :=
  [ -- III.q4.a1 (4 OBJ, 4 RES)
    ⟨id_III_q4_a1, 1, 1, .refutedPremise⟩
  , ⟨id_III_q4_a1, 2, 2, .refutedPremise⟩
  , ⟨id_III_q4_a1, 3, 3, .refutedPremise⟩
  , ⟨id_III_q4_a1, 4, 4, .refutedPremise⟩
    -- III.q4.a2 (3 OBJ, 3 RES)
  , ⟨id_III_q4_a2, 1, 1, .refutedPremise⟩
  , ⟨id_III_q4_a2, 2, 2, .refutedPremise⟩
  , ⟨id_III_q4_a2, 3, 3, .refutedPremise⟩
    -- III.q4.a3 (3 OBJ, 3 RES)
  , ⟨id_III_q4_a3, 1, 1, .refutedPremise⟩
  , ⟨id_III_q4_a3, 2, 2, .refutedPremise⟩
  , ⟨id_III_q4_a3, 3, 3, .refutedPremise⟩
    -- III.q4.a4 (3 OBJ, 3 RES; OBJ_2 distinguished)
  , ⟨id_III_q4_a4, 1, 1, .refutedPremise⟩
  , ⟨id_III_q4_a4, 2, 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q4_a4, 3, 3, .refutedPremise⟩
    -- III.q4.a5 (3 OBJ, 3 RES)
  , ⟨id_III_q4_a5, 1, 1, .refutedPremise⟩
  , ⟨id_III_q4_a5, 2, 2, .refutedPremise⟩
  , ⟨id_III_q4_a5, 3, 3, .refutedPremise⟩
    -- III.q4.a6 (3 OBJ, 3 RES)
  , ⟨id_III_q4_a6, 1, 1, .refutedPremise⟩
  , ⟨id_III_q4_a6, 2, 2, .refutedPremise⟩
  , ⟨id_III_q4_a6, 3, 3, .refutedPremise⟩
    -- III.q5.a1 (3 OBJ, 3 RES)
  , ⟨id_III_q5_a1, 1, 1, .refutedPremise⟩
  , ⟨id_III_q5_a1, 2, 2, .refutedPremise⟩
  , ⟨id_III_q5_a1, 3, 3, .refutedPremise⟩
    -- III.q5.a2 (3 OBJ, 3 RES; OBJ_1 distinguished)
  , ⟨id_III_q5_a2, 1, 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q5_a2, 2, 2, .refutedPremise⟩
  , ⟨id_III_q5_a2, 3, 3, .refutedPremise⟩
    -- III.q5.a3 (3 OBJ, 3 RES)
  , ⟨id_III_q5_a3, 1, 1, .refutedPremise⟩
  , ⟨id_III_q5_a3, 2, 2, .refutedPremise⟩
  , ⟨id_III_q5_a3, 3, 3, .refutedPremise⟩
    -- III.q5.a4 (3 OBJ, 3 RES)
  , ⟨id_III_q5_a4, 1, 1, .refutedPremise⟩
  , ⟨id_III_q5_a4, 2, 2, .refutedPremise⟩
  , ⟨id_III_q5_a4, 3, 3, .refutedPremise⟩
    -- III.q6.a1 (3 OBJ, 3 RES; OBJ_1, OBJ_2 distinguished)
  , ⟨id_III_q6_a1, 1, 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q6_a1, 2, 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q6_a1, 3, 3, .refutedPremise⟩
    -- III.q6.a2 (3 OBJ, 3 RES)
  , ⟨id_III_q6_a2, 1, 1, .refutedPremise⟩
  , ⟨id_III_q6_a2, 2, 2, .refutedPremise⟩
  , ⟨id_III_q6_a2, 3, 3, .refutedPremise⟩
    -- III.q6.a3 (3 OBJ, 3 RES)
  , ⟨id_III_q6_a3, 1, 1, .refutedPremise⟩
  , ⟨id_III_q6_a3, 2, 2, .refutedPremise⟩
  , ⟨id_III_q6_a3, 3, 3, .refutedPremise⟩
    -- III.q6.a4 (3 OBJ, 3 RES; OBJ_2 distinguished)
  , ⟨id_III_q6_a4, 1, 1, .refutedPremise⟩
  , ⟨id_III_q6_a4, 2, 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q6_a4, 3, 3, .refutedPremise⟩
    -- III.q6.a5 (3 OBJ, 3 RES; OBJ_1 distinguished)
  , ⟨id_III_q6_a5, 1, 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q6_a5, 2, 2, .refutedPremise⟩
  , ⟨id_III_q6_a5, 3, 3, .refutedPremise⟩
    -- III.q6.a6 (3 OBJ, 3 RES)
  , ⟨id_III_q6_a6, 1, 1, .refutedPremise⟩
  , ⟨id_III_q6_a6, 2, 2, .refutedPremise⟩
  , ⟨id_III_q6_a6, 3, 3, .refutedPremise⟩
  ]

theorem canonicalNexus_length : canonicalNexus.length = 49 := by decide

/-! ### Canonical Witness State Over `Ω₀` (`witnessState`) -/

/-- Canonical instantiation of `III_Q04_Q06_DeIncarnationeState` directly over `EntitasUniversi`
and `omega0Ontologia` from `CanonicalUniverse`, grounded in `petrusViator` (singular human
nature witness) and `paulusViator` (distinct rational viator in `Ω₀`), `deusActusPurus`
(the Word assuming in the Person of the Son), and `albedoInhaerens` (inhering accidental
grade of habitual grace). -/
def witnessState : III_Q04_Q06_DeIncarnationeState where
  ip              := defaultIP
  U               := EntitasUniversi
  EssentiaDivina  := EntitasUniversi
  onto            := omega0Ontologia
  modalis         := witnessOrdoModalis
  trinitas        := witnessTrinitas
  personaAssumens := .filius
  -- Designated Christological / anthropological witnesses in `Ω₀`
  verbumDei           := .deusActusPurus
  naturaHumanaChristi := .homo petrusViator
  suppositumChristi   := ⟨.deusActusPurus⟩
  naturaNomen         := ⟨.homo petrusViator⟩
  essentiaNomen       := ⟨.homo petrusViator⟩
  essePersonaliter    := ⟨.deusActusPurus⟩
  ratioAssumptionis   := ⟨"UnioHypostatica"⟩
  caroChristi         := .homo petrusViator
  animaChristi        := .homo petrusViator
  mensChristi         := .homo petrusViator
  gratiaHabitualis    := .albedoInhaerens
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predAssumptioAbstracta :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .secundumAbstractionemIntellectus ∧ x = .homo petrusViator }
  predCorpusTerrenum :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .exCarnibusEtOssibusTerrenis ∧ x = .homo petrusViator }
  predMediumSoul :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .quoadOrdinemDignitatisEtCausalitatis ∧ x = .homo petrusViator }
  predFleshOrder :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .quoadOrdinemDignitatisEtCausalitatis ∧ x = .homo petrusViator }
  predWholeVsPartsOrder :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = .quoadOrdinemExecutionisMateriae ∧ x = .homo petrusViator }
  -- Question 4: Mode of union on the part of the assumed human nature
  assumptibilitasPerPotentiamPassivamNaturalem := False
  naturaEstAssumptibilis                       := fun g => g = .naturaHumana
  habetDignitatemRationalemAdVerbum            := fun g =>
    g = .naturaHumana ∨ g = .naturaAngelica
  habetNecessitatemReparationisPeccati         := fun g => g = .naturaHumana
  terminusAssumptionisEstPersonaDivina         := True
  quodAssumiturPraeintelligiturAssumptioni     := True
  assumpsitPersonamHumanam                     := False
  pluresPersonaeAutHypostasesInChristo         := False
  homoSignificatNaturamInSupposito             := True
  proprieDiciturAssumpsitHominem               := False
  naturaHumanaAssumptaInMode                   := fun m => m = .inAtomoSingulari
  materiaSensibilisInDefinitioneHominis        := True
  operatioMeritoriaRequiritSuppositumSingulare := True
  assumptioInOmnibusSuppositisConveniens       := False
  tollereturMultitudoSuppositorum              := True
  derogaretPrimogenituraeChristi               := True
  conveniensUnitasExUtraqueParte               := True
  conveniensAssumereExStirpeAdae               := True
  iustitiaSatisfactionisExGenerePeccante       := True
  dignitasVictorisExStirpeVicta                := True
  manifestatioVirtutisDivinaeExInfirmo         := True
  -- Question 5: Parts of the assumed human nature
  corpusAssumptumEstSpecies            := fun s => s = .corpusVerumTerrenumCaroEtOssa
  salusRealisExigebatVeramMortem       := True
  veritasDivinaExcluditFictionem       := True
  formaHumanaExigitCarnesEtOssa        := True
  passioEtFamesVeraeInCorporeChristi   := True
  assumpsitAnimamRationalem            := True
  affectusEvangeliciVeriNonMetaphorici := True
  sineAnimaCaroEtOssaAequivoca         := True
  assumpsitMentemSiveIntellectum       := True
  admiratioChristiExigitRationem       := True
  culpaEtGratiaIustificansInMente      := True
  quodNonAssumptumNonEstSanabile       := True
  -- Question 6: Order of assumption
  simulTemporeTotaNaturaAssumpta               := True
  assumpsitCarnemMedianteAnimaInOrdineNaturae  := True
  animaMediaSecundumDignitatemEtCausalitatem   := True
  assumpsitAnimamMedianteMenteInOrdineNaturae  := True
  mensSupremaSimilitudoDeiInAnima              := True
  animaPriusAssumptaQuamCaro                   := False
  animaPraeexistensAnteCorpusUtOrigenes        := False
  animaCreataSimulCumInfusioneInCorpus         := True
  caroPriusAssumptaQuamUnitaAnimae             := False
  alteratioTerminaturInInstantiFormae          := True
  totaNaturaAssumptaMediantibusPartibus        := False
  partesAssumptaeMedianteTotaNaturaInIntentione := True
  naturaAssumptaMedianteGratiaUtMedioFormali   := False
  gratiaUnionisEstIpsumEssePersonaleUtTerminus := True
  gratiaHabitualisEstEffectusConsequensUnionem := True
  voluntasDeiGratisEstCausaEfficiensUnionis    := True
  -- Bijective *Disputatio* predicates
  obiectioHold  := fun _ _ => False
  sedContraHold := fun _ _ => True
  respondeoHold := fun _ => True
  responsioHold := fun _ _ => True
  nexusResolvit := fun n => n ∈ canonicalNexus

/-! ### `rfl` Unification Theorems With `Ω₀` -/

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

theorem witness_unifies_carrier : witnessState.U = EntitasUniversi := rfl

theorem witness_unifies_ontologia : witnessState.onto = omega0Ontologia := rfl

theorem witness_naturaHumana_gradus :
    witnessState.onto.gradus witnessState.naturaHumanaChristi =
      GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_verbumDei_gradus :
    witnessState.onto.gradus witnessState.verbumDei =
      GradusEntis.actusPurusDeus := rfl

theorem witness_gratiaHabitualis_gradus :
    witnessState.onto.gradus witnessState.gratiaHabitualis =
      GradusEntis.accidensInhaerens := rfl

theorem witness_petrus_personId : petrusViator.personId = 1 := rfl

theorem witness_paulus_personId : paulusViator.personId = 2 := rfl

/-! ### `@non_trivial_witness` & Distinctness Theorems (`|D| > 1`) -/

/--
@non_trivial_witness: The witness domain `EntitasUniversi` over `Ω₀` is strictly non-trivial
(`|D| > 1`), containing distinct rational viatores (`petrusViator ≠ paulusViator`), distinct
human individuals (`EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator`),
and distinct ontological grades separating the assuming Word (`deusActusPurus`), the assumed
human nature (`homo petrusViator`), and habitual grace (`albedoInhaerens`).
-/
theorem witness_domain_nontrivial_agents : petrusViator ≠ paulusViator := by decide

theorem witness_domain_nontrivial_homo :
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator := by decide

theorem witness_domain_nontrivial_christological :
    witnessState.verbumDei ≠ witnessState.naturaHumanaChristi ∧
    witnessState.naturaHumanaChristi ≠ witnessState.gratiaHabitualis ∧
    witnessState.verbumDei ≠ witnessState.gratiaHabitualis := by
  simp [witnessState]

/-! ### Main Model Satisfaction Proof (`RespondeoBody witnessState`) -/

theorem witness_implicit_premises : ImplicitPremisesActive witnessState :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

theorem witness_disputatio_sound : DisputatioSound witnessState :=
  ⟨fun _ _ _ _ => ⟨trivial, id⟩,
   fun _ _ _ _ => ⟨trivial, id⟩⟩

theorem witness_body_q4_a1 : Body_III_q4_a1 witnessState := by
  refine ⟨id, rfl, ?_, ?_, Or.inl rfl, ?_, rfl, ?_, rfl, trivial, trivial, ?_, ?_, ?_, ?_⟩
  · intro h; cases h
  · intro h; cases h
  · intro h; rcases h with h | h <;> cases h
  · intro h; cases h
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q4_a2 : Body_III_q4_a2 witnessState := by
  refine ⟨rfl, trivial, trivial, id, id, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q4_a3 : Body_III_q4_a3 witnessState := by
  refine ⟨trivial, id, id, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q4_a4 : Body_III_q4_a4 witnessState := by
  refine ⟨rfl, rfl, rfl, ?_, ?_, ?_, trivial, trivial, id, ⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q4_a5 : Body_III_q4_a5 witnessState := by
  refine ⟨id, trivial, trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q4_a6 : Body_III_q4_a6 witnessState := by
  refine ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q5_a1 : Body_III_q5_a1 witnessState := by
  refine ⟨rfl, ?_, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q5_a2 : Body_III_q5_a2 witnessState := by
  refine ⟨rfl, ?_, trivial, trivial, trivial, id, ⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q5_a3 : Body_III_q5_a3 witnessState := by
  refine ⟨trivial, trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q5_a4 : Body_III_q5_a4 witnessState := by
  refine ⟨trivial, trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q6_a1 : Body_III_q6_a1 witnessState := by
  refine ⟨trivial, trivial, trivial, id, ?_, ⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h.1
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q6_a2 : Body_III_q6_a2 witnessState := by
  refine ⟨trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q6_a3 : Body_III_q6_a3 witnessState := by
  refine ⟨id, id, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q6_a4 : Body_III_q6_a4 witnessState := by
  refine ⟨id, trivial, id, ⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q6_a5 : Body_III_q6_a5 witnessState := by
  refine ⟨id, trivial, id, ?_, ⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h.1
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q6_a6 : Body_III_q6_a6 witnessState := by
  refine ⟨rfl, id, trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

/-- Master soundness witness proving that `witnessState` over `Ω₀` satisfies the full
restrictive doctrine `RespondeoBody` of all 16 articles in `III_Q04_Q06_DeIncarnatione`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody witnessState := by
  exact ⟨witness_implicit_premises,
   witness_disputatio_sound,
   witness_body_q4_a1,
   witness_body_q4_a2,
   witness_body_q4_a3,
   witness_body_q4_a4,
   witness_body_q4_a5,
   witness_body_q4_a6,
   witness_body_q5_a1,
   witness_body_q5_a2,
   witness_body_q5_a3,
   witness_body_q5_a4,
   witness_body_q6_a1,
   witness_body_q6_a2,
   witness_body_q6_a3,
   witness_body_q6_a4,
   witness_body_q6_a5,
   witness_body_q6_a6⟩

end FormalSumma.Models.III_Q04_Q06_DeIncarnationeModel
