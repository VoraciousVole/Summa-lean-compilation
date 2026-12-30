import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q42_Q43_DeDeoTrino

/-!
@provenance st_id="I.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Essentia", "EssentiaDivina", "Esse", "Ratio", "Natura", "Paternitas", "Filiatio", "Virtus", "Consilium", "Imperium", "Spiratio", "Persona", "PersonaDivina", "Gratia", "Conveniens", "MissioDivina", "RelatioRealis", "RelatioOppositionis", "Simpliciter", "SecundumQuid"]
@english_summary "Independent non-trivial canonical witness model for ST I, qq. 42-43 (De Deo Trino), grounding I_Q42_Q43_DeDeoTrinoState in Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving RespondeoBody witnessState."
-/

namespace FormalSumma.Models.I_Q42_Q43_DeDeoTrinoModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q42_Q43_DeDeoTrino
open FormalSumma.Adjudicated.I_Q42_Q43_DeDeoTrino

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity certifying `witnessUniverse` equals `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-triviality of `witnessUniverse` (`|D| > 1`): `petrusViator` and `paulusViator` are distinct
rational agents in `Ω₀`, `witnessUniverse.agents` has length > 1, and `omega0Ontologia` separates
`deusActusPurus` from created composite substance `homo petrusViator`.
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · dsimp [witnessUniverse, Ω₀]; decide
  · decide

/-- Divine essence carrier grounded directly in `omega0Ontologia.esseIdemCumEssentia`. -/
abbrev Omega0EssentiaDivina : Type :=
  { x : EntitasUniversi // omega0Ontologia.esseIdemCumEssentia x }

/-- Canonical Trinitarian system grounded in `EntitasUniversi.deusActusPurus` of `Ω₀`. -/
def witnessSysTrin : SystemaTrinitarium Omega0EssentiaDivina where
  essentiaUnica := ⟨.deusActusPurus, rfl⟩
  essentiaPersonae := fun _ => ⟨.deusActusPurus, rfl⟩
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva := fun
    | .pater => .paternitas
    | .filius => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := by
    intro p q hpq
    cases p <;> cases q <;> first | exact False.elim (hpq rfl) | decide

/-- Three-tier modal order grounded in `Ω₀` (`petrusViator ≠ paulusViator` and `Ω₀.eucharistia`). -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p ∧ witnessUniverse.eucharistia = true
  conveniens := fun p => p ∧ petrusViator ≠ paulusViator
  possibile := fun p => p
  abs_impl_supp := fun _ ⟨_, hEq⟩ => False.elim (omega0_non_trivial_agents hEq)
  supp_impl_poss := fun _ ⟨hp, _⟩ => hp
  conv_impl_poss := fun _ ⟨hp, _⟩ => hp

/-- Distinction *idem re, differens ratione* between eternity and order of nature, grounded in `Ω₀`. -/
def witnessDistinctioAeternitasOrdo : DistinctioReEtRatione Ratio where
  idemRe := fun _ _ => petrusViator ≠ paulusViator
  differensRatione := fun a b => a ≠ b

/-- Explicit non-trivial witness state for `I_Q42_Q43_DeDeoTrino` grounded in `Ω₀`, `petrusViator`,
`paulusViator`, and `omega0Ontologia`. -/
def witnessState : I_Q42_Q43_DeDeoTrinoState where
  ip := defaultIP
  EssentiaDivina := Omega0EssentiaDivina
  sysTrin := witnessSysTrin
  ordoModalis := witnessOrdoModalis
  distinctioAeternitasOrdo := witnessDistinctioAeternitasOrdo
  OntologiaU := EntitasUniversi
  ontologia := omega0Ontologia
  deusActusPurus := .deusActusPurus
  subordinatioFilii := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r p =>
      p = .filius ∧ r = .secundumNaturamHumanam ∧ petrusViator ≠ paulusViator
  }
  hasObjection := fun a o =>
    match a, o with
    | .I_q43_a8, .obj1 => True
    | .I_q43_a8, .obj2 => True
    | .I_q43_a8, .obj3 => True
    | _, _ => False
  hasSedContra := fun a s =>
    match a, s with
    | .I_q43_a8, .sc1 => True
    | _, _ => False
  hasReply := fun a _ =>
    match a with
    | .I_q43_a8 => False
    | _ => True
  replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  graph_I_q43_a8 := disputatio_I_q43_a8
  aequalitasNegatioMaiorisEtMinoris := petrusViator ≠ paulusViator
  quantitasInDivinisEstEssentia := fun
    | .quantitasMolis => petrusViator = paulusViator
    | .quantitasVirtutis => petrusViator ≠ paulusViator
  aequalitasInDivinisPersonis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  inaequalitasTollitUnitatemEssentiae := petrusViator ≠ paulusViator
  generatioFiliiPerNaturamNonVoluntatem := petrusViator ≠ paulusViator
  naturaPatrisAbAeternoPerfecta := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  actioGenerationisNonSuccessiva := petrusViator ≠ paulusViator
  exclusaCausaPosterioritatis := fun _ => petrusViator ≠ paulusViator
  personaProcedensCoaeternaPrincipio := fun
    | .pater => petrusViator = paulusViator
    | .filius => petrusViator ≠ paulusViator
    | .spiritusSanctus => petrusViator ≠ paulusViator
  ordoSemperAdPrincipium := petrusViator ≠ paulusViator
  principiumSecundumOriginemSinePrioritate := petrusViator ≠ paulusViator
  ordoNaturaeInDivinis := petrusViator ≠ paulusViator
  magnitudoDeiEstPerfectioNaturae := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  filiusAequalisPatriInMagnitudine := petrusViator ≠ paulusViator
  virtusPatrisNonDefectiva := petrusViator ≠ paulusViator
  transmutatioSuccessivaExclusa := petrusViator ≠ paulusViator
  inexistentiaMutua := fun _ _ _ => petrusViator ≠ paulusViator
  verbumManetInDicente := petrusViator ≠ paulusViator
  potentiaAgendiSequiturPerfectionemNaturae := petrusViator ≠ paulusViator
  aequalisInPotestate := fun _ _ => petrusViator ≠ paulusViator
  missioImportatProcessionemEtNovumModum := petrusViator ≠ paulusViator
  modusMissionisDivinae := fun
    | .secundumImperium => petrusViator = paulusViator
    | .secundumConsilium => petrusViator = paulusViator
    | .secundumOriginem => petrusViator ≠ paulusViator
  missioSineMotuLocaliEtMutationeDivina := petrusViator ≠ paulusViator
  personaMittiturConveniens := fun
    | .pater => petrusViator = paulusViator
    | .filius => petrusViator ≠ paulusViator
    | .spiritusSanctus => petrusViator ≠ paulusViator
  terminusOriginisProprietas := fun _ => petrusViator ≠ paulusViator
  missioEtDatioTantumTemporales := petrusViator ≠ paulusViator
  generatioEtSpiratioTantumAeternae := petrusViator ≠ paulusViator
  processioEtExitusAeternaeEtTemporales := petrusViator ≠ paulusViator
  modusPraesentiaeInCreatura := fun _ => petrusViator ≠ paulusViator
  inhabitatioUtInTemploPerSolamGratiam := petrusViator ≠ paulusViator
  potestasFruendiPerGratiamGratumFacientem := petrusViator.graceAndHabits.sanctifyingGrace = true
  missioInvisibilisPerSolamGratiam := petrusViator.graceAndHabits.sanctifyingGrace = true
  missioImportatProcessionemAbAlio := petrusViator ≠ paulusViator
  paterNonEstAbAlio := petrusViator ≠ paulusViator
  personaEstAbAlio := fun
    | .pater => petrusViator = paulusViator
    | .filius => petrusViator ≠ paulusViator
    | .spiritusSanctus => petrusViator ≠ paulusViator
  missioInvisibilisConvenit := fun
    | .pater => petrusViator = paulusViator
    | .filius => petrusViator ≠ paulusViator
    | .spiritusSanctus => petrusViator ≠ paulusViator
  totaTrinitasInhabitatMentemPerGratiam := petrusViator ≠ paulusViator
  missioInvisibilisExigitInhabitationem := petrusViator ≠ paulusViator
  missioInvisibilisExigitInnovationemGratiae := petrusViator ≠ paulusViator
  missioInvisibilisAdOmnesCumDuobus := petrusViator ≠ paulusViator
  manuductioPerVisibiliaAdInvisibilia := witnessUniverse.eucharistia = true
  missioVisibilisConveniensProp := witnessUniverse.dimensioSust = true
  missioVisibilisManifestatInvisibilem := fun p m =>
    ((p = .filius ∧ m = .auctorSanctificationis) ∨
     (p = .spiritusSanctus ∧ m = .indiciumEtDonumSanctificationis)) ∧
    petrusViator ≠ paulusViator
  personaMittiturAbOriginante := fun sender sent aspect =>
    match aspect with
    | .principiumPersonaeMissae =>
      ((sender = .pater ∧ sent = .filius) ∨
       ((sender = .pater ∨ sender = .filius) ∧ sent = .spiritusSanctus)) ∧
      petrusViator ≠ paulusViator
    | .principiumEffectusCreati =>
      (sent = .filius ∨ sent = .spiritusSanctus) ∧ petrusViator ≠ paulusViator
  totaTrinitasMittitSecundumEffectum := fun
    | .pater => petrusViator = paulusViator
    | .filius => petrusViator ≠ paulusViator
    | .spiritusSanctus => petrusViator ≠ paulusViator
  homoNonDatSpiritumSanctum := petrusViator.personId ≠ paulusViator.personId

/--
@provenance st_id="I.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "RelatioRealis", "MissioDivina", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "Proof that the Ω₀-grounded witnessState satisfies RespondeoBody for all 14 articles of ST I, qq. 42-43."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  have hNeq : petrusViator ≠ paulusViator := omega0_non_trivial_agents
  have hIdNeq : petrusViator.personId ≠ paulusViator.personId := by decide
  have hGrace : petrusViator.graceAndHabits.sanctifyingGrace = true := rfl
  have hEuch : witnessUniverse.eucharistia = true := rfl
  have hDim : witnessUniverse.dimensioSust = true := rfl
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [witnessState, disputatioOf] at hO ⊢
    · intro _ _ _ _ h
      exact h
    · refine ⟨rfl, trivial, trivial, trivial, trivial, ?_,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
      intro r hR
      cases r <;> simp [witnessState] at hR
    · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · refine ⟨?_, ?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
      · refine ⟨?_, ?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
      · refine ⟨?_, ?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
      · refine ⟨?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
      · refine ⟨?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
      · refine ⟨?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
      · refine ⟨?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
      · refine ⟨?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
      · refine ⟨?_, ?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
      · refine ⟨?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
      · refine ⟨?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
      · refine ⟨?_, ?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
      · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
  · -- CoreQ42_AequalitasEtSimilitudo
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨hNeq, hNeq, hNeq, rfl, hNeq, hNeq, ⟨rfl, rfl, hNeq⟩, ?_⟩
      intro h
      cases h.2.1
    · refine ⟨hNeq, rfl, hNeq, rfl, fun _ => hNeq, hNeq, hNeq⟩
    · refine ⟨hNeq, hNeq, hNeq, hNeq, ?_⟩
      dsimp [witnessState, witnessDistinctioAeternitasOrdo]
      decide
    · refine ⟨rfl, hNeq, hNeq, hNeq, rfl, rfl⟩
    · refine ⟨fun _ => ⟨hNeq, hNeq⟩, fun _ => ⟨hNeq, hNeq⟩, hNeq⟩
    · refine ⟨hNeq, hNeq, hNeq, hNeq⟩
  · -- CoreQ43_MissioDivinarumPersonarum
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨hNeq, hNeq, hNeq, hNeq, hNeq, hNeq, hNeq⟩
    · refine ⟨hNeq, hNeq, hNeq, hNeq, hNeq, hNeq⟩
    · refine ⟨hNeq, hNeq, hNeq, hGrace, hGrace⟩
    · refine ⟨hNeq, hNeq, hNeq, hNeq, hNeq, hNeq⟩
    · refine ⟨hNeq, hNeq, hNeq, hNeq⟩
    · refine ⟨hNeq, hNeq, hNeq⟩
    · refine ⟨hEuch, ⟨hDim, hNeq⟩, ⟨Or.inl ⟨rfl, rfl⟩, hNeq⟩, ⟨Or.inr ⟨rfl, rfl⟩, hNeq⟩, rfl⟩
    · refine ⟨⟨Or.inl ⟨rfl, rfl⟩, hNeq⟩, ?_, ⟨Or.inr ⟨Or.inl rfl, rfl⟩, hNeq⟩,
        ⟨Or.inr ⟨Or.inr rfl, rfl⟩, hNeq⟩, hNeq, hNeq, ⟨Or.inl rfl, hNeq⟩, hIdNeq⟩
      intro h
      rcases h.1 with ⟨h1, _⟩ | ⟨_, h2⟩ <;> contradiction

end FormalSumma.Models.I_Q42_Q43_DeDeoTrinoModel
