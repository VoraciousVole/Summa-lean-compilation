import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q64_Q67_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Iustitia", "MediumRei", "MediumRationis", "Simpliciter", "SecundumQuid", "PeccatumMortale", "StatusViae", "ComprehensorBeatus"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for cluster I_II_Q64_Q67_DeHabitibusEtVirtutibus (ST I-II, qq. 64-67: 3 OBJ-* objection mutants and 4 MUT-* historical counter-positions). For every mutant, proves both refutation under RespondeoBody and counterfeit satisfiability with ¬ RespondeoBody, without importing the Model witness."
-/

namespace FormalSumma.Mutants.I_II_Q64_Q67_DeHabitibusEtVirtutibusMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q64_Q67_DeHabitibusEtVirtutibus
open FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus

/-! ## Standalone Base State for Minimal Single-Point Counterfeit Witnesses -/

/--
Standalone base `I_II_Q64_Q67_DeHabitibusEtVirtutibusState` over `defaultIP` used solely to
construct minimal single-point counterfeit witnesses (`Mutant M ∧ ¬ RespondeoBody M`)
independently of `I_II_Q64_Q67_DeHabitibusEtVirtutibusModel`.
-/
private def baseDisputatioEdge
    (art : ArticulusId) (src dst : LocusDisputationis) (rel : DisputatioRelatio) : Prop :=
  match art.stId, src, dst, rel with
  | "I-II.q64.a1", .res1, .obj1, .refutedPremise => True
  | "I-II.q64.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q64.a1", .res3, .obj3, .refutedPremise => True
  | "I-II.q64.a2", .respondeo, .obj1, .directRespondeo => True
  | "I-II.q64.a2", .respondeo, .obj2, .directRespondeo => True
  | "I-II.q64.a2", .respondeo, .obj3, .directRespondeo => True
  | "I-II.q64.a3", .res1, .obj1, .refutedPremise => True
  | "I-II.q64.a3", .res2, .obj2, .refutedPremise => True
  | "I-II.q64.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q64.a4", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q64.a4", .res2, .obj2, .refutedPremise => True
  | "I-II.q64.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q65.a1", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q65.a1", .respondeo, .obj2, .directRespondeo => True
  | "I-II.q65.a1", .res2, .obj3, .refutedPremise => True
  | "I-II.q65.a1", .res3, .obj4, .refutedPremise => True
  | "I-II.q65.a2", .res1, .obj1, .refutedPremise => True
  | "I-II.q65.a2", .res2, .obj2, .refutedPremise => True
  | "I-II.q65.a2", .res3, .obj3, .refutedPremise => True
  | "I-II.q65.a3", .res1, .obj1, .refutedPremise => True
  | "I-II.q65.a3", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q65.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q65.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q65.a4", .res2, .obj2, .refutedPremise => True
  | "I-II.q65.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q65.a5", .res1, .obj1, .refutedPremise => True
  | "I-II.q65.a5", .res2, .obj2, .refutedPremise => True
  | "I-II.q65.a5", .res3, .obj3, .refutedPremise => True
  | "I-II.q66.a1", .res1, .obj1, .refutedPremise => True
  | "I-II.q66.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q66.a1", .res3, .obj3, .refutedPremise => True
  | "I-II.q66.a2", .res1, .obj1, .refutedPremise => True
  | "I-II.q66.a2", .res1, .obj2, .refutedPremise => True
  | "I-II.q66.a2", .res1, .obj3, .refutedPremise => True
  | "I-II.q66.a2", .res2, .obj2, .refutedPremise => True
  | "I-II.q66.a3", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q66.a3", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q66.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q66.a4", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q66.a4", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q66.a4", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q66.a5", .res1, .obj1, .refutedPremise => True
  | "I-II.q66.a5", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q66.a5", .res3, .obj3, .refutedPremise => True
  | "I-II.q66.a5", .res4, .obj4, .refutedPremise => True
  | "I-II.q66.a6", .res1, .obj1, .refutedPremise => True
  | "I-II.q66.a6", .res2, .obj2, .refutedPremise => True
  | "I-II.q66.a6", .res3, .obj3, .refutedPremise => True
  | "I-II.q67.a1", .res1, .obj1, .refutedPremise => True
  | "I-II.q67.a1", .respondeo, .obj2, .directRespondeo => True
  | "I-II.q67.a1", .res2, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q67.a2", .res1, .obj1, .refutedPremise => True
  | "I-II.q67.a2", .res2, .obj2, .refutedPremise => True
  | "I-II.q67.a2", .res3, .obj3, .refutedPremise => True
  | "I-II.q67.a3", .res1, .obj1, .refutedPremise => True
  | "I-II.q67.a3", .res2, .obj2, .refutedPremise => True
  | "I-II.q67.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q67.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q67.a4", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q67.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q67.a5", .res1, .obj1, .refutedPremise => True
  | "I-II.q67.a5", .res2, .obj2, .refutedPremise => True
  | "I-II.q67.a5", .res3, .obj3, .refutedPremise => True
  | "I-II.q67.a6", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q67.a6", .res2, .obj2, .refutedPremise => True
  | "I-II.q67.a6", .res3, .obj3, .refutedPremise => True
  | _, _, _, _ => False

private def baseState :
    FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.I_II_Q64_Q67_DeHabitibusEtVirtutibusState where
  ip := defaultIP
  disputatioEdge := baseDisputatioEdge

  -- Q64 aa. 1-4
  virtusMoralisConsistitInMedio               := omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens
  bonumVirtutisConformitasAdRegulamRationis   := petrusViator.graceAndHabits.synderesis = true
  mediumVirtutisMoralis                       := fun g m =>
    (g = .cumPassionibus ∧ m = .mediumRationis) ∨ g = .iustitiaCumOperationibus
  virtusIntellectualisSpeculativaInMedioVeritatis := paulusViator.graceAndHabits.synderesis = true
  prudentiaMensuraturAReEtRegulatMorales      := petrusViator.graceAndHabits.acquiredJustice = true
  theologicaeInMedio :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .perAccidensQuoadNos }

  -- Q65 aa. 1-5
  virtutesMoralesConnexae :=
    { simpliciter  := fun g => g = .perfectaCumPrudentiaVelCaritate
      secundumQuid := fun _ g => g = .imperfectaSinePrudentia }
  scientiaeEtArtesNonConnexae                 := petrusViator ≠ paulusViator
  moralesSineCaritate :=
    { simpliciter  := fun _ => paulusViator.graceAndHabits.charity = true
      secundumQuid := fun _ origo => origo = .acquisita }
  peccatumMortaleTollitOmnesInfusas           := (stepActus petrusViator false true).graceAndHabits.charity = false
  caritasInfusaCumOmnibusMoralibus            := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  fidesEtSpesInformesSineCaritate             := paulusViator.graceAndHabits.charity = false
  fidesEtSpesPerfectaeExiguntCaritatem        := (stepGratia paulusViator).graceAndHabits.charity = true
  caritasSineFideEtSpeInVia                   := (stepActus petrusViator false true).graceAndHabits.charity = true

  -- Q66 aa. 1-6
  virtusMaiorVelMinor                         := fun _ => omega0Ontologia.inhaerentiaActualis .habitusQualitasInhaerens
  virtusInSuaRationeFormaliEstMaximum         := omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens
  virtutesInEodemAequales                     := fun m => m = .aequalitasProportionis
  intellectualisNobiliorMoraliSimpliciter     := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  moralisNobiliorIntellectuali :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .secundumMotumAppetitusAdActum }
  relatioIustitiae :=
    { ipsaResIusta := fun _ => (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
      ratioIuris   := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      species      := fun _ => .iusNaturale
      estAlteritas := fun _ => petrusViator ≠ paulusViator }
  iustitiaPraecipuaInterMoralesSimpliciter    := petrusViator.graceAndHabits.acquiredJustice = true
  fortitudoEtTemperantiaPostIustitiam         := paulusViator.statusViae = .inVia
  sapientiaMaximaIntellectualium              := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  sapientiaContemplatCausaAltissimaEtIudicatPrincipia := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  caritasMaximaTheologicarum                  := petrusViator.graceAndHabits.charity = true
  amorSuperatCognitionemInHisQuaeSuntSupraHominem := christusComprehensorHumanitas.graceAndHabits.charity = true

  -- Q67 aa. 1-6
  virtusMoralisPostMortem := fun s p =>
    (s = .comprehensorBeatus ∨ s = .animaSeparataBeata) ∧
    p = .formaliterSecundumRectitudinemRationis
  virtusIntellectualisManetInIntellectuPossibili := christusComprehensorHumanitas.statusViae = .comprehensorBeatus
  phantasmataCorruptibiliaNonManent           := omega0Ontologia.materiaPrima (.homo petrusViator)
  virtusTheologicaManetInGloria := fun s g =>
    s = .comprehensorBeatus ∧ g = .caritas
  desideriumGloriaeCorporisSineSpeArdua       := christusComprehensorHumanitas.graceAndHabits.sanctifyingGrace = true
  fidesEtSpesIdenticeEvacuanturInGloria       := (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  imperfectioCaritatisInViaEstPerAccidens     := CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  caritasViaEtGloria :=
    { idemRe          := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      differensRatione := fun a b => a ≠ b }

/-! ## Objection Mutants (`OBJ-*`) -/

/--
`OBJ_MediumReiInPassionibus` (`ST I-II, q. 64, a. 2, obj. 1-3`):
Collapses `MediumRationis` and `MediumRei`, claiming that moral virtues governing interior
passions observe the arithmetic/objective `mediumRei` rather than purely `mediumRationis`.
-/
def OBJ_MediumReiInPassionibus
    (M : FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.I_II_Q64_Q67_DeHabitibusEtVirtutibusState) :
    Prop :=
  M.mediumVirtutisMoralis .cumPassionibus .mediumRei

theorem OBJ_MediumReiInPassionibus_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_MediumReiInPassionibus M := by
  intro M hB hMut
  exact (thm_I_II_q64_a2 M hB).2.2.1 hMut

theorem OBJ_MediumReiInPassionibus_counterfeit_sat :
    ∃ M_counter, OBJ_MediumReiInPassionibus M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  let M_counter :
      FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.I_II_Q64_Q67_DeHabitibusEtVirtutibusState :=
    { baseState with
      mediumVirtutisMoralis := fun _ _ =>
        omega0Ontologia.gradus .habitusQualitasInhaerens = GradusEntis.accidensInhaerens }
  have hMut : OBJ_MediumReiInPassionibus M_counter := rfl
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_MediumReiInPassionibus_refuted M_counter hB hMut

/--
`OBJ_TheologicaeInMedioSimpliciter` (`ST I-II, q. 64, a. 4, obj. 1`):
Collapses *simpliciter* vs. *secundum quid*, claiming theological virtues admit a mean
*simpliciter* despite having the uncreated God as their rule and measure.
-/
def OBJ_TheologicaeInMedioSimpliciter
    (M : FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.I_II_Q64_Q67_DeHabitibusEtVirtutibusState) :
    Prop :=
  M.theologicaeInMedio.simpliciter ()

theorem OBJ_TheologicaeInMedioSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_TheologicaeInMedioSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q64_a4 M hB).1 hMut

theorem OBJ_TheologicaeInMedioSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_TheologicaeInMedioSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  let M_counter :=
    { baseState with
      theologicaeInMedio :=
        { baseState.theologicaeInMedio with
          simpliciter := fun _ => (stepGratia paulusViator).graceAndHabits.charity = true } }
  have hMut : OBJ_TheologicaeInMedioSimpliciter M_counter := rfl
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_TheologicaeInMedioSimpliciter_refuted M_counter hB hMut

/--
`OBJ_MoralisNobiliorIntellectualiSimpliciter` (`ST I-II, q. 66, a. 3, obj. 1-2`):
Collapses *simpliciter* vs. *secundum quid* in the comparison of virtues, claiming moral
virtue is nobler than intellectual virtue *simpliciter* rather than only *secundum quid* in
moving the appetite to act.
-/
def OBJ_MoralisNobiliorIntellectualiSimpliciter
    (M : FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.I_II_Q64_Q67_DeHabitibusEtVirtutibusState) :
    Prop :=
  M.moralisNobiliorIntellectuali.simpliciter ()

theorem OBJ_MoralisNobiliorIntellectualiSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_MoralisNobiliorIntellectualiSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q66_a3 M hB).2.2.1 hMut

theorem OBJ_MoralisNobiliorIntellectualiSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_MoralisNobiliorIntellectualiSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  let M_counter :=
    { baseState with
      moralisNobiliorIntellectuali :=
        { baseState.moralisNobiliorIntellectuali with
          simpliciter := fun _ =>
            (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true } }
  have hMut : OBJ_MoralisNobiliorIntellectualiSimpliciter M_counter := rfl
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_MoralisNobiliorIntellectualiSimpliciter_refuted M_counter hB hMut

/-! ## Historical Counter-Position Mutants (`MUT-*`) -/

/--
`MUT_StoicaAequalitasAbsoluta` (Stoic/Jovinian counter-position, `ST I-II, q. 66, a. 2`):
Asserts that all virtues coexisting in the same subject are equal by material or absolute
equality rather than equality of proportion.
-/
def MUT_StoicaAequalitasAbsoluta
    (M : FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.I_II_Q64_Q67_DeHabitibusEtVirtutibusState) :
    Prop :=
  M.virtutesInEodemAequales .aequalitasMaterialisVelAbsoluta

theorem MUT_StoicaAequalitasAbsoluta_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ MUT_StoicaAequalitasAbsoluta M := by
  intro M hB hMut
  exact (thm_I_II_q66_a2 M hB).2.1 hMut

theorem MUT_StoicaAequalitasAbsoluta_counterfeit_sat :
    ∃ M_counter, MUT_StoicaAequalitasAbsoluta M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  let M_counter :=
    { baseState with
      virtutesInEodemAequales := fun _ => petrusViator.graceAndHabits.charity = true }
  have hMut : MUT_StoicaAequalitasAbsoluta M_counter := rfl
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_StoicaAequalitasAbsoluta_refuted M_counter hB hMut

/--
`MUT_VirtutesInfusaeSineCaritate` (Pelagian / Autonomous-Grace counter-position, `ST I-II, q. 65, aa. 2, 5`):
Claims infused moral virtues can subsist *simpliciter* without charity and charity can
exist *in via* without faith and hope.
-/
def MUT_VirtutesInfusaeSineCaritate
    (M : FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.I_II_Q64_Q67_DeHabitibusEtVirtutibusState) :
    Prop :=
  M.moralesSineCaritate.simpliciter .infusa ∧ M.caritasSineFideEtSpeInVia

theorem MUT_VirtutesInfusaeSineCaritate_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ MUT_VirtutesInfusaeSineCaritate M := by
  intro M hB hMut
  exact (thm_I_II_q65_a2 M hB).2.2.1 hMut.1

theorem MUT_VirtutesInfusaeSineCaritate_counterfeit_sat :
    ∃ M_counter, MUT_VirtutesInfusaeSineCaritate M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  let M_counter :=
    { baseState with
      moralesSineCaritate :=
        { baseState.moralesSineCaritate with
          simpliciter := fun _ => (stepGratia paulusViator).graceAndHabits.infusedVirtues = true }
      caritasSineFideEtSpeInVia := petrusViator.graceAndHabits.charity = true }
  have hMut : MUT_VirtutesInfusaeSineCaritate M_counter := ⟨rfl, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_VirtutesInfusaeSineCaritate_refuted M_counter hB hMut

/--
`MUT_FidesEtSpesManentInGloria` (`ST I-II, q. 67, aa. 3-5`):
Asserts that faith and hope remain specifically and identically in the Beatific Vision
(`StatusViae.comprehensorBeatus`) alongside charity.
-/
def MUT_FidesEtSpesManentInGloria
    (M : FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.I_II_Q64_Q67_DeHabitibusEtVirtutibusState) :
    Prop :=
  M.virtusTheologicaManetInGloria .comprehensorBeatus .fides ∧
  M.virtusTheologicaManetInGloria .comprehensorBeatus .spes

theorem MUT_FidesEtSpesManentInGloria_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ MUT_FidesEtSpesManentInGloria M := by
  intro M hB hMut
  exact (thm_I_II_q67_a3 M hB).1 hMut.1

theorem MUT_FidesEtSpesManentInGloria_counterfeit_sat :
    ∃ M_counter, MUT_FidesEtSpesManentInGloria M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  let M_counter :
      FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.I_II_Q64_Q67_DeHabitibusEtVirtutibusState :=
    { baseState with
      virtusTheologicaManetInGloria := fun _ _ =>
        christusComprehensorHumanitas.statusViae = StatusViae.comprehensorBeatus }
  have hMut : MUT_FidesEtSpesManentInGloria M_counter := ⟨rfl, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_FidesEtSpesManentInGloria_refuted M_counter hB hMut

/--
`MUT_VirtusMoralisPostMortemMaterialiter` (`ST I-II, q. 67, a. 1, obj. 1-3`):
Claims moral virtues persist after this life with respect to their material element
(corruptible passions and temporal commutations) in `StatusViae.comprehensorBeatus`.
-/
def MUT_VirtusMoralisPostMortemMaterialiter
    (M : FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.I_II_Q64_Q67_DeHabitibusEtVirtutibusState) :
    Prop :=
  M.virtusMoralisPostMortem .comprehensorBeatus .materialiterSecundumPassionesEtCommutationes

theorem MUT_VirtusMoralisPostMortemMaterialiter_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ MUT_VirtusMoralisPostMortemMaterialiter M := by
  intro M hB hMut
  exact (thm_I_II_q67_a1 M hB).2.1 hMut

theorem MUT_VirtusMoralisPostMortemMaterialiter_counterfeit_sat :
    ∃ M_counter, MUT_VirtusMoralisPostMortemMaterialiter M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  let M_counter :=
    { baseState with
      virtusMoralisPostMortem := fun _ _ =>
        omega0Ontologia.inhaerentiaActualis .habitusQualitasInhaerens }
  have hMut : MUT_VirtusMoralisPostMortemMaterialiter M_counter := rfl
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_VirtusMoralisPostMortemMaterialiter_refuted M_counter hB hMut

end FormalSumma.Mutants.I_II_Q64_Q67_DeHabitibusEtVirtutibusMutants
