import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q18_Q22_DeIncarnatione

/-!
@provenance st_id="III.q18.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Suppositum", "Hypostasis", "Persona", "Ratio", "Electio", "Virtus", "Gratia", "Essentia", "Esse", "Simpliciter", "SecundumQuid", "CausaInstrumentalis", "Sacramentum"]
@english_summary "Canonical Thomistic witness model for ST III, qq. 18-22 (Christ's two wills, operations, merit, subjection, prayer, and eternal priesthood) grounded in the non-trivial product-state universe Ω₀."
-/

namespace FormalSumma.Models.III_Q18_Q22_DeIncarnationeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q18_Q22_DeIncarnatione
open FormalSumma.Adjudicated.III_Q18_Q22_DeIncarnatione

/-- Canonical universe witness anchored to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Witness universe equality with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Distinctness of rational agents in `witnessUniverse` (`|D| > 1`), ensuring the carrier domain
does not collapse to a singleton.
-/
theorem witnessUniverse_non_trivial : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

/--
@non_trivial_witness
Distinctness of ontological grades (`ActusPurus` vs. composite rational creature) in `EntitasUniversi`.
-/
theorem witnessEntitates_distinct :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator := by
  decide

/-- Canonical `OrdoModalis` witness separating `conveniens` from `necessariumAbsolute`. -/
private def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

/-- Canonical `SystemaTrinitarium` over `EntitasUniversi` anchored to `deusActusPurus`. -/
private def witnessTrinitas : SystemaTrinitarium EntitasUniversi where
  essentiaUnica     := EntitasUniversi.deusActusPurus
  essentiaPersonae  := fun _ => EntitasUniversi.deusActusPurus
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva := fun
    | .pater          => .paternitas
    | .filius         => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := by
    intro p q hpq
    cases p <;> cases q <;> simp_all

/--
@non_trivial_witness
Concrete `III_Q18_Q22_DeIncarnationeState` grounded in `Ω₀`, `petrusViator`, `paulusViator`,
and `omega0Ontologia`.
-/
def witnessState : III_Q18_Q22_DeIncarnationeState where
  ip               := defaultIP
  U                := EntitasUniversi
  EssentiaDivina   := EntitasUniversi
  ontologia        := omega0Ontologia
  ordoModalis      := witnessOrdoModalis
  trinitas         := witnessTrinitas
  christus              := EntitasUniversi.homo petrusViator
  pater                 := EntitasUniversi.deusActusPurus
  suppositumVerbi       := ⟨EntitasUniversi.deusActusPurus⟩
  naturaDivina          := ⟨EntitasUniversi.deusActusPurus⟩
  naturaHumana          := ⟨EntitasUniversi.homo petrusViator⟩
  voluntasDivina        := EntitasUniversi.deusActusPurus
  voluntasHumana        := EntitasUniversi.homo petrusViator
  voluntasSensualitatis := EntitasUniversi.homo paulusViator
  esseGratiae       := ⟨EntitasUniversi.homo petrusViator⟩
  essentiaSacerdotii := ⟨EntitasUniversi.homo petrusViator⟩
  ratioVoluntatis   := ⟨"Voluntas"⟩
  ratioMeriti       := ⟨"Meritum"⟩
  ratioSacerdotii   := ⟨"Sacerdotium"⟩
  predSensualitasVoluntas := ⟨fun _ => False, fun r _ => r = .secundumParticipationemSensualitatis⟩
  predVoluntasPluralis    := ⟨fun _ => False, fun r _ => r = .secundumActusEtRationes⟩
  predLiberumArbitrium    := ⟨fun _ => False, fun r _ => r = .secundumRationemUtRatio⟩
  predConformitasVoliti   := ⟨fun _ => False, fun r _ => r = .secundumRationemUtRatio⟩
  predContrarietas        := ⟨fun _ => False, fun r _ => r = .secundumActusEtRationes⟩
  predSubiectioPatri      := ⟨fun _ => False, fun r _ => r = .secundumHumanamNaturam⟩
  predSubiectioSibi       := ⟨fun _ => False, fun r _ => r = .secundumHumanamNaturam⟩
  predOratio              := ⟨fun _ => False, fun r _ => r = .secundumHumanamNaturam⟩
  predHostia              := ⟨fun _ => False, fun r _ => r = .secundumHumanamNaturam⟩
  predEffectusSacerdotii  := ⟨fun _ => False, fun r _ => r = .secundumExpiationemAliorum⟩
  -- Q18
  duaeVoluntatesInChristo             := True
  unaTantumVoluntasInChristo          := False
  voluntasPertinetAdNaturam           := fun n v =>
    (n.principium = EntitasUniversi.deusActusPurus ∧ v = EntitasUniversi.deusActusPurus) ∨
    (n.principium = EntitasUniversi.homo petrusViator ∧ v = EntitasUniversi.homo petrusViator)
  actioPertinetAdSuppositum           := fun s => s.subiectum = EntitasUniversi.deusActusPurus
  instrumentumConiunctumDivinitatis   := fun v m =>
    v = EntitasUniversi.homo petrusViator ∧ m = ModusCausalitatisSacramentalis.causaInstrumentalis
  voluntasSensualitatisInChristo      := True
  voluntasRationisInChristo           := True
  sensualitasSubiectaRationi          := True
  unaPotentiaVoluntatisRationis       := True
  voluntasUtNaturaInChristo           := True
  voluntasUtRatioInChristo            := True
  liberumArbitriumInChristo           := True
  electioInChristo                    := True
  impeccabilitasChristi               := True
  impeccabilitasDestruitLibertatem    := False
  voluntasUtRatioConformisDivinae     := True
  voluntasUtNaturaRefugitPoenam       := True
  voluntasSensualitatisRefugitPoenam  := True
  deusVoluitNaturalemMotumHumanitatis := True
  contrarietasVoluntatumInChristo     := False
  oppositioInEodemEtSecundumIdem      := False
  diversitasAbsqueContrarietate       := True
  -- Q19
  duaeOperationesDivinitatisEtHumanitatis := True
  unaTantumOperatioInChristo              := False
  operatioPropriaSecundumNaturam          := fun _ => True
  operatioTheandricaConcurrens            := True
  unaOperatioProprieHumanaExRatione       := True
  pluresOperationesSecundumPotentias      := True
  imperiumRationisUnitOrdinem             := True
  christusSibiMeruitGloriamCorporis       := True
  christusSibiMeruitGratiamVelBeatitudinem := False
  christusSimulViatorEtComprehensor       := True
  statusCorporisChristiInPassionisTempore := StatusViae.inVia
  statusAnimaeChristi                     := StatusViae.comprehensorBeatus
  christusNobisMeruitSalutem              := True
  gratiaCapitisInChristo                  := True
  solidaritasCorporisMystici              := True
  -- Q20
  christusSubiectusPatriSecundumHumanam       := True
  christusSubiectusPatriSecundumDivinam       := False
  christusSubiectusSibiSecundumHumanamDivinae := True
  subiectioEtDominiumInSuppositoRationeNaturae := True
  christusSubiectusSibiSecundumEandemNaturam  := False
  -- Q21
  convenitChristoOrare                         := True
  oratioEstExplicatioVoluntatisApudDeum        := True
  christusOratSecundumHumanamNaturam           := True
  sensualitasElicitOrationem                   := False
  ratioOratProSensualitate                     := True
  convenitChristoOrareProSeipso                := True
  christusOratProGloriaResurrectionis          := True
  christusExprimitAffectumSensualitatisSubord  := True
  omnisOratioChristiExaudita                   := True
  oratioProprieExprimitVoluntatemUtRatio       := True
  voluntasUtRatioSemperConcordatDeo            := True
  -- Q22
  convenitChristoEsseSacerdotem                := True
  sacerdosEstMediatorDeiEtPopuli               := True
  christusSacerdosSecundumHumanamNaturam       := True
  christusIdemSacerdosEtHostia                 := True
  sacrificiumVisibileSignumInvisibilis         := True
  hostiaImmaculataSinePeccato                  := True
  effectusSacerdotiiExpiatioPeccatorum         := True
  deletioMaculaeCulpaePerGratiam               := True
  remissioReatusPoenaePerSatisfactionem        := True
  effectusSacerdotiiPertinetPrimarioAdAlios    := True
  christusNullumHabuitPeccatumExpiandum        := True
  sacerdotiumChristiInAeternum                 := True
  oblatioSacrificiiSemelTransiens              := True
  consummatioSacrificiiAeterna                 := True
  sacerdotiumSecundumOrdinemMelchisedech       := True
  sacerdotiumLegisVeterisFiguraChristi         := True
  melchisedechFiguraEucharistiaeEtAeternitatis := True
  -- Disputatio predicates
  obiectioHold       := fun _ _ => False
  sedContraHold      := fun _ _ => True
  sedContraQualified := fun _ _ => True
  respondeoHold      := fun _ => True
  responsioHold      := fun _ _ => True
  nexusResolvit      := fun n =>
    (n.target = LocusDisputationis.obiectio 3 ∧ n.resIndex.isSome = true) →
      (n.articulus ≠ id_III_q19_a2 ∧
       n.articulus ≠ id_III_q21_a4 ∧
       n.articulus ≠ id_III_q22_a5)

/-- Proof that `witnessState` satisfies the full restrictive `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.III_Q18_Q22_DeIncarnatione.RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioSound
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro _ _ _ _; exact ⟨trivial, id⟩
    · intro _ _ _ _; exact ⟨trivial, id⟩
    · intro _ _ _; exact ⟨trivial, id⟩
    · intro _ _ _ _; exact ⟨trivial, trivial⟩
  · -- Body_Q18
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- Body_III_q18_a1
      refine ⟨trivial, id, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩, rfl, ⟨rfl, rfl⟩,
              trivial, trivial, ?_, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q18_a2
      refine ⟨trivial, trivial, trivial, id, rfl, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q18_a3
      refine ⟨trivial, trivial, trivial, id, rfl, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q18_a4
      refine ⟨trivial, trivial, trivial, id, id, rfl, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q18_a5
      refine ⟨trivial, trivial, trivial, trivial, id, rfl, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q18_a6
      refine ⟨id, id, trivial, id, rfl, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
  · -- Body_Q19
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- Body_III_q19_a1
      refine ⟨trivial, id, trivial, trivial, trivial, trivial, trivial,
              ?_, ?_, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q19_a2 (non-bijective: OBJ_3 absorbed)
      refine ⟨trivial, trivial, trivial, trivial, trivial, trivial,
              ?_, ?_, ?_, ?_⟩
      · dsimp [witnessState]; decide
      · dsimp [witnessState]; decide
      · dsimp [witnessState]; decide
      · intro _ _ h; exact (h ⟨rfl, rfl⟩).1 rfl
    · -- Body_III_q19_a3
      refine ⟨trivial, id, trivial, rfl, rfl, trivial, trivial,
              ?_, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q19_a4
      refine ⟨trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
  · -- Body_Q20
    refine ⟨?_, ?_⟩
    · -- Body_III_q20_a1
      refine ⟨trivial, id, id, rfl, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q20_a2 (non-bijective: RES_4 -> SC_1)
      refine ⟨trivial, trivial, id, id, rfl, trivial, trivial, trivial, trivial,
              ?_, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
  · -- Body_Q21
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- Body_III_q21_a1
      refine ⟨trivial, trivial, trivial, trivial, id, rfl, trivial, trivial,
              ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q21_a2
      refine ⟨id, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q21_a3
      refine ⟨trivial, trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
      all_goals (dsimp [witnessState] <;> decide)
    · -- Body_III_q21_a4 (non-bijective: OBJ_3 absorbed)
      refine ⟨trivial, trivial, trivial, trivial, trivial,
              ?_, ?_, ?_, ?_, ?_⟩
      · dsimp [witnessState] <;> decide
      · dsimp [witnessState] <;> decide
      · dsimp [witnessState] <;> decide
      · dsimp [witnessState] <;> decide
      · intro _ _ h; exact (h ⟨rfl, rfl⟩).2.1 rfl
  · -- Body_Q22
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- Body_III_q22_a1
      refine ⟨trivial, trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q22_a2
      refine ⟨trivial, trivial, trivial, id, rfl, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q22_a3
      refine ⟨trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q22_a4
      refine ⟨trivial, trivial, id, rfl, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide
    · -- Body_III_q22_a5 (non-bijective: OBJ_3 absorbed)
      refine ⟨trivial, trivial, trivial, trivial, trivial,
              ?_, ?_, ?_, ?_⟩
      · dsimp [witnessState]; decide
      · dsimp [witnessState]; decide
      · dsimp [witnessState]; decide
      · intro _ _ h; exact (h ⟨rfl, rfl⟩).2.2 rfl
    · -- Body_III_q22_a6
      refine ⟨trivial, trivial, trivial, trivial, trivial, ?_, ?_, ?_⟩
      all_goals dsimp [witnessState]; decide

end FormalSumma.Models.III_Q18_Q22_DeIncarnationeModel
