import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q04_Q08_DeFide

/-!
@provenance st_id="II-II.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Substantia", "Consensus", "Habitus", "Virtus", "VirtusTheologica", "Ratio", "PerSe", "Conveniens", "PeccatumMortale", "Gratia", "ActusHumanus", "Accidens", "PerAccidens", "UltimusFinis", "Simpliciter", "SecundumQuid", "QuoadNos", "SecundumSe", "Imperium", "StatusViae", "InVia", "ComprehensorBeatus", "IdemRe", "DifferensRatione"]
@english_summary "Adversarial mutant suite for FormalSumma.Adjudicated.II_II_Q04_Q08_DeFide (ST II-II, qq. 4-8): 6 objection and historical counter-position mutants, each dual-proven refuted under RespondeoBody and counterfeit-satisfiable over Ω₀."
-/

namespace FormalSumma.Mutants.II_II_Q04_Q08_DeFideMutants

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q04_Q08_DeFide
open FormalSumma.Adjudicated.II_II_Q04_Q08_DeFide
open FormalSumma.Models

/-! ## Local Counterfactual Baseline State (Grounded in `Ω₀`, Independent of Model File) -/

private def counterfactualBase : II_II_Q04_Q08_DeFideState where
  ip := defaultIP
  disputatioEdge := fun _ _ _ _ => ∃ u : EntitasUniversi, u = .deusActusPurus
  definitioFideiApostoliConveniens := petrusViator.statusViae = .inVia
  fidesSubstantiaSperandarumRerum := Ω₀.agents.length > 1
  fidesArgumentumNonApparentium := petrusViator.statusViae ≠ .comprehensorBeatus
  fidesDistinguiturAbOpinioneEtScientia := petrusViator ≠ paulusViator
  subiectumFidei := fun p => p = .intellectus
  credereActusIntellectusImperatusAVoluntate := petrusViator.graceAndHabits.infusedVirtues = true
  actusPerfectusExUtroquePrincipioPerficiendus := petrusViator.graceAndHabits.charity = true
  caritasEstFormaExtrinsecaFidei := petrusViator.graceAndHabits.charity = true
  actusVoluntariiSpeciemAccipiuntAFine := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  bonumDivinumFinisFideiEstObiectumCaritatis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  fidesFormataEtInformis :=
    { idemRe := fun _ _ => petrusViator.characters.baptism = true
      differensRatione := fun a b => a ≠ b }
  informitasNonDiffertSpeciemIntellectus := petrusViator.statusViae = paulusViator.statusViae
  fidesEstVirtus := fun h => h = .fidesFormata
  virtusRedditHominemEtOpusBonum := (stepGratia paulusViator).graceAndHabits.charity = true
  fidesInformisDeficitExParteVoluntatis := paulusViator.graceAndHabits.charity = false
  fidesUna := fun a => a ≠ .exParteSubiecti
  fidesPrimaInterVirtutes := fun m => m = .perSe
  aliaeVirtutesPraeceduntFidemPerAccidens := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  intellectusApprehenditFinemAnteVoluntatem :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  fidesCertiorIntellectualibus :=
    { simpliciter := fun _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      secundumQuid := fun r _ => r = .exParteCausaeSecundumSe }
  donaPraesupponuntFidemUtPrincipium := petrusViator.graceAndHabits.infusedVirtues = true
  fidesInSubiecto := fun s => s = .angelusAnteConfirmationem ∨ s = .homoAntePeccatum
  angelusEtHomoCreatiInGratiaSineVisione := petrusViator.statusViae = .inVia
  fidesDaemonum := fun m => m = .exConvictioneSignorum
  fidesLaudabilisNonEstInDaemonibus := omega0Ontologia.habetPotentiamPass .angelusMichael
  haereticusAdhaeretPropriaeVoluntati := paulusViator.graceAndHabits.sanctifyingGrace = false
  remansioSoliusOpinionisInHaeretico := paulusViator.graceAndHabits.infusedVirtues = false
  fidesMaiorInUnoQuamInAlio := fun m => m ≠ .exParteObiectiFormalis
  fidesInfunditurADeoPerGratiam := (stepGratia paulusViator).graceAndHabits.infusedVirtues = true
  propositioExternaEtMotioInternaADeo := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  errorPelagianorumDeInitioFideiReiectus := paulusViator.graceAndHabits.infusedVirtues = false
  fidesInformisEstDonumDei := paulusViator.characters.baptism = true
  informitasEstPrivatioExtrinseca := (stepActus petrusViator false true).graceAndHabits.charity = false
  causaSpecieiNonEstCausaPrivationis :=
    (stepActus petrusViator false true).characters = petrusViator.characters
  timorEffectusFidei := fun h t =>
    (h = .fidesInformis ∧ t = .timorServilis) ∨ (h = .fidesFormata ∧ t = .timorFilialis)
  fidesPurificatCor := fun _ => petrusViator.statusViae = .inVia
  impuritasCordisExSubiectioneAdTemporalia :=
    omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  fidesInchoatPurificationemCaritasPerficit := petrusViator.graceAndHabits.charity = true
  intellectusEstDonumSpiritusSancti := petrusViator.graceAndHabits.sanctifyingGrace = true
  intelligereEstIntusLegereEssentiam := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  lumenSupernaturaleUltraNaturale :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  donumIntellectusCumFideInVia := fun obj mod =>
    ¬ (obj = .directumPerSeUtTrinitasEtIncarnatio ∧ mod = .intellectusPerfectusQuidditatis)
  donumIntellectusEstSpeculativumEtPracticum := petrusViator.graceAndHabits.acquiredJustice = true
  obiectumPrincipaleExtenditurPerLegemAeternam := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  donumIntellectusInOmnibusHabentibusGratiam := petrusViator.graceAndHabits.sanctifyingGrace = true
  rectitudoVoluntatisExigitCognitionemFinis := petrusViator.graceAndHabits.charity = true
  donumIntellectusSineGratiaGratumFaciente := paulusViator.graceAndHabits.sanctifyingGrace = true
  rectaAestimatioDeUltimoFineExigitGratiam :=
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  donumIntellectusDistinctum := fun d => d ≠ .intellectus
  apprehensioPenetransDistinctaAIudicio :=
    DonumSpiritusSancti.intellectus ≠ DonumSpiritusSancti.sapientia
  sextaBeatitudoRespondetDonoIntellectus := Ω₀.eucharistia = true
  munditiaCordisRespondetIntellectui := fun m => m = .munditiaCompletivaPerDonumIntellectus
  visioDeiRespondetIntellectui := fun _ => petrusViator.statusViae = .inVia
  fructusRespondensDonoIntellectus := fun _ => petrusViator.graceAndHabits.charity = true
  fructusEstUltimumEtDelectabile :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus

/-! ## Objection & Historical Counter-Position Mutants -/

/--
`OBJ_q4_a2_faith_in_will` (`ST II-II, q. 4, a. 2, obj. 1-3`):
Voluntarist objection asserting that faith resides in the will as its proper subject
rather than exclusively in the speculative intellect.
-/
def OBJ_q4_a2_faith_in_will (M : II_II_Q04_Q08_DeFideState) : Prop :=
  M.subiectumFidei .voluntas

theorem OBJ_q4_a2_faith_in_will_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q4_a2_faith_in_will M := by
  intro M hB hMut
  exact (thm_II_II_q4_a2 M hB).2.2.1 hMut

theorem OBJ_q4_a2_faith_in_will_counterfeit_sat :
    ∃ M_counter, OBJ_q4_a2_faith_in_will M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q04_Q08_DeFideState :=
    { counterfactualBase with subiectumFidei := fun _ => petrusViator.statusViae = .inVia }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q4_a2 M_counter hB).2.2.1 rfl

/--
`MUT_q4_a5_lifeless_faith_is_virtue` (`ST II-II, q. 4, a. 5, obj. 1-4`):
Counter-position asserting that lifeless faith (*fides informis*) already qualifies as a
true virtue without charity informing the will.
-/
def MUT_q4_a5_lifeless_faith_is_virtue (M : II_II_Q04_Q08_DeFideState) : Prop :=
  M.fidesEstVirtus .fidesInformis

theorem MUT_q4_a5_lifeless_faith_is_virtue_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q4_a5_lifeless_faith_is_virtue M := by
  intro M hB hMut
  exact (thm_II_II_q4_a5 M hB).2.1 hMut

theorem MUT_q4_a5_lifeless_faith_is_virtue_counterfeit_sat :
    ∃ M_counter, MUT_q4_a5_lifeless_faith_is_virtue M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q04_Q08_DeFideState :=
    { counterfactualBase with fidesEstVirtus := fun _ => petrusViator.characters.baptism = true }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q4_a5 M_counter hB).2.1 rfl

/--
`MUT_q5_a3_heretic_keeps_partial_faith` (`ST II-II, q. 5, a. 3, obj. 1-3`):
Selective-assent counter-position claiming an obstinate heretic rejecting one article of
faith still retains true faith in the remaining articles.
-/
def MUT_q5_a3_heretic_keeps_partial_faith (M : II_II_Q04_Q08_DeFideState) : Prop :=
  M.fidesInSubiecto .haereticusPertinax

theorem MUT_q5_a3_heretic_keeps_partial_faith_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q5_a3_heretic_keeps_partial_faith M := by
  intro M hB hMut
  exact (thm_II_II_q5_a3 M hB).1 hMut

theorem MUT_q5_a3_heretic_keeps_partial_faith_counterfeit_sat :
    ∃ M_counter, MUT_q5_a3_heretic_keeps_partial_faith M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q04_Q08_DeFideState :=
    { counterfactualBase with
      fidesInSubiecto := fun s =>
        s = .angelusAnteConfirmationem ∨ s = .homoAntePeccatum ∨ s = .haereticusPertinax }
  refine ⟨M_counter, Or.inr (Or.inr rfl), ?_⟩
  intro hB
  exact (thm_II_II_q5_a3 M_counter hB).1 (Or.inr (Or.inr rfl))

/--
`MUT_q6_a1_pelagian_self_initiated_faith` (`ST II-II, q. 6, a. 1, obj. 3` / Pelagianism):
Pelagian thesis denying that faith is infused into man by God through interior grace,
attributing the beginning of faith to unaided natural free choice.
-/
def MUT_q6_a1_pelagian_self_initiated_faith (M : II_II_Q04_Q08_DeFideState) : Prop :=
  ¬ M.fidesInfunditurADeoPerGratiam

theorem MUT_q6_a1_pelagian_self_initiated_faith_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q6_a1_pelagian_self_initiated_faith M := by
  intro M hB hMut
  exact hMut (thm_II_II_q6_a1 M hB).2.1

theorem MUT_q6_a1_pelagian_self_initiated_faith_counterfeit_sat :
    ∃ M_counter, MUT_q6_a1_pelagian_self_initiated_faith M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q04_Q08_DeFideState :=
    { counterfactualBase with
      fidesInfunditurADeoPerGratiam := paulusViator.graceAndHabits.sanctifyingGrace = true }
  refine ⟨M_counter, ?_, ?_⟩
  · dsimp [MUT_q6_a1_pelagian_self_initiated_faith, M_counter]
    simp [paulusViator]
  · intro hB
    have hInf : paulusViator.graceAndHabits.sanctifyingGrace = true :=
      (thm_II_II_q6_a1 M_counter hB).2.1
    simp [paulusViator] at hInf

/--
`OBJ_q8_a2_quidditative_trinity_in_via` (`ST II-II, q. 8, a. 2, obj. 1-3`):
Objection claiming that in *StatusViae.inVia* the Gift of Understanding yields perfect
quidditative comprehension of direct mysteries such as the Trinity and Incarnation.
-/
def OBJ_q8_a2_quidditative_trinity_in_via (M : II_II_Q04_Q08_DeFideState) : Prop :=
  M.donumIntellectusCumFideInVia .directumPerSeUtTrinitasEtIncarnatio .intellectusPerfectusQuidditatis

theorem OBJ_q8_a2_quidditative_trinity_in_via_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q8_a2_quidditative_trinity_in_via M := by
  intro M hB hMut
  exact (thm_II_II_q8_a2 M hB).2.1 hMut

theorem OBJ_q8_a2_quidditative_trinity_in_via_counterfeit_sat :
    ∃ M_counter, OBJ_q8_a2_quidditative_trinity_in_via M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q04_Q08_DeFideState :=
    { counterfactualBase with
      donumIntellectusCumFideInVia := fun _ _ => petrusViator.statusViae = .inVia }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q8_a2 M_counter hB).2.1 rfl

/--
`OBJ_q8_a5_understanding_without_sanctifying_grace` (`ST II-II, q. 8, a. 5, obj. 1-3`):
Objection claiming that the Gift of Understanding can exist in a soul lacking sanctifying
grace (*gratia gratum faciens*).
-/
def OBJ_q8_a5_understanding_without_sanctifying_grace (M : II_II_Q04_Q08_DeFideState) : Prop :=
  M.donumIntellectusSineGratiaGratumFaciente

theorem OBJ_q8_a5_understanding_without_sanctifying_grace_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q8_a5_understanding_without_sanctifying_grace M := by
  intro M hB hMut
  exact (thm_II_II_q8_a5 M hB).1 hMut

theorem OBJ_q8_a5_understanding_without_sanctifying_grace_counterfeit_sat :
    ∃ M_counter, OBJ_q8_a5_understanding_without_sanctifying_grace M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q04_Q08_DeFideState :=
    { counterfactualBase with
      donumIntellectusSineGratiaGratumFaciente := petrusViator.graceAndHabits.sanctifyingGrace = true }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q8_a5 M_counter hB).1 rfl

end FormalSumma.Mutants.II_II_Q04_Q08_DeFideMutants
