import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q55_Q59_DeAngelis

/-!
@provenance st_id="I.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Essentia", "Esse", "Substantia", "Natura", "Quidditas", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "CognitioMedium", "GradusEntis", "ActusPurus"]
@english_summary "Canonical Ω₀ witness model for ST I, qq. 55-59 (I_Q55_Q59_DeAngelis): grounds I_Q55_Q59_DeAngelisState in Ω₀, omega0Ontologia, petrusViator, and paulusViator, proves RespondeoBody holds without vacuity, and certifies non-trivial domain distinctness (|D| > 1)."
-/

namespace FormalSumma.Models.I_Q55_Q59_DeAngelisModel

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q55_Q59_DeAngelis
open FormalSumma.Models
open FormalSumma.Adjudicated.I_Q55_Q59_DeAngelis

/-- Canonical Thomistic universe witness anchored at `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Canonical modal order witness for angelic knowledge of future contingents (`ST I, q. 57, a. 3`). -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Concrete `I_Q55_Q59_DeAngelisState` grounded in `EntitasUniversi`, `omega0Ontologia`, `petrusViator`, and `Ω₀`. -/
def witnessState : I_Q55_Q59_DeAngelisState where
  ip := defaultIP
  U := EntitasUniversi
  Species := Nat
  onto := omega0Ontologia
  modalis := witnessModalis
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

/-- Model proof: `witnessState` satisfies the full block-level `RespondeoBody` specification. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  dsimp [RespondeoBody, ImplicitPremisesActive, DisputatioWellFormed,
    CoreQ55_MediumCognitionis, CoreQ56_CognitioImmaterialium,
    CoreQ57_CognitioMaterialiumEtLimitum, CoreQ58_ModusIntelligendi,
    CoreQ59_VoluntasAngelorum, witnessState, omega0Ontologia, witnessModalis]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact defaultIP_conjunction
  · refine ⟨fun _ _ _ _ h => h, fun _ _ _ _ h => h, fun _ => trivial,
      ⟨trivial, trivial, trivial, trivial, ?_, rfl, rfl, rfl⟩⟩
    intro r hr
    exact hr rfl
  · refine ⟨⟨rfl, rfl, ?_, trivial, ?_, rfl, ?_, ?_, ?_⟩,
      ⟨?_, rfl, ⟨?_, ?_⟩, ?_, trivial⟩,
      ⟨trivial, trivial, trivial, rfl⟩⟩
    all_goals first | decide | exact id
  · refine ⟨⟨trivial, trivial, ?_, ?_, trivial, ?_⟩,
      ⟨trivial, trivial, trivial, trivial, id⟩,
      ⟨?_, ⟨rfl, ?_⟩, ?_⟩⟩
    all_goals decide
  · refine ⟨⟨trivial, trivial, trivial⟩,
      ⟨trivial, id, trivial, trivial⟩,
      ⟨rfl, ?_, trivial, trivial, trivial, id, trivial, id⟩,
      ⟨Or.inl ⟨rfl, ?_⟩, ?_, ?_, Or.inr ⟨rfl, rfl⟩, rfl⟩,
      ⟨trivial, ?_, ?_, rfl, id, trivial⟩⟩
    all_goals first
      | decide
      | (intro h; cases h with | inl h1 => exact absurd h1.1 (by decide) | inr h2 => exact absurd h2.2 (by decide))
      | (intro h; cases h)
  · refine ⟨⟨?_, trivial, rfl, id, trivial⟩,
      ⟨trivial, trivial, trivial, id⟩,
      ⟨?_, rfl, ?_, ?_⟩,
      ⟨?_, ?_, trivial⟩,
      ⟨id, rfl, id, id, trivial⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨rfl, ?_, trivial⟩⟩
    all_goals decide
  · refine ⟨⟨trivial, trivial, trivial, trivial, trivial⟩,
      ⟨⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_, ?_⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, id, trivial, ?_⟩⟩
    all_goals decide

/--
`@non_trivial_witness`: `witnessUniverse` (`Ω₀`) and `witnessState` populate a non-trivial
domain (`|D| > 1`), separating `petrusViator` from `paulusViator` as well as distinct
ontological grades (`deusActusPurus ≠ angelusMichael ≠ homo petrusViator`).
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.angelusMichael ∧
    EntitasUniversi.angelusMichael ≠ EntitasUniversi.homo petrusViator := by
  decide

end FormalSumma.Models.I_Q55_Q59_DeAngelisModel
