import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q90_Q91_Q94

/-!
@provenance st_id="I-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexAeterna", "LexNaturalis", "LexHumana", "LexDivina", "Ratio", "BonumCommune", "Habitus", "Habitualiter", "Simpliciter", "SecundumQuid", "Promulgatio"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for cluster I_II_Q90_Q91_Q94_LexAeternaEtNaturalis (4 OBJ-* objection mutants and 3 MUT-* historical counter-position mutants). For every mutant, proves both refutation under RespondeoBody and counterfeit satisfiability with ¬ RespondeoBody."
-/

namespace FormalSumma.Mutants.I_II_Q90_Q91_Q94Mutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q90_Q91_Q94
open FormalSumma.Adjudicated.I_II_Q90_Q91_Q94

/-! ## Standalone Base State for Minimal Single-Field Counterfeit Witnesses -/

/--
Standalone base `I_II_Q90_Q91_Q94State` over `Ω₀` used purely to construct minimal
single-point counterfeit witnesses (`Mutant M ∧ ¬ RespondeoBody M`) without importing
`I_II_Q90_Q91_Q94Model.lean`, preserving adversarial verifier independence.
-/
private def baseModalis : OrdoModalis := omega0OrdoModalis

private def baseDisputatioEdge
    (art : ArticulusId) (src dst : LocusDisputationis) (rel : DisputatioRelatio) : Prop :=
  match art.stId, src, dst, rel with
  | "I-II.q90.a1", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q90.a1", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q90.a1", .res3, .obj3, .refutedPremise            => True
  | "I-II.q90.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q90.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q90.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q90.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q90.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q90.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q90.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q90.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q90.a4", .res3, .obj3, .refutedPremise            => True
  | "I-II.q91.a1", .res1, .obj1, .refutedPremise            => True
  | "I-II.q91.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q91.a1", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q91.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q91.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q91.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q91.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q91.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q91.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q91.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q91.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q91.a4", .res3, .obj3, .refutedPremise            => True
  | "I-II.q91.a5", .res1, .obj1, .refutedPremise            => True
  | "I-II.q91.a5", .res2, .obj2, .refutedPremise            => True
  | "I-II.q91.a5", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q91.a6", .res1, .obj1, .refutedPremise            => True
  | "I-II.q91.a6", .res2, .obj2, .refutedPremise            => True
  | "I-II.q91.a6", .res3, .obj3, .refutedPremise            => True
  | "I-II.q94.a1", .res1, .obj1, .refutedPremise            => True
  | "I-II.q94.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q94.a1", .res3, .obj3, .concededSecundumQuid      => True
  | "I-II.q94.a1", .res4, .sc1,  .qualifiedSedContra        => True
  | "I-II.q94.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q94.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q94.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q94.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q94.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q94.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q94.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q94.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q94.a4", .res3, .obj3, .refutedPremise            => True
  | "I-II.q94.a5", .res1, .obj1, .refutedPremise            => True
  | "I-II.q94.a5", .res2, .obj2, .refutedPremise            => True
  | "I-II.q94.a5", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q94.a6", .res1, .obj1, .refutedPremise            => True
  | "I-II.q94.a6", .res2, .obj2, .refutedPremise            => True
  | "I-II.q94.a6", .res3, .obj3, .refutedPremise            => True
  | _, _, _, _ => False

private def baseLexOf : SpeciesLegis → Lex Unit
  | .lexFomitis =>
      { estOrdinatioRationis := petrusViator = paulusViator
        adBonumCommune       := omega0Ontologia.habetPotentiamPass .deusActusPurus
        aCuraCommunitatis    := paulusViator.ecclesialBonds.jurisdiction = true
        promulgatio          := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
        praecipit            := fun _ => omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCompositaRationalis }
  | _ =>
      { estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
        adBonumCommune       := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
        aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
        promulgatio          := petrusViator ∈ Ω₀.agents
        praecipit            := fun _ => ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true }

private def baseState : I_II_Q90_Q91_Q94State where
  ip := defaultIP
  modalis := baseModalis
  lexOf := baseLexOf
  estLexSimpliciter := fun s => s ≠ .lexFomitis
  lexQualificata :=
    { simpliciter := fun s => s = .lexAeterna
      secundumQuid := fun m s =>
        (m = .essentialiterRegulans ∧ s = .lexAeterna) ∨
        (m = .participativeRegulata ∧ s = .lexNaturalis) ∨
        (m = .poenaliterInFomite ∧ s = .lexFomitis) }
  disputatioEdge := baseDisputatioEdge
  estRegulaEtMensura := fun s => s ≠ .lexFomitis
  movetAdAgendum := fun s => s ≠ .lexFomitis
  estPertinensAdRationem := fun s => s ≠ .lexFomitis
  estImperiumFormaliterRationis := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  voluntasPraesupponiturInImperio := petrusViator.graceAndHabits.acquiredJustice = true
  ordinatAdUltimumFinemBeatitudo := fun s => s ≠ .lexFomitis
  adBonumPrivatumTantum := fun s => s = .lexFomitis
  beatitudoImplBonumCommune := Ω₀.agents.length > 1
  legislatorHabetCuramCommunitatis := fun s => s ≠ .lexFomitis
  legislatorHabetVimCoactivam := fun s => s ≠ .lexFomitis
  personaPrivataPotestMonere := paulusViator ∈ Ω₀.agents
  personaPrivataPotestCondereLegem := paulusViator.ecclesialBonds.jurisdiction = true
  habetVimObligandi := fun s => s ≠ .lexFomitis
  estPromulgataNaturaliter := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  estPromulgataInScriptura := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  estRatioGubernationisDivinae := fun s => s = .lexAeterna
  estAbAeterno := fun s => s = .lexAeterna
  gubernatUniversum := fun s => s = .lexAeterna
  lexNaturalisParticipatAeternam := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  creaturaRationalisHabetInclinationemNaturalem :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  lexHumanaDerivatExNaturali := fun d => d = .conclusioExPrincipiis ∨ d = .determinatio
  estLexHumanaLegitima := petrusViator.ecclesialBonds.jurisdiction = true
  causaNecessitatisDivinae := fun _ => (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  estLexVetusImperfecta := paulusViator.graceAndHabits.sanctifyingGrace = false
  estLexNovaPerfecta := (stepGratia paulusViator).graceAndHabits.charity = true
  lexVetusImperfectaRespectuNovae := petrusViator ≠ paulusViator
  unitasDivinaeLegis :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun m s =>
        s = .lexDivina ∧
        (m = .unitasFinisUltimi ∨ m = .pluralitasStatusImperfectiEtPerfecti) }
  fomesEstPoenaIustitiaeDivinae := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  estHabitusLegisNaturalis :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun m s => s = .lexNaturalis ∧ m = .habitualiter }
  primumPraeceptumInSynderesi := petrusViator.graceAndHabits.synderesis = true
  lexNaturalisDistinctaASynderesi := omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens
  perSeNotumPrimumPraeceptum :=
    ⟨∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true,
     omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis⟩
  bonumFaciendumMalumVitandum := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  praeceptumExInclinatione := fun _ => omega0Ontologia.formaSubstantialis (.homo petrusViator)
  praecipiturOmnesVirtutes := fun r => r = .subRationeVirtuosi
  virtusSpecificeRequiritInquisitionem := petrusViator.graceAndHabits.acquiredJustice = true
  idemApudOmnes := fun g _ => g = .primumPraeceptum ∨ g = .principiumCommune
  utInPluribus := fun g _ => g = .conclusioPropria ∨ g = .praeceptumSecundarium
  mutabilis := fun g m =>
    (g = .principiumCommune ∧ m = .perAdditionem) ∨
    (g = .conclusioPropria ∧ m = .perAdditionem) ∨
    (g = .praeceptumSecundarium ∧ m = .perSubtractionem)
  utInPaucioribusMutabilis := fun g => g = .praeceptumSecundarium
  deleriPotest := fun g a =>
    (g = .principiumCommune ∧ a = .inParticulariOperabili) ∨
    (g = .praeceptumSecundarium ∧ a = .inUniversali)
  hinderedByPassioVelHabitus := fun g a =>
    g = .principiumCommune ∧ a = .inParticulariOperabili

/-! ## Objection Mutants (`OBJ-*`) -/

/--
`OBJ_LexPertinetAdRationemPrivatam` (`ST I-II, q. 90, a. 3, obj. 2–3`):
Asserts that private reason / a private person can enact law *simpliciter*.
-/
def OBJ_LexPertinetAdRationemPrivatam (M : I_II_Q90_Q91_Q94State) : Prop :=
  M.personaPrivataPotestCondereLegem

theorem OBJ_LexPertinetAdRationemPrivatam_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_LexPertinetAdRationemPrivatam M := by
  intro M hB hMut
  exact (thm_I_II_q90_a3 M hB).2.2.1 hMut

theorem OBJ_LexPertinetAdRationemPrivatam_counterfeit_sat :
    ∃ M_counter, OBJ_LexPertinetAdRationemPrivatam M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q90_Q91_Q94State :=
    { baseState with personaPrivataPotestCondereLegem := petrusViator.ecclesialBonds.jurisdiction = true }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact OBJ_LexPertinetAdRationemPrivatam_refuted M_counter hB rfl

/--
`OBJ_LexNaturalisEstHabitusSimpliciter` (`ST I-II, q. 94, a. 1, obj. 1–3`):
Collapses the *distinguo* between *simpliciter* and *habitualiter*, asserting that
natural law is a `habitus` *simpliciter*.
-/
def OBJ_LexNaturalisEstHabitusSimpliciter (M : I_II_Q90_Q91_Q94State) : Prop :=
  M.estHabitusLegisNaturalis.simpliciter .lexNaturalis

theorem OBJ_LexNaturalisEstHabitusSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_LexNaturalisEstHabitusSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q94_a1 M hB).1 hMut

theorem OBJ_LexNaturalisEstHabitusSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_LexNaturalisEstHabitusSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q90_Q91_Q94State :=
    { baseState with
      estHabitusLegisNaturalis :=
        { baseState.estHabitusLegisNaturalis with simpliciter := fun s => s = .lexNaturalis } }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact OBJ_LexNaturalisEstHabitusSimpliciter_refuted M_counter hB rfl

/--
`OBJ_LexNaturalisMutabilisPerSubtractionemPrimorum` (`ST I-II, q. 94, a. 5, obj. 1–2`):
Asserts that the common first principles of natural law can be altered by subtraction.
-/
def OBJ_LexNaturalisMutabilisPerSubtractionemPrimorum (M : I_II_Q90_Q91_Q94State) : Prop :=
  M.mutabilis .principiumCommune .perSubtractionem

theorem OBJ_LexNaturalisMutabilisPerSubtractionemPrimorum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_LexNaturalisMutabilisPerSubtractionemPrimorum M := by
  intro M hB hMut
  exact (thm_I_II_q94_a5 M hB).2.2.1 hMut

theorem OBJ_LexNaturalisMutabilisPerSubtractionemPrimorum_counterfeit_sat :
    ∃ M_counter, OBJ_LexNaturalisMutabilisPerSubtractionemPrimorum M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q90_Q91_Q94State :=
    { baseState with
      mutabilis := fun g m =>
        (g = .principiumCommune ∧ m = .perSubtractionem) ∨ baseState.mutabilis g m }
  have hMut : OBJ_LexNaturalisMutabilisPerSubtractionemPrimorum M_counter := Or.inl ⟨rfl, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_LexNaturalisMutabilisPerSubtractionemPrimorum_refuted M_counter hB hMut

/--
`OBJ_LexFomitisEstLexSimpliciter` (`ST I-II, q. 91, a. 6, obj. 1–3`):
Treats the penal inclination of the *fomes* of sin as genuine law *simpliciter*.
-/
def OBJ_LexFomitisEstLexSimpliciter (M : I_II_Q90_Q91_Q94State) : Prop :=
  M.estLexSimpliciter .lexFomitis

theorem OBJ_LexFomitisEstLexSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_LexFomitisEstLexSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q91_a6 M hB).1 hMut

theorem OBJ_LexFomitisEstLexSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_LexFomitisEstLexSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q90_Q91_Q94State :=
    { baseState with
      estLexSimpliciter := fun _ =>
        omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact OBJ_LexFomitisEstLexSimpliciter_refuted M_counter hB rfl

/-! ## Historical Counter-Position Mutants (`MUT-*`) -/

/--
`MUT_VoluntaristPositivism` (Ockhamist/Hobbesian legal voluntarism and positivism):
Denies that command in law belongs formally to reason (`estImperiumFormaliterRationis`)
and denies that human law is an ordinance of reason (`estOrdinatioRationis`).
-/
def MUT_VoluntaristPositivism (M : I_II_Q90_Q91_Q94State) : Prop :=
  ¬ M.estImperiumFormaliterRationis ∧
  ¬ (M.lexOf .lexHumana).estOrdinatioRationis

theorem MUT_VoluntaristPositivism_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_VoluntaristPositivism M := by
  intro M hB hMut
  exact hMut.1 (thm_I_II_q90_a1 M hB).2.2.2.1

theorem MUT_VoluntaristPositivism_counterfeit_sat :
    ∃ M_counter, MUT_VoluntaristPositivism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q90_Q91_Q94State :=
    { baseState with
      estImperiumFormaliterRationis := petrusViator = paulusViator
      lexOf := fun s =>
        match s with
        | .lexHumana =>
            { baseLexOf .lexHumana with
              estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator) }
        | s'         => baseLexOf s' }
  have hMut : MUT_VoluntaristPositivism M_counter :=
    ⟨omega0_non_trivial_agents, fun h => EntitasUniversi.noConfusion h⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_VoluntaristPositivism_refuted M_counter hB hMut

/--
`MUT_PelagianAutonomyWithoutLexDivina` (Pelagian / pure-naturalist autonomy):
Rejects the supernatural-end bridge (`IP-205`) and denies that `LexDivina` is
necessary *ex suppositione* for human salvation.
-/
def MUT_PelagianAutonomyWithoutLexDivina (M : I_II_Q90_Q91_Q94State) : Prop :=
  ¬ M.ip.ip_205_supernatural_end_and_salvation_history ∧
  ¬ M.modalis.necessariumExSuppositione (estLexVera (M.lexOf .lexDivina))

theorem MUT_PelagianAutonomyWithoutLexDivina_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_PelagianAutonomyWithoutLexDivina M := by
  intro M hB hMut
  exact hMut.1 hB.1.2.2.2.2

theorem MUT_PelagianAutonomyWithoutLexDivina_counterfeit_sat :
    ∃ M_counter, MUT_PelagianAutonomyWithoutLexDivina M_counter ∧ ¬ RespondeoBody M_counter := by
  let modalisNoSupp : OrdoModalis :=
    { omega0OrdoModalis with
      necessariumExSuppositione := fun p => p ∧ petrusViator = paulusViator
      abs_impl_supp             := fun _ h => False.elim h
      supp_impl_poss            := fun _ ⟨hp, _⟩ => hp }
  let M_counter : I_II_Q90_Q91_Q94State :=
    { baseState with
      ip := { defaultIP with ip_205_supernatural_end_and_salvation_history := petrusViator = paulusViator }
      modalis := modalisNoSupp }
  have hMut : MUT_PelagianAutonomyWithoutLexDivina M_counter :=
    ⟨omega0_non_trivial_agents, fun ⟨_, hEq⟩ => omega0_non_trivial_agents hEq⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_PelagianAutonomyWithoutLexDivina_refuted M_counter hB hMut

/--
`MUT_MoralRelativismUniversalErasure` (Radical moral relativism / historicism):
Claims that even the common first principles of natural law can be blotted out
from the human heart in universal and are not identical for all in rectitude.
-/
def MUT_MoralRelativismUniversalErasure (M : I_II_Q90_Q91_Q94State) : Prop :=
  M.deleriPotest .principiumCommune .inUniversali ∧
  ¬ M.idemApudOmnes .principiumCommune .secundumRectitudinem

theorem MUT_MoralRelativismUniversalErasure_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_MoralRelativismUniversalErasure M := by
  intro M hB hMut
  exact (thm_I_II_q94_a6 M hB).1 hMut.1

theorem MUT_MoralRelativismUniversalErasure_counterfeit_sat :
    ∃ M_counter, MUT_MoralRelativismUniversalErasure M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q90_Q91_Q94State :=
    { baseState with
      deleriPotest := fun _ _ => (stepActus petrusViator false true).graceAndHabits.charity = false
      idemApudOmnes := fun _ _ => paulusViator.graceAndHabits.sanctifyingGrace = true }
  have hMut : MUT_MoralRelativismUniversalErasure M_counter :=
    ⟨rfl, fun h => Bool.noConfusion h⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_MoralRelativismUniversalErasure_refuted M_counter hB hMut

end FormalSumma.Mutants.I_II_Q90_Q91_Q94Mutants
