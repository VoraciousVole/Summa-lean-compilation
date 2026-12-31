import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q10_Q14_DeIncarnatione

/-!
@provenance st_id="III.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Simpliciter", "SecundumQuid", "Essentia", "PotentiaActiva", "Habitus", "Motus", "Natura", "Viator", "ComprehensorBeatus"]
@english_summary "Adversarial verification suite for III_Q10_Q14_DeIncarnatione (ST III, qq. 10-14): defines six objection and historical counter-position mutants flipping key state fields and dual-proves both refutation under RespondeoBody and counterfeit satisfiability."
-/

namespace FormalSumma.Mutants.III_Q10_Q14_DeIncarnationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q10_Q14_DeIncarnatione
open FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione

/-- Packet-faithful objection membership matching `disputatioOf` (no import of Model). -/
private def mutantHasObjection (a : ArticulusCluster) (o : ObjectionTag) : Bool :=
  match o with
  | .obj1 | .obj2 | .obj3 => true
  | .obj4 => a == .III_q14_a1

/-- Packet-faithful reply membership matching `disputatioOf` (0 replies in `III.q11.a4`, 4 in `III.q14.a1`, 3 elsewhere). -/
private def mutantHasReply (a : ArticulusCluster) (r : ReplyTag) : Bool :=
  match a with
  | .III_q11_a4 => false
  | .III_q14_a1 => true
  | _ => r != .res4

/-- Packet-faithful reply-resolution edge membership matching `disputatioOf`. -/
private def mutantReplyResolves (a : ArticulusCluster) (r : ReplyTag) (t : DisputatioTarget) (m : ResolutionMode) : Bool :=
  decide ((r, t, m) ∈ (disputatioOf a).replyMappings)

/-- Packet-faithful direct-Respondeo resolution membership matching `disputatioOf` (`III.q11.a4`). -/
private def mutantDirectResp (a : ArticulusCluster) (o : ObjectionTag) : Bool :=
  decide (o ∈ (disputatioOf a).directRespObjs)

/-- Local unvalidated baseline state grounded in `Ω₀` / `omega0Ontologia` / `omega0OrdoModalis`
with packet-faithful *Disputatio* predicates, used exclusively to construct counterfeit witnesses. -/
private def counterfeitBaseState : III_Q10_Q14_DeIncarnationeState where
  ip          := defaultIP
  U           := EntitasUniversi
  ontologia   := omega0Ontologia
  ordoModalis := omega0OrdoModalis
  Species     := Nat
  ScientiaT   := Nat
  Voluntas    := Nat
  Defectus    := GenusDefectus
  verbumDei             := EntitasUniversi.deusActusPurus
  essentiaDivina        := ⟨EntitasUniversi.deusActusPurus⟩
  esseDivinum           := ⟨EntitasUniversi.deusActusPurus⟩
  naturaDivina          := ⟨EntitasUniversi.deusActusPurus⟩
  naturaHumana          := ⟨EntitasUniversi.homo christusComprehensorHumanitas⟩
  animaChristi          := EntitasUniversi.homo christusComprehensorHumanitas
  corpusChristi         := EntitasUniversi.homo christusComprehensorHumanitas
  essentiaDeiUtObiectum := EntitasUniversi.deusActusPurus
  statusAnimae          := StatusViae.comprehensorBeatus
  statusCorporis        := StatusViae.inVia
  cognitioMedInfusa     := ⟨EntitasUniversi.angelusMichael, 0⟩
  distinctioScientiae   := { idemRe := fun a b => a = b, differensRatione := fun a b => a ≠ b }
  scientiaEssentia      := 0
  scientiaEffectus      := 1
  modusCausalitatisInstr := CausalitasModus.perSe
  hasObjection            := fun a o => mutantHasObjection a o = true
  hasSedContra            := fun _ s => s = .sc1
  hasReply                := fun a r => mutantHasReply a r = true
  replyResolvesTarget     := fun a r t m => mutantReplyResolves a r t m = true
  directRespondeoResolves := fun a o => mutantDirectResp a o = true
  obiectioHold            := fun _ _ => petrusViator = paulusViator
  sedContraHold           := fun _ s => s = .sc1
  respondeoHold           := fun _ => Ω₀.eucharistia = true
  responsioHold           := fun a r => mutantHasReply a r = true
  unioInPersona            := fun _ _ => petrusViator = paulusViator
  naturaeInconfusae        := fun _ _ => petrusViator = paulusViator
  videtInVerbo             := fun _ _ => petrusViator = paulusViator
  videtTotamEssentiam      := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
  videtClariusOmniCreatura := fun _ => paulusViator.graceAndHabits.charity = true
  comprehenditPred         :=
    { simpliciter  := fun _ => omega0Ontologia.esseIdemCumEssentia .corpusNaturaleLapideum
      secundumQuid := fun _ _ => omega0Ontologia.inhaerentiaActualis .deusActusPurus }
  estCreatura              := fun _ => christusComprehensorHumanitas.statusViae = .inVia
  statusInVerbo            := fun _ _ => petrusViator = paulusViator
  scitInVerbo              := fun _ _ => petrusViator = paulusViator
  scitInfinitaPred         :=
    { simpliciter  := fun _ => omega0Ontologia.esseIdemCumEssentia .habitusQualitasInhaerens
      secundumQuid := fun _ _ => omega0Ontologia.inhaerentiaActualis .corpusNaturaleLapideum }
  potentiaPassivaNaturalis    := fun _ => omega0Ontologia.esseIdemCumEssentia .corpusNaturaleLapideum
  potentiaObedientialis       := fun _ => omega0Ontologia.esseIdemCumEssentia .habitusQualitasInhaerens
  reductaAdActumPerInfusam    := fun _ => paulusViator.graceAndHabits.infusedVirtues = true
  scitPerScientiam            := fun _ _ _ => petrusViator = paulusViator
  intelligibiliaNaturalia     := fun _ => paulusViator.graceAndHabits.acquiredJustice = true
  revelataDivinitus           := fun _ => paulusViator.ecclesialBonds.vows = true
  substantiaSeparata          := fun _ => paulusViator.ecclesialBonds.jurisdiction = true
  singulare                   := fun _ => petrusViator.ecclesialBonds.matrimony = true
  subiectaCorpori             := fun _ => christusComprehensorHumanitas.statusViae = .inVia
  potestUtiSinePhantasmatibus := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
  potestUtiCumPhantasmatibus  := fun _ => paulusViator.graceAndHabits.charity = true
  collativePred               :=
    { simpliciter  := fun _ => omega0Ontologia.inhaerentiaActualis .deusActusPurus
      secundumQuid := fun _ _ => omega0Ontologia.esseIdemCumEssentia .corpusNaturaleLapideum }
  exceditScientiamAngelicamPred :=
    { simpliciter  := fun _ => omega0Ontologia.inhaerentiaActualis .corpusNaturaleLapideum
      secundumQuid := fun _ _ => omega0Ontologia.esseIdemCumEssentia .habitusQualitasInhaerens }
  scientiaInfusaHabitualis        := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
  adImperiumVoluntatisReducibilis := fun _ => paulusViator.graceAndHabits.charity = true
  distinctaPerDiversosHabitus     := fun _ => paulusViator.graceAndHabits.infusedVirtues = true
  habetIntellectumAgentem       := fun _ => petrusViator = paulusViator
  abstrahitSpeciesAPhantasmate  := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
  cognoscibiliaPerAgentem       := fun _ => paulusViator.graceAndHabits.charity = true
  profecitInScientiaPred        :=
    { simpliciter  := fun _ => omega0Ontologia.esseIdemCumEssentia .corpusNaturaleLapideum
      secundumQuid := fun _ _ => omega0Ontologia.inhaerentiaActualis .deusActusPurus }
  augmentaturHabitualiter       := fun _ => christusComprehensorHumanitas.statusViae = .inVia
  primusMovensInDoctrina        := fun _ => paulusViator.graceAndHabits.infusedVirtues = true
  didicitAbHomine               := fun _ => paulusViator.ecclesialBonds.vows = true
  accepitScientiamAbAngelis     := fun _ => paulusViator.ecclesialBonds.jurisdiction = true
  illuminataImmediateAVerbo     := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
  omnipotensPred                         :=
    { simpliciter  := fun _ => omega0Ontologia.esseIdemCumEssentia .habitusQualitasInhaerens
      secundumQuid := fun _ _ => omega0Ontologia.inhaerentiaActualis .deusActusPurus }
  potestasCreatioEtAnnihilatio           := fun _ => omega0Ontologia.esseIdemCumEssentia .corpusNaturaleLapideum
  transmutatioCreaturarum                := fun _ _ => petrusViator = paulusViator
  potestImmutareUtInstrumentum           := fun _ _ => petrusViator = paulusViator
  potestDisponerePropriumCorpusUtInstrumentum := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
  immutatPropriumCorpusPerSe             := fun _ => paulusViator.graceAndHabits.charity = true
  voluntasPerSeImplenda                  := fun _ => petrusViator = paulusViator
  voluntasPerVirtutemDivinam             := fun _ => paulusViator.graceAndHabits.infusedVirtues = true
  impleturPropriaVirtute                 := fun _ => paulusViator.graceAndHabits.acquiredJustice = true
  impleturInstrumentaliter               := fun _ => christusComprehensorHumanitas.statusViae = .inVia
  corpusPassibile                   := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
  assumptioDefectuumFinis           := petrusViator = paulusViator
  satisfactioProPeccato             := paulusViator.graceAndHabits.sanctifyingGrace = true
  fidesIncarnationis                := paulusViator.graceAndHabits.charity = true
  exemplumPatientiae                := paulusViator.graceAndHabits.infusedVirtues = true
  subiacetDefectui                  := fun _ _ => petrusViator = paulusViator
  genusDefectus                     := id
  necessitasDefectuum               := fun _ => christusComprehensorHumanitas.statusViae = .inVia
  contrariumVoluntatiDivinae        := omega0Ontologia.esseIdemCumEssentia .corpusNaturaleLapideum
  contrariumVoluntatiDeliberatae    := omega0Ontologia.esseIdemCumEssentia .habitusQualitasInhaerens
  contrariumMotuiNaturaliVoluntatis := omega0Ontologia.inhaerentiaActualis .deusActusPurus
  contraxitDefectusExPeccato        := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true
  assumpsitDefectusVoluntarie       := fun _ => paulusViator.graceAndHabits.charity = true
  sinePeccato                       := fun _ => christusComprehensorHumanitas.statusViae = .inVia
  assumpsitOmnesDefectus            := fun _ => petrusViator = paulusViator

/-! ## Mutant 1 (`ST III, q. 10, a. 1`): Comprehension of the Divine Essence `simpliciter` -/

/-- Counter-position (`III.q10.a1` obj. / Eutychian collapse): Christ's soul comprehends the Word `simpliciter`. -/
def OBJ_III_q10_a1_ComprehenditSimpliciter (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.comprehenditPred.simpliciter M.animaChristi

theorem OBJ_III_q10_a1_ComprehenditSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody M →
      ¬ OBJ_III_q10_a1_ComprehenditSimpliciter M := by
  intro M hB hMut
  exact hB.2.2.1.1.2.2.2.2.2.1 hMut

theorem OBJ_III_q10_a1_ComprehenditSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_III_q10_a1_ComprehenditSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q10_Q14_DeIncarnationeState :=
    { counterfeitBaseState with
      comprehenditPred := { simpliciter := fun a => a = EntitasUniversi.homo christusComprehensorHumanitas
                            secundumQuid := fun _ _ => omega0Ontologia.inhaerentiaActualis .deusActusPurus } }
  refine ⟨M_c, rfl, ?_⟩
  intro hB
  exact OBJ_III_q10_a1_ComprehenditSimpliciter_refuted M_c hB rfl

/-! ## Mutant 2 (`ST III, q. 11, a. 2`): Dependence of Infused Knowledge on Phantasms -/

/-- Counter-position (`III.q11.a2` obj.): Christ's soul was subject to the body and could not use infused knowledge without phantasms. -/
def OBJ_III_q11_a2_SubiectaPhantasmatibus (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.subiectaCorpori M.animaChristi ∧ ¬ M.potestUtiSinePhantasmatibus M.animaChristi

theorem OBJ_III_q11_a2_SubiectaPhantasmatibus_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody M →
      ¬ OBJ_III_q11_a2_SubiectaPhantasmatibus M := by
  intro M hB hMut
  exact hB.2.2.2.1.2.1.2.2.1 hMut.1

theorem OBJ_III_q11_a2_SubiectaPhantasmatibus_counterfeit_sat :
    ∃ M_counter, OBJ_III_q11_a2_SubiectaPhantasmatibus M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q10_Q14_DeIncarnationeState :=
    { counterfeitBaseState with
      subiectaCorpori := fun a => a = EntitasUniversi.homo christusComprehensorHumanitas
      potestUtiSinePhantasmatibus := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = true }
  refine ⟨M_c, ⟨rfl, by decide⟩, ?_⟩
  intro hB
  exact OBJ_III_q11_a2_SubiectaPhantasmatibus_refuted M_c hB ⟨rfl, by decide⟩

/-! ## Mutant 3 (`ST III, q. 12, a. 2`): Denial of Habitual Growth in Acquired Knowledge -/

/-- Historical counter-position (`III.q12.a2`): denies habitual growth in acquired knowledge while attributing increase to beatific knowledge. -/
def MUT_III_q12_a2_NegatioProfectusAcquisitae (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  ¬ M.augmentaturHabitualiter .acquisita ∧ M.augmentaturHabitualiter .beata

theorem MUT_III_q12_a2_NegatioProfectusAcquisitae_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody M →
      ¬ MUT_III_q12_a2_NegatioProfectusAcquisitae M := by
  intro M hB hMut
  exact hMut.1 hB.2.2.2.2.1.2.1.2.2.2.2.1

theorem MUT_III_q12_a2_NegatioProfectusAcquisitae_counterfeit_sat :
    ∃ M_counter, MUT_III_q12_a2_NegatioProfectusAcquisitae M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q10_Q14_DeIncarnationeState :=
    { counterfeitBaseState with
      augmentaturHabitualiter := fun m => m = ModusScientiaeChristi.beata }
  have hWitness : MUT_III_q12_a2_NegatioProfectusAcquisitae M_c :=
    ⟨(fun h => by cases h), rfl⟩
  refine ⟨M_c, hWitness, ?_⟩
  intro hB
  exact MUT_III_q12_a2_NegatioProfectusAcquisitae_refuted M_c hB hWitness

/-! ## Mutant 4 (`ST III, q. 13, a. 1`): Omnipotence `simpliciter` of Christ's Human Soul -/

/-- Historical counter-position (`III.q13.a1` / Monophysite power confusion): attributes omnipotence `simpliciter` and creative power to Christ's created soul. -/
def MUT_III_q13_a1_AnimaOmnipotensSimpliciter (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.omnipotensPred.simpliciter M.animaChristi ∧ M.potestasCreatioEtAnnihilatio M.animaChristi

theorem MUT_III_q13_a1_AnimaOmnipotensSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody M →
      ¬ MUT_III_q13_a1_AnimaOmnipotensSimpliciter M := by
  intro M hB hMut
  exact hB.2.2.2.2.2.1.1.2.2.1 hMut.1

theorem MUT_III_q13_a1_AnimaOmnipotensSimpliciter_counterfeit_sat :
    ∃ M_counter, MUT_III_q13_a1_AnimaOmnipotensSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q10_Q14_DeIncarnationeState :=
    { counterfeitBaseState with
      omnipotensPred := { simpliciter := fun a => a = EntitasUniversi.homo christusComprehensorHumanitas
                          secundumQuid := fun _ _ => omega0Ontologia.inhaerentiaActualis .deusActusPurus }
      potestasCreatioEtAnnihilatio := fun a => a = EntitasUniversi.homo christusComprehensorHumanitas }
  refine ⟨M_c, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact MUT_III_q13_a1_AnimaOmnipotensSimpliciter_refuted M_c hB ⟨rfl, rfl⟩

/-! ## Mutant 5 (`ST III, q. 14, a. 3`): Contraction of Bodily Defects from Sin -/

/-- Counter-position (`III.q14.a3` obj.): claims Christ contracted bodily defects by debt of sin rather than assuming them voluntarily. -/
def OBJ_III_q14_a3_DefectusExPeccatoContracti (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.contraxitDefectusExPeccato M.corpusChristi ∧ ¬ M.assumpsitDefectusVoluntarie M.corpusChristi

theorem OBJ_III_q14_a3_DefectusExPeccatoContracti_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody M →
      ¬ OBJ_III_q14_a3_DefectusExPeccatoContracti M := by
  intro M hB hMut
  exact hB.2.2.2.2.2.2.2.2.1.2.1 hMut.1

theorem OBJ_III_q14_a3_DefectusExPeccatoContracti_counterfeit_sat :
    ∃ M_counter, OBJ_III_q14_a3_DefectusExPeccatoContracti M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q10_Q14_DeIncarnationeState :=
    { counterfeitBaseState with
      contraxitDefectusExPeccato := fun c => c = EntitasUniversi.homo christusComprehensorHumanitas
      assumpsitDefectusVoluntarie := fun _ => paulusViator.graceAndHabits.charity = true }
  refine ⟨M_c, ⟨rfl, by decide⟩, ?_⟩
  intro hB
  exact OBJ_III_q14_a3_DefectusExPeccatoContracti_refuted M_c hB ⟨rfl, by decide⟩

/-! ## Mutant 6 (`ST III, q. 11, a. 4` *Disputatio*): Standalone Reply Violation -/

/-- Structural *Disputatio* mutant (`III.q11.a4`): asserts a standalone reply exists despite `III.q11.a4` having 0 standalone replies. -/
def OBJ_III_q11_a4_StandaloneReplyViolation (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  ∃ r : ReplyTag, M.hasReply .III_q11_a4 r

theorem OBJ_III_q11_a4_StandaloneReplyViolation_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody M →
      ¬ OBJ_III_q11_a4_StandaloneReplyViolation M := by
  intro M hB ⟨r, hr⟩
  obtain ⟨_, hDisp, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, h11a4, _⟩ := hDisp
  exact h11a4.2.2.2.2.2.2.1 r hr

theorem OBJ_III_q11_a4_StandaloneReplyViolation_counterfeit_sat :
    ∃ M_counter, OBJ_III_q11_a4_StandaloneReplyViolation M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody M_counter := by
  let M_c : III_Q10_Q14_DeIncarnationeState :=
    { counterfeitBaseState with
      hasReply := fun a r => (a = .III_q11_a4 ∧ r = .res1) ∨ mutantHasReply a r = true }
  refine ⟨M_c, ⟨.res1, Or.inl ⟨rfl, rfl⟩⟩, ?_⟩
  intro hB
  exact OBJ_III_q11_a4_StandaloneReplyViolation_refuted M_c hB ⟨.res1, Or.inl ⟨rfl, rfl⟩⟩

end FormalSumma.Mutants.III_Q10_Q14_DeIncarnationeMutants
