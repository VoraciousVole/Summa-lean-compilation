import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q75_Q77

/-!
@provenance st_id="III.q75.a1" locus="obiectio" authorship=ADVERSARIAL_MUTANT register=S4_SACRAMENTAL
@latin_terms ["Transsubstantiatio", "Substantia", "Annihilatio", "Accidens", "SineSubiecto", "InhaerentiaActualis", "CorpusChristiVerum", "Motus", "Fractio"]
@english_summary "Counterfeit-satisfiable adversarial mutant suite for ST III, qq. 75 and 77 (TranssubstantiatioEtAccidentia), proving both refutation under RespondeoBody and counterfeit satisfiability (∃ M, Mutant M ∧ ¬ RespondeoBody M) for 4 OBJ-* objection mutants and 4 MUT-* historical counter-positions."
-/

namespace FormalSumma.Mutants.III_Q75_Q77Mutants

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q75_Q77
open FormalSumma.Adjudicated.III_Q75_Q77
open FormalSumma.Models

/-! ### Self-Contained Base Witness Over `Ω₀` (For Minimal Single-Field Mutations) -/

private def baseOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

private def baseStatus : StatusConsecrationis EntitasUniversi where
  substantiaPanisAnte      := True
  substantiaPanisPost      := False
  corpusChristiVerumPost   := True
  annihilatioPanis         := False
  accidentiaPanisRemanent  := True
  dimensioQuantitativaSust := True
  estConversioTotalis      := True

private def baseNexus : List NexusDisputationis :=
  [ ⟨id_III_q75_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a1, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a1, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q75_a1, 4, some 4, .refutedPremise⟩
  , ⟨id_III_q75_a2, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a2, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a2, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q75_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a3, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q75_a3, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q75_a4, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a4, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a4, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q75_a5, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a5, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a5, 3, none,   .absorbedInRespondeo⟩
  , ⟨id_III_q75_a5, 4, some 3, .refutedPremise⟩
  , ⟨id_III_q75_a6, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a6, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a6, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q75_a7, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q75_a7, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a7, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q75_a8, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q75_a8, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q75_a8, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q75_a8, 4, some 4, .refutedPremise⟩
  , ⟨id_III_q77_a1, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q77_a1, 2, some 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q77_a1, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q77_a1, 4, some 4, .refutedPremise⟩
  , ⟨id_III_q77_a2, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q77_a2, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a2, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q77_a2, 4, some 4, .refutedPremise⟩
  , ⟨id_III_q77_a3, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q77_a3, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a3, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q77_a4, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q77_a4, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a4, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q77_a5, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q77_a5, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a5, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q77_a6, 1, some 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q77_a6, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a6, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q77_a7, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q77_a7, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a7, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q77_a8, 1, some 1, .refutedPremise⟩
  , ⟨id_III_q77_a8, 2, some 2, .refutedPremise⟩
  , ⟨id_III_q77_a8, 3, some 3, .refutedPremise⟩
  , ⟨id_III_q77_a8, 4, some 4, .refutedPremise⟩
  ]

private def baseState : III_Q75_Q77State where
  ip          := defaultIP
  U           := EntitasUniversi
  ontologia   := omega0Ontologia
  ordoModalis := baseOrdoModalis
  statusPanis := baseStatus
  statusVini  := baseStatus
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
  esseSpeciei        := ⟨.speciesEucharisticaSineSubiecto⟩
  essentiaAccidentis := ⟨.albedoInhaerens⟩
  naturaPanis        := ⟨.panisSubstantia⟩
  ratioConversionis  := ⟨"Transsubstantiatio"⟩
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
  speciesSacramentalis := fun x => x = .speciesEucharisticaSineSubiecto
  accidensAliud        := fun x => x = .albedoInhaerens
  corpusExtrinsecum    := fun x => x = .homo petrusViator ∨ x = .homo paulusViator
  liquorAdmixtus       := fun x => x = .speciesEucharisticaSineSubiecto ∨ x = .albedoInhaerens
  parsSpeciesDivisa    := fun x => x = .speciesEucharisticaSineSubiecto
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
  obiectioHold   := fun _ _ => False
  sedContraHold  := fun _ _ => True
  respondeoHold  := fun _ => True
  responsioHold  := fun _ _ => True
  nexusResolvit  := fun n => n ∈ baseNexus

/-! ### Objection Mutants (`OBJ-*`) -/

/-- `OBJ_SubstantiaPanisRemanetPostConsecrationem` (`III.q75.a2`):
Asserts that the substance of bread remains after consecration. -/
def OBJ_SubstantiaPanisRemanetPostConsecrationem (M : III_Q75_Q77State) : Prop :=
  M.substantiaRemanetPost M.substantiaPanis

theorem OBJ_SubstantiaPanisRemanetPostConsecrationem_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_SubstantiaPanisRemanetPostConsecrationem M := by
  intro M hB hM
  exact (thm_III_q75_a2 M hB).2.2.2.2.2.1 hM

theorem OBJ_SubstantiaPanisRemanetPostConsecrationem_counterfeit_sat :
    ∃ M_counter, OBJ_SubstantiaPanisRemanetPostConsecrationem M_counter ∧
                 ¬ RespondeoBody M_counter := by
  let M_c : III_Q75_Q77State :=
    { baseState with substantiaRemanetPost := fun x => x = .panisSubstantia }
  refine ⟨M_c, rfl, ?_⟩
  intro hB
  exact OBJ_SubstantiaPanisRemanetPostConsecrationem_refuted M_c hB rfl

/-- `OBJ_AnnihilatioPanisInNihilum` (`III.q75.a3`):
Asserts that the substance of bread is annihilated into nothingness. -/
def OBJ_AnnihilatioPanisInNihilum (M : III_Q75_Q77State) : Prop :=
  M.statusPanis.annihilatioPanis

theorem OBJ_AnnihilatioPanisInNihilum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_AnnihilatioPanisInNihilum M := by
  intro M hB hM
  exact (thm_III_q75_a3 M hB).1 hM

theorem OBJ_AnnihilatioPanisInNihilum_counterfeit_sat :
    ∃ M_counter, OBJ_AnnihilatioPanisInNihilum M_counter ∧
                 ¬ RespondeoBody M_counter := by
  let M_c : III_Q75_Q77State :=
    { baseState with statusPanis := { baseStatus with annihilatioPanis := True } }
  refine ⟨M_c, trivial, ?_⟩
  intro hB
  exact OBJ_AnnihilatioPanisInNihilum_refuted M_c hB trivial

/-- `OBJ_MutatioSuccessiva` (`III.q75.a7`):
Asserts that consecratory conversion proceeds as a successive motion rather than instantaneously. -/
def OBJ_MutatioSuccessiva (M : III_Q75_Q77State) : Prop :=
  M.motusSuccessivus

theorem OBJ_MutatioSuccessiva_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_MutatioSuccessiva M := by
  intro M hB hM
  exact (thm_III_q75_a7 M hB).2.1 hM

theorem OBJ_MutatioSuccessiva_counterfeit_sat :
    ∃ M_counter, OBJ_MutatioSuccessiva M_counter ∧
                 ¬ RespondeoBody M_counter := by
  let M_c : III_Q75_Q77State := { baseState with motusSuccessivus := True }
  refine ⟨M_c, trivial, ?_⟩
  intro hB
  exact OBJ_MutatioSuccessiva_refuted M_c hB trivial

/-- `OBJ_AccidentiaNonPossuntEsseSineSubiecto` (`III.q77.a1`):
Denies that the Eucharistic bread accidents can be sustained *divinitus sine subiecto*. -/
def OBJ_AccidentiaNonPossuntEsseSineSubiecto (M : III_Q75_Q77State) : Prop :=
  ¬ M.sustentaturDivinitusSineSubiecto M.dimensioPanis

theorem OBJ_AccidentiaNonPossuntEsseSineSubiecto_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_AccidentiaNonPossuntEsseSineSubiecto M := by
  intro M hB hM
  exact hM (thm_III_q77_a1 M hB).2.2.2.1

theorem OBJ_AccidentiaNonPossuntEsseSineSubiecto_counterfeit_sat :
    ∃ M_counter, OBJ_AccidentiaNonPossuntEsseSineSubiecto M_counter ∧
                 ¬ RespondeoBody M_counter := by
  let M_c : III_Q75_Q77State :=
    { baseState with sustentaturDivinitusSineSubiecto := fun _ => False }
  refine ⟨M_c, id, ?_⟩
  intro hB
  exact OBJ_AccidentiaNonPossuntEsseSineSubiecto_refuted M_c hB id

/-! ### Historical Counter-Position Mutants (`MUT-*`) -/

/-- `MUT_Consubstantiation` (`III.q75.a2`, `III.q75.a4`):
Affirms Real Presence of Christ's body while asserting the bread substance persists alongside it. -/
def MUT_Consubstantiation (M : III_Q75_Q77State) : Prop :=
  M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.secundumVeritatem ∧
  M.substantiaRemanetPost M.substantiaPanis ∧
  M.statusPanis.substantiaPanisPost

theorem MUT_Consubstantiation_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Consubstantiation M := by
  intro M hB hM
  exact (thm_III_q75_a2 M hB).2.2.2.2.2.1 hM.2.1

theorem MUT_Consubstantiation_counterfeit_sat :
    ∃ M_counter, MUT_Consubstantiation M_counter ∧
                 ¬ RespondeoBody M_counter := by
  let M_c : III_Q75_Q77State :=
    { baseState with
      substantiaRemanetPost := fun x => x = .panisSubstantia
      statusPanis := { baseStatus with substantiaPanisPost := True } }
  have hMut : MUT_Consubstantiation M_c :=
    ⟨⟨rfl, Or.inl rfl⟩, rfl, trivial⟩
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact MUT_Consubstantiation_refuted M_c hB hMut

/-- `MUT_SymbolistDenialOfRealPresence` (`III.q75.a1`):
Berengarian / purely figurative denial reducing Christ's presence to figure or sign alone. -/
def MUT_SymbolistDenialOfRealPresence (M : III_Q75_Q77State) : Prop :=
  M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.tantumUtInFigura ∨
  M.praesentiaModi M.corpusChristiVerum ModusPraesentiae.tantumUtInSigno

theorem MUT_SymbolistDenialOfRealPresence_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_SymbolistDenialOfRealPresence M := by
  intro M hB hM
  have h1 := thm_III_q75_a1 M hB
  rcases hM with hFig | hSig
  · exact h1.2.2.2.1 hFig
  · exact h1.2.2.2.2.1 hSig

theorem MUT_SymbolistDenialOfRealPresence_counterfeit_sat :
    ∃ M_counter, MUT_SymbolistDenialOfRealPresence M_counter ∧
                 ¬ RespondeoBody M_counter := by
  let M_c : III_Q75_Q77State :=
    { baseState with
      praesentiaModi := fun x m =>
        x = .deusActusPurus ∧ m = ModusPraesentiae.tantumUtInFigura }
  have hMut : MUT_SymbolistDenialOfRealPresence M_c :=
    Or.inl ⟨rfl, rfl⟩
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact MUT_SymbolistDenialOfRealPresence_refuted M_c hB hMut

/-- `MUT_InherenceDogmatism` (`III.q77.a1`):
Insists Eucharistic accidents must actually inhere either in Christ's body or in the surrounding air. -/
def MUT_InherenceDogmatism (M : III_Q75_Q77State) : Prop :=
  M.inhaeretInCorporeChristi M.dimensioPanis ∨
  M.inhaeretInAereCircumstante M.dimensioPanis

theorem MUT_InherenceDogmatism_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_InherenceDogmatism M := by
  intro M hB hM
  have h1 := thm_III_q77_a1 M hB
  rcases hM with hC | hA
  · exact h1.2.2.2.2.2.1 hC
  · exact h1.2.2.2.2.2.2.1 hA

theorem MUT_InherenceDogmatism_counterfeit_sat :
    ∃ M_counter, MUT_InherenceDogmatism M_counter ∧
                 ¬ RespondeoBody M_counter := by
  let M_c : III_Q75_Q77State :=
    { baseState with
      inhaeretInAereCircumstante := fun x => x = .speciesEucharisticaSineSubiecto }
  have hMut : MUT_InherenceDogmatism M_c := Or.inr rfl
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact MUT_InherenceDogmatism_refuted M_c hB hMut

/-- `MUT_FractionCorruptsChrist` (`III.q77.a7`):
Asserts that breaking the sacramental species breaks Christ's true body itself. -/
def MUT_FractionCorruptsChrist (M : III_Q75_Q77State) : Prop :=
  M.corpusChristiFrangitur

theorem MUT_FractionCorruptsChrist_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_FractionCorruptsChrist M := by
  intro M hB hM
  exact (thm_III_q77_a7 M hB).2.2.2.1 hM

theorem MUT_FractionCorruptsChrist_counterfeit_sat :
    ∃ M_counter, MUT_FractionCorruptsChrist M_counter ∧
                 ¬ RespondeoBody M_counter := by
  let M_c : III_Q75_Q77State := { baseState with corpusChristiFrangitur := True }
  refine ⟨M_c, trivial, ?_⟩
  intro hB
  exact MUT_FractionCorruptsChrist_refuted M_c hB trivial

end FormalSumma.Mutants.III_Q75_Q77Mutants
