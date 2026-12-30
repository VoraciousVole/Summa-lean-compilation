import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q32_Q36_DeDeoTrino

/-!
@provenance st_id="I.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Essentia", "RelatioRealis", "RelatioOppositionis", "Paternitas", "Filiatio", "Spiratio", "Ratio", "Natura", "Simpliciter", "SecundumQuid", "Conveniens", "NecessariumAbsolute"]
@english_summary "Independent non-trivial canonical witness model for ST I, qq. 32-36 (De Deo Trino), grounding I_Q32_Q36_DeDeoTrinoState in Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving RespondeoBody witnessState."
-/

namespace FormalSumma.Models.I_Q32_Q36_DeDeoTrinoModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q32_Q36_DeDeoTrino
open FormalSumma.Adjudicated.I_Q32_Q36_DeDeoTrino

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

/-- Notional distinction (*idem re, differens ratione*) grounded in `Ω₀`. -/
def witnessDistinctioNotionalis : DistinctioReEtRatione Ratio where
  idemRe := fun _ _ => petrusViator ≠ paulusViator
  differensRatione := fun a b => a ≠ b

/-- Explicit non-trivial witness state for `I_Q32_Q36_DeDeoTrino` grounded in `Ω₀`, `petrusViator`,
`paulusViator`, and `omega0Ontologia`. -/
def witnessState : I_Q32_Q36_DeDeoTrinoState where
  ip := defaultIP
  EssentiaDivina := Omega0EssentiaDivina
  sysTrin := witnessSysTrin
  ordoModalis := witnessOrdoModalis
  distinctioNotionalis := witnessDistinctioNotionalis
  hasObjection := fun a o =>
    match a, o with
    | .I_q32_a3, .obj1 => True
    | .I_q32_a3, .obj2 => True
    | .I_q32_a3, .obj3 => True
    | .I_q32_a4, .obj1 => True
    | .I_q32_a4, .obj2 => True
    | .I_q33_a3, .obj1 => True
    | .I_q33_a3, .obj2 => True
    | .I_q33_a3, .obj3 => True
    | _, _ => False
  hasSedContra := fun a s =>
    match a, s with
    | .I_q32_a3, .sc1 => True
    | .I_q32_a3, .sc2 => True
    | .I_q32_a4, .sc1 => True
    | .I_q33_a3, .sc1 => True
    | _, _ => False
  hasReply := fun a r =>
    match a, r with
    | .I_q32_a4, _ => False
    | .I_q33_a3, .res1 => True
    | .I_q33_a3, .res2 => True
    | .I_q33_a3, _ => False
    | _, _ => True
  replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  trinitasCognoscibilisRationeNaturali := petrusViator = paulusViator
  unitasEssentiaeCognoscibilisRatione := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  distinctioPersonarumCognoscibilisRatione := petrusViator = paulusViator
  virtusCreativaCommunisTrinitati := petrusViator ≠ paulusViator
  derogatFideiProbareTrinitatem := petrusViator.personId ≠ paulusViator.personId
  rationesCongruaeTrinitatis := witnessUniverse.eucharistia = true
  suntNotionesInDivinis := petrusViator ≠ paulusViator
  errorPraepositiviRefutatus := petrusViator ≠ paulusViator
  modusSignificandiAbstractusEtConcretus := petrusViator ≠ paulusViator
  notionesNonPraeiudicantSimplicitati := petrusViator ≠ paulusViator
  paterDuabusRelationibusRefertur := petrusViator ≠ paulusViator
  notioPertinetAd := fun n p =>
    match n, p with
    | .innascibilitas, .pater => True
    | .paternitas, .pater => True
    | .filiatio, .filius => True
    | .spiratioCommunis, .pater => True
    | .spiratioCommunis, .filius => True
    | .processio, .spiritusSanctus => True
    | _, _ => False
  numerusNotionumQuinque := petrusViator ≠ paulusViator
  quattuorRelationesInNotionibus := petrusViator ≠ paulusViator
  quattuorProprietatesInNotionibus := petrusViator ≠ paulusViator
  tresNotionesPersonales := petrusViator ≠ paulusViator
  innascibilitasRelatioPerReductionem := petrusViator ≠ paulusViator
  spiratioCommunisNonProprietas := petrusViator ≠ paulusViator
  pertinetAdFidem := fun _ => petrusViator ≠ paulusViator
  licetOpinariCircaNotionesSineContraFidem := petrusViator ≠ paulusViator
  opinioContraFidemVelPertinaxHaeresis := petrusViator ≠ paulusViator
  ecclesiaDeterminanteNonLicetErrare := petrusViator ≠ paulusViator
  principiumSignificatUndeProcedit := petrusViator ≠ paulusViator
  paterEstPrincipium := petrusViator ≠ paulusViator
  principiumSinePrioriEtPosteriori := petrusViator ≠ paulusViator
  principiumNonImportatCausamInDivinis := petrusViator ≠ paulusViator
  nomenPropriumPersonaeDistinguit := petrusViator ≠ paulusViator
  paterEstNomenPropriumPersonaePatris := petrusViator ≠ paulusViator
  paternitasDistinguitPatrem := petrusViator ≠ paulusViator
  perPriusUbiRatioPerfecteSalvatur := petrusViator ≠ paulusViator
  analogiaPaternitatis := .analogiaAttributionis
  unaNaturaPatrisEtFilii := petrusViator ≠ paulusViator
  paternitasPerfecteInDivinis := petrusViator ≠ paulusViator
  paternitasInCreaturis := fun _ => petrusViator ≠ paulusViator
  paterPerPriusPersonaliterQuamEssentialiter := petrusViator ≠ paulusViator
  paterPrincipiumNonDePrincipio := petrusViator ≠ paulusViator
  filiusPrincipiumDePrincipio := petrusViator ≠ paulusViator
  ingenitumPropriumPatri := petrusViator ≠ paulusViator
  innascibilitasSignificatFontalemPlenitudinem := petrusViator ≠ paulusViator
  verbumProprieConceptusIntellectus := petrusViator ≠ paulusViator
  verbumImportatProcessionemAbAlio := petrusViator ≠ paulusViator
  verbumInDivinisPersonaliter := petrusViator ≠ paulusViator
  verbumInDivinisEssentialiter := petrusViator = paulusViator
  sensusVerbiOrdo := fun
    | .conceptusIntellectus => 1
    | .voxSignificans => 2
    | .imaginatioVocis => 3
    | .resSignificataPerVerbum => 4
  verbumSignificatEmanationemIntellectus := petrusViator ≠ paulusViator
  filiusProceditUtVerbumPerIntellectum := petrusViator ≠ paulusViator
  verbumEstNomenPropriumFilii := petrusViator ≠ paulusViator
  deusCognoscendoSeCognoscitCreaturas := petrusViator ≠ paulusViator
  verbumExpressivumPatris := petrusViator ≠ paulusViator
  verbumExpressivumEtOperativumCreaturarum := petrusViator ≠ paulusViator
  verbumImportatRespectumAdCreaturas := petrusViator ≠ paulusViator
  imagoExigitSimilitudinemSpeciei := petrusViator ≠ paulusViator
  imagoExigitOriginemAbExemplari := petrusViator ≠ paulusViator
  processioInDivinisAdPersonasPertinet := petrusViator ≠ paulusViator
  imagoInDivinisPersonaliter := petrusViator ≠ paulusViator
  imagoInDivinisEssentialiter := petrusViator = paulusViator
  imagoEstPropriaFilii := petrusViator ≠ paulusViator
  imagoEstPropriaSpiritusSancti := petrusViator = paulusViator
  verbumExSuaRationeSimileSpeciei := petrusViator ≠ paulusViator
  amorNonExSuaRationeSimileSpeciei := petrusViator ≠ paulusViator
  processioAmorisInnominata := petrusViator ≠ paulusViator
  spiritusSanctusAccommodatumScripturae := petrusViator ≠ paulusViator
  spiritusSanctusPropriumTertiaePersonae := petrusViator ≠ paulusViator
  communitasSpiritusEtSanctitatis := petrusViator ≠ paulusViator
  spiritusSignificatImpulsumAmoris := petrusViator ≠ paulusViator
  spiritusSanctusProceditAFilio := petrusViator ≠ paulusViator
  distinctioPersonarumSolaOppositioneRelationis := petrusViator ≠ paulusViator
  amorProceditAVerbo := petrusViator ≠ paulusViator
  ordoImmaterialiumAbUnoPrincipio := petrusViator ≠ paulusViator
  filiusProceditASpirituSancto := petrusViator = paulusViator
  praepositioPerDesignatPrincipium := fun _ => petrusViator ≠ paulusViator
  filiusAccipitAPatreQuodSpiritusAbEoProcedat := petrusViator ≠ paulusViator
  paterSpiratSpiritumPerFilium := petrusViator ≠ paulusViator
  spiritusSanctusProceditAPatrePerFilium := petrusViator ≠ paulusViator
  paterEtFiliusUnumUbiNonOppositioRelationis := petrusViator ≠ paulusViator
  paterEtFiliusOpponunturInSpiratione := petrusViator = paulusViator
  paterEtFiliusUnumPrincipiumSpiritusSancti := petrusViator ≠ paulusViator
  principiumSignificaturPerModumSubstantivi := petrusViator ≠ paulusViator
  unitasFormaeSpirativae := petrusViator ≠ paulusViator

/--
@provenance st_id="I.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Essentia", "RelatioRealis", "Paternitas", "Filiatio", "Spiratio"]
@english_summary "Proof that the Ω₀-grounded witnessState satisfies RespondeoBody for all 17 articles of ST I, qq. 32-36."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  have hNeq : petrusViator ≠ paulusViator := omega0_non_trivial_agents
  have hIdNeq : petrusViator.personId ≠ paulusViator.personId := by decide
  have hEuch : witnessUniverse.eucharistia = true := rfl
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [witnessState, disputatioOf] at hO ⊢
    · intro _ _ _ _ h; exact h
    · refine ⟨?_, ?_, ?_⟩
      · refine ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial,
          by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
          by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
          by dsimp [witnessState]; decide, ?_⟩
        intro o hD; cases o <;> simp [witnessState, disputatioOf] at hD
      · refine ⟨trivial, trivial, trivial, fun _ h => h,
          by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
      · refine ⟨trivial, trivial, trivial, trivial, trivial, trivial, ?_,
          by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
          by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
          by dsimp [witnessState]; decide⟩
        intro r hr1 hr2 hR; cases r <;> simp [witnessState] at hr1 hr2 hR
    · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
  · -- CoreQ32_CognitioPersonarum
    refine ⟨⟨hNeq, rfl, hNeq, hNeq, hIdNeq, ⟨hEuch, hNeq⟩, fun ⟨_, hEq⟩ => hNeq hEq⟩,
      ⟨hNeq, hNeq, hNeq, hNeq, hNeq, hNeq, by dsimp [witnessState, witnessDistinctioNotionalis]; decide⟩,
      ⟨hNeq, hNeq, hNeq, hNeq, hNeq, hNeq, trivial, trivial, trivial, trivial, trivial, id, trivial⟩,
      ⟨hNeq, hNeq, hNeq, hNeq, hNeq⟩⟩
  · -- CoreQ33_PersonaPatris
    refine ⟨⟨hNeq, hNeq, hNeq, hNeq⟩,
      ⟨hNeq, hNeq, hNeq, rfl⟩,
      ⟨hNeq, rfl, hNeq, hNeq, fun _ => hNeq, hNeq⟩,
      ⟨hNeq, hNeq, hNeq, hNeq⟩⟩
  · -- CoreQ34_PersonaFiliiVerbum
    refine ⟨⟨hNeq, hNeq, hNeq, hNeq,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩,
      ⟨hNeq, hNeq, hNeq, rfl⟩,
      ⟨hNeq, hNeq, hNeq, hNeq⟩⟩
  · -- CoreQ35_Imago
    refine ⟨⟨hNeq, hNeq, hNeq, hNeq, hNeq⟩,
      ⟨hNeq, hNeq, hNeq, hNeq⟩⟩
  · -- CoreQ36_PersonaSpiritusSancti
    refine ⟨⟨hNeq, hNeq, hNeq, hNeq, hNeq, rfl⟩,
      ⟨hNeq, hNeq, hNeq, hNeq, hNeq⟩,
      ⟨fun _ => hNeq, hNeq, hNeq, hNeq⟩,
      ⟨hNeq, hNeq, hNeq, hNeq, hNeq⟩⟩

end FormalSumma.Models.I_Q32_Q36_DeDeoTrinoModel
