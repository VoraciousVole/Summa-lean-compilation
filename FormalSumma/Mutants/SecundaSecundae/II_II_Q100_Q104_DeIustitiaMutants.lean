import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q100_Q104_DeIustitia

/-!
@provenance st_id="II-II.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simonia", "Pietas", "Observantia", "Dulia", "Latria", "Obedientia", "Imperium", "Lex", "Ius", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant suite for II_II_Q100_Q104_DeIustitia: six distinct objection and historical counter-position mutants (simony, piety, dulia/latria collapse, unlimited obedience, fideist exemption from secular law, and Disputatio bijective collapse), each dual-proven refuted by RespondeoBody and counterfeit-satisfiable."
-/

namespace FormalSumma.Mutants.II_II_Q100_Q104_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Adjudicated.II_II_Q100_Q104_DeIustitia

/-! ### Mutant 1: Simony Restricted Exclusively to `Munus a Manu` (`II-II.q100.a5`) -/

/-- Objection mutant restricting simony solely to monetary bribes (`munus a manu`) and excusing `munus a lingua` and `munus ab obsequio`. -/
def OBJ_Simonia_MunusAManuOnly (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.solumMunusAManuFacitSimoniacum ∧ ¬ M.munusALinguaEtAbObsequioFaciuntSimoniacum

theorem OBJ_Simonia_MunusAManuOnly_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Simonia_MunusAManuOnly M := by
  intro M hB hMut
  exact (thm_II_II_q100_a5 M hB).2.2.2.2.2 hMut.1

theorem OBJ_Simonia_MunusAManuOnly_counterfeit_sat :
    ∃ M_counter, OBJ_Simonia_MunusAManuOnly M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            solumMunusAManuFacitSimoniacum := petrusViator ≠ paulusViator
            munusALinguaEtAbObsequioFaciuntSimoniacum := petrusViator = paulusViator },
          ⟨by decide, by decide⟩, ?_⟩
  intro hB
  exact (thm_II_II_q100_a5 _ hB).2.2.2.2.2 (by decide)

/-! ### Mutant 2: Piety and Religion Always Incompatible (`II-II.q101.a4`, `q101.a2`) -/

/-- Counter-position claiming piety and divine religion are always incompatible and piety never obliges parental support. -/
def MUT_Pietas_IncompatibilisCumReligione (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.pietasEtReligioSemperIncompatibiles ∧ M.pietasNumquamObligatAdSubventionemParentum

theorem MUT_Pietas_IncompatibilisCumReligione_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Pietas_IncompatibilisCumReligione M := by
  intro M hB hMut
  exact (thm_II_II_q101_a4 M hB).2.2.2.2.1 hMut.1

theorem MUT_Pietas_IncompatibilisCumReligione_counterfeit_sat :
    ∃ M_counter, MUT_Pietas_IncompatibilisCumReligione M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            pietasEtReligioSemperIncompatibiles := petrusViator ≠ paulusViator
            pietasNumquamObligatAdSubventionemParentum := Ω₀.agents.length = 2 },
          ⟨by decide, by decide⟩, ?_⟩
  intro hB
  exact (thm_II_II_q101_a4 _ hB).2.2.2.2.1 (by decide)

/-! ### Mutant 3: Univocal Collapse of `Dulia` into `Latria` (`II-II.q103.a3`) -/

/-- Historical counter-position collapsing `dulia` and `latria` onto the same formal ratio of lordship. -/
def MUT_Dulia_LatriaCollapse (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.duliaEtLatriaHabentEandemRationemDominii ∧ ¬ M.duliaEstVirtusSpecialisDistinctaALatria

theorem MUT_Dulia_LatriaCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Dulia_LatriaCollapse M := by
  intro M hB hMut
  exact (thm_II_II_q103_a3 M hB).2.2.2.1 hMut.1

theorem MUT_Dulia_LatriaCollapse_counterfeit_sat :
    ∃ M_counter, MUT_Dulia_LatriaCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            duliaEtLatriaHabentEandemRationemDominii :=
              omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
            duliaEstVirtusSpecialisDistinctaALatria :=
              omega0Ontologia.gradus (.homo petrusViator) = .actusPurusDeus },
          ⟨rfl, by simp [omega0Ontologia, gradusOf]⟩, ?_⟩
  intro hB
  exact (thm_II_II_q103_a3 _ hB).2.2.2.1 rfl

/-! ### Mutant 4: Unlimited Obedience to Human Superiors (`II-II.q104.a5`) -/

/-- Objection mutant asserting subjects must obey human superiors unconditionally in all matters without sphere limits. -/
def OBJ_Obedientia_UnlimitedHumanPrelates (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.subditiTenenturObedirePraelatisInOmnibusSineLimite ∧
  M.qualObedientiaPraelatis.simpliciter .praeceptumSuperiorisHumani

theorem OBJ_Obedientia_UnlimitedHumanPrelates_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Obedientia_UnlimitedHumanPrelates M := by
  intro M hB hMut
  exact (thm_II_II_q104_a5 M hB).2.2.2.2.2.1 hMut.1

theorem OBJ_Obedientia_UnlimitedHumanPrelates_counterfeit_sat :
    ∃ M_counter, OBJ_Obedientia_UnlimitedHumanPrelates M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            subditiTenenturObedirePraelatisInOmnibusSineLimite := petrusViator ≠ paulusViator
            qualObedientiaPraelatis := {
              canonicalWitness.qualObedientiaPraelatis with
              simpliciter := fun _ => petrusViator ≠ paulusViator
            } },
          ⟨by decide, by decide⟩, ?_⟩
  intro hB
  exact (thm_II_II_q104_a5 _ hB).2.2.2.2.2.1 (by decide)

/-! ### Mutant 5: Faith Excuses Christians from Secular Obedience (`II-II.q104.a6`) -/

/-- Objection mutant claiming Christian faith abolishes the natural order of justice and excuses believers from obeying secular powers. -/
def OBJ_Obedientia_FidesExcusatSaeculari (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.fidesExcusatFidelesAbObedientiaSaeculari ∧ ¬ M.fidesChristiNonTollitOrdinemIustitiae

theorem OBJ_Obedientia_FidesExcusatSaeculari_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Obedientia_FidesExcusatSaeculari M := by
  intro M hB hMut
  exact (thm_II_II_q104_a6 M hB).2.2.2.1 hMut.1

theorem OBJ_Obedientia_FidesExcusatSaeculari_counterfeit_sat :
    ∃ M_counter, OBJ_Obedientia_FidesExcusatSaeculari M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            fidesExcusatFidelesAbObedientiaSaeculari := petrusViator ∈ Ω₀.agents
            fidesChristiNonTollitOrdinemIustitiae := petrusViator = paulusViator },
          ⟨by decide, by decide⟩, ?_⟩
  intro hB
  exact (thm_II_II_q104_a6 _ hB).2.2.2.1 (by decide)

/-! ### Mutant 6: Bijective Collapse of Non-Bijective `Disputatio` (`II-II.q104.a5`) -/

/-- Topology mutant erroneously classifying `II-II.q104.a5` (`RES_2 -> OBJ_1, OBJ_2, OBJ_3`) as a bijective article. -/
def OBJ_Disputatio_Q104A5_BijectiveCollapse (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q104_a5

theorem OBJ_Disputatio_Q104A5_BijectiveCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Disputatio_Q104A5_BijectiveCollapse M := by
  intro M hB hMut
  exact hMut (disputatio_II_II_q104_a5_non_bijective M hB).1

theorem OBJ_Disputatio_Q104A5_BijectiveCollapse_counterfeit_sat :
    ∃ M_counter, OBJ_Disputatio_Q104A5_BijectiveCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ canonicalWitness with
            estArticulusNonBijectivus := fun aid => aid = id_II_II_q101_a2 },
          ?_, ?_⟩
  · intro hEq
    exact absurd hEq (by decide)
  · intro hB
    have hNB := (disputatio_II_II_q104_a5_non_bijective _ hB).1
    exact absurd hNB (by decide)

end FormalSumma.Mutants.II_II_Q100_Q104_DeIustitiaMutants
