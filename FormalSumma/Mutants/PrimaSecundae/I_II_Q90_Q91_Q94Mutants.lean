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
private def baseModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

private def baseLexOf : SpeciesLegis → Lex Unit
  | .lexFomitis =>
      { estOrdinatioRationis := False
        adBonumCommune       := False
        aCuraCommunitatis    := False
        promulgatio          := False
        praecipit            := fun _ => False }
  | _ =>
      { estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
        adBonumCommune       := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
        aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
        promulgatio          := petrusViator ∈ Ω₀.agents
        praecipit            := fun _ => True }

private def baseState : I_II_Q90_Q91_Q94State where
  ip := defaultIP
  modalis := baseModalis
  lexOf := baseLexOf
  estLexSimpliciter := fun s => s ≠ .lexFomitis
  lexQualificata :=
    { simpliciter := fun s => s = .lexAeterna
      secundumQuid := fun m s =>
        match m, s with
        | .essentialiterRegulans, .lexAeterna   => True
        | .participativeRegulata, .lexNaturalis => True
        | .poenaliterInFomite,    .lexFomitis   => True
        | _, _                                  => False }
  disputatioEdge := fun _ _ _ _ => True
  estRegulaEtMensura := fun s => s ≠ .lexFomitis
  movetAdAgendum := fun s => s ≠ .lexFomitis
  estPertinensAdRationem := fun s => s ≠ .lexFomitis
  estImperiumFormaliterRationis := True
  voluntasPraesupponiturInImperio := True
  ordinatAdUltimumFinemBeatitudo := fun s => s ≠ .lexFomitis
  adBonumPrivatumTantum := fun s => s = .lexFomitis
  beatitudoImplBonumCommune := True
  legislatorHabetCuramCommunitatis := fun s => s ≠ .lexFomitis
  legislatorHabetVimCoactivam := fun s => s ≠ .lexFomitis
  personaPrivataPotestMonere := True
  personaPrivataPotestCondereLegem := False
  habetVimObligandi := fun s => s ≠ .lexFomitis
  estPromulgataNaturaliter := True
  estPromulgataInScriptura := True
  estRatioGubernationisDivinae := fun s => s = .lexAeterna
  estAbAeterno := fun s => s = .lexAeterna
  gubernatUniversum := fun s => s = .lexAeterna
  lexNaturalisParticipatAeternam := True
  creaturaRationalisHabetInclinationemNaturalem := True
  lexHumanaDerivatExNaturali := fun d => d = .conclusioExPrincipiis ∨ d = .determinatio
  estLexHumanaLegitima := True
  causaNecessitatisDivinae := fun _ => True
  estLexVetusImperfecta := True
  estLexNovaPerfecta := True
  lexVetusImperfectaRespectuNovae := True
  unitasDivinaeLegis :=
    { simpliciter := fun _ => False
      secundumQuid := fun m s =>
        s = .lexDivina ∧
        (m = .unitasFinisUltimi ∨ m = .pluralitasStatusImperfectiEtPerfecti) }
  fomesEstPoenaIustitiaeDivinae := True
  estHabitusLegisNaturalis :=
    { simpliciter := fun _ => False
      secundumQuid := fun m s => s = .lexNaturalis ∧ m = .habitualiter }
  primumPraeceptumInSynderesi := True
  lexNaturalisDistinctaASynderesi := True
  perSeNotumPrimumPraeceptum := ⟨True, True⟩
  bonumFaciendumMalumVitandum := True
  praeceptumExInclinatione := fun _ => True
  praecipiturOmnesVirtutes := fun r => r = .subRationeVirtuosi
  virtusSpecificeRequiritInquisitionem := True
  idemApudOmnes := fun g _ => g = .primumPraeceptum ∨ g = .principiumCommune
  utInPluribus := fun g _ => g = .conclusioPropria ∨ g = .praeceptumSecundarium
  mutabilis := fun g m =>
    match g, m with
    | .principiumCommune,     .perAdditionem    => True
    | .conclusioPropria,      .perAdditionem    => True
    | .praeceptumSecundarium, .perSubtractionem => True
    | _, _                                      => False
  utInPaucioribusMutabilis := fun g => g = .praeceptumSecundarium
  deleriPotest := fun g a =>
    match g, a with
    | .principiumCommune,     .inParticulariOperabili => True
    | .praeceptumSecundarium, .inUniversali           => True
    | _, _                                            => False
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
    { baseState with personaPrivataPotestCondereLegem := True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact OBJ_LexPertinetAdRationemPrivatam_refuted M_counter hB trivial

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
        match g, m with
        | .principiumCommune, .perSubtractionem => True
        | g', m' => baseState.mutabilis g' m' }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact OBJ_LexNaturalisMutabilisPerSubtractionemPrimorum_refuted M_counter hB trivial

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
    { baseState with estLexSimpliciter := fun _ => True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact OBJ_LexFomitisEstLexSimpliciter_refuted M_counter hB trivial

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
      estImperiumFormaliterRationis := False
      lexOf := fun s =>
        match s with
        | .lexHumana => { baseLexOf .lexHumana with estOrdinatioRationis := False }
        | s'         => baseLexOf s' }
  have hMut : MUT_VoluntaristPositivism M_counter := ⟨id, id⟩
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
    { necessariumAbsolute       := fun _ => False
      necessariumExSuppositione := fun _ => False
      conveniens                := fun p => p
      possibile                 := fun p => p
      abs_impl_supp             := fun _ h => False.elim h
      supp_impl_poss            := fun _ h => False.elim h
      conv_impl_poss            := fun _ h => h }
  let M_counter : I_II_Q90_Q91_Q94State :=
    { baseState with
      ip := { defaultIP with ip_205_supernatural_end_and_salvation_history := False }
      modalis := modalisNoSupp }
  have hMut : MUT_PelagianAutonomyWithoutLexDivina M_counter := ⟨id, id⟩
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
      deleriPotest := fun _ _ => True
      idemApudOmnes := fun _ _ => False }
  have hMut : MUT_MoralRelativismUniversalErasure M_counter := ⟨trivial, id⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_MoralRelativismUniversalErasure_refuted M_counter hB hMut

end FormalSumma.Mutants.I_II_Q90_Q91_Q94Mutants
