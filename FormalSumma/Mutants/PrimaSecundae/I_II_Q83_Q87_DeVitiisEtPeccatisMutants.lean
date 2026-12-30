import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q83_Q87_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Ratio", "Habitus", "Vitium", "PerSe", "Possibile", "Iustitia", "Ens", "PeccatumMortale", "Accidens", "PerAccidens", "Beatitudo", "Virtus", "Motus", "UltimusFinis", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant verification suite for Summa Theologiae Prima Secundae, Questions 83-87 (I_II_Q83_Q87_DeVitiisEtPeccatis), independently constructing 6 objection and historical counter-position mutants across qq. 83-87 without importing the Model file and proving both refutation under RespondeoBody and counterfeit satisfiability for every mutant."
-/

namespace FormalSumma.Mutants.I_II_Q83_Q87_DeVitiisEtPeccatisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q83_Q87_DeVitiisEtPeccatis
open FormalSumma.Adjudicated.I_II_Q83_Q87_DeVitiisEtPeccatis

/-- Independent neutral carrier state grounded in `defaultIP` and `Ω₀` used to instantiate counterfeit models. -/
private def neutralCounterState : I_II_Q83_Q87_DeVitiisEtPeccatisState where
  ip := defaultIP
  disputatioEdge := fun _ _ _ _ => False
  modusInessendiOriginalis := fun _ => False
  caroSubiectumOriginalis :=
    { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  subiectumInAnimaEstEssentiaPerOriginem     := False
  essentiaAnimaeSubiectumAntePotentias       := False
  potentiaeSuntSubiectaPeccatorumPersonalium := False
  voluntasPrimoInficiturInclinandoAdActum    := False
  intellectusPraeceditObiectiveVoluntasMotivo := False
  potentiaSpecialiterInfecta                 := fun _ => False
  cupiditasEstRadixOmniumPeccatorumUtInPluribus := False
  cupiditasEstRadixNonExNecessitate             := False
  caritasEstRadixVirtutum                       := False
  superbiaEstInitiumOmnisPeccatiInIntentione     := False
  distinctioIntentionisEtExecutionis :=
    { idemRe := fun _ _ => False, differensRatione := fun _ _ => False }
  superbiaEtAmorSuiCoinciduntInFine := False
  vitiumCapitaleSecundumSensum      := fun _ => False
  aliaVitiaSpecialiaPraeterSuperbiamEtAvaritiamSuntCapitalia := False
  estVitiumCapitale := fun _ => False
  superbiaEstReginaNonEnumerataInterSeptem := False
  bonumNaturaeDiminuitur := fun _ => False
  bonumNaturaeTotaliterAblatum := fun _ => False
  inclinatioAdVirtutemDiminuibilis :=
    { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  radixRationalisManetEtiamInDamnatis := False
  vulnusNaturaeConsequens := fun _ => False
  modusSpeciesOrdoPrivatur := fun _ => False
  modusSpeciesOrdoDiminuitur := fun _ => False
  privatioModiSpecieiOrdinisActusEstPeccatum := False
  morsEtDefectusCorporalesEffectusPerAccidens := False
  morsEtDefectusCorporalesEffectusPerSe := False
  morsEstPoenaOriginalisRemovensProhibens := False
  corruptibilitasHominis := fun _ => False
  iustitiaOriginalisSupplevitDefectumMateriae := False
  maculaAnimaeEstEffectusPeccati := False
  maculaSecundumAspectum := fun _ => False
  lexRationisEtDivinaMensuraNitoris :=
    { estOrdinatioRationis := False
      adBonumCommune       := False
      aCuraCommunitatis    := False
      promulgatio          := False
      praecipit            := fun _ => False }
  maculaRemanetPostActumPeccati := False
  maculaTolliturPerMotumContrariumSubGratia := False
  reatusPoenaeEstDirecteEffectusPeccati := False
  poenaIncurriturInOrdine := fun _ => False
  peccatumEstPoenaPeccatiModo := fun _ => False
  peccatumAvertensAUltimoFineIncurritPoenamAeternam := False
  corruptioPrincipiiOrdinisEstExSeIrreparabilis := False
  poenaAeternaProportionatur := fun _ => False
  poenaSensusEstInfinitaSecundumQuantitatem := False
  omnePeccatumIncurritPoenamAeternam := False
  peccatumVenialeIncurritPoenamTemporalem := False
  reatusPostMaculamRemissam :=
    { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  poenaSatisfactoriaRestituitAequalitatemIustitiae := False
  relatioIustitiaePoenalis :=
    { ipsaResIusta := fun _ => False
      ratioIuris   := fun _ _ => False
      species      := fun _ => .iusNaturale
      estAlteritas := fun _ => False }
  poenaSimpliciterOrdinaturAdCulpamPropriam := False
  poenaMedicinalisInMinoriBonoNonSimpliciterMalum := False
  puniturQuisProPeccatoAlterius := fun _ => False

/-! ## Mutant 1 (`I-II.q83.a1`): Flesh as Subject of Guilt *Simpliciter* -/

/-- `ST I-II, q. 83, a. 1` objection mutant (`OBJ_1`/`OBJ_4`): asserts that original sin
inheres in the flesh as subject of guilt *simpliciter*. -/
def OBJ_Q83_A1_CaroSubiectumCulpae (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  M.modusInessendiOriginalis .subiectumCulpaeInCarne ∧
  M.caroSubiectumOriginalis.simpliciter ()

theorem OBJ_Q83_A1_CaroSubiectumCulpae_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q83_A1_CaroSubiectumCulpae M := by
  intro M hB hMut
  exact (thm_I_II_q83_a1 M hB).2.2.2.2.1 hMut.1

theorem OBJ_Q83_A1_CaroSubiectumCulpae_counterfeit_sat :
    ∃ M_counter, OBJ_Q83_A1_CaroSubiectumCulpae M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q83_Q87_DeVitiisEtPeccatisState :=
    { neutralCounterState with
      modusInessendiOriginalis := fun m => m = .subiectumCulpaeInCarne
      caroSubiectumOriginalis :=
        { simpliciter  := fun _ => omega0Ontologia.materiaPrima (.homo paulusViator)
          secundumQuid := fun _ _ => False } }
  have hMut : OBJ_Q83_A1_CaroSubiectumCulpae M_counter := ⟨rfl, trivial⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_Q83_A1_CaroSubiectumCulpae_refuted M_counter hB hMut⟩

/-! ## Mutant 2 (`I-II.q84.a3`): Capital Vice Construed Literally as Capital Punishment -/

/-- `ST I-II, q. 84, a. 3` objection mutant (`OBJ_1`): construes *vitium capitale* literally
from capital punishment (*poena capitis*) rather than directive final-cause primacy. -/
def OBJ_Q84_A3_CapitaleUtPoenaCapitis (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  M.vitiumCapitaleSecundumSensum .poenaCapitis

theorem OBJ_Q84_A3_CapitaleUtPoenaCapitis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q84_A3_CapitaleUtPoenaCapitis M := by
  intro M hB hMut
  exact (thm_I_II_q84_a3 M hB).2.1 hMut

theorem OBJ_Q84_A3_CapitaleUtPoenaCapitis_counterfeit_sat :
    ∃ M_counter, OBJ_Q84_A3_CapitaleUtPoenaCapitis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q83_Q87_DeVitiisEtPeccatisState :=
    { neutralCounterState with
      vitiumCapitaleSecundumSensum := fun s => s = .poenaCapitis }
  have hMut : OBJ_Q84_A3_CapitaleUtPoenaCapitis M_counter := rfl
  exact ⟨M_counter, hMut, fun hB => OBJ_Q84_A3_CapitaleUtPoenaCapitis_refuted M_counter hB hMut⟩

/-! ## Mutant 3 (`I-II.q85.a2`): Total Destruction of Natural Inclination to Virtue -/

/-- `ST I-II, q. 85, a. 2` historical counter-position (hyper-Augustinian total depravity):
claims sin destroys the natural inclination to virtue *simpliciter* and extinguishes its
rational root even in the damned. -/
def MUT_Q85_A2_InclinatioTotaliterDestructa (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  M.inclinatioAdVirtutemDiminuibilis.simpliciter () ∧
  ¬ M.radixRationalisManetEtiamInDamnatis

theorem MUT_Q85_A2_InclinatioTotaliterDestructa_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q85_A2_InclinatioTotaliterDestructa M := by
  intro M hB hMut
  exact (thm_I_II_q85_a2 M hB).1 hMut.1

theorem MUT_Q85_A2_InclinatioTotaliterDestructa_counterfeit_sat :
    ∃ M_counter, MUT_Q85_A2_InclinatioTotaliterDestructa M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q83_Q87_DeVitiisEtPeccatisState :=
    { neutralCounterState with
      inclinatioAdVirtutemDiminuibilis :=
        { simpliciter  := fun _ => paulusViator.statusViae = .inVia
          secundumQuid := fun _ _ => False }
      radixRationalisManetEtiamInDamnatis := False }
  have hMut : MUT_Q85_A2_InclinatioTotaliterDestructa M_counter := ⟨rfl, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_Q85_A2_InclinatioTotaliterDestructa_refuted M_counter hB hMut⟩

/-! ## Mutant 4 (`I-II.q86.a1`): Stain on the Soul as a Positive Habit or Disposition -/

/-- `ST I-II, q. 86, a. 1` objection mutant (`OBJ_3`): asserts that the stain of sin (*macula*)
is a positive quality (habit or disposition) rather than a relational privation of light. -/
def OBJ_Q86_A1_MaculaUtHabitusPositivus (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  M.maculaSecundumAspectum .quidPositivumUtHabitusVelDispositio ∧
  ¬ M.maculaSecundumAspectum .privatioNitorisInOrdineAdCausam

theorem OBJ_Q86_A1_MaculaUtHabitusPositivus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q86_A1_MaculaUtHabitusPositivus M := by
  intro M hB hMut
  exact (thm_I_II_q86_a1 M hB).2.1 hMut.1

theorem OBJ_Q86_A1_MaculaUtHabitusPositivus_counterfeit_sat :
    ∃ M_counter, OBJ_Q86_A1_MaculaUtHabitusPositivus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q83_Q87_DeVitiisEtPeccatisState :=
    { neutralCounterState with
      maculaSecundumAspectum := fun a => a = .quidPositivumUtHabitusVelDispositio }
  have hMut : OBJ_Q86_A1_MaculaUtHabitusPositivus M_counter :=
    ⟨rfl, fun h => AspectusMaculae.noConfusion h⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_Q86_A1_MaculaUtHabitusPositivus_refuted M_counter hB hMut⟩

/-! ## Mutant 5 (`I-II.q87.a4`): Pain of Sense Infinite in Quantity -/

/-- `ST I-II, q. 87, a. 4` objection mutant (`OBJ_1`–`OBJ_3`): asserts that *poena sensus* is
quantitatively infinite alongside *poena damni*, violating Aquinas's proportionality between
infinite aversion and finite conversion. -/
def OBJ_Q87_A4_PoenaSensusInfinita (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  M.poenaSensusEstInfinitaSecundumQuantitatem

theorem OBJ_Q87_A4_PoenaSensusInfinita_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q87_A4_PoenaSensusInfinita M := by
  intro M hB hMut
  exact (thm_I_II_q87_a4 M hB).2.2.1 hMut

theorem OBJ_Q87_A4_PoenaSensusInfinita_counterfeit_sat :
    ∃ M_counter, OBJ_Q87_A4_PoenaSensusInfinita M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q83_Q87_DeVitiisEtPeccatisState :=
    { neutralCounterState with
      poenaSensusEstInfinitaSecundumQuantitatem := petrusViator.statusViae = .inVia }
  have hMut : OBJ_Q87_A4_PoenaSensusInfinita M_counter := rfl
  exact ⟨M_counter, hMut, fun hB => OBJ_Q87_A4_PoenaSensusInfinita_refuted M_counter hB hMut⟩

/-! ## Mutant 6 (`I-II.q87.a5`): Stoic Rigorism — Every Sin Incurs Eternal Punishment -/

/-- `ST I-II, q. 87, a. 5` historical counter-position (Stoic parity of sins): asserts that
every sin incurs eternal punishment, collapsing venial disorder into mortal aversion from `UltimusFinis`. -/
def MUT_Q87_A5_OmnePeccatumPoenaAeterna (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  M.omnePeccatumIncurritPoenamAeternam

theorem MUT_Q87_A5_OmnePeccatumPoenaAeterna_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q87_A5_OmnePeccatumPoenaAeterna M := by
  intro M hB hMut
  exact (thm_I_II_q87_a5 M hB).2.1 hMut

theorem MUT_Q87_A5_OmnePeccatumPoenaAeterna_counterfeit_sat :
    ∃ M_counter, MUT_Q87_A5_OmnePeccatumPoenaAeterna M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q83_Q87_DeVitiisEtPeccatisState :=
    { neutralCounterState with
      omnePeccatumIncurritPoenamAeternam := paulusViator.statusViae = .inVia }
  have hMut : MUT_Q87_A5_OmnePeccatumPoenaAeterna M_counter := rfl
  exact ⟨M_counter, hMut, fun hB => MUT_Q87_A5_OmnePeccatumPoenaAeterna_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_II_Q83_Q87_DeVitiisEtPeccatisMutants
