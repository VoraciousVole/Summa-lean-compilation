import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q01_Q03_DeIncarnatione

/-!
@provenance st_id="III.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Conveniens", "Esse", "Gratia", "Ratio", "Accidens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Suppositum", "Hypostasis", "PersonaDivina"]
@english_summary "Adversarial mutant suite for III_Q01_Q03_DeIncarnatione (ST III, qq. 1-3). Defines 6 distinct historical counter-positions and objection mutants (Eutychianism, Nestorianism, absolute necessity, habitual-grace union, preceding merit, and Father-fittingness), proving both refutation under RespondeoBody and counterfeit satisfiability without importing the Model file."
-/

namespace FormalSumma.Mutants.III_Q01_Q03_DeIncarnationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q01_Q03_DeIncarnatione
open FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione

/-! ### Local Baseline Carrier (No Import of Model File) -/

private def baseOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => ¬ p
  possibile                 := fun _ => True
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ _ => trivial
  conv_impl_poss            := fun _ _ => trivial

private def baseTrinitas : SystemaTrinitarium EntitasUniversi where
  essentiaUnica        := .deusActusPurus
  essentiaPersonae     := fun _ => .deusActusPurus
  idemReCumEssentia    := fun _ => rfl
  relatioConstitutiva  := fun
    | .pater          => .paternitas
    | .filius         => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := by
    intro p q hpq
    cases p <;> cases q <;> first | exact (hpq rfl).elim | decide

private def baseState : III_Q01_Q03_DeIncarnationeState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := baseOrdoModalis
  trinitas := baseTrinitas
  naturaDivina := ⟨.deusActusPurus⟩
  naturaHumana := ⟨.homo petrusViator⟩
  naturaHumanaAltera := ⟨.homo paulusViator⟩
  animaChristi := .homo petrusViator
  corpusChristi := .panisSubstantia
  suppositumChristi := ⟨.deusActusPurus⟩
  personaVerbi := .deusActusPurus
  essePersonaleChristi := ⟨.deusActusPurus⟩
  essentiaUnicaDivina := ⟨.deusActusPurus⟩
  unioHypostatica := .speciesEucharisticaSineSubiecto
  actusAssumptionis := .angelusMichael
  relatioUnionis := .albedoInhaerens
  gratiaUnionis := .speciesEucharisticaSineSubiecto
  gratiaHabitualis := .albedoInhaerens
  ratioUnionis := ⟨"unio_relatio_creata"⟩
  ratioAssumptionis := ⟨"assumptio_actus_directionalis"⟩
  distinctioPersonaHypostasis :=
    ⟨fun x y => x = y, fun x y => x = .deusActusPurus ∧ y = .deusActusPurus⟩
  distinctioUnioAssumptio :=
    ⟨fun x y => x = y, fun x y => x ≠ y⟩
  modusUnionisHypostaticae := CausalitasModus.perSe
  modusUnionisAccidentalis := CausalitasModus.perAccidens
  qualComposita :=
    ⟨fun _ => False,
     fun r x => r = RespectusIncarnationis.rationeSubsistendiInDuabusNaturis ∧ x = .deusActusPurus⟩
  qualMaximaUnionum :=
    ⟨fun _ => False,
     fun r x => r = RespectusIncarnationis.inOrdineUnionisCreaturaeAdDeum ∧
       x = .speciesEucharisticaSineSubiecto⟩
  qualGratiaNaturalis :=
    ⟨fun _ => False,
     fun r x => r = RespectusIncarnationis.exPartePersonaeAbInstanti ∧
       x = .speciesEucharisticaSineSubiecto⟩
  incarnatio := False
  bonumDiffusivumSui := True
  communicatioSummaCreaturae := True
  reparatioHumaniGeneris := False
  promovetInBonum := True
  removetMalum := True
  iustitiaReparationis := True
  peccatum := True
  peccatumOriginale := False
  peccatumActuale := False
  ordinatioScripturae := True
  incarnatioSiNonFuissetPeccatum := False
  incarnatioExOrdinationeScripturae := fun s => s = StatusHypotheticusHominis.postPeccatumLapsus
  remissioPeccatiOriginalis := True
  remissioPeccatiActualis := False
  ordinatioPrincipalis := fun g => g = GenusPeccati.originale
  incarnatioInAetate := fun a => a ≠ AetasMundi.plenitudoTemporis
  cognitioInfirmitatisHumanae := fun _ => True
  ordoHumanaePraeparationis := True
  motusAdPerfectionem := fun _ _ => True
  perfectioTemporis := fun a => a = AetasMundi.plenitudoTemporis
  perfectioUniversiAnteFinem := True
  causaEfficiensBeatitudinis := fun x => x = .deusActusPurus
  unioInNatura := False
  duaeNaturaeInconfusae := True
  unioInPersona := True
  unioInSupposito := True
  unioAnimaeEtCorporis := True
  formaSubstantialisCorporis := fun a c => a = .homo petrusViator ∧ c = .panisSubstantia
  unioAccidentaliter := False
  unioPerSeInPersona := True
  estAccidensInhaerens := fun x => x = .albedoInhaerens
  unioEstAliquidCreatum := True
  relatioRealisInCreatura := fun x => x = .speciesEucharisticaSineSubiecto
  relatioRationisInDeo := True
  idemUnioEtAssumptio := False
  assumptioDirecta := fun x y => x = .deusActusPurus ∧ y = .homo petrusViator
  unioPerGratiam := fun g => g = .speciesEucharisticaSineSubiecto
  gratiaHabitualisConsequens := True
  gratiaUnionisSuperatNaturam := True
  meritaPraecesserunt := fun _ => False
  meritumRequirereSuppositum := True
  assumitPersona := fun _ _ => False
  virtusOperativaDivina := fun x => x = .deusActusPurus
  principiumActusAssumptionis := fun x => x = .deusActusPurus
  terminusAssumptionis := fun x => x = .deusActusPurus
  assumitNaturaQuoadPrincipium := fun n => n.principium = .deusActusPurus
  assumitNaturaQuoadTerminum := fun _ => False
  assumitNaturaAbstracta := fun m _ => m = ModusAbstractionis.abstractioIntellectus
  infinitaPotentiaDivina := True
  unaPersonaSineAlia := fun _ _ => True
  actioAssumptionisCommunis := True
  pluresPersonaeUnamNaturam := fun _ _ _ => True
  confusioPersonarum := False
  unaPersonaDuasNaturas := fun _ _ _ => True
  magisConveniensPersona := fun p => p = PersonaDivina.filius
  verbumExemplarCreationis := fun p => p = PersonaDivina.filius
  reparatioPerSapientiam := fun p => p = PersonaDivina.filius
  filiatioAdoptivaConformitas := fun p => p = PersonaDivina.filius
  obiectioHold := fun _ _ => False
  sedContraHold := fun _ _ => True
  respondeoHold := fun _ => True
  responsioHold := fun _ _ => True
  nexusResolvit := fun _ => True

/-! ### Mutant Definitions, Refutations, and Counterfeit Satisfiability -/

/-- `MUT_Eutyches_unioInNatura` (`ST III, q. 2, a. 1`): Eutychian counter-position asserting that the union occurred in the nature. -/
def MUT_Eutyches_unioInNatura (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.unioInNatura

theorem MUT_Eutyches_unioInNatura_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M →
      ¬ MUT_Eutyches_unioInNatura M := by
  intro M hB hMut
  exact (thm_III_q2_a1 M hB).1 hMut

theorem MUT_Eutyches_unioInNatura_counterfeit_sat :
    ∃ M_counter, MUT_Eutyches_unioInNatura M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q01_Q03_DeIncarnationeState := { baseState with unioInNatura := True }
  exact ⟨M_c, trivial, fun hB => MUT_Eutyches_unioInNatura_refuted M_c hB trivial⟩

/-- `MUT_Nestorius_unioAccidentaliter` (`ST III, q. 2, a. 6`): Nestorian counter-position asserting accidental union. -/
def MUT_Nestorius_unioAccidentaliter (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.unioAccidentaliter

theorem MUT_Nestorius_unioAccidentaliter_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M →
      ¬ MUT_Nestorius_unioAccidentaliter M := by
  intro M hB hMut
  exact (thm_III_q2_a6 M hB).1 hMut

theorem MUT_Nestorius_unioAccidentaliter_counterfeit_sat :
    ∃ M_counter, MUT_Nestorius_unioAccidentaliter M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q01_Q03_DeIncarnationeState := { baseState with unioAccidentaliter := True }
  exact ⟨M_c, trivial, fun hB => MUT_Nestorius_unioAccidentaliter_refuted M_c hB trivial⟩

/-- `MUT_NecessitasAbsoluta_incarnatio` (`ST III, q. 1, a. 2`): Counter-position collapsing fittingness into absolute necessity. -/
def MUT_NecessitasAbsoluta_incarnatio (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.ordoModalis.necessariumAbsolute M.incarnatio

theorem MUT_NecessitasAbsoluta_incarnatio_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M →
      ¬ MUT_NecessitasAbsoluta_incarnatio M := by
  intro M hB hMut
  exact (thm_III_q1_a2 M hB).1 hMut

theorem MUT_NecessitasAbsoluta_incarnatio_counterfeit_sat :
    ∃ M_counter, MUT_NecessitasAbsoluta_incarnatio M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q01_Q03_DeIncarnationeState :=
    { baseState with
      ordoModalis :=
        { baseOrdoModalis with
          necessariumAbsolute := fun _ => True
          necessariumExSuppositione := fun _ => True
          abs_impl_supp := fun _ _ => trivial
          supp_impl_poss := fun _ _ => trivial } }
  exact ⟨M_c, trivial, fun hB => MUT_NecessitasAbsoluta_incarnatio_refuted M_c hB trivial⟩

/-- `MUT_GratiaHabitualis_unio` (`ST III, q. 2, a. 10`): Counter-position claiming union took place through habitual grace. -/
def MUT_GratiaHabitualis_unio (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.unioPerGratiam M.gratiaHabitualis

theorem MUT_GratiaHabitualis_unio_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M →
      ¬ MUT_GratiaHabitualis_unio M := by
  intro M hB hMut
  exact (thm_III_q2_a10 M hB).2.1 hMut

theorem MUT_GratiaHabitualis_unio_counterfeit_sat :
    ∃ M_counter, MUT_GratiaHabitualis_unio M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q01_Q03_DeIncarnationeState := { baseState with unioPerGratiam := fun _ => True }
  exact ⟨M_c, trivial, fun hB => MUT_GratiaHabitualis_unio_refuted M_c hB trivial⟩

/-- `MUT_MeritaPraecedentia_incarnatio` (`ST III, q. 2, a. 11`): Counter-position asserting created merits preceded the union. -/
def MUT_MeritaPraecedentia_incarnatio (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  ∃ x : M.U, M.meritaPraecesserunt x

theorem MUT_MeritaPraecedentia_incarnatio_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M →
      ¬ MUT_MeritaPraecedentia_incarnatio M := by
  intro M hB ⟨x, hx⟩
  exact (thm_III_q2_a11 M hB).1 x hx

theorem MUT_MeritaPraecedentia_incarnatio_counterfeit_sat :
    ∃ M_counter, MUT_MeritaPraecedentia_incarnatio M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q01_Q03_DeIncarnationeState :=
    { baseState with meritaPraecesserunt := fun x => x = .homo petrusViator }
  have hWit : MUT_MeritaPraecedentia_incarnatio M_c := ⟨.homo petrusViator, rfl⟩
  exact ⟨M_c, hWit, fun hB => MUT_MeritaPraecedentia_incarnatio_refuted M_c hB hWit⟩

/-- `OBJ_III_q3_a8_paterMagisConveniens` (`ST III, q. 3, a. 8`): Objection mutant claiming the Father is most fittingly incarnate. -/
def OBJ_III_q3_a8_paterMagisConveniens (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.magisConveniensPersona PersonaDivina.pater

theorem OBJ_III_q3_a8_paterMagisConveniens_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M →
      ¬ OBJ_III_q3_a8_paterMagisConveniens M := by
  intro M hB hMut
  exact (thm_III_q3_a8 M hB).2.1 hMut

theorem OBJ_III_q3_a8_paterMagisConveniens_counterfeit_sat :
    ∃ M_counter, OBJ_III_q3_a8_paterMagisConveniens M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q01_Q03_DeIncarnationeState :=
    { baseState with magisConveniensPersona := fun _ => True }
  exact ⟨M_c, trivial, fun hB => OBJ_III_q3_a8_paterMagisConveniens_refuted M_c hB trivial⟩

/-- `MUT_III_q1_a4_ordinatioPrincipalis_actuale` (`ST III, q. 1, a. 4`): Counter-position claiming the Incarnation was principally ordered to taking away actual sin rather than original sin. -/
def MUT_III_q1_a4_ordinatioPrincipalis_actuale (M : III_Q01_Q03_DeIncarnationeState) : Prop :=
  M.ordinatioPrincipalis GenusPeccati.actuale

theorem MUT_III_q1_a4_ordinatioPrincipalis_actuale_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M →
      ¬ MUT_III_q1_a4_ordinatioPrincipalis_actuale M := by
  intro M hB hMut
  exact (thm_III_q1_a4 M hB).2.1 hMut

theorem MUT_III_q1_a4_ordinatioPrincipalis_actuale_counterfeit_sat :
    ∃ M_counter, MUT_III_q1_a4_ordinatioPrincipalis_actuale M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q01_Q03_DeIncarnationeState :=
    { baseState with ordinatioPrincipalis := fun _ => True }
  exact ⟨M_c, trivial, fun hB => MUT_III_q1_a4_ordinatioPrincipalis_actuale_refuted M_c hB trivial⟩

end FormalSumma.Mutants.III_Q01_Q03_DeIncarnationeMutants
