import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q55_Q59_DeAngelis

/-!
@provenance st_id="I.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Essentia", "Esse", "Substantia", "Quidditas", "Ratio", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "NecessariumAbsolute", "ActusPurus"]
@english_summary "Adversarial mutant suite for ST I, qq. 55-59 (I_Q55_Q59_DeAngelis): defines five distinct Thomistic objection and historical counter-position mutants across qq. 55, 57, 58, and 59, proving each is both refuted by RespondeoBody and counterfeit-satisfiable over concrete Ω₀-grounded countermodels."
-/

namespace FormalSumma.Mutants.I_Q55_Q59_DeAngelisMutants

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q55_Q59_DeAngelis
open FormalSumma.Models
open FormalSumma.Adjudicated.I_Q55_Q59_DeAngelis

/-- Local modal order used to construct counterfeit-satisfiable adversarial states independently of any Model module. -/
private def counterModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Baseline `I_Q55_Q59_DeAngelisState` grounded in `omega0Ontologia` and `petrusViator` for single-thesis mutant perturbation. -/
private def counterBaseState : I_Q55_Q59_DeAngelisState where
  ip := defaultIP
  U := EntitasUniversi
  Species := Nat
  onto := omega0Ontologia
  modalis := counterModalis
  deus := .deusActusPurus
  angelus := .angelusMichael
  angelusSuperior := .angelusMichael
  angelusInferior := .angelusMichael
  angelusBonus := .angelusMichael
  daemon := .angelusMichael
  homo := .homo petrusViator
  essentiaAngeli := .angelusMichael
  intellectusAngeli := .albedoInhaerens
  voluntasAngeli := .speciesEucharisticaSineSubiecto
  futurumEventum := True
  cognitioMediumAngelus := ⟨.angelusMichael, 1⟩
  distinctioPotentiarum := {
    idemRe := fun x y => x = .deusActusPurus ∧ y = .deusActusPurus
    differensRatione := fun x y => x ≠ y
  }
  hasObjection := fun _ _ => True
  hasSedContra := fun _ => True
  hasReply := fun a _ => a ≠ .I_q58_a5
  replyResolvesObjection := fun a r o s => (r, o, s) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a _ => a = .I_q58_a5
  obiectumIntellectusEnsCommune := True
  essentiaDeterminataAdGenusEtSpeciem := fun x => x ≠ .deusActusPurus
  cognoscitOmniaPerEssentiam := fun x => x = .deusActusPurus
  cognoscitPerSpecies := fun x => x ≠ .deusActusPurus
  quoIntelligiturNonEstEssentia := fun x => x ≠ .deusActusPurus
  speciesAcceptaeARebus := fun x => x = .homo petrusViator
  speciesConnaturales := fun x => x ≠ .deusActusPurus ∧ x ≠ .homo petrusViator
  totaliterAbsolutaACorpore := fun x => x ≠ .homo petrusViator
  effluxusIntelligibilisAVerbo := fun _ => True
  propinquiorUniPrimo := fun _ _ => True
  paucioresSpecies := fun _ _ => True
  speciesMagisUniversales := fun _ _ => True
  cognoscitOmniaPerUnum := fun x => x = .deusActusPurus
  actioImmanensIntelligere := True
  unioObiectiEtCognoscentis := True
  formaPerSeSubsistens := fun x => x ≠ .homo petrusViator
  intelligibilisInActu := fun x => x ≠ .homo petrusViator
  cognoscitSePerEssentiamSuam := fun _ => True
  actusIntelligendiIdemCumSubstantia := fun x => x = .deusActusPurus
  rationesOmniumImpressaeAVerbo := fun _ => True
  ratioPropriaSecundumEsseNatEtInt := fun _ => True
  ratioAliorumSecundumEsseIntTantum := fun _ => True
  cognoscitAliumAngelum := fun _ _ => True
  cognoscitAliumPerEssentiamIllius := fun _ _ => False
  cognoscitDeumNaturaliter := {
    simpliciter := fun x => x = .deusActusPurus
    secundumQuid := fun r x => r = .inSpeculoNaturaePropriae ∧ x ≠ .deusActusPurus
  }
  modusCognitionisDeiMedius := fun x => x ≠ .deusActusPurus
  praeexistuntMaterialiaEminenterInAngelis := True
  inSubjectoPerModumSubjecti := True
  cognoscitResMaterialesImmaterialiter := fun _ => True
  cognoscitSingularia := fun _ => True
  cognoscitSingulariaInCausisUnivTantum := fun _ => False
  speciesRepraesentantFormamEtMateriam := True
  cognoscitUniversaliaEtSingulariaUnaVi := fun _ => True
  cognoscitFuturaInSeipsis := fun x => x = .deusActusPurus
  cognoscitFuturaInCausis := fun _ => True
  certitudoFuturiNecessarii := fun _ => True
  coniecturaFuturiUtInPluribus := fun _ => True
  cognoscitCasualiaUtInPaucioribus := fun _ => False
  cogitatioCordisQual := {
    simpliciter := fun x => x = .deusActusPurus
    secundumQuid := fun r x =>
      (r = .inEffectuCorporeo ∧ x ≠ .deusActusPurus) ∨
      (r = .inVoluntateProprie ∧ x = .deusActusPurus)
  }
  solusDeusScrutatorCordium := fun x => x = .deusActusPurus
  mysteriaGratiaeExPuraVoluntateDei := True
  cognoscitMysteriaGratiaeQual := {
    simpliciter := fun x => x = .deusActusPurus
    secundumQuid := fun r _ => r = .perRevelationemInVerbo
  }
  cognoscitOmniaMysteriaGratiaeAequaliter := False
  superiorIlluminatInferiorem := fun _ _ => True
  intellectusInPotentia := fun m _ => m = .habetSpeciemSedNonConsiderat
  intellectusInPotentiaPrimaAdRevelata := fun _ => True
  intellectusInPotentiaSecundaAdVerbum := fun _ => False
  beatitudoInActuVisionisVerbi := fun _ => True
  unitasOperationisExUnitateObiecti := True
  intelligitSimulSubUnaSpecie := fun _ => True
  intelligitOmniaSimulInVerbo := fun _ => True
  intelligitSimulSubDiversisSpeciebusUtDiversa := fun _ => False
  intelligitDiscurrendo := fun x => x = .homo petrusViator
  intelligitStatimInPrincipiis := fun x => x ≠ .homo petrusViator
  intueturConclusionesInPrincipiis := fun x => x ≠ .homo petrusViator
  intelligitComponendoEtDividendo := fun x => x = .homo petrusViator
  inQuidditateIntueturOmniaAttribuenda := fun x => x ≠ .homo petrusViator
  intelligitCompositionemEnuntiationumSimpliciter := fun _ => True
  falsitasPerSeInAngelo := fun _ => False
  falsitasModusInAngelo := CausalitasModus.perAccidens
  errorInBonisAngelis := fun _ => False
  errorInDaemonibusCircaNaturalia := fun _ => False
  errorPerAccidensInDaemonibusCircaSupernaturalia := fun _ => True
  cognitioMatutinaInVerbo := fun _ => True
  cognitioVespertinaInNaturaPropria := fun _ => True
  effluxusEsseAVerboAdNaturam := True
  matutinaEtVespertinaEademEssentia := fun m => m = .perVerbum
  matutinaPerfectiorVespertinaInnatis := True
  inclinatioAdBonum := fun _ => True
  cognoscitUniversalemRationemBoni := fun _ => True
  habetVoluntatem := fun _ => True
  bonumInfinitumExtraEssentiamCreaturae := True
  intellectusIntraVoluntasExtra := True
  agitAbAlioSineArbitrio := True
  agitArbitrioNonLibero := True
  agitIudicioLibero := fun _ => True
  ubicunqueIntellectusIbiLiberumArbitrium := True
  habetLiberumArbitrium := fun _ => True
  liberumArbitriumExcellentiusInAngelis := True
  potentiaeDistinguunturPerRationemFormalem := True
  obiectumVoluntatisBonumCommune := True
  dividiturAppetitusIntellectivus := fun _ => False
  dividiturAppetitusSensitivus := True
  habetAppetitumSensitivum := fun x => x = .homo petrusViator

/-! ## Mutant 1: `OBJ_I_q55_a1_AngelusPerEssentiamOmnia` (`ST I, q. 55, a. 1`) -/

/-- Objection mutant claiming an angel knows all things by its own essence without intelligible species. -/
def OBJ_I_q55_a1_AngelusPerEssentiamOmnia (M : I_Q55_Q59_DeAngelisState) : Prop :=
  M.cognoscitOmniaPerEssentiam M.angelus ∧ ¬ M.cognoscitPerSpecies M.angelus

theorem OBJ_I_q55_a1_AngelusPerEssentiamOmnia_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q55_a1_AngelusPerEssentiamOmnia M := by
  intro M hB hMut
  obtain ⟨_, _, hQ55, _, _, _, _⟩ := hB
  obtain ⟨⟨_, _, _, _, _, _, hNotOmn, _, _⟩, _⟩ := hQ55
  exact hNotOmn hMut.1

theorem OBJ_I_q55_a1_AngelusPerEssentiamOmnia_counterfeit_sat :
    ∃ M_counter, OBJ_I_q55_a1_AngelusPerEssentiamOmnia M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterBaseState with
    cognoscitOmniaPerEssentiam := fun _ => True
    cognoscitPerSpecies := fun _ => False }, ⟨trivial, id⟩, ?_⟩
  intro hB
  obtain ⟨_, _, hQ55, _, _, _, _⟩ := hB
  obtain ⟨⟨_, _, _, _, _, _, hNotOmn, _, _⟩, _⟩ := hQ55
  exact hNotOmn trivial

/-! ## Mutant 2: `MUT_I_q55_a2_SpeciesAcceptaeARebus` (`ST I, q. 55, a. 2`) -/

/-- Historical abstractionist counter-position claiming angels acquire species from sensible things rather than possessing connatural species. -/
def MUT_I_q55_a2_SpeciesAcceptaeARebus (M : I_Q55_Q59_DeAngelisState) : Prop :=
  M.speciesAcceptaeARebus M.angelus ∧ ¬ M.speciesConnaturales M.angelus

theorem MUT_I_q55_a2_SpeciesAcceptaeARebus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q55_a2_SpeciesAcceptaeARebus M := by
  intro M hB hMut
  obtain ⟨_, _, hQ55, _, _, _, _⟩ := hB
  exact hQ55.2.1.1 hMut.1

theorem MUT_I_q55_a2_SpeciesAcceptaeARebus_counterfeit_sat :
    ∃ M_counter, MUT_I_q55_a2_SpeciesAcceptaeARebus M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterBaseState with
    speciesAcceptaeARebus := fun _ => True
    speciesConnaturales := fun _ => False }, ⟨trivial, id⟩, ?_⟩
  intro hB
  obtain ⟨_, _, hQ55, _, _, _, _⟩ := hB
  exact hQ55.2.1.1 trivial

/-! ## Mutant 3: `OBJ_I_q57_a3_AngelusFuturaInSeipsis` (`ST I, q. 57, a. 3`) -/

/-- Objection mutant claiming angels know future contingent events in themselves as absolutely necessary. -/
def OBJ_I_q57_a3_AngelusFuturaInSeipsis (M : I_Q55_Q59_DeAngelisState) : Prop :=
  M.cognoscitFuturaInSeipsis M.angelus ∧ M.modalis.necessariumAbsolute M.futurumEventum

theorem OBJ_I_q57_a3_AngelusFuturaInSeipsis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q57_a3_AngelusFuturaInSeipsis M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, hQ57, _, _⟩ := hB
  exact hQ57.2.2.1.2.1 hMut.1

theorem OBJ_I_q57_a3_AngelusFuturaInSeipsis_counterfeit_sat :
    ∃ M_counter, OBJ_I_q57_a3_AngelusFuturaInSeipsis M_counter ∧ ¬ RespondeoBody M_counter := by
  let necModal : OrdoModalis := {
    necessariumAbsolute := fun p => p
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  refine ⟨{ counterBaseState with
    modalis := necModal
    cognoscitFuturaInSeipsis := fun _ => True }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  obtain ⟨_, _, _, _, hQ57, _, _⟩ := hB
  exact hQ57.2.2.1.2.1 trivial

/-! ## Mutant 4: `MUT_I_q58_a5_FalsitasPerSeInAngelo` (`ST I, q. 58, a. 5`, non-bijective) -/

/-- Counter-position claiming falsehood occurs *per se* in angelic intellection and good angels can err. -/
def MUT_I_q58_a5_FalsitasPerSeInAngelo (M : I_Q55_Q59_DeAngelisState) : Prop :=
  M.falsitasPerSeInAngelo M.angelus ∧ M.falsitasModusInAngelo = CausalitasModus.perSe

theorem MUT_I_q58_a5_FalsitasPerSeInAngelo_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q58_a5_FalsitasPerSeInAngelo M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, hQ58, _⟩ := hB
  exact hQ58.2.2.2.2.1.1 hMut.1

theorem MUT_I_q58_a5_FalsitasPerSeInAngelo_counterfeit_sat :
    ∃ M_counter, MUT_I_q58_a5_FalsitasPerSeInAngelo M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterBaseState with
    falsitasPerSeInAngelo := fun _ => True
    falsitasModusInAngelo := CausalitasModus.perSe }, ⟨trivial, rfl⟩, ?_⟩
  intro hB
  obtain ⟨_, _, _, _, _, hQ58, _⟩ := hB
  exact hQ58.2.2.2.2.1.1 trivial

/-! ## Mutant 5: `MUT_I_q59_a2_VoluntasIdemReCumEssentia` (`ST I, q. 59, aa. 2-3`) -/

/-- Counter-position claiming angelic will is identical *in re* with angelic essence and angels lack free-will. -/
def MUT_I_q59_a2_VoluntasIdemReCumEssentia (M : I_Q55_Q59_DeAngelisState) : Prop :=
  M.distinctioPotentiarum.idemRe M.essentiaAngeli M.voluntasAngeli ∧ ¬ M.habetLiberumArbitrium M.angelus

theorem MUT_I_q59_a2_VoluntasIdemReCumEssentia_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q59_a2_VoluntasIdemReCumEssentia M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, _, hQ59⟩ := hB
  exact hQ59.2.1.2.2.2.1 hMut.1

theorem MUT_I_q59_a2_VoluntasIdemReCumEssentia_counterfeit_sat :
    ∃ M_counter, MUT_I_q59_a2_VoluntasIdemReCumEssentia M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterBaseState with
    distinctioPotentiarum := {
      idemRe := fun _ _ => True
      differensRatione := fun x y => x ≠ y
    }
    habetLiberumArbitrium := fun _ => False }, ⟨trivial, id⟩, ?_⟩
  intro hB
  obtain ⟨_, _, _, _, _, _, hQ59⟩ := hB
  exact hQ59.2.1.2.2.2.1 trivial

end FormalSumma.Mutants.I_Q55_Q59_DeAngelisMutants
