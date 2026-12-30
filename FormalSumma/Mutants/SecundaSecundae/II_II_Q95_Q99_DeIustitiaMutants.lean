import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q95_Q99_DeIustitia

/-!
@provenance st_id="II-II.q95.a5" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "TentatioDei", "Periurium", "Sacrilegium", "Simpliciter", "SecundumQuid", "MediumRei", "MediumRationis", "PeccatumMortale"]
@english_summary "Adversarial mutant suite for ST II-II qq. 95-99 (De Iustitia: divination, superstitious observances, tempting God, perjury, and sacrilege), proving both refutation under RespondeoBody and counterfeit satisfiability for six objection and historical counter-position mutants without importing the Model witness module."
-/
namespace FormalSumma.Mutants.II_II_Q95_Q99_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia

/--
@provenance st_id="II-II.q95.a5" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "CorpusCaeleste"]
@english_summary "Objection mutant (astral fatalism) claiming celestial bodies necessitate human free will."
-/
def OBJ_q95_a5_AstrologicalDeterminism (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.astraNecessitantVoluntatemHumanam ∧ ¬ M.corporaNonNecessitantLiberumArbitrium

theorem OBJ_q95_a5_AstrologicalDeterminism_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M →
      ¬ OBJ_q95_a5_AstrologicalDeterminism M := by
  intro M hB hMut
  exact (thm_II_II_q95_a5 M hB).2.2.2.2 hMut.1

theorem OBJ_q95_a5_AstrologicalDeterminism_counterfeit_sat :
    ∃ M_counter, OBJ_q95_a5_AstrologicalDeterminism M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q95_Q99_DeIustitiaState :=
    { canonicalWitness with
      astraNecessitantVoluntatemHumanam := True
      corporaNonNecessitantLiberumArbitrium := False }
  have hMut : OBJ_q95_a5_AstrologicalDeterminism M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q95_a5_AstrologicalDeterminism_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q96.a4" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacramentum", "Simpliciter", "SecundumQuid"]
@english_summary "Objection mutant claiming wearing sacred words at the neck with vain characters is lawful simpliciter."
-/
def OBJ_q96_a4_SacredAmuletsLawfulSimpliciter (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.suspensioVerborumCumCharacteribusVanisLicita ∧
  M.qualSuspensioVerborum.simpliciter .suspensioVerborumSacrorum

theorem OBJ_q96_a4_SacredAmuletsLawfulSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M →
      ¬ OBJ_q96_a4_SacredAmuletsLawfulSimpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q96_a4 M hB).2.2.2.1 hMut.1

theorem OBJ_q96_a4_SacredAmuletsLawfulSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q96_a4_SacredAmuletsLawfulSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q95_Q99_DeIustitiaState :=
    { canonicalWitness with
      suspensioVerborumCumCharacteribusVanisLicita := True
      qualSuspensioVerborum :=
        { canonicalWitness.qualSuspensioVerborum with
          simpliciter := fun x => x = .suspensioVerborumSacrorum } }
  have hMut : OBJ_q96_a4_SacredAmuletsLawfulSimpliciter M_counter := ⟨trivial, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q96_a4_SacredAmuletsLawfulSimpliciter_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q97.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["TentatioDei", "Superstitio", "PerSe"]
@english_summary "Historical counter-position mutant inverting comparative irreligion by claiming tempting God is always graver than superstition."
-/
def MUT_q97_a4_TemptingGodGraverThanSuperstition (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.tentatioDeiEstSemperGraviorSuperstitione ∧ ¬ M.superstitioPerSeGraviorTentationeDei

theorem MUT_q97_a4_TemptingGodGraverThanSuperstition_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M →
      ¬ MUT_q97_a4_TemptingGodGraverThanSuperstition M := by
  intro M hB hMut
  exact (thm_II_II_q97_a4 M hB).2.2.2 hMut.1

theorem MUT_q97_a4_TemptingGodGraverThanSuperstition_counterfeit_sat :
    ∃ M_counter, MUT_q97_a4_TemptingGodGraverThanSuperstition M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q95_Q99_DeIustitiaState :=
    { canonicalWitness with
      tentatioDeiEstSemperGraviorSuperstitione := True
      superstitioPerSeGraviorTentationeDei := False }
  have hMut : MUT_q97_a4_TemptingGodGraverThanSuperstition M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q97_a4_TemptingGodGraverThanSuperstition_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q98.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Periurium", "PeccatumMortale"]
@english_summary "Historical counter-position mutant claiming perjury in trivial or jocose matters is always venial rather than ex genere suo a mortal sin."
-/
def MUT_q98_a3_MinorPerjuryAlwaysVenial (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.periuriumInReLevisSemperVeniale ∧ ¬ M.periuriumExGenereSuoPeccatumMortale

theorem MUT_q98_a3_MinorPerjuryAlwaysVenial_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M →
      ¬ MUT_q98_a3_MinorPerjuryAlwaysVenial M := by
  intro M hB hMut
  exact (thm_II_II_q98_a3 M hB).2.2.2.1 hMut.1

theorem MUT_q98_a3_MinorPerjuryAlwaysVenial_counterfeit_sat :
    ∃ M_counter, MUT_q98_a3_MinorPerjuryAlwaysVenial M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q95_Q99_DeIustitiaState :=
    { canonicalWitness with
      periuriumInReLevisSemperVeniale := True
      periuriumExGenereSuoPeccatumMortale := False }
  have hMut : MUT_q98_a3_MinorPerjuryAlwaysVenial M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q98_a3_MinorPerjuryAlwaysVenial_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q99.a4" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacrilegium", "MediumRei", "MediumRationis"]
@english_summary "Objection mutant claiming pecuniary penalties for sacrilege are always unjust and replacing mediumRei with mediumRationis."
-/
def OBJ_q99_a4_PecuniaryFineAlwaysUnjust (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  M.poenaPecuniariaInSacrilegioSemperIniqua ∧ M.mediumPoenaeSacrilegii = .mediumRationis

theorem OBJ_q99_a4_PecuniaryFineAlwaysUnjust_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M →
      ¬ OBJ_q99_a4_PecuniaryFineAlwaysUnjust M := by
  intro M hB hMut
  exact (thm_II_II_q99_a4 M hB).2.2.2.1 hMut.1

theorem OBJ_q99_a4_PecuniaryFineAlwaysUnjust_counterfeit_sat :
    ∃ M_counter, OBJ_q99_a4_PecuniaryFineAlwaysUnjust M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q95_Q99_DeIustitiaState :=
    { canonicalWitness with
      poenaPecuniariaInSacrilegioSemperIniqua := True
      mediumPoenaeSacrilegii := .mediumRationis }
  have hMut : OBJ_q99_a4_PecuniaryFineAlwaysUnjust M_counter := ⟨trivial, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q99_a4_PecuniaryFineAlwaysUnjust_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q95.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio"]
@english_summary "Structural Disputatio mutant collapsing the non-bijective resolution graph of II-II.q95.a6 (3 OBJ, 0 RES) into a bijective 3-to-3 correspondence."
-/
def MUT_q95_a6_DisputatioBijectiveCollapse (M : II_II_Q95_Q99_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q95_a6 ∧ M.numResponsiones id_II_II_q95_a6 = 3

theorem MUT_q95_a6_DisputatioBijectiveCollapse_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M →
      ¬ MUT_q95_a6_DisputatioBijectiveCollapse M := by
  intro M hB hMut
  exact hMut.1 (disputatio_II_II_q95_a6_non_bijective M hB).1

theorem MUT_q95_a6_DisputatioBijectiveCollapse_counterfeit_sat :
    ∃ M_counter, MUT_q95_a6_DisputatioBijectiveCollapse M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M_counter := by
  let M_counter : II_II_Q95_Q99_DeIustitiaState :=
    { canonicalWitness with
      estArticulusNonBijectivus := fun aid =>
        aid = id_II_II_q95_a5 ∨ aid = id_II_II_q95_a8 ∨ aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a4
      numResponsiones := fun aid =>
        if aid = id_II_II_q95_a6 then 3 else canonicalWitness.numResponsiones aid }
  have hMut : MUT_q95_a6_DisputatioBijectiveCollapse M_counter := by
    refine ⟨?_, rfl⟩
    intro h
    simp [M_counter, id_II_II_q95_a6, id_II_II_q95_a5, id_II_II_q95_a8, id_II_II_q96_a4, id_II_II_q98_a4] at h
  exact ⟨M_counter, hMut, fun hB => MUT_q95_a6_DisputatioBijectiveCollapse_refuted M_counter hB hMut⟩

/-- Summary theorem bundling all 6 adversarial mutant refutations. -/
theorem all_mutants_refuted
    (M : II_II_Q95_Q99_DeIustitiaState)
    (hB : FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody M) :
    ¬ OBJ_q95_a5_AstrologicalDeterminism M ∧
    ¬ OBJ_q96_a4_SacredAmuletsLawfulSimpliciter M ∧
    ¬ MUT_q97_a4_TemptingGodGraverThanSuperstition M ∧
    ¬ MUT_q98_a3_MinorPerjuryAlwaysVenial M ∧
    ¬ OBJ_q99_a4_PecuniaryFineAlwaysUnjust M ∧
    ¬ MUT_q95_a6_DisputatioBijectiveCollapse M :=
  ⟨OBJ_q95_a5_AstrologicalDeterminism_refuted M hB,
   OBJ_q96_a4_SacredAmuletsLawfulSimpliciter_refuted M hB,
   MUT_q97_a4_TemptingGodGraverThanSuperstition_refuted M hB,
   MUT_q98_a3_MinorPerjuryAlwaysVenial_refuted M hB,
   OBJ_q99_a4_PecuniaryFineAlwaysUnjust_refuted M hB,
   MUT_q95_a6_DisputatioBijectiveCollapse_refuted M hB⟩

end FormalSumma.Mutants.II_II_Q95_Q99_DeIustitiaMutants
