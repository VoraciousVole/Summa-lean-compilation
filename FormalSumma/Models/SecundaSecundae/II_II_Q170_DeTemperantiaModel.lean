import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q170_DeTemperantia

/-!
@provenance st_id="II-II.q170.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Praeceptum", "Decalogus", "Caritas", "Adulterium", "Gula", "Luxuria", "VirtusAnnexa", "SecundumSe", "SecundumEffectum", "Superbia", "Humilitas", "Mansuetudo", "Modestia", "PerSeNotum", "QuoadSe", "QuoadNos", "Simpliciter", "SecundumQuid"]
@english_summary "Canonical Thomistic model witness grounded in Omega_0 (petrusViator, paulusViator, omega0Ontologia) proving satisfiability and non-triviality of RespondeoBody for ST II-II q. 170 (De praeceptis temperantiae et virtutum ei annexarum)."
-/
namespace FormalSumma.Models.II_II_Q170_DeTemperantiaModel

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q170_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q170_DeTemperantia

/-- Canonical Thomistic universe witness `Ω₀` (`|agents| > 1`). -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Witness universe equals `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- `@non_trivial_witness`: `Ω₀` has strictly more than one distinct rational agent (`|D| > 1`). -/
theorem witness_non_trivial_distinct_agents :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 :=
  ⟨omega0_non_trivial_agents, by decide⟩

/-- `@non_trivial_witness`: `omega0Ontologia` separates `ActusPurus` from created grades and `speciesEucharisticaSineSubiecto` from `albedoInhaerens`. -/
theorem witness_non_trivial_ontology :
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    omega0Ontologia.habetPotentiamPass .angelusMichael ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto := by
  refine ⟨rfl, ?_, omega0_non_trivial_entitates.2⟩
  dsimp [omega0Ontologia]
  decide

/-- Witness `II_II_Q170_DeTemperantiaState` grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState : II_II_Q170_DeTemperantiaState where
  ip := defaultIP

  lexDivina :=
    { estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
      adBonumCommune       := witnessUniverse.agents.length > 1
      aCuraCommunitatis    := paulusViator.graceAndHabits.synderesis = true
      promulgatio          := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      praecipit            := fun r => r = ratio_LexDivina ∨ r = ratio_Adulterium }

  ordoModalis :=
    { necessariumAbsolute       := fun p => p ∧ False
      necessariumExSuppositione := fun p => p
      conveniens                := fun p => p
      possibile                 := fun p => p
      abs_impl_supp             := fun _ h => h.1
      supp_impl_poss            := fun _ h => h
      conv_impl_poss            := fun _ h => h }

  relIusConiugale :=
    { ipsaResIusta := fun r =>
        r = ratio_PotestasCorporisConiugis ∧ paulusViator.ecclesialBonds.matrimony = true
      ratioIuris   := fun l r =>
        l = ratio_LexDivina ∧ r = ratio_PotestasCorporisConiugis
      species      := fun r =>
        if r = ratio_PotestasCorporisConiugis then .iusNaturale else .iusPositivum
      estAlteritas := fun r =>
        r = ratio_PotestasCorporisConiugis ∧ petrusViator ≠ paulusViator }

  qualGulaIniuria :=
    { simpliciter  := fun r => r = ratio_Adulterium
      secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_GulaEtStuprum }

  distAnnexaeConsiderationes :=
    { idemRe           := fun a b => a = b
      differensRatione := fun a b => a ≠ b }

  perSeNotumSuperbiae :=
    { quoadSe  := omega0Ontologia.habetPotentiamPass .angelusMichael
      quoadNos := petrusViator = paulusViator }

  causalitasAdulteriiAdProximos  := .perSe
  causalitasAudaciaeAdHomicidium := .perAccidens
  derivatioDecalogi              := .conclusioExPrincipiis
  derivatioUsusTemperantiae      := .determinatio
  mediumTemperantiae             := .mediumRationis
  genusActusTemperantiae         := .actusHumanus

  -- II-II.q170.a1 propositions grounded in Ω₀
  q170_a1_finisPraeceptiCaritasDeiEtProximi :=
    petrusViator.graceAndHabits.charity = true ∧ petrusViator ≠ paulusViator
  q170_a1_decalogusContinetDirectiusOrdinataAdCaritatem :=
    petrusViator.graceAndHabits.charity = true
  q170_a1_adulteriumDirecteLaeditDilectionemProximi :=
    paulusViator.ecclesialBonds.matrimony = true ∧ petrusViator ≠ paulusViator
  q170_a1_adulteriumProhibeturOpereEtConcupiscentia :=
    paulusViator.ecclesialBonds.matrimony = true
  q170_a1_fortitudinisVitiaNonDirecteContraProximos :=
    CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  q170_a1_gulaNonInfertEandemIniuriamProximo :=
    ratio_GulaEtStuprum ≠ ratio_Adulterium
  q170_a1_virHabetPotestatemCorporisUxoris :=
    paulusViator.ecclesialBonds.matrimony = true
  q170_a1_ususTemperantiaeVariaturSecundumTempora :=
    DerivatioLegis.determinatio ≠ DerivatioLegis.conclusioExPrincipiis
  q170_a1_locusProhibendiAdulterium := .praeceptumNegativumDecalogi
  q170_a1_locusUsusAffirmativi     := .praeceptumAffirmativumVariabile
  q170_a1_nullumPraeceptumTemperantiaeInDecalogo :=
    petrusViator = paulusViator
  q170_a1_gulaEtOmnisLuxuriaAequeInDecalogo :=
    ratio_GulaEtStuprum = ratio_Adulterium
  q170_a1_affirmativaTemperantiaeFixaInDecalogo :=
    DerivatioLegis.determinatio = DerivatioLegis.conclusioExPrincipiis

  -- II-II.q170.a2 propositions grounded in Ω₀
  q170_a2_annexaeDupliciterConsiderantur :=
    ratio_AnnexaeSecundumSe ≠ ratio_AnnexaeSecundumEffectus
  q170_a2_secundumSeNonDirectaHabitudoAdDeumVelProx :=
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei
  q170_a2_secundumEffectusVitiaCausantActusProhibitos :=
    witnessUniverse.agents.length > 1
  q170_a2_iraCausaHomicidiiEtSuperbiaContraParentes :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  q170_a2_superbiaLatensInCordeNonPerSeNotaQuoadNos :=
    omega0Ontologia.habetPotentiamPass .angelusMichael ∧ petrusViator ≠ paulusViator
  q170_a2_humilitasEtMansuetudoPraesupponuntLegem :=
    petrusViator.graceAndHabits.synderesis = true
  q170_a2_immodestiaNonLaeditSecundumSpeciemActus :=
    ratio_ImmodestiaExterna ≠ ratio_Adulterium
  q170_a2_modusSecundumSe       := .secundumSe
  q170_a2_modusSecundumEffectus := .secundumEffectus
  q170_a2_annexaeSecundumSeHabentDirectamHabitudinem :=
    MediumVirtutis.mediumRationis = MediumVirtutis.mediumRei
  q170_a2_superbiaManifestePerSeNotaQuoadNos :=
    petrusViator = paulusViator
  q170_a2_immodestiaLaeditProximumSecundumSpeciem :=
    ratio_ImmodestiaExterna = ratio_Adulterium

  -- Bijective Disputatio graph for II-II.q170.a1 and II-II.q170.a2
  numObiectiones := fun aid =>
    if aid = id_II_II_q170_a1 ∨ aid = id_II_II_q170_a2 then 3 else 0
  numSedContra := fun aid =>
    if aid = id_II_II_q170_a1 ∨ aid = id_II_II_q170_a2 then 1 else 0
  numResponsiones := fun aid =>
    if aid = id_II_II_q170_a1 ∨ aid = id_II_II_q170_a2 then 3 else 0
  resolvit := fun aid obj res modus =>
    (aid = id_II_II_q170_a1 ∧
      ((obj = 1 ∧ res = 1 ∧ modus = .refutedPremise) ∨
       (obj = 2 ∧ res = 2 ∧ modus = .refutedPremise) ∨
       (obj = 3 ∧ res = 3 ∧ modus = .refutedPremise))) ∨
    (aid = id_II_II_q170_a2 ∧
      ((obj = 1 ∧ res = 1 ∧ modus = .distinguishedSecundumQuid) ∨
       (obj = 2 ∧ res = 2 ∧ modus = .refutedPremise) ∨
       (obj = 3 ∧ res = 3 ∧ modus = .refutedPremise)))
  estArticulusNonBijectivus := fun _ => False

/-- Witness proof that `witnessState` satisfies the full adjudicated `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_⟩
  · refine ⟨⟨rfl, by dsimp [witnessState]; decide, rfl, rfl⟩, rfl, rfl, rfl, rfl,
      ⟨rfl, rfl⟩, ⟨rfl, omega0_non_trivial_agents⟩, rfl, ?_, ⟨rfl, rfl⟩,
      rfl, ⟨rfl, omega0_non_trivial_agents⟩, rfl, ⟨rfl, omega0_non_trivial_agents⟩,
      rfl, ?_, ?_, rfl, ?_, rfl, rfl, ?_, ?_, ?_, ?_⟩
    · dsimp [witnessState]; decide
    · intro h; cases h
    · dsimp [witnessState]; decide
    · dsimp [witnessState]; decide
    · exact omega0_non_trivial_agents
    · dsimp [witnessState]; decide
    · intro h; cases h
    · refine ⟨id, by decide, by decide, by decide, ?_, ?_, ?_⟩
      · exact Or.inl ⟨rfl, Or.inl ⟨rfl, rfl, rfl⟩⟩
      · exact Or.inl ⟨rfl, Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)⟩
      · exact Or.inl ⟨rfl, Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)⟩
  · refine ⟨rfl, rfl, rfl, ?_, ?_, omega0_non_trivial_agents,
      ?_, ?_, by dsimp [witnessState]; decide, ?_, ⟨?_, omega0_non_trivial_agents⟩,
      rfl, ?_, rfl, rfl, ?_, omega0_non_trivial_agents, ?_, ?_⟩
    · dsimp [witnessState]; decide
    · exact witness_non_trivial_ontology.2.1
    · dsimp [witnessState]; decide
    · intro h; cases h
    · intro h; cases h
    · exact witness_non_trivial_ontology.2.1
    · dsimp [witnessState]; decide
    · intro h; cases h
    · dsimp [witnessState]; decide
    · refine ⟨id, by decide, by decide, by decide, ?_, ?_, ?_⟩
      · exact Or.inr ⟨rfl, Or.inl ⟨rfl, rfl, rfl⟩⟩
      · exact Or.inr ⟨rfl, Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)⟩
      · exact Or.inr ⟨rfl, Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)⟩

end FormalSumma.Models.II_II_Q170_DeTemperantiaModel
