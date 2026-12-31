import FormalSumma.Kernel.ActionCorridor
import FormalSumma.Models.CorridorProjection
import FormalSumma.Models.PrimaSecundae.I_II_Q16_Q18_DeActibusHumanisModel
import FormalSumma.Models.PrimaSecundae.I_II_Q19_Q21_DeActibusHumanisModel
import FormalSumma.Models.SecundaSecundae.II_II_Q64_Q67_DeIustitiaModel
import FormalSumma.Models.SecundaSecundae.II_II_Q110_Q114_DeIustitiaModel

/-!
@provenance st_id="II-II.q64.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ObiectumMorale", "FinisOperantis", "Circumstantia", "Conscientia", "Intentio", "PerSe", "PerAccidens", "Iustitia", "Mendacium", "PeccatumMortale", "PeccatumVeniale", "Caritas", "StatusViae"]
@english_summary "Cross-treatise first-order deductive bridge certifying that Prima Secundae action & conscience psychology (qq. 16-21) and Secunda Secundae casuistry on double-effect self-defense (qq. 64-67) and officious lying (qq. 110-114) jointly cohere over Ω₀ via ActionCorridorSpec while machine-certifying the venial-vs-mortal charity preservation distinction."
-/
namespace FormalSumma.Corridors.ActionToCasuistryBridge

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Models.CorridorProjection

/--
Cross-treatise joint satisfaction certificate unifying `ST I-II, qq. 16–21` (*De bonitate et malitia
actuum humanorum & de conscientia*) with `ST II-II, qq. 64–67` (*De homicidio et duplici effectu*)
and `ST II-II, qq. 110–114` (*De mendacio et veritate*) over the single canonical universe `Ω₀`.
-/
theorem action_psychology_drives_double_effect_and_lying_over_omega0 :
    FormalSumma.Models.I_II_Q16_Q18_DeActibusHumanisModel.witnessUniverse = Ω₀ ∧
    FormalSumma.Models.I_II_Q19_Q21_DeActibusHumanisModel.witnessUniverse = Ω₀ ∧
    FormalSumma.Models.II_II_Q64_Q67_DeIustitiaModel.witnessUniverse = Ω₀ ∧
    FormalSumma.Models.II_II_Q110_Q114_DeIustitiaModel.witnessUniverse = Ω₀ ∧
    FormalSumma.Adjudicated.I_II_Q16_Q18_DeActibusHumanis.RespondeoBody
      FormalSumma.Models.I_II_Q16_Q18_DeActibusHumanisModel.witnessState ∧
    FormalSumma.Adjudicated.I_II_Q19_Q21_DeActibusHumanis.RespondeoBody
      FormalSumma.Models.I_II_Q19_Q21_DeActibusHumanisModel.witnessState ∧
    FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody
      FormalSumma.Models.II_II_Q64_Q67_DeIustitiaModel.witnessState ∧
    FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia.RespondeoBody
      FormalSumma.Models.II_II_Q110_Q114_DeIustitiaModel.witnessState :=
  ⟨rfl, rfl, rfl, rfl,
   FormalSumma.Models.I_II_Q16_Q18_DeActibusHumanisModel.witness_satisfies_body,
   FormalSumma.Models.I_II_Q19_Q21_DeActibusHumanisModel.witness_satisfies_body,
   FormalSumma.Models.II_II_Q64_Q67_DeIustitiaModel.witness_satisfies_body,
   FormalSumma.Models.II_II_Q110_Q114_DeIustitiaModel.witness_satisfies_body⟩

/--
Machine-certified philosophical contrast (`TF-0504`, `TF-0508`, `TF-0510`, `TF-0511`):
1. Under `ActionCorridor`, private lethal self-defense (`II-II.q64.a7`) is licit *only* because
   the attacker's death is `praeterIntentionem` (`modusEffectus ≠ .perSeIntentum`) and moderated
   by `proportioDebita = true`, whereas public execution (`q64.a7` end) fails when corrupted by
   `qualFinis = .malum` (`vindictaPrivataOdio`).
2. By contrast, an officious rescue lie (`II-II.q110.a3 ad 4`) has `qualFinis = .bonum`
   (`liberatioProximiAPericulo`) and `proportioDebita = true`, yet fails both `estActusBonusSimpliciter`
   and `estLicitumPerDuplicemEffectum` because counter-mental speech locks `qualObiecti = .malum`
   (`modusEffectus = .perSeIntentum`).
3. Crucially (`TF-0510`), `estActusMalusSimpliciter` in `I-II.q18.a4` designates *malum in genere moris*,
   NOT necessarily charity-destroying mortal sin (`II-II.q110.a4`): in `Ω₀`, executing a venial act
   (`stepActus petrusViator false false`, `mortalSin = false`) preserves `petrusViator.graceAndHabits.charity = true`,
   whereas a mortal act (`stepActus petrusViator false true`, `mortalSin = true`) extinguishes `charity`
   while still preserving indelible baptismal/priestly `characters` (`ST III, q. 63, a. 5`).
-/
theorem double_effect_vs_officious_lie_and_venial_charity_preservation :
    (estLicitumPerDuplicemEffectum omega0ActusDefensioLicita ∧
     omega0ActusDefensioLicita.modusEffectus = .praeterIntentionem) ∧
    (estActusMalusSimpliciter omega0ActusMinisterExPrivatoOdio ∧
     ¬ estActusBonusSimpliciter omega0ActusMinisterExPrivatoOdio) ∧
    (omega0ActusMendaciumOfficiosum.qualFinis = .bonum ∧
     estActusMalusSimpliciter omega0ActusMendaciumOfficiosum ∧
     ¬ estLicitumPerDuplicemEffectum omega0ActusMendaciumOfficiosum) ∧
    (estActusMalusSimpliciter omega0ActusContraConscientiamErroneam ∧
     omega0ActusContraConscientiamErroneam.conscientia = .erroneaInvincibilis) ∧
    ((stepActus petrusViator false false).graceAndHabits.charity = true ∧
     (stepActus petrusViator false true).graceAndHabits.charity = false ∧
     (stepActus petrusViator false true).characters = petrusViator.characters) := by
  refine ⟨⟨⟨⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩, rfl, rfl⟩, rfl⟩,
          ⟨⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩, ?_⟩,
          ⟨rfl,
           (malum_ex_obiecto_non_excusatur_fine omega0ActusMendaciumOfficiosum rfl rfl).1,
           ?_⟩,
          ⟨(contra_conscientiam_semper_malum omega0ActusContraConscientiamErroneam rfl rfl).1, rfl⟩,
          ⟨rfl, rfl, rfl⟩⟩
  · intro hBon
    exact nomatch hBon.2.2.2.1
  · intro hDup
    exact (malum_ex_obiecto_non_excusatur_fine omega0ActusMendaciumOfficiosum rfl rfl).2 hDup.1

end FormalSumma.Corridors.ActionToCasuistryBridge
