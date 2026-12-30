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

/-- Local unvalidated baseline state grounded in `Ω₀` / `omega0Ontologia` used exclusively to construct counterfeit witnesses. -/
private def counterfeitBaseState : III_Q10_Q14_DeIncarnationeState where
  ip          := defaultIP
  U           := EntitasUniversi
  ontologia   := omega0Ontologia
  ordoModalis :=
    { necessariumAbsolute       := fun _ => False
      necessariumExSuppositione := fun p => p
      conveniens                := fun p => p
      possibile                 := fun p => p
      abs_impl_supp             := fun _ h => False.elim h
      supp_impl_poss            := fun _ h => h
      conv_impl_poss            := fun _ h => h }
  Species     := Nat
  ScientiaT   := Nat
  Voluntas    := Nat
  Defectus    := GenusDefectus
  verbumDei             := EntitasUniversi.deusActusPurus
  essentiaDivina        := ⟨EntitasUniversi.deusActusPurus⟩
  esseDivinum           := ⟨EntitasUniversi.deusActusPurus⟩
  naturaDivina          := ⟨EntitasUniversi.deusActusPurus⟩
  naturaHumana          := ⟨EntitasUniversi.homo petrusViator⟩
  animaChristi          := EntitasUniversi.homo petrusViator
  corpusChristi         := EntitasUniversi.homo paulusViator
  christusSuppositum    := ⟨EntitasUniversi.deusActusPurus⟩
  essentiaDeiUtObiectum := EntitasUniversi.deusActusPurus
  statusAnimae          := StatusViae.comprehensorBeatus
  statusCorporis        := StatusViae.inVia
  cognitioMedInfusa     := ⟨EntitasUniversi.angelusMichael, 0⟩
  distinctioScientiae   := { idemRe := fun a b => a = b, differensRatione := fun a b => a ≠ b }
  scientiaEssentia      := 0
  scientiaEffectus      := 1
  modusCausalitatisInstr := CausalitasModus.perSe
  hasObjection            := fun _ _ => False
  hasSedContra            := fun _ _ => False
  hasReply                := fun _ _ => False
  replyResolvesTarget     := fun _ _ _ _ => False
  directRespondeoResolves := fun _ _ => False
  obiectioHold            := fun _ _ => False
  sedContraHold           := fun _ _ => False
  respondeoHold           := fun _ => False
  responsioHold           := fun _ _ => False
  unioInPersona            := fun _ _ => False
  naturaeInconfusae        := fun _ _ => False
  videtInVerbo             := fun _ _ => False
  videtTotamEssentiam      := fun _ => False
  videtClariusOmniCreatura := fun _ => False
  comprehenditPred         := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  estCreatura              := fun _ => False
  statusInVerbo            := fun _ _ => False
  scitInVerbo              := fun _ _ => False
  scitInfinitaPred         := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  potentiaPassivaNaturalis    := fun _ => False
  potentiaObedientialis       := fun _ => False
  reductaAdActumPerInfusam    := fun _ => False
  scitPerScientiam            := fun _ _ _ => False
  intelligibiliaNaturalia     := fun _ => False
  revelataDivinitus           := fun _ => False
  substantiaSeparata          := fun _ => False
  singulare                   := fun _ => False
  subiectaCorpori             := fun _ => False
  potestUtiSinePhantasmatibus := fun _ => False
  potestUtiCumPhantasmatibus  := fun _ => False
  collativePred               := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  exceditScientiamAngelicamPred := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  scientiaInfusaHabitualis        := fun _ => False
  adImperiumVoluntatisReducibilis := fun _ => False
  distinctaPerDiversosHabitus     := fun _ => False
  habetIntellectumAgentem       := fun _ => False
  abstrahitSpeciesAPhantasmate  := fun _ => False
  cognoscibiliaPerAgentem       := fun _ => False
  profecitInScientiaPred        := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  augmentaturHabitualiter       := fun _ => False
  primusMovensInDoctrina        := fun _ => False
  didicitAbHomine               := fun _ => False
  accepitScientiamAbAngelis     := fun _ => False
  illuminataImmediateAVerbo     := fun _ => False
  omnipotensPred                         := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  potestasCreatioEtAnnihilatio           := fun _ => False
  transmutatioCreaturarum                := fun _ _ => False
  potestImmutareUtInstrumentum           := fun _ _ => False
  potestDisponerePropriumCorpusUtInstrumentum := fun _ => False
  immutatPropriumCorpusPerSe             := fun _ => False
  voluntasPerSeImplenda                  := fun _ => False
  voluntasPerVirtutemDivinam             := fun _ => False
  impleturPropriaVirtute                 := fun _ => False
  impleturInstrumentaliter               := fun _ => False
  corpusPassibile                   := fun _ => False
  assumptioDefectuumFinis           := False
  satisfactioProPeccato             := False
  fidesIncarnationis                := False
  exemplumPatientiae                := False
  subiacetDefectui                  := fun _ _ => False
  genusDefectus                     := id
  necessitasDefectuum               := fun _ => False
  contrariumVoluntatiDivinae        := False
  contrariumVoluntatiDeliberatae    := False
  contrariumMotuiNaturaliVoluntatis := False
  contraxitDefectusExPeccato        := fun _ => False
  assumpsitDefectusVoluntarie       := fun _ => False
  sinePeccato                       := fun _ => False
  assumpsitOmnesDefectus            := fun _ => False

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
      comprehenditPred := { simpliciter := fun a => a = EntitasUniversi.homo petrusViator
                            secundumQuid := fun _ _ => False } }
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
      subiectaCorpori := fun a => a = EntitasUniversi.homo petrusViator
      potestUtiSinePhantasmatibus := fun _ => False }
  refine ⟨M_c, ⟨rfl, id⟩, ?_⟩
  intro hB
  exact OBJ_III_q11_a2_SubiectaPhantasmatibus_refuted M_c hB ⟨rfl, id⟩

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
      omnipotensPred := { simpliciter := fun a => a = EntitasUniversi.homo petrusViator
                          secundumQuid := fun _ _ => False }
      potestasCreatioEtAnnihilatio := fun a => a = EntitasUniversi.homo petrusViator }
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
      contraxitDefectusExPeccato := fun c => c = EntitasUniversi.homo paulusViator
      assumpsitDefectusVoluntarie := fun _ => False }
  refine ⟨M_c, ⟨rfl, id⟩, ?_⟩
  intro hB
  exact OBJ_III_q14_a3_DefectusExPeccatoContracti_refuted M_c hB ⟨rfl, id⟩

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
      hasReply := fun a r => a = .III_q11_a4 ∧ r = .res1 }
  refine ⟨M_c, ⟨.res1, rfl, rfl⟩, ?_⟩
  intro hB
  exact OBJ_III_q11_a4_StandaloneReplyViolation_refuted M_c hB ⟨.res1, rfl, rfl⟩

end FormalSumma.Mutants.III_Q10_Q14_DeIncarnationeMutants
