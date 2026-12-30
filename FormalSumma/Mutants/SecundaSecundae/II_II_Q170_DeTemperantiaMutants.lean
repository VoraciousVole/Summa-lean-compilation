import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q170_DeTemperantia

/-!
@provenance st_id="II-II.q170.a1" locus="objectio" authorship=OBJECTION_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Praeceptum", "Decalogus", "Adulterium", "Gula", "Luxuria", "VirtusAnnexa", "SecundumSe", "Superbia", "Modestia", "PerSeNotum", "QuoadNos"]
@english_summary "Adversarial mutant suite for ST II-II q. 170 (6 objection counter-positions across II-II.q170.a1 and II-II.q170.a2), each dual-proven to be refuted by RespondeoBody and counterfeit-satisfiable by a concrete counter-model."
-/
namespace FormalSumma.Mutants.II_II_Q170_DeTemperantiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q170_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q170_DeTemperantia

/-- Local baseline state (independent of the Model file) for constructing counterfeit counter-models. -/
private def baseCounterfeitState : II_II_Q170_DeTemperantiaState where
  ip := defaultIP
  lexDivina :=
    { estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
      adBonumCommune       := Ω₀.agents.length > 1
      aCuraCommunitatis    := paulusViator.graceAndHabits.synderesis = true
      promulgatio          := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      praecipit            := fun r => r = ratio_LexDivina }
  ordoModalis :=
    { necessariumAbsolute       := fun p => p ∧ False
      necessariumExSuppositione := fun p => p
      conveniens                := fun p => p
      possibile                 := fun p => p
      abs_impl_supp             := fun _ h => h.1
      supp_impl_poss            := fun _ h => h
      conv_impl_poss            := fun _ h => h }
  relIusConiugale :=
    { ipsaResIusta := fun r => r = ratio_PotestasCorporisConiugis
      ratioIuris   := fun _ _ => False
      species      := fun _ => .iusNaturale
      estAlteritas := fun r => r = ratio_PotestasCorporisConiugis }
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
  q170_a1_finisPraeceptiCaritasDeiEtProximi              := petrusViator ≠ paulusViator
  q170_a1_decalogusContinetDirectiusOrdinataAdCaritatem  := petrusViator ≠ paulusViator
  q170_a1_adulteriumDirecteLaeditDilectionemProximi      := petrusViator ≠ paulusViator
  q170_a1_adulteriumProhibeturOpereEtConcupiscentia      := petrusViator ≠ paulusViator
  q170_a1_fortitudinisVitiaNonDirecteContraProximos      := petrusViator ≠ paulusViator
  q170_a1_gulaNonInfertEandemIniuriamProximo             := petrusViator ≠ paulusViator
  q170_a1_virHabetPotestatemCorporisUxoris               := petrusViator ≠ paulusViator
  q170_a1_ususTemperantiaeVariaturSecundumTempora        := petrusViator ≠ paulusViator
  q170_a1_locusProhibendiAdulterium                      := .praeceptumNegativumDecalogi
  q170_a1_locusUsusAffirmativi                           := .praeceptumAffirmativumVariabile
  q170_a1_nullumPraeceptumTemperantiaeInDecalogo         := petrusViator = paulusViator
  q170_a1_gulaEtOmnisLuxuriaAequeInDecalogo              := petrusViator = paulusViator
  q170_a1_affirmativaTemperantiaeFixaInDecalogo          := petrusViator = paulusViator
  q170_a2_annexaeDupliciterConsiderantur                 := petrusViator ≠ paulusViator
  q170_a2_secundumSeNonDirectaHabitudoAdDeumVelProx      := petrusViator ≠ paulusViator
  q170_a2_secundumEffectusVitiaCausantActusProhibitos    := petrusViator ≠ paulusViator
  q170_a2_iraCausaHomicidiiEtSuperbiaContraParentes      := petrusViator ≠ paulusViator
  q170_a2_superbiaLatensInCordeNonPerSeNotaQuoadNos      := petrusViator ≠ paulusViator
  q170_a2_humilitasEtMansuetudoPraesupponuntLegem        := petrusViator ≠ paulusViator
  q170_a2_immodestiaNonLaeditSecundumSpeciemActus        := petrusViator ≠ paulusViator
  q170_a2_modusSecundumSe                                := .secundumSe
  q170_a2_modusSecundumEffectus                          := .secundumEffectus
  q170_a2_annexaeSecundumSeHabentDirectamHabitudinem     := petrusViator = paulusViator
  q170_a2_superbiaManifestePerSeNotaQuoadNos             := petrusViator = paulusViator
  q170_a2_immodestiaLaeditProximumSecundumSpeciem        := petrusViator = paulusViator
  numObiectiones            := fun _ => 3
  numSedContra              := fun _ => 1
  numResponsiones           := fun _ => 3
  resolvit                  := fun _ _ _ _ => False
  estArticulusNonBijectivus := fun _ => False

/-! ### Mutant 1 (`II-II.q170.a1`, Obj. 1): No temperance precept belongs to the Decalogue -/

/-- Counter-position claiming no precept of temperance is contained in the Decalogue (`ST II-II, q. 170, a. 1, obj. 1`). -/
def OBJ_q170_a1_obj1_NullumPraeceptumTemperantiaeInDecalogo
    (M : II_II_Q170_DeTemperantiaState) : Prop :=
  M.q170_a1_nullumPraeceptumTemperantiaeInDecalogo

theorem OBJ_q170_a1_obj1_NullumPraeceptumTemperantiaeInDecalogo_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q170_a1_obj1_NullumPraeceptumTemperantiaeInDecalogo M := by
  intro M hB hMut
  exact (thm_II_II_q170_a1 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hMut

theorem OBJ_q170_a1_obj1_NullumPraeceptumTemperantiaeInDecalogo_counterfeit_sat :
    ∃ M_counter, OBJ_q170_a1_obj1_NullumPraeceptumTemperantiaeInDecalogo M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q170_DeTemperantiaState :=
    { baseCounterfeitState with
      q170_a1_nullumPraeceptumTemperantiaeInDecalogo := petrusViator ≠ paulusViator }
  have hMut : OBJ_q170_a1_obj1_NullumPraeceptumTemperantiaeInDecalogo M_counter :=
    omega0_non_trivial_agents
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_q170_a1_obj1_NullumPraeceptumTemperantiaeInDecalogo_refuted M_counter hB hMut⟩

/-! ### Mutant 2 (`II-II.q170.a1`, Obj. 2): Gluttony and all lust belong equally in the Decalogue -/

/-- Counter-position equating gluttony and every species of lust with adultery in Decalogue inclusion (`ST II-II, q. 170, a. 1, obj. 2`). -/
def OBJ_q170_a1_obj2_GulaEtOmnisLuxuriaAequeInDecalogo
    (M : II_II_Q170_DeTemperantiaState) : Prop :=
  M.q170_a1_gulaEtOmnisLuxuriaAequeInDecalogo

theorem OBJ_q170_a1_obj2_GulaEtOmnisLuxuriaAequeInDecalogo_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q170_a1_obj2_GulaEtOmnisLuxuriaAequeInDecalogo M := by
  intro M hB hMut
  exact (thm_II_II_q170_a1 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hMut

theorem OBJ_q170_a1_obj2_GulaEtOmnisLuxuriaAequeInDecalogo_counterfeit_sat :
    ∃ M_counter, OBJ_q170_a1_obj2_GulaEtOmnisLuxuriaAequeInDecalogo M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q170_DeTemperantiaState :=
    { baseCounterfeitState with
      q170_a1_gulaEtOmnisLuxuriaAequeInDecalogo := ratio_GulaEtStuprum ≠ ratio_Adulterium }
  have hMut : OBJ_q170_a1_obj2_GulaEtOmnisLuxuriaAequeInDecalogo M_counter := by
    dsimp [OBJ_q170_a1_obj2_GulaEtOmnisLuxuriaAequeInDecalogo, M_counter]
    decide
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_q170_a1_obj2_GulaEtOmnisLuxuriaAequeInDecalogo_refuted M_counter hB hMut⟩

/-! ### Mutant 3 (`II-II.q170.a1`, Obj. 3): Affirmative temperance precepts are fixed in the Decalogue -/

/-- Counter-position claiming affirmative precepts governing the positive use of temperance are fixed in the Decalogue (`ST II-II, q. 170, a. 1, obj. 3`). -/
def OBJ_q170_a1_obj3_AffirmativaTemperantiaeFixaInDecalogo
    (M : II_II_Q170_DeTemperantiaState) : Prop :=
  M.q170_a1_affirmativaTemperantiaeFixaInDecalogo ∧
  M.q170_a1_locusUsusAffirmativi = .praeceptumNegativumDecalogi

theorem OBJ_q170_a1_obj3_AffirmativaTemperantiaeFixaInDecalogo_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q170_a1_obj3_AffirmativaTemperantiaeFixaInDecalogo M := by
  intro M hB hMut
  exact (thm_II_II_q170_a1 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hMut.1

theorem OBJ_q170_a1_obj3_AffirmativaTemperantiaeFixaInDecalogo_counterfeit_sat :
    ∃ M_counter, OBJ_q170_a1_obj3_AffirmativaTemperantiaeFixaInDecalogo M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q170_DeTemperantiaState :=
    { baseCounterfeitState with
      q170_a1_affirmativaTemperantiaeFixaInDecalogo :=
        DerivatioLegis.determinatio ≠ DerivatioLegis.conclusioExPrincipiis
      q170_a1_locusUsusAffirmativi := .praeceptumNegativumDecalogi }
  have hMut : OBJ_q170_a1_obj3_AffirmativaTemperantiaeFixaInDecalogo M_counter := by
    refine ⟨?_, rfl⟩
    dsimp [M_counter]
    decide
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_q170_a1_obj3_AffirmativaTemperantiaeFixaInDecalogo_refuted M_counter hB hMut⟩

/-! ### Mutant 4 (`II-II.q170.a2`, Obj. 1): Annexed virtues *secundum se* bear directly on neighbor-love -/

/-- Counter-position claiming virtues annexed to temperance bear directly on God or neighbor *secundum se* (`ST II-II, q. 170, a. 2, obj. 1`). -/
def OBJ_q170_a2_obj1_AnnexaeSecundumSeHabentDirectamHabitudinem
    (M : II_II_Q170_DeTemperantiaState) : Prop :=
  M.q170_a2_annexaeSecundumSeHabentDirectamHabitudinem

theorem OBJ_q170_a2_obj1_AnnexaeSecundumSeHabentDirectamHabitudinem_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q170_a2_obj1_AnnexaeSecundumSeHabentDirectamHabitudinem M := by
  intro M hB hMut
  exact (thm_II_II_q170_a2 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hMut

theorem OBJ_q170_a2_obj1_AnnexaeSecundumSeHabentDirectamHabitudinem_counterfeit_sat :
    ∃ M_counter, OBJ_q170_a2_obj1_AnnexaeSecundumSeHabentDirectamHabitudinem M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q170_DeTemperantiaState :=
    { baseCounterfeitState with
      q170_a2_annexaeSecundumSeHabentDirectamHabitudinem :=
        MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei }
  have hMut : OBJ_q170_a2_obj1_AnnexaeSecundumSeHabentDirectamHabitudinem M_counter := by
    dsimp [OBJ_q170_a2_obj1_AnnexaeSecundumSeHabentDirectamHabitudinem, M_counter]
    decide
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_q170_a2_obj1_AnnexaeSecundumSeHabentDirectamHabitudinem_refuted M_counter hB hMut⟩

/-! ### Mutant 5 (`II-II.q170.a2`, Obj. 2): Pride is manifestly *per se nota quoad nos* -/

/-- Counter-position claiming pride's inordinateness is manifestly *per se nota quoad nos* (`ST II-II, q. 170, a. 2, obj. 2`). -/
def OBJ_q170_a2_obj2_SuperbiaManifestePerSeNotaQuoadNos
    (M : II_II_Q170_DeTemperantiaState) : Prop :=
  M.q170_a2_superbiaManifestePerSeNotaQuoadNos ∧ M.perSeNotumSuperbiae.quoadNos

theorem OBJ_q170_a2_obj2_SuperbiaManifestePerSeNotaQuoadNos_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q170_a2_obj2_SuperbiaManifestePerSeNotaQuoadNos M := by
  intro M hB hMut
  exact (thm_II_II_q170_a2 M hB).2.2.2.2.2.2.2.1 hMut.2

theorem OBJ_q170_a2_obj2_SuperbiaManifestePerSeNotaQuoadNos_counterfeit_sat :
    ∃ M_counter, OBJ_q170_a2_obj2_SuperbiaManifestePerSeNotaQuoadNos M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q170_DeTemperantiaState :=
    { baseCounterfeitState with
      q170_a2_superbiaManifestePerSeNotaQuoadNos := petrusViator ≠ paulusViator
      perSeNotumSuperbiae :=
        { quoadSe  := omega0Ontologia.habetPotentiamPass .angelusMichael
          quoadNos := petrusViator ≠ paulusViator } }
  have hMut : OBJ_q170_a2_obj2_SuperbiaManifestePerSeNotaQuoadNos M_counter :=
    ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_q170_a2_obj2_SuperbiaManifestePerSeNotaQuoadNos_refuted M_counter hB hMut⟩

/-! ### Mutant 6 (`II-II.q170.a2`, Obj. 3): Immodesty injures the neighbor by act-species -/

/-- Counter-position claiming outward immodesty injures one's neighbor according to the species of its act (`ST II-II, q. 170, a. 2, obj. 3`). -/
def OBJ_q170_a2_obj3_ImmodestiaLaeditProximumSecundumSpeciem
    (M : II_II_Q170_DeTemperantiaState) : Prop :=
  M.q170_a2_immodestiaLaeditProximumSecundumSpeciem

theorem OBJ_q170_a2_obj3_ImmodestiaLaeditProximumSecundumSpeciem_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q170_a2_obj3_ImmodestiaLaeditProximumSecundumSpeciem M := by
  intro M hB hMut
  exact (thm_II_II_q170_a2 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hMut

theorem OBJ_q170_a2_obj3_ImmodestiaLaeditProximumSecundumSpeciem_counterfeit_sat :
    ∃ M_counter, OBJ_q170_a2_obj3_ImmodestiaLaeditProximumSecundumSpeciem M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q170_DeTemperantiaState :=
    { baseCounterfeitState with
      q170_a2_immodestiaLaeditProximumSecundumSpeciem :=
        ratio_ImmodestiaExterna ≠ ratio_Adulterium }
  have hMut : OBJ_q170_a2_obj3_ImmodestiaLaeditProximumSecundumSpeciem M_counter := by
    dsimp [OBJ_q170_a2_obj3_ImmodestiaLaeditProximumSecundumSpeciem, M_counter]
    decide
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_q170_a2_obj3_ImmodestiaLaeditProximumSecundumSpeciem_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.II_II_Q170_DeTemperantiaMutants
