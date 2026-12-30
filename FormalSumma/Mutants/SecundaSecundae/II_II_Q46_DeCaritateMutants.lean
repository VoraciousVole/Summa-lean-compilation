import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q46_DeCaritate

/-!
@provenance st_id="II-II.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "Fatuitas", "SensusSpiritualis", "Peccatum", "Luxuria", "Ira", "ActusHumanus", "ActusHominis", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant suite for ST II-II, q. 46 (II_II_Q46_DeCaritate) defining objection and counterfactual mutants across all three articles and non-bijective Disputatio topology, proving both refutation by RespondeoBody and counterfeit satisfiability without importing the model file."
-/

namespace FormalSumma.Mutants.II_II_Q46_DeCaritateMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q46_DeCaritate
open FormalSumma.Adjudicated.II_II_Q46_DeCaritate

/-- Neutral baseline carrier used solely to construct counterfeit mutant models without importing `II_II_Q46_DeCaritateModel`. -/
private def counterfeitBase : II_II_Q46_DeCaritateState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  lexDivina := {
    estOrdinatioRationis := petrusViator.personId = 1
    adBonumCommune := paulusViator.personId = 2
    aCuraCommunitatis := petrusViator.graceAndHabits.charity = true
    promulgatio := petrusViator.graceAndHabits.synderesis = true
    praecipit := fun l => l = .sapientiaDonaSpiritus
  }
  qualSapientiaEtStultitia := {
    simpliciter := fun l => l = .sapientiaDonaSpiritus
    secundumQuid := fun r l =>
      r = ratio_SecundumQuidSapientiaMundi ∧ l = .sapientiaHuiusMundi
  }
  qualHebetatioSensus := {
    simpliciter := fun _ => False
    secundumQuid := fun r l =>
      r = ratio_QuoadHebetationemSensus ∧ l = .sensusSpiritualis
  }
  distSensusEtPotentia := {
    idemRe := fun a b => (a = .sensusSpiritualis ∧ b = .potentiaRationalis) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  stultitiaSumiturAStuporeSensus := petrusViator.personId = 1
  stultitiaDiffertAFatuitate := petrusViator ≠ paulusViator
  stultitiaOpponiturSapientiaeSimpliciter := petrusViator.graceAndHabits.charity = true
  sapientiaMundiEstStultitiaApudDeum := Ω₀.eucharistia = true
  contrarietasCircaCausamAltissimam := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  stultitiaImportatStuporemCircaFinemUltimum :=
    omega0Ontologia.formaSubstantialis (.homo paulusViator)
  stultitiaExIndispositioneNaturaliEstPeccatum := False
  stultitiaVoluntariaEstPeccatum := paulusViator.graceAndHabits.charity = false
  stultitiaVoluntariaInCausa := paulusViator.statusViae = .inVia
  stultitiaPeccatumContraPraeceptumDivinum := petrusViator.personId < paulusViator.personId
  genusActusStultitiaePeccati := .actusHumanus
  genusActusStultitiaeNaturalis := .actusHominis
  sensusSpiritualisHebetaturSecundumQuid := Ω₀.dimensioSust = true
  estPeccatumSecundumOriginen := fun o => o = .voluntariePerImmersionemTerrenam
  stultitiaPeccatumExHebetationeSensusSpiritualis :=
    paulusViator.graceAndHabits.infusedVirtues = false
  luxuriaImmergitSensumInTerrena := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  stultitiaEstFiliaLuxuriae := petrusViator.graceAndHabits.charity = true
  stultitiaPrincipaliterFiliaIrae := False
  luxuriaAbsorbetAnimumModus := .perSe
  hebetatioAdSpiritualiaModus := .perAccidens
  estFiliaVitiiCapitalis := fun v => v = .luxuria
  numObiectiones := fun aid => if aid = id_II_II_q46_a1 then 4 else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q46_a1 then 4
    else if aid = id_II_II_q46_a2 then 2
    else 3
  resolvit := fun aid res obj mode =>
    if aid = id_II_II_q46_a1 then
      ((res = 1 ∧ obj = 1) ∨ (res = 2 ∧ obj = 2) ∨ (res = 3 ∧ obj = 3)) ∧ mode = .refutedPremise ∨
      (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid)
    else if aid = id_II_II_q46_a2 then
      (res = 1 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise)
    else
      ((res = 1 ∧ obj = 1) ∨ (res = 2 ∧ obj = 2) ∨ (res = 3 ∧ obj = 3)) ∧ mode = .refutedPremise
  directeResponsus := fun aid obj => aid = id_II_II_q46_a2 ∧ obj = 1
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q46_a2

/-! ### Mutant 1 (`II-II.q46.a1`): Folly not contrary to wisdom `simpliciter` -/

/--
@provenance st_id="II-II.q46.a1" locus="obiectio" authorship=ADVERSARIAL_MUTANT register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "Simpliciter"]
@english_summary "Objection mutant denying that folly is directly opposed to wisdom simpliciter and treating worldly wisdom as wisdom simpliciter."
-/
def OBJ_q46_a1_stultitiaNonOpponiturSapientiae (M : II_II_Q46_DeCaritateState) : Prop :=
  ¬ M.stultitiaOpponiturSapientiaeSimpliciter ∧
  M.qualSapientiaEtStultitia.simpliciter .sapientiaHuiusMundi

theorem OBJ_q46_a1_stultitiaNonOpponiturSapientiae_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q46_DeCaritate.RespondeoBody M →
      ¬ OBJ_q46_a1_stultitiaNonOpponiturSapientiae M := by
  intro M hB hMut
  exact hMut.1 (thm_II_II_q46_a1 M hB).2.2.1

theorem OBJ_q46_a1_stultitiaNonOpponiturSapientiae_counterfeit_sat :
    ∃ M_counter, OBJ_q46_a1_stultitiaNonOpponiturSapientiae M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q46_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q46_DeCaritateState := {
    counterfeitBase with
    stultitiaOpponiturSapientiaeSimpliciter := False
    qualSapientiaEtStultitia := {
      counterfeitBase.qualSapientiaEtStultitia with
      simpliciter := fun l => l = .sapientiaHuiusMundi
    }
  }
  refine ⟨M_counter, ⟨id, rfl⟩, ?_⟩
  intro hB
  exact OBJ_q46_a1_stultitiaNonOpponiturSapientiae_refuted M_counter hB ⟨id, rfl⟩

/-! ### Mutant 2 (`II-II.q46.a2`): Natural indisposition counted as sin -/

/--
@provenance st_id="II-II.q46.a2" locus="obiectio" authorship=ADVERSARIAL_MUTANT register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Peccatum", "ActusHumanus", "ActusHominis"]
@english_summary "Objection mutant claiming that folly from natural bodily indisposition is a sin and collapsing its act-genus to ActusHumanus."
-/
def OBJ_q46_a2_indispositioNaturalisEstPeccatum (M : II_II_Q46_DeCaritateState) : Prop :=
  M.stultitiaExIndispositioneNaturaliEstPeccatum ∧
  M.estPeccatumSecundumOriginen .exIndispositioneNaturali ∧
  M.genusActusStultitiaeNaturalis = .actusHumanus

theorem OBJ_q46_a2_indispositioNaturalisEstPeccatum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q46_DeCaritate.RespondeoBody M →
      ¬ OBJ_q46_a2_indispositioNaturalisEstPeccatum M := by
  intro M hB hMut
  exact (thm_II_II_q46_a2 M hB).2.2.1 hMut.1

theorem OBJ_q46_a2_indispositioNaturalisEstPeccatum_counterfeit_sat :
    ∃ M_counter, OBJ_q46_a2_indispositioNaturalisEstPeccatum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q46_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q46_DeCaritateState := {
    counterfeitBase with
    stultitiaExIndispositioneNaturaliEstPeccatum := petrusViator.personId = 1
    estPeccatumSecundumOriginen := fun _ => petrusViator.personId = 1
    genusActusStultitiaeNaturalis := .actusHumanus
  }
  have hSat : OBJ_q46_a2_indispositioNaturalisEstPeccatum M_counter := ⟨rfl, rfl, rfl⟩
  refine ⟨M_counter, hSat, ?_⟩
  intro hB
  exact OBJ_q46_a2_indispositioNaturalisEstPeccatum_refuted M_counter hB hSat

/-! ### Mutant 3 (`II-II.q46.a3`): Folly assigned principally to anger rather than lust -/

/--
@provenance st_id="II-II.q46.a3" locus="obiectio" authorship=ADVERSARIAL_MUTANT register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Luxuria", "Ira"]
@english_summary "Objection mutant attributing sinful folly principally to anger rather than lust."
-/
def OBJ_q46_a3_stultitiaPrincipaliterFiliaIrae (M : II_II_Q46_DeCaritateState) : Prop :=
  M.stultitiaPrincipaliterFiliaIrae ∧
  ¬ M.stultitiaEstFiliaLuxuriae ∧
  M.estFiliaVitiiCapitalis .ira ∧
  ¬ M.estFiliaVitiiCapitalis .luxuria

theorem OBJ_q46_a3_stultitiaPrincipaliterFiliaIrae_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q46_DeCaritate.RespondeoBody M →
      ¬ OBJ_q46_a3_stultitiaPrincipaliterFiliaIrae M := by
  intro M hB hMut
  exact (thm_II_II_q46_a3 M hB).2.2.2.2.1 hMut.1

theorem OBJ_q46_a3_stultitiaPrincipaliterFiliaIrae_counterfeit_sat :
    ∃ M_counter, OBJ_q46_a3_stultitiaPrincipaliterFiliaIrae M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q46_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q46_DeCaritateState := {
    counterfeitBase with
    stultitiaPrincipaliterFiliaIrae := petrusViator.personId = 1
    stultitiaEstFiliaLuxuriae := False
    estFiliaVitiiCapitalis := fun v => v = .ira
  }
  have hSat : OBJ_q46_a3_stultitiaPrincipaliterFiliaIrae M_counter := by
    refine ⟨rfl, id, rfl, ?_⟩
    intro h
    cases h
  refine ⟨M_counter, hSat, ?_⟩
  intro hB
  exact OBJ_q46_a3_stultitiaPrincipaliterFiliaIrae_refuted M_counter hB hSat

/-! ### Mutant 4 (`II-II.q46.a2`): Forced bijective `Disputatio` topology -/

/--
@provenance st_id="II-II.q46.a2" locus="respondeo" authorship=ADVERSARIAL_MUTANT register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Peccatum"]
@english_summary "Structural mutant forcing II-II.q46.a2 into a bijective objection-response pairing."
-/
def MUT_bijective_disputatio_q46_a2 (M : II_II_Q46_DeCaritateState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q46_a2 ∧
  M.numResponsiones id_II_II_q46_a2 = M.numObiectiones id_II_II_q46_a2

theorem MUT_bijective_disputatio_q46_a2_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q46_DeCaritate.RespondeoBody M →
      ¬ MUT_bijective_disputatio_q46_a2 M := by
  intro M hB hMut
  exact hMut.1 (disputatio_II_II_q46_a2_non_bijective M hB).1

theorem MUT_bijective_disputatio_q46_a2_counterfeit_sat :
    ∃ M_counter, MUT_bijective_disputatio_q46_a2 M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q46_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q46_DeCaritateState := {
    counterfeitBase with
    estArticulusNonBijectivus := fun _ => False
    numResponsiones := fun aid => if aid = id_II_II_q46_a1 then 4 else 3
  }
  have hSat : MUT_bijective_disputatio_q46_a2 M_counter := ⟨id, by decide⟩
  refine ⟨M_counter, hSat, ?_⟩
  intro hB
  exact MUT_bijective_disputatio_q46_a2_refuted M_counter hB hSat

end FormalSumma.Mutants.II_II_Q46_DeCaritateMutants
