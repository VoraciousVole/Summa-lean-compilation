import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q75_Q77

/-!
@provenance st_id="III.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Transsubstantiatio", "CorpusChristiVerum", "SanguisChristi", "Substantia", "FormaSubstantialis", "MateriaPrima", "Accidens", "SineSubiecto", "AptitudoAdSubiectum", "InhaerentiaActualis", "DimensioQuantitativa", "SpeciesSacramentalis", "Conveniens", "Possibile", "Esse", "Ens", "Motus", "Natura", "Virtus", "Lex", "Sacramentum", "Determinatio", "SecundumSe", "PerSe", "PerAccidens"]
@english_summary "Concrete, non-trivial model witness for ST III, qq. 75 and 77 (TranssubstantiatioEtAccidentia) instantiated directly over the canonical Thomistic universe Ω₀, proving RespondeoBody witnessState, exact Ω₀ unification theorems by rfl, and |D| > 1 distinctness."
-/

namespace FormalSumma.Models.III_Q75_Q77Model

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q75_Q77
open FormalSumma.Adjudicated.III_Q75_Q77
open FormalSumma.Models

/-! ### Canonical Universe Anchor & Non-Collapsing Modality -/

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

/-- Consecration status witnessing authentic `Transsubstantiatio` without annihilation
and with dimensive quantity sustained *sine subiecto*. -/
def witnessStatus : StatusConsecrationis EntitasUniversi where
  substantiaPanisAnte      := True
  substantiaPanisPost      := False
  corpusChristiVerumPost   := True
  annihilatioPanis         := False
  accidentiaPanisRemanent  := True
  dimensioQuantitativaSust := True
  estConversioTotalis      := True

theorem witnessStatus_is_transsubstantiatio :
    estTranssubstantiatioVera witnessStatus :=
  ⟨trivial, id, trivial, id, trivial, trivial, trivial⟩

/-! ### Exact 54-Edge *Disputatio* Graph (`III.q75.a1–a8`, `III.q77.a1–a8`) -/

/-- Complete list of the 54 directed resolution edges matching `censusCluster`, including
the non-bijective absorption of `OBJ_3` into `Respondeo` in `III.q75.a5`. -/
def canonicalNexus : List NexusDisputationis :=
  [ -- III.q75.a1 (4 OBJ, 4 RES)
    ⟨id_III_q75_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a1, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q75_a1, 4, some 4, .refutedPremise⟩
    -- III.q75.a2 (3 OBJ, 3 RES)
  , ⟨id_III_q75_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a2, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a2, 3, some 3, .refutedPremise⟩
    -- III.q75.a3 (3 OBJ, 3 RES; OBJ_2 distinguished)
  , ⟨id_III_q75_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a3, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q75_a3, 3, some 3, .refutedPremise⟩
    -- III.q75.a4 (3 OBJ, 3 RES)
  , ⟨id_III_q75_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a4, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a4, 3, some 3, .refutedPremise⟩
    -- III.q75.a5 (NON-BIJ: 4 OBJ, 3 RES; OBJ_3 absorbed, OBJ_4 -> RES_3)
  , ⟨id_III_q75_a5, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a5, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a5, 3, none,   .absorbedInRespondeo⟩
  , ⟨id_III_q75_a5, 4, some 3, .refutedPremise⟩
    -- III.q75.a6 (3 OBJ, 3 RES)
  , ⟨id_III_q75_a6, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a6, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a6, 3, some 3, .refutedPremise⟩
    -- III.q75.a7 (3 OBJ, 3 RES; OBJ_1 distinguished)
  , ⟨id_III_q75_a7, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q75_a7, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a7, 3, some 3, .refutedPremise⟩
    -- III.q75.a8 (4 OBJ, 4 RES)
  , ⟨id_III_q75_a8, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a8, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a8, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q75_a8, 4, some 4, .refutedPremise⟩
    -- III.q77.a1 (4 OBJ, 4 RES; OBJ_2 distinguished)
  , ⟨id_III_q77_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q77_a1, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q77_a1, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q77_a1, 4, some 4, .refutedPremise⟩
    -- III.q77.a2 (4 OBJ, 4 RES; OBJ_1 distinguished)
  , ⟨id_III_q77_a2, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q77_a2, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a2, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q77_a2, 4, some 4, .refutedPremise⟩
    -- III.q77.a3 (3 OBJ, 3 RES)
  , ⟨id_III_q77_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q77_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a3, 3, some 3, .refutedPremise⟩
    -- III.q77.a4 (3 OBJ, 3 RES; OBJ_1 distinguished)
  , ⟨id_III_q77_a4, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q77_a4, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a4, 3, some 3, .refutedPremise⟩
    -- III.q77.a5 (3 OBJ, 3 RES)
  , ⟨id_III_q77_a5, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q77_a5, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a5, 3, some 3, .refutedPremise⟩
    -- III.q77.a6 (3 OBJ, 3 RES; OBJ_1 distinguished)
  , ⟨id_III_q77_a6, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q77_a6, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a6, 3, some 3, .refutedPremise⟩
    -- III.q77.a7 (3 OBJ, 3 RES)
  , ⟨id_III_q77_a7, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q77_a7, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a7, 3, some 3, .refutedPremise⟩
    -- III.q77.a8 (4 OBJ, 4 RES)
  , ⟨id_III_q77_a8, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q77_a8, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a8, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q77_a8, 4, some 4, .refutedPremise⟩
  ]

theorem canonicalNexus_length : canonicalNexus.length = 54 := by decide

/-! ### Canonical Witness State Over `Ω₀` (`witnessState`) -/

/-- Canonical instantiation of `III_Q75_Q77State` directly over `EntitasUniversi` and
`omega0Ontologia` from `CanonicalUniverse`.

Note: Because `Ω₀`'s minimal six-constructor `EntitasUniversi` assigns `materiaPrima = True`
to every `.homo _` and `.panisSubstantia`, the non-material terminus `corpusChristiVerum`
(and `sanguisChristi`) is mapped to `.deusActusPurus` (the divine locus of the Word incarnate),
while `petrusViator` and `paulusViator` serve as the distinct external corporeal recipients
immputed by the conserved bread and wine species (`III.q77.a3`). -/
def witnessState : III_Q75_Q77State where
  ip          := defaultIP
  U           := EntitasUniversi
  ontologia   := omega0Ontologia
  ordoModalis := witnessOrdoModalis
  statusPanis := witnessStatus
  statusVini  := witnessStatus
  -- Designated Eucharistic entities in `Ω₀`
  corpusChristiVerum := .deusActusPurus
  sanguisChristi     := .deusActusPurus
  substantiaPanis    := .panisSubstantia
  substantiaVini     := .panisSubstantia
  formaPanis         := .panisSubstantia
  formaVini          := .panisSubstantia
  materiaPrimaPanis  := .panisSubstantia
  dimensioPanis      := .speciesEucharisticaSineSubiecto
  dimensioVini       := .speciesEucharisticaSineSubiecto
  sacramentum        := .speciesEucharisticaSineSubiecto
  -- Concept-locked Lexicon witnesses
  esseSpeciei        := ⟨.speciesEucharisticaSineSubiecto⟩
  essentiaAccidentis := ⟨.albedoInhaerens⟩
  naturaPanis        := ⟨.panisSubstantia⟩
  ratioConversionis  := ⟨"Transsubstantiatio"⟩
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predPraesentia :=
    { simpliciter  := fun x => x = .deusActusPurus
      secundumQuid := fun r x =>
        (r = .quoadSubstantiam ∧ x = .deusActusPurus) ∨
        (r = .quoadAccidentia  ∧ x = .speciesEucharisticaSineSubiecto) }
  predAnnihilatio :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x => r = .quoadSubstantiam ∧ x = .panisSubstantia }
  predInstantaneitas :=
    { simpliciter  := fun x => x = .speciesEucharisticaSineSubiecto
      secundumQuid := fun r _ => r = .quoadTerminumInstantaneum }
  predInhaerentia :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x => r = .quoadAptitudinem ∧ x = .speciesEucharisticaSineSubiecto }
  predSubiectumAcc :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x => r = .quoadDimensivamQuantitatem ∧ x = .speciesEucharisticaSineSubiecto }
  predCorruptio :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x => r = .quoadCorruptibilitatemPerAccidens ∧ x = .speciesEucharisticaSineSubiecto }
  predNutritio :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x => r = .quoadNutrimentumPerRestitutionem ∧ x = .speciesEucharisticaSineSubiecto }
  -- Domain classifiers
  speciesSacramentalis := fun x => x = .speciesEucharisticaSineSubiecto
  accidensAliud        := fun x => x = .albedoInhaerens
  corpusExtrinsecum    := fun x => x = .homo petrusViator ∨ x = .homo paulusViator
  liquorAdmixtus       := fun x => x = .speciesEucharisticaSineSubiecto ∨ x = .albedoInhaerens
  parsSpeciesDivisa    := fun x => x = .speciesEucharisticaSineSubiecto
  -- Q75 core doctrinal predicates
  praesentiaModi := fun x m =>
    x = .deusActusPurus ∧
    (m = .secundumVeritatem ∨ m = .sacramentaliterPerModumSubstantiae)
  deprehenditurSensu           := fun x => x = .speciesEucharisticaSineSubiecto
  deprehenditurFide            := fun x => x = .deusActusPurus
  conveniensLegiNovae          := True
  lexSacramenti                := fun x => x = .speciesEucharisticaSineSubiecto
  secundumSeVeritasSacramenti  := True
  substantiaRemanetPost        := fun _ => False
  resolutioInMateriamPraexist  := fun _ => False
  potestasDivinaInfinita       := True
  virtusOperansConversio       := fun x => x = .speciesEucharisticaSineSubiecto
  conversioTotalisSubstantiae  := fun s t => s = .panisSubstantia ∧ t = .deusActusPurus
  creatioExNihilo              := fun _ => False
  mutatioFormalisNaturalis     := fun _ _ => False
  perSeEstConversioEntis       := True
  accidentiaRemanentPost       := fun x => x = .panisSubstantia
  formaSubstantialisRemanet    := fun _ => False
  mutatioInstantanea           := True
  motusSuccessivus             := False
  ratioInstantaneitatis        := fun _ => True
  locutioVeraDeConversione     := fun m =>
    m = .convertiturInCorpusChristi ∨ m = .fitExPaneUtExTerminoAQuo
  materiaExQuaInCorporeChristi := False
  -- Q77 core doctrinal predicates
  sustentaturDivinitusSineSubiecto := fun x => x = .speciesEucharisticaSineSubiecto
  inhaeretInCorporeChristi         := fun _ => False
  inhaeretInAereCircumstante       := fun _ => False
  estDimensioQuantitativa          := fun x => x = .speciesEucharisticaSineSubiecto
  determinatioQuantitativa         := fun x => x = .speciesEucharisticaSineSubiecto
  subiectumProximusAliorumAcc      := fun d a =>
    d = .speciesEucharisticaSineSubiecto ∧ a = .albedoInhaerens
  esseAccidentaliterConservatum    := fun x => x = .speciesEucharisticaSineSubiecto
  agitInCorpusExtrinsecum          := fun s e =>
    s = .speciesEucharisticaSineSubiecto ∧
    (e = .homo petrusViator ∨ e = .homo paulusViator)
  potestCorrumpi                   := fun x => x = .speciesEucharisticaSineSubiecto
  motusExEsseInNonEsse             := fun x => x = .speciesEucharisticaSineSubiecto
  desinitPraesentiaSubSpecie       := fun x => x = .speciesEucharisticaSineSubiecto
  potestAliquidGenerariEx          := fun s g =>
    s = .speciesEucharisticaSineSubiecto ∧ g = .panisSubstantia
  corruptioUniusGeneratioAlterius  := fun s g =>
    s = .speciesEucharisticaSineSubiecto ∧ g = .panisSubstantia
  restitutioMateriaeDivinitus      := fun x => x = .speciesEucharisticaSineSubiecto
  potestNutrire                    := fun x => x = .speciesEucharisticaSineSubiecto
  estSubiectumFractionis           := fun x => x = .speciesEucharisticaSineSubiecto
  perAccidensDivisio               := fun x => x = .speciesEucharisticaSineSubiecto
  corpusChristiFrangitur           := False
  totusChristusSubParte            := fun x => x = .speciesEucharisticaSineSubiecto
  statusPostAdmixtionem            := fun l s =>
    (l = .speciesEucharisticaSineSubiecto ∧ s = .manetSpeciesVini) ∨
    (l = .albedoInhaerens ∧ s = .corrumpiturSpeciesVini)
  praesentiaSanguinisPostAdmixt    := fun l => l = .speciesEucharisticaSineSubiecto
  -- *Disputatio* predicates
  obiectioHold   := fun _ _ => False
  sedContraHold  := fun _ _ => True
  respondeoHold  := fun _ => True
  responsioHold  := fun _ _ => True
  nexusResolvit  := fun n => n ∈ canonicalNexus

/-! ### `rfl` Unification Theorems With `Ω₀` -/

theorem witness_unifies_omega0 : witnessUniverse = Ω₀ := rfl

theorem witness_unifies_carrier : witnessState.U = EntitasUniversi := rfl

theorem witness_unifies_ontologia : witnessState.ontologia = omega0Ontologia := rfl

theorem witness_dimensioPanis_gradus :
    witnessState.ontologia.gradus witnessState.dimensioPanis =
      GradusEntis.speciesSacramentalisSineSubiecto := rfl

theorem witness_dimensioVini_gradus :
    witnessState.ontologia.gradus witnessState.dimensioVini =
      GradusEntis.speciesSacramentalisSineSubiecto := rfl

theorem witness_petrus_personId : petrusViator.personId = 1 := rfl

theorem witness_paulus_personId : paulusViator.personId = 2 := rfl

theorem witness_omega0_eucharistia_active : witnessUniverse.eucharistia = true := rfl

theorem witness_omega0_dimensioSust_active : witnessUniverse.dimensioSust = true := rfl

/-! ### `@non_trivial_witness` & Distinctness Theorems (`|D| > 1`) -/

/--
@non_trivial_witness: The witness domain `EntitasUniversi` over `Ω₀` is strictly non-trivial
(`|D| > 1`), containing distinct rational viatores (`petrusViator ≠ paulusViator`), distinct
substance/terminus entities (`substantiaPanis ≠ corpusChristiVerum`), and distinct accidental
modes (`albedoInhaerens ≠ speciesEucharisticaSineSubiecto`).
-/
theorem witness_domain_nontrivial_agents : petrusViator ≠ paulusViator := by decide

theorem witness_domain_nontrivial_homo :
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator := by decide

theorem witness_domain_nontrivial_eucharistic :
    witnessState.substantiaPanis ≠ witnessState.corpusChristiVerum ∧
    witnessState.dimensioPanis ≠ witnessState.corpusChristiVerum ∧
    witnessState.substantiaPanis ≠ witnessState.dimensioPanis ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto := by
  simp [witnessState]

/-! ### Main Model Satisfaction Proof (`RespondeoBody witnessState`) -/

theorem witness_implicit_premises : ImplicitPremisesActive witnessState :=
  defaultIP_independent_of_physical_cosmology

theorem witness_disputatio_sound : DisputatioSound witnessState :=
  ⟨fun _ _ _ _ => ⟨trivial, id⟩,
   fun _ _ _ _ => ⟨trivial, id⟩,
   fun _ _ _   => ⟨trivial, id⟩⟩

theorem witness_body_q75_a1 : Body_III_q75_a1 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact ⟨rfl, Or.inl rfl⟩
  · exact ⟨rfl, Or.inl rfl⟩
  · exact ⟨rfl, Or.inr rfl⟩
  · intro h; rcases h.2 with h | h <;> cases h
  · intro h; rcases h.2 with h | h <;> cases h
  · intro h; rcases h.2 with h | h <;> cases h
  · intro h; rcases h.2 with h | h <;> cases h
  · intro h; cases h
  · exact rfl
  · trivial
  · exact rfl
  · trivial
  · exact rfl
  · trivial
  · trivial
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q75_a2 : Body_III_q75_a2 witnessState := by
  refine ⟨trivial, id, trivial, id, trivial, trivial, id, id, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · exact ⟨⟨rfl, Or.inl rfl⟩, id⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q75_a3 : Body_III_q75_a3 witnessState := by
  refine ⟨id, id, id, id, id, id, ?_, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · exact ⟨rfl, rfl⟩
  · exact Or.inl ⟨rfl, rfl⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q75_a4 : Body_III_q75_a4 witnessState := by
  refine ⟨witnessStatus_is_transsubstantiatio, witnessStatus_is_transsubstantiatio,
          trivial, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, id, id, trivial, ⟨rfl, rfl⟩,
          trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q75_a5 : Body_III_q75_a5 witnessState := by
  refine ⟨trivial, trivial, rfl, rfl, rfl, rfl, ?_, rfl, ?_, trivial, trivial, ?_, ?_, ?_, ?_, ?_⟩
  · exact Or.inr ⟨rfl, rfl⟩
  · intro a ha
    subst ha
    exact ⟨rfl, rfl, fun h => by cases h⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · intro j m h
    simp [witnessState, canonicalNexus] at h

theorem witness_body_q75_a6 : Body_III_q75_a6 witnessState := by
  refine ⟨trivial, trivial, trivial, id, id, id, trivial, trivial, trivial, ?_, ?_, ?_⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q75_a7 : Body_III_q75_a7 witnessState := by
  refine ⟨trivial, id, trivial, trivial, trivial, rfl, rfl, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q75_a8 : Body_III_q75_a8 witnessState := by
  refine ⟨Or.inl rfl, Or.inr rfl, ?_, id, trivial, trivial, ?_, ?_, ?_, ?_⟩
  · intro h; rcases h with h | h <;> cases h
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q77_a1 : Body_III_q77_a1 witnessState := by
  refine ⟨rfl, rfl, rfl, rfl, id, id, id, id, id, ?_, ?_, trivial, trivial, ?_, ?_, ?_, ?_⟩
  · exact ⟨rfl, rfl⟩
  · intro h; cases h.1
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q77_a2 : Body_III_q77_a2 witnessState := by
  refine ⟨trivial, trivial, rfl, rfl, rfl, rfl, ?_, id, ?_, ?_, trivial, trivial, ?_, ?_, ?_, ?_⟩
  · intro a hAcc _
    exact Or.inl ⟨rfl, hAcc⟩
  · intro h; cases h.1
  · exact ⟨rfl, rfl⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q77_a3 : Body_III_q77_a3 witnessState := by
  refine ⟨rfl, rfl, ?_, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · exact ⟨.homo petrusViator, Or.inl rfl, ⟨rfl, Or.inl rfl⟩⟩
  · exact ⟨.homo paulusViator, Or.inr rfl, ⟨rfl, Or.inr rfl⟩⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q77_a4 : Body_III_q77_a4 witnessState := by
  refine ⟨rfl, rfl, ?_, rfl, id, id, id, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · exact ⟨rfl, rfl⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q77_a5 : Body_III_q77_a5 witnessState := by
  refine ⟨?_, rfl, ?_, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · exact ⟨.panisSubstantia, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · intro g h; cases h.1
  · exact ⟨.panisSubstantia, ⟨rfl, rfl⟩⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q77_a6 : Body_III_q77_a6 witnessState := by
  refine ⟨rfl, rfl, ?_, rfl, id, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · intro h; cases h
  · exact ⟨rfl, rfl⟩
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q77_a7 : Body_III_q77_a7 witnessState := by
  refine ⟨rfl, rfl, id, ?_, trivial, trivial, ?_, ?_, ?_⟩
  · intro p hp; exact hp
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

theorem witness_body_q77_a8 : Body_III_q77_a8 witnessState := by
  refine ⟨⟨.speciesEucharisticaSineSubiecto, Or.inl rfl⟩, ?_, ?_, ?_, trivial, trivial, ?_, ?_, ?_, ?_⟩
  · intro l ⟨h1, h2⟩
    rcases h1 with ⟨hl1, _⟩ | ⟨_, h1s⟩
    · rcases h2 with ⟨_, h2s⟩ | ⟨hl2, _⟩
      · cases h2s
      · rw [hl1] at hl2; cases hl2
    · cases h1s
  · intro l _ hSt
    rcases hSt with ⟨hl, _⟩ | ⟨_, hs⟩
    · exact hl
    · cases hs
  · intro l _ hSt hP
    rcases hSt with ⟨_, hs⟩ | ⟨hl, _⟩
    · cases hs
    · subst hl; cases hP
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]
  · simp [witnessState, canonicalNexus]

/-- Master soundness witness proving that `witnessState` over `Ω₀` satisfies the full
restrictive doctrine `RespondeoBody` of all 16 articles in `III_Q75_Q77`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.III_Q75_Q77.RespondeoBody witnessState :=
  ⟨witness_implicit_premises,
   witness_disputatio_sound,
   witness_body_q75_a1,
   witness_body_q75_a2,
   witness_body_q75_a3,
   witness_body_q75_a4,
   witness_body_q75_a5,
   witness_body_q75_a6,
   witness_body_q75_a7,
   witness_body_q75_a8,
   witness_body_q77_a1,
   witness_body_q77_a2,
   witness_body_q77_a3,
   witness_body_q77_a4,
   witness_body_q77_a5,
   witness_body_q77_a6,
   witness_body_q77_a7,
   witness_body_q77_a8⟩

/-- Smoke-test instantiation of the adjudicated full-cluster synthesis theorem on `witnessState`. -/
theorem witness_satisfies_completa :
    estTranssubstantiatioVera witnessState.statusPanis ∧
    estTranssubstantiatioVera witnessState.statusVini ∧
    witnessState.mutatioInstantanea ∧
    witnessState.nexusResolvit ⟨id_III_q75_a5, 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
    (witnessState.ontologia.aptitudoAdSubiectum witnessState.dimensioPanis ∧
     ¬ witnessState.ontologia.inhaerentiaActualis witnessState.dimensioPanis) ∧
    ¬ witnessState.corpusChristiFrangitur ∧
    ImplicitPremisesActive witnessState :=
  doctrina_III_Q75_Q77_completa witnessState witness_satisfies_body

end FormalSumma.Models.III_Q75_Q77Model
