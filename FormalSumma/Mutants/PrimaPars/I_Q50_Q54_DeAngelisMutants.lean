import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q50_Q54_DeAngelis

/-!
@provenance st_id="I.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Esse", "MateriaPrima", "FormaSubstantialis", "Virtus", "Motus", "ActusPurus"]
@english_summary "Adversarial mutant suite for Summa Theologiae, Prima Pars, qq. 50-54 (De Angelis), refuting historical counter-positions and objections (Avicebron's universal hylomorphism, multiple angels of one species, co-location of angels, instantaneous angelic local motion, and identity of angelic essence with intellection) and establishing counterfeit satisfiability for each mutant independently of the model file."
-/

namespace FormalSumma.Mutants.I_Q50_Q54_DeAngelisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q50_Q54_DeAngelis
open FormalSumma.Adjudicated.I_Q50_Q54_DeAngelis

/-- Carrier extending `EntitasUniversi` (from `Ω₀`) with a second separated substance
(`angelusGabriel`) for constructing independent counterfactual mutant witnesses. -/
private inductive MutantEntity where
  | base (e : EntitasUniversi)
  | angelusGabriel
  deriving DecidableEq, Repr

private def toCanonicalEntity : MutantEntity → EntitasUniversi
  | .base e => e
  | .angelusGabriel => .angelusMichael

private def mutantOntologia : OntologiaPrima MutantEntity where
  gradus := fun x => omega0Ontologia.gradus (toCanonicalEntity x)
  esseIdemCumEssentia := fun x => omega0Ontologia.esseIdemCumEssentia (toCanonicalEntity x)
  habetPotentiamPass := fun x => omega0Ontologia.habetPotentiamPass (toCanonicalEntity x)
  materiaPrima := fun x => omega0Ontologia.materiaPrima (toCanonicalEntity x)
  formaSubstantialis := fun x => omega0Ontologia.formaSubstantialis (toCanonicalEntity x)
  aptitudoAdSubiectum := fun x => omega0Ontologia.aptitudoAdSubiectum (toCanonicalEntity x)
  inhaerentiaActualis := fun x => omega0Ontologia.inhaerentiaActualis (toCanonicalEntity x)
  actusPurus_simplicitas := fun x hx => omega0Ontologia.actusPurus_simplicitas (toCanonicalEntity x) hx
  accidens_aptitudo := fun x hx => omega0Ontologia.accidens_aptitudo (toCanonicalEntity x) hx
  inhaerens_actualis := fun x hx => omega0Ontologia.inhaerens_actualis (toCanonicalEntity x) hx
  species_sine_subiecto := fun x hx => omega0Ontologia.species_sine_subiecto (toCanonicalEntity x) hx

/-- Baseline `Ω₀`-grounded carrier state used solely to construct counterfeit witnesses for mutants. -/
private def counterfeitBaseState : I_Q50_Q54_DeAngelisState where
  ip := defaultIP
  U := MutantEntity
  ontologia := mutantOntologia
  ordoModalis := omega0OrdoModalis
  deus := .base .deusActusPurus
  Locus := MutantEntity
  Species := MutantEntity
  Tempus := Bool
  CorpusAssumptum := Unit
  Actio := PotentiaAnimica
  hasObjection := fun a o =>
    match a, o with
    | .I_q52_a1, .obj1 => True | .I_q52_a1, .obj2 => True | .I_q52_a1, .obj3 => True
    | .I_q52_a2, .obj1 => True | .I_q52_a2, .obj2 => True | .I_q52_a2, .obj3 => True
    | .I_q53_a2, .obj1 => True | .I_q53_a2, .obj2 => True | .I_q53_a2, _ => False
    | .I_q54_a5, .obj1 => True | .I_q54_a5, .obj2 => True | .I_q54_a5, .obj3 => True
    | _, _ => False
  hasSedContra := fun _ _ => True
  hasReply := fun a r =>
    match a, r with
    | .I_q52_a1, _ => False
    | .I_q52_a2, _ => False
    | .I_q53_a2, .res1 => True | .I_q53_a2, .res2 => True | .I_q53_a2, .res3 => True
    | .I_q53_a2, _ => False
    | .I_q54_a5, _ => False
    | _, _ => True
  replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  perfectioUniversi := petrusViator ≠ paulusViator
  assimilatioEffectusAdCausam := petrusViator ≠ paulusViator
  intelligereActusCorporis := petrusViator = paulusViator
  omneCorpusDeterminatumAdHicEtNunc :=
    omega0Ontologia.gradus .corpusNaturaleLapideum = .substantiaCorporeaBruta
  angelus := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  corpus := fun x => x = .base .corpusNaturaleLapideum
  incorporea := fun x =>
    x = .base .deusActusPurus ∨ x = .base .angelusMichael ∨ x = .angelusGabriel
  creaturaIntellectualis := fun x =>
    x = .base .angelusMichael ∨ x = .angelusGabriel ∨
    x = .base (.homo petrusViator) ∨ x = .base (.homo paulusViator)
  eademMateriaUniversaliter := petrusViator = paulusViator
  materiaDividiturSubQuantitate := petrusViator ≠ paulusViator
  compositaExMateriaEtForma := fun x =>
    (∃ s, x = .base (.homo s)) ∨ x = .base .corpusNaturaleLapideum
  formaSubsistens := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  distinctioIntellectualisImplRealis := petrusViator = paulusViator
  multitudoAngelorumMaxima := petrusViator ≠ paulusViator
  exceditMultitudinemMaterialem := petrusViator ≠ paulusViator
  speciesOf := fun x => x
  individuatioPerMateriam := petrusViator ≠ paulusViator
  corruptioPerSeparationemFormae := petrusViator ≠ paulusViator
  essePerSeConvenitFormae := petrusViator ≠ paulusViator
  incorruptibilisSecundumNaturam := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  obiectumIntelligibileSupraTempus := petrusViator ≠ paulusViator
  unioCorporisNaturalis :=
    ⟨fun _ => False,
     fun r x => r = .imperfectioIntellectusHumani ∧ x = .base (.homo petrusViator)⟩
  animaHumanaImperfectaInGenereInt := fun x =>
    x = .base (.homo petrusViator) ∨ x = .base (.homo paulusViator)
  angelusPerfectusInNaturaInt := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  habetCorpusNaturaliterUnitum := fun x => ∃ s, x = .base (.homo s)
  visioImaginariaTantum := petrusViator = paulusViator
  visioCorporeaCommunisOmnibus := petrusViator ≠ paulusViator
  interdumAssumitCorpus := fun x _ => x = .base .angelusMichael ∨ x = .angelusGabriel
  exercetOperaCommuniaInAssumpto := fun x _ => x = .base .angelusMichael ∨ x = .angelusGabriel
  exercetOperaPropriaVitaeInAssumpto := fun _ _ => False
  potentiaEtActusSuntEiusdem := petrusViator ≠ paulusViator
  inLocoQual := fun m x l =>
    (m = .circumscriptive ∧ x = .base .corpusNaturaleLapideum) ∨
    (m = .definitive ∧ (x = .base .angelusMichael ∨ x = .angelusGabriel) ∧ l = x) ∨
    (m = .repletive ∧ x = .base .deusActusPurus)
  analogiaLociCorpusEtAngelus := .aequivocum
  quantitasDimensiva := fun x => x = .base .corpusNaturaleLapideum
  quantitasVirtualis := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  applicatioVirtutis := fun x l => (x = .base .angelusMichael ∨ x = .angelusGabriel) ∧ l = x
  commensuraturLoco := fun x _ => x = .base .corpusNaturaleLapideum
  contineturALoco := fun x _ => x = .base .corpusNaturaleLapideum
  continetLocumVirtualiter := fun x l => (x = .base .angelusMichael ∨ x = .angelusGabriel) ∧ l = x
  virtusEtEssentiaFinita := fun x => x ≠ .base .deusActusPurus
  inUnoLocoTantum := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  ubique := fun x => x = .base .deusActusPurus
  locusPunctalisTantum := fun _ => False
  duaeCausaeCompletaeImmediatae := petrusViator = paulusViator
  angelusBeatus := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  potestMoveriLocaliter := fun _ x => x = .base .angelusMichael ∨ x = .angelusGabriel
  analogiaMotusCorpusEtAngelus := .aequivocum
  successioContactuumVirtutis := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  transitPerMedium := fun m _ => m = .continuus
  infinitaMediaInPotentia := fun _ _ => petrusViator ≠ paulusViator
  numeratioActuInfinitorum := petrusViator = paulusViator
  motusInInstanti := fun _ => False
  motusInTempore := fun _ x t => (x = .base .angelusMichael ∨ x = .angelusGabriel) ∧ t = true
  motusTerminusAlteriusMotus := fun _ => False
  tempusCaeleste := false
  tempusAngelicum := true
  actioActusVirtutis := petrusViator ≠ paulusViator
  intelligereIdemCumSubstantia := fun x => x = .base .deusActusPurus
  intelligereSubsistensUnicum := petrusViator ≠ paulusViator
  gradusInIntelligendo := petrusViator ≠ paulusViator
  genusActionis := fun _ => .manensInAgente
  actioTransiensImmutatExterius := petrusViator ≠ paulusViator
  intelligereActio := .intellectus
  velleActio := .voluntas
  sentireActio := .sensus
  actionisInfinitasQual :=
    ⟨fun a => a = .intellectus ∨ a = .voluntas,
     fun r a => r = ⟨"sensibile"⟩ ∧ a = .sensus⟩
  ratioVerum := ⟨"verum"⟩
  ratioBonum := ⟨"bonum"⟩
  ratioSensibile := ⟨"sensibile"⟩
  esseDeterminatumAdGenusEtSpeciem := fun x => x ≠ .base .deusActusPurus
  esseInfinitumSimpliciter := fun x => x = .base .deusActusPurus
  intelligereIdemCumEsse := fun x => x = .base .deusActusPurus
  virtusIntellectivaIdemCumEssentia := fun x => x = .base .deusActusPurus
  potentiaOrdinaturAdActum := petrusViator ≠ paulusViator
  intellectusAgensPossQual :=
    ⟨fun _ => False,
     fun r x => r = .aequivoceTantum ∧ (x = .base .angelusMichael ∨ x = .angelusGabriel)⟩
  intelligibiliaInPotentia := fun x => ∃ s, x = .base (.homo s)
  intelligibiliaInActuPrimo := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  habetPotentiam := fun p x =>
    (x = .base .angelusMichael ∨ x = .angelusGabriel) ∧ (p = .intellectus ∨ p = .voluntas)
  potentiaPerOrganumCorporeum := fun p =>
    p = .sensus ∨ p = .memoriaSensitiva ∨ p = .imaginatio
  cognitioSensitivaAngelicaQual :=
    ⟨fun _ => False,
     fun r x => r = .secundumSimilitudinemVelMentem ∧ (x = .base .angelusMichael ∨ x = .angelusGabriel)⟩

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
  · exact ⟨trivial, ⟨.base .angelusMichael, Or.inl rfl, trivial⟩⟩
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
  refine ⟨{ counterfeitBaseState with speciesOf := fun _ => .base .deusActusPurus }, ?_, ?_⟩
  · exact ⟨.base .angelusMichael, .angelusGabriel, Or.inl rfl, Or.inr rfl, (fun h => by cases h), rfl⟩
  · intro hB
    obtain ⟨_, _, ⟨_, _, _, hA4, _⟩, _, _, _, _⟩ := hB
    exact hA4.2.2 (.base .angelusMichael) .angelusGabriel (Or.inl rfl) (Or.inr rfl) (fun h => by cases h) rfl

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
  · exact ⟨trivial, ⟨.base .angelusMichael, .angelusGabriel, .base .deusActusPurus,
      Or.inl rfl, Or.inr rfl, (fun h => by cases h), rfl, rfl⟩⟩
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
  · exact ⟨.base .angelusMichael, Or.inl rfl, trivial⟩
  · intro hB
    obtain ⟨_, _, _, _, _, ⟨_, _, hA3⟩, _⟩ := hB
    exact (hA3.2 (.base .angelusMichael) (Or.inl rfl)).2.1 trivial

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
  · exact ⟨.base .angelusMichael, Or.inl rfl, trivial, trivial, trivial⟩
  · intro hB
    obtain ⟨_, _, _, _, _, _, ⟨hA1, _, _, _, _⟩⟩ := hB
    exact hA1.2.2.2.2 (.base .angelusMichael) (Or.inl rfl) trivial

end FormalSumma.Mutants.I_Q50_Q54_DeAngelisMutants
