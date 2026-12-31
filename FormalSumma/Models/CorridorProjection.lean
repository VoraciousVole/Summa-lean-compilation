import FormalSumma.Kernel.ActionCorridor
import FormalSumma.Models.CanonicalUniverse

/-!
@provenance st_id="II-II.q64.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ObiectumMorale", "FinisOperantis", "Conscientia", "Intentio", "PerSe", "PerAccidens", "Iustitia", "Mendacium", "Usura", "Caritas", "Prudentia", "Fortitudo", "Temperantia", "StatusViae"]
@english_summary "Concrete Ω₀ corridor projections instantiating ActionCorridorSpec and HabitusCorridorSpec over petrusViator, paulusViator, and christusComprehensorHumanitas for cross-treatise I-II to II-II deductive verification."
-/
namespace FormalSumma.Models.CorridorProjection

open FormalSumma.Kernel
open FormalSumma.Models

/-- Shared corridor object tags anchored to `Ω₀` without collapsing unrelated treatises into a single flat enum. -/
inductive ObiectumCasuisticum where
  | conservatioPropriaeVitae
  | occisioDirectaInnocentis
  | locutioContraMentem
  | occultatioPrudensVeritatis
  | pactumPretiiProUsuMutui
  | compensatioDamniEmergentis
  | defensioBoniCommunisAuctoritate
  | resistentiaConcupiscentiae
  deriving DecidableEq, Repr

/-- Shared corridor end tags (`finis operantis`) for cross-treatise action tests. -/
inductive FinisCasuisticus where
  | conservatioVitaePropriae
  | liberatioProximiAPericulo
  | vindictaPrivataOdio
  | paxEtBonumCommune
  | lucrumSineIustoTitulo
  | rectitudoRationis
  deriving DecidableEq, Repr

/-- Shared corridor faculty tags connecting `I.qq.75-83` to `I-II` and `II-II`. -/
inductive FacultasCorridor where
  | intellectusSpeculativus
  | ratioPractica
  | voluntas
  | irascibilis
  | concupiscibilis
  deriving DecidableEq, Repr

/-- `Ω₀` projection for `II-II.q64.a7` lawful private self-defense (*praeter intentionem* with due proportionality). -/
def omega0ActusDefensioLicita :
    ActusCorridorSpec RationalAgentState ObiectumCasuisticum FinisCasuisticus where
  agens                := petrusViator
  genus                := .actusHumanus
  obiectumExterius     := .conservatioPropriaeVitae
  finisOperantis       := .conservatioVitaePropriae
  qualObiecti          := .bonum
  qualCircumstantiae   := .bonum
  qualFinis            := .bonum
  modusEffectus        := .praeterIntentionem
  conscientia          := .recta
  sequiturConscientiam := true
  proportioDebita      := true

/-- `Ω₀` projection for `II-II.q110.a3 ad 4` officious lie to rescue another from peril (good end, intrinsically evil object). -/
def omega0ActusMendaciumOfficiosum :
    ActusCorridorSpec RationalAgentState ObiectumCasuisticum FinisCasuisticus where
  agens                := paulusViator
  genus                := .actusHumanus
  obiectumExterius     := .locutioContraMentem
  finisOperantis       := .liberatioProximiAPericulo
  qualObiecti          := .malum
  qualCircumstantiae   := .bonum
  qualFinis            := .bonum
  modusEffectus        := .perSeIntentum
  conscientia          := .recta
  sequiturConscientiam := true
  proportioDebita      := true

/-- `Ω₀` projection for `I-II.q19.a5-a6` agent acting against an erring conscience. -/
def omega0ActusContraConscientiamErroneam :
    ActusCorridorSpec RationalAgentState ObiectumCasuisticum FinisCasuisticus where
  agens                := paulusViator
  genus                := .actusHumanus
  obiectumExterius     := .occultatioPrudensVeritatis
  finisOperantis       := .rectitudoRationis
  qualObiecti          := .bonum
  qualCircumstantiae   := .bonum
  qualFinis            := .bonum
  modusEffectus        := .perSeIntentum
  conscientia          := .erroneaInvincibilis
  sequiturConscientiam := false
  proportioDebita      := true

/-- `Ω₀` projection for `II-II.q64.a7` public minister acting out of private hatred (`malum` end corrupts execution). -/
def omega0ActusMinisterExPrivatoOdio :
    ActusCorridorSpec RationalAgentState ObiectumCasuisticum FinisCasuisticus where
  agens                := paulusViator
  genus                := .actusHumanus
  obiectumExterius     := .defensioBoniCommunisAuctoritate
  finisOperantis       := .vindictaPrivataOdio
  qualObiecti          := .bonum
  qualCircumstantiae   := .bonum
  qualFinis            := .malum
  modusEffectus        := .perSeIntentum
  conscientia          := .recta
  sequiturConscientiam := true
  proportioDebita      := true

/-- `Ω₀` projection for `II-II.q23` infused charity in `petrusViator` (`habetCaritatem = true`, `habetPrudentiam = true`). -/
def omega0HabitusCaritas :
    HabitusCorridorSpec RationalAgentState FacultasCorridor Ratio where
  subiectum       := petrusViator
  facultas        := .voluntas
  ratioFormalis   := Ratio.mk "bonumDivinumUtBeatitudinisObiectum"
  origo           := .infususADeo
  medium          := .mediumRationis
  habetCaritatem  := petrusViator.graceAndHabits.charity
  habetPrudentiam := petrusViator.graceAndHabits.infusedVirtues

/-- `Ω₀` projection for acquired justice without charity in `paulusViator` after a just civic act (`ST II-II, q. 23, a. 7`). -/
def omega0HabitusIustitiaAcquisitaSineCaritate :
    HabitusCorridorSpec RationalAgentState FacultasCorridor Ratio where
  subiectum       := stepActus paulusViator true false
  facultas        := .voluntas
  ratioFormalis   := Ratio.mk "ipsaResIustaInAlteritate"
  origo           := .acquisitusPerActus
  medium          := .mediumRei
  habetCaritatem  := (stepActus paulusViator true false).graceAndHabits.charity
  habetPrudentiam := false

/-- Non-triviality and separation certificate over `Ω₀` (`|D| > 1`). -/
theorem omega0_corridor_separation :
    estLicitumPerDuplicemEffectum omega0ActusDefensioLicita ∧
    estActusMalusSimpliciter omega0ActusMendaciumOfficiosum ∧
    ¬ estActusBonusSimpliciter omega0ActusMendaciumOfficiosum ∧
    estActusMalusSimpliciter omega0ActusContraConscientiamErroneam ∧
    estVirtusPerfectaSimpliciter omega0HabitusCaritas ∧
    estVirtusImperfectaSecundumQuid omega0HabitusIustitiaAcquisitaSineCaritate ∧
    ¬ estVirtusPerfectaSimpliciter omega0HabitusIustitiaAcquisitaSineCaritate ∧
    omega0ActusDefensioLicita.agens ≠ omega0ActusMendaciumOfficiosum.agens := by
  refine ⟨⟨⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩, rfl, rfl⟩,
          (malum_ex_obiecto_non_excusatur_fine omega0ActusMendaciumOfficiosum rfl rfl).1,
          (malum_ex_obiecto_non_excusatur_fine omega0ActusMendaciumOfficiosum rfl rfl).2,
          (contra_conscientiam_semper_malum omega0ActusContraConscientiamErroneam rfl rfl).1,
          ⟨rfl, rfl⟩,
          ⟨rfl, rfl⟩,
          virtus_imperfecta_non_est_perfecta omega0HabitusIustitiaAcquisitaSineCaritate ⟨rfl, rfl⟩,
          omega0_non_trivial_agents⟩

end FormalSumma.Models.CorridorProjection
