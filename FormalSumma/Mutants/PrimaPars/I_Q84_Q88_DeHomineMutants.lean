import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q84_Q88_DeHomine

/-!
@provenance st_id="I.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Quidditas", "Ratio", "Substantia", "Participatio", "Contingens", "Simpliciter", "SecundumQuid", "QuoadNos", "QuodIntelligitur", "QuoIntelligitur"]
@english_summary "Adversarial Verifier module for ST I, qq. 84-88 (I_Q84_Q88_DeHomine). Defines six distinct philosophical and objection mutants (`MUT_*` / `OBJ_*`) flipping key fields of `I_Q84_Q88_DeHomineState`, and proves for every mutant both that `RespondeoBody` refutes it (`_refuted`) and that a counterfeit model satisfies the mutant while violating `RespondeoBody` (`_counterfeit_sat`), without importing the Model file."
-/

namespace FormalSumma.Mutants.I_Q84_Q88_DeHomineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q84_Q88_DeHomine
open FormalSumma.Adjudicated.I_Q84_Q88_DeHomine

/-- Baseline modal frame used by counterfeit mutant states. -/
def baseCounterfeitModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Clean baseline state grounded in `Ω₀` (`omega0Ontologia`) from which mutant states flip targeted theses. -/
def baseCounterfeitState : I_Q84_Q88_DeHomineState where
  ip := defaultIP
  U := EntitasUniversi
  Species := Nat
  onto := omega0Ontologia
  modalis := baseCounterfeitModalis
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
  cognoscitSeipsum := fun m _ => m = .perActumSuumParticulariEtUniversali
  cognoscibileInquantumEstInActu := True
  cognoscitHabitusPerEssentiamDirecte := fun _ => False
  cognoscitHabitusPerActus := fun _ => True
  cognoscitPropriumActum := fun _ => True
  actusCognoscendiSecundariumPostObiectum := True
  cognoscitActumVoluntatis := fun _ => True
  intellectusEtVoluntasSeInvicemIncludunt := True
  intelligitImmaterialiaInSeipsisInVia := fun _ => False
  disproportioPhantasmatumAdImmaterialia := True
  cognoscitImmaterialiaQuidditativeExMaterial := fun _ => False
  cognoscitAnEstImmaterialiumExMaterial := fun _ => True
  deusPrimumCognitumQuoadNos := False
  quidditasMaterialisPrimumCognitumQuoadNos := True

/-! ## Mutant 1: Platonism & Avicennian Emanation (`ST I, q. 84, aa. 3-4`) -/

/-- Counter-position claiming the human intellectual soul possesses innate species and receives species by emanation from separate forms. -/
def MUT_Platonismus_Innatismus (M : I_Q84_Q88_DeHomineState) : Prop :=
  M.speciesNaturaliterInnatae M.animaIntellectiva ∧
  M.speciesEffluuntAFormisSeparatis M.animaIntellectiva

theorem MUT_Platonismus_Innatismus_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody M →
      ¬ MUT_Platonismus_Innatismus M := by
  intro M hB hMut
  exact hB.2.2.1.2.2.1.2.1 hMut.1

theorem MUT_Platonismus_Innatismus_counterfeit_sat :
    ∃ M_counter, MUT_Platonismus_Innatismus M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody M_counter := by
  let M_counter : I_Q84_Q88_DeHomineState :=
    { baseCounterfeitState with
      speciesNaturaliterInnatae := fun _ => True
      speciesEffluuntAFormisSeparatis := fun _ => True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact hB.2.2.1.2.2.1.2.1 trivial

/-! ## Mutant 2: Empiricist Sensualism (`ST I, q. 84, aa. 6-7`) -/

/-- Objection mutant claiming sensible objects alone are the total and sufficient cause of intellectual knowledge without conversion to phantasms. -/
def OBJ_I_q84_a6_Sensualismus (M : I_Q84_Q88_DeHomineState) : Prop :=
  M.sensibileSolaEtSufficiensCausa ∧
  M.intelligitActuSineConversioneAdPhantasmata M.animaIntellectiva

theorem OBJ_I_q84_a6_Sensualismus_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody M →
      ¬ OBJ_I_q84_a6_Sensualismus M := by
  intro M hB hMut
  exact hB.2.2.1.2.2.2.2.2.1.2.1 hMut.1

theorem OBJ_I_q84_a6_Sensualismus_counterfeit_sat :
    ∃ M_counter, OBJ_I_q84_a6_Sensualismus M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody M_counter := by
  let M_counter : I_Q84_Q88_DeHomineState :=
    { baseCounterfeitState with
      sensibileSolaEtSufficiensCausa := True
      intelligitActuSineConversioneAdPhantasmata := fun _ => True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact hB.2.2.1.2.2.2.2.2.1.2.1 trivial

/-! ## Mutant 3: Representationalism — Species as `Quod` (`ST I, q. 85, a. 2`) -/

/-- Counter-position claiming the intelligible species is *simpliciter* and primarily *that which* is understood (`quod intelligitur`) rather than *quo intelligitur*. -/
def MUT_Repraesentationalismus_SpeciesUtQuod (M : I_Q84_Q88_DeHomineState) : Prop :=
  M.speciesUtQuodIntelligiturQual.simpliciter M.resMaterialis ∧
  M.speciesUtQuodIntelligiturQual.secundumQuid .primarioUtQuod M.resMaterialis

theorem MUT_Repraesentationalismus_SpeciesUtQuod_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody M →
      ¬ MUT_Repraesentationalismus_SpeciesUtQuod M := by
  intro M hB hMut
  exact hB.2.2.2.1.2.1.1 hMut.1

theorem MUT_Repraesentationalismus_SpeciesUtQuod_counterfeit_sat :
    ∃ M_counter, MUT_Repraesentationalismus_SpeciesUtQuod M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody M_counter := by
  let M_counter : I_Q84_Q88_DeHomineState :=
    { baseCounterfeitState with
      speciesUtQuodIntelligiturQual := {
        simpliciter := fun _ => True
        secundumQuid := fun _ _ => True
      } }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact hB.2.2.2.1.2.1.1 trivial

/-! ## Mutant 4: Direct Intellection of Material Singulars & Actual Infinite (`ST I, q. 86, aa. 1-2`) -/

/-- Objection mutant claiming the human intellect directly and primarily knows material singulars and actually grasps the infinite. -/
def OBJ_I_q86_a1_CognitioDirectaSingularis (M : I_Q84_Q88_DeHomineState) : Prop :=
  M.cognoscitSingulariaMaterialia .directeEtPrimario M.animaIntellectiva ∧
  M.cognoscitInfinita .inActu M.animaIntellectiva

theorem OBJ_I_q86_a1_CognitioDirectaSingularis_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody M →
      ¬ OBJ_I_q86_a1_CognitioDirectaSingularis M := by
  intro M hB hMut
  exact hB.2.2.2.2.1.1.1 hMut.1

theorem OBJ_I_q86_a1_CognitioDirectaSingularis_counterfeit_sat :
    ∃ M_counter, OBJ_I_q86_a1_CognitioDirectaSingularis M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody M_counter := by
  let M_counter : I_Q84_Q88_DeHomineState :=
    { baseCounterfeitState with
      cognoscitSingulariaMaterialia := fun _ _ => True
      cognoscitInfinita := fun _ _ => True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact hB.2.2.2.2.1.1.1 trivial

/-! ## Mutant 5: Immediate Essence Self-Knowledge (`ST I, q. 87, a. 1` & `q. 88, a. 1`) -/

/-- Objection mutant claiming the intellectual soul knows itself immediately through its bare essence and understands separated substances in themselves in this life. -/
def OBJ_I_q87_a1_CognitioSuiPerEssentiam (M : I_Q84_Q88_DeHomineState) : Prop :=
  M.cognoscitSeipsum .perEssentiamSuamImmediatam M.animaIntellectiva ∧
  M.intelligitImmaterialiaInSeipsisInVia M.animaIntellectiva

theorem OBJ_I_q87_a1_CognitioSuiPerEssentiam_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody M →
      ¬ OBJ_I_q87_a1_CognitioSuiPerEssentiam M := by
  intro M hB hMut
  exact hB.2.2.2.2.2.1.1.1 hMut.1

theorem OBJ_I_q87_a1_CognitioSuiPerEssentiam_counterfeit_sat :
    ∃ M_counter, OBJ_I_q87_a1_CognitioSuiPerEssentiam M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody M_counter := by
  let M_counter : I_Q84_Q88_DeHomineState :=
    { baseCounterfeitState with
      cognoscitSeipsum := fun _ _ => True
      intelligitImmaterialiaInSeipsisInVia := fun _ => True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact hB.2.2.2.2.2.1.1.1 trivial

/-! ## Mutant 6: Ontologism — God First Known `Quoad Nos` (`ST I, q. 88, a. 3` & `q. 84, a. 5`) -/

/-- Counter-position claiming God is the first object known *quoad nos* and the human soul beholds material things *simpliciter* in the eternal reasons. -/
def MUT_Ontologismus_DeusPrimumCognitum (M : I_Q84_Q88_DeHomineState) : Prop :=
  M.deusPrimumCognitumQuoadNos ∧
  M.videtInRationibusAeternis.simpliciter M.resMaterialis

theorem MUT_Ontologismus_DeusPrimumCognitum_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody M →
      ¬ MUT_Ontologismus_DeusPrimumCognitum M := by
  intro M hB hMut
  exact hB.2.2.2.2.2.2.2.2.1 hMut.1

theorem MUT_Ontologismus_DeusPrimumCognitum_counterfeit_sat :
    ∃ M_counter, MUT_Ontologismus_DeusPrimumCognitum M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q84_Q88_DeHomine.RespondeoBody M_counter := by
  let M_counter : I_Q84_Q88_DeHomineState :=
    { baseCounterfeitState with
      deusPrimumCognitumQuoadNos := True
      videtInRationibusAeternis := {
        simpliciter := fun _ => True
        secundumQuid := fun r _ => r = .utInPrincipioCognitionisParticipato
      } }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact hB.2.2.2.2.2.2.2.2.1 trivial

end FormalSumma.Mutants.I_Q84_Q88_DeHomineMutants
