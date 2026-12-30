import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q95_Q99_DeIustitia

/-!
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "Sortilegium", "ArsMagica", "TentatioDei", "Periurium", "Sacrilegium", "ActusPurus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "QuoadSe", "QuoadNos", "IdemRe", "DifferensRatione", "AnalogiaEntis", "MediumRei", "MediumRationis", "Persona", "Sacramentum", "Lex"]
@english_summary "Constructive canonical Ω₀ model witness for ST II-II qq. 95-99 (De Iustitia: divination, superstitious observances and magic, tempting God, perjury, and sacrilege), grounding witnessState in Ω₀, petrusViator, paulusViator, and omega0Ontologia and proving RespondeoBody satisfiability and domain non-triviality (|D| > 1) without axioms."
-/
namespace FormalSumma.Models.II_II_Q95_Q99_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q95_Q99_DeIustitia
open FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia

/-- Canonical Thomistic product-state universe `Ω₀` instantiating the model witness. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Distinctness theorem certifying `|D| > 1` in `witnessUniverse` (`Ω₀`):
`petrusViator` (ordained presbyter with public jurisdiction) and `paulusViator`
(private married layperson without jurisdiction) are distinct rational agents in `Ω₀.agents`,
and `omega0Ontologia` separates `ActusPurus` from created substances and Eucharistic species.
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) ∧
    omega0Ontologia.gradus .speciesEucharisticaSineSubiecto ≠ omega0Ontologia.gradus .panisSubstantia := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_⟩ <;> decide

private def modelNumObiectiones (aid : ArticulusId) : Nat :=
  if aid = id_II_II_q98_a2 then 4 else 3

private def modelNumResponsiones (aid : ArticulusId) : Nat :=
  if aid = id_II_II_q95_a5 ∨ aid = id_II_II_q95_a8 then 1
  else if aid = id_II_II_q95_a6 then 0
  else if aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a2 ∨ aid = id_II_II_q98_a4 then 4
  else 3

private def modelResolvit (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Prop :=
  (aid = id_II_II_q95_a5 ∧ res = 1 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
  (aid = id_II_II_q95_a8 ∧ res = 1 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
  (aid = id_II_II_q96_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q96_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q97_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q97_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q98_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q98_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q99_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  ((aid = id_II_II_q95_a1 ∨ aid = id_II_II_q95_a2 ∨ aid = id_II_II_q95_a3 ∨ aid = id_II_II_q95_a4 ∨
    aid = id_II_II_q95_a7 ∨ aid = id_II_II_q96_a3 ∨ aid = id_II_II_q96_a4 ∨ aid = id_II_II_q97_a1 ∨
    aid = id_II_II_q97_a4 ∨ aid = id_II_II_q98_a1 ∨ aid = id_II_II_q98_a4 ∨ aid = id_II_II_q99_a1 ∨
    aid = id_II_II_q99_a2 ∨ aid = id_II_II_q99_a4) ∧
   ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))

private def modelResolvitSedContra (aid : ArticulusId) (res sc : Nat) (mode : ModusResolutionis) : Prop :=
  (aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a4) ∧ res = 4 ∧ sc = 1 ∧ mode = .qualifiedSedContra

private def modelDirecteResponsus (aid : ArticulusId) (obj : Nat) : Prop :=
  (aid = id_II_II_q95_a5 ∧ (obj = 1 ∨ obj = 3)) ∨
  (aid = id_II_II_q95_a6 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
  (aid = id_II_II_q95_a8 ∧ (obj = 1 ∨ obj = 2))

private def modelNonBijectivus (aid : ArticulusId) : Prop :=
  aid = id_II_II_q95_a5 ∨ aid = id_II_II_q95_a6 ∨ aid = id_II_II_q95_a8 ∨
  aid = id_II_II_q96_a4 ∨ aid = id_II_II_q98_a4

/--
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "TentatioDei", "Periurium", "Sacrilegium", "ActusPurus", "Persona", "Sacramentum"]
@english_summary "Constructive witness state for II_II_Q95_Q99_DeIustitiaState grounded in Ω₀, petrusViator, paulusViator, and omega0Ontologia."
-/
def witnessState : FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.II_II_Q95_Q99_DeIustitiaState :=
  { canonicalWitness with
    ip := defaultIP
    gradusPraescientiaePropriae := omega0Ontologia.gradus .deusActusPurus
    praescientiaFuturorumInSeipsisSoliDeo :=
      ∀ e : EntitasUniversi, omega0Ontologia.esseIdemCumEssentia e → omega0Ontologia.gradus e = .actusPurusDeus
    corporaNonNecessitantLiberumArbitrium :=
      petrusViator ∈ witnessUniverse.agents ∧
      paulusViator ∈ witnessUniverse.agents ∧
      petrusViator ≠ paulusViator
    astraNecessitantVoluntatemHumanam :=
      petrusViator = paulusViator
    lexOrdinisIudiciarii := {
      estOrdinatioRationis := True
      adBonumCommune := petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
      aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
      promulgatio := witnessUniverse.agents.length = 2
      praecipit := fun x => x = .officiumIudicisPublici
    }
    personaPrivataSciensPeriuriumPeccat :=
      paulusViator ∈ witnessUniverse.agents ∧ paulusViator.ecclesialBonds.jurisdiction = false
    personaPublicaExOfficioNonPeccat :=
      petrusViator ∈ witnessUniverse.agents ∧ petrusViator.ecclesialBonds.jurisdiction = true
    personaPublicaExOfficioSemperPeccat :=
      petrusViator.ecclesialBonds.jurisdiction = false
    sacrumEstDeputatumCultuiDivino :=
      omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus ∧
      omega0Ontologia.gradus .speciesEucharisticaSineSubiecto ≠ omega0Ontologia.gradus .panisSubstantia
    eucharistiaSupremaInterResSacras :=
      witnessUniverse.eucharistia = true ∧
      omega0Ontologia.gradus .speciesEucharisticaSineSubiecto = .speciesSacramentalisSineSubiecto
    numObiectiones := modelNumObiectiones
    numSedContra := fun _ => 1
    numResponsiones := modelNumResponsiones
    resolvit := modelResolvit
    resolvitSedContra := modelResolvitSedContra
    directeResponsus := modelDirecteResponsus
    estArticulusNonBijectivus := modelNonBijectivus
  }

/--
@provenance st_id="II-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Divinatio", "Superstitio", "TentatioDei", "Periurium", "Sacrilegium"]
@english_summary "Constructive proof that the Ω₀-grounded witnessState satisfies RespondeoBody across all 24 articles of ST II-II qq. 95-99 and IP-0951..IP-0955."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q95_Q99_DeIustitia.RespondeoBody witnessState := by
  refine ⟨⟨defaultIP_0951_holds, defaultIP_0952_holds, defaultIP_0953_holds,
           defaultIP_0954_holds, defaultIP_0955_holds⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨⟨trivial, ?_, trivial, id, rfl, rfl⟩,
            ⟨trivial, trivial, id⟩,
            ⟨trivial, trivial, trivial, trivial, id⟩,
            ⟨trivial, trivial, id⟩,
            ⟨trivial, trivial, ?_, ?_⟩,
            ⟨trivial, trivial, id⟩,
            ⟨trivial, trivial, id⟩,
            ⟨trivial, trivial, trivial, trivial, trivial, id⟩⟩
    · intro e he
      cases e <;> simp [omega0Ontologia, gradusOf] at he ⊢
    · refine ⟨?_, ?_, omega0_non_trivial_agents⟩ <;> simp [witnessUniverse, Ω₀]
    · exact omega0_non_trivial_agents
  · simp [body_q96, witnessState, canonicalWitness, ratio_SuspensioVerborumExPietate]
  · simp [body_q97, witnessState, canonicalWitness]
  · refine ⟨⟨trivial, trivial, id⟩,
            ⟨trivial, trivial, id⟩,
            ⟨trivial, trivial, id, rfl⟩,
            ⟨?_, trivial, ?_, ?_, rfl, ?_, ?_, rfl⟩⟩
    · refine ⟨?_, rfl⟩; simp [witnessUniverse, Ω₀]
    · refine ⟨?_, rfl⟩; simp [witnessUniverse, Ω₀]
    · simp [witnessState, petrusViator]
    · simp [witnessState, canonicalWitness, ratio_PersonaPrivata, ratio_PersonaPublica]
    · simp [estLexVera, witnessState, witnessUniverse, Ω₀, petrusViator, paulusViator]
  · refine ⟨⟨trivial, ?_, id, rfl⟩,
            ⟨trivial, trivial, id⟩,
            ⟨trivial, trivial, trivial, trivial, trivial, ?_, id⟩,
            ⟨trivial, trivial, id, rfl⟩⟩
    · refine ⟨rfl, ?_⟩; decide
    · exact ⟨rfl, rfl⟩
  · simp [body_disputatio, witnessState,
          modelNumObiectiones, modelNumResponsiones,
          modelResolvit, modelResolvitSedContra,
          modelDirecteResponsus, modelNonBijectivus,
          disputatio_q95_a1, disputatio_q95_a2, disputatio_q95_a3, disputatio_q95_a4,
          disputatio_q95_a5, disputatio_q95_a6, disputatio_q95_a7, disputatio_q95_a8,
          disputatio_q96_a1, disputatio_q96_a2, disputatio_q96_a3, disputatio_q96_a4,
          disputatio_q97_a1, disputatio_q97_a2, disputatio_q97_a3, disputatio_q97_a4,
          disputatio_q98_a1, disputatio_q98_a2, disputatio_q98_a3, disputatio_q98_a4,
          disputatio_q99_a1, disputatio_q99_a2, disputatio_q99_a3, disputatio_q99_a4,
          id_II_II_q95_a1, id_II_II_q95_a2, id_II_II_q95_a3, id_II_II_q95_a4,
          id_II_II_q95_a5, id_II_II_q95_a6, id_II_II_q95_a7, id_II_II_q95_a8,
          id_II_II_q96_a1, id_II_II_q96_a2, id_II_II_q96_a3, id_II_II_q96_a4,
          id_II_II_q97_a1, id_II_II_q97_a2, id_II_II_q97_a3, id_II_II_q97_a4,
          id_II_II_q98_a1, id_II_II_q98_a2, id_II_II_q98_a3, id_II_II_q98_a4,
          id_II_II_q99_a1, id_II_II_q99_a2, id_II_II_q99_a3, id_II_II_q99_a4]

end FormalSumma.Models.II_II_Q95_Q99_DeIustitiaModel
