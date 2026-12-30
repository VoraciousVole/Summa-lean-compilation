import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q68_Q70_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "Motus", "Ratio", "Beatitudo", "ActusSecundus", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant verification suite for I_II_Q68_Q70_DeHabitibusEtVirtutibus (ST I-II, qq. 68-70), proving both refutation under RespondeoBody and counterfeit satisfiability for six objection and historical counter-position mutants."
-/

namespace FormalSumma.Mutants.I_II_Q68_Q70_DeHabitibusEtVirtutibusMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q68_Q70_DeHabitibusEtVirtutibus
open FormalSumma.Adjudicated.I_II_Q68_Q70_DeHabitibusEtVirtutibus

/-- Local baseline state grounded in `Ω₀` used to construct counterfeit models independently of the Model module. -/
def counterfeitBase : I_II_Q68_Q70_DeHabitibusEtVirtutibusState where
  ip := defaultIP
  disputatioEdge := fun _ _ _ _ => petrusViator ≠ paulusViator
  donaDifferuntAVirtutibus := petrusViator.graceAndHabits.infusedVirtues = true
  principiumMotivusDistinguitHabitum := fun _ => paulusViator.graceAndHabits.synderesis = true
  donaNecessariaAdSalutem := petrusViator.graceAndHabits.sanctifyingGrace = true
  ratioHumanaImperfecteMovetAdFinemSupernaturalem := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  donaSuntHabitusPermanentes := petrusViator.graceAndHabits.infusedVirtues = true
  donaPerficiuntAdPrompteObediendumSpiritui := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  septemDonaExhaustivePerficiuntPotentias := fun _ => petrusViator.graceAndHabits.infusedVirtues = true
  enumeratioSeptemDonorumConveniens := Ω₀.agents.length = 2
  donaSuntConnexaInCaritate := petrusViator.graceAndHabits.charity = true
  habitusConnexiPerPrincipiumRegulans := (stepGratia paulusViator).graceAndHabits.charity = true
  donaInPatriaManent := fun s m =>
    s = .comprehensorBeatus ∧ m = .secundumEssentiamFormalem
  donaEssentiaViaEtPatria := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  dignitasDonorumCognitivaSupraAppetitivam := {
    simpliciter := fun _ => petrusViator.graceAndHabits.synderesis = true
    secundumQuid := fun r _ => r = .simpliciterPerComparationemAdActus
  }
  ordoIsaiaeSecundumDignitatemConveniens := Ω₀.eucharistia = true
  sapientiaSupremumInterDona := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  virtutesSupraDona := {
    simpliciter := fun _ => paulusViator.graceAndHabits.charity = true
    secundumQuid := fun g _ => g = .virtusTheologica
  }
  donaPraeferunturMoralibusEtIntellectualibus := petrusViator.graceAndHabits.acquiredJustice = true
  beatitudinesSuntActusNonHabitus := petrusViator.graceAndHabits.infusedVirtues = true
  beatitudinesDistinguunturAVirtutibusEtDonis := petrusViator ≠ paulusViator
  praemiaPertinentAdHancVitam := {
    simpliciter := fun _ => petrusViator.statusViae = .comprehensorBeatus
    secundumQuid := fun g _ => g = .inchoativeInVia
  }
  praemiaConsummataInPatria := (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  enumeratioBeatitudinumConveniens := Ω₀.agents.length > 1
  beatitudinesSecundumTriplicemVitam := fun _ => petrusViator.statusViae = .inVia
  octavaBeatitudoConfirmatSeptem := (stepMors paulusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  praemiaBeatitudinumConvenienterAssignantur := petrusViator.graceAndHabits.sanctifyingGrace = true
  praemiaProportionataMeritisExIustitia := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  fructusSuntActusDelectabiles := (stepActus petrusViator true false).graceAndHabits.charity = true
  analogiaFructusSpiritualis := fun a => a = .analogiaProportionalitatis
  plusRequiriturAdBeatitudinemQuamAdFructum := petrusViator.characters.baptism = true
  omnisBeatitudoEstFructusNonEConverso := paulusViator.graceAndHabits.sanctifyingGrace = false
  duodecimFructusConvenienterEnumerantur := Ω₀.agents = [petrusViator, paulusViator]
  fructusOrdinantAnimamTripliciter := fun _ => petrusViator.graceAndHabits.charity = true
  contrarietasFructuumEtOperumCarnis := fun m => m = .inGenereSecundumPrincipium
  bonumExIntegraCausaMalumExDefectu := paulusViator.graceAndHabits.sanctifyingGrace = false

/--
Mutant 1 (`ST I-II, q. 68, a. 1, obj. 1-4`):
Denies that the Gifts differ from virtues (`¬ M.donaDifferuntAVirtutibus`).
-/
def OBJ_Q68_A1_DonaNonDifferuntAVirtutibus (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.donaDifferuntAVirtutibus

theorem OBJ_Q68_A1_DonaNonDifferuntAVirtutibus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q68_A1_DonaNonDifferuntAVirtutibus M := by
  intro M hB hMut
  exact hMut (thm_I_II_q68_a1 M hB).2.1

theorem OBJ_Q68_A1_DonaNonDifferuntAVirtutibus_counterfeit_sat :
    ∃ M_counter, OBJ_Q68_A1_DonaNonDifferuntAVirtutibus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q68_Q70_DeHabitibusEtVirtutibusState :=
    { counterfeitBase with donaDifferuntAVirtutibus := paulusViator.graceAndHabits.infusedVirtues = true }
  refine ⟨M_counter, ?_, ?_⟩
  · intro h
    cases h
  · intro hB
    exact OBJ_Q68_A1_DonaNonDifferuntAVirtutibus_refuted M_counter hB (by intro h; cases h)

/--
Mutant 2 (`ST I-II, q. 68, a. 6, obj. 1-3`):
Claims the Gifts do not remain in glory even as to their formal essence.
-/
def OBJ_Q68_A6_DonaCessantInPatria (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.donaInPatriaManent .comprehensorBeatus .secundumEssentiamFormalem

theorem OBJ_Q68_A6_DonaCessantInPatria_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q68_A6_DonaCessantInPatria M := by
  intro M hB hMut
  exact hMut (thm_I_II_q68_a6 M hB).2.1

theorem OBJ_Q68_A6_DonaCessantInPatria_counterfeit_sat :
    ∃ M_counter, OBJ_Q68_A6_DonaCessantInPatria M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q68_Q70_DeHabitibusEtVirtutibusState :=
    { counterfeitBase with donaInPatriaManent := fun s _ => s = .inVia }
  refine ⟨M_counter, ?_, ?_⟩
  · intro h
    cases h
  · intro hB
    exact OBJ_Q68_A6_DonaCessantInPatria_refuted M_counter hB (by intro h; cases h)

/--
Mutant 3 (`ST I-II, q. 68, a. 8`, non-bijective *Disputatio* counter-position):
Denies that theological virtues excel the Gifts (`¬ M.virtutesSupraDona.secundumQuid .virtusTheologica ()`).
-/
def MUT_Q68_A8_TheologicaeNonPraecelluntDonis (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.virtutesSupraDona.secundumQuid .virtusTheologica ()

theorem MUT_Q68_A8_TheologicaeNonPraecelluntDonis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q68_A8_TheologicaeNonPraecelluntDonis M := by
  intro M hB hMut
  exact hMut (thm_I_II_q68_a8 M hB).2.2.1

theorem MUT_Q68_A8_TheologicaeNonPraecelluntDonis_counterfeit_sat :
    ∃ M_counter, MUT_Q68_A8_TheologicaeNonPraecelluntDonis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q68_Q70_DeHabitibusEtVirtutibusState :=
    { counterfeitBase with
      virtutesSupraDona := {
        simpliciter := fun _ => False
        secundumQuid := fun g _ => g = .virtusMoralisEtIntellectualis
      } }
  refine ⟨M_counter, ?_, ?_⟩
  · intro h
    cases h
  · intro hB
    exact MUT_Q68_A8_TheologicaeNonPraecelluntDonis_refuted M_counter hB (by intro h; cases h)

/--
Mutant 4 (`ST I-II, q. 69, a. 1, obj. 1`):
Claims beatitudes are habits rather than acts (`¬ M.beatitudinesSuntActusNonHabitus`).
-/
def OBJ_Q69_A1_BeatitudinesSuntHabitus (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  ¬ M.beatitudinesSuntActusNonHabitus

theorem OBJ_Q69_A1_BeatitudinesSuntHabitus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q69_A1_BeatitudinesSuntHabitus M := by
  intro M hB hMut
  exact hMut (thm_I_II_q69_a1 M hB).1

theorem OBJ_Q69_A1_BeatitudinesSuntHabitus_counterfeit_sat :
    ∃ M_counter, OBJ_Q69_A1_BeatitudinesSuntHabitus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q68_Q70_DeHabitibusEtVirtutibusState :=
    { counterfeitBase with beatitudinesSuntActusNonHabitus := paulusViator.graceAndHabits.charity = true }
  refine ⟨M_counter, ?_, ?_⟩
  · intro h
    cases h
  · intro hB
    exact OBJ_Q69_A1_BeatitudinesSuntHabitus_refuted M_counter hB (by intro h; cases h)

/--
Mutant 5 (`ST I-II, q. 69, a. 2, obj. 1-3`):
Claims the rewards of the beatitudes belong *simpliciter* to this earthly life (`M.praemiaPertinentAdHancVitam.simpliciter ()`).
-/
def OBJ_Q69_A2_PraemiaSimpliciterInHacVita (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  M.praemiaPertinentAdHancVitam.simpliciter ()

theorem OBJ_Q69_A2_PraemiaSimpliciterInHacVita_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q69_A2_PraemiaSimpliciterInHacVita M := by
  intro M hB hMut
  exact (thm_I_II_q69_a2 M hB).1 hMut

theorem OBJ_Q69_A2_PraemiaSimpliciterInHacVita_counterfeit_sat :
    ∃ M_counter, OBJ_Q69_A2_PraemiaSimpliciterInHacVita M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q68_Q70_DeHabitibusEtVirtutibusState :=
    { counterfeitBase with
      praemiaPertinentAdHancVitam := {
        simpliciter := fun _ => petrusViator.statusViae = .inVia
        secundumQuid := fun g _ => g = .inchoativeInVia
      } }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact OBJ_Q69_A2_PraemiaSimpliciterInHacVita_refuted M_counter hB rfl

/--
Mutant 6 (`ST I-II, q. 70, a. 4, obj. 1-3`):
Claims a 1-to-1 numerical bijection *in specie* between fruits of the Spirit and works of the flesh.
-/
def OBJ_Q70_A4_ContrarietasInSpecieBijectiva (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  M.contrarietasFructuumEtOperumCarnis .inSpeciePerBijectionemNumericam

theorem OBJ_Q70_A4_ContrarietasInSpecieBijectiva_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q70_A4_ContrarietasInSpecieBijectiva M := by
  intro M hB hMut
  exact (thm_I_II_q70_a4 M hB).2.1 hMut

theorem OBJ_Q70_A4_ContrarietasInSpecieBijectiva_counterfeit_sat :
    ∃ M_counter, OBJ_Q70_A4_ContrarietasInSpecieBijectiva M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q68_Q70_DeHabitibusEtVirtutibusState :=
    { counterfeitBase with
      contrarietasFructuumEtOperumCarnis := fun m => m = .inSpeciePerBijectionemNumericam }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact OBJ_Q70_A4_ContrarietasInSpecieBijectiva_refuted M_counter hB rfl

end FormalSumma.Mutants.I_II_Q68_Q70_DeHabitibusEtVirtutibusMutants
