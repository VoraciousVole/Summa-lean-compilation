import FormalSumma.Models.CanonicalUniverse
import FormalSumma.ImplicitPremises.I_II_Q78_Q82_DeVitiisEtPeccatis
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q78_Q82_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "Esse", "Ratio", "PerSe", "Conveniens", "Habitus", "Natura", "SecundumSe", "Motus", "Iustitia", "Ens", "Gratia", "Voluntarium", "Persona", "Essentia", "PerAccidens", "SecundumQuid", "IdemRe", "DifferensRatione", "ActusPurus", "ActusHumanus", "ActusHominis", "GradusEntis", "AnalogiaEntis", "NecessariumAbsolute", "Possibile"]
@english_summary "Adversarial mutant verification suite for ST I-II, qq. 78-82 (I_II_Q78_Q82_DeVitiisEtPeccatis): five objection and historical counter-position mutants independently refuted by RespondeoBody and proven counterfeit-satisfiable without importing the model file."
-/

namespace FormalSumma.Mutants.I_II_Q78_Q82_DeVitiisEtPeccatisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q78_Q82_DeVitiisEtPeccatis
open FormalSumma.Adjudicated.I_II_Q78_Q82_DeVitiisEtPeccatis

/-- Standalone counterfeit carrier state grounded in `Ω₀` and `defaultIP` (independent of the Model module). -/
private def counterfeitBaseState : I_II_Q78_Q82_DeVitiisEtPeccatisState where
  ip := defaultIP
  disputatioEdge := fun _ _ _ _ => True
  homoPotestPeccareExCertaMalitia := paulusViator ∈ Ω₀.agents
  malumEligiturInMalitia :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .perSeUtObiectumPrimarium => False
        | .perAccidensPropterBonumTemporaleConiunctum => True }
  malitiaPraefertBonumCommutabileBonoSpirituali := True
  peccansExHabituPeccatExMalitia := fun m => match m with
    | .exIpsoHabitu => True
    | .habensHabitummSedExPassioneVelIgnorantia => False
  peccansExMalitiaSemperExHabitu := False
  malitiaSineHabituPerDispositionemVelRemotionem := True
  malitiaGraviusPassioneSecundumSe := True
  malitiaCorruptioPrincipiiInFine := True
  deusEstCausaPeccati := False
  deusNonTeneturImpedireOmnePeccatum := True
  actusPeccatiEsseEtDeformitas :=
    { idemRe := fun a b => a = true ∧ b = false
      differensRatione := fun a b => a ≠ b }
  actusPeccatiADeoQuoadEsse := True
  deformitasPeccatiExLiberoArbitrioNonADeo := True
  deusCausaExcaecationis :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .motusMentisAdhaerentisMalo => False
        | .substractioGratiaeIusta => True }
  substractioOrdinaturAdSalutem := fun o => match o with
    | .praedestinatiAdSalutem => True
    | .reprobiAdManifestationemIustitiae => False
  peccatumPerSeOrdinaturAdDamnationem := True
  diabolusDirecteCausaPeccati := False
  diabolusIndirectePerModumSuadentis := True
  motioInteriorVoluntatisSoliDeoEtVoluntati := True
  diabolusMovetDirecteIntellectum := False
  diabolusPersuadetInteriusPerPhantasmataEtPassiones := True
  diabolusInducitNecessitatemPeccandi := False
  ligatioTotalisRationisExcluditPeccatumActumHumanum := True
  diabolusCausaOccasionalisOmniumPeccatorum := True
  omniaPeccataExImmediataSuggestioneDiaboli := False
  primumPeccatumDerivaturPerOriginem := True
  voluntariumPeccatiOriginalis :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => match r with
        | .secundumPersonamProli => False
        | .secundumRationemNaturaeInCapite => True }
  aliaPeccataParentumDerivataPerOriginem := False
  aliaPeccataSuntActusPersonaeNonNaturae := True
  peccatumOriginaleAdOmnesPerViamSeminis := True
  christusImmunisAPeccatoOriginali := True
  formatusMiraculoseExCarneContrahitOriginale := False
  transmissioExigitRationemSeminalemActivam := True
  siSolaFeminaPeccassetNonTransmitteretur := True
  siSolusVirPeccassetTransmitteretur := True
  peccatumOriginaleEstHabitus := fun g => match g with
    | .habitusOperativus => False
    | .habitudoInordinataNaturae => True
  unumTantumOriginaleInUnoHomine := True
  unitasExUnicoPrincipioSubiectionisAdDeum := True
  elementaPeccatiOriginalis :=
    { idemRe := fun a b =>
        a = .privatioIustitiaeOriginalisFormalis ∧ b = .concupiscentiaHabitualisMaterialis
      differensRatione := fun a b => a ≠ b }
  originaleFormaliterPrivatioMaterialiterConcupiscentia := True
  originaleAequaliterInOmnibus := True
  privatioTotiusNonRecipitMagisEtMinus := True
  inequalitasComplexionisEstPerAccidens := True

/-! ## Mutant 1 (`I-II.q78.a1`): Willing Evil *Simpliciter* as Primary Object -/

/-- Counter-position (`I-II.q78.a1`, Obj. 1): sinning *ex certa malitia* wills evil *simpliciter*. -/
def OBJ_MalitiaEligitMalumSimpliciter (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  M.malumEligiturInMalitia.simpliciter ()

theorem OBJ_MalitiaEligitMalumSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_MalitiaEligitMalumSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q78_a1 M hB).2.2.1 hMut

theorem OBJ_MalitiaEligitMalumSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_MalitiaEligitMalumSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q78_Q82_DeVitiisEtPeccatisState :=
    { counterfeitBaseState with
      malumEligiturInMalitia :=
        { counterfeitBaseState.malumEligiturInMalitia with simpliciter := fun _ => True } }
  have hMut : OBJ_MalitiaEligitMalumSimpliciter M_counter := trivial
  exact ⟨M_counter, hMut, fun hB => OBJ_MalitiaEligitMalumSimpliciter_refuted M_counter hB hMut⟩

/-! ## Mutant 2 (`I-II.q79.a1`): God as Cause of Sin -/

/-- Counter-position (`I-II.q79.a1`, Obj. 1–4): God is directly or indirectly the cause of sin. -/
def MUT_DeusEstCausaPeccati (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  M.deusEstCausaPeccati

theorem MUT_DeusEstCausaPeccati_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_DeusEstCausaPeccati M := by
  intro M hB hMut
  exact (thm_I_II_q79_a1 M hB).1 hMut

theorem MUT_DeusEstCausaPeccati_counterfeit_sat :
    ∃ M_counter, MUT_DeusEstCausaPeccati M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q78_Q82_DeVitiisEtPeccatisState :=
    { counterfeitBaseState with deusEstCausaPeccati := True }
  have hMut : MUT_DeusEstCausaPeccati M_counter := trivial
  exact ⟨M_counter, hMut, fun hB => MUT_DeusEstCausaPeccati_refuted M_counter hB hMut⟩

/-! ## Mutant 3 (`I-II.q80.a3`): Diabolical Temptation Necessitates Sin -/

/-- Counter-position (`I-II.q80.a3`, Obj. 1–3): the devil induces necessity of sinning upon free choice. -/
def OBJ_DiabolusInducitNecessitatem (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  M.diabolusInducitNecessitatemPeccandi

theorem OBJ_DiabolusInducitNecessitatem_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_DiabolusInducitNecessitatem M := by
  intro M hB hMut
  exact (thm_I_II_q80_a3 M hB).2.2.1 hMut

theorem OBJ_DiabolusInducitNecessitatem_counterfeit_sat :
    ∃ M_counter, OBJ_DiabolusInducitNecessitatem M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q78_Q82_DeVitiisEtPeccatisState :=
    { counterfeitBaseState with diabolusInducitNecessitatemPeccandi := True }
  have hMut : OBJ_DiabolusInducitNecessitatem M_counter := trivial
  exact ⟨M_counter, hMut, fun hB => OBJ_DiabolusInducitNecessitatem_refuted M_counter hB hMut⟩

/-! ## Mutant 4 (`I-II.q81.a1`): Pelagian Denial of Original Sin by Origin -/

/-- Counter-position (`I-II.q81.a1`, Pelagianism / Obj. 1–5): Adam's first sin is not contracted by origin. -/
def MUT_PelagianDenialOfTransmission (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  ¬ M.primumPeccatumDerivaturPerOriginem

theorem MUT_PelagianDenialOfTransmission_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_PelagianDenialOfTransmission M := by
  intro M hB hMut
  exact hMut (thm_I_II_q81_a1 M hB).2.1

theorem MUT_PelagianDenialOfTransmission_counterfeit_sat :
    ∃ M_counter, MUT_PelagianDenialOfTransmission M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q78_Q82_DeVitiisEtPeccatisState :=
    { counterfeitBaseState with primumPeccatumDerivaturPerOriginem := False }
  have hMut : MUT_PelagianDenialOfTransmission M_counter := id
  exact ⟨M_counter, hMut, fun hB => MUT_PelagianDenialOfTransmission_refuted M_counter hB hMut⟩

/-! ## Mutant 5 (`I-II.q82.a1`): Original Sin as Univocal Operative Habitus -/

/-- Counter-position (`I-II.q82.a1`, Obj. 1–2): original sin is an operative *habitus* univocally. -/
def OBJ_OriginaleEstHabitusOperativus (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  M.peccatumOriginaleEstHabitus .habitusOperativus

theorem OBJ_OriginaleEstHabitusOperativus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_OriginaleEstHabitusOperativus M := by
  intro M hB hMut
  exact (thm_I_II_q82_a1 M hB).2.1 hMut

theorem OBJ_OriginaleEstHabitusOperativus_counterfeit_sat :
    ∃ M_counter, OBJ_OriginaleEstHabitusOperativus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q78_Q82_DeVitiisEtPeccatisState :=
    { counterfeitBaseState with
      peccatumOriginaleEstHabitus := fun g => match g with
        | .habitusOperativus => True
        | .habitudoInordinataNaturae => True }
  have hMut : OBJ_OriginaleEstHabitusOperativus M_counter := trivial
  exact ⟨M_counter, hMut, fun hB => OBJ_OriginaleEstHabitusOperativus_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_II_Q78_Q82_DeVitiisEtPeccatisMutants
