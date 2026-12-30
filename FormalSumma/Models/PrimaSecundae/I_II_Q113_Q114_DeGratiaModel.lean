import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q113_Q114_DeGratia

/-!
@provenance st_id="I-II.q113.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Virtus", "BonumCommune", "Iustitia", "IustitiaLegalis", "PeccatumMortale", "Gratia", "Ratio", "Esse", "FormaSubstantialis", "SecundumSe", "Natura", "Simpliciter", "SecundumQuid", "Ius", "IusPaternum", "PerSe", "Voluntarium", "UltimusFinis"]
@english_summary "Canonical Ω₀ witness model for FormalSumma.Adjudicated.I_II_Q113_Q114_DeGratia (ST I-II, qq. 113-114), grounding all 20 articles on justification and merit in witnessUniverse = Ω₀, petrusViator, paulusViator, and omega0Ontologia, with non-triviality proofs and full RespondeoBody satisfaction."
-/

namespace FormalSumma.Models.I_II_Q113_Q114_DeGratiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q113_Q114_DeGratia
open FormalSumma.Adjudicated.I_II_Q113_Q114_DeGratia

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional confirmation that `witnessUniverse` is `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) carries a multi-agent domain (`|agents| > 1`) containing
distinct rational wayfarers `petrusViator` (justified in sanctifying grace and charity)
and `paulusViator` (ungodly prior to `stepGratia`), together with distinct ontological grades
in `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 :=
  ⟨omega0_non_trivial_agents, by decide⟩

/-- Kernel-grounded modal ordering separating `conveniens` and `possibile` from `necessariumAbsolute`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p ∧ witnessUniverse.eucharistia = true
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h

/-- Faithful *Disputatio* edge predicate matching all 20 articles (including the 3 non-bijective articles). -/
def witnessDisputatioEdge (a : ArticulusId) (src dst : LocusDisputationis)
    (rel : DisputatioRelatio) : Prop :=
  match a.stId, src, dst, rel with
  | "I-II.q113.a1", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a1", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a2", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q113.a2", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q113.a2", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a3", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a3", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a3", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a4", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a5", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a5", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a5", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a6", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a6", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q113.a6", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a7", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a7", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a7", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a7", .res4, .obj4, .refutedPremise => True
  | "I-II.q113.a7", .res5, .obj5, .distinguishedSecundumQuid => True
  | "I-II.q113.a8", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q113.a8", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a8", .res3, .obj3, .refutedPremise => True
  | "I-II.q113.a9", .respondeo, .obj1, .directRespondeo => True
  | "I-II.q113.a9", .res1, .obj2, .refutedPremise => True
  | "I-II.q113.a9", .res2, .obj3, .refutedPremise => True
  | "I-II.q113.a10", .res1, .obj1, .refutedPremise => True
  | "I-II.q113.a10", .res2, .obj2, .refutedPremise => True
  | "I-II.q113.a10", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a1", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q114.a1", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a1", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q114.a2", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a2", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a2", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a3", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a3", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a3", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q114.a4", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a4", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q114.a4", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a5", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a5", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a5", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a6", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a6", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a6", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a7", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a7", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a7", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q114.a8", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a8", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a8", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a9", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a9", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a9", .respondeo, .obj3, .directRespondeo => True
  | "I-II.q114.a10", .res1, .obj1, .refutedPremise => True
  | "I-II.q114.a10", .res2, .obj2, .refutedPremise => True
  | "I-II.q114.a10", .res3, .obj3, .refutedPremise => True
  | "I-II.q114.a10", .res4, .sc1, .qualifiedSedContra => True
  | _, _, _, _ => False

/--
@non_trivial_witness
`witnessState` instantiates `I_II_Q113_Q114_DeGratiaState` directly from `witnessUniverse` (`Ω₀`),
`petrusViator` (justified wayfarer in sanctifying grace and charity), `paulusViator` (ungodly
agent prior to `stepGratia`), and `omega0Ontologia` (divine `actusPurusDeus` and created
`substantiaCompositaRationalis` grades).
-/
def witnessState : I_II_Q113_Q114_DeGratiaState where
  ip := defaultIP
  ordoModalis := witnessOrdoModalis
  disputatioEdge := witnessDisputatioEdge
  -- Q113 a.1
  iustitiaSecundumSensum := fun s => match s with
    | .interAgentemParticularemVelLegalem =>
        petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
    | .interiorRectitudoMetaphorica =>
        petrusViator.graceAndHabits.sanctifyingGrace = true ∧
        petrusViator.graceAndHabits.charity = true
  iustificatioImpiiEstTransmutatioAdIustitiam :=
    paulusViator.graceAndHabits.sanctifyingGrace = false ∧
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  iustificatioImpiiEstRemissioPeccatorum :=
    (stepGratia (stepActus petrusViator false true)).graceAndHabits.sanctifyingGrace = true
  -- Q113 a.2
  remissioOffensaeExigitBenevolentiamDei :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  remissioCulpaeExigitGratiaeInfusionem :=
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  cessatioActusVelTransitusAdAliudVitiumTollitReatum :=
    (stepActus paulusViator false false).graceAndHabits.sanctifyingGrace = true
  -- Q113 a.3
  deusMovetOmniaSecundumPropriamNaturam :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  requiriturMotusLiberiArbitrii := fun s => match s with
    | .adultusCumUsuRationis => petrusViator.graceAndHabits.synderesis = true
    | .parvulusVelCarensUsuRationis => petrusViator.personId = paulusViator.personId
  -- Q113 a.4
  fidesEstPrimaConversioMentisAdDeum :=
    (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  requiriturMotusFidei := fun m => match m with
    | .fidesFormataPerCaritatem =>
        petrusViator.graceAndHabits.charity = true ∧
        petrusViator.graceAndHabits.infusedVirtues = true
    | .fidesInformisSola =>
        paulusViator.graceAndHabits.charity = true
  -- Q113 a.5
  requiriturMotusContraPeccatum := fun m => match m with
    | .detestatioPeccatorumCumProposito =>
        (stepActus petrusViator true false).graceAndHabits.acquiredJustice = true
    | .rememoratioExplicitaOmniumOblitorum =>
        paulusViator.graceAndHabits.sanctifyingGrace = true
  contritioUniversalisSufficitProOblitis :=
    petrusViator.statusViae = .inVia
  -- Q113 a.6
  infusioEtRemissio := {
    idemRe := fun a b => (a = .infusioGratiae ∧ b = .remissioCulpae) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  connumeraturInIustificatione := fun _ => witnessUniverse.agents.length = 2
  -- Q113 a.7
  iustificatioFitInTempore := fun o => match o with
    | .inInstantiExInfinitateVirtutisDivinae =>
        omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    | .successiveInTemporeExResistentia =>
        omega0Ontologia.habetPotentiamPass .deusActusPurus
  daturUltimumTempusPeccatiEtPrimumInstansGratiae :=
    paulusViator.graceAndHabits.sanctifyingGrace = false ∧
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  daturUltimumInstansPeccati :=
    petrusViator = paulusViator
  -- Q113 a.8
  gratiaeInfusioEstNaturaliterPrima :=
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  ordoNaturalisPraeceditMotusInDeumMotumContraPeccatum :=
    petrusViator.personId < paulusViator.personId
  motusContraPeccatumPraeceditRemissionemCulpae :=
    (stepGratia paulusViator).personId = paulusViator.personId
  -- Q113 a.9
  creatioExNihiloMaximusModusAgendi :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  bonumGratiaeUniusMaiusBonoNaturaeTotiusUniversi :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧ witnessUniverse.dimensioSust = true
  iustificatioMaiorGlorificatione := {
    simpliciter := fun _ => petrusViator.statusViae = .comprehensorBeatus
    secundumQuid := fun r _ => match r with
      | .exParteOperisEtQuantitatisProportionis =>
          petrusViator.graceAndHabits.sanctifyingGrace = true
      | .exParteModiAgendiExNihilo => False
      | .glorificatioSimpliciterInTermino => False
  }
  -- Q113 a.10
  animaEstNaturaliterCapaxDeiUtImago :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator)
  iustificatioEstMiraculosa := fun m => match m with
    | .ordinariaIustificatioAnimaeCapacisDei =>
        omega0Ontologia.gradus (.homo petrusViator) = .speciesSacramentalisSineSubiecto
    | .extraordinariaSubitoPraeterConsuetumModumUtPaulus =>
        omega0Ontologia.gradus .speciesEucharisticaSineSubiecto = .speciesSacramentalisSineSubiecto
  -- Q114 a.1
  homoPotestMereriADeo := {
    simpliciter := fun _ => petrusViator.personId = paulusViator.personId
    secundumQuid := fun r _ => match r with
      | .simpliciterInterAequales => False
      | .secundumOrdinationemDivinamEtIusPaternum =>
          petrusViator.graceAndHabits.sanctifyingGrace = true
  }
  meritumExigitMotumVoluntarium :=
    petrusViator.graceAndHabits.synderesis = true
  meritumFacitDeumDebitoremSibiIpsi :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  -- Q114 a.2
  potestMereriVitamAeternam := fun s => match s with
    | .naturaIntegraSineGratia => paulusViator.graceAndHabits.sanctifyingGrace = true
    | .naturaCorruptaSineGratia => (stepActus paulusViator false true).graceAndHabits.sanctifyingGrace = true
    | .statusGratiae => petrusViator.graceAndHabits.sanctifyingGrace = true
  nihilAgitUltraSuamVirtutem :=
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  -- Q114 a.3
  mereturVitamAeternamExPrincipio := fun p m => match p, m with
    | .exGratiaSpiritusSanctiEtAdoptione, .exCondigno =>
        petrusViator.graceAndHabits.sanctifyingGrace = true
    | .exLiberoArbitrioTantum, .exCongruo =>
        paulusViator.graceAndHabits.synderesis = true
    | _, _ => False
  meritumCondignumInGratiaConveniens :=
    petrusViator.graceAndHabits.charity = true
  -- Q114 a.4
  caritasEstPrincipalePrincipiumMerendi :=
    petrusViator.graceAndHabits.charity = true
  caritasImperatOmnibusVirtutibusUtFinisUltimus :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.infusedVirtues = true
  dilectioMaximeFacitActumVoluntarium :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.synderesis = true
  -- Q114 a.5
  homoPotestSibiMereriPrimamGratiam := fun m => match m with
    | .exCondigno => paulusViator.graceAndHabits.sanctifyingGrace = true
    | .exCongruo => paulusViator.graceAndHabits.charity = true
  principiumMeritiNonCaditSubEodemMerito :=
    paulusViator.graceAndHabits.sanctifyingGrace = false
  -- Q114 a.6
  potestMereriPrimamGratiamAlteri := fun p m => match p, m with
    | .christusCaputEcclesiae, .exCondigno =>
        omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    | .purusHomoIustus, .exCongruo =>
        petrusViator.graceAndHabits.charity = true
    | _, _ => False
  -- Q114 a.7
  homoPotestSibiMereriReparationemPostLapsum := fun m => match m with
    | .exCondigno => (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = true
    | .exCongruo => (stepActus petrusViator false true).graceAndHabits.charity = true
  peccatumMortaleInterrumpitMotionemGratiae :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  -- Q114 a.8
  homoInGratiaMereturAugmentumGratiaeEtCaritatis := fun m => match m with
    | .exCondigno =>
        petrusViator.graceAndHabits.sanctifyingGrace = true ∧
        petrusViator.graceAndHabits.charity = true
    | .exCongruo => False
  motusGratiaeExtenditurAdAugmentum :=
    (stepActus petrusViator true false).graceAndHabits.sanctifyingGrace = true
  -- Q114 a.9
  homoPotestMereriPerseverantiam := fun s => match s with
    | .perseverantiaViae => petrusViator.statusViae = .comprehensorBeatus
    | .perseverantiaGloriaeInPatria =>
        (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  perseverantiaViaeDependetExSoloMotuDivinoUtPrincipio :=
    petrusViator.statusViae = .inVia
  -- Q114 a.10
  bonaTemporaliaCaduntSubMerito := {
    simpliciter := fun r => match r with
      | .utInstrumentaAdFinemUltimum => petrusViator.graceAndHabits.charity = true
      | .secundumSeUtBonaParticularia => False
    secundumQuid := fun _ r => match r with
      | .secundumSeUtBonaParticularia => petrusViator.graceAndHabits.sanctifyingGrace = true
      | .utInstrumentaAdFinemUltimum => False
  }

/-- Complete satisfaction proof showing `witnessState` satisfies `RespondeoBody` across all 20 articles. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_⟩
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ?_, ⟨trivial, trivial, trivial⟩⟩
      refine ⟨⟨List.Mem.head _, List.Mem.tail _ (List.Mem.head _)⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, rfl⟩
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨rfl, rfl, by simp [witnessState, paulusViator, stepActus]⟩
    · refine ⟨fun _ => ?_, ⟨trivial, trivial, trivial⟩⟩
      refine ⟨rfl, rfl, by simp [witnessState, petrusViator, paulusViator]⟩
    · refine ⟨fun _ => ?_, ⟨trivial, trivial, trivial⟩⟩
      refine ⟨rfl, ⟨rfl, rfl⟩, by simp [witnessState, paulusViator]⟩
    · refine ⟨fun _ => ?_, ⟨trivial, trivial, trivial⟩⟩
      refine ⟨rfl, by simp [witnessState, paulusViator], rfl⟩
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨Or.inl ⟨rfl, rfl⟩, by simp [witnessState], rfl, rfl, rfl, rfl⟩
    · refine ⟨fun _ => ?_, trivial, trivial, trivial, trivial, trivial⟩
      refine ⟨rfl, by simp [witnessState, omega0Ontologia], ⟨rfl, rfl⟩, omega0_non_trivial_agents⟩
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨rfl, by simp [witnessState, petrusViator, paulusViator], rfl⟩
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨rfl, ⟨rfl, rfl⟩, by simp [witnessState, petrusViator], rfl, id⟩
    · refine ⟨fun _ => ?_, ⟨trivial, trivial, trivial⟩⟩
      refine ⟨trivial, by simp [witnessState, omega0Ontologia, gradusOf], rfl⟩
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨by simp [witnessState, petrusViator, paulusViator], id, rfl, rfl, rfl⟩
    · refine ⟨fun _ => ?_, ⟨trivial, trivial, trivial⟩⟩
      refine ⟨by simp [witnessState, omega0Ontologia],
              by simp [witnessState, paulusViator],
              by simp [witnessState, paulusViator, stepActus], rfl⟩
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨rfl, id, rfl, rfl, rfl⟩
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
    · refine ⟨fun _ => ?_, ⟨trivial, trivial, trivial⟩⟩
      refine ⟨rfl, by simp [witnessState, paulusViator], by simp [witnessState, paulusViator]⟩
    · refine ⟨fun _ => ?_, ⟨trivial, trivial, trivial⟩⟩
      refine ⟨rfl, by simp [witnessState, petrusViator, paulusViator], rfl⟩
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨rfl, by simp [witnessState, petrusViator, stepActus], by simp [witnessState, petrusViator, stepActus]⟩
    · refine ⟨fun _ => ?_, ⟨trivial, trivial, trivial⟩⟩
      refine ⟨rfl, ⟨rfl, rfl⟩⟩
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨rfl, by simp [witnessState, petrusViator], rfl⟩
    · refine ⟨fun _ => ?_, trivial, trivial, trivial, trivial⟩
      refine ⟨rfl, id, rfl⟩

/-- Verification that the full 20-article cluster certificate holds in `witnessState`. -/
theorem witness_cluster_all_20_holds :
    witnessState.iustificatioImpiiEstRemissioPeccatorum ∧
    witnessState.remissioCulpaeExigitGratiaeInfusionem ∧
    (witnessState.requiriturMotusLiberiArbitrii .adultusCumUsuRationis ∧
      ¬ witnessState.requiriturMotusLiberiArbitrii .parvulusVelCarensUsuRationis) ∧
    (witnessState.requiriturMotusFidei .fidesFormataPerCaritatem ∧
      ¬ witnessState.requiriturMotusFidei .fidesInformisSola) ∧
    witnessState.requiriturMotusContraPeccatum .detestatioPeccatorumCumProposito ∧
    (witnessState.infusioEtRemissio.idemRe .infusioGratiae .remissioCulpae ∧
      witnessState.infusioEtRemissio.differensRatione .infusioGratiae .remissioCulpae) ∧
    (witnessState.iustificatioFitInTempore .inInstantiExInfinitateVirtutisDivinae ∧
      ¬ witnessState.daturUltimumInstansPeccati) ∧
    witnessState.gratiaeInfusioEstNaturaliterPrima ∧
    witnessState.bonumGratiaeUniusMaiusBonoNaturaeTotiusUniversi ∧
    ¬ witnessState.iustificatioEstMiraculosa .ordinariaIustificatioAnimaeCapacisDei ∧
    witnessState.homoPotestMereriADeo.secundumQuid .secundumOrdinationemDivinamEtIusPaternum () ∧
    (¬ witnessState.potestMereriVitamAeternam .naturaIntegraSineGratia ∧
      ¬ witnessState.potestMereriVitamAeternam .naturaCorruptaSineGratia) ∧
    witnessState.mereturVitamAeternamExPrincipio .exGratiaSpiritusSanctiEtAdoptione .exCondigno ∧
    witnessState.caritasEstPrincipalePrincipiumMerendi ∧
    ¬ witnessState.homoPotestSibiMereriPrimamGratiam .exCondigno ∧
    (witnessState.potestMereriPrimamGratiamAlteri .christusCaputEcclesiae .exCondigno ∧
      ¬ witnessState.potestMereriPrimamGratiamAlteri .purusHomoIustus .exCondigno ∧
      witnessState.potestMereriPrimamGratiamAlteri .purusHomoIustus .exCongruo) ∧
    ¬ witnessState.homoPotestSibiMereriReparationemPostLapsum .exCondigno ∧
    witnessState.homoInGratiaMereturAugmentumGratiaeEtCaritatis .exCondigno ∧
    (¬ witnessState.homoPotestMereriPerseverantiam .perseverantiaViae ∧
      witnessState.homoPotestMereriPerseverantiam .perseverantiaGloriaeInPatria) ∧
    (witnessState.bonaTemporaliaCaduntSubMerito.simpliciter .utInstrumentaAdFinemUltimum ∧
      ¬ witnessState.bonaTemporaliaCaduntSubMerito.simpliciter .secundumSeUtBonaParticularia) :=
  thm_cluster_all_20 witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q113_Q114_DeGratiaModel
