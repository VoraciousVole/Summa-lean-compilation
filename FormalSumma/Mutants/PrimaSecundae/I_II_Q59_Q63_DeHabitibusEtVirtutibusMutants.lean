import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q59_Q63_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "Motus", "Ratio", "Imperium", "Iustitia", "Gratia", "Natura", "Beatitudo", "LexDivina", "Simpliciter", "SecundumQuid", "MediumRationis", "MediumRei"]
@english_summary "Adversarial mutant suite for cluster I_II_Q59_Q63_DeHabitibusEtVirtutibus (ST I-II, qq. 59-63). Defines five objection and historical counter-position mutants independently of the Model module, proving both refutation under RespondeoBody and counterfeit satisfiability."
-/

namespace FormalSumma.Mutants.I_II_Q59_Q63_DeHabitibusEtVirtutibusMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q59_Q63_DeHabitibusEtVirtutibus
open FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus

/-- Local baseline *Disputatio* edge predicate grounded in `Ω₀` for constructing single-field counterfeit witnesses. -/
private def baselineDisputatio (_ : ArticulusId) (_ _ : LocusDisputationis)
    (_ : DisputatioRelatio) : Prop :=
  petrusViator.statusViae = .inVia

/-- Local baseline carrier state grounded in `Ω₀` from which single-field mutant flips are formed. -/
private def baselineCarrier : I_II_Q59_Q63_DeHabitibusEtVirtutibusState where
  ip := defaultIP
  disputatioEdge := baselineDisputatio
  virtusMoralisEstPassio := petrusViator = paulusViator
  virtusEstHabitusPrincipiumMotus := petrusViator.graceAndHabits.acquiredJustice = true
  virtusCumPassione := fun s => s = .moderataARatione
  tristitiaCompatibilisCumVirtute := fun o => o = .moderataDeMaloRepugnanteVirtuti
  omnisVirtusMoralisCircaPassionem :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .utConsequensDelectatioEtTristitia }
  iustitiaCircaOperationesNonPassiones := petrusViator.graceAndHabits.acquiredJustice = true
  virtusSinePassione := fun m => m = .circaOperationes
  redundantiaGaudiiAdAppetitumSensitivum := paulusViator.statusViae = .inVia
  tantumUnaVirtusMoralis := petrusViator = paulusViator
  virtutesMoralesSpecieDiversae := petrusViator ≠ paulusViator
  mediumOperationumVsPassionum := fun m med =>
    (m = .circaOperationes ∧ med = .mediumRei) ∨
    (m = .circaPassiones ∧ med = .mediumRationis)
  unaTantumVirtusCircaOperationes := petrusViator = paulusViator
  diversaVirtusSecundumDebitum := fun _ => petrusViator.statusViae = .inVia
  unaVirtusCircaOmnesPassiones := petrusViator = paulusViator
  unificatioVelDistinctioPassionum := fun _ => paulusViator.statusViae = .inVia
  virtutesDistinctaeSecundumObiectaAdRationem := petrusViator ≠ paulusViator
  undecimVirtutesMoralesAristotelis := Ω₀.agents.length = 2
  virtutesMoralesDicunturCardinales := petrusViator.graceAndHabits.acquiredJustice = true
  virtusHumanaPerficiensAppetitum := petrusViator.graceAndHabits.synderesis = true
  quattuorVirtutesCardinales := Ω₀.eucharistia = true
  principalitasCardinalis :=
    { simpliciter := fun v => v = .prudentia
      secundumQuid := fun _ _ => petrusViator.statusViae = .inVia }
  nullaeAliaePraeferendaeCardinalibus := petrusViator.statusViae = .inVia
  cardinalesHabitusSpecieDistincti :=
    { idemRe := fun x y => x = y
      differensRatione := fun x y => x ≠ y }
  divisioQuadruplexCardinalis := fun _ =>
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  analogiaCardinalis := fun a => a = .analogiaAttributionis
  duplexBeatitudoNaturalisEtSupernaturalis :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  virtutesTheologicaeInfusae := petrusViator.graceAndHabits.infusedVirtues = true
  proportioNaturaeTheologicae :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .participativeConsorsDivinaeNaturae }
  theologicaeDistinctaeSpecieAbHumanis :=
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia
  obiectumTheologicarumIpseDeus :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  tresVirtutesTheologicae := fun _ => petrusViator.graceAndHabits.charity = true
  ordoTheologicarum := fun _ => petrusViator.statusViae = .inVia
  virtusANatura := fun m => m ≠ .secundumPerfectionem
  virtusExAssuetudine := fun r => r = .ratioHumana
  virtutesMoralesInfusaeNecessariae := petrusViator.graceAndHabits.infusedVirtues = true
  effectusProportionanturPrincipiis :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  acquisitaEtInfusaEiusdemSpeciei := petrusViator = paulusViator
  distinctioSpecificaExRegulaEtFine := petrusViator ≠ paulusViator

/-! ## Mutant 1: `OBJ_VirtusMoralisEstPassio` (`ST I-II, q. 59, a. 1`) -/

/--
Objection mutant (`ST I-II, q. 59, a. 1`, Objs. 1-3):
identifies moral virtue with a sensitive-appetite movement (`passio`) rather than an
elective `habitus` ordered by reason.
-/
def OBJ_VirtusMoralisEstPassio
    (M : FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  M.virtusMoralisEstPassio

theorem OBJ_VirtusMoralisEstPassio_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_VirtusMoralisEstPassio M := by
  intro M hB hMut
  exact (thm_I_II_q59_a1 M hB).1 hMut

theorem OBJ_VirtusMoralisEstPassio_counterfeit_sat :
    ∃ M_counter, OBJ_VirtusMoralisEstPassio M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  let M_counter : I_II_Q59_Q63_DeHabitibusEtVirtutibusState :=
    { baselineCarrier with
      virtusMoralisEstPassio := petrusViator.statusViae = .inVia }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_I_II_q59_a1 M_counter hB).1 rfl

/-! ## Mutant 2: `MUT_SocratismUnaVirtusMoralis` (`ST I-II, q. 60, a. 1`) -/

/--
Historical Socratic/Stoic counter-position (`ST I-II, q. 60, a. 1`, Objs. 1-3):
reduces all moral virtues to a single univocal habit rather than distinct species
according to diverse relations of appetible goods to reason.
-/
def MUT_SocratismUnaVirtusMoralis
    (M : FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  M.tantumUnaVirtusMoralis

theorem MUT_SocratismUnaVirtusMoralis_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ MUT_SocratismUnaVirtusMoralis M := by
  intro M hB hMut
  exact (thm_I_II_q60_a1 M hB).1 hMut

theorem MUT_SocratismUnaVirtusMoralis_counterfeit_sat :
    ∃ M_counter, MUT_SocratismUnaVirtusMoralis M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  let M_counter : I_II_Q59_Q63_DeHabitibusEtVirtutibusState :=
    { baselineCarrier with
      tantumUnaVirtusMoralis := petrusViator.statusViae = .inVia }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_I_II_q60_a1 M_counter hB).1 rfl

/-! ## Mutant 3: `OBJ_CardinalesIdemReDifferensRatione` (`ST I-II, q. 61, a. 4`) -/

/--
Objection mutant (`ST I-II, q. 61, a. 4`, Objs. 1-3):
collapses the four cardinal virtues (e.g., justice and temperance) into general
conditions identical *in re* rather than habits specifically distinct by their objects.
-/
def OBJ_CardinalesIdemReDifferensRatione
    (M : FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  M.cardinalesHabitusSpecieDistincti.idemRe .iustitia .temperantia

theorem OBJ_CardinalesIdemReDifferensRatione_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_CardinalesIdemReDifferensRatione M := by
  intro M hB hMut
  exact (thm_I_II_q61_a4 M hB).1 hMut

theorem OBJ_CardinalesIdemReDifferensRatione_counterfeit_sat :
    ∃ M_counter, OBJ_CardinalesIdemReDifferensRatione M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  let M_counter : I_II_Q59_Q63_DeHabitibusEtVirtutibusState :=
    { baselineCarrier with
      cardinalesHabitusSpecieDistincti :=
        { baselineCarrier.cardinalesHabitusSpecieDistincti with
          idemRe := fun _ _ => petrusViator.statusViae = .inVia } }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_I_II_q61_a4 M_counter hB).1 rfl

/-! ## Mutant 4: `MUT_PelagianNaturaProportioSimpliciter` (`ST I-II, q. 62, a. 1`) -/

/--
Historical Pelagian / naturalistic counter-position (`ST I-II, q. 62, a. 1`, Objs. 1-3):
denies the *simpliciter* vs. *secundum quid* distinction by claiming human nature is
*simpliciter* proportionate to supernatural beatitude and theological virtues.
-/
def MUT_PelagianNaturaProportioSimpliciter
    (M : FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  M.proportioNaturaeTheologicae.simpliciter ()

theorem MUT_PelagianNaturaProportioSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ MUT_PelagianNaturaProportioSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q62_a1 M hB).2.2.1 hMut

theorem MUT_PelagianNaturaProportioSimpliciter_counterfeit_sat :
    ∃ M_counter, MUT_PelagianNaturaProportioSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  let M_counter : I_II_Q59_Q63_DeHabitibusEtVirtutibusState :=
    { baselineCarrier with
      proportioNaturaeTheologicae :=
        { baselineCarrier.proportioNaturaeTheologicae with
          simpliciter := fun _ => petrusViator.statusViae = .inVia } }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_I_II_q62_a1 M_counter hB).2.2.1 rfl

/-! ## Mutant 5: `OBJ_AcquisitaEtInfusaEiusdemSpeciei` (`ST I-II, q. 63, a. 4`) -/

/--
Objection mutant (`ST I-II, q. 63, a. 4`, Objs. 1-3):
collapses acquired and infused moral virtues into a single species despite their distinct
formal rule (`ratio humana` vs. `lex divina`) and distinct ultimate end.
-/
def OBJ_AcquisitaEtInfusaEiusdemSpeciei
    (M : FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  M.acquisitaEtInfusaEiusdemSpeciei

theorem OBJ_AcquisitaEtInfusaEiusdemSpeciei_refuted :
    ∀ M, FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.RespondeoBody M →
      ¬ OBJ_AcquisitaEtInfusaEiusdemSpeciei M := by
  intro M hB hMut
  exact (thm_I_II_q63_a4 M hB).1 hMut

theorem OBJ_AcquisitaEtInfusaEiusdemSpeciei_counterfeit_sat :
    ∃ M_counter, OBJ_AcquisitaEtInfusaEiusdemSpeciei M_counter ∧
      ¬ FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.RespondeoBody M_counter := by
  let M_counter : I_II_Q59_Q63_DeHabitibusEtVirtutibusState :=
    { baselineCarrier with
      acquisitaEtInfusaEiusdemSpeciei := petrusViator.statusViae = .inVia }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_I_II_q63_a4 M_counter hB).1 rfl

end FormalSumma.Mutants.I_II_Q59_Q63_DeHabitibusEtVirtutibusMutants
