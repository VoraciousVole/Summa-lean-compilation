import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q19_Q21_DeActibusHumanis

/-!
@provenance st_id="I-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Conscientia", "Intentio", "LexAeterna", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Iustitia"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for cluster I_II_Q19_Q21_DeActibusHumanis (3 OBJ-* objection mutants and 3 MUT-* historical counter-positions). For every mutant, proves both refutation under RespondeoBody and counterfeit satisfiability with ¬ RespondeoBody."
-/

namespace FormalSumma.Mutants.I_II_Q19_Q21_DeActibusHumanisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q19_Q21_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q19_Q21_DeActibusHumanis

/-! ## Standalone Base State for Minimal Single-Field Counterfeit Witnesses -/

/--
Standalone base `I_II_Q19_Q21_DeActibusHumanisState` grounded in `Ω₀` used purely to
construct minimal single-point counterfeit witnesses (`Mutant M ∧ ¬ RespondeoBody M`)
without importing `I_II_Q19_Q21_DeActibusHumanisModel.lean`, preserving adversarial
verifier independence.
-/
private def baseState : I_II_Q19_Q21_DeActibusHumanisState where
  ip := defaultIP
  disputatioEdge := fun _ _ _ _ => True
  subiacetOrdiniMorali := fun g => g = .actusHumanus
  bonitasMalitiaDifferentiaEssentialisVoluntatis := True
  bonitasVoluntatisExObiecto := True
  bonitasExSoloObiecto :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ => r = .exObiectoEssentialiter }
  bonitasExCircumstantiisAccidentaliter := True
  obiectumVoluntatisProponiturARatione := True
  bonitasVoluntatisDependetExRatione := True
  ratioHumanaRegulaturALegeAeterna := True
  bonitasVoluntatisDependetPlusExLegeAeterna := True
  conscientiaEstDictamenRationis := True
  voluntasContraRationemErrantemEstMala := True
  bonumExIntegraCausaMalumExQuocumqueDefectu := True
  concordiaCumRationeErranteExcusat := fun g => g = .ignorantiaInvincibilisCircumstantiae
  bonitasMediorumDependetExIntentioneFinis := True
  intentioBonaExcusatMediumIntrinseceMalum := False
  quantitasBonitatisSequensIntentionem := True
  intensioActusPotestSuperaddere := True
  bonitasVoluntatisConformitasAdDivinam := True
  conformitasVoluntatiDivinae := fun m => m = .formaliterInRationeVolendi
  bonitasActusExterioris := fun _ => True
  bonitasExFinePerPriusInVoluntate := True
  totaBonitasExteriorisExVoluntateSimpliciter := False
  bonitasExteriorisExFineTotaliterExVoluntate := True
  distinctioActusInteriorisEtExterioris :=
    { idemRe          := fun p1 p2 => (p1 = .actusInterior ∧ p2 = .actusExterior) ∨ p1 = p2
      differensRatione := fun p1 p2 => p1 ≠ p2 }
  eademBonitasInteriorisEtExterioris := fun m => m = .bonitasExFineTantum
  bonitasExteriorisOrdinataAdIntentionem := True
  actusExteriorAdditExFinePerSe := False
  actusExteriorAdditPerfectionemExMateria := True
  eventusSequensAdditBonitatemVelMalitiam := fun m => m = .praecogitatusVelPerSe
  idemActusMoralisSimulBonusEtMalus := False
  unusMotusNaturalisPluresActusMorales := True
  malumLatiusQuamPeccatum := True
  actusHumanusBonusRectusMalusPeccatum := True
  peccatumLatiusQuamCulpa := True
  actusHumanusLaudabilisVelCulpabilis := True
  relatioMeritiEtIustitiae :=
    { ipsaResIusta := fun _ => True
      ratioIuris   := fun _ _ => True
      species      := fun _ => .iusNaturale
      estAlteritas := fun _ => petrusViator ≠ paulusViator }
  actusHumanusHabetMeritumVelDemeritum := True
  actusHumanusMeritoriusApudDeum := True

/-! ## Objection Mutants (`OBJ-*`) -/

/--
`OBJ_VoluntasContraRationemErrantemNonMala` (`ST I-II, q. 19, a. 5, obj. 1–3`):
Asserts that the will is NOT evil when it dissents from an erring reason/conscience.
-/
def OBJ_VoluntasContraRationemErrantemNonMala (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  ¬ M.voluntasContraRationemErrantemEstMala

theorem OBJ_VoluntasContraRationemErrantemNonMala_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_VoluntasContraRationemErrantemNonMala M := by
  intro M hB hMut
  exact hMut (thm_I_II_q19_a5 M hB).2.1

theorem OBJ_VoluntasContraRationemErrantemNonMala_counterfeit_sat :
    ∃ M_counter, OBJ_VoluntasContraRationemErrantemNonMala M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState :=
    { baseState with voluntasContraRationemErrantemEstMala := False }
  refine ⟨M_counter, id, ?_⟩
  intro hB
  exact OBJ_VoluntasContraRationemErrantemNonMala_refuted M_counter hB id

/--
`OBJ_IntentioBonaExcusatMediumMalum` (`ST I-II, q. 19, a. 7, obj. 1–3`):
Asserts that a good intention of the end excuses choosing an intrinsically evil means.
-/
def OBJ_IntentioBonaExcusatMediumMalum (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  M.intentioBonaExcusatMediumIntrinseceMalum

theorem OBJ_IntentioBonaExcusatMediumMalum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_IntentioBonaExcusatMediumMalum M := by
  intro M hB hMut
  exact (thm_I_II_q19_a7 M hB).2.1 hMut

theorem OBJ_IntentioBonaExcusatMediumMalum_counterfeit_sat :
    ∃ M_counter, OBJ_IntentioBonaExcusatMediumMalum M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState :=
    { baseState with intentioBonaExcusatMediumIntrinseceMalum := True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact OBJ_IntentioBonaExcusatMediumMalum_refuted M_counter hB trivial

/--
`OBJ_IdemActusMoralisSimulBonusEtMalus` (`ST I-II, q. 20, a. 6, obj. 1–3`):
Asserts that one and the same moral act can be simultaneously good and evil.
-/
def OBJ_IdemActusMoralisSimulBonusEtMalus (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  M.idemActusMoralisSimulBonusEtMalus

theorem OBJ_IdemActusMoralisSimulBonusEtMalus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_IdemActusMoralisSimulBonusEtMalus M := by
  intro M hB hMut
  exact (thm_I_II_q20_a6 M hB).1 hMut

theorem OBJ_IdemActusMoralisSimulBonusEtMalus_counterfeit_sat :
    ∃ M_counter, OBJ_IdemActusMoralisSimulBonusEtMalus M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState :=
    { baseState with idemActusMoralisSimulBonusEtMalus := True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact OBJ_IdemActusMoralisSimulBonusEtMalus_refuted M_counter hB trivial

/-! ## Historical Counter-Position Mutants (`MUT-*`) -/

/--
`MUT_ConsequentialismUnforeseenEventsCount` (Strict consequentialism / moral luck):
Collapses the `perSe` vs. `perAccidens` distinction (`ST I-II, q. 20, a. 5`), claiming
that even unforeseen *per accidens* consequences add moral goodness or malice.
-/
def MUT_ConsequentialismUnforeseenEventsCount
    (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  M.eventusSequensAdditBonitatemVelMalitiam .nonPraecogitatusEtPerAccidens

theorem MUT_ConsequentialismUnforeseenEventsCount_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_ConsequentialismUnforeseenEventsCount M := by
  intro M hB hMut
  exact (thm_I_II_q20_a5 M hB).2.1 hMut

theorem MUT_ConsequentialismUnforeseenEventsCount_counterfeit_sat :
    ∃ M_counter, MUT_ConsequentialismUnforeseenEventsCount M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState :=
    { baseState with eventusSequensAdditBonitatemVelMalitiam := fun _ => True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact MUT_ConsequentialismUnforeseenEventsCount_refuted M_counter hB trivial

/--
`MUT_PureIntentionalismExternalIrrelevant` (Abelardian pure intentionalism):
Claims that the entire goodness of an external act comes from the will *simpliciter*
and denies that external execution adds moral perfection from its matter (`ST I-II, q. 20, aa. 2, 4`).
-/
def MUT_PureIntentionalismExternalIrrelevant
    (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  M.totaBonitasExteriorisExVoluntateSimpliciter ∧
  ¬ M.actusExteriorAdditPerfectionemExMateria

theorem MUT_PureIntentionalismExternalIrrelevant_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_PureIntentionalismExternalIrrelevant M := by
  intro M hB hMut
  exact (thm_I_II_q20_a2 M hB).1 hMut.1

theorem MUT_PureIntentionalismExternalIrrelevant_counterfeit_sat :
    ∃ M_counter, MUT_PureIntentionalismExternalIrrelevant M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState :=
    { baseState with
      totaBonitasExteriorisExVoluntateSimpliciter := True
      actusExteriorAdditPerfectionemExMateria := False }
  have hMut : MUT_PureIntentionalismExternalIrrelevant M_counter := ⟨trivial, id⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_PureIntentionalismExternalIrrelevant_refuted M_counter hB hMut

/--
`MUT_SecularAutonomyWithoutMeritBeforeGod` (Secular moral autonomy):
Denies that human acts have merit or demerit before God (`ST I-II, q. 21, a. 4`) and
denies that the goodness of the will depends more on the eternal law (`ST I-II, q. 19, a. 4`).
-/
def MUT_SecularAutonomyWithoutMeritBeforeGod
    (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  ¬ M.actusHumanusMeritoriusApudDeum ∧
  ¬ M.bonitasVoluntatisDependetPlusExLegeAeterna

theorem MUT_SecularAutonomyWithoutMeritBeforeGod_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_SecularAutonomyWithoutMeritBeforeGod M := by
  intro M hB hMut
  exact hMut.1 (thm_I_II_q21_a4 M hB).1

theorem MUT_SecularAutonomyWithoutMeritBeforeGod_counterfeit_sat :
    ∃ M_counter, MUT_SecularAutonomyWithoutMeritBeforeGod M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState :=
    { baseState with
      actusHumanusMeritoriusApudDeum := False
      bonitasVoluntatisDependetPlusExLegeAeterna := False }
  have hMut : MUT_SecularAutonomyWithoutMeritBeforeGod M_counter := ⟨id, id⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_SecularAutonomyWithoutMeritBeforeGod_refuted M_counter hB hMut

/--
`MUT_Q20A3_CollapseBonitasExMateriaEtFine` (`ST I-II, q. 20, a. 3`, obj. 1–3):
Collapses the twofold distinction of goodness in external acts by asserting that the
goodness according to matter and circumstances is unqualifiedly identical with the
goodness of the interior will's intention, or denies that it is ordered to it.
-/
def MUT_Q20A3_CollapseBonitasExMateriaEtFine
    (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  M.eademBonitasInteriorisEtExterioris .bonitasExMateriaEtCircumstantiis ∨
  ¬ M.bonitasExteriorisOrdinataAdIntentionem

theorem MUT_Q20A3_CollapseBonitasExMateriaEtFine_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q20A3_CollapseBonitasExMateriaEtFine M := by
  intro M hB hMut
  rcases hMut with hMat | hNoOrd
  · exact (thm_I_II_q20_a3 M hB).2.2.2.1 hMat
  · exact hNoOrd (thm_I_II_q20_a3 M hB).2.2.2.2.1

theorem MUT_Q20A3_CollapseBonitasExMateriaEtFine_counterfeit_sat :
    ∃ M_counter, MUT_Q20A3_CollapseBonitasExMateriaEtFine M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState :=
    { baseState with
      eademBonitasInteriorisEtExterioris := fun _ => True }
  have hMut : MUT_Q20A3_CollapseBonitasExMateriaEtFine M_counter := Or.inl trivial
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_Q20A3_CollapseBonitasExMateriaEtFine_refuted M_counter hB hMut

end FormalSumma.Mutants.I_II_Q19_Q21_DeActibusHumanisMutants
