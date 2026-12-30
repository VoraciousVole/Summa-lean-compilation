import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q18_Q22_DeIncarnatione

/-!
@provenance st_id="III.q18.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Suppositum", "Ratio", "Voluntas", "Subiectio", "Oratio", "Sacerdotium", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant verifier for ST III, qq. 18-22 proving both refutation under RespondeoBody and counterfeit satisfiability over Ω₀ for Monothelitism, Monenergism, alleged contrariety of wills, Arian subjection secundum divinam, unheard prayer, and temporary priesthood."
-/

namespace FormalSumma.Mutants.III_Q18_Q22_DeIncarnationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q18_Q22_DeIncarnatione
open FormalSumma.Adjudicated.III_Q18_Q22_DeIncarnatione

private def mutantOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

private def mutantTrinitas : SystemaTrinitarium EntitasUniversi where
  essentiaUnica     := EntitasUniversi.deusActusPurus
  essentiaPersonae  := fun _ => EntitasUniversi.deusActusPurus
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva := fun
    | .pater          => .paternitas
    | .filius         => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := by
    intro p q hpq
    cases p <;> cases q <;> simp_all

/-- Baseline `III_Q18_Q22_DeIncarnationeState` over `Ω₀` used to construct counterfeit models by field mutation. -/
private def counterfeitBase : III_Q18_Q22_DeIncarnationeState where
  ip               := defaultIP
  U                := EntitasUniversi
  EssentiaDivina   := EntitasUniversi
  ontologia        := omega0Ontologia
  ordoModalis      := mutantOrdoModalis
  trinitas         := mutantTrinitas
  christus              := EntitasUniversi.homo petrusViator
  pater                 := EntitasUniversi.deusActusPurus
  suppositumVerbi       := ⟨EntitasUniversi.deusActusPurus⟩
  naturaDivina          := ⟨EntitasUniversi.deusActusPurus⟩
  naturaHumana          := ⟨EntitasUniversi.homo petrusViator⟩
  voluntasDivina        := EntitasUniversi.deusActusPurus
  voluntasHumana        := EntitasUniversi.homo petrusViator
  voluntasSensualitatis := EntitasUniversi.homo paulusViator
  esseGratiae       := ⟨EntitasUniversi.homo petrusViator⟩
  essentiaSacerdotii := ⟨EntitasUniversi.homo petrusViator⟩
  ratioVoluntatis   := ⟨"Voluntas"⟩
  ratioMeriti       := ⟨"Meritum"⟩
  ratioSacerdotii   := ⟨"Sacerdotium"⟩
  predSensualitasVoluntas := ⟨fun _ => False, fun _ _ => True⟩
  predVoluntasPluralis    := ⟨fun _ => False, fun _ _ => True⟩
  predLiberumArbitrium    := ⟨fun _ => False, fun _ _ => True⟩
  predConformitasVoliti   := ⟨fun _ => False, fun _ _ => True⟩
  predContrarietas        := ⟨fun _ => False, fun _ _ => True⟩
  predSubiectioPatri      := ⟨fun _ => False, fun _ _ => True⟩
  predSubiectioSibi       := ⟨fun _ => False, fun _ _ => True⟩
  predOratio              := ⟨fun _ => False, fun _ _ => True⟩
  predHostia              := ⟨fun _ => False, fun _ _ => True⟩
  predEffectusSacerdotii  := ⟨fun _ => False, fun _ _ => True⟩
  duaeVoluntatesInChristo             := True
  unaTantumVoluntasInChristo          := False
  voluntasPertinetAdNaturam           := fun _ _ => True
  actioPertinetAdSuppositum           := fun _ => True
  instrumentumConiunctumDivinitatis   := fun _ _ => True
  voluntasSensualitatisInChristo      := True
  voluntasRationisInChristo           := True
  sensualitasSubiectaRationi          := True
  unaPotentiaVoluntatisRationis       := True
  voluntasUtNaturaInChristo           := True
  voluntasUtRatioInChristo            := True
  liberumArbitriumInChristo           := True
  electioInChristo                    := True
  impeccabilitasChristi               := True
  impeccabilitasDestruitLibertatem    := False
  voluntasUtRatioConformisDivinae     := True
  voluntasUtNaturaRefugitPoenam       := True
  voluntasSensualitatisRefugitPoenam  := True
  deusVoluitNaturalemMotumHumanitatis := True
  contrarietasVoluntatumInChristo     := False
  oppositioInEodemEtSecundumIdem      := False
  diversitasAbsqueContrarietate       := True
  duaeOperationesDivinitatisEtHumanitatis := True
  unaTantumOperatioInChristo              := False
  operatioPropriaSecundumNaturam          := fun _ => True
  operatioTheandricaConcurrens            := True
  unaOperatioProprieHumanaExRatione       := True
  pluresOperationesSecundumPotentias      := True
  imperiumRationisUnitOrdinem             := True
  christusSibiMeruitGloriamCorporis       := True
  christusSibiMeruitGratiamVelBeatitudinem := False
  christusSimulViatorEtComprehensor       := True
  statusCorporisChristiInPassionisTempore := StatusViae.inVia
  statusAnimaeChristi                     := StatusViae.comprehensorBeatus
  christusNobisMeruitSalutem              := True
  gratiaCapitisInChristo                  := True
  solidaritasCorporisMystici              := True
  christusSubiectusPatriSecundumHumanam       := True
  christusSubiectusPatriSecundumDivinam       := False
  christusSubiectusSibiSecundumHumanamDivinae := True
  subiectioEtDominiumInSuppositoRationeNaturae := True
  christusSubiectusSibiSecundumEandemNaturam  := False
  convenitChristoOrare                         := True
  oratioEstExplicatioVoluntatisApudDeum        := True
  christusOratSecundumHumanamNaturam           := True
  sensualitasElicitOrationem                   := False
  ratioOratProSensualitate                     := True
  convenitChristoOrareProSeipso                := True
  christusOratProGloriaResurrectionis          := True
  christusExprimitAffectumSensualitatisSubord  := True
  omnisOratioChristiExaudita                   := True
  oratioProprieExprimitVoluntatemUtRatio       := True
  voluntasUtRatioSemperConcordatDeo            := True
  convenitChristoEsseSacerdotem                := True
  sacerdosEstMediatorDeiEtPopuli               := True
  christusSacerdosSecundumHumanamNaturam       := True
  christusIdemSacerdosEtHostia                 := True
  sacrificiumVisibileSignumInvisibilis         := True
  hostiaImmaculataSinePeccato                  := True
  effectusSacerdotiiExpiatioPeccatorum         := True
  deletioMaculaeCulpaePerGratiam               := True
  remissioReatusPoenaePerSatisfactionem        := True
  effectusSacerdotiiPertinetPrimarioAdAlios    := True
  christusNullumHabuitPeccatumExpiandum        := True
  sacerdotiumChristiInAeternum                 := True
  oblatioSacrificiiSemelTransiens              := True
  consummatioSacrificiiAeterna                 := True
  sacerdotiumSecundumOrdinemMelchisedech       := True
  sacerdotiumLegisVeterisFiguraChristi         := True
  melchisedechFiguraEucharistiaeEtAeternitatis := True
  obiectioHold       := fun _ _ => False
  sedContraHold      := fun _ _ => True
  sedContraQualified := fun _ _ => True
  respondeoHold      := fun _ => True
  responsioHold      := fun _ _ => True
  nexusResolvit      := fun n =>
    match n.target, n.resIndex with
    | .obiectio 3, some _ =>
      n.articulus ≠ id_III_q19_a2 ∧
      n.articulus ≠ id_III_q21_a4 ∧
      n.articulus ≠ id_III_q22_a5
    | _, _ => True

/-! ### Mutant 1: Monothelitism (`III.q18.a1` `OBJ_1..3`) -/

/-- Counter-position (Monothelitism): Christ has only one will (`unaTantumVoluntasInChristo`),
denying two wills (`duaeVoluntatesInChristo`). -/
def MUT_Monothelitism_UnaVoluntas (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.unaTantumVoluntasInChristo ∧ ¬ M.duaeVoluntatesInChristo

theorem MUT_Monothelitism_UnaVoluntas_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Monothelitism_UnaVoluntas M := by
  intro M hB hMut
  exact hMut.2 (doctrina_III_Q18_Q22_completa M hB).1

theorem MUT_Monothelitism_UnaVoluntas_counterfeit_sat :
    ∃ M_counter, MUT_Monothelitism_UnaVoluntas M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with
              duaeVoluntatesInChristo := False
              unaTantumVoluntasInChristo := True }, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact (doctrina_III_Q18_Q22_completa _ hB).1

/-! ### Mutant 2: Monenergism (`III.q19.a1` `OBJ_1..5`) -/

/-- Counter-position (Monenergism): Christ has only one operation (`unaTantumOperatioInChristo`),
denying distinct divine and human operations. -/
def MUT_Monenergism_UnaOperatio (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.unaTantumOperatioInChristo ∧ ¬ M.duaeOperationesDivinitatisEtHumanitatis

theorem MUT_Monenergism_UnaOperatio_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Monenergism_UnaOperatio M := by
  intro M hB hMut
  exact hMut.2 (doctrina_III_Q18_Q22_completa M hB).2.2.1

theorem MUT_Monenergism_UnaOperatio_counterfeit_sat :
    ∃ M_counter, MUT_Monenergism_UnaOperatio M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with
              duaeOperationesDivinitatisEtHumanitatis := False
              unaTantumOperatioInChristo := True }, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact (doctrina_III_Q18_Q22_completa _ hB).2.2.1

/-! ### Mutant 3: Objection of Contrariety of Wills (`III.q18.a6` `OBJ_1..3`) -/

/-- Objection (`III.q18.a6`): Alleged contrariety of wills (`contrarietasVoluntatumInChristo`)
and opposition in the same power and respect. -/
def OBJ_Q18_A6_ContrarietasVoluntatum (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.contrarietasVoluntatumInChristo ∧ M.oppositioInEodemEtSecundumIdem

theorem OBJ_Q18_A6_ContrarietasVoluntatum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q18_A6_ContrarietasVoluntatum M := by
  intro M hB hMut
  exact (doctrina_III_Q18_Q22_completa M hB).2.1 hMut.1

theorem OBJ_Q18_A6_ContrarietasVoluntatum_counterfeit_sat :
    ∃ M_counter, OBJ_Q18_A6_ContrarietasVoluntatum M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with
              contrarietasVoluntatumInChristo := True
              oppositioInEodemEtSecundumIdem := True }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (doctrina_III_Q18_Q22_completa _ hB).2.1 trivial

/-! ### Mutant 4: Arian Subordinationism (`III.q20.a1` `OBJ_1..3`) -/

/-- Counter-position (Arian subordinationism): Christ is subject to the Father according to
His divine nature (`christusSubiectusPatriSecundumDivinam`) and `simpliciter`. -/
def MUT_Arianism_SubiectioDivina (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  M.christusSubiectusPatriSecundumDivinam ∧ M.predSubiectioPatri.simpliciter M.christus

theorem MUT_Arianism_SubiectioDivina_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Arianism_SubiectioDivina M := by
  intro M hB hMut
  rcases hB with ⟨_, _, _, _, hQ20, _, _⟩
  exact hQ20.1.2.1 hMut.1

theorem MUT_Arianism_SubiectioDivina_counterfeit_sat :
    ∃ M_counter, MUT_Arianism_SubiectioDivina M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with
              christusSubiectusPatriSecundumDivinam := True
              predSubiectioPatri := ⟨fun _ => True, fun _ _ => True⟩ }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  rcases hB with ⟨_, _, _, _, hQ20, _, _⟩
  exact hQ20.1.2.1 trivial

/-! ### Mutant 5: Objection Against Eternal Priesthood (`III.q22.a5` `OBJ_1..3`) -/

/-- Objection (`III.q22.a5`): Christ's priesthood is merely temporal because the sacrifice
of the Cross was offered once, denying `sacerdotiumChristiInAeternum`. -/
def OBJ_Q22_A5_SacerdotiumTemporarium (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  ¬ M.sacerdotiumChristiInAeternum ∧ M.oblatioSacrificiiSemelTransiens

theorem OBJ_Q22_A5_SacerdotiumTemporarium_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q22_A5_SacerdotiumTemporarium M := by
  intro M hB hMut
  exact hMut.1 (doctrina_III_Q18_Q22_completa M hB).2.2.2.2.2.2.2.1

theorem OBJ_Q22_A5_SacerdotiumTemporarium_counterfeit_sat :
    ∃ M_counter, OBJ_Q22_A5_SacerdotiumTemporarium M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with
              sacerdotiumChristiInAeternum := False
              oblatioSacrificiiSemelTransiens := True }, ⟨id, trivial⟩, ?_⟩
  intro hB
  exact (doctrina_III_Q18_Q22_completa _ hB).2.2.2.2.2.2.2.1

/-! ### Mutant 6: Objection Against Unfailing Efficacy of Christ's Prayer (`III.q21.a4` `OBJ_1..4`) -/

/-- Objection (`III.q21.a4`): Christ's prayer was not always heard (`¬ omnisOratioChristiExaudita`). -/
def OBJ_Q21_A4_OratioNonExaudita (M : III_Q18_Q22_DeIncarnationeState) : Prop :=
  ¬ M.omnisOratioChristiExaudita

theorem OBJ_Q21_A4_OratioNonExaudita_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q21_A4_OratioNonExaudita M := by
  intro M hB hMut
  exact hMut (doctrina_III_Q18_Q22_completa M hB).2.2.2.2.2.1

theorem OBJ_Q21_A4_OratioNonExaudita_counterfeit_sat :
    ∃ M_counter, OBJ_Q21_A4_OratioNonExaudita M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBase with omnisOratioChristiExaudita := False }, id, ?_⟩
  intro hB
  exact (doctrina_III_Q18_Q22_completa _ hB).2.2.2.2.2.1

end FormalSumma.Mutants.III_Q18_Q22_DeIncarnationeMutants
