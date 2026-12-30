import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q106_Q108_DeLegeNova

/-!
@provenance st_id="I-II.q106.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Virtus", "Lex", "LexNova", "Gratia", "Ratio", "Motus", "LexVetus", "BonumCommune", "SecundumSe", "Determinatio", "Intentio", "Simpliciter", "SecundumQuid", "Possibile", "Beatitudo", "Consilium", "Conveniens", "PerSe", "PerAccidens", "ActusHumanus", "CausaPrincipalis", "CausaInstrumentalis"]
@english_summary "Adversarial verification suite for I_II_Q106_Q108_DeLegeNova defining 6 authentic Thomistic objection and historical counter-position mutants (ST I-II, qq. 106-108), proving each is refuted by RespondeoBody and counterfeit-satisfiable outside it without importing the Model file."
-/

namespace FormalSumma.Mutants.I_II_Q106_Q108_DeLegeNovaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q106_Q108_DeLegeNova
open FormalSumma.Adjudicated.I_II_Q106_Q108_DeLegeNova

/-- Private modal helper grounded in `Ω₀` for constructing single-field counterfactual states. -/
private def mutantOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ Ω₀.eucharistia = false
  necessariumExSuppositione := fun p => p ∧ Ω₀.eucharistia = true
  conveniens                := fun p => p ∧ petrusViator ∈ Ω₀.agents
  possibile                 := fun p => p
  abs_impl_supp             := fun _ ⟨_, h⟩ => Bool.noConfusion h
  supp_impl_poss            := fun _ ⟨hp, _⟩ => hp
  conv_impl_poss            := fun _ ⟨hp, _⟩ => hp

/-- Private `Ω₀`-grounded baseline state used solely to construct single-field counterfactual witnesses. -/
private def counterfeitBaseline : I_II_Q106_Q108_DeLegeNovaState where
  ip := defaultIP
  lexNova := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune       := Ω₀.agents.length > 1
    aCuraCommunitatis    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    promulgatio          := petrusViator ∈ Ω₀.agents
    praecipit            := fun _ => petrusViator.graceAndHabits.charity = true
  }
  lexVetus := {
    estOrdinatioRationis := paulusViator.graceAndHabits.synderesis = true
    adBonumCommune       := Ω₀.agents.length > 1
    aCuraCommunitatis    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    promulgatio          := paulusViator ∈ Ω₀.agents
    praecipit            := fun _ => paulusViator.statusViae = .inVia
  }
  ordoModalis := mutantOrdoModalis
  disputatioEdge := fun _ _ _ _ => petrusViator ≠ paulusViator
  denominatioAPotissimo :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  lexNovaEstIndita := {
    simpliciter := fun f => match f with
      | .lexInditaGratiaSpiritusSancti => petrusViator.graceAndHabits.sanctifyingGrace = true
      | .lexScriptaLitteraEvangelii   => paulusViator.graceAndHabits.sanctifyingGrace = true
    secundumQuid := fun _ f => match f with
      | .lexInditaGratiaSpiritusSancti => petrusViator.graceAndHabits.sanctifyingGrace = true
      | .lexScriptaLitteraEvangelii   => Ω₀.eucharistia = true
  }
  gratiaEstPrincipaleElementumLegisNovae :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  iustificatEffective := {
    simpliciter := fun f => match f with
      | .lexInditaGratiaSpiritusSancti => petrusViator.graceAndHabits.sanctifyingGrace = true
      | .lexScriptaLitteraEvangelii   => paulusViator.graceAndHabits.sanctifyingGrace = true
    secundumQuid := fun _ f => match f with
      | .lexInditaGratiaSpiritusSancti => petrusViator.graceAndHabits.sanctifyingGrace = true
      | .lexScriptaLitteraEvangelii   => Ω₀.eucharistia = true
  }
  tempusDationis := fun t => match t with
    | .aPrincipioMundi                  => paulusViator.graceAndHabits.infusedVirtues = true
    | .inPlenitudineTemporisPostVeterem => petrusViator.graceAndHabits.infusedVirtues = true
  imperfectumPraeceditPerfectumInEodemSubiecto :=
    paulusViator.graceAndHabits.sanctifyingGrace = false
  homoDebuitCognoscerePropriamInsufficientiam :=
    paulusViator.graceAndHabits.acquiredJustice = false
  lexNovaDuratUsqueAdFinemMundi := petrusViator.statusViae = .inVia
  mutabilitasStatusMundi := fun m => match m with
    | .successioAliaLexInVia             => petrusViator = paulusViator
    | .diversitasParticipationisGratiae =>
        petrusViator.graceAndHabits.sanctifyingGrace ≠ paulusViator.graceAndHabits.sanctifyingGrace
  ordinatioDirectaAdFinemUltimum :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  distinctioLegis := {
    simpliciter := fun c => match c with
      | .aliaLexSecundumSpeciemEtFinemProximum => petrusViator ≠ paulusViator
      | .eademLexOmnino                        => petrusViator = paulusViator
    secundumQuid := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  }
  distinctioRationeEtRe := {
    idemRe           := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    differensRatione := fun _ _ => petrusViator ≠ paulusViator
  }
  lexVetusOrdinatPerTimoremAdSensibilia  := paulusViator.graceAndHabits.charity = false
  lexNovaOrdinatPerCaritatemAdIntelligibilia := petrusViator.graceAndHabits.charity = true
  lexNovaImpletVeterem := fun _ => petrusViator.graceAndHabits.infusedVirtues = true
  caeremoniaeVeteresCessantPostImpletionem := Ω₀.eucharistia = true
  contineturInVeteri := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun m _ => match m with
      | .inActu                  => paulusViator.graceAndHabits.sanctifyingGrace = true
      | .inVirtuteUtSemenArborem => paulusViator ∈ Ω₀.agents
  }
  promissioEtFiguraInVeteri := paulusViator ∈ Ω₀.agents
  lexNovaGraviorSimpliciter := petrusViator = paulusViator
  difficultasLegisNovae := fun r => match r with
    | .exParteOperumExteriorum         => paulusViator.graceAndHabits.charity = true
    | .exParteActuumInteriorumSineGratia => paulusViator.graceAndHabits.sanctifyingGrace = false
    | .exParteActuumInteriorumCumGratia  => petrusViator.graceAndHabits.sanctifyingGrace = false
  gratiaEtCaritasRedduntLegemSuavem :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    petrusViator.graceAndHabits.charity = true
  debetPraecipereVelProhibereExterius := fun g => match g with
    | .sacramentaEtPraeceptaMoraliaNecessaria => Ω₀.eucharistia = true
    | .caeremoniaeIndifferentesContingentes   => Ω₀.eucharistia = false
  homoPerSensibiliaManuduciturAdSpiritualia :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator)
  sufficientiaOrdinationisExterioris :=
    Ω₀.eucharistia = true ∧ Ω₀.dimensioSust = true
  lexNovaEstLexLibertatis :=
    petrusViator.graceAndHabits.charity = true
  particulariaExternaRelinquunturDeterminationiHumanae :=
    petrusViator.ecclesialBonds.jurisdiction = true
  sufficientiaInstitutionisInteriorisInSermoneDomini := fun _ =>
    petrusViator.graceAndHabits.synderesis = true
  lexNovaCohibetMotusInterioresAnimi :=
    petrusViator.graceAndHabits.synderesis = true
  praeceptumImportatNecessitatemFinis :=
    petrusViator.characters.baptism = true
  consiliumEstLiberumEtExpeditiusAdPerfectionem := fun _ =>
    petrusViator.ecclesialBonds.vows = true

/-! ## Mutant 1: `OBJ_LexNovaEstScriptaSimpliciter` (`ST I-II, q. 106, a. 1, obj. 1-3`) -/

/-- Objection mutant reducing the New Law *simpliciter* to the written Gospel text rather than infused interior grace. -/
def OBJ_LexNovaEstScriptaSimpliciter (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  M.lexNovaEstIndita.simpliciter .lexScriptaLitteraEvangelii

theorem OBJ_LexNovaEstScriptaSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_LexNovaEstScriptaSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q106_a1 M hB).2.2.2.2.2.1 hMut

theorem OBJ_LexNovaEstScriptaSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_LexNovaEstScriptaSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q106_Q108_DeLegeNovaState :=
    { counterfeitBaseline with
      lexNovaEstIndita := {
        counterfeitBaseline.lexNovaEstIndita with
        simpliciter := fun _ => petrusViator.graceAndHabits.sanctifyingGrace = true
      } }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact OBJ_LexNovaEstScriptaSimpliciter_refuted M_counter hB rfl

/-! ## Mutant 2: `MUT_Joachim_SuccessioAliaLexInVia` (`ST I-II, q. 106, a. 4, obj. 1-3`) -/

/-- Historical counter-position (Joachimite Age of the Spirit) asserting a fourth law succeeds the New Law in this *status viae*. -/
def MUT_Joachim_SuccessioAliaLexInVia (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  M.mutabilitasStatusMundi .successioAliaLexInVia

theorem MUT_Joachim_SuccessioAliaLexInVia_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Joachim_SuccessioAliaLexInVia M := by
  intro M hB hMut
  exact (thm_I_II_q106_a4 M hB).2.2.2.1 hMut

theorem MUT_Joachim_SuccessioAliaLexInVia_counterfeit_sat :
    ∃ M_counter, MUT_Joachim_SuccessioAliaLexInVia M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q106_Q108_DeLegeNovaState :=
    { counterfeitBaseline with
      mutabilitasStatusMundi := fun _ => petrusViator ≠ paulusViator }
  refine ⟨M_counter, omega0_non_trivial_agents, ?_⟩
  intro hB
  exact MUT_Joachim_SuccessioAliaLexInVia_refuted M_counter hB omega0_non_trivial_agents

/-! ## Mutant 3: `OBJ_EademLexOmninoVetusEtNova` (`ST I-II, q. 107, a. 1, obj. 1-3`) -/

/-- Objection mutant collapsing the specific distinction between the Old Law and the New Law *simpliciter*. -/
def OBJ_EademLexOmninoVetusEtNova (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  M.distinctioLegis.simpliciter .eademLexOmnino

theorem OBJ_EademLexOmninoVetusEtNova_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_EademLexOmninoVetusEtNova M := by
  intro M hB hMut
  exact (thm_I_II_q107_a1 M hB).2.2.1 hMut

theorem OBJ_EademLexOmninoVetusEtNova_counterfeit_sat :
    ∃ M_counter, OBJ_EademLexOmninoVetusEtNova M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q106_Q108_DeLegeNovaState :=
    { counterfeitBaseline with
      distinctioLegis := {
        counterfeitBaseline.distinctioLegis with
        simpliciter := fun _ => petrusViator ≠ paulusViator
      } }
  refine ⟨M_counter, omega0_non_trivial_agents, ?_⟩
  intro hB
  exact OBJ_EademLexOmninoVetusEtNova_refuted M_counter hB omega0_non_trivial_agents

/-! ## Mutant 4: `MUT_Judaizantes_CaeremoniaeNonCessant` (`ST I-II, q. 107, a. 2, obj. 2-4`) -/

/-- Historical counter-position denying that the Old Law's ceremonial precepts cease after fulfilment in Christ. -/
def MUT_Judaizantes_CaeremoniaeNonCessant (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  ¬ M.caeremoniaeVeteresCessantPostImpletionem

theorem MUT_Judaizantes_CaeremoniaeNonCessant_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Judaizantes_CaeremoniaeNonCessant M := by
  intro M hB hMut
  exact hMut (thm_I_II_q107_a2 M hB).2.1

theorem MUT_Judaizantes_CaeremoniaeNonCessant_counterfeit_sat :
    ∃ M_counter, MUT_Judaizantes_CaeremoniaeNonCessant M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q106_Q108_DeLegeNovaState :=
    { counterfeitBaseline with
      caeremoniaeVeteresCessantPostImpletionem := petrusViator = paulusViator }
  refine ⟨M_counter, omega0_non_trivial_agents, ?_⟩
  intro hB
  exact MUT_Judaizantes_CaeremoniaeNonCessant_refuted M_counter hB omega0_non_trivial_agents

/-! ## Mutant 5: `OBJ_LexNovaGraviorSimpliciter` (`ST I-II, q. 107, a. 4, obj. 1-3`) -/

/-- Objection mutant claiming the New Law is *simpliciter* more burdensome than the Old Law. -/
def OBJ_LexNovaGraviorSimpliciter (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  M.lexNovaGraviorSimpliciter

theorem OBJ_LexNovaGraviorSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_LexNovaGraviorSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q107_a4 M hB).1 hMut

theorem OBJ_LexNovaGraviorSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_LexNovaGraviorSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q106_Q108_DeLegeNovaState :=
    { counterfeitBaseline with
      lexNovaGraviorSimpliciter := petrusViator ≠ paulusViator }
  refine ⟨M_counter, omega0_non_trivial_agents, ?_⟩
  intro hB
  exact OBJ_LexNovaGraviorSimpliciter_refuted M_counter hB omega0_non_trivial_agents

/-! ## Mutant 6: `OBJ_CaeremoniaeIndifferentesInLegeNova` (`ST I-II, q. 108, aa. 1-2, obj. 1-3`) -/

/-- Objection mutant asserting the New Law directly mandates indifferent external ceremonies *per accidens* rather than leaving particulars to human `Determinatio`. -/
def OBJ_CaeremoniaeIndifferentesInLegeNova (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  M.debetPraecipereVelProhibereExterius .caeremoniaeIndifferentesContingentes

theorem OBJ_CaeremoniaeIndifferentesInLegeNova_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_CaeremoniaeIndifferentesInLegeNova M := by
  intro M hB hMut
  exact (thm_I_II_q108_a1 M hB).2.2.2.1 hMut

theorem OBJ_CaeremoniaeIndifferentesInLegeNova_counterfeit_sat :
    ∃ M_counter, OBJ_CaeremoniaeIndifferentesInLegeNova M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q106_Q108_DeLegeNovaState :=
    { counterfeitBaseline with
      debetPraecipereVelProhibereExterius := fun _ => Ω₀.eucharistia = true }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact OBJ_CaeremoniaeIndifferentesInLegeNova_refuted M_counter hB rfl

end FormalSumma.Mutants.I_II_Q106_Q108_DeLegeNovaMutants
