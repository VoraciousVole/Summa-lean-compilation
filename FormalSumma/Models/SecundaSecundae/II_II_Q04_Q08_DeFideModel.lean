import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q04_Q08_DeFide

/-!
@provenance st_id="II-II.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Substantia", "Consensus", "Habitus", "Virtus", "VirtusTheologica", "Ratio", "PerSe", "Conveniens", "PeccatumMortale", "Gratia", "ActusHumanus", "Accidens", "PerAccidens", "UltimusFinis", "Simpliciter", "SecundumQuid", "QuoadNos", "SecundumSe", "Imperium", "StatusViae", "InVia", "ComprehensorBeatus", "IdemRe", "DifferensRatione"]
@english_summary "Canonical Ω₀ model instantiation and non-trivial witness proof for FormalSumma.Adjudicated.II_II_Q04_Q08_DeFide (ST II-II, qq. 4-8, 24 articles on faith and the Gift of Understanding)."
-/

namespace FormalSumma.Models.II_II_Q04_Q08_DeFideModel

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q04_Q08_DeFide
open FormalSumma.Adjudicated.II_II_Q04_Q08_DeFide
open FormalSumma.Models

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity equating `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Distinctness of rational agents in `witnessUniverse` (`|D| > 1`):
`petrusViator` (in sanctifying grace and charity, representing *fides formata*) is distinct from
`paulusViator` (baptized without charity/sanctifying grace, representing *fides informis*),
and `witnessUniverse.agents.length > 1`.
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 := by
  refine ⟨omega0_non_trivial_agents, ?_⟩
  dsimp [witnessUniverse, Ω₀]
  decide

/-- Decidable *Disputatio* edge predicate covering all 24 articles (22 bijective `RES_i -> OBJ_i` and 2 non-bijective `Respondeo -> OBJ_i` at `II-II.q8.a2` and `II-II.q8.a7`). -/
def canonicalDisputatioEdgeBool
    (a : ArticulusId) (src dst : LocusDisputationis) (rel : DisputatioRelatio) : Bool :=
  match a.stId, src, dst, rel with
  | "II-II.q4.a1", .res1, .obj1, .refutedPremise => true
  | "II-II.q4.a1", .res2, .obj2, .refutedPremise => true
  | "II-II.q4.a1", .res3, .obj3, .refutedPremise => true
  | "II-II.q4.a1", .res4, .obj4, .refutedPremise => true
  | "II-II.q4.a1", .res5, .obj5, .refutedPremise => true
  | "II-II.q4.a2", .res1, .obj1, .refutedPremise => true
  | "II-II.q4.a2", .res2, .obj2, .refutedPremise => true
  | "II-II.q4.a2", .res3, .obj3, .refutedPremise => true
  | "II-II.q4.a3", .res1, .obj1, .refutedPremise => true
  | "II-II.q4.a3", .res2, .obj2, .refutedPremise => true
  | "II-II.q4.a3", .res3, .obj3, .refutedPremise => true
  | "II-II.q4.a4", .res1, .obj1, .distinguishedSecundumQuid => true
  | "II-II.q4.a4", .res2, .obj2, .refutedPremise => true
  | "II-II.q4.a4", .res3, .obj3, .distinguishedSecundumQuid => true
  | "II-II.q4.a4", .res4, .obj4, .refutedPremise => true
  | "II-II.q4.a5", .res1, .obj1, .refutedPremise => true
  | "II-II.q4.a5", .res2, .obj2, .refutedPremise => true
  | "II-II.q4.a5", .res3, .obj3, .refutedPremise => true
  | "II-II.q4.a5", .res4, .obj4, .refutedPremise => true
  | "II-II.q4.a6", .res1, .obj1, .refutedPremise => true
  | "II-II.q4.a6", .res2, .obj2, .refutedPremise => true
  | "II-II.q4.a6", .res3, .obj3, .refutedPremise => true
  | "II-II.q4.a7", .res1, .obj1, .refutedPremise => true
  | "II-II.q4.a7", .res2, .obj2, .distinguishedSecundumQuid => true
  | "II-II.q4.a7", .res3, .obj3, .distinguishedSecundumQuid => true
  | "II-II.q4.a7", .res4, .obj4, .refutedPremise => true
  | "II-II.q4.a7", .res5, .obj5, .refutedPremise => true
  | "II-II.q4.a8", .res1, .obj1, .distinguishedSecundumQuid => true
  | "II-II.q4.a8", .res2, .obj2, .refutedPremise => true
  | "II-II.q4.a8", .res3, .obj3, .refutedPremise => true
  | "II-II.q5.a1", .res1, .obj1, .refutedPremise => true
  | "II-II.q5.a1", .res2, .obj2, .refutedPremise => true
  | "II-II.q5.a1", .res3, .obj3, .refutedPremise => true
  | "II-II.q5.a2", .res1, .obj1, .refutedPremise => true
  | "II-II.q5.a2", .res2, .obj2, .refutedPremise => true
  | "II-II.q5.a2", .res3, .obj3, .refutedPremise => true
  | "II-II.q5.a3", .res1, .obj1, .distinguishedSecundumQuid => true
  | "II-II.q5.a3", .res2, .obj2, .refutedPremise => true
  | "II-II.q5.a3", .res3, .obj3, .refutedPremise => true
  | "II-II.q5.a4", .res1, .obj1, .refutedPremise => true
  | "II-II.q5.a4", .res2, .obj2, .refutedPremise => true
  | "II-II.q5.a4", .res3, .obj3, .refutedPremise => true
  | "II-II.q6.a1", .res1, .obj1, .refutedPremise => true
  | "II-II.q6.a1", .res2, .obj2, .refutedPremise => true
  | "II-II.q6.a1", .res3, .obj3, .refutedPremise => true
  | "II-II.q6.a2", .res1, .obj1, .refutedPremise => true
  | "II-II.q6.a2", .res2, .obj2, .refutedPremise => true
  | "II-II.q6.a2", .res3, .obj3, .refutedPremise => true
  | "II-II.q7.a1", .res1, .obj1, .refutedPremise => true
  | "II-II.q7.a1", .res2, .obj2, .refutedPremise => true
  | "II-II.q7.a1", .res3, .obj3, .refutedPremise => true
  | "II-II.q7.a2", .res1, .obj1, .refutedPremise => true
  | "II-II.q7.a2", .res2, .obj2, .refutedPremise => true
  | "II-II.q7.a2", .res3, .obj3, .refutedPremise => true
  | "II-II.q8.a1", .res1, .obj1, .refutedPremise => true
  | "II-II.q8.a1", .res2, .obj2, .refutedPremise => true
  | "II-II.q8.a1", .res3, .obj3, .refutedPremise => true
  | "II-II.q8.a2", .respondeo, .obj1, .directRespondeo => true
  | "II-II.q8.a2", .respondeo, .obj2, .directRespondeo => true
  | "II-II.q8.a2", .respondeo, .obj3, .directRespondeo => true
  | "II-II.q8.a3", .res1, .obj1, .refutedPremise => true
  | "II-II.q8.a3", .res2, .obj2, .refutedPremise => true
  | "II-II.q8.a3", .res3, .obj3, .refutedPremise => true
  | "II-II.q8.a4", .res1, .obj1, .refutedPremise => true
  | "II-II.q8.a4", .res2, .obj2, .refutedPremise => true
  | "II-II.q8.a4", .res3, .obj3, .refutedPremise => true
  | "II-II.q8.a5", .res1, .obj1, .refutedPremise => true
  | "II-II.q8.a5", .res2, .obj2, .refutedPremise => true
  | "II-II.q8.a5", .res3, .obj3, .refutedPremise => true
  | "II-II.q8.a6", .res1, .obj1, .refutedPremise => true
  | "II-II.q8.a6", .res2, .obj2, .refutedPremise => true
  | "II-II.q8.a6", .res3, .obj3, .refutedPremise => true
  | "II-II.q8.a7", .respondeo, .obj1, .directRespondeo => true
  | "II-II.q8.a7", .respondeo, .obj2, .directRespondeo => true
  | "II-II.q8.a7", .respondeo, .obj3, .directRespondeo => true
  | "II-II.q8.a8", .res1, .obj1, .refutedPremise => true
  | "II-II.q8.a8", .res2, .obj2, .refutedPremise => true
  | "II-II.q8.a8", .res3, .obj3, .refutedPremise => true
  | _, _, _, _ => false

/--
Canonical witness state for `II_II_Q04_Q08_DeFide` grounded directly in `Ω₀`, `petrusViator`,
`paulusViator`, `omega0Ontologia`, and `defaultIP`.
-/
def witnessState : II_II_Q04_Q08_DeFideState where
  ip := defaultIP
  disputatioEdge := fun a src dst rel => canonicalDisputatioEdgeBool a src dst rel = true
  -- Q4 aa. 1-8
  definitioFideiApostoliConveniens :=
    petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
  fidesSubstantiaSperandarumRerum := witnessUniverse.agents.length > 1
  fidesArgumentumNonApparentium := petrusViator.statusViae ≠ .comprehensorBeatus
  fidesDistinguiturAbOpinioneEtScientia := petrusViator ≠ paulusViator
  subiectumFidei := fun p => p = .intellectus
  credereActusIntellectusImperatusAVoluntate :=
    petrusViator.graceAndHabits.infusedVirtues = true
  actusPerfectusExUtroquePrincipioPerficiendus :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    petrusViator.graceAndHabits.charity = true
  caritasEstFormaExtrinsecaFidei :=
    petrusViator.graceAndHabits.charity = true ∧
    paulusViator.graceAndHabits.charity = false
  actusVoluntariiSpeciemAccipiuntAFine :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  bonumDivinumFinisFideiEstObiectumCaritatis :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  fidesFormataEtInformis :=
    { idemRe := fun _ _ =>
        petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true
      differensRatione := fun a b =>
        a ≠ b ∧ petrusViator.graceAndHabits.charity ≠ paulusViator.graceAndHabits.charity }
  informitasNonDiffertSpeciemIntellectus :=
    petrusViator.statusViae = paulusViator.statusViae
  fidesEstVirtus := fun h =>
    match h with
    | .fidesFormata  => petrusViator.graceAndHabits.charity = true
    | .fidesInformis => paulusViator.graceAndHabits.charity = true
  virtusRedditHominemEtOpusBonum :=
    (stepGratia paulusViator).graceAndHabits.charity = true
  fidesInformisDeficitExParteVoluntatis :=
    paulusViator.graceAndHabits.charity = false
  fidesUna := fun a =>
    match a with
    | .exParteObiectiFormalis => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    | .idQuodCreditur          => omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    | .exParteSubiecti         => petrusViator = paulusViator
  fidesPrimaInterVirtutes := fun m => m = .perSe
  aliaeVirtutesPraeceduntFidemPerAccidens :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  intellectusApprehenditFinemAnteVoluntatem :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  fidesCertiorIntellectualibus :=
    { simpliciter  := fun _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      secundumQuid := fun r _ => r = .exParteCausaeSecundumSe }
  donaPraesupponuntFidemUtPrincipium :=
    petrusViator.graceAndHabits.infusedVirtues = true
  -- Q5 aa. 1-4
  fidesInSubiecto := fun s =>
    s = .angelusAnteConfirmationem ∨ s = .homoAntePeccatum
  angelusEtHomoCreatiInGratiaSineVisione :=
    omega0Ontologia.gradus .angelusMichael = .substantiaSeparataAngelus ∧
    petrusViator.statusViae = .inVia
  fidesDaemonum := fun m => m = .exConvictioneSignorum
  fidesLaudabilisNonEstInDaemonibus :=
    omega0Ontologia.habetPotentiamPass .angelusMichael
  haereticusAdhaeretPropriaeVoluntati :=
    paulusViator.graceAndHabits.sanctifyingGrace = false
  remansioSoliusOpinionisInHaeretico :=
    paulusViator.graceAndHabits.infusedVirtues = false
  fidesMaiorInUnoQuamInAlio := fun m => m ≠ .exParteObiectiFormalis
  -- Q6 aa. 1-2
  fidesInfunditurADeoPerGratiam :=
    (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  propositioExternaEtMotioInternaADeo :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  errorPelagianorumDeInitioFideiReiectus :=
    paulusViator.graceAndHabits.infusedVirtues = false ∧
    (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  fidesInformisEstDonumDei := paulusViator.characters.baptism = true
  informitasEstPrivatioExtrinseca :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  causaSpecieiNonEstCausaPrivationis :=
    (stepActus petrusViator false true).characters = petrusViator.characters
  -- Q7 aa. 1-2
  timorEffectusFidei := fun h t =>
    (h = .fidesInformis ∧ t = .timorServilis) ∨
    (h = .fidesFormata ∧ t = .timorFilialis)
  fidesPurificatCor := fun _ => petrusViator.statusViae = .inVia
  impuritasCordisExSubiectioneAdTemporalia :=
    omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  fidesInchoatPurificationemCaritasPerficit :=
    petrusViator.graceAndHabits.charity = true ∧
    paulusViator.graceAndHabits.charity = false
  -- Q8 aa. 1-8
  intellectusEstDonumSpiritusSancti :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  intelligereEstIntusLegereEssentiam :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator)
  lumenSupernaturaleUltraNaturale :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  donumIntellectusCumFideInVia := fun obj mod =>
    ¬ (obj = .directumPerSeUtTrinitasEtIncarnatio ∧ mod = .intellectusPerfectusQuidditatis)
  donumIntellectusEstSpeculativumEtPracticum :=
    petrusViator.graceAndHabits.acquiredJustice = true
  obiectumPrincipaleExtenditurPerLegemAeternam :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  donumIntellectusInOmnibusHabentibusGratiam :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  rectitudoVoluntatisExigitCognitionemFinis :=
    petrusViator.graceAndHabits.charity = true
  donumIntellectusSineGratiaGratumFaciente :=
    paulusViator.graceAndHabits.sanctifyingGrace = true
  rectaAestimatioDeUltimoFineExigitGratiam :=
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  donumIntellectusDistinctum := fun d => d ≠ .intellectus
  apprehensioPenetransDistinctaAIudicio :=
    DonumSpiritusSancti.intellectus ≠ DonumSpiritusSancti.sapientia
  sextaBeatitudoRespondetDonoIntellectus := witnessUniverse.eucharistia = true
  munditiaCordisRespondetIntellectui := fun m =>
    m = .munditiaCompletivaPerDonumIntellectus
  visioDeiRespondetIntellectui := fun _ => petrusViator.statusViae = .inVia
  fructusRespondensDonoIntellectus := fun _ =>
    petrusViator.graceAndHabits.charity = true
  fructusEstUltimumEtDelectabile :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus

/-- Non-vacuous satisfaction certificate: `witnessState` satisfies all 24 articles in `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_⟩
  · -- Q4 (aa. 1-8)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ⟨⟨rfl, rfl⟩, by dsimp [witnessState, witnessUniverse, Ω₀]; decide,
        by dsimp [witnessState]; decide, omega0_non_trivial_agents⟩, ?_⟩
      exact ⟨rfl, rfl, rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨rfl, by dsimp [witnessState]; decide, rfl, ⟨rfl, rfl⟩⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨⟨rfl, rfl⟩, rfl, rfl⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨⟨rfl, rfl⟩, ⟨by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩, rfl⟩, ?_⟩
      exact ⟨rfl, rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨rfl, by dsimp [witnessState]; decide, rfl, rfl⟩, ?_⟩
      exact ⟨rfl, rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨rfl, rfl, omega0_non_trivial_agents⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨rfl, by dsimp [witnessState]; decide, by dsimp [witnessState]; decide, rfl⟩, ?_⟩
      exact ⟨rfl, rfl, rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨rfl, rfl, by dsimp [witnessState]; decide, rfl⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
  · -- Q5 (aa. 1-4)
    refine ⟨?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ⟨Or.inl rfl, Or.inr rfl, by dsimp [witnessState]; decide, ⟨rfl, rfl⟩⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨rfl, by dsimp [witnessState]; decide, by dsimp [witnessState, omega0Ontologia]; decide⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨by dsimp [witnessState]; decide, rfl, rfl⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
  · -- Q6 (aa. 1-2)
    refine ⟨?_, ?_⟩
    · refine ⟨fun _ => ⟨rfl, rfl, ⟨rfl, rfl⟩⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨rfl, rfl, rfl⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
  · -- Q7 (aa. 1-2)
    refine ⟨?_, ?_⟩
    · refine ⟨fun _ => ⟨Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩, by dsimp [witnessState]; decide⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨rfl, rfl, rfl, ⟨rfl, rfl⟩⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
  · -- Q8 (aa. 1-8)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ⟨rfl, trivial, by dsimp [witnessState, omega0Ontologia]; decide⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨rfl, rfl⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨rfl, rfl⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨by dsimp [witnessState]; decide, rfl⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨rfl, rfl, by dsimp [witnessState]; decide, rfl, rfl⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩
    · refine ⟨fun _ => ⟨rfl, rfl, rfl⟩, ?_⟩
      exact ⟨rfl, rfl, rfl⟩

/-- Aggregate certificate applying `thm_cluster_all_24` to `witnessState`. -/
theorem witness_satisfies_cluster_all_24 :
    witnessState.definitioFideiApostoliConveniens ∧
    (witnessState.subiectumFidei .intellectus ∧ ¬ witnessState.subiectumFidei .voluntas) ∧
    witnessState.caritasEstFormaExtrinsecaFidei ∧
    (witnessState.fidesFormataEtInformis.idemRe .fidesFormata .fidesInformis ∧
      witnessState.fidesFormataEtInformis.differensRatione .fidesFormata .fidesInformis) ∧
    (witnessState.fidesEstVirtus .fidesFormata ∧ ¬ witnessState.fidesEstVirtus .fidesInformis) ∧
    (witnessState.fidesUna .exParteObiectiFormalis ∧ ¬ witnessState.fidesUna .exParteSubiecti) ∧
    (witnessState.fidesPrimaInterVirtutes .perSe ∧ ¬ witnessState.fidesPrimaInterVirtutes .perAccidens) ∧
    (witnessState.fidesCertiorIntellectualibus.simpliciter () ∧
      ¬ witnessState.fidesCertiorIntellectualibus.secundumQuid .exParteSubiectiQuoadNos ()) ∧
    (witnessState.fidesInSubiecto .angelusAnteConfirmationem ∧ witnessState.fidesInSubiecto .homoAntePeccatum) ∧
    (witnessState.fidesDaemonum .exConvictioneSignorum ∧ ¬ witnessState.fidesDaemonum .exVoluntateAdBonumOrdinata) ∧
    ¬ witnessState.fidesInSubiecto .haereticusPertinax ∧
    (¬ witnessState.fidesMaiorInUnoQuamInAlio .exParteObiectiFormalis ∧
      witnessState.fidesMaiorInUnoQuamInAlio .exMaioriDevotioneVoluntatis) ∧
    witnessState.fidesInfunditurADeoPerGratiam ∧
    witnessState.fidesInformisEstDonumDei ∧
    (witnessState.timorEffectusFidei .fidesInformis .timorServilis ∧
      witnessState.timorEffectusFidei .fidesFormata .timorFilialis) ∧
    witnessState.fidesPurificatCor .fidesFormata ∧
    witnessState.intellectusEstDonumSpiritusSancti ∧
    (¬ witnessState.donumIntellectusCumFideInVia .directumPerSeUtTrinitasEtIncarnatio .intellectusPerfectusQuidditatis ∧
      witnessState.donumIntellectusCumFideInVia .directumPerSeUtTrinitasEtIncarnatio .intellectusImperfectusNonRepugnantiae) ∧
    witnessState.donumIntellectusEstSpeculativumEtPracticum ∧
    witnessState.donumIntellectusInOmnibusHabentibusGratiam ∧
    ¬ witnessState.donumIntellectusSineGratiaGratumFaciente ∧
    (witnessState.donumIntellectusDistinctum .sapientia ∧ witnessState.apprehensioPenetransDistinctaAIudicio) ∧
    (witnessState.sextaBeatitudoRespondetDonoIntellectus ∧
      witnessState.munditiaCordisRespondetIntellectui .munditiaCompletivaPerDonumIntellectus) ∧
    witnessState.fructusRespondensDonoIntellectus .fidesUtCertitudoFidei :=
  thm_cluster_all_24 witnessState witness_satisfies_body

end FormalSumma.Models.II_II_Q04_Q08_DeFideModel
