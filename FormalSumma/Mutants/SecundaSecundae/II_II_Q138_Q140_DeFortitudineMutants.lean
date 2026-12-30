import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q138_Q140_DeFortitudine

/-!
@provenance st_id="II-II.q138.a1" locus="obiectio" authorship=OBJECTION_MUTANT register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Perseverantia", "Mollities", "Pertinacia", "Donum", "Beatitudo", "Praeceptum", "Virtus", "LexDivina"]
@english_summary "Adversarial counter-models and objection mutants for ST II-II qq. 138-140, proving both refutation by RespondeoBody and counterfeit satisfiability over CanonicalThomisticUniverse Ω₀ without importing the positive Model."
-/
namespace FormalSumma.Mutants.II_II_Q138_Q140_DeFortitudineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q138_Q140_DeFortitudine
open FormalSumma.Adjudicated.II_II_Q138_Q140_DeFortitudine

/-- Local `OrdoModalis` baseline grounded in `Ω₀` for counterfeit-satisfiability constructions. -/
private def counterfeitOrdoModalis (collapseAbs : Bool) : OrdoModalis where
  necessariumAbsolute       := fun p => if collapseAbs then p else petrusViator = paulusViator
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => by
    cases collapseAbs
    · exact False.elim (omega0_non_trivial_agents h)
    · exact h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Local `Lex Ratio` baseline grounded in `Ω₀`. -/
private def counterfeitLexDivina : Lex Ratio where
  estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
  adBonumCommune       := Ω₀.agents.length > 1
  aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
  promulgatio          := Ω₀.eucharistia = true
  praecipit            := fun r => r = ratio_LexDivinaFortitudo

/-- Local baseline state grounded in `Ω₀`, `petrusViator`, and `paulusViator` (no import of Model). -/
private def counterfeitBase : II_II_Q138_Q140_DeFortitudineState where
  ip := defaultIP
  ordoModalis := counterfeitOrdoModalis false
  lexDivina := counterfeitLexDivina
  mediumPerseverantiae := .mediumRationis
  qualMollities :=
    { simpliciter  := fun r => r = ratio_Mollities
      secundumQuid := fun m r => m = .perSe ∧ r = ratio_Mollities }
  qualTolerantia :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun sv r => sv = .inVia ∧ r = ratio_TolerantiaArduorum }
  distFortitudoDonum :=
    { idemRe          := fun a b => a = b
      differensRatione := fun a b => a ≠ b }
  genusActusHumani := .actusHumanus
  q138_a1_perseverantiaNonReceditABonoPropterTolerantiam   := petrusViator.graceAndHabits.acquiredJustice = true
  q138_a1_mollitiesOpponiturPerseverantiaePerDefectum      := petrusViator ≠ paulusViator
  q138_a1_mollitiesFacileCeditTristitiaeEtLaboribus        := paulusViator.statusViae = .inVia
  q138_a1_mollitiesDistinguiturAbIntemperantia             := petrusViator.statusViae = .inVia
  q138_a1_modusOppositionisMollitiei                       := .perDefectumMollities
  q138_a1_mollitiesNonOpponiturPerseverantiae              := petrusViator = paulusViator
  q138_a2_pertinaciaOpponiturPerseverantiaePerExcessum     := petrusViator ≠ paulusViator
  q138_a2_pertinaxImpudenterTenetPropositumPraeterRationem := paulusViator.graceAndHabits.synderesis = true
  q138_a2_pertinaciaExInaniGloriaEtObstinatione            := Ω₀.agents.length > 1
  q138_a2_perseverantiaTenetBonumSecundumRegulamRationis   := petrusViator.graceAndHabits.synderesis = true
  q138_a2_modusOppositionisPertinaciae                     := .perExcessumPertinacia
  q138_a2_pertinaciaEstIdenticaPerseverantiae              := petrusViator = paulusViator
  q139_a1_fortitudoImportatFirmitatemAnimi                 := petrusViator.graceAndHabits.infusedVirtues = true
  q139_a1_fortitudoEstDonumSpiritusSancti                  := petrusViator.graceAndHabits.sanctifyingGrace = true
  q139_a1_virtusHumanaNonSufficitAdOmniaPericulaSuperanda  := paulusViator.graceAndHabits.infusedVirtues = false
  q139_a1_donumMovetPerInstinctumSpiritusSanctiAdVitam     := petrusViator.graceAndHabits.charity = true
  q139_a1_principiumVirtutis                               := .ratioHumanaVirtus
  q139_a1_principiumDoni                                   := .instinctusSpiritusSanctiDonum
  q139_a1_fortitudoVirtusSufficitSineDonoSpiritusSancti    := petrusViator = paulusViator
  q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono     := petrusViator.graceAndHabits.acquiredJustice = true
  q139_a2_beatitudinesAdaptanturOrdineEtConvenientia       := Ω₀.eucharistia = true
  q139_a2_esuriesIustitiaeImplicatDesideriumArduumBoni     := petrusViator.graceAndHabits.charity = true
  q139_a2_fructusPatientiaEtLonganimitasRespondent         := petrusViator.characters.confirmation = true
  q139_a2_fructusNonRespondentDonoFortitudinis             := petrusViator = paulusViator
  q140_a1_praeceptaFortitudinisConvenienterTraduntur       := petrusViator.statusViae = .inVia
  q140_a1_praeceptaLegisOrdinanturAdFinemLegislatoris      := petrusViator.ecclesialBonds.jurisdiction = true
  q140_a1_lexDivinaOrdinatAdBeatitudinemRemovendoTimorem   := petrusViator.statusViae = .inVia
  q140_a1_continetPraeceptaAffirmativaEtNegativa           := Ω₀.agents.length = 2
  q140_a1_speciesPraeceptiDeTimoreDei                      := .praeceptumAffirmativum
  q140_a1_speciesPraeceptiDeNonTimendoHomines              := .praeceptumNegativum
  q140_a1_lexDivinaOmittitPraeceptaFortitudinis            := petrusViator = paulusViator
  q140_a2_praeceptaPartiumFortitudinisConvenienter         := petrusViator.characters.baptism = true
  q140_a2_lexDivinaPerfecteInformatAdRecteVivendum         := petrusViator.graceAndHabits.synderesis = true
  q140_a2_necessariaeVirtutesSecundariaeEtAnnexae          := petrusViator.ecclesialBonds.vows = true
  q140_a2_praeceptaDePatientiaEtPerseverantiaTraduntur     := paulusViator.characters.baptism = true
  q140_a2_lexDivinaTraditTantumPrincipaliaSinePartibus     := petrusViator = paulusViator
  numObiectiones              := fun _ => 3
  numSedContra                := fun a => if a = id_II_II_q140_a2 then 0 else 1
  numResponsiones             := fun _ => 3
  resolvit                    := fun _ o r m => o = r ∧ m = .refutedPremise
  estArticulusNonBijectivus   := fun _ => petrusViator = paulusViator

/-! ### Mutant 1: `OBJ_q138_a1_mollities_non_opponitur` -/

/-- Objection mutant (`ST II-II, q. 138, a. 1, obj. 1-3`): denies that effeminacy (*mollities*) opposes perseverance by defect. -/
def OBJ_q138_a1_mollities_non_opponitur (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  M.q138_a1_mollitiesNonOpponiturPerseverantiae ∧
  M.q138_a1_modusOppositionisMollitiei = .perExcessumPertinacia

theorem OBJ_q138_a1_mollities_non_opponitur_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q138_a1_mollities_non_opponitur M := by
  intro M hB hM
  exact (thm_II_II_q138_a1 M hB).2.2.2.2.2.2.1 hM.1

theorem OBJ_q138_a1_mollities_non_opponitur_counterfeit_sat :
    ∃ M_counter, OBJ_q138_a1_mollities_non_opponitur M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : II_II_Q138_Q140_DeFortitudineState :=
    { counterfeitBase with
      q138_a1_mollitiesNonOpponiturPerseverantiae := petrusViator.statusViae = .inVia
      q138_a1_modusOppositionisMollitiei := .perExcessumPertinacia }
  have hSat : OBJ_q138_a1_mollities_non_opponitur M_c := ⟨rfl, rfl⟩
  exact ⟨M_c, hSat, fun hB => OBJ_q138_a1_mollities_non_opponitur_refuted M_c hB hSat⟩

/-! ### Mutant 2: `MUT_q138_a2_pertinacia_identica_perseverantiae` -/

/-- Counter-position (`ST II-II, q. 138, a. 2, obj. 1-3`): conflates obstinate pertinacity with rational perseverance. -/
def MUT_q138_a2_pertinacia_identica_perseverantiae (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  M.q138_a2_pertinaciaEstIdenticaPerseverantiae ∧
  M.q138_a2_modusOppositionisPertinaciae = .mediumRationisPerseverantia

theorem MUT_q138_a2_pertinacia_identica_perseverantiae_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q138_a2_pertinacia_identica_perseverantiae M := by
  intro M hB hM
  exact (thm_II_II_q138_a2 M hB).2.2.2.2.2.2.1 hM.1

theorem MUT_q138_a2_pertinacia_identica_perseverantiae_counterfeit_sat :
    ∃ M_counter, MUT_q138_a2_pertinacia_identica_perseverantiae M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : II_II_Q138_Q140_DeFortitudineState :=
    { counterfeitBase with
      q138_a2_pertinaciaEstIdenticaPerseverantiae := petrusViator.statusViae = .inVia
      q138_a2_modusOppositionisPertinaciae := .mediumRationisPerseverantia }
  have hSat : MUT_q138_a2_pertinacia_identica_perseverantiae M_c := ⟨rfl, rfl⟩
  exact ⟨M_c, hSat, fun hB => MUT_q138_a2_pertinacia_identica_perseverantiae_refuted M_c hB hSat⟩

/-! ### Mutant 3: `MUT_q139_a1_pelagian_virtus_sufficit` -/

/-- Pelagian / naturalistic mutant (`ST II-II, q. 139, a. 1, obj. 1-3`): claims natural human fortitude suffices without the Gift of the Holy Spirit. -/
def MUT_q139_a1_pelagian_virtus_sufficit (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  M.q139_a1_fortitudoVirtusSufficitSineDonoSpiritusSancti ∧
  M.q139_a1_principiumDoni = .ratioHumanaVirtus

theorem MUT_q139_a1_pelagian_virtus_sufficit_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q139_a1_pelagian_virtus_sufficit M := by
  intro M hB hM
  exact (thm_II_II_q139_a1 M hB).2.2.2.2.2.2.2.2.1 hM.1

theorem MUT_q139_a1_pelagian_virtus_sufficit_counterfeit_sat :
    ∃ M_counter, MUT_q139_a1_pelagian_virtus_sufficit M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : II_II_Q138_Q140_DeFortitudineState :=
    { counterfeitBase with
      q139_a1_fortitudoVirtusSufficitSineDonoSpiritusSancti := petrusViator.graceAndHabits.acquiredJustice = true
      q139_a1_principiumDoni := .ratioHumanaVirtus }
  have hSat : MUT_q139_a1_pelagian_virtus_sufficit M_c := ⟨rfl, rfl⟩
  exact ⟨M_c, hSat, fun hB => MUT_q139_a1_pelagian_virtus_sufficit_refuted M_c hB hSat⟩

/-! ### Mutant 4: `OBJ_q139_a2_fructus_non_respondent` -/

/-- Objection mutant (`ST II-II, q. 139, a. 2, obj. 1-3`): denies the correspondence of patience/longanimity to the Gift of fortitude and collapses fittingness into absolute necessity. -/
def OBJ_q139_a2_fructus_non_respondent (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  M.q139_a2_fructusNonRespondentDonoFortitudinis ∧
  M.ordoModalis.necessariumAbsolute M.q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono

theorem OBJ_q139_a2_fructus_non_respondent_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q139_a2_fructus_non_respondent M := by
  intro M hB hM
  exact (thm_II_II_q139_a2 M hB).2.2.2.2.1 hM.1

theorem OBJ_q139_a2_fructus_non_respondent_counterfeit_sat :
    ∃ M_counter, OBJ_q139_a2_fructus_non_respondent M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : II_II_Q138_Q140_DeFortitudineState :=
    { counterfeitBase with
      ordoModalis := counterfeitOrdoModalis true
      q139_a2_fructusNonRespondentDonoFortitudinis := petrusViator.characters.confirmation = true }
  have hSat : OBJ_q139_a2_fructus_non_respondent M_c := ⟨rfl, rfl⟩
  exact ⟨M_c, hSat, fun hB => OBJ_q139_a2_fructus_non_respondent_refuted M_c hB hSat⟩

/-! ### Mutant 5: `OBJ_q140_a1_lex_divina_omittit_praecepta` -/

/-- Objection mutant (`ST II-II, q. 140, a. 1, obj. 1-3`): claims Divine Law omits precepts of fortitude and treats the precept of fearing God as purely negative. -/
def OBJ_q140_a1_lex_divina_omittit_praecepta (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  M.q140_a1_lexDivinaOmittitPraeceptaFortitudinis ∧
  M.q140_a1_speciesPraeceptiDeTimoreDei = .praeceptumNegativum

theorem OBJ_q140_a1_lex_divina_omittit_praecepta_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q140_a1_lex_divina_omittit_praecepta M := by
  intro M hB hM
  exact (thm_II_II_q140_a1 M hB).2.2.2.2.2.2.2.2.2.2.1 hM.1

theorem OBJ_q140_a1_lex_divina_omittit_praecepta_counterfeit_sat :
    ∃ M_counter, OBJ_q140_a1_lex_divina_omittit_praecepta M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : II_II_Q138_Q140_DeFortitudineState :=
    { counterfeitBase with
      q140_a1_lexDivinaOmittitPraeceptaFortitudinis := petrusViator.statusViae = .inVia
      q140_a1_speciesPraeceptiDeTimoreDei := .praeceptumNegativum }
  have hSat : OBJ_q140_a1_lex_divina_omittit_praecepta M_c := ⟨rfl, rfl⟩
  exact ⟨M_c, hSat, fun hB => OBJ_q140_a1_lex_divina_omittit_praecepta_refuted M_c hB hSat⟩

/-! ### Mutant 6: `MUT_q140_a2_tantum_principalia_sine_partibus` -/

/-- Counter-position (`ST II-II, q. 140, a. 2, obj. 1-3`): restricts Divine Law to principal fortitude while omitting precepts of patience and perseverance. -/
def MUT_q140_a2_tantum_principalia_sine_partibus (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  M.q140_a2_lexDivinaTraditTantumPrincipaliaSinePartibus ∧
  M.estArticulusNonBijectivus id_II_II_q140_a2

theorem MUT_q140_a2_tantum_principalia_sine_partibus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q140_a2_tantum_principalia_sine_partibus M := by
  intro M hB hM
  exact (thm_II_II_q140_a2 M hB).2.2.2.2.1 hM.1

theorem MUT_q140_a2_tantum_principalia_sine_partibus_counterfeit_sat :
    ∃ M_counter, MUT_q140_a2_tantum_principalia_sine_partibus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : II_II_Q138_Q140_DeFortitudineState :=
    { counterfeitBase with
      q140_a2_lexDivinaTraditTantumPrincipaliaSinePartibus := petrusViator.characters.baptism = true
      estArticulusNonBijectivus := fun a => a = id_II_II_q140_a2 }
  have hSat : MUT_q140_a2_tantum_principalia_sine_partibus M_c := ⟨rfl, rfl⟩
  exact ⟨M_c, hSat, fun hB => MUT_q140_a2_tantum_principalia_sine_partibus_refuted M_c hB hSat⟩

end FormalSumma.Mutants.II_II_Q138_Q140_DeFortitudineMutants
