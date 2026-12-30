import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q138_Q140_DeFortitudine

/-!
@provenance st_id="II-II.q138.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Perseverantia", "Mollities", "Pertinacia", "Donum", "Beatitudo", "Praeceptum", "Virtus", "Lex", "LexDivina", "BonumCommune", "MediumRationis", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Conveniens", "Possibile", "PerSe", "PerAccidens"]
@english_summary "Semantic consistency witness model for ST II-II qq. 138-140 (De vitiis oppositis perseverantiae, de dono fortitudinis, et de praeceptis fortitudinis), grounding II_II_Q138_Q140_DeFortitudineState in CanonicalThomisticUniverse Ω₀ and proving RespondeoBody."
-/
namespace FormalSumma.Models.II_II_Q138_Q140_DeFortitudineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q138_Q140_DeFortitudine
open FormalSumma.Adjudicated.II_II_Q138_Q140_DeFortitudine

/-- Canonical Thomistic universe `Ω₀` witnessing consistency of `II_II_Q138_Q140_DeFortitudine`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Equality binding `witnessUniverse` strictly to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` equals `Ω₀`, whose rational agent domain has cardinality `> 1`
(`petrusViator ≠ paulusViator` and `witnessUniverse.agents.length > 1`), while `omega0Ontologia`
separates distinct ontological grades (`actusPurusDeus` vs `substantiaCompositaRationalis`).
-/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus (.homo petrusViator) ≠ omega0Ontologia.gradus .deusActusPurus :=
  ⟨omega0_non_trivial_agents, by decide, by decide⟩

/-- Canonical `OrdoModalis` witness separating `conveniens` and `necessariumExSuppositione` from `necessariumAbsolute`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => petrusViator = paulusViator
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim (omega0_non_trivial_agents h)
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Canonical `Lex Ratio` witness satisfying `estLexVera` and commanding `ratio_LexDivinaFortitudo`. -/
def witnessLexDivina : Lex Ratio where
  estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
  adBonumCommune       := witnessUniverse.agents.length > 1
  aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
  promulgatio          := witnessUniverse.eucharistia = true
  praecipit            := fun r => r = ratio_LexDivinaFortitudo ∧ petrusViator.statusViae = .inVia

/-- Canonical `II_II_Q138_Q140_DeFortitudineState` grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState : II_II_Q138_Q140_DeFortitudineState where
  ip := defaultIP
  ordoModalis := witnessOrdoModalis
  lexDivina := witnessLexDivina
  mediumPerseverantiae := .mediumRationis
  qualMollities :=
    { simpliciter  := fun r => r = ratio_Mollities ∧ petrusViator.statusViae = .inVia
      secundumQuid := fun m r => m = .perSe ∧ r = ratio_Mollities }
  qualTolerantia :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun sv r => sv = petrusViator.statusViae ∧ r = ratio_TolerantiaArduorum }
  distFortitudoDonum :=
    { idemRe          := fun a b => a = b
      differensRatione := fun a b => a ≠ b }
  genusActusHumani := .actusHumanus

  -- Quaestio 138
  q138_a1_perseverantiaNonReceditABonoPropterTolerantiam :=
    petrusViator.graceAndHabits.acquiredJustice = true
  q138_a1_mollitiesOpponiturPerseverantiaePerDefectum :=
    petrusViator.personId ≠ paulusViator.personId
  q138_a1_mollitiesFacileCeditTristitiaeEtLaboribus :=
    paulusViator.statusViae = .inVia
  q138_a1_mollitiesDistinguiturAbIntemperantia :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  q138_a1_modusOppositionisMollitiei := .perDefectumMollities
  q138_a1_mollitiesNonOpponiturPerseverantiae := petrusViator = paulusViator

  q138_a2_pertinaciaOpponiturPerseverantiaePerExcessum :=
    petrusViator ≠ paulusViator
  q138_a2_pertinaxImpudenterTenetPropositumPraeterRationem :=
    paulusViator.graceAndHabits.synderesis = true
  q138_a2_pertinaciaExInaniGloriaEtObstinatione :=
    witnessUniverse.agents.length > 1
  q138_a2_perseverantiaTenetBonumSecundumRegulamRationis :=
    petrusViator.graceAndHabits.synderesis = true
  q138_a2_modusOppositionisPertinaciae := .perExcessumPertinacia
  q138_a2_pertinaciaEstIdenticaPerseverantiae := petrusViator = paulusViator

  -- Quaestio 139
  q139_a1_fortitudoImportatFirmitatemAnimi :=
    petrusViator.graceAndHabits.infusedVirtues = true
  q139_a1_fortitudoEstDonumSpiritusSancti :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  q139_a1_virtusHumanaNonSufficitAdOmniaPericulaSuperanda :=
    paulusViator.graceAndHabits.infusedVirtues = false
  q139_a1_donumMovetPerInstinctumSpiritusSanctiAdVitam :=
    petrusViator.graceAndHabits.charity = true
  q139_a1_principiumVirtutis := .ratioHumanaVirtus
  q139_a1_principiumDoni := .instinctusSpiritusSanctiDonum
  q139_a1_fortitudoVirtusSufficitSineDonoSpiritusSancti := petrusViator = paulusViator

  q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono :=
    petrusViator.graceAndHabits.acquiredJustice = true ∧ petrusViator.graceAndHabits.infusedVirtues = true
  q139_a2_beatitudinesAdaptanturOrdineEtConvenientia :=
    witnessUniverse.eucharistia = true
  q139_a2_esuriesIustitiaeImplicatDesideriumArduumBoni :=
    petrusViator.graceAndHabits.charity = true
  q139_a2_fructusPatientiaEtLonganimitasRespondent :=
    petrusViator.characters.confirmation = true
  q139_a2_fructusNonRespondentDonoFortitudinis := petrusViator = paulusViator

  -- Quaestio 140
  q140_a1_praeceptaFortitudinisConvenienterTraduntur :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q140_a1_praeceptaLegisOrdinanturAdFinemLegislatoris :=
    petrusViator.ecclesialBonds.jurisdiction = true
  q140_a1_lexDivinaOrdinatAdBeatitudinemRemovendoTimorem :=
    petrusViator.statusViae = .inVia
  q140_a1_continetPraeceptaAffirmativaEtNegativa :=
    witnessUniverse.agents.length = 2
  q140_a1_speciesPraeceptiDeTimoreDei := .praeceptumAffirmativum
  q140_a1_speciesPraeceptiDeNonTimendoHomines := .praeceptumNegativum
  q140_a1_lexDivinaOmittitPraeceptaFortitudinis := petrusViator = paulusViator

  q140_a2_praeceptaPartiumFortitudinisConvenienter :=
    petrusViator.characters.baptism = true
  q140_a2_lexDivinaPerfecteInformatAdRecteVivendum :=
    petrusViator.graceAndHabits.synderesis = true
  q140_a2_necessariaeVirtutesSecundariaeEtAnnexae :=
    petrusViator.ecclesialBonds.vows = true
  q140_a2_praeceptaDePatientiaEtPerseverantiaTraduntur :=
    paulusViator.characters.baptism = true
  q140_a2_lexDivinaTraditTantumPrincipaliaSinePartibus := petrusViator = paulusViator

  -- Disputatio topology (6 bijective articles; q140.a2 has 0 Sed Contra)
  numObiectiones := fun _ => 3
  numSedContra := fun a => if a = id_II_II_q140_a2 then 0 else 1
  numResponsiones := fun _ => 3
  resolvit := fun a o r m =>
    o = r ∧
    if a = id_II_II_q138_a1 then
      (o = 1 ∧ m = .distinguishedSecundumQuid) ∨
      (o = 2 ∧ m = .refutedPremise) ∨
      (o = 3 ∧ m = .distinguishedSecundumQuid)
    else
      m = .refutedPremise
  estArticulusNonBijectivus := fun _ => petrusViator = paulusViator

/--
@provenance st_id="II-II.q138.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Perseverantia", "Mollities", "Pertinacia", "Donum", "Beatitudo", "Praeceptum"]
@english_summary "Proves that the Ω₀-grounded witnessState satisfies the entire adjudicated RespondeoBody for ST II-II qq. 138-140."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- clause_q138_a1
    refine ⟨rfl, rfl, by dsimp [witnessState]; decide, rfl, rfl, rfl, omega0_non_trivial_agents, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ?_⟩
    refine ⟨omega0_non_trivial_agents, rfl, rfl, rfl, ?_, ?_, ?_⟩
    · exact ⟨rfl, Or.inl ⟨rfl, rfl⟩⟩
    · exact ⟨rfl, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩
    · exact ⟨rfl, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩
  · -- clause_q138_a2
    refine ⟨omega0_non_trivial_agents, rfl, by dsimp [witnessState, witnessUniverse]; decide, rfl, rfl, omega0_non_trivial_agents, ?_⟩
    refine ⟨omega0_non_trivial_agents, rfl, by decide, rfl, ?_, ?_, ?_⟩ <;>
      exact ⟨rfl, by decide⟩
  · -- clause_q139_a1
    refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, by dsimp [witnessState]; decide, omega0_non_trivial_agents, ?_⟩
    refine ⟨omega0_non_trivial_agents, rfl, by decide, rfl, ?_, ?_, ?_⟩ <;>
      exact ⟨rfl, by decide⟩
  · -- clause_q139_a2
    refine ⟨⟨rfl, rfl⟩, rfl, rfl, rfl, omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      omega0_non_trivial_agents, omega0_non_trivial_agents, ⟨rfl, rfl⟩, ?_⟩
    refine ⟨omega0_non_trivial_agents, rfl, by decide, rfl, ?_, ?_, ?_⟩ <;>
      exact ⟨rfl, by decide⟩
  · -- clause_q140_a1
    refine ⟨⟨rfl, by dsimp [witnessState, witnessLexDivina, witnessUniverse]; decide, rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      omega0_non_trivial_agents, ?_⟩
    refine ⟨omega0_non_trivial_agents, rfl, by decide, rfl, ?_, ?_, ?_⟩ <;>
      exact ⟨rfl, by decide⟩
  · -- clause_q140_a2
    refine ⟨rfl, rfl, rfl, rfl, omega0_non_trivial_agents, ?_⟩
    refine ⟨omega0_non_trivial_agents, rfl, by decide, rfl, ?_, ?_, ?_⟩ <;>
      exact ⟨rfl, by decide⟩

end FormalSumma.Models.II_II_Q138_Q140_DeFortitudineModel
