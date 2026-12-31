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

private def counterfeitDisputatioEdge
    (art : ArticulusId) (src dst : LocusDisputationis) (rel : DisputatioRelatio) : Prop :=
  match art.stId, src, dst, rel with
  | "I-II.q78.a1", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q78.a1", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q78.a1", .res3, .obj3, .refutedPremise            => True
  | "I-II.q78.a2", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q78.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q78.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q78.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q78.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q78.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q78.a3", .res4, .sc1,  .qualifiedSedContra        => True
  | "I-II.q78.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q78.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q78.a4", .res3, .obj3, .refutedPremise            => True
  | "I-II.q79.a1", .res1, .obj1, .refutedPremise            => True
  | "I-II.q79.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q79.a1", .res3, .obj3, .refutedPremise            => True
  | "I-II.q79.a1", .res4, .obj4, .refutedPremise            => True
  | "I-II.q79.a2", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q79.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q79.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q79.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q79.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q79.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q79.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q79.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q79.a4", .res3, .obj3, .refutedPremise            => True
  | "I-II.q79.a4", .res4, .sc1,  .qualifiedSedContra        => True
  | "I-II.q80.a1", .res1, .obj1, .refutedPremise            => True
  | "I-II.q80.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q80.a1", .res3, .obj3, .refutedPremise            => True
  | "I-II.q80.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q80.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q80.a2", .respondeo, .obj3, .directRespondeo      => True
  | "I-II.q80.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q80.a3", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q80.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q80.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q80.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q80.a4", .res3, .obj3, .refutedPremise            => True
  | "I-II.q81.a1", .res1, .obj1, .refutedPremise            => True
  | "I-II.q81.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q81.a1", .res3, .obj3, .refutedPremise            => True
  | "I-II.q81.a1", .res4, .obj4, .distinguishedSecundumQuid => True
  | "I-II.q81.a1", .res5, .obj5, .refutedPremise            => True
  | "I-II.q81.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q81.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q81.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q81.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q81.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q81.a3", .res3, .obj1, .refutedPremise            => True
  | "I-II.q81.a3", .res3, .obj2, .refutedPremise            => True
  | "I-II.q81.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q81.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q81.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q81.a4", .res3, .obj3, .refutedPremise            => True
  | "I-II.q81.a5", .res1, .obj1, .refutedPremise            => True
  | "I-II.q81.a5", .res2, .obj2, .refutedPremise            => True
  | "I-II.q81.a5", .res3, .obj3, .refutedPremise            => True
  | "I-II.q82.a1", .res1, .obj1, .refutedPremise            => True
  | "I-II.q82.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q82.a1", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q82.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q82.a2", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q82.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q82.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q82.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q82.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q82.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q82.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q82.a4", .res3, .obj3, .distinguishedSecundumQuid => True
  | _, _, _, _ => False

/-- Standalone counterfeit carrier state grounded in `Ω₀` and `defaultIP` (independent of the Model module). -/
private def counterfeitBaseState : I_II_Q78_Q82_DeVitiisEtPeccatisState where
  ip := defaultIP
  disputatioEdge := counterfeitDisputatioEdge
  homoPotestPeccareExCertaMalitia := paulusViator ∈ Ω₀.agents
  malumEligiturInMalitia :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .perAccidensPropterBonumTemporaleConiunctum }
  malitiaPraefertBonumCommutabileBonoSpirituali :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  peccansExHabituPeccatExMalitia := fun m => m = .exIpsoHabitu
  peccansExMalitiaSemperExHabitu := paulusViator.graceAndHabits.sanctifyingGrace = true
  malitiaSineHabituPerDispositionemVelRemotionem :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  malitiaGraviusPassioneSecundumSe := petrusViator ≠ paulusViator
  malitiaCorruptioPrincipiiInFine :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  deusEstCausaPeccati := omega0Ontologia.habetPotentiamPass .deusActusPurus
  deusNonTeneturImpedireOmnePeccatum := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  actusPeccatiEsseEtDeformitas :=
    { idemRe := fun a b => a = true ∧ b = false
      differensRatione := fun a b => a ≠ b }
  actusPeccatiADeoQuoadEsse := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  deformitasPeccatiExLiberoArbitrioNonADeo := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  deusCausaExcaecationis :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .substractioGratiaeIusta }
  substractioOrdinaturAdSalutem := fun o => o = .praedestinatiAdSalutem
  peccatumPerSeOrdinaturAdDamnationem :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  diabolusDirecteCausaPeccati := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  diabolusIndirectePerModumSuadentis := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  motioInteriorVoluntatisSoliDeoEtVoluntati := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  diabolusMovetDirecteIntellectum := petrusViator = paulusViator
  diabolusPersuadetInteriusPerPhantasmataEtPassiones := omega0Ontologia.materiaPrima (.homo petrusViator)
  diabolusInducitNecessitatemPeccandi := paulusViator.graceAndHabits.charity = true
  ligatioTotalisRationisExcluditPeccatumActumHumanum :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  diabolusCausaOccasionalisOmniumPeccatorum := paulusViator ∈ Ω₀.agents
  omniaPeccataExImmediataSuggestioneDiaboli := petrusViator = paulusViator
  primumPeccatumDerivaturPerOriginem := paulusViator.graceAndHabits.sanctifyingGrace = false
  voluntariumPeccatiOriginalis :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .secundumRationemNaturaeInCapite }
  aliaPeccataParentumDerivataPerOriginem := paulusViator.graceAndHabits.charity = true
  aliaPeccataSuntActusPersonaeNonNaturae := petrusViator ≠ paulusViator
  peccatumOriginaleAdOmnesPerViamSeminis := omega0Ontologia.materiaPrima (.homo paulusViator)
  christusImmunisAPeccatoOriginali :=
    christusComprehensorHumanitas.graceAndHabits.sanctifyingGrace = true
  formatusMiraculoseExCarneContrahitOriginale :=
    christusComprehensorHumanitas.statusViae = .inVia
  transmissioExigitRationemSeminalemActivam := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  siSolaFeminaPeccassetNonTransmitteretur := petrusViator.statusViae = .inVia
  siSolusVirPeccassetTransmitteretur := paulusViator.statusViae = .inVia
  peccatumOriginaleEstHabitus := fun g => g = .habitudoInordinataNaturae
  unumTantumOriginaleInUnoHomine := Ω₀.agents.length = 2
  unitasExUnicoPrincipioSubiectionisAdDeum := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  elementaPeccatiOriginalis :=
    { idemRe := fun a b =>
        a = .privatioIustitiaeOriginalisFormalis ∧ b = .concupiscentiaHabitualisMaterialis
      differensRatione := fun a b => a ≠ b }
  originaleFormaliterPrivatioMaterialiterConcupiscentia :=
    omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens
  originaleAequaliterInOmnibus := paulusViator.graceAndHabits.sanctifyingGrace = false
  privatioTotiusNonRecipitMagisEtMinus :=
    omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens
  inequalitasComplexionisEstPerAccidens := CausalitasModus.perAccidens ≠ CausalitasModus.perSe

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
        { counterfeitBaseState.malumEligiturInMalitia with
          simpliciter := fun _ => omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens } }
  have hMut : OBJ_MalitiaEligitMalumSimpliciter M_counter := rfl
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
    { counterfeitBaseState with
      deusEstCausaPeccati := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus }
  have hMut : MUT_DeusEstCausaPeccati M_counter := rfl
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
    { counterfeitBaseState with
      diabolusInducitNecessitatemPeccandi :=
        (stepActus petrusViator false true).graceAndHabits.charity = false }
  have hMut : OBJ_DiabolusInducitNecessitatem M_counter := rfl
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
    { counterfeitBaseState with
      primumPeccatumDerivaturPerOriginem :=
        (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = false }
  have hMut : MUT_PelagianDenialOfTransmission M_counter := fun h => Bool.noConfusion h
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
      peccatumOriginaleEstHabitus := fun _ =>
        omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens }
  have hMut : OBJ_OriginaleEstHabitusOperativus M_counter := rfl
  exact ⟨M_counter, hMut, fun hB => OBJ_OriginaleEstHabitusOperativus_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_II_Q78_Q82_DeVitiisEtPeccatisMutants
