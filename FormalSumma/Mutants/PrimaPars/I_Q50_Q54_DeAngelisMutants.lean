import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q50_Q54_DeAngelis

/-!
@provenance st_id="I.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Esse", "MateriaPrima", "FormaSubstantialis", "Virtus", "Motus", "ActusPurus"]
@english_summary "Adversarial mutant suite for Summa Theologiae, Prima Pars, qq. 50-54 (De Angelis), refuting historical counter-positions and objections (Avicebron's universal hylomorphism, multiple angels of one species, co-location of angels, instantaneous angelic local motion, and identity of angelic essence with intellection) and establishing counterfeit satisfiability for each mutant independently of the model file."
-/

namespace FormalSumma.Mutants.I_Q50_Q54_DeAngelisMutants

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q50_Q54_DeAngelis
open FormalSumma.Adjudicated.I_Q50_Q54_DeAngelis

/-- Minimal carrier type for constructing counterfeit mutant states independently of the model module. -/
private inductive MutantEntity where
  | deusM
  | angelus1M
  | angelus2M
  | corpusM
  deriving DecidableEq, Repr

private def mutantOntologia : OntologiaPrima MutantEntity where
  gradus := fun
    | .deusM => .actusPurusDeus
    | .angelus1M => .substantiaSeparataAngelus
    | .angelus2M => .substantiaSeparataAngelus
    | .corpusM => .substantiaCorporeaBruta
  esseIdemCumEssentia := fun x => x = .deusM
  habetPotentiamPass := fun x => x ≠ .deusM
  materiaPrima := fun x => x = .corpusM
  formaSubstantialis := fun _ => True
  aptitudoAdSubiectum := fun _ => False
  inhaerentiaActualis := fun _ => False
  actusPurus_simplicitas := fun x hx => by
    cases x with
    | deusM => exact ⟨rfl, (fun h => h rfl), (fun h => by cases h)⟩
    | angelus1M => cases hx
    | angelus2M => cases hx
    | corpusM => cases hx
  accidens_aptitudo := fun x hx => by cases x <;> cases hx <;> contradiction
  inhaerens_actualis := fun x hx => by cases x <;> cases hx
  species_sine_subiecto := fun x hx => by cases x <;> cases hx

private def mutantOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Baseline carrier state used solely to construct counterfeit witnesses for mutants. -/
private def counterfeitBaseState : I_Q50_Q54_DeAngelisState where
  ip := defaultIP
  U := MutantEntity
  ontologia := mutantOntologia
  ordoModalis := mutantOrdoModalis
  deus := .deusM
  Locus := MutantEntity
  Species := MutantEntity
  Tempus := Bool
  CorpusAssumptum := Unit
  Actio := PotentiaAnimica
  hasObjection := fun _ _ => False
  hasSedContra := fun _ _ => True
  hasReply := fun _ _ => False
  replyResolvesTarget := fun _ _ _ _ => False
  directRespondeoResolves := fun _ _ => False
  perfectioUniversi := True
  assimilatioEffectusAdCausam := True
  intelligereActusCorporis := False
  omneCorpusDeterminatumAdHicEtNunc := True
  angelus := fun x => x = .angelus1M ∨ x = .angelus2M
  corpus := fun x => x = .corpusM
  incorporea := fun x => x ≠ .corpusM
  creaturaIntellectualis := fun x => x = .angelus1M ∨ x = .angelus2M
  eademMateriaUniversaliter := False
  materiaDividiturSubQuantitate := True
  compositaExMateriaEtForma := fun x => x = .corpusM
  formaSubsistens := fun x => x = .angelus1M ∨ x = .angelus2M
  distinctioIntellectualisImplRealis := False
  multitudoAngelorumMaxima := True
  exceditMultitudinemMaterialem := True
  speciesOf := fun x => x
  individuatioPerMateriam := True
  corruptioPerSeparationemFormae := True
  essePerSeConvenitFormae := True
  incorruptibilisSecundumNaturam := fun x => x = .angelus1M ∨ x = .angelus2M
  obiectumIntelligibileSupraTempus := True
  unioCorporisNaturalis := ⟨fun _ => False, fun _ _ => False⟩
  animaHumanaImperfectaInGenereInt := fun _ => False
  angelusPerfectusInNaturaInt := fun x => x = .angelus1M ∨ x = .angelus2M
  habetCorpusNaturaliterUnitum := fun _ => False
  visioImaginariaTantum := False
  visioCorporeaCommunisOmnibus := True
  interdumAssumitCorpus := fun x _ => x = .angelus1M ∨ x = .angelus2M
  exercetOperaCommuniaInAssumpto := fun x _ => x = .angelus1M ∨ x = .angelus2M
  exercetOperaPropriaVitaeInAssumpto := fun _ _ => False
  potentiaEtActusSuntEiusdem := True
  inLocoQual := fun m x l => m = .definitive ∧ (x = .angelus1M ∨ x = .angelus2M) ∧ l = x
  analogiaLociCorpusEtAngelus := .aequivocum
  quantitasDimensiva := fun x => x = .corpusM
  quantitasVirtualis := fun x => x = .angelus1M ∨ x = .angelus2M
  applicatioVirtutis := fun x l => (x = .angelus1M ∨ x = .angelus2M) ∧ l = x
  commensuraturLoco := fun _ _ => False
  contineturALoco := fun _ _ => False
  continetLocumVirtualiter := fun x l => (x = .angelus1M ∨ x = .angelus2M) ∧ l = x
  virtusEtEssentiaFinita := fun x => x ≠ .deusM
  inUnoLocoTantum := fun x => x = .angelus1M ∨ x = .angelus2M
  ubique := fun x => x = .deusM
  locusPunctalisTantum := fun _ => False
  duaeCausaeCompletaeImmediatae := False
  angelusBeatus := fun x => x = .angelus1M ∨ x = .angelus2M
  potestMoveriLocaliter := fun _ x => x = .angelus1M ∨ x = .angelus2M
  analogiaMotusCorpusEtAngelus := .aequivocum
  successioContactuumVirtutis := fun x => x = .angelus1M ∨ x = .angelus2M
  transitPerMedium := fun m _ => m = .continuus
  infinitaMediaInPotentia := fun _ _ => True
  numeratioActuInfinitorum := False
  motusInInstanti := fun _ => False
  motusInTempore := fun _ x t => (x = .angelus1M ∨ x = .angelus2M) ∧ t = true
  motusTerminusAlteriusMotus := fun _ => False
  tempusCaeleste := false
  tempusAngelicum := true
  actioActusVirtutis := True
  intelligereIdemCumSubstantia := fun x => x = .deusM
  intelligereSubsistensUnicum := True
  gradusInIntelligendo := True
  genusActionis := fun _ => .manensInAgente
  actioTransiensImmutatExterius := True
  intelligereActio := .intellectus
  velleActio := .voluntas
  sentireActio := .sensus
  actionisInfinitasQual := ⟨fun _ => True, fun _ _ => True⟩
  ratioVerum := ⟨"verum"⟩
  ratioBonum := ⟨"bonum"⟩
  ratioSensibile := ⟨"sensibile"⟩
  esseDeterminatumAdGenusEtSpeciem := fun x => x ≠ .deusM
  esseInfinitumSimpliciter := fun x => x = .deusM
  intelligereIdemCumEsse := fun x => x = .deusM
  virtusIntellectivaIdemCumEssentia := fun x => x = .deusM
  potentiaOrdinaturAdActum := True
  intellectusAgensPossQual := ⟨fun _ => False, fun _ _ => True⟩
  intelligibiliaInPotentia := fun _ => False
  intelligibiliaInActuPrimo := fun _ => True
  habetPotentiam := fun p _ => p = .intellectus ∨ p = .voluntas
  potentiaPerOrganumCorporeum := fun p =>
    p = .sensus ∨ p = .memoriaSensitiva ∨ p = .imaginatio
  cognitioSensitivaAngelicaQual := ⟨fun _ => False, fun _ _ => True⟩

/-! ## Mutant 1: Avicebron's Universal Hylomorphism (`I.q50.a2`) -/

/-- Counter-position (Avicebron, *Fons Vitae*): universal prime matter is common to angels and bodies, making angels composed of matter and form. -/
def MUT_AvicebronHylomorphismus (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.eademMateriaUniversaliter ∧
  (∃ a : M.U, M.angelus a ∧ M.compositaExMateriaEtForma a)

theorem MUT_AvicebronHylomorphismus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_AvicebronHylomorphismus M := by
  intro M hB hMut
  obtain ⟨_, _, ⟨_, hA2, _, _, _⟩, _, _, _, _⟩ := hB
  exact hA2.2.1 hMut.1

theorem MUT_AvicebronHylomorphismus_counterfeit_sat :
    ∃ M_counter, MUT_AvicebronHylomorphismus M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with
            eademMateriaUniversaliter := True
            compositaExMateriaEtForma := fun _ => True }, ?_, ?_⟩
  · exact ⟨trivial, ⟨.angelus1M, Or.inl rfl, trivial⟩⟩
  · intro hB
    obtain ⟨_, _, ⟨_, hA2, _, _, _⟩, _, _, _, _⟩ := hB
    exact hA2.2.1 trivial

/-! ## Mutant 2: Multiple Angels in One Species (`I.q50.a4`) -/

/-- Objection (`I.q50.a4`, Obj. 1 / Scotistic multiplication): two distinct angels can share the same specific essence. -/
def OBJ_DuoAngeliUniusSpeciei (M : I_Q50_Q54_DeAngelisState) : Prop :=
  ∃ a₁ a₂ : M.U, M.angelus a₁ ∧ M.angelus a₂ ∧ a₁ ≠ a₂ ∧ M.speciesOf a₁ = M.speciesOf a₂

theorem OBJ_DuoAngeliUniusSpeciei_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_DuoAngeliUniusSpeciei M := by
  intro M hB hMut
  obtain ⟨a₁, a₂, ha₁, ha₂, hNe, hEq⟩ := hMut
  obtain ⟨_, _, ⟨_, _, _, hA4, _⟩, _, _, _, _⟩ := hB
  exact hA4.2.2 a₁ a₂ ha₁ ha₂ hNe hEq

theorem OBJ_DuoAngeliUniusSpeciei_counterfeit_sat :
    ∃ M_counter, OBJ_DuoAngeliUniusSpeciei M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with speciesOf := fun _ => .deusM }, ?_, ?_⟩
  · exact ⟨.angelus1M, .angelus2M, Or.inl rfl, Or.inr rfl, (fun h => by cases h), rfl⟩
  · intro hB
    obtain ⟨_, _, ⟨_, _, _, hA4, _⟩, _, _, _, _⟩ := hB
    exact hA4.2.2 .angelus1M .angelus2M (Or.inl rfl) (Or.inr rfl) (fun h => by cases h) rfl

/-! ## Mutant 3: Co-Location of Two Angels in the Same Place (`I.q52.a3`) -/

/-- Objection (`I.q52.a3`, Obj. 1–3): two complete immediate causes can co-exist, allowing two distinct angels to occupy the same definitive place simultaneously. -/
def OBJ_DuoAngeliInEodemLoco (M : I_Q50_Q54_DeAngelisState) : Prop :=
  M.duaeCausaeCompletaeImmediatae ∧
  ∃ (a₁ a₂ : M.U) (l : M.Locus),
    M.angelus a₁ ∧ M.angelus a₂ ∧ a₁ ≠ a₂ ∧
    M.inLocoQual .definitive a₁ l ∧ M.inLocoQual .definitive a₂ l

theorem OBJ_DuoAngeliInEodemLoco_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_DuoAngeliInEodemLoco M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, ⟨_, _, hA3⟩, _, _⟩ := hB
  exact hA3.1 hMut.1

theorem OBJ_DuoAngeliInEodemLoco_counterfeit_sat :
    ∃ M_counter, OBJ_DuoAngeliInEodemLoco M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with
            duaeCausaeCompletaeImmediatae := True
            inLocoQual := fun m _ _ => m = .definitive }, ?_, ?_⟩
  · exact ⟨trivial, ⟨.angelus1M, .angelus2M, .deusM, Or.inl rfl, Or.inr rfl, (fun h => by cases h), rfl, rfl⟩⟩
  · intro hB
    obtain ⟨_, _, _, _, ⟨_, _, hA3⟩, _, _⟩ := hB
    exact hA3.1 trivial

/-! ## Mutant 4: Instantaneous Angelic Local Motion (`I.q53.a3`) -/

/-- Objection (`I.q53.a3`, Obj. 1–3): angelic local motion occurs instantaneously (*in instanti*) without temporal succession. -/
def MUT_MotusAngelicusInInstanti (M : I_Q50_Q54_DeAngelisState) : Prop :=
  ∃ a : M.U, M.angelus a ∧ M.motusInInstanti a

theorem MUT_MotusAngelicusInInstanti_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_MotusAngelicusInInstanti M := by
  intro M hB hMut
  obtain ⟨a, ha, hInst⟩ := hMut
  obtain ⟨_, _, _, _, _, ⟨_, _, hA3⟩, _⟩ := hB
  exact (hA3.2 a ha).2.1 hInst

theorem MUT_MotusAngelicusInInstanti_counterfeit_sat :
    ∃ M_counter, MUT_MotusAngelicusInInstanti M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with motusInInstanti := fun _ => True }, ?_, ?_⟩
  · exact ⟨.angelus1M, Or.inl rfl, trivial⟩
  · intro hB
    obtain ⟨_, _, _, _, _, ⟨_, _, hA3⟩, _⟩ := hB
    exact (hA3.2 .angelus1M (Or.inl rfl)).2.1 trivial

/-! ## Mutant 5: Identity of Angelic Intellection and Power with Substance/Essence (`I.q54.a1–a3`) -/

/-- Counter-position (`I.q54.a1–a3`, Obj. 1–3): in separated substances, intellection is identical with substance and *esse*, and the intellective power is identical with essence. -/
def MUT_IntelligereIdemCumEssentiaAngeli (M : I_Q50_Q54_DeAngelisState) : Prop :=
  ∃ a : M.U, M.angelus a ∧
    M.intelligereIdemCumSubstantia a ∧
    M.intelligereIdemCumEsse a ∧
    M.virtusIntellectivaIdemCumEssentia a

theorem MUT_IntelligereIdemCumEssentiaAngeli_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_IntelligereIdemCumEssentiaAngeli M := by
  intro M hB hMut
  obtain ⟨a, ha, hSub, _, _⟩ := hMut
  obtain ⟨_, _, _, _, _, _, ⟨hA1, _, _, _, _⟩⟩ := hB
  exact hA1.2.2.2.2 a ha hSub

theorem MUT_IntelligereIdemCumEssentiaAngeli_counterfeit_sat :
    ∃ M_counter, MUT_IntelligereIdemCumEssentiaAngeli M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitBaseState with
            intelligereIdemCumSubstantia := fun _ => True
            intelligereIdemCumEsse := fun _ => True
            virtusIntellectivaIdemCumEssentia := fun _ => True }, ?_, ?_⟩
  · exact ⟨.angelus1M, Or.inl rfl, trivial, trivial, trivial⟩
  · intro hB
    obtain ⟨_, _, _, _, _, _, ⟨hA1, _, _, _, _⟩⟩ := hB
    exact hA1.2.2.2.2 .angelus1M (Or.inl rfl) trivial

end FormalSumma.Mutants.I_Q50_Q54_DeAngelisMutants
