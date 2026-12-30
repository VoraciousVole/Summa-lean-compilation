import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q04_Q06_DeIncarnatione

/-!
@provenance st_id="III.q4.a1" locus="obiectio" authorship=ADVERSARIAL_MUTANT register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Esse", "Suppositum", "Hypostasis", "PerSe", "Conveniens", "CorpusCaeleste", "Substantia", "FormaSubstantialis", "Gratia"]
@english_summary "Counterfeit-satisfiable adversarial mutant suite for ST III, qq. 4-6 (III_Q04_Q06_DeIncarnatione), proving both refutation under RespondeoBody and counterfeit satisfiability (∃ M, Mutant M ∧ ¬ RespondeoBody M) for 4 OBJ-* objection mutants and 4 MUT-* historical counter-positions."
-/

namespace FormalSumma.Mutants.III_Q04_Q06_DeIncarnationeMutants

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q04_Q06_DeIncarnatione
open FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione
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

private def baseTrinitas : SystemaTrinitarium EntitasUniversi where
  essentiaUnica    := .deusActusPurus
  essentiaPersonae := fun _ => .deusActusPurus
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva := fun
    | .pater           => .paternitas
    | .filius          => .filiatio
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

private def baseNexus : List NexusDisputationis :=
  [ ⟨id_III_q4_a1, 1, 1, .refutedPremise⟩
  , ⟨id_III_q4_a1, 2, 2, .refutedPremise⟩
  , ⟨id_III_q4_a1, 3, 3, .refutedPremise⟩
  , ⟨id_III_q4_a1, 4, 4, .refutedPremise⟩
  , ⟨id_III_q4_a2, 1, 1, .refutedPremise⟩
  , ⟨id_III_q4_a2, 2, 2, .refutedPremise⟩
  , ⟨id_III_q4_a2, 3, 3, .refutedPremise⟩
  , ⟨id_III_q4_a3, 1, 1, .refutedPremise⟩
  , ⟨id_III_q4_a3, 2, 2, .refutedPremise⟩
  , ⟨id_III_q4_a3, 3, 3, .refutedPremise⟩
  , ⟨id_III_q4_a4, 1, 1, .refutedPremise⟩
  , ⟨id_III_q4_a4, 2, 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q4_a4, 3, 3, .refutedPremise⟩
  , ⟨id_III_q4_a5, 1, 1, .refutedPremise⟩
  , ⟨id_III_q4_a5, 2, 2, .refutedPremise⟩
  , ⟨id_III_q4_a5, 3, 3, .refutedPremise⟩
  , ⟨id_III_q4_a6, 1, 1, .refutedPremise⟩
  , ⟨id_III_q4_a6, 2, 2, .refutedPremise⟩
  , ⟨id_III_q4_a6, 3, 3, .refutedPremise⟩
  , ⟨id_III_q5_a1, 1, 1, .refutedPremise⟩
  , ⟨id_III_q5_a1, 2, 2, .refutedPremise⟩
  , ⟨id_III_q5_a1, 3, 3, .refutedPremise⟩
  , ⟨id_III_q5_a2, 1, 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q5_a2, 2, 2, .refutedPremise⟩
  , ⟨id_III_q5_a2, 3, 3, .refutedPremise⟩
  , ⟨id_III_q5_a3, 1, 1, .refutedPremise⟩
  , ⟨id_III_q5_a3, 2, 2, .refutedPremise⟩
  , ⟨id_III_q5_a3, 3, 3, .refutedPremise⟩
  , ⟨id_III_q5_a4, 1, 1, .refutedPremise⟩
  , ⟨id_III_q5_a4, 2, 2, .refutedPremise⟩
  , ⟨id_III_q5_a4, 3, 3, .refutedPremise⟩
  , ⟨id_III_q6_a1, 1, 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q6_a1, 2, 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q6_a1, 3, 3, .refutedPremise⟩
  , ⟨id_III_q6_a2, 1, 1, .refutedPremise⟩
  , ⟨id_III_q6_a2, 2, 2, .refutedPremise⟩
  , ⟨id_III_q6_a2, 3, 3, .refutedPremise⟩
  , ⟨id_III_q6_a3, 1, 1, .refutedPremise⟩
  , ⟨id_III_q6_a3, 2, 2, .refutedPremise⟩
  , ⟨id_III_q6_a3, 3, 3, .refutedPremise⟩
  , ⟨id_III_q6_a4, 1, 1, .refutedPremise⟩
  , ⟨id_III_q6_a4, 2, 2, .distinguishedSecundumQuid⟩
  , ⟨id_III_q6_a4, 3, 3, .refutedPremise⟩
  , ⟨id_III_q6_a5, 1, 1, .distinguishedSecundumQuid⟩
  , ⟨id_III_q6_a5, 2, 2, .refutedPremise⟩
  , ⟨id_III_q6_a5, 3, 3, .refutedPremise⟩
  , ⟨id_III_q6_a6, 1, 1, .refutedPremise⟩
  , ⟨id_III_q6_a6, 2, 2, .refutedPremise⟩
  , ⟨id_III_q6_a6, 3, 3, .refutedPremise⟩
  ]

private def baseState : III_Q04_Q06_DeIncarnationeState where
  ip              := defaultIP
  U               := EntitasUniversi
  EssentiaDivina  := EntitasUniversi
  onto            := omega0Ontologia
  modalis         := baseOrdoModalis
  trinitas        := baseTrinitas
  personaAssumens := .filius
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
  obiectioHold  := fun _ _ => False
  sedContraHold := fun _ _ => True
  respondeoHold := fun _ => True
  responsioHold := fun _ _ => True
  nexusResolvit := fun n => n ∈ baseNexus

/-! ### Objection Mutants (`OBJ-*`) -/

/-- `OBJ_NaturaAngelicaAssumptibilis` (`III.q4.a1`):
Asserts that angelic nature is assumable by the Son of God. -/
def OBJ_NaturaAngelicaAssumptibilis (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.naturaEstAssumptibilis .naturaAngelica

theorem OBJ_NaturaAngelicaAssumptibilis_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M →
      ¬ OBJ_NaturaAngelicaAssumptibilis M := by
  intro M hB hM
  exact (thm_III_q4_a1 M hB).2.2.2.2.1 hM

theorem OBJ_NaturaAngelicaAssumptibilis_counterfeit_sat :
    ∃ M_counter, OBJ_NaturaAngelicaAssumptibilis M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q04_Q06_DeIncarnationeState :=
    { baseState with
      naturaEstAssumptibilis := fun g => g = .naturaHumana ∨ g = .naturaAngelica }
  have hMut : OBJ_NaturaAngelicaAssumptibilis M_c := Or.inr rfl
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact OBJ_NaturaAngelicaAssumptibilis_refuted M_c hB hMut

/-- `OBJ_AssumpsitPersonamHumanam` (`III.q4.a2`):
Asserts that the Son of God assumed a pre-existing human person. -/
def OBJ_AssumpsitPersonamHumanam (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.assumpsitPersonamHumanam

theorem OBJ_AssumpsitPersonamHumanam_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M →
      ¬ OBJ_AssumpsitPersonamHumanam M := by
  intro M hB hM
  exact (thm_III_q4_a2 M hB).2.2.2.2.2.1 hM

theorem OBJ_AssumpsitPersonamHumanam_counterfeit_sat :
    ∃ M_counter, OBJ_AssumpsitPersonamHumanam M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q04_Q06_DeIncarnationeState :=
    { baseState with assumpsitPersonamHumanam := True }
  refine ⟨M_c, trivial, ?_⟩
  intro hB
  exact OBJ_AssumpsitPersonamHumanam_refuted M_c hB trivial

/-- `OBJ_NaturaAssumptaUtAbstractaPlatonica` (`III.q4.a4`):
Asserts that the Son of God assumed human nature separated per se in the manner of Platonic Ideas. -/
def OBJ_NaturaAssumptaUtAbstractaPlatonica (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.naturaHumanaAssumptaInMode .perSeSeparataUtPlatonici

theorem OBJ_NaturaAssumptaUtAbstractaPlatonica_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M →
      ¬ OBJ_NaturaAssumptaUtAbstractaPlatonica M := by
  intro M hB hM
  exact (thm_III_q4_a4 M hB).2.2.2.2.1 hM

theorem OBJ_NaturaAssumptaUtAbstractaPlatonica_counterfeit_sat :
    ∃ M_counter, OBJ_NaturaAssumptaUtAbstractaPlatonica M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q04_Q06_DeIncarnationeState :=
    { baseState with
      naturaHumanaAssumptaInMode := fun m => m = .perSeSeparataUtPlatonici }
  refine ⟨M_c, rfl, ?_⟩
  intro hB
  exact OBJ_NaturaAssumptaUtAbstractaPlatonica_refuted M_c hB rfl

/-- `OBJ_GratiaUtMediumFormaleAssumptionis` (`III.q6.a6`):
Asserts that human nature was assumed through the medium of grace as a formal medium. -/
def OBJ_GratiaUtMediumFormaleAssumptionis (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.naturaAssumptaMedianteGratiaUtMedioFormali

theorem OBJ_GratiaUtMediumFormaleAssumptionis_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M →
      ¬ OBJ_GratiaUtMediumFormaleAssumptionis M := by
  intro M hB hM
  exact (thm_III_q6_a6 M hB).2.2.2.1 hM

theorem OBJ_GratiaUtMediumFormaleAssumptionis_counterfeit_sat :
    ∃ M_counter, OBJ_GratiaUtMediumFormaleAssumptionis M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q04_Q06_DeIncarnationeState :=
    { baseState with naturaAssumptaMedianteGratiaUtMedioFormali := True }
  refine ⟨M_c, trivial, ?_⟩
  intro hB
  exact OBJ_GratiaUtMediumFormaleAssumptionis_refuted M_c hB trivial

/-! ### Historical Counter-Position Mutants (`MUT-*`) -/

/-- `MUT_DocetismManichaean` (`III.q5.a1`):
Manichaean Docetism asserting that Christ assumed only an imaginary or phantasmic body. -/
def MUT_DocetismManichaean (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.corpusAssumptumEstSpecies .corpusPhantasticumManes

theorem MUT_DocetismManichaean_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M →
      ¬ MUT_DocetismManichaean M := by
  intro M hB hM
  exact (thm_III_q5_a1 M hB).2.2.1 hM

theorem MUT_DocetismManichaean_counterfeit_sat :
    ∃ M_counter, MUT_DocetismManichaean M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q04_Q06_DeIncarnationeState :=
    { baseState with
      corpusAssumptumEstSpecies := fun s => s = .corpusPhantasticumManes }
  refine ⟨M_c, rfl, ?_⟩
  intro hB
  exact MUT_DocetismManichaean_refuted M_c hB rfl

/-- `MUT_ValentinianCelestialBody` (`III.q5.a2`):
Valentinian position asserting that Christ assumed a heavenly body rather than earthly flesh. -/
def MUT_ValentinianCelestialBody (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.corpusAssumptumEstSpecies .corpusCaelesteValentinus

theorem MUT_ValentinianCelestialBody_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M →
      ¬ MUT_ValentinianCelestialBody M := by
  intro M hB hM
  exact (thm_III_q5_a2 M hB).2.2.1 hM

theorem MUT_ValentinianCelestialBody_counterfeit_sat :
    ∃ M_counter, MUT_ValentinianCelestialBody M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q04_Q06_DeIncarnationeState :=
    { baseState with
      corpusAssumptumEstSpecies := fun s => s = .corpusCaelesteValentinus }
  refine ⟨M_c, rfl, ?_⟩
  intro hB
  exact MUT_ValentinianCelestialBody_refuted M_c hB rfl

/-- `MUT_Apollinarianism` (`III.q5.a3`, `III.q5.a4`):
Arian / Apollinarian Christology denying either the rational soul or the human mind/intellect. -/
def MUT_Apollinarianism (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  ¬ M.assumpsitAnimamRationalem ∨ ¬ M.assumpsitMentemSiveIntellectum

theorem MUT_Apollinarianism_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M →
      ¬ MUT_Apollinarianism M := by
  intro M hB hM
  rcases hM with hNoSoul | hNoMind
  · exact hNoSoul (thm_III_q5_a3 M hB).2.1
  · exact hNoMind (thm_III_q5_a4 M hB).2.1

theorem MUT_Apollinarianism_counterfeit_sat :
    ∃ M_counter, MUT_Apollinarianism M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q04_Q06_DeIncarnationeState :=
    { baseState with assumpsitMentemSiveIntellectum := False }
  have hMut : MUT_Apollinarianism M_c := Or.inr id
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact MUT_Apollinarianism_refuted M_c hB hMut

/-- `MUT_OrigenistPreexistence` (`III.q6.a3`):
Origenist thesis asserting that Christ's soul pre-existed before the body and was assumed
prior to the flesh. -/
def MUT_OrigenistPreexistence (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.animaPriusAssumptaQuamCaro ∧ M.animaPraeexistensAnteCorpusUtOrigenes

theorem MUT_OrigenistPreexistence_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M →
      ¬ MUT_OrigenistPreexistence M := by
  intro M hB hM
  exact (thm_III_q6_a3 M hB).2.1 hM.1

theorem MUT_OrigenistPreexistence_counterfeit_sat :
    ∃ M_counter, MUT_OrigenistPreexistence M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q04_Q06_DeIncarnationeState :=
    { baseState with
      animaPriusAssumptaQuamCaro            := True
      animaPraeexistensAnteCorpusUtOrigenes := True }
  have hMut : MUT_OrigenistPreexistence M_c := ⟨trivial, trivial⟩
  refine ⟨M_c, hMut, ?_⟩
  intro hB
  exact MUT_OrigenistPreexistence_refuted M_c hB hMut

end FormalSumma.Mutants.III_Q04_Q06_DeIncarnationeMutants
