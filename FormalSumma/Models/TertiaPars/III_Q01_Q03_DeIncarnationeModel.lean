import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q01_Q03_DeIncarnatione

/-!
@provenance st_id="III.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Conveniens", "Esse", "Beatitudo", "Iustitia", "Gratia", "Ratio", "CausaEfficiens", "Motus", "Essentia", "FormaSubstantialis", "Accidens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Suppositum", "Substantia", "Hypostasis", "PersonaDivina", "Virtus"]
@english_summary "Canonical Ω₀ witness model proving satisfiability and non-triviality of RespondeoBody for III_Q01_Q03_DeIncarnatione (ST III, qq. 1-3, 26 articles) over EntitasUniversi, petrusViator, paulusViator, and omega0Ontologia."
-/

namespace FormalSumma.Models.III_Q01_Q03_DeIncarnationeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q01_Q03_DeIncarnatione
open FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione

/-- Canonical universe anchor for the `III_Q01_Q03_DeIncarnatione` model. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Proof linking `witnessUniverse` directly to the shared canonical universe `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Three-tier modal order separating fittingness, suppositional necessity, absolute necessity, and possibility. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun _ => True
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ _ => trivial
  conv_impl_poss            := fun _ _ => trivial

/-- Canonical Trinitarian system grounded in `EntitasUniversi.deusActusPurus`. -/
def witnessTrinitas : SystemaTrinitarium EntitasUniversi where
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

/-- Witness state instantiating `III_Q01_Q03_DeIncarnationeState` over `Ω₀`, `petrusViator`,
`paulusViator`, and `omega0Ontologia`. -/
def witnessState : III_Q01_Q03_DeIncarnationeState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := witnessOrdoModalis
  trinitas := witnessTrinitas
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
  incarnatio := True
  bonumDiffusivumSui := True
  communicatioSummaCreaturae := True
  reparatioHumaniGeneris := True
  promovetInBonum := True
  removetMalum := True
  iustitiaReparationis := True
  peccatum := True
  peccatumOriginale := True
  peccatumActuale := True
  ordinatioScripturae := True
  incarnatioSiNonFuissetPeccatum := False
  incarnatioExOrdinationeScripturae := fun s => s = StatusHypotheticusHominis.postPeccatumLapsus
  remissioPeccatiOriginalis := True
  remissioPeccatiActualis := True
  ordinatioPrincipalis := fun g => g = GenusPeccati.originale
  incarnatioInAetate := fun a => a = AetasMundi.plenitudoTemporis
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
  assumitPersona := fun p n => p = PersonaDivina.filius ∧ n = ⟨.homo petrusViator⟩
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

/-- Constructive proof that `witnessState` satisfies `RespondeoBody` across all 26 articles of `ST III, qq. 1-3`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.III_Q01_Q03_DeIncarnatione.RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- ImplicitPremisesActive
    exact ⟨trivial, trivial, trivial, trivial, trivial⟩
  · -- DisputatioSound
    exact ⟨fun _ _ _ _ => ⟨trivial, id⟩, fun _ _ _ _ => ⟨trivial, id⟩, fun _ _ _ => ⟨trivial, id⟩⟩
  · -- q1_a1
    exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q1_a2
    exact ⟨id, id, fun h => h, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q1_a3
    exact ⟨trivial, fun _ => ⟨(fun h => by cases h), rfl⟩, id, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q1_a4
    exact ⟨rfl, by simp [witnessState], fun _ => ⟨trivial, trivial⟩, fun _ => trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q1_a5
    exact ⟨by simp [witnessState, witnessOrdoModalis], trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q1_a6
    exact ⟨by simp [witnessState, witnessOrdoModalis], rfl, rfl, trivial, rfl, trivial, trivial, trivial, trivial, trivial⟩
  · -- q2_a1
    exact ⟨id, trivial, by simp [witnessState], rfl, trivial, trivial, trivial, trivial, trivial⟩
  · -- q2_a2
    exact ⟨trivial, rfl, rfl, trivial, trivial, trivial, trivial, trivial⟩
  · -- q2_a3
    exact ⟨trivial, rfl, ⟨rfl, rfl⟩, trivial, trivial, trivial, trivial, trivial⟩
  · -- q2_a4
    exact ⟨rfl, id, by simp [witnessState], ⟨rfl, rfl⟩, trivial, trivial, trivial, trivial, trivial⟩
  · -- q2_a5
    exact ⟨trivial, ⟨rfl, rfl⟩, trivial, rfl, trivial, trivial, trivial, trivial, trivial⟩
  · -- q2_a6
    exact ⟨id, by simp [witnessState], by simp [witnessState, omega0Ontologia, gradusOf], trivial, rfl, rfl, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q2_a7
    exact ⟨trivial, rfl, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q2_a8
    exact ⟨id, by simp [witnessState], by simp [witnessState], ⟨rfl, rfl⟩, by simp [witnessState], trivial, trivial, trivial, trivial, trivial⟩
  · -- q2_a9
    exact ⟨id, by simp [witnessState], ⟨rfl, rfl⟩, trivial, trivial, trivial, trivial, trivial⟩
  · -- q2_a10
    exact ⟨rfl, by simp [witnessState], trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q2_a11
    exact ⟨fun _ h => h, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q2_a12
    exact ⟨id, by simp [witnessState], ⟨rfl, rfl⟩, trivial, trivial, trivial, trivial, trivial⟩
  · -- q3_a1
    exact ⟨⟨rfl, rfl⟩, rfl, rfl, rfl, trivial, trivial, trivial, trivial, trivial⟩
  · -- q3_a2
    exact ⟨rfl, by simp [witnessState], rfl, trivial, trivial, trivial, trivial, trivial⟩
  · -- q3_a3
    exact ⟨rfl, by simp [witnessState], trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q3_a4
    exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q3_a5
    exact ⟨fun _ => trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q3_a6
    exact ⟨id, fun _ _ _ => trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q3_a7
    exact ⟨by simp [witnessState, omega0_non_trivial_agents], fun _ _ _ _ => trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- q3_a8
    exact ⟨rfl, by simp [witnessState], by simp [witnessState], rfl, rfl, rfl, ⟨rfl, rfl⟩, trivial, trivial, trivial, trivial, trivial⟩

/-- `@non_trivial_witness`: Domain distinctness (`|D| > 1`) across `Ω₀` rational agents and Christological natures. -/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    witnessState.naturaHumana ≠ witnessState.naturaHumanaAltera ∧
    witnessState.naturaDivina.principium ≠ witnessState.naturaHumana.principium := by
  refine ⟨omega0_non_trivial_agents, by decide, ?_, ?_⟩
  · intro h
    cases h
  · intro h
    cases h

end FormalSumma.Models.III_Q01_Q03_DeIncarnationeModel
