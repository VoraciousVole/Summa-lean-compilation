import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q16_Q18_DeActibusHumanis

/-!
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "UltimusFinis", "Electio", "Ratio", "Imperium", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Circumstantia"]
@english_summary "Independent semantic mutant suite for Wave-4 Tier-1 deepened ST I-II, qq. 16-18 with zero *Model import, dual-proving refutation under RespondeoBody and counterfeit satisfiability over rich Ω₀-grounded counter-states across 8 distinct objection and adjudication-axis mutants."
-/

namespace FormalSumma.Mutants.I_II_Q16_Q18_DeActibusHumanisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q16_Q18_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q16_Q18_DeActibusHumanis

/-! ### Self-Contained `Ω₀`-Grounded Semantic Baseline (Zero `*Model` Import) -/

private inductive LocalObiectum where
  | finisUltimus
  | mediumAdFinem
  deriving DecidableEq, Repr

private inductive LocalSpecies where
  | speciesFinisCaritas
  | speciesObiectiEleemosyna
  deriving DecidableEq, Repr

private inductive LocalActus where
  | electioActus
  | imperiumActus
  | ususExecActus
  | apprehensioEvidensActus
  | membrumImpeditumActus
  | exteriorPerSeActus
  | interiorFinisActus
  | actusCumDefectuCircumstantiae
  deriving DecidableEq, Repr

private def localFacultas : LocalActus → FacultasActus
  | .imperiumActus           => .ratio
  | .apprehensioEvidensActus => .ratio
  | .membrumImpeditumActus   => .potentiaMotivaExterna
  | .exteriorPerSeActus      => .potentiaMotivaExterna
  | _                        => .voluntas

private def localOrdo : LocalActus → GradusExecutionis
  | .electioActus  => .electioInterna
  | .imperiumActus => .imperiumRationis
  | .ususExecActus => .ususPotentiaeExecutivae
  | _              => .actusAlius

private def localMappaOrd (art : ArticulusQ16Q18) (r o : Nat) : Option ModusResponsionis :=
  if estArticulusBijectivus art && decide (r = o) then some .refutatioPraemissae else none

/-- Private `Ω₀`-grounded baseline state over `EntitasUniversi`, `omega0Ontologia`, `omega0OrdoModalis`, and `defaultIP`. -/
private def baseState : I_II_Q16_Q18_DeActibusHumanisState where
  Entitas        := EntitasUniversi
  Actus          := LocalActus
  Obiectum       := LocalObiectum
  SpeciesMoralis := LocalSpecies
  ontologia      := omega0Ontologia
  ordoModalis    := omega0OrdoModalis
  ip             := defaultIP
  ususObiectiPred := {
    simpliciter := fun o => o = .mediumAdFinem
    secundumQuid := fun r o => r = .finisIntermedius ∧ o = .mediumAdFinem
  }
  ususAgentisPred := {
    simpliciter := fun e => omega0Ontologia.gradus e = .substantiaCompositaRationalis
    secundumQuid := fun r e => r = .instinctusNaturalis ∧ e = .animalIrrationaleBrutum
  }
  imperiumQualPred := {
    simpliciter := fun a => a = .imperiumActus
    secundumQuid := fun r a => r = .secundumVirtutemMoventemVoluntatis ∧ a = .imperiumActus
  }
  imperariPred := {
    simpliciter := fun a => a = .ususExecActus ∨ a = .exteriorPerSeActus
    secundumQuid := fun _ _ => False
  }
  unumInGenereMoris := {
    simpliciter := fun p => p = (.imperiumActus, .exteriorPerSeActus)
    secundumQuid := fun r p =>
      r = .secundumFormamEtMateriamActusHumani ∧ p = (.imperiumActus, .exteriorPerSeActus)
  }
  distinctioImperiiEtImperati := {
    idemRe := fun x y => localFacultas x = localFacultas y
    differensRatione := fun x y => x ≠ y
  }
  bonitasPred := {
    simpliciter := fun a => a ≠ .actusCumDefectuCircumstantiae
    secundumQuid := fun _ _ => True
  }
  malitiaPred := {
    simpliciter := fun a => a = .actusCumDefectuCircumstantiae
    secundumQuid := fun _ a => a = .actusCumDefectuCircumstantiae
  }
  agensActus                                  := fun _ => .homo petrusViator
  facultasActus                               := localFacultas
  genusActus                                  := fun _ => .actusHumanus
  applicatAdOperationem                       := fun _ e => e == .homo petrusViator
  praesupponitActumRationis                   := fun _ => true
  estAnimalBrutum                             := fun e => e == .animalIrrationaleBrutum
  cognoscitProportionemAdFinem                := fun e =>
    decide (omega0Ontologia.gradus e = .substantiaCompositaRationalis)
  agitImpetuNaturali                          := fun e => e == .animalIrrationaleBrutum
  estFinisIntermedius                         := fun o => o == .mediumAdFinem
  ordoActusHumani                             := localOrdo
  habitudoVoluntatisActus                     := fun a =>
    match localOrdo a with
    | .electioInterna          => some .proportioInternaAdRem
    | .ususPotentiaeExecutivae => some .realisAssecutioVelExsecutio
    | _                        => none
  estImperiumActus                            := fun a => a == .imperiumActus
  ordinatCumIntimatione                       := fun a => a == .imperiumActus
  praesupponitVirtutemVoluntatis              := fun a => a == .imperiumActus
  estActusVoluntatisInPotestate               := fun a => a == .ususExecActus
  estPrimusMotusNaturalisVoluntatis           := fun a => a == .interiorFinisActus
  modusAppetitusActus                         := fun _ => .appetitusRationalis
  principatusRationisSuper                    := fun f =>
    match f with
    | .appetitusSensitivus => some .politicusEtRegalis
    | _                    => none
  potestResisterePerPassionesVelImaginationem := fun _ => false
  habetDispositionemPraeviaCorporis           := fun _ => false
  habetEsseActualeActus                       := fun _ => true
  habetPlenitudinemEssendiDebitam             := fun a => a != .actusCumDefectuCircumstantiae
  conditioObiectiActus                        := fun _ => .conveniensRationi
  circumstantiaEntitasQ18                     := fun _ => .albedoInhaerens
  circumstantiaeDebitae                       := fun a => a != .actusCumDefectuCircumstantiae
  finisDebitus                                := fun _ => true
  qualitasSpecieiExObiecto                    := fun _ => .bonum
  qualitasIndividuiActus                      := fun a =>
    if a == .actusCumDefectuCircumstantiae then .malum else .bonum
  obiectumActus                               := fun a =>
    if a == .interiorFinisActus then .finisUltimus else .mediumAdFinem
  finisActus                                  := fun _ => .finisUltimus
  actusInteriorVoluntatis                     := fun _ => .interiorFinisActus
  estActusExteriorImperatus                   := fun a => a == .exteriorPerSeActus
  speciesExObiecto                            := fun a =>
    if a == .interiorFinisActus then .speciesFinisCaritas else .speciesObiectiEleemosyna
  speciesExFine                               := fun _ => .speciesFinisCaritas
  relatioObiectiAdFinem                       := fun _ => .perSe
  conditioCircumstantiaeActus                 := fun _ => .augetQuantitatemTantum
  circumstantiaAugetGradum                    := fun _ => true
  mappaDisputatioQ17A6                        := canonicalMappaDisputatioQ17A6
  directRespQ17A6                             := canonicalDirectRespQ17A6
  mappaDisputatioQ17A8                        := canonicalMappaDisputatioQ17A8
  mappaDisputatioOrdinaria                    := localMappaOrd
  estUsusActus                                := fun a => a = .ususExecActus
  utitur                                      := fun u o => u = .ususExecActus ∧ o = .mediumAdFinem
  estFruitio                                  := fun a => a = .interiorFinisActus
  fruitur                                     := fun a o => a = .interiorFinisActus ∧ o = .finisUltimus
  estUltimusFinis                             := fun o => o = .finisUltimus
  estAdFinem                                  := fun o => o = .mediumAdFinem
  praeceditInOrdineActus                      := fun a b => a = .electioActus ∧ b = .ususExecActus
  imperatActum                                := fun c a =>
    c = .imperiumActus ∧ a = .exteriorPerSeActus
  estExercitiumRationis                       := fun a => a = .apprehensioEvidensActus
  estApprehensioEvidens                       := fun a => a = .apprehensioEvidensActus
  estAssensusVoluntarius                      := fun _ => False
  organumPotentiaeMotivae                     := fun m => m = .membrumImpeditumActus
  motusVoluntariusMembri                      := fun _ => False
  impedimentumOrgani                          := fun m => m = .membrumImpeditumActus
  speciesFormalis                             := fun _ s => s = .speciesFinisCaritas
  speciesMaterialis                           := fun _ s => s = .speciesObiectiEleemosyna
  contineturSubGenere                         := fun s1 s2 =>
    s1 = .speciesObiectiEleemosyna ∧ s2 = .speciesFinisCaritas
  circumstantiaConstituitNovamSpeciem         := fun _ => False

/-! ### Mutant 1: `OBJ_Q16_A3_UsusUltimiFinisPerSe` -/

/-- `ST I-II, q. 16, a. 3` objection mutant: subjects the ultimate end itself to *usus* (*simpliciter* or `finisUltimusPerSe`). -/
def OBJ_Q16_A3_UsusUltimiFinisPerSe (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ∃ f, M.estUltimusFinis f ∧
    (M.ususObiectiPred.simpliciter f ∨ M.ususObiectiPred.secundumQuid .finisUltimusPerSe f)

theorem OBJ_Q16_A3_UsusUltimiFinisPerSe_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q16_A3_UsusUltimiFinisPerSe M := by
  intro M hB hMut
  exact (thm_I_II_q16_a3 M hB).2.2.2.1 hMut

theorem OBJ_Q16_A3_UsusUltimiFinisPerSe_counterfeit_sat :
    ∃ M_counter, OBJ_Q16_A3_UsusUltimiFinisPerSe M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q16_Q18_DeActibusHumanisState :=
    { baseState with
      ususObiectiPred := {
        simpliciter := fun _ => True
        secundumQuid := fun _ _ => True
      } }
  have hSat : OBJ_Q16_A3_UsusUltimiFinisPerSe M_counter :=
    ⟨.finisUltimus, rfl, Or.inl trivial⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_Q16_A3_UsusUltimiFinisPerSe_refuted M_counter hB hSat⟩

/-! ### Mutant 2: `OBJ_Q16_A4_UsusExecutivusAnteElectionem` -/

/-- `ST I-II, q. 16, a. 4` objection mutant: places executive *usus* prior to *electio*. -/
def OBJ_Q16_A4_UsusExecutivusAnteElectionem (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ∃ el ue, M.ordoActusHumani el = .electioInterna ∧
    M.ordoActusHumani ue = .ususPotentiaeExecutivae ∧
    M.praeceditInOrdineActus ue el

theorem OBJ_Q16_A4_UsusExecutivusAnteElectionem_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q16_A4_UsusExecutivusAnteElectionem M := by
  intro M hB hMut
  exact (thm_I_II_q16_a4 M hB).2.2.1 hMut

theorem OBJ_Q16_A4_UsusExecutivusAnteElectionem_counterfeit_sat :
    ∃ M_counter, OBJ_Q16_A4_UsusExecutivusAnteElectionem M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q16_Q18_DeActibusHumanisState :=
    { baseState with
      praeceditInOrdineActus := fun a b => a = .ususExecActus ∧ b = .electioActus }
  have hSat : OBJ_Q16_A4_UsusExecutivusAnteElectionem M_counter :=
    ⟨.electioActus, .ususExecActus, rfl, rfl, ⟨rfl, rfl⟩⟩
  exact ⟨M_counter, hSat,
    fun hB => OBJ_Q16_A4_UsusExecutivusAnteElectionem_refuted M_counter hB hSat⟩

/-! ### Mutant 3: `MUT_Q17_A4_IdemReImperiumEtActusImperatus` -/

/-- Adjudication-axis counter-position (`ST I-II, q. 17, a. 4`): collapses command and commanded act into real identity (`idemRe`) across diverse powers. -/
def MUT_Q17_A4_IdemReImperiumEtActusImperatus (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ∃ c a, M.imperatActum c a ∧ M.distinctioImperiiEtImperati.idemRe c a

theorem MUT_Q17_A4_IdemReImperiumEtActusImperatus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q17_A4_IdemReImperiumEtActusImperatus M := by
  intro M hB hMut
  exact (thm_I_II_q17_a4 M hB).2.2.1 hMut

theorem MUT_Q17_A4_IdemReImperiumEtActusImperatus_counterfeit_sat :
    ∃ M_counter, MUT_Q17_A4_IdemReImperiumEtActusImperatus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q16_Q18_DeActibusHumanisState :=
    { baseState with
      distinctioImperiiEtImperati := {
        idemRe := fun _ _ => True
        differensRatione := fun x y => x ≠ y
      } }
  have hSat : MUT_Q17_A4_IdemReImperiumEtActusImperatus M_counter :=
    ⟨.imperiumActus, .exteriorPerSeActus, ⟨rfl, rfl⟩, trivial⟩
  exact ⟨M_counter, hSat,
    fun hB => MUT_Q17_A4_IdemReImperiumEtActusImperatus_refuted M_counter hB hSat⟩

/-! ### Mutant 4: `OBJ_Q17_A6_AssensusEvidensImperabilis` -/

/-- Voluntarist counter-position (`ST I-II, q. 17, a. 6`): claims that evident apprehension of reason is subject to command *simpliciter*. -/
def OBJ_Q17_A6_AssensusEvidensImperabilis (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ∃ a, M.facultasActus a = .ratio ∧ M.estApprehensioEvidens a ∧ M.imperariPred.simpliciter a

theorem OBJ_Q17_A6_AssensusEvidensImperabilis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q17_A6_AssensusEvidensImperabilis M := by
  intro M hB hMut
  exact (thm_I_II_q17_a6 M hB).2.2.2.1 hMut

theorem OBJ_Q17_A6_AssensusEvidensImperabilis_counterfeit_sat :
    ∃ M_counter, OBJ_Q17_A6_AssensusEvidensImperabilis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q16_Q18_DeActibusHumanisState :=
    { baseState with
      imperariPred := {
        simpliciter := fun _ => True
        secundumQuid := fun _ _ => False
      } }
  have hSat : OBJ_Q17_A6_AssensusEvidensImperabilis M_counter :=
    ⟨.apprehensioEvidensActus, rfl, rfl, trivial⟩
  exact ⟨M_counter, hSat,
    fun hB => OBJ_Q17_A6_AssensusEvidensImperabilis_refuted M_counter hB hSat⟩

/-! ### Mutant 5: `OBJ_Q17_A7_PrincipatusDespoticusSensitivus` -/

/-- `ST I-II, q. 17, a. 7` objection mutant: asserts despotic rather than politic and royal rule of reason over the sensitive appetite. -/
def OBJ_Q17_A7_PrincipatusDespoticusSensitivus (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  M.principatusRationisSuper .appetitusSensitivus = some .despoticus

theorem OBJ_Q17_A7_PrincipatusDespoticusSensitivus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q17_A7_PrincipatusDespoticusSensitivus M := by
  intro M hB hMut
  exact (thm_I_II_q17_a7 M hB).2.2.1 hMut

theorem OBJ_Q17_A7_PrincipatusDespoticusSensitivus_counterfeit_sat :
    ∃ M_counter, OBJ_Q17_A7_PrincipatusDespoticusSensitivus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q16_Q18_DeActibusHumanisState :=
    { baseState with principatusRationisSuper := fun _ => some .despoticus }
  have hSat : OBJ_Q17_A7_PrincipatusDespoticusSensitivus M_counter := rfl
  exact ⟨M_counter, hSat,
    fun hB => OBJ_Q17_A7_PrincipatusDespoticusSensitivus_refuted M_counter hB hSat⟩

/-! ### Mutant 6: `OBJ_Q17_A9_MembrumImpeditumImperaturSimpliciter` -/

/-- Adjudication-axis counter-position (`ST I-II, q. 17, a. 9`): claims involuntary or corporally impeded external member movement is still commanded *simpliciter*. -/
def OBJ_Q17_A9_MembrumImpeditumImperaturSimpliciter (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ∃ m, M.organumPotentiaeMotivae m ∧
    (¬ M.motusVoluntariusMembri m ∨ M.impedimentumOrgani m) ∧
    M.imperariPred.simpliciter m

theorem OBJ_Q17_A9_MembrumImpeditumImperaturSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q17_A9_MembrumImpeditumImperaturSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q17_a9 M hB).2.2.2.1 hMut

theorem OBJ_Q17_A9_MembrumImpeditumImperaturSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_Q17_A9_MembrumImpeditumImperaturSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q16_Q18_DeActibusHumanisState :=
    { baseState with
      imperariPred := {
        simpliciter := fun a => a = .membrumImpeditumActus
        secundumQuid := fun _ _ => False
      } }
  have hSat : OBJ_Q17_A9_MembrumImpeditumImperaturSimpliciter M_counter :=
    ⟨.membrumImpeditumActus, rfl, Or.inr rfl, rfl⟩
  exact ⟨M_counter, hSat,
    fun hB => OBJ_Q17_A9_MembrumImpeditumImperaturSimpliciter_refuted M_counter hB hSat⟩

/-! ### Mutant 7: `MUT_Q18_A4_BonumCumDefectu` -/

/-- Counter-position against Dionysian *bonum ex integra causa* (`ST I-II, q. 18, a. 4`): allows `bonitasPred.simpliciter` despite a defect in object, circumstances, or end. -/
def MUT_Q18_A4_BonumCumDefectu (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ∃ a, M.genusActus a = .actusHumanus ∧ M.bonitasPred.simpliciter a ∧
    (M.conditioObiectiActus a = .repugnansRationi ∨
     M.circumstantiaeDebitae a = false ∨
     M.finisDebitus a = false)

theorem MUT_Q18_A4_BonumCumDefectu_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q18_A4_BonumCumDefectu M := by
  intro M hB hMut
  exact (thm_I_II_q18_a4 M hB).2.2.1 hMut

theorem MUT_Q18_A4_BonumCumDefectu_counterfeit_sat :
    ∃ M_counter, MUT_Q18_A4_BonumCumDefectu M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q16_Q18_DeActibusHumanisState :=
    { baseState with
      bonitasPred := {
        simpliciter := fun _ => True
        secundumQuid := fun _ _ => True
      } }
  have hSat : MUT_Q18_A4_BonumCumDefectu M_counter :=
    ⟨.actusCumDefectuCircumstantiae, rfl, trivial, Or.inr (Or.inl rfl)⟩
  exact ⟨M_counter, hSat, fun hB => MUT_Q18_A4_BonumCumDefectu_refuted M_counter hB hSat⟩

/-! ### Mutant 8: `MUT_Q18_A7_InversioSubordinationisPerSe` -/

/-- Adjudication-axis counter-position (`ST I-II, q. 18, a. 7`, BlindB inversion): denies containment of `speciesExObiecto` under `speciesExFine` when ordered *per se*. -/
def MUT_Q18_A7_InversioSubordinationisPerSe (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  ∃ a, M.estActusExteriorImperatus a = true ∧
    M.relatioObiectiAdFinem a = .perSe ∧
    ¬ M.contineturSubGenere (M.speciesExObiecto a) (M.speciesExFine a)

theorem MUT_Q18_A7_InversioSubordinationisPerSe_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q18_A7_InversioSubordinationisPerSe M := by
  intro M hB hMut
  exact (thm_I_II_q18_a7 M hB).2.2.1 hMut

theorem MUT_Q18_A7_InversioSubordinationisPerSe_counterfeit_sat :
    ∃ M_counter, MUT_Q18_A7_InversioSubordinationisPerSe M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q16_Q18_DeActibusHumanisState :=
    { baseState with
      contineturSubGenere := fun s1 s2 =>
        s1 = .speciesFinisCaritas ∧ s2 = .speciesObiectiEleemosyna }
  have hSat : MUT_Q18_A7_InversioSubordinationisPerSe M_counter :=
    ⟨.exteriorPerSeActus, rfl, rfl, fun ⟨h, _⟩ => by cases h⟩
  exact ⟨M_counter, hSat,
    fun hB => MUT_Q18_A7_InversioSubordinationisPerSe_refuted M_counter hB hSat⟩

end FormalSumma.Mutants.I_II_Q16_Q18_DeActibusHumanisMutants
