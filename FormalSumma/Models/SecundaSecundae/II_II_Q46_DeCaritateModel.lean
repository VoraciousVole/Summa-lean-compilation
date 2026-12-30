import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q46_DeCaritate

/-!
@provenance st_id="II-II.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "Fatuitas", "SensusSpiritualis", "Esse", "Peccatum", "Luxuria", "Ira", "ActusHumanus", "ActusHominis", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Possibile", "NecessariumExSuppositione"]
@english_summary "Constructive Ω₀ model witness for ST II-II, q. 46 (II_II_Q46_DeCaritate), grounding II_II_Q46_DeCaritateState in CanonicalThomisticUniverse Ω₀, petrusViator, paulusViator, and omega0Ontologia, and proving RespondeoBody witnessState without axioms or PhysicalCosmology."
-/

namespace FormalSumma.Models.II_II_Q46_DeCaritateModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q46_DeCaritate
open FormalSumma.Adjudicated.II_II_Q46_DeCaritate

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Identity link between `witnessUniverse` and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) has non-trivial rational domain cardinality `|D| > 1` (`petrusViator ≠ paulusViator`,
distinguished by `personId`, `characters`, `graceAndHabits`, and `ecclesialBonds`) and non-collapsing
ontological grades under `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 := by
  refine ⟨omega0_non_trivial_agents, ?_⟩
  decide

/--
@provenance st_id="II-II.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "SensusSpiritualis", "Esse", "Peccatum", "Luxuria", "ActusHumanus", "ActusHominis"]
@english_summary "Constructive witness state for ST II-II, q. 46 grounded in Ω₀ (petrusViator, paulusViator, omega0Ontologia) and defaultIP."
-/
def witnessState : FormalSumma.Adjudicated.II_II_Q46_DeCaritate.II_II_Q46_DeCaritateState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => omega0Ontologia.esseIdemCumEssentia .panisSubstantia
    necessariumExSuppositione := fun p => p ∧ petrusViator.graceAndHabits.synderesis = true
    conveniens := fun p => p ∧ witnessUniverse.agents.length > 1
    possibile := fun p => p
    abs_impl_supp := by
      intro _ h
      simp [omega0Ontologia] at h
    supp_impl_poss := fun _ h => h.1
    conv_impl_poss := fun _ h => h.1
  }
  lexDivina := {
    estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    adBonumCommune := witnessUniverse.agents.length > 1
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
    simpliciter := fun _ => paulusViator.graceAndHabits.charity = true
    secundumQuid := fun r l =>
      r = ratio_QuoadHebetationemSensus ∧ l = .sensusSpiritualis
  }
  distSensusEtPotentia := {
    idemRe := fun a b =>
      (a = .sensusSpiritualis ∧ b = .potentiaRationalis) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }

  -- II-II.q46.a1
  stultitiaSumiturAStuporeSensus := petrusViator.graceAndHabits.synderesis = true
  stultitiaDiffertAFatuitate := petrusViator ≠ paulusViator
  stultitiaOpponiturSapientiaeSimpliciter := petrusViator.graceAndHabits.infusedVirtues = true
  sapientiaMundiEstStultitiaApudDeum := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  contrarietasCircaCausamAltissimam := omega0Ontologia.esseIdemCumEssentia .deusActusPurus

  -- II-II.q46.a2
  stultitiaImportatStuporemCircaFinemUltimum :=
    omega0Ontologia.formaSubstantialis (.homo paulusViator)
  stultitiaExIndispositioneNaturaliEstPeccatum := paulusViator.graceAndHabits.charity = true
  stultitiaVoluntariaEstPeccatum := paulusViator.graceAndHabits.charity = false
  stultitiaVoluntariaInCausa := paulusViator.statusViae = .inVia
  stultitiaPeccatumContraPraeceptumDivinum := petrusViator.personId < paulusViator.personId
  genusActusStultitiaePeccati := .actusHumanus
  genusActusStultitiaeNaturalis := .actusHominis
  sensusSpiritualisHebetaturSecundumQuid := witnessUniverse.eucharistia = true
  estPeccatumSecundumOriginen := fun o => o = .voluntariePerImmersionemTerrenam

  -- II-II.q46.a3
  stultitiaPeccatumExHebetationeSensusSpiritualis :=
    paulusViator.graceAndHabits.infusedVirtues = false
  luxuriaImmergitSensumInTerrena := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  stultitiaEstFiliaLuxuriae := petrusViator.graceAndHabits.charity = true
  stultitiaPrincipaliterFiliaIrae := paulusViator.personId = petrusViator.personId
  luxuriaAbsorbetAnimumModus := .perSe
  hebetatioAdSpiritualiaModus := .perAccidens
  estFiliaVitiiCapitalis := fun v => v = .luxuria

  -- Disputatio topology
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

/--
@provenance st_id="II-II.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Stultitia", "Sapientia", "SensusSpiritualis", "Peccatum", "Luxuria"]
@english_summary "Model-proving theorem certifying that witnessState grounded in Ω₀ satisfies RespondeoBody."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q46_DeCaritate.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_⟩
  · refine ⟨?_, ?_⟩
    · intro _
      simp [witnessState, witnessUniverse, Ω₀, petrusViator, paulusViator, omega0Ontologia,
            ratio_SecundumQuidSapientiaMundi]
    · simp [disputatio_q46_a1, witnessState, id_II_II_q46_a1, id_II_II_q46_a2, id_II_II_q46_a3]
  · refine ⟨?_, ?_⟩
    · intro _ _
      simp [witnessState, witnessUniverse, Ω₀, petrusViator, paulusViator, omega0Ontologia,
            estLexVera, ratio_QuoadHebetationemSensus]
    · simp [disputatio_q46_a2, witnessState, id_II_II_q46_a1, id_II_II_q46_a2, id_II_II_q46_a3]
  · refine ⟨?_, ?_⟩
    · intro _ _
      simp [witnessState, witnessUniverse, Ω₀, petrusViator, paulusViator, omega0Ontologia]
    · simp [disputatio_q46_a3, witnessState, id_II_II_q46_a1, id_II_II_q46_a2, id_II_II_q46_a3]

end FormalSumma.Models.II_II_Q46_DeCaritateModel
