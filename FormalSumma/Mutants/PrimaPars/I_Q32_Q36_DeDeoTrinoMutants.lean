import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q32_Q36_DeDeoTrino

/-!
@provenance st_id="I.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Essentia", "RelatioRealis", "RelatioOppositionis", "Paternitas", "Filiatio", "Spiratio", "Ratio", "Natura", "Simpliciter", "SecundumQuid", "Conveniens", "NecessariumAbsolute"]
@english_summary "Adversarial verifier mutants (OBJ-* and MUT-*) for ST I, qq. 32-36 (De Deo Trino), each dual-proven to be refuted by RespondeoBody and counterfeit-satisfiable independently of the witness model."
-/

namespace FormalSumma.Mutants.I_Q32_Q36_DeDeoTrinoMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q32_Q36_DeDeoTrino
open FormalSumma.Adjudicated.I_Q32_Q36_DeDeoTrino

/-- Independent baseline carrier state grounded in `Ω₀` for constructing counterfeit models
without importing `I_Q32_Q36_DeDeoTrinoModel`. -/
private def counterfeitBase : I_Q32_Q36_DeDeoTrinoState where
  ip := defaultIP
  EssentiaDivina := EntitasUniversi
  sysTrin := {
    essentiaUnica := .deusActusPurus
    essentiaPersonae := fun _ => .deusActusPurus
    idemReCumEssentia := fun _ => rfl
    relatioConstitutiva := fun
      | .pater => .paternitas
      | .filius => .filiatio
      | .spiritusSanctus => .spiratioPassiva
    distinctioOppositione := by
      intro p q hpq
      cases p <;> cases q <;> first | exact False.elim (hpq rfl) | decide
  }
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  distinctioNotionalis := ⟨fun _ _ => True, fun a b => a ≠ b⟩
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
  trinitasCognoscibilisRationeNaturali := False
  unitasEssentiaeCognoscibilisRatione := True
  distinctioPersonarumCognoscibilisRatione := False
  virtusCreativaCommunisTrinitati := True
  derogatFideiProbareTrinitatem := True
  rationesCongruaeTrinitatis := True
  suntNotionesInDivinis := True
  errorPraepositiviRefutatus := True
  modusSignificandiAbstractusEtConcretus := True
  notionesNonPraeiudicantSimplicitati := True
  paterDuabusRelationibusRefertur := True
  notioPertinetAd := fun n p =>
    match n, p with
    | .innascibilitas, .pater => True
    | .paternitas, .pater => True
    | .filiatio, .filius => True
    | .spiratioCommunis, .pater => True
    | .spiratioCommunis, .filius => True
    | .processio, .spiritusSanctus => True
    | _, _ => False
  numerusNotionumQuinque := True
  quattuorRelationesInNotionibus := True
  quattuorProprietatesInNotionibus := True
  tresNotionesPersonales := True
  innascibilitasRelatioPerReductionem := True
  spiratioCommunisNonProprietas := True
  pertinetAdFidem := fun _ => True
  licetOpinariCircaNotionesSineContraFidem := True
  opinioContraFidemVelPertinaxHaeresis := True
  ecclesiaDeterminanteNonLicetErrare := True
  principiumSignificatUndeProcedit := True
  paterEstPrincipium := True
  principiumSinePrioriEtPosteriori := True
  principiumNonImportatCausamInDivinis := True
  nomenPropriumPersonaeDistinguit := True
  paterEstNomenPropriumPersonaePatris := True
  paternitasDistinguitPatrem := True
  perPriusUbiRatioPerfecteSalvatur := True
  analogiaPaternitatis := .analogiaAttributionis
  unaNaturaPatrisEtFilii := True
  paternitasPerfecteInDivinis := True
  paternitasInCreaturis := fun _ => True
  paterPerPriusPersonaliterQuamEssentialiter := True
  paterPrincipiumNonDePrincipio := True
  filiusPrincipiumDePrincipio := True
  ingenitumPropriumPatri := True
  innascibilitasSignificatFontalemPlenitudinem := True
  verbumProprieConceptusIntellectus := True
  verbumImportatProcessionemAbAlio := True
  verbumInDivinisPersonaliter := True
  verbumInDivinisEssentialiter := False
  sensusVerbiOrdo := fun
    | .conceptusIntellectus => 1
    | .voxSignificans => 2
    | .imaginatioVocis => 3
    | .resSignificataPerVerbum => 4
  verbumSignificatEmanationemIntellectus := True
  filiusProceditUtVerbumPerIntellectum := True
  verbumEstNomenPropriumFilii := True
  deusCognoscendoSeCognoscitCreaturas := True
  verbumExpressivumPatris := True
  verbumExpressivumEtOperativumCreaturarum := True
  verbumImportatRespectumAdCreaturas := True
  imagoExigitSimilitudinemSpeciei := True
  imagoExigitOriginemAbExemplari := True
  processioInDivinisAdPersonasPertinet := True
  imagoInDivinisPersonaliter := True
  imagoInDivinisEssentialiter := False
  imagoEstPropriaFilii := True
  imagoEstPropriaSpiritusSancti := False
  verbumExSuaRationeSimileSpeciei := True
  amorNonExSuaRationeSimileSpeciei := True
  processioAmorisInnominata := True
  spiritusSanctusAccommodatumScripturae := True
  spiritusSanctusPropriumTertiaePersonae := True
  communitasSpiritusEtSanctitatis := True
  spiritusSignificatImpulsumAmoris := True
  spiritusSanctusProceditAFilio := True
  distinctioPersonarumSolaOppositioneRelationis := True
  amorProceditAVerbo := True
  ordoImmaterialiumAbUnoPrincipio := True
  filiusProceditASpirituSancto := False
  praepositioPerDesignatPrincipium := fun _ => True
  filiusAccipitAPatreQuodSpiritusAbEoProcedat := True
  paterSpiratSpiritumPerFilium := True
  spiritusSanctusProceditAPatrePerFilium := True
  paterEtFiliusUnumUbiNonOppositioRelationis := True
  paterEtFiliusOpponunturInSpiratione := False
  paterEtFiliusUnumPrincipiumSpiritusSancti := True
  principiumSignificaturPerModumSubstantivi := True
  unitasFormaeSpirativae := True

/-! ### Mutant 1: `OBJ_Q32_A1_NaturalReasonDemonstratesTrinity` (`ST I, q. 32, a. 1, obj. 1-2`) -/

/-- Rationalist objection claiming natural reason can demonstrate the Trinity of Persons
and that Trinitarian persuasions have absolute modal necessity. -/
def OBJ_Q32_A1_NaturalReasonDemonstratesTrinity (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  M.trinitasCognoscibilisRationeNaturali ∧
  M.distinctioPersonarumCognoscibilisRatione ∧
  M.ordoModalis.necessariumAbsolute M.rationesCongruaeTrinitatis

theorem OBJ_Q32_A1_NaturalReasonDemonstratesTrinity_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q32_A1_NaturalReasonDemonstratesTrinity M := by
  intro M hB hMut
  exact hB.2.2.1.1.1 hMut.1

theorem OBJ_Q32_A1_NaturalReasonDemonstratesTrinity_counterfeit_sat :
    ∃ M_counter, OBJ_Q32_A1_NaturalReasonDemonstratesTrinity M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q32_Q36_DeDeoTrinoState := {
    counterfeitBase with
    ordoModalis := {
      necessariumAbsolute := fun p => p
      necessariumExSuppositione := fun p => p
      conveniens := fun p => p
      possibile := fun p => p
      abs_impl_supp := fun _ h => h
      supp_impl_poss := fun _ h => h
      conv_impl_poss := fun _ h => h
    }
    trinitasCognoscibilisRationeNaturali := True
    distinctioPersonarumCognoscibilisRatione := True
  }
  refine ⟨M_counter, ⟨trivial, trivial, trivial⟩, ?_⟩
  intro hB
  exact hB.2.2.1.1.1 trivial

/-! ### Mutant 2: `MUT_Q32_A2_PraepositivusNoNotions` (`ST I, q. 32, a. 2`) -/

/-- Historical counter-position of Praepositivus denying real/rational notions in God. -/
def MUT_Q32_A2_PraepositivusNoNotions (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  ¬ M.suntNotionesInDivinis ∧ ¬ M.errorPraepositiviRefutatus

theorem MUT_Q32_A2_PraepositivusNoNotions_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q32_A2_PraepositivusNoNotions M := by
  intro M hB hMut
  exact hMut.1 hB.2.2.1.2.1.1

theorem MUT_Q32_A2_PraepositivusNoNotions_counterfeit_sat :
    ∃ M_counter, MUT_Q32_A2_PraepositivusNoNotions M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q32_Q36_DeDeoTrinoState := {
    counterfeitBase with
    suntNotionesInDivinis := False
    errorPraepositiviRefutatus := False
  }
  refine ⟨M_counter, ⟨id, id⟩, ?_⟩
  intro hB
  exact hB.2.2.1.2.1.1

/-! ### Mutant 3: `OBJ_Q34_A1_VerbumEssentialiter` (`ST I, q. 34, a. 1, obj. 1-3`) -/

/-- Objection claiming that *Verbum* in God is predicated essentially rather than personally. -/
def OBJ_Q34_A1_VerbumEssentialiter (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  M.verbumInDivinisEssentialiter ∧ ¬ M.verbumInDivinisPersonaliter

theorem OBJ_Q34_A1_VerbumEssentialiter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q34_A1_VerbumEssentialiter M := by
  intro M hB hMut
  exact hMut.2 hB.2.2.2.2.1.1.2.2.1

theorem OBJ_Q34_A1_VerbumEssentialiter_counterfeit_sat :
    ∃ M_counter, OBJ_Q34_A1_VerbumEssentialiter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q32_Q36_DeDeoTrinoState := {
    counterfeitBase with
    verbumInDivinisPersonaliter := False
    verbumInDivinisEssentialiter := True
  }
  refine ⟨M_counter, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact hB.2.2.2.2.1.1.2.2.1

/-! ### Mutant 4: `OBJ_Q35_A2_ImagoPropriaSpiritusSancti` (`ST I, q. 35, a. 2, obj. 1-3`) -/

/-- Objection claiming that the proper name *Imago* also belongs properly to the Holy Spirit. -/
def OBJ_Q35_A2_ImagoPropriaSpiritusSancti (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  M.imagoEstPropriaSpiritusSancti

theorem OBJ_Q35_A2_ImagoPropriaSpiritusSancti_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q35_A2_ImagoPropriaSpiritusSancti M := by
  intro M hB hMut
  exact hB.2.2.2.2.2.1.2.2.1 hMut

theorem OBJ_Q35_A2_ImagoPropriaSpiritusSancti_counterfeit_sat :
    ∃ M_counter, OBJ_Q35_A2_ImagoPropriaSpiritusSancti M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q32_Q36_DeDeoTrinoState := {
    counterfeitBase with
    imagoEstPropriaSpiritusSancti := True
  }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact hB.2.2.2.2.2.1.2.2.1 trivial

/-! ### Mutant 5: `MUT_Q36_A2_DenialOfFilioque` (`ST I, q. 36, a. 2 & a. 4`) -/

/-- Historical counter-position denying the *Filioque* and asserting opposition between Father and Son in spiration. -/
def MUT_Q36_A2_DenialOfFilioque (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  ¬ M.spiritusSanctusProceditAFilio ∧ M.paterEtFiliusOpponunturInSpiratione

theorem MUT_Q36_A2_DenialOfFilioque_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q36_A2_DenialOfFilioque M := by
  intro M hB hMut
  exact hMut.1 hB.2.2.2.2.2.2.2.1.1

theorem MUT_Q36_A2_DenialOfFilioque_counterfeit_sat :
    ∃ M_counter, MUT_Q36_A2_DenialOfFilioque M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q32_Q36_DeDeoTrinoState := {
    counterfeitBase with
    spiritusSanctusProceditAFilio := False
    paterEtFiliusOpponunturInSpiratione := True
  }
  refine ⟨M_counter, ⟨id, trivial⟩, ?_⟩
  intro hB
  exact hB.2.2.2.2.2.2.2.1.1

end FormalSumma.Mutants.I_Q32_Q36_DeDeoTrinoMutants
