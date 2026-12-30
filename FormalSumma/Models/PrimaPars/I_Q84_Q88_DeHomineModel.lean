import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q84_Q88_DeHomine

/-!
@provenance st_id="I.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Essentia", "Quidditas", "Natura", "Substantia", "Accidens", "Ratio", "Virtus", "Habitus", "Participatio", "Motus", "Possibile", "Contingens", "ActusPurus", "MateriaPrima", "Simpliciter", "SecundumQuid", "SecundumSe", "QuoadNos", "PerSe", "PerAccidens", "QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Model Prover module for ST I, qq. 84-88 (I_Q84_Q88_DeHomine). Instantiates the canonical Thomistic universe Ω₀ (`witnessUniverse`) and constructs a non-trivial concrete state `witnessState` grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia` satisfying `RespondeoBody`."
-/

namespace FormalSumma.Models.I_Q84_Q88_DeHomineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q84_Q88_DeHomine
open FormalSumma.Adjudicated.I_Q84_Q88_DeHomine

/-- Canonical Thomistic universe witness pinned directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Canonical modal frame preserving contingency (`necessariumExSuppositione` without `necessariumAbsolute`). -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Concrete Thomistic cognitive state grounded in `Ω₀` (`omega0Ontologia`, `petrusViator`, `paulusViator`). -/
def witnessState : I_Q84_Q88_DeHomineState where
  ip := defaultIP
  U := EntitasUniversi
  Species := Nat
  onto := omega0Ontologia
  modalis := witnessModalis
  deus := .deusActusPurus
  angelus := .angelusMichael
  homo := .homo petrusViator
  animaIntellectiva := .homo paulusViator
  resMaterialis := .panisSubstantia
  singularisMaterialis := .panisSubstantia
  speciesIntelligibilis := 0
  futurumContingens := True
  cognitioMediumHomo := ⟨.panisSubstantia, 0⟩
  hasObjection := fun _ _ => True
  hasSedContra := fun _ => True
  hasReply := fun a r =>
    match a with
    | .I_q84_a5 | .I_q86_a3 => False
    | .I_q85_a6 | .I_q85_a7 => r = .res1
    | .I_q86_a1 => r = .res1 ∨ r = .res2 ∨ r = .res3
    | _ => True
  replyResolvesObjection := fun a r o s => (r, o, s) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o =>
    (a = .I_q84_a5 ∧ (o = .obj1 ∨ o = .obj2 ∨ o = .obj3)) ∨
    (a = .I_q85_a6 ∧ (o = .obj2 ∨ o = .obj3)) ∨
    (a = .I_q85_a7 ∧ (o = .obj1 ∨ o = .obj2)) ∨
    (a = .I_q86_a1 ∧ o = .obj1) ∨
    (a = .I_q86_a3 ∧ (o = .obj1 ∨ o = .obj2))
  -- Q.84
  cognitumInCognoscentePerModumCognoscentis := True
  cognoscitCorporaPerIntellectum := fun _ => True
  cognoscitCorporaImmaterialiterEtUniversaliter := fun _ => True
  cognoscitOmniaPerEssentiamSuam := fun x => x = .deusActusPurus
  cognoscitCorporaPerSpecies := fun x => x ≠ .deusActusPurus
  intellectusInPotentiaTamquamTabulaRasa := fun x => x = .homo paulusViator
  speciesNaturaliterInnatae := fun x => x = .angelusMichael
  speciesEffluuntAFormisSeparatis := fun _ => False
  unioAnimaeEtCorporisFrustra := False
  videtInRationibusAeternis := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .utInPrincipioCognitionisParticipato
  }
  participatioLuminisIncreati := fun _ => True
  acquiritCognitionemASensu := fun _ => True
  sensibileSolaEtSufficiensCausa := False
  intellectusAgensAbstrahitAPhantasmate := fun _ => True
  intelligitActuSineConversioneAdPhantasmata := fun _ => False
  obiectumProportionatumQuidditasInMateria := fun _ => True
  iudiciumImpediturPerOrganaSensitiva := fun _ => True
  -- Q.85
  abstrahitSpeciesAPhantasmate := fun _ => True
  abstrahereSineFalsitate := True
  speciesUtQuodIntelligiturQual := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .secundarioPerReflexionem
  }
  speciesEstMediumQuoIntelligitur := True
  negareMediumQuoDestruitScientiam := True
  intelligitPriusMagisUniversaleQuoadNos := fun _ => True
  cognitioConfusaPraeceditDistinctam := True
  intelligitMultaSimul := fun m _ => m = .perModumUnius
  intelligitComponendoEtDividendo := fun x => x = .homo paulusViator
  intelligitTotamEssentiamStatimInPrima := fun x => x = .angelusMichael
  falsitasPerSeCircaQuodQuidEst := fun _ => False
  errorIntellectusModus := CausalitasModus.perAccidens
  errorPerAccidensInCompositione := True
  unusMeliusIntelligitQuamAlius := True
  meliorDispositioIntellectusEtSensuum := True
  meliorComplexioCorporis := True
  prioritasIndivisibilisQual := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .secundumIndivisibileSpecieiEtTotius
  }
  -- Q.86
  cognoscitSingulariaMaterialia := fun m _ => m = .indirectePerReflexionemAdPhantasmata
  materiaIndividualisPrincipiumSingularis := True
  cognoscitInfinita := fun m _ => m = .inPotentiaSuccessive
  cognoscitContingentia := fun r _ => r = .secundumRationesUniversales
  scientiaContingentiumSecundumUniversalia := True
  cognoscitFutura := fun r x =>
    (r = .inSeipsisUtPraesentia ∧ x = .deusActusPurus) ∨
    (r = .inSuisCausisDeterminatisVelUtInPluribus ∧ x ≠ .deusActusPurus)
  certitudoInCausisNecessariis := True
  coniecturaInCausisUtInPluribus := True
  -- Q.87
  cognoscitSeipsum := fun m _ => m = .perActumSuumParticulariEtUniversali
  cognoscibileInquantumEstInActu := True
  cognoscitHabitusPerEssentiamDirecte := fun _ => False
  cognoscitHabitusPerActus := fun _ => True
  cognoscitPropriumActum := fun _ => True
  actusCognoscendiSecundariumPostObiectum := True
  cognoscitActumVoluntatis := fun _ => True
  intellectusEtVoluntasSeInvicemIncludunt := True
  -- Q.88
  intelligitImmaterialiaInSeipsisInVia := fun _ => False
  disproportioPhantasmatumAdImmaterialia := True
  cognoscitImmaterialiaQuidditativeExMaterial := fun _ => False
  cognoscitAnEstImmaterialiumExMaterial := fun _ => True
  deusPrimumCognitumQuoadNos := False
  quidditasMaterialisPrimumCognitumQuoadNos := True

/-- `@non_trivial_witness`: `witnessUniverse` has `|agents| > 1` (`petrusViator ≠ paulusViator`)
and `witnessState` separates ontological grades and rational agents in `Ω₀`. -/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    witnessState.deus ≠ witnessState.angelus ∧
    witnessState.angelus ≠ witnessState.homo ∧
    witnessState.homo ≠ witnessState.resMaterialis := by
  dsimp [witnessUniverse, witnessState]
  decide

/-- Model soundness theorem: `witnessState` grounded in `Ω₀` satisfies `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- ImplicitPremisesActive
    exact defaultIP_conjunction
  · -- DisputatioWellFormed
    refine ⟨fun _ _ _ _ h => h, fun _ _ _ _ h => h, fun _ => trivial,
      ⟨trivial, trivial, trivial, fun _ h => h, ?_, ?_, ?_⟩,
      ⟨trivial, trivial, trivial, rfl, ?_, ?_, ?_, ?_⟩,
      ⟨trivial, trivial, trivial, rfl, ?_, ?_, ?_, ?_⟩,
      ⟨trivial, trivial, trivial, trivial, Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl), ?_, ?_, ?_⟩,
      ⟨trivial, trivial, fun _ h => h, ?_, ?_⟩⟩
    all_goals first
      | (dsimp [witnessState]; simp)
      | (intro h; exact ResTag.noConfusion h)
  · -- CoreQ84_CognitioCorporalium
    refine ⟨⟨rfl, rfl, rfl, trivial, trivial, trivial⟩,
      ⟨EntitasUniversi.noConfusion, rfl, EntitasUniversi.noConfusion, EntitasUniversi.noConfusion⟩,
      ⟨rfl, EntitasUniversi.noConfusion, rfl⟩,
      ⟨id, id⟩,
      ⟨rfl, rfl, id, RespectusRationumAeternarum.noConfusion, rfl, trivial⟩,
      ⟨trivial, id, trivial⟩,
      ⟨id, trivial⟩,
      trivial⟩
  · -- CoreQ85_ModusIntelligendi
    refine ⟨⟨trivial, trivial⟩,
      ⟨id, RespectusSpecieiIntelligibilis.noConfusion, rfl, trivial, trivial⟩,
      ⟨trivial, trivial⟩,
      ⟨rfl, ModusMultiplicitatis.noConfusion⟩,
      ⟨rfl, EntitasUniversi.noConfusion, rfl⟩,
      ⟨id, rfl, trivial⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨id, RespectusIndivisibilis.noConfusion, rfl⟩⟩
  · -- CoreQ86_QuaeInMaterialibusCognoscit
    refine ⟨⟨ModusCognitionisSingularis.noConfusion, rfl, trivial⟩,
      ⟨ModusInfiniti.noConfusion, rfl⟩,
      ⟨rfl, RespectusContingentium.noConfusion, trivial⟩,
      ⟨Or.inl ⟨rfl, rfl⟩, ?_, Or.inr ⟨rfl, EntitasUniversi.noConfusion⟩, trivial, trivial, trivial, id⟩⟩
    intro h
    rcases h with ⟨_, hEq⟩ | ⟨hR, _⟩
    · exact EntitasUniversi.noConfusion hEq
    · exact RespectusFuturorum.noConfusion hR
  · -- CoreQ87_CognitioSui
    refine ⟨⟨ModusCognitionisSui.noConfusion, rfl, trivial⟩,
      ⟨id, trivial⟩,
      ⟨trivial, trivial⟩,
      ⟨trivial, trivial⟩⟩
  · -- CoreQ88_CognitioImmaterialium
    refine ⟨⟨id, trivial⟩,
      ⟨id, trivial⟩,
      ⟨id, trivial⟩⟩

end FormalSumma.Models.I_Q84_Q88_DeHomineModel
