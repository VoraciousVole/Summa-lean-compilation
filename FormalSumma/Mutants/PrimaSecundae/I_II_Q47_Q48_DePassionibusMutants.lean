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
private def counterfeitModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

private def counterfeitDistinctio : DistinctioReEtRatione Ratio where
  idemRe           := fun _ _ => True
  differensRatione := fun x y => x ≠ y

private def counterfeitBaseState : I_II_Q47_Q48_DePassionibusState where
  ip := defaultIP
  modalis := counterfeitModalis
  distinctioActusRationis := counterfeitDistinctio
  disputatioEdge := fun _ _ _ _ => True
  target_q47_a3     := disputatioTarget_q47_a3
  directResp_q47_a3 := fun o => o = .obj1
  target_q47_a4     := disputatioTarget_q47_a4
  directResp_q47_a4 := fun o => o = .obj1
  target_q48_a4     := disputatioTarget_q48_a4
  directResp_q48_a4 := fun o => o = .obj2

  iniuriaContraIrascentemQual :=
    { simpliciter := fun _ => petrusViator ∈ Ω₀.agents
      secundumQuid := fun _ _ => True }
  causaIraeInIrascenteQual :=
    { simpliciter := fun _ => False
      secundumQuid := fun _ _ => True }
  defectusOffendentisAugmentatQual :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .augetIndignamDespectionem }
  delectatioExIraQual :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .spesEtCogitatioVindictaeMixta }

  iraEstAppetitusNocendiSubRationeVindictae                 := True
  vindictaPraesupponitIniuriam                               := True
  motivumIraeSemperContraIrascentemVelConiunctos             := True
  damnumAbsquePertinentiaAdIrascentemMovetIram               := False
  omnesCausaeIraeReducunturAdParvipensionem                  := True
  speciesParvipensionisReducuntMotivum                       := fun _ => True
  iniuriaExDeliberatoActuHumanoImplicatDespectum             := True
  nocumentumPerAccidensVelIgnorantiamSineDespectuExcusat     := True
  nocumentumAbsqueParvipensionePerSeProvocatIram             := False
  causaIraeInIrascenteDuplex                                 := fun _ => True
  excellentiaFacitAdIramExParteMotivi                        := True
  defectusFacitAdIramExParteSubiecti                         := True
  excellentiaEstSolaCausaIraeInIrascente                     := False
  indignaDespectioMaximeProvocatIram                         := True
  defectusInOffendenteAugetIndignamDespectionem              := True
  defectusExcludensParvipensionemMitigatIramVelMisericordiam := True
  defectusInOffendenteSemperSimpliciterAugetIram             := False
  delectatioEstMedicinaContraTristitiam                      := True
  iraCumTristitiaExIniuriaEtSpeVindictae                     := True
  spesVindictaeEtCogitatioCausantDelectationemSecundumQuid   := True
  iraCausatDelectationemPuramSimpliciter                     := False
  transmutatioCorporalisProportionaturMotuiAppetitus         := True
  appetitusFortiusTenditContraResistens                      := fun _ => True
  iraMaximeCausatFervoremInCorde                             := True
  iraCausatFrigiditatemCordisUtTimor                         := False
  mensNonUtiturOrganoCorporaliInActuProprio                  := True
  ratioIndigetViribusSensitivisOrganisAdExecutionem          := True
  perturbatioCorporalisImpeditRationemPerAccidens            := True
  iraMaximeImpeditRationisUsum                               := True
  ratioImpediturAbIraPerSeSineOrganoSensitivo                := False
  iraEtSequensRationemEtImpediensRationem                    := True
  taciturnitasExIudicioRationisCoercitivo                    := True
  taciturnitasExImpedimentoOrganorumLocutionis               := True
  iraIncoercitaEffunditurInClamorem                          := True
  iraSemperImpeditOmnemLocutionemSineExceptione              := False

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
    { counterfeitBaseState with damnumAbsquePertinentiaAdIrascentemMovetIram := True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact OBJ_q47_a1_UnrelatedHarmProvokesAnger_refuted M_counter hB trivial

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
    { counterfeitBaseState with nocumentumAbsqueParvipensionePerSeProvocatIram := True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact OBJ_q47_a2_AccidentalHarmPerSeProvokesAnger_refuted M_counter hB trivial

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
      excellentiaEstSolaCausaIraeInIrascente := True
      causaIraeInIrascenteQual :=
        { simpliciter := fun _ => True
          secundumQuid := fun _ _ => True } }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact OBJ_q47_a3_ExcellenceAloneCausesAnger_refuted M_counter hB ⟨trivial, trivial⟩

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
      defectusInOffendenteSemperSimpliciterAugetIram := True
      defectusOffendentisAugmentatQual :=
        { simpliciter := fun _ => True
          secundumQuid := fun r _ => r = .augetIndignamDespectionem } }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact OBJ_q47_a4_OffenderDefectAlwaysSimpliciterIncreasesAnger_refuted M_counter hB ⟨trivial, trivial⟩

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
      iraCausatDelectationemPuramSimpliciter := True
      delectatioExIraQual :=
        { simpliciter := fun _ => True
          secundumQuid := fun r _ => r = .spesEtCogitatioVindictaeMixta } }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact MUT_q48_a1_AngerPureSimpliciterDelight_refuted M_counter hB ⟨trivial, trivial⟩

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
    { counterfeitBaseState with iraCausatFrigiditatemCordisUtTimor := True }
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
    { counterfeitBaseState with ratioImpediturAbIraPerSeSineOrganoSensitivo := True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact OBJ_q48_a3_AngerHindersIntellectPerSeWithoutOrgans_refuted M_counter hB trivial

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
    { counterfeitBaseState with iraSemperImpeditOmnemLocutionemSineExceptione := True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact OBJ_q48_a4_AngerAlwaysImpedesAllSpeech_refuted M_counter hB trivial

end FormalSumma.Mutants.I_II_Q47_Q48_DePassionibusMutants
