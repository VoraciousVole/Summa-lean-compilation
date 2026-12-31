import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q13_Q14_DeDeoUno

/-!
@provenance st_id="I.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Ens", "Esse", "Essentia", "Natura", "Suppositum", "Substantia", "ActusPurus", "RelatioRealis", "QuodIntelligitur", "PotentiaActiva", "Contingens", "Simpliciter", "SecundumQuid", "AnalogiaEntis"]
@english_summary "Canonical Ω₀-grounded non-trivial model proving satisfiability of RespondeoBody for ST I, qq. 13-14 (I_Q13_Q14_DeDeoUno, 28 articles including all 5 non-bijective Disputatio structures)."
-/

namespace FormalSumma.Models.I_Q13_Q14_DeDeoUnoModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q13_Q14_DeDeoUno
open FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno

/-! ## Canonical Universe Grounding (`Ω₀`) -/

/-- Canonical Thomistic universe witness grounded directly in `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-! ## Semantic Carrier Types for ST I, qq. 13-14 -/

/-- Representative divine names spanning pure perfection, metaphorical, relative, negative, `Deus`, and `Qui est`. -/
inductive NomenDei where
  | bonus
  | sapiens
  | leo
  | creator
  | nonCorporeus
  | deus
  | quiEst
  deriving DecidableEq, Repr

/-- Intellectual conceptions (`rationes`) mediating human predication of divine names (`IP-0131`). -/
inductive ConceptusDei where
  | intellectusDivinus
  | ratioBonitatis
  | ratioSapientiae
  | ratioLeonis
  | ratioCreatoris
  | ratioNonCorporei
  | ratioDeitatis
  | ratioIpsumEsse
  deriving DecidableEq, Repr

/-- Affirmative propositions (`enuntiabilia`) formed about God (`I.q13.a12`, `I.q14.a14`). -/
inductive EnuntiabileDei where
  | deusEstBonus
  | deusEstSapiens
  deriving DecidableEq, Repr

/-- Temporal indices used for *ex tempore* relational predication and mutable known objects. -/
inductive TempusMundo where
  | nunc
  | postCreationem
  deriving DecidableEq, Repr

/-- Zero-based index for `ObjectionTag`. -/
def objIndex : ObjectionTag → Nat
  | .obj1 => 0
  | .obj2 => 1
  | .obj3 => 2
  | .obj4 => 3
  | .obj5 => 4
  | .obj6 => 5

/-- Zero-based index for `SedContraTag`. -/
def scIndex : SedContraTag → Nat
  | .sc1 => 0
  | .sc2 => 1

/-- Zero-based index for `ReplyTag`. -/
def resIndex : ReplyTag → Nat
  | .res1 => 0
  | .res2 => 1
  | .res3 => 2
  | .res4 => 3
  | .res5 => 4
  | .res6 => 5

/-- Temporal/modal status classifying `Ω₀` entities (using `petrusViator` as present, `paulusViator` as future contingent, `personId = 3` as unactualized possible). -/
def witnessStatusTemporalis : EntitasUniversi → StatusTemporalis
  | .deusActusPurus                  => .praesens
  | .angelusMichael                  => .praesens
  | .homo s                          =>
      if s.personId = 1 then .praesens
      else if s.personId = 2 then .futurum
      else .merePossibile
  | .panisSubstantia                 => .praeteritum
  | .corpusNaturaleLapideum          => .praeteritum
  | .animalIrrationaleBrutum         => .praesens
  | .albedoInhaerens                 => .praesens
  | .habitusQualitasInhaerens        => .praesens
  | .speciesEucharisticaSineSubiecto => .praesens

/-- Non-being privation marker (`personId = 99`) witnessing `Core_I_q14_a10` without tagging `petrusViator` or `paulusViator`. -/
def witnessEstMalum : EntitasUniversi → Prop
  | .homo s => s.personId = 99
  | _       => False

/-- Unactualized merely possible human witness grounded on `paulusViator`'s record shape. -/
def possibilisHomo : EntitasUniversi :=
  .homo { paulusViator with personId := 3 }

/-- Privation-bearing witness for `I.q14.a10`. -/
def malumPrivatio : EntitasUniversi :=
  .homo { paulusViator with personId := 99 }

/-- Modal order separating suppositional necessity from absolute necessity (`IP-0142`). -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-! ## Canonical Witness State -/

/-- Canonical `I_Q13_Q14_DeDeoUnoState` grounded in `Ω₀`, `omega0Ontologia`, `petrusViator`, and `paulusViator`. -/
def witnessState : I_Q13_Q14_DeDeoUnoState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := witnessOrdoModalis
  deus := .deusActusPurus
  Nomen := NomenDei
  Conceptus := ConceptusDei
  Enuntiabile := EnuntiabileDei
  Tempus := TempusMundo
  essentiaDei := ⟨.deusActusPurus⟩
  esseDei := ⟨.deusActusPurus⟩
  naturaDivina := ⟨.deusActusPurus⟩
  suppositumDei := ⟨.deusActusPurus⟩
  distinctioDeus :=
    { idemRe := fun _ _ => True
      differensRatione := fun c1 c2 => c1 ≠ c2 }
  nomenDeus := .deus
  nomenQuiEst := .quiEst
  hasObjection := fun a o => objIndex o < (disputatioOf a).objectionCount
  hasSedContra := fun a s => scIndex s < (disputatioOf a).sedContraCount
  hasReply := fun a r => resIndex r < (disputatioOf a).replyCount
  replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  nominabilisANobis :=
    { simpliciter := fun x => x ≠ .deusActusPurus
      secundumQuid := fun r x => x = .deusActusPurus ∧ r = .quoadNos }
  nomenNominat := fun _ x => x = .deusActusPurus
  nominatExCreaturis := fun _ x => x = .deusActusPurus
  comprehenditEssentiam := fun _ x => x ≠ .deusActusPurus
  resSignificata := fun _ x => x = .deusActusPurus
  estPerfectioPura := fun n =>
    n = .bonus ∨ n = .sapiens ∨ n = .deus ∨ n = .quiEst
  significatSubstantialiter := fun n x =>
    x = .deusActusPurus ∧ (n = .bonus ∨ n = .sapiens ∨ n = .deus ∨ n = .quiEst)
  estTantumCausale := fun n => n = .creator
  estTantumNegativum := fun n => n = .nonCorporeus
  repraesentatAdaequate := fun _ x => x ≠ .deusActusPurus
  modusSignificandi := fun n m =>
    match n, m with
    | .bonus, .substantivus        => True
    | .bonus, .proprius            => True
    | .sapiens, .substantivus      => True
    | .sapiens, .proprius          => True
    | .deus, .substantivus         => True
    | .deus, .proprius             => True
    | .quiEst, .substantivus       => True
    | .quiEst, .proprius           => True
    | .leo, .metaphoricus          => True
    | .creator, .relativus         => True
    | .nonCorporeus, .negativus    => True
    | _, _                         => False
  includitImperfectionem := fun n => n = .leo
  praedicaturProprie :=
    { simpliciter := fun p => p.2 ≠ .deusActusPurus
      secundumQuid := fun r p =>
        p.2 = .deusActusPurus ∧ r = .resSignificata ∧ p.1 ≠ .leo }
  diciturProprie := fun n x =>
    x = .deusActusPurus ∧ (n = .bonus ∨ n = .sapiens ∨ n = .deus ∨ n = .quiEst)
  diciturMetaphorice := fun n x => n = .leo ∧ x = .deusActusPurus
  conceptusNominis := fun n =>
    match n with
    | .bonus        => .ratioBonitatis
    | .sapiens      => .ratioSapientiae
    | .leo          => .ratioLeonis
    | .creator      => .ratioCreatoris
    | .nonCorporeus => .ratioNonCorporei
    | .deus         => .ratioDeitatis
    | .quiEst       => .ratioIpsumEsse
  ratioNominis := fun n =>
    match n with
    | .bonus        => ⟨"bonitas"⟩
    | .sapiens      => ⟨"sapientia"⟩
    | .leo          => ⟨"leo"⟩
    | .creator      => ⟨"creator"⟩
    | .nonCorporeus => ⟨"nonCorporeus"⟩
    | .deus         => ⟨"deus"⟩
    | .quiEst       => ⟨"quiEst"⟩
  synonyma := fun n1 n2 => n1 = n2
  estCreatura := fun x => x ≠ .deusActusPurus ∧ ¬ witnessEstMalum x
  analogiaNominis := fun n =>
    match n with
    | .leo => .analogiaProportionalitatis
    | _    => .analogiaAttributionis
  ordoAdUnum := fun n c g =>
    (n = .bonus ∨ n = .sapiens ∨ n = .deus ∨ n = .quiEst) ∧
    c ≠ .deusActusPurus ∧ g = .deusActusPurus
  praedicaturPerPriusDe := fun r n x =>
    (r = .resSignificata ∧
      ((n ≠ .leo ∧ x = .deusActusPurus) ∨ (n = .leo ∧ x ≠ .deusActusPurus))) ∨
    (r = .impositioNominis ∧ n ≠ .leo ∧ x ≠ .deusActusPurus)
  implicatRelationemCreatura := fun n c => n = .creator ∧ c = .homo petrusViator
  diciturExTempore := fun n t => n = .creator ∧ t = .nunc
  relatioRealisIn := fun x y => x ≠ .deusActusPurus ∧ y = .deusActusPurus
  relatioRationisIn := fun x y => x = .deusActusPurus ∧ y ≠ .deusActusPurus
  mutaturIn := fun x _ => x ≠ .deusActusPurus
  imponiturAbOperatione := fun n => n = .deus
  significatNaturam := fun n nat => n = .deus ∧ nat = ⟨.deusActusPurus⟩
  naturaEstIncommunicabilis := fun nat => nat.principium = .deusActusPurus
  communicabile :=
    { simpliciter := fun n => n ≠ .deus
      secundumQuid := fun r n => n = .deus ∧ (r = .similitudo ∨ r = .opinio) }
  ratioDeusInclusaIn := fun _ => True
  analogiaAcceptioDeus := fun _ => .analogiaAttributionis
  significatIpsumEsse := fun n => n = .quiEst
  determinatModumEssendi := fun n => n ≠ .quiEst
  universaleIndeterminatum := fun n => n = .quiEst
  consignificatPraesens := fun n => n = .quiEst
  maximePropriumNomenDei := fun n => n = .quiEst
  propositioAffirmativa := fun _ => True
  estDeDeo := fun _ => True
  subiectumSupponit := fun _ s => s = ⟨.deusActusPurus⟩
  praedicatumEnuntiabilis := fun e n =>
    match e with
    | .deusEstBonus   => n = .bonus
    | .deusEstSapiens => n = .sapiens
  veraDeDeo := fun _ => True
  compositioInIntellectu := fun _ => True
  compositioInRe := fun _ => False
  immaterialis := fun x =>
    match x with
    | .deusActusPurus | .angelusMichael => True
    | _ => False
  scientiaStatus :=
    { simpliciter := fun x => x = .deusActusPurus
      secundumQuid := fun _ _ => True }
  inGraduPerfectissimo := fun x => x = .deusActusPurus
  intelligit := fun g _ => g = .deusActusPurus
  intellectus := fun _ => .intellectusDivinus
  cognitioMediumDei := ⟨.deusActusPurus, .intellectusDivinus⟩
  virtusCognoscitivaInfinita := fun x => x = .deusActusPurus
  virtusCognoscendiAdaequat := fun g y => g = .deusActusPurus ∧ y = .deusActusPurus
  comprehendit := fun g _ => g = .deusActusPurus
  intelligereUtEns := fun x => x
  estActusImmanens := fun x => x = .deusActusPurus
  intelligereEstSubstantia := fun x => x = .deusActusPurus
  potentiaActiva := fun g x => g = .deusActusPurus ∧ x ≠ .deusActusPurus
  ratioPropriaIn := fun x g => g = .deusActusPurus ∧ x ≠ .deusActusPurus
  cognitioPropria := fun g x => g = .deusActusPurus ∧ x ≠ .deusActusPurus
  scientiaDiscursiva := fun x => x ≠ .deusActusPurus
  perMotumSuccessivum := fun x => x ≠ .deusActusPurus
  cognoscitSimulInUno := fun x => x = .deusActusPurus
  voluntasConiuncta := fun x => x = .deusActusPurus
  causaRerumPerScientiam := fun g x => g = .deusActusPurus ∧ x ≠ .deusActusPurus
  statusTemporalis := witnessStatusTemporalis
  existitInActu := fun x => witnessStatusTemporalis x = .praesens
  possibileInPotentiaDei := fun x => x ≠ .deusActusPurus
  scientiaVisionis := fun g x =>
    g = .deusActusPurus ∧ witnessStatusTemporalis x ≠ .merePossibile
  scientiaSimplicisIntell := fun g x =>
    g = .deusActusPurus ∧ witnessStatusTemporalis x = .merePossibile
  scientiaApprobationis := fun g x => g = .deusActusPurus ∧ ¬ witnessEstMalum x
  estMalum := witnessEstMalum
  estPrivatioBoni := witnessEstMalum
  habetPropriamRationemInDeo := fun x => ¬ witnessEstMalum x
  bonumOppositum := fun b m => b = .homo petrusViator ∧ witnessEstMalum m
  scitPerOppositum := fun g m => g = .deusActusPurus ∧ witnessEstMalum m
  estSingulare := fun x => x ≠ .deusActusPurus ∧ ¬ witnessEstMalum x
  scitSingulariter := fun g x => g = .deusActusPurus ∧ x ≠ .deusActusPurus
  estInfinitumMultitudine := fun x => witnessStatusTemporalis x = .merePossibile
  scitInfinita := fun x => x = .deusActusPurus
  futurumContingens := fun x => witnessStatusTemporalis x = .futurum
  praesensInAeternitate := fun _ g => g = .deusActusPurus
  scitInfallibiliter := fun g _ => g = .deusActusPurus
  eventus := fun x => witnessStatusTemporalis x = .futurum
  contingens := fun p => p
  scitEnuntiabile := fun g _ => g = .deusActusPurus
  componendoEtDividendo := fun x => x ≠ .deusActusPurus
  scientiaVariabilis :=
    { simpliciter := fun _ => False
      secundumQuid := fun r g => g = .deusActusPurus ∧ r = .resScita }
  resScitaMutabilis := fun x _ => x = .homo petrusViator
  scientiaSpeculativa :=
    { simpliciter := fun x => x = .deusActusPurus
      secundumQuid := fun _ x => x = .deusActusPurus }
  scientiaPractica :=
    { simpliciter := fun _ => False
      secundumQuid := fun r x => x = .deusActusPurus ∧ r = .ordoAdOpus }
  habetScientiamGenus := fun g x gs =>
    g = .deusActusPurus ∧
    match gs with
    | .speculativa       => True
    | .practicaActualis  =>
        x ≠ .deusActusPurus ∧ ¬ witnessEstMalum x ∧
        witnessStatusTemporalis x ≠ .merePossibile
    | .practicaVirtualis =>
        x ≠ .deusActusPurus ∧ ¬ witnessEstMalum x ∧
        witnessStatusTemporalis x = .merePossibile
  estFaciendumABeo := fun g x =>
    g = .deusActusPurus ∧ (x ≠ .deusActusPurus ∧ ¬ witnessEstMalum x) ∧
    witnessStatusTemporalis x ≠ .merePossibile
  potestFieriABeo := fun g x =>
    g = .deusActusPurus ∧ (x ≠ .deusActusPurus ∧ ¬ witnessEstMalum x)
  numquamFiet := fun x => witnessStatusTemporalis x = .merePossibile

/-! ## Non-Triviality Witnesses (`|D| > 1`) -/

/--
@non_trivial_witness
`witnessUniverse` equals `Ω₀`, whose domain contains distinct rational agents (`petrusViator ≠ paulusViator`), distinct entities across `GradusEntis`, and distinct divine names and concepts (`bonus ≠ sapiens`, `ratioBonitatis ≠ ratioSapientiae`).
-/
theorem witness_non_trivial_agents : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

theorem witness_non_trivial_domain :
    (EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator) ∧
    (EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator) ∧
    (NomenDei.bonus ≠ NomenDei.sapiens) ∧
    (ConceptusDei.ratioBonitatis ≠ ConceptusDei.ratioSapientiae) ∧
    witnessState.futurumContingens (.homo paulusViator) ∧
    witnessState.numquamFiet possibilisHomo ∧
    witnessState.estMalum malumPrivatio := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · decide
  · decide
  · decide
  · decide
  · simp [witnessState, witnessStatusTemporalis, paulusViator]
  · simp [witnessState, witnessStatusTemporalis, possibilisHomo, paulusViator]
  · simp [witnessState, witnessEstMalum, malumPrivatio, paulusViator]

/-! ## Proof that `witnessState` Satisfies `RespondeoBody` -/

private def disputatioGlobalOk (a : ArticulusCluster) (o : ObjectionTag) : Bool :=
  !(decide (objIndex o < (disputatioOf a).objectionCount)) ||
  (disputatioOf a).replyMappings.any (fun e =>
    decide (resIndex e.1 < (disputatioOf a).replyCount) && (e.2.1 == .obj o)) ||
  (disputatioOf a).directRespObjs.any (fun o' => o' == o)

private theorem disputatioGlobalOk_sound (a : ArticulusCluster) (o : ObjectionTag)
    (hok : disputatioGlobalOk a o = true)
    (ho : objIndex o < (disputatioOf a).objectionCount) :
    (∃ r m, resIndex r < (disputatioOf a).replyCount ∧
      (r, DisputatioTarget.obj o, m) ∈ (disputatioOf a).replyMappings) ∨
    o ∈ (disputatioOf a).directRespObjs := by
  simp only [disputatioGlobalOk, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_false_iff_not, List.any_eq_true, Bool.and_eq_true,
    decide_eq_true_eq, beq_iff_eq] at hok
  rcases hok with (hNot | ⟨⟨r, t, m⟩, hMem, hLt, hEq⟩) | ⟨o', hMem, hEq⟩
  · exact absurd ho hNot
  · subst hEq; exact Or.inl ⟨r, m, hLt, hMem⟩
  · subst hEq; exact Or.inr hMem

private theorem disputatioGlobal_holds : DisputatioGlobal witnessState := by
  refine ⟨?_, fun _ _ _ _ h => h⟩
  intro a o ho
  have hok : disputatioGlobalOk a o = true := by
    cases a <;> cases o <;> rfl
  exact disputatioGlobalOk_sound a o hok ho

private theorem disputatioWellFormed_holds : DisputatioWellFormed witnessState := by
  refine ⟨disputatioGlobal_holds, ?_⟩
  simp [Disp_I_q13_a1, Disp_I_q13_a2, Disp_I_q13_a3, Disp_I_q13_a4,
    Disp_I_q13_a5, Disp_I_q13_a6, Disp_I_q13_a7, Disp_I_q13_a8,
    Disp_I_q13_a9, Disp_I_q13_a10, Disp_I_q13_a11, Disp_I_q13_a12,
    Disp_I_q14_a1, Disp_I_q14_a2, Disp_I_q14_a3, Disp_I_q14_a4,
    Disp_I_q14_a5, Disp_I_q14_a6, Disp_I_q14_a7, Disp_I_q14_a8,
    Disp_I_q14_a9, Disp_I_q14_a10, Disp_I_q14_a11, Disp_I_q14_a12,
    Disp_I_q14_a13, Disp_I_q14_a14, Disp_I_q14_a15, Disp_I_q14_a16,
    witnessState, disputatioOf, objIndex, scIndex, resIndex]

private theorem coreQ13_holds : CoreQ13_DeNominibusDei witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- Core_I_q13_a1
    refine ⟨?_, ⟨rfl, rfl⟩, ⟨.bonus, rfl, rfl⟩, ?_⟩
    · simp [witnessState]
    · intro _ _ h; exact h rfl
  · -- Core_I_q13_a2
    refine ⟨⟨.bonus, ?_⟩, ?_⟩
    · simp [witnessState]
    · intro n hn
      cases n <;> simp [witnessState] at hn ⊢
  · -- Core_I_q13_a3
    refine ⟨⟨.bonus, ?_⟩, ?_⟩
    · simp [witnessState]
    · intro n hn
      cases n <;> simp [witnessState] at hn ⊢
  · -- Core_I_q13_a4
    refine ⟨.bonus, .sapiens, ?_⟩
    simp [witnessState]
  · -- Core_I_q13_a5
    refine ⟨?_, ⟨.bonus, .homo petrusViator, ?_⟩⟩
    · intro n _ _ _
      cases n <;> simp [witnessState]
    · simp [witnessState, omega0Ontologia, gradusOf, witnessEstMalum, petrusViator]
  · -- Core_I_q13_a6
    refine ⟨?_, ⟨.leo, .homo petrusViator, ?_⟩⟩
    · intro n c _ hc hNotMet
      have hNotLeo : n ≠ .leo := fun h => hNotMet ⟨h, rfl⟩
      exact ⟨Or.inl ⟨rfl, Or.inl ⟨hNotLeo, rfl⟩⟩, Or.inr ⟨rfl, hNotLeo, hc.1⟩⟩
    · simp [witnessState, witnessEstMalum, petrusViator]
  · -- Core_I_q13_a7
    refine ⟨.creator, .homo petrusViator, .nunc, ?_⟩
    simp [witnessState, omega0Ontologia, gradusOf, witnessEstMalum, petrusViator]
  · -- Core_I_q13_a8
    simp [Core_I_q13_a8, witnessState]
  · -- Core_I_q13_a9
    simp [Core_I_q13_a9, witnessState]
  · -- Core_I_q13_a10
    refine ⟨trivial, trivial, trivial, ?_, rfl, rfl⟩
    intro _
    exact Or.inl rfl
  · -- Core_I_q13_a11
    simp [Core_I_q13_a11, witnessState, omega0Ontologia, gradusOf]
  · -- Core_I_q13_a12
    refine ⟨.deusEstBonus, .bonus, ?_⟩
    simp [witnessState]

private theorem coreQ14_holds : CoreQ14_DeScientiaDei witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- Core_I_q14_a1
    simp [Core_I_q14_a1, witnessState, omega0Ontologia, gradusOf]
  · -- Core_I_q14_a2
    simp [Core_I_q14_a2, witnessState]
  · -- Core_I_q14_a3
    simp [Core_I_q14_a3, witnessState]
  · -- Core_I_q14_a4
    simp [Core_I_q14_a4, witnessState, omega0Ontologia, gradusOf]
  · -- Core_I_q14_a5
    intro x hx _
    exact ⟨⟨rfl, hx.1⟩, rfl⟩
  · -- Core_I_q14_a6
    intro x hx _
    exact ⟨⟨rfl, hx.1⟩, ⟨rfl, hx.1⟩⟩
  · -- Core_I_q14_a7
    simp [Core_I_q14_a7, witnessState]
  · -- Core_I_q14_a8
    refine ⟨rfl, ?_⟩
    intro x hx _
    exact ⟨rfl, hx.1⟩
  · -- Core_I_q14_a9
    refine ⟨?_, ?_⟩
    · intro x _ _
      by_cases hMP : witnessStatusTemporalis x = .merePossibile
      · exact ⟨Or.inr ⟨rfl, hMP⟩, rfl⟩
      · exact ⟨Or.inl ⟨rfl, hMP⟩, rfl⟩
    · intro x
      refine ⟨?_, ?_⟩
      · intro hStat
        refine ⟨rfl, ?_⟩
        intro hMP
        dsimp [witnessState] at hStat
        rcases hStat with h | h | h <;> rw [h] at hMP <;> cases hMP
      · intro hMP
        exact ⟨⟨rfl, hMP⟩, fun h => h.2 hMP⟩
  · -- Core_I_q14_a10
    intro m hm
    refine ⟨hm, fun h => h hm, .homo petrusViator, ⟨rfl, hm⟩, rfl, ⟨rfl, hm⟩, fun h => h.2 hm⟩
  · -- Core_I_q14_a11
    intro s hs
    exact ⟨⟨rfl, hs.1⟩, ⟨rfl, hs.1⟩, ⟨rfl, hs.1⟩⟩
  · -- Core_I_q14_a12
    refine ⟨rfl, by simp [witnessState], ?_⟩
    intro x hx
    exact ⟨rfl, hx⟩
  · -- Core_I_q14_a13
    intro x hx
    exact ⟨rfl, rfl, rfl, hx, id, hx⟩
  · -- Core_I_q14_a14
    refine ⟨fun _ => rfl, by simp [witnessState]⟩
  · -- Core_I_q14_a15
    refine ⟨id, ?_, ?_, .homo petrusViator, .nunc, rfl⟩
    · simp [witnessState]
    · simp [witnessState]
  · -- Core_I_q14_a16
    refine ⟨rfl, id, ⟨rfl, rfl⟩, ⟨⟨rfl, trivial⟩, ?_, ?_⟩, ?_, ?_⟩
    · simp [witnessState]
    · simp [witnessState]
    · intro x hx
      exact ⟨⟨rfl, trivial⟩, ⟨rfl, hx.2.1.1, hx.2.1.2, hx.2.2⟩⟩
    · intro x hx hNF
      exact ⟨⟨rfl, trivial⟩, ⟨rfl, hx.2.1, hx.2.2, hNF⟩, fun h => h.2.2.2 hNF⟩

/-- Main satisfiability theorem: `witnessState` satisfies `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody witnessState :=
  ⟨defaultIP_conjunction, disputatioWellFormed_holds, coreQ13_holds, coreQ14_holds⟩

end FormalSumma.Models.I_Q13_Q14_DeDeoUnoModel
