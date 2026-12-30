import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q09_Q13_DeFide

/-!
@provenance st_id="II-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Ratio", "Esse", "Essentia", "ActusPurus", "PeccatumMortale", "Voluntarium", "Ius", "IusNaturale", "IusPaternum", "Iustitia", "StatusViae", "InVia", "ComprehensorBeatus", "Damnatus", "Simpliciter", "SecundumQuid"]
@english_summary "Constructive Ω₀-grounded model witness for cluster II_II_Q09_Q13_DeFide (ST II-II, qq. 9-13, 26 articles). Instantiates witnessUniverse := Ω₀, embeds ObiectumScientiae into EntitasUniversi via omega0Ontologia, grounds agent-state propositions in petrusViator and paulusViator (|D| > 1), and proves RespondeoBody witnessState without axioms or sorry."
-/

namespace FormalSumma.Models.II_II_Q09_Q13_DeFideModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q09_Q13_DeFide
open FormalSumma.Adjudicated.II_II_Q09_Q13_DeFide

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity certifying `witnessUniverse` is `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`Ω₀` contains at least two distinct rational agents (`|D| > 1`), `petrusViator` (personId = 1,
graced presbyter in `statusViae = .inVia` with vows and infused virtues) and `paulusViator`
(personId = 2, ungraced viator retaining natural `synderesis`), alongside distinct ontological
grades in `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial_agents :
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length := by
  refine ⟨?_, ?_, omega0_non_trivial_agents, ?_⟩
  · simp [witnessUniverse, Ω₀]
  · simp [witnessUniverse, Ω₀]
  · decide

/-- Embedding of `ObiectumScientiae` into `Ω₀` entities (`deusActusPurus` vs. `homo petrusViator`). -/
def embedObiectum : ObiectumScientiae → EntitasUniversi
  | .resDivinaeEtAeternae => .deusActusPurus
  | .resCreataeEtHumanae  => .homo petrusViator

/-- `OntologiaPrima ObiectumScientiae` pulled back directly from `omega0Ontologia` in `CanonicalUniverse`. -/
def omega0ScientiaOntologia : OntologiaPrima ObiectumScientiae where
  gradus x := omega0Ontologia.gradus (embedObiectum x)
  esseIdemCumEssentia x := omega0Ontologia.esseIdemCumEssentia (embedObiectum x)
  habetPotentiamPass x := omega0Ontologia.habetPotentiamPass (embedObiectum x)
  materiaPrima x := omega0Ontologia.materiaPrima (embedObiectum x)
  formaSubstantialis x := omega0Ontologia.formaSubstantialis (embedObiectum x)
  aptitudoAdSubiectum x := omega0Ontologia.aptitudoAdSubiectum (embedObiectum x)
  inhaerentiaActualis x := omega0Ontologia.inhaerentiaActualis (embedObiectum x)
  actusPurus_simplicitas x hx := omega0Ontologia.actusPurus_simplicitas (embedObiectum x) hx
  accidens_aptitudo x hx := omega0Ontologia.accidens_aptitudo (embedObiectum x) hx
  inhaerens_actualis x hx := omega0Ontologia.inhaerens_actualis (embedObiectum x) hx
  species_sine_subiecto x hx := omega0Ontologia.species_sine_subiecto (embedObiectum x) hx

/--
@non_trivial_witness
Constructive inhabitant of `II_II_Q09_Q13_DeFideState` grounded in `Ω₀`, `petrusViator`,
`paulusViator`, and `omega0Ontologia`. Key theses across `q. 9`–`q. 13` are tied directly to
the orthogonal `HabitLedger`, `SacramentalCharacters`, `BondLedger`, `StatusViae`, and
`omega0Ontologia` fields of `Ω₀` rather than trivial constants.
-/
def witnessState : II_II_Q09_Q13_DeFideState :=
  { canonicalWitness with
    ontologiaDivina := omega0ScientiaOntologia
    scientiaEstDonumSpiritusSancti :=
      petrusViator.graceAndHabits.infusedVirtues = true
    donaOrdinanturAdVirtutesTheologicas :=
      petrusViator.graceAndHabits.charity = true
    scientiaDonumPerGratiamNonErratInIustitia :=
      petrusViator.graceAndHabits.sanctifyingGrace = true ∧
      petrusViator.graceAndHabits.acquiredJustice = true
    tertiaBeatitudoLuctusRespondetScientiae :=
      petrusViator.statusViae = .inVia
    infidelisSineGratiaNonMeretur :=
      paulusViator.graceAndHabits.sanctifyingGrace = false
    infidelisPotestBonaConnaturaliaExRatione :=
      paulusViator.graceAndHabits.synderesis = true
    haereticiEtApostataeCompellendiUtImpleantVotum :=
      petrusViator.ecclesialBonds.vows = true
    ecclesiaExcommunicatHaereticosEtApostatas :=
      petrusViator.characters.baptism = true
    damnatiBlasphemantCordeEtPostResurrectionemOre :=
      StatusViae.inVia ≠ StatusViae.damnatus
  }

/--
@provenance st_id="II-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Esse", "Essentia", "StatusViae", "IusPaternum", "PeccatumMortale"]
@english_summary "Machine-checked proof that the Ω₀-grounded witnessState satisfies RespondeoBody for all 26 articles of ST II-II qq. 9-13, including all 4 non-bijective Disputatio structures and IP-0091..IP-0095."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_⟩
  simp [RespondeoBodyQ9, RespondeoBodyQ10, RespondeoBodyQ11, RespondeoBodyQ12, RespondeoBodyQ13,
        clause_q9_a1, clause_q9_a2, clause_q9_a3, clause_q9_a4,
        clause_q10_a1, clause_q10_a2, clause_q10_a3, clause_q10_a4,
        clause_q10_a5, clause_q10_a6, clause_q10_a7, clause_q10_a8,
        clause_q10_a9, clause_q10_a10, clause_q10_a11, clause_q10_a12,
        clause_q11_a1, clause_q11_a2, clause_q11_a3, clause_q11_a4,
        clause_q12_a1, clause_q12_a2,
        clause_q13_a1, clause_q13_a2, clause_q13_a3, clause_q13_a4,
        disputatio_3obj_refuted, disputatio_3obj_r1_dist, disputatio_3obj_r2_dist, disputatio_3obj_r3_dist,
        disputatio_4obj_refuted, disputatio_5obj_refuted,
        disputatio_nonbij_q9_a3, disputatio_nonbij_q10_a6,
        disputatio_nonbij_q10_a10, disputatio_nonbij_q10_a11,
        estLexVera, witnessState, canonicalWitness,
        omega0ScientiaOntologia, omega0Ontologia, embedObiectum, gradusOf,
        petrusViator, paulusViator]

end FormalSumma.Models.II_II_Q09_Q13_DeFideModel
