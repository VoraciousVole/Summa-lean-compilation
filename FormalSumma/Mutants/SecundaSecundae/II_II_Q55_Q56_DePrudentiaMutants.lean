import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q55_Q56_DePrudentia

/-!
@provenance st_id="II-II.q55.a1" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "PrudentiaCarnis", "Astutia", "Dolus", "Fraus", "Sollicitudo", "Avaritia", "PeccatumMortale", "PeccatumVeniale", "Iustitia"]
@english_summary "Adversarial mutant suite for ST II-II qq. 55-56 defining 6 doctrinal objection/counter-position mutants and dual-proving for each that RespondeoBody refutes it and a counterfeit Ω₀-grounded state satisfies it while failing RespondeoBody."
-/
namespace FormalSumma.Mutants.II_II_Q55_Q56_DePrudentiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q55_Q56_DePrudentia
open FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia

/-- Local `Ω₀`-grounded modal order for counterfeit state construction (no Model import). -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim (omega0_non_trivial_agents h.2)
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h

/-- Local `Ω₀`-grounded Old Law structure for counterfeit state construction. -/
private def counterfeitLexVetus : Lex ModusExecutionisAstutiae where
  estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
  adBonumCommune       := Ω₀.agents.length = 2
  aCuraCommunitatis    := paulusViator.graceAndHabits.synderesis = true
  promulgatio          := Ω₀.eucharistia = true
  praecipit            := fun m => m ≠ .frausInFactisProprie

/-- Local baseline state in `Mutants` used to construct surgical single-field counterfeit models. -/
private def baselineCounterState :
    FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.II_II_Q55_Q56_DePrudentiaState where
  ip                         := defaultIP
  ordoModalis                := counterfeitOrdoModalis
  lexVetus                   := counterfeitLexVetus
  qualPrudentiaCarnisMortale :=
    { simpliciter  := fun r => r = ratio_PrudentiaCarnisSimpliciter
      secundumQuid := fun resp r =>
        resp = .finisParticularisSineAversioneADeo ∧ r = ratio_PrudentiaCarnisSecundumQuid }
  distDolusEtFraus           :=
    { idemRe := fun a b =>
        (a = .dolusInVerbisVelFactis ∨ a = .frausInFactisProprie) ∧
        (b = .dolusInVerbisVelFactis ∨ b = .frausInFactisProprie)
      differensRatione := fun a b => a ≠ b }

  prudentiaCarnisEstPeccatum              := paulusViator.graceAndHabits.sanctifyingGrace = false
  prudentiaCarnisPonitFinemUltimumInCarne := petrusViator.personId ≠ paulusViator.personId
  bonaCarnaliaInSeMala                    := petrusViator = paulusViator
  prudentiaCarnisSimpliciterEstMortale    :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  prudentiaCarnisSecundumQuidEstVeniale   :=
    (stepActus petrusViator false false).graceAndHabits.sanctifyingGrace = true
  omnisPrudentiaCarnisEstMortale          := petrusViator.graceAndHabits.sanctifyingGrace = false

  prudentiaEstRectaRatioAgibilium         := petrusViator.graceAndHabits.synderesis = true
  astutiaEstPeccatumSpeciale              :=
    omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  astutiaAssumitViasSimulatas             :=
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia
  astutiaOpponiturPrudentiae              := petrusViator ≠ paulusViator
  genusActusAstutiae                      := .actusHumanus
  dolusPertinetAdAstutiam                 := paulusViator.statusViae = .inVia
  dolusConsistitInExecutioneAstutiae      := petrusViator.statusViae = .inVia
  dolusOperaturPerVerbaEtFacta            := Ω₀.agents.length = 2
  frausPertinetAdAstutiam                 := paulusViator.personId = 2
  frausConsistitInExecutioneAstutiae      := petrusViator.personId = 1
  frausProprieInFactis                    :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  dolusEtFrausSuntIdemPropriaRatione      := paulusViator = petrusViator

  sollicitudoTemporalisLicita := fun m =>
    (m = .moderataInstrumentalis ∨ m = .inDebitoTempore) ∧ petrusViator.statusViae = .inVia
  sollicitudoTemporalisUtFinisUltimusIllicita :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  sollicitudoTemporalisSuperfluaIllicita      := paulusViator.graceAndHabits.charity = false
  sollicitudoTemporalisExTimoreIllicita       := paulusViator.graceAndHabits.infusedVirtues = false
  opusVirtuosumExigitDebitasCircumstantias    := petrusViator.graceAndHabits.acquiredJustice = true
  debitumTempusEstCircumstantiaDebita         := petrusViator.graceAndHabits.infusedVirtues = true
  sollicitudoFuturorumInDebitoTemporeLicita   := petrusViator.characters.baptism = true
  sollicitudoFuturorumIntempestivaIllicita    := paulusViator.characters.confirmation = false

  vitiaSimilitudinemHabentCumPrudentia    := Ω₀.dimensioSust = true
  pecuniaEstInstrumentumUniversale        :=
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto
  causaPrincipalisVitiorumExAvaritia      := .perSe
  causaSecundariaExAliisVitiis            := .perAccidens
  vitiaPrudentiaeOriunturPerSeExAvaritia  := petrusViator.ecclesialBonds.jurisdiction = true
  vitiaPrudentiaeSemperEtSolumExAvaritia  := Ω₀.agents.length = 1

  praeceptaDecalogiExiguntRationemDebiti    :=
    (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  iustitiaMaximeRespicitRationemDebiti      := petrusViator.graceAndHabits.charity = true
  praeceptumSpecialeDePrudentiaInDecalogo   := Ω₀.eucharistia = false
  prudentiaIncluditurDirectiveInPraeceptis  := petrusViator.graceAndHabits.sanctifyingGrace = true
  omissioPraeceptiPrudentiaeConveniens      :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  praeceptaProhibitivaVetusLexConveniens    :=
    omega0Ontologia.gradus .angelusMichael = .substantiaSeparataAngelus
  praeceptaProhibitivaRespiciuntIniustitiam := paulusViator.ecclesialBonds.matrimony = true
  dolusEtFrausProhibenturQuatenusIniusta     :=
    (stepSacramentum paulusViator none).characters.baptism = true
  astutiaSineIniuriaNonProhibeturUtIniustitia := paulusViator.ecclesialBonds.vows = false

  numObiectiones  := fun _ => 3
  numSedContra    := fun a =>
    if a = id_II_II_q56_a1 ∨ a = id_II_II_q56_a2 then 0 else 1
  numResponsiones := fun _ => 3
  resolvit := fun a i j m =>
    i = j ∧ (1 ≤ i ∧ i ≤ 3) ∧
    (if i = 1 ∧ (a = id_II_II_q55_a1 ∨ a = id_II_II_q55_a8 ∨ a = id_II_II_q56_a1)
     then m = .distinguishedSecundumQuid
     else m = .refutedPremise)
  estArticulusNonBijectivus := fun _ => False

/-! ### Mutant 1: `OBJ_q55_a1_BonaCarnaliaInSeMala` (`ST II-II, q. 55, a. 1`) -/

/--
@provenance st_id="II-II.q55.a1" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PrudentiaCarnis", "Peccatum"]
@english_summary "Counter-position asserting that carnal/bodily goods are evil in themselves rather than only when elevated to ultimus finis."
-/
def OBJ_q55_a1_BonaCarnaliaInSeMala (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.bonaCarnaliaInSeMala

theorem OBJ_q55_a1_BonaCarnaliaInSeMala_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody M →
      ¬ OBJ_q55_a1_BonaCarnaliaInSeMala M := by
  intro M hB hMut
  rcases thm_II_II_q55_a1 M hB with ⟨_, _, _, hNonMala, _⟩
  exact hNonMala hMut

theorem OBJ_q55_a1_BonaCarnaliaInSeMala_counterfeit_sat :
    ∃ M_counter, OBJ_q55_a1_BonaCarnaliaInSeMala M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with bonaCarnaliaInSeMala := petrusViator.personId = 1 }, rfl, ?_⟩
  intro hB
  rcases thm_II_II_q55_a1 _ hB with ⟨_, _, _, hNonMala, _⟩
  exact hNonMala rfl

/-! ### Mutant 2: `MUT_q55_a2_OmnisPrudentiaCarnisMortale` (`ST II-II, q. 55, a. 2`) -/

/--
@provenance st_id="II-II.q55.a2" locus="obiectio" authorship=HISTORICAL_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PrudentiaCarnis", "PeccatumMortale", "Simpliciter", "SecundumQuid"]
@english_summary "Rigorist counter-position claiming every instance of prudence of the flesh is a mortal sin, collapsing simpliciter vs. secundum quid."
-/
def MUT_q55_a2_OmnisPrudentiaCarnisMortale (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.omnisPrudentiaCarnisEstMortale

theorem MUT_q55_a2_OmnisPrudentiaCarnisMortale_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody M →
      ¬ MUT_q55_a2_OmnisPrudentiaCarnisMortale M := by
  intro M hB hMut
  rcases thm_II_II_q55_a2 M hB with ⟨_, _, _, hNonOmnis, _⟩
  exact hNonOmnis hMut

theorem MUT_q55_a2_OmnisPrudentiaCarnisMortale_counterfeit_sat :
    ∃ M_counter, MUT_q55_a2_OmnisPrudentiaCarnisMortale M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with
    omnisPrudentiaCarnisEstMortale := petrusViator.personId = 1 }, rfl, ?_⟩
  intro hB
  rcases thm_II_II_q55_a2 _ hB with ⟨_, _, _, hNonOmnis, _⟩
  exact hNonOmnis rfl

/-! ### Mutant 3: `MUT_q55_a5_DolusEtFrausIdemRatione` (`ST II-II, q. 55, a. 5`) -/

/--
@provenance st_id="II-II.q55.a5" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Dolus", "Fraus", "IdemRe", "DifferensRatione"]
@english_summary "Counter-position collapsing the conceptual distinction (differens ratione) between dolus and fraus."
-/
def MUT_q55_a5_DolusEtFrausIdemRatione (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.dolusEtFrausSuntIdemPropriaRatione

theorem MUT_q55_a5_DolusEtFrausIdemRatione_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody M →
      ¬ MUT_q55_a5_DolusEtFrausIdemRatione M := by
  intro M hB hMut
  rcases thm_II_II_q55_a5 M hB with ⟨_, _, _, _, hNonIdem, _⟩
  exact hNonIdem hMut

theorem MUT_q55_a5_DolusEtFrausIdemRatione_counterfeit_sat :
    ∃ M_counter, MUT_q55_a5_DolusEtFrausIdemRatione M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with
    dolusEtFrausSuntIdemPropriaRatione := paulusViator.personId = 2 }, rfl, ?_⟩
  intro hB
  rcases thm_II_II_q55_a5 _ hB with ⟨_, _, _, _, hNonIdem, _⟩
  exact hNonIdem rfl

/-! ### Mutant 4: `OBJ_q55_a6_OmnisSollicitudoTemporalisIllicita` (`ST II-II, q. 55, a. 6`) -/

/--
@provenance st_id="II-II.q55.a6" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sollicitudo", "Prudentia"]
@english_summary "Objection claiming even moderate instrumental solicitude about temporal goods is unlawful."
-/
def OBJ_q55_a6_OmnisSollicitudoTemporalisIllicita (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  ¬ M.sollicitudoTemporalisLicita .moderataInstrumentalis

theorem OBJ_q55_a6_OmnisSollicitudoTemporalisIllicita_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody M →
      ¬ OBJ_q55_a6_OmnisSollicitudoTemporalisIllicita M := by
  intro M hB hMut
  rcases thm_II_II_q55_a6 M hB with ⟨_, hMod, _⟩
  exact hMut hMod

theorem OBJ_q55_a6_OmnisSollicitudoTemporalisIllicita_counterfeit_sat :
    ∃ M_counter, OBJ_q55_a6_OmnisSollicitudoTemporalisIllicita M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with
    sollicitudoTemporalisLicita := fun m => m = .inDebitoTempore }, ?_, ?_⟩
  · intro h
    cases h
  · intro hB
    rcases thm_II_II_q55_a6 _ hB with ⟨_, hMod, _⟩
    cases hMod

/-! ### Mutant 5: `MUT_q55_a8_VitiaPrudentiaeSolumExAvaritia` (`ST II-II, q. 55, a. 8`) -/

/--
@provenance st_id="II-II.q55.a8" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Avaritia", "PerSe", "PerAccidens"]
@english_summary "Reductionist counter-position claiming prudence-counterfeiting vices arise always and exclusively from avarice rather than per se principally."
-/
def MUT_q55_a8_VitiaPrudentiaeSolumExAvaritia (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.vitiaPrudentiaeSemperEtSolumExAvaritia

theorem MUT_q55_a8_VitiaPrudentiaeSolumExAvaritia_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody M →
      ¬ MUT_q55_a8_VitiaPrudentiaeSolumExAvaritia M := by
  intro M hB hMut
  rcases thm_II_II_q55_a8 M hB with ⟨_, _, _, _, _, _, _, hNonSolum, _⟩
  exact hNonSolum hMut

theorem MUT_q55_a8_VitiaPrudentiaeSolumExAvaritia_counterfeit_sat :
    ∃ M_counter, MUT_q55_a8_VitiaPrudentiaeSolumExAvaritia M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with
    vitiaPrudentiaeSemperEtSolumExAvaritia := Ω₀.agents.length = 2 }, rfl, ?_⟩
  intro hB
  rcases thm_II_II_q55_a8 _ hB with ⟨_, _, _, _, _, _, _, hNonSolum, _⟩
  exact hNonSolum rfl

/-! ### Mutant 6: `OBJ_q56_a1_PraeceptumSpecialeInDecalogo` (`ST II-II, q. 56, a. 1`) -/

/--
@provenance st_id="II-II.q56.a1" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Iustitia", "Ratio"]
@english_summary "Objection claiming a distinct affirmative precept specifically for prudence is placed in the Decalogue."
-/
def OBJ_q56_a1_PraeceptumSpecialeInDecalogo (M : II_II_Q55_Q56_DePrudentiaState) : Prop :=
  M.praeceptumSpecialeDePrudentiaInDecalogo

theorem OBJ_q56_a1_PraeceptumSpecialeInDecalogo_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody M →
      ¬ OBJ_q56_a1_PraeceptumSpecialeInDecalogo M := by
  intro M hB hMut
  rcases thm_II_II_q56_a1 M hB with ⟨_, _, _, hNonP, _⟩
  exact hNonP hMut

theorem OBJ_q56_a1_PraeceptumSpecialeInDecalogo_counterfeit_sat :
    ∃ M_counter, OBJ_q56_a1_PraeceptumSpecialeInDecalogo M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q55_Q56_DePrudentia.RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with
    praeceptumSpecialeDePrudentiaInDecalogo := Ω₀.eucharistia = true }, rfl, ?_⟩
  intro hB
  rcases thm_II_II_q56_a1 _ hB with ⟨_, _, _, hNonP, _⟩
  exact hNonP rfl

end FormalSumma.Mutants.II_II_Q55_Q56_DePrudentiaMutants
