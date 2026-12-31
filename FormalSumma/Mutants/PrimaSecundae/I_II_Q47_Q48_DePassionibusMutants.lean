import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q47_Q48_DePassionibus

/-!
@provenance st_id="I-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "ActusHumanus", "ActusHominis", "Conveniens"]
@english_summary "Adversarial mutant suite for cluster I_II_Q47_Q48_DePassionibus (ST I-II, qq. 47-48), proving both refutation under RespondeoBody and counterfeit satisfiability without importing I_II_Q47_Q48_DePassionibusModel."
-/

namespace FormalSumma.Mutants.I_II_Q47_Q48_DePassionibusMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q47_Q48_DePassionibus
open FormalSumma.Adjudicated.I_II_Q47_Q48_DePassionibus

/-- Local baseline carrier grounded in `Ω₀` and `defaultIP` for constructing counterfeit mutant states independently of the Model module. -/
private def counterfeitModalis : OrdoModalis := omega0OrdoModalis

private def counterfeitDistinctio : DistinctioReEtRatione Ratio where
  idemRe           := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  differensRatione := fun x y => x ≠ y

private def counterfeitDisputatioEdge
    (art : ArticulusId) (src tgt : LocusDisputationis) (rel : DisputatioRelatio) : Prop :=
  match art.stId, src, tgt, rel with
  | "I-II.q47.a1", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q47.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q47.a1", .res3, .obj3, .refutedPremise            => True
  | "I-II.q47.a1", .res4, .obj4, .refutedPremise            => True
  | "I-II.q47.a2", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q47.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q47.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q47.a3", .respondeo, .obj1, .directRespondeoResolution => True
  | "I-II.q47.a3", .res1, .obj2, .refutedPremise            => True
  | "I-II.q47.a3", .res2, .obj3, .refutedPremise            => True
  | "I-II.q47.a4", .respondeo, .obj1, .directRespondeoResolution => True
  | "I-II.q47.a4", .res1, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q47.a4", .res2, .obj3, .refutedPremise            => True
  | "I-II.q48.a1", .res1, .obj1, .refutedPremise            => True
  | "I-II.q48.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q48.a1", .res3, .obj3, .refutedPremise            => True
  | "I-II.q48.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q48.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q48.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q48.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q48.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q48.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q48.a4", .respondeo, .obj2, .directRespondeoResolution => True
  | "I-II.q48.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q48.a4", .res2, .obj3, .refutedPremise            => True
  | _, _, _, _ => False

private def counterfeitBaseState : I_II_Q47_Q48_DePassionibusState where
  ip := defaultIP
  modalis := counterfeitModalis
  distinctioActusRationis := counterfeitDistinctio
  disputatioEdge := counterfeitDisputatioEdge
  target_q47_a3     := disputatioTarget_q47_a3
  directResp_q47_a3 := fun o => o = .obj1
  target_q47_a4     := disputatioTarget_q47_a4
  directResp_q47_a4 := fun o => o = .obj1
  target_q48_a4     := disputatioTarget_q48_a4
  directResp_q48_a4 := fun o => o = .obj2

  iniuriaContraIrascentemQual :=
    { simpliciter := fun _ => petrusViator ∈ Ω₀.agents
      secundumQuid := fun r _ => match r with
        | .directeInIrascentem     => petrusViator ∈ Ω₀.agents
        | .inConiunctosUtAlterIpse => petrusViator ≠ paulusViator
        | .damnumAbsqueIniuria     => petrusViator = paulusViator }
  causaIraeInIrascenteQual :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun _ _ => omega0Ontologia.habetPotentiamPass (.homo petrusViator) }
  defectusOffendentisAugmentatQual :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .augetIndignamDespectionem }
  delectatioExIraQual :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .spesEtCogitatioVindictaeMixta }

  iraEstAppetitusNocendiSubRationeVindictae                 := petrusViator ∈ Ω₀.agents
  vindictaPraesupponitIniuriam                               := paulusViator ∈ Ω₀.agents
  motivumIraeSemperContraIrascentemVelConiunctos             := petrusViator ≠ paulusViator
  damnumAbsquePertinentiaAdIrascentemMovetIram               := petrusViator = paulusViator
  omnesCausaeIraeReducunturAdParvipensionem                  := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  speciesParvipensionisReducuntMotivum                       := fun _ => petrusViator ∈ Ω₀.agents
  iniuriaExDeliberatoActuHumanoImplicatDespectum             := GenusActus.actusHumanus ≠ GenusActus.actusHominis
  nocumentumPerAccidensVelIgnorantiamSineDespectuExcusat     := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  nocumentumAbsqueParvipensionePerSeProvocatIram             := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  causaIraeInIrascenteDuplex                                 := fun _ => omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  excellentiaFacitAdIramExParteMotivi                        := petrusViator.characters.baptism = true
  defectusFacitAdIramExParteSubiecti                         := paulusViator.statusViae = .inVia
  excellentiaEstSolaCausaIraeInIrascente                     := petrusViator = paulusViator
  indignaDespectioMaximeProvocatIram                         := petrusViator ≠ paulusViator
  defectusInOffendenteAugetIndignamDespectionem              := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  defectusExcludensParvipensionemMitigatIramVelMisericordiam := paulusViator ∈ Ω₀.agents
  defectusInOffendenteSemperSimpliciterAugetIram             := omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)
  delectatioEstMedicinaContraTristitiam                      := petrusViator.statusViae = .inVia
  iraCumTristitiaExIniuriaEtSpeVindictae                     := Ω₀.agents.length > 1
  spesVindictaeEtCogitatioCausantDelectationemSecundumQuid   := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  iraCausatDelectationemPuramSimpliciter                     := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  transmutatioCorporalisProportionaturMotuiAppetitus         := omega0Ontologia.materiaPrima (.homo petrusViator)
  appetitusFortiusTenditContraResistens                      := fun _ => omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  iraMaximeCausatFervoremInCorde                             := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  iraCausatFrigiditatemCordisUtTimor                         := omega0Ontologia.gradus (.homo petrusViator) = .actusPurusDeus
  mensNonUtiturOrganoCorporaliInActuProprio                  := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  ratioIndigetViribusSensitivisOrganisAdExecutionem          := omega0Ontologia.materiaPrima (.homo paulusViator)
  perturbatioCorporalisImpeditRationemPerAccidens            := CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  iraMaximeImpeditRationisUsum                               := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta
  ratioImpediturAbIraPerSeSineOrganoSensitivo                := omega0Ontologia.gradus (.homo petrusViator) = .substantiaSeparataAngelus
  iraEtSequensRationemEtImpediensRationem                    := petrusViator ∈ Ω₀.agents
  taciturnitasExIudicioRationisCoercitivo                    := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  taciturnitasExImpedimentoOrganorumLocutionis               := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  iraIncoercitaEffunditurInClamorem                          := paulusViator.statusViae = .inVia
  iraSemperImpeditOmnemLocutionemSineExceptione              := omega0Ontologia.gradus .habitusQualitasInhaerens = .substantiaCompositaRationalis

/-! ## Adversarial Mutants (`ST I-II, qq. 47-48`) -/

/-- `ST I-II, q. 47, a. 1` objection mutant: harm with no pertinence to the angry person moves anger. -/
def OBJ_q47_a1_UnrelatedHarmProvokesAnger (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  M.damnumAbsquePertinentiaAdIrascentemMovetIram

theorem OBJ_q47_a1_UnrelatedHarmProvokesAnger_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q47_a1_UnrelatedHarmProvokesAnger M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, hNot, _⟩ := thm_I_II_q47_a1 M hB
  exact hNot hMut

theorem OBJ_q47_a1_UnrelatedHarmProvokesAnger_counterfeit_sat :
    ∃ M_counter, OBJ_q47_a1_UnrelatedHarmProvokesAnger M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q47_Q48_DePassionibusState :=
    { counterfeitBaseState with
      damnumAbsquePertinentiaAdIrascentemMovetIram := petrusViator.statusViae = .inVia }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact OBJ_q47_a1_UnrelatedHarmProvokesAnger_refuted M_counter hB rfl

/-- `ST I-II, q. 47, a. 2` objection mutant: harm lacking any slight (*parvipensio*) *per se* provokes anger. -/
def OBJ_q47_a2_AccidentalHarmPerSeProvokesAnger (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  M.nocumentumAbsqueParvipensionePerSeProvocatIram

theorem OBJ_q47_a2_AccidentalHarmPerSeProvokesAnger_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q47_a2_AccidentalHarmPerSeProvokesAnger M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, _, hNot, _⟩ := thm_I_II_q47_a2 M hB
  exact hNot hMut

theorem OBJ_q47_a2_AccidentalHarmPerSeProvokesAnger_counterfeit_sat :
    ∃ M_counter, OBJ_q47_a2_AccidentalHarmPerSeProvokesAnger M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q47_Q48_DePassionibusState :=
    { counterfeitBaseState with
      nocumentumAbsqueParvipensionePerSeProvocatIram :=
        omega0Ontologia.habetPotentiamPass (.homo petrusViator) }
  have hMut : OBJ_q47_a2_AccidentalHarmPerSeProvokesAnger M_counter :=
    fun h => EntitasUniversi.noConfusion h
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_q47_a2_AccidentalHarmPerSeProvokesAnger_refuted M_counter hB hMut

/-- `ST I-II, q. 47, a. 3` (`DirectResp:OBJ_1`) objection mutant: excellence alone is the unqualified cause of anger in the angry subject. -/
def OBJ_q47_a3_ExcellenceAloneCausesAnger (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  M.excellentiaEstSolaCausaIraeInIrascente ∧
  M.causaIraeInIrascenteQual.simpliciter ()

theorem OBJ_q47_a3_ExcellenceAloneCausesAnger_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q47_a3_ExcellenceAloneCausesAnger M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, hNot, _⟩ := thm_I_II_q47_a3 M hB
  exact hNot hMut.1

theorem OBJ_q47_a3_ExcellenceAloneCausesAnger_counterfeit_sat :
    ∃ M_counter, OBJ_q47_a3_ExcellenceAloneCausesAnger M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q47_Q48_DePassionibusState :=
    { counterfeitBaseState with
      excellentiaEstSolaCausaIraeInIrascente := petrusViator.graceAndHabits.charity = true
      causaIraeInIrascenteQual :=
        { counterfeitBaseState.causaIraeInIrascenteQual with
          simpliciter := fun _ =>
            omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens } }
  have hMut : OBJ_q47_a3_ExcellenceAloneCausesAnger M_counter := ⟨rfl, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_q47_a3_ExcellenceAloneCausesAnger_refuted M_counter hB hMut

/-- `ST I-II, q. 47, a. 4` (`[NON-BIJ]`) objection mutant: defect in the offender always *simpliciter* increases anger without mitigating it. -/
def OBJ_q47_a4_OffenderDefectAlwaysSimpliciterIncreasesAnger (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  M.defectusInOffendenteSemperSimpliciterAugetIram ∧
  M.defectusOffendentisAugmentatQual.simpliciter ()

theorem OBJ_q47_a4_OffenderDefectAlwaysSimpliciterIncreasesAnger_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q47_a4_OffenderDefectAlwaysSimpliciterIncreasesAnger M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, hNot, _⟩ := thm_I_II_q47_a4 M hB
  exact hNot hMut.1

theorem OBJ_q47_a4_OffenderDefectAlwaysSimpliciterIncreasesAnger_counterfeit_sat :
    ∃ M_counter, OBJ_q47_a4_OffenderDefectAlwaysSimpliciterIncreasesAnger M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q47_Q48_DePassionibusState :=
    { counterfeitBaseState with
      defectusInOffendenteSemperSimpliciterAugetIram := paulusViator.statusViae = .inVia
      defectusOffendentisAugmentatQual :=
        { counterfeitBaseState.defectusOffendentisAugmentatQual with
          simpliciter := fun _ =>
            omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta } }
  have hMut : OBJ_q47_a4_OffenderDefectAlwaysSimpliciterIncreasesAnger M_counter := ⟨rfl, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_q47_a4_OffenderDefectAlwaysSimpliciterIncreasesAnger_refuted M_counter hB hMut

/-- `ST I-II, q. 48, a. 1` counter-position mutant: anger causes pure delight *simpliciter* unmixed with sorrow. -/
def MUT_q48_a1_AngerPureSimpliciterDelight (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  M.iraCausatDelectationemPuramSimpliciter ∧
  M.delectatioExIraQual.simpliciter ()

theorem MUT_q48_a1_AngerPureSimpliciterDelight_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q48_a1_AngerPureSimpliciterDelight M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, hNot, _⟩ := thm_I_II_q48_a1 M hB
  exact hNot hMut.1

theorem MUT_q48_a1_AngerPureSimpliciterDelight_counterfeit_sat :
    ∃ M_counter, MUT_q48_a1_AngerPureSimpliciterDelight M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q47_Q48_DePassionibusState :=
    { counterfeitBaseState with
      iraCausatDelectationemPuramSimpliciter :=
        (stepGratia paulusViator).graceAndHabits.charity = true
      delectatioExIraQual :=
        { counterfeitBaseState.delectatioExIraQual with
          simpliciter := fun _ =>
            omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus } }
  have hMut : MUT_q48_a1_AngerPureSimpliciterDelight M_counter := ⟨rfl, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_q48_a1_AngerPureSimpliciterDelight_refuted M_counter hB hMut

/-- `ST I-II, q. 48, a. 2` counter-position mutant: anger causes cardiac coldness like fear rather than fervor. -/
def MUT_q48_a2_AngerCausesCardiacColdness (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  M.iraCausatFrigiditatemCordisUtTimor

theorem MUT_q48_a2_AngerCausesCardiacColdness_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q48_a2_AngerCausesCardiacColdness M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, hNot, _⟩ := thm_I_II_q48_a2 M hB
  exact hNot hMut

theorem MUT_q48_a2_AngerCausesCardiacColdness_counterfeit_sat :
    ∃ M_counter, MUT_q48_a2_AngerCausesCardiacColdness M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q47_Q48_DePassionibusState :=
    { counterfeitBaseState with
      iraCausatFrigiditatemCordisUtTimor := omega0Ontologia.materiaPrima (.homo petrusViator) }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact MUT_q48_a2_AngerCausesCardiacColdness_refuted M_counter hB trivial

/-- `ST I-II, q. 48, a. 3` objection mutant: anger hinders intellect *per se* without mediation of organic sensitive powers. -/
def OBJ_q48_a3_AngerHindersIntellectPerSeWithoutOrgans (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  M.ratioImpediturAbIraPerSeSineOrganoSensitivo

theorem OBJ_q48_a3_AngerHindersIntellectPerSeWithoutOrgans_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q48_a3_AngerHindersIntellectPerSeWithoutOrgans M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, _, _, _, hNot, _⟩ := thm_I_II_q48_a3 M hB
  exact hNot hMut

theorem OBJ_q48_a3_AngerHindersIntellectPerSeWithoutOrgans_counterfeit_sat :
    ∃ M_counter, OBJ_q48_a3_AngerHindersIntellectPerSeWithoutOrgans M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q47_Q48_DePassionibusState :=
    { counterfeitBaseState with
      ratioImpediturAbIraPerSeSineOrganoSensitivo :=
        omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact OBJ_q48_a3_AngerHindersIntellectPerSeWithoutOrgans_refuted M_counter hB rfl

/-- `ST I-II, q. 48, a. 4` (`DirectResp:OBJ_2`) objection mutant: anger always impedes all speech without exception. -/
def OBJ_q48_a4_AngerAlwaysImpedesAllSpeech (M : I_II_Q47_Q48_DePassionibusState) : Prop :=
  M.iraSemperImpeditOmnemLocutionemSineExceptione

theorem OBJ_q48_a4_AngerAlwaysImpedesAllSpeech_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q48_a4_AngerAlwaysImpedesAllSpeech M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, hNot, _⟩ := thm_I_II_q48_a4 M hB
  exact hNot hMut

theorem OBJ_q48_a4_AngerAlwaysImpedesAllSpeech_counterfeit_sat :
    ∃ M_counter, OBJ_q48_a4_AngerAlwaysImpedesAllSpeech M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q47_Q48_DePassionibusState :=
    { counterfeitBaseState with
      iraSemperImpeditOmnemLocutionemSineExceptione :=
        (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact OBJ_q48_a4_AngerAlwaysImpedesAllSpeech_refuted M_counter hB rfl

end FormalSumma.Mutants.I_II_Q47_Q48_DePassionibusMutants
