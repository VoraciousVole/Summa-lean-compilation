import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q44_Q48_DeCreatio

/-!
@provenance st_id="I.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "Substantia", "Accidens", "PerAccidens", "Essentia", "CausaExemplaris", "Determinatio", "Natura", "Motus", "Simpliciter", "SecundumQuid", "Ratio", "MateriaPrima"]
@english_summary "Canonical non-vacuous model witness for ST I, qq. 44-48 (I_Q44_Q48_DeCreatio) grounded in Ω₀, petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody witnessState without axioms or sorry."
-/

namespace FormalSumma.Models.I_Q44_Q48_DeCreatioModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q44_Q48_DeCreatio
open FormalSumma.Adjudicated.I_Q44_Q48_DeCreatio

/-- Canonical Thomistic universe witness bound directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Proof that the model witness universe is identically `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Domain of the creation-and-evil model extending `EntitasUniversi` (from `Ω₀`) with the unique
    created world (`mundusUnus`) and the two rational-creature privations (`privatioCulpa`,
    `privatioPoena`), keeping positive entities distinct from privations of due good. -/
inductive DeCreatioEntity where
  | entitas (e : EntitasUniversi)
  | mundusUnus
  | privatioCulpa
  | privatioPoena
  deriving DecidableEq, Repr

/-- Ontological grade assignment delegating every `EntitasUniversi` value directly to `omega0Ontologia`. -/
def witnessGradus : DeCreatioEntity → GradusEntis
  | .entitas e     => omega0Ontologia.gradus e
  | .mundusUnus    => GradusEntis.substantiaCorporeaBruta
  | .privatioCulpa => GradusEntis.accidensInhaerens
  | .privatioPoena => GradusEntis.accidensInhaerens

/-- Canonical `OntologiaPrima` over `DeCreatioEntity` grounded directly in `omega0Ontologia`. -/
def witnessOntologia : OntologiaPrima DeCreatioEntity where
  gradus := witnessGradus
  esseIdemCumEssentia := fun
    | .entitas e => omega0Ontologia.esseIdemCumEssentia e
    | _          => False
  habetPotentiamPass := fun
    | .entitas e => omega0Ontologia.habetPotentiamPass e
    | _          => True
  materiaPrima := fun
    | .entitas e => omega0Ontologia.materiaPrima e
    | _          => False
  formaSubstantialis := fun
    | .entitas e => omega0Ontologia.formaSubstantialis e
    | _          => False
  aptitudoAdSubiectum := fun
    | .entitas e     => omega0Ontologia.aptitudoAdSubiectum e
    | .mundusUnus    => False
    | .privatioCulpa => True
    | .privatioPoena => True
  inhaerentiaActualis := fun
    | .entitas e     => omega0Ontologia.inhaerentiaActualis e
    | .mundusUnus    => False
    | .privatioCulpa => True
    | .privatioPoena => True
  actusPurus_simplicitas := by
    intro x hx
    cases x with
    | entitas e =>
      exact omega0Ontologia.actusPurus_simplicitas e hx
    | mundusUnus =>
      cases hx
    | privatioCulpa =>
      cases hx
    | privatioPoena =>
      cases hx
  accidens_aptitudo := by
    intro x hx
    cases x with
    | entitas e =>
      exact omega0Ontologia.accidens_aptitudo e hx
    | mundusUnus =>
      rcases hx with h | h <;> cases h
    | privatioCulpa =>
      trivial
    | privatioPoena =>
      trivial
  inhaerens_actualis := by
    intro x hx
    cases x with
    | entitas e =>
      exact omega0Ontologia.inhaerens_actualis e hx
    | mundusUnus =>
      cases hx
    | privatioCulpa =>
      trivial
    | privatioPoena =>
      trivial
  species_sine_subiecto := by
    intro x hx
    cases x with
    | entitas e =>
      exact omega0Ontologia.species_sine_subiecto e hx
    | mundusUnus =>
      cases hx
    | privatioCulpa =>
      cases hx
    | privatioPoena =>
      cases hx

/-- Modal order separating fittingness and possibility from absolute necessity. -/
def witnessModalitas : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Trinitarian system grounded in `.entitas .deusActusPurus` as the single divine essence. -/
def witnessTrinitas : SystemaTrinitarium DeCreatioEntity where
  essentiaUnica    := .entitas .deusActusPurus
  essentiaPersonae := fun _ => .entitas .deusActusPurus
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva
    | .pater          => .paternitas
    | .filius         => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := by
    intro p q hne
    cases p <;> cases q <;> simp_all

/-- Real identity with conceptual distinction for divine exemplar ideas (`idem re, differens ratione`). -/
def witnessDistEssentiaIdea : DistinctioReEtRatione DeCreatioEntity where
  idemRe          := fun a b => a = .entitas .deusActusPurus ∧ b = .entitas .deusActusPurus
  differensRatione := fun a b => a = .entitas .deusActusPurus ∧ b = .entitas .deusActusPurus

/-- Positive beings in the model universe (excluding pure privations of due good). -/
def isEnsWitness : DeCreatioEntity → Prop
  | .entitas _     => True
  | .mundusUnus    => True
  | .privatioCulpa => False
  | .privatioPoena => False

/-- Created beings in the model universe (all positive beings other than God). -/
def isCreatumWitness : DeCreatioEntity → Prop
  | .entitas .deusActusPurus => False
  | .entitas _               => True
  | .mundusUnus              => True
  | .privatioCulpa           => False
  | .privatioPoena           => False

/-- Subsisting entities (`deus`, `angelus`, `homo`, `panis`, and `mundusUnus`). -/
def isSubsistensWitness : DeCreatioEntity → Prop
  | .entitas .deusActusPurus  => True
  | .entitas .angelusMichael  => True
  | .entitas (.homo _)        => True
  | .entitas .panisSubstantia => True
  | .mundusUnus               => True
  | _                         => False

/-- Hierarchy of formal perfection grades distinguishing creatures (`I.q47.a2`). -/
def gradusPerfectionisWitness : DeCreatioEntity → Nat
  | .entitas .deusActusPurus                  => 100
  | .entitas .angelusMichael                  => 80
  | .entitas (.homo _)                        => 60
  | .mundusUnus                               => 50
  | .entitas .panisSubstantia                 => 30
  | .entitas .animalIrrationaleBrutum         => 35
  | .entitas .corpusNaturaleLapideum          => 25
  | .entitas .speciesEucharisticaSineSubiecto => 20
  | .entitas .habitusQualitasInhaerens        => 15
  | .entitas .albedoInhaerens                 => 10
  | .privatioCulpa                            => 0
  | .privatioPoena                            => 0

/-- Evil predicate satisfied strictly by the privations `privatioCulpa` (in `paulusViator`, lacking
    sanctifying grace in `Ω₀`) and `privatioPoena` (in `petrusViator`). -/
def isMalumWitness : DeCreatioEntity → Prop
  | .privatioCulpa => True
  | .privatioPoena => True
  | _              => False

/-- Qualification distinguishing `culpa` (*simpliciter*) from `poena` (*secundum quid*). -/
def witnessQualificatioMali : QualifiedPred DeCreatioEntity RespectusMali where
  simpliciter  := fun x => x = .privatioCulpa
  secundumQuid := fun r x => r = .secundumPartem ∧ x = .privatioPoena

/-- Canonical proposition expressing that the created world began to be (`I.q46.a2`). -/
def mundusIncepitWitness : Prop :=
  ∃ x : DeCreatioEntity, x = .mundusUnus

/--
@non_trivial_witness
@provenance st_id="I.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "CausaExemplaris", "MateriaPrima", "Simpliciter", "SecundumQuid"]
@english_summary "Concrete witness state instantiating I_Q44_Q48_DeCreatioState over Ω₀ (containing distinct rational agents petrusViator ≠ paulusViator, omega0Ontologia, defaultIP, non-bijective I.q46.a1 disputatio graph, distinct positive grades of perfection, and distinct culpa/poena privations)."
-/
def witnessState : I_Q44_Q48_DeCreatioState where
  ip := defaultIP

  U                := DeCreatioEntity
  ontologia        := witnessOntologia
  modalitas        := witnessModalitas
  trinitas         := witnessTrinitas
  distEssentiaIdea := witnessDistEssentiaIdea
  analogiaCreatio  := AnalogiaEntis.analogiaAttributionis
  deus             := .entitas .deusActusPurus
  esseDei          := ⟨.entitas .deusActusPurus⟩
  essentiaDei      := ⟨.entitas .deusActusPurus⟩
  naturaDei        := ⟨.entitas .deusActusPurus⟩

  hasDisputatioEdge           := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode           := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts            := fun a =>
    ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_q46_a1              := disputatio_I_q46_a1
  target_q46_a1               := disputatioTarget_I_q46_a1
  modus_q46_a1                := disputatioModus_I_q46_a1
  directResp_q46_a1_satisfies := fun o => o = directResp_I_q46_a1
  resRebuttal_q46_a1          := fun _ => True
  sc_q46_a1                   := True
  res_q46_a1                  := True

  estEns                := isEnsWitness
  essePerEssentiam      := fun x => x = .entitas .deusActusPurus
  essePerParticip       := isCreatumWitness
  causaEfficiens        := fun c x m =>
    c = .entitas .deusActusPurus ∧ isCreatumWitness x ∧ m = CausalitasModus.perSe
  causaUniversalisEntis := fun x => x = .entitas .deusActusPurus
  estCreatum            := isCreatumWitness
  causaExemplaris       := fun e x =>
    e = .entitas .deusActusPurus ∧ isCreatumWitness x
  ideaDivina            := fun _ => .entitas .deusActusPurus
  bonitas               := fun x => x = .entitas .deusActusPurus ∨ isCreatumWitness x
  agitPropterFinem      := isEnsWitness
  intenditAcquirendum   := fun _ => False
  intenditCommunicare   := fun x => x = .entitas .deusActusPurus
  causaFinalis          := fun f x => f = .entitas .deusActusPurus ∧ isEnsWitness x

  estCreatio              := fun c x => c = .entitas .deusActusPurus ∧ isCreatumWitness x
  creareExNihilo          := fun c x => c = .entitas .deusActusPurus ∧ isCreatumWitness x
  emanatioTotiusEntis     := fun c x => c = .entitas .deusActusPurus ∧ isCreatumWitness x
  praesupponitSubiectum   := fun _ _ => False
  potestCreare            := fun x => x = .entitas .deusActusPurus
  estMotus                := fun _ => False
  estMutatio              := fun _ => False
  relatioRealisInCreatura := fun x c => isCreatumWitness x ∧ c = .entitas .deusActusPurus
  relatioRationisInDeo    := fun c x => c = .entitas .deusActusPurus ∧ isCreatumWitness x
  creariProprie           := fun x => x = .mundusUnus
  concreari               := fun x => x ≠ .entitas .deusActusPurus ∧ x ≠ .mundusUnus
  estSubsistens           := isSubsistensWitness
  potentiaInfinita        := fun x => x = .entitas .deusActusPurus
  creareInstrumentale     := fun _ => False
  creatioTotiTrinitati    := witnessUniverse.eucharistia = true
  creatioPerPersonam      := fun _ x => isCreatumWitness x
  propriumPersonae        := fun _ => False
  repraesentatVestigium   := fun x _ _ => isCreatumWitness x
  habetImaginem           := fun
    | .entitas .angelusMichael => True
    | .entitas (.homo _)       => True
    | _                        => False
  modusFactionis          := fun
    | .entitas .panisSubstantia => .opusArtisVelVoluntatis
    | .entitas .albedoInhaerens => .opusNaturae
    | _                         => .creatioExNihilo
  admisceturCreatio       := fun _ => False
  educitFormamExMateria   := fun
    | .entitas .panisSubstantia => True
    | .entitas .albedoInhaerens => True
    | _                         => False

  estAeternum              := fun x => x = .entitas .deusActusPurus
  semperFuit               := fun x => x = .entitas .deusActusPurus
  mundusIncepit            := mundusIncepitWitness
  articulusFidei           := fun p => p = mundusIncepitWitness
  demonstrabileNecessarium := fun _ => False
  demonstrabileImpossibile := fun _ => False
  inPrincipio              := fun _ x => isCreatumWitness x
  creatioInInstanti        := isCreatumWitness
  tempusConcreatum         := isCreatumWitness
  praeceditTempore         := fun _ _ => False

  multitudoEtDistinctio  := fun x y => isCreatumWitness x ∧ isCreatumWitness y ∧ x ≠ y
  inaequalitasFormalis   := fun x y =>
    isCreatumWitness x ∧ isCreatumWitness y ∧
      gradusPerfectionisWitness x ≠ gradusPerfectionisWitness y
  exIntentioneDivina     := fun p => p
  exCasu                 := fun _ => False
  adPerfectionemUniversi := fun p => p
  gradusPerfectionis     := gradusPerfectionisWitness
  estMundus              := fun x => x = .mundusUnus
  unusMundusDeFacto      := witnessUniverse.dimensioSust = true
  ordinaturAdUnumFinem   := fun x => x = .mundusUnus
  ordoAdUnum             := fun x y => isCreatumWitness x ∧ isCreatumWitness y

  estMalum                  := isMalumWitness
  estBonum                  := isEnsWitness
  estNaturaPositiva         := isEnsWitness
  negatioPura               := fun _ => False
  estPrivatioBoniDebiti     := fun e b =>
    (e = .privatioCulpa ∧ b = .entitas (.homo paulusViator)) ∨
    (e = .privatioPoena ∧ b = .entitas (.homo petrusViator))
  inveniturInRebus          := isMalumWitness
  deusPermittitPropterBonum := isMalumWitness
  estInSePerSe              := isEnsWitness
  subiectumMali             := fun e s =>
    (e = .privatioCulpa ∧ s = .entitas (.homo paulusViator)) ∨
    (e = .privatioPoena ∧ s = .entitas (.homo petrusViator))
  estInPotentiaAdBonum      := fun
    | .entitas (.homo _)        => True
    | .entitas .panisSubstantia => True
    | _                         => False
  corrumpitBonum            := fun e s g =>
    ((e = .privatioCulpa ∧ s = .entitas (.homo paulusViator)) ∨
     (e = .privatioPoena ∧ s = .entitas (.homo petrusViator))) ∧
    g = .bonumOppositumPrivatum
  estCreaturaRationalis     := fun
    | .entitas .angelusMichael => True
    | .entitas (.homo _)       => True
    | _                        => False
  speciesMali               := fun e sp =>
    (e = .privatioCulpa ∧ sp = .culpa) ∨
    (e = .privatioPoena ∧ sp = .poena)
  qualificatioMali          := witnessQualificatioMali
  opponiturBonoIncreato     := fun x => x = .privatioCulpa
  opponiturBonoCreato       := fun x => x = .privatioPoena
  ratioMaliMaior            := fun c p => c = .privatioCulpa ∧ p = .privatioPoena
  ratioMali                 := fun
    | .privatioCulpa => 2
    | .privatioPoena => 1
    | _              => 0

/-- Complete satisfaction proof establishing `RespondeoBody witnessState`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- ImplicitPremisesActive
    exact defaultIP_all_hold
  · -- DisputatioWellFormed
    refine ⟨fun _ => rfl, fun _ _ => Iff.rfl, fun _ _ => Iff.rfl,
      rfl, rfl, rfl, rfl, fun h => h, ?_⟩
    intro r _
    cases r <;> decide
  · -- CoreQ44_Causatio
    refine ⟨rfl, rfl, ?_, rfl, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, rfl, ?_⟩
    · intro x hEns hNe
      cases x with
      | entitas e =>
        cases e with
        | deusActusPurus => exact (hNe rfl).elim
        | angelusMichael => exact ⟨trivial, (fun h => by cases h), ⟨rfl, trivial, rfl⟩⟩
        | homo s => exact ⟨trivial, (fun h => by cases h), ⟨rfl, trivial, rfl⟩⟩
        | panisSubstantia => exact ⟨trivial, (fun h => by cases h), ⟨rfl, trivial, rfl⟩⟩
        | corpusNaturaleLapideum => exact ⟨trivial, (fun h => by cases h), ⟨rfl, trivial, rfl⟩⟩
        | animalIrrationaleBrutum => exact ⟨trivial, (fun h => by cases h), ⟨rfl, trivial, rfl⟩⟩
        | albedoInhaerens => exact ⟨trivial, (fun h => by cases h), ⟨rfl, trivial, rfl⟩⟩
        | habitusQualitasInhaerens => exact ⟨trivial, (fun h => by cases h), ⟨rfl, trivial, rfl⟩⟩
        | speciesEucharisticaSineSubiecto => exact ⟨trivial, (fun h => by cases h), ⟨rfl, trivial, rfl⟩⟩
      | mundusUnus => exact ⟨trivial, (fun h => by cases h), ⟨rfl, trivial, rfl⟩⟩
      | privatioCulpa => cases hEns
      | privatioPoena => cases hEns
    · intro m hMat
      cases m with
      | entitas e =>
        cases e with
        | homo s => exact ⟨trivial, trivial, ⟨rfl, trivial, rfl⟩, fun h => by cases h⟩
        | panisSubstantia => exact ⟨trivial, trivial, ⟨rfl, trivial, rfl⟩, fun h => by cases h⟩
        | corpusNaturaleLapideum => exact ⟨trivial, trivial, ⟨rfl, trivial, rfl⟩, fun h => by cases h⟩
        | animalIrrationaleBrutum => exact ⟨trivial, trivial, ⟨rfl, trivial, rfl⟩, fun h => by cases h⟩
        | deusActusPurus => cases hMat
        | angelusMichael => cases hMat
        | albedoInhaerens => cases hMat
        | habitusQualitasInhaerens => cases hMat
        | speciesEucharisticaSineSubiecto => cases hMat
      | mundusUnus => cases hMat
      | privatioCulpa => cases hMat
      | privatioPoena => cases hMat
    · intro x hEns hNe
      cases x with
      | entitas e =>
        cases e with
        | deusActusPurus => exact (hNe rfl).elim
        | _ => exact ⟨rfl, trivial⟩
      | mundusUnus => exact ⟨rfl, trivial⟩
      | privatioCulpa => cases hEns
      | privatioPoena => cases hEns
    · intro _; exact ⟨rfl, rfl⟩
    · intro _ _ _; exact ⟨rfl, rfl⟩
    · rintro ⟨e, hNe, _, hEx⟩
      exact hNe (hEx .mundusUnus trivial).1
    · intro _ hEns; exact hEns
    · exact Or.inl rfl
    · exact id
    · intro _ hEns; exact ⟨rfl, hEns⟩
  · -- CoreQ45_Creatio
    refine ⟨?_, rfl, ?_, ?_, ?_, ?_, ?_, ?_, rfl, rfl, ?_, rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro x
      constructor
      · intro ⟨hc, hCr⟩; exact ⟨⟨hc, hCr⟩, ⟨hc, hCr⟩, fun _ h => h⟩
      · intro ⟨hEx, _, _⟩; exact hEx
    · exact ⟨.entitas (.homo petrusViator), ⟨rfl, trivial⟩⟩
    · intro x hEns hNe
      cases x with
      | entitas e =>
        cases e with
        | deusActusPurus => exact (hNe rfl).elim
        | _ => exact ⟨⟨rfl, trivial⟩, trivial⟩
      | mundusUnus => exact ⟨⟨rfl, trivial⟩, trivial⟩
      | privatioCulpa => cases hEns
      | privatioPoena => cases hEns
    · intro _ _; exact ⟨id, id⟩
    · intro _ ⟨hc, hCr⟩; exact ⟨⟨hCr, hc⟩, ⟨hc, hCr⟩, id, id⟩
    · intro x hx
      rw [show x = .mundusUnus from hx]
      trivial
    · intro x hOpt
      cases x with
      | entitas e =>
        cases e with
        | deusActusPurus =>
          rcases hOpt with h | h | h <;> cases h
        | _ =>
          exact ⟨(fun h => by cases h), (fun h => by cases h), (fun h => by cases h)⟩
      | mundusUnus =>
        rcases hOpt with h | h | h <;> cases h
      | privatioCulpa =>
        exact ⟨(fun h => by cases h), (fun h => by cases h), (fun h => by cases h)⟩
      | privatioPoena =>
        exact ⟨(fun h => by cases h), (fun h => by cases h), (fun h => by cases h)⟩
    · intro x hNe
      exact ⟨hNe, hNe, id⟩
    · intro _ h; exact h
    · intro x ⟨_, hCr⟩ _; exact hCr
    · intro x hCr; exact ⟨hCr, hCr, hCr⟩
    · intro x hImg
      cases x with
      | entitas e =>
        cases e with
        | angelusMichael => trivial
        | homo _ => trivial
        | deusActusPurus => cases hImg
        | panisSubstantia => cases hImg
        | corpusNaturaleLapideum => cases hImg
        | animalIrrationaleBrutum => cases hImg
        | albedoInhaerens => cases hImg
        | habitusQualitasInhaerens => cases hImg
        | speciesEucharisticaSineSubiecto => cases hImg
      | mundusUnus => cases hImg
      | privatioCulpa => cases hImg
      | privatioPoena => cases hImg
    · intro _ _; exact ⟨id, fun _ h => h⟩
    · intro x hMod
      cases x with
      | entitas e =>
        cases e with
        | panisSubstantia => exact ⟨id, trivial, by decide⟩
        | albedoInhaerens => exact ⟨id, trivial, by decide⟩
        | deusActusPurus => rcases hMod with h | h <;> cases h
        | angelusMichael => rcases hMod with h | h <;> cases h
        | homo _ => rcases hMod with h | h <;> cases h
        | corpusNaturaleLapideum => rcases hMod with h | h <;> cases h
        | animalIrrationaleBrutum => rcases hMod with h | h <;> cases h
        | habitusQualitasInhaerens => rcases hMod with h | h <;> cases h
        | speciesEucharisticaSineSubiecto => rcases hMod with h | h <;> cases h
      | mundusUnus => rcases hMod with h | h <;> cases h
      | privatioCulpa => rcases hMod with h | h <;> cases h
      | privatioPoena => rcases hMod with h | h <;> cases h
  · -- CoreQ46_Duratio
    refine ⟨rfl, ?_, id, id, ?_, rfl, id, id, id, ?_⟩
    · intro x hCr hEq
      rw [hEq] at hCr
      exact hCr
    · intro _ _ h; exact h
    · intro x hCr
      exact ⟨hCr, hCr, hCr, hCr, hCr, id, fun _ _ h => h⟩
  · -- CoreQ47_Distinctio
    refine ⟨?_, ?_, rfl, ?_, ?_, ?_⟩
    · intro x y hCx hCy hMult
      exact ⟨⟨rfl, hCx, rfl⟩, ⟨rfl, hCy, rfl⟩, hMult, id, hMult⟩
    · intro x y hCx hCy hIneq
      exact ⟨⟨rfl, hCx, rfl⟩, ⟨rfl, hCy, rfl⟩, hIneq, hIneq, hIneq.2.2⟩
    · intro m hm
      exact ⟨hm, ⟨rfl, by rw [hm]; trivial⟩⟩
    · intro m₁ m₂ h₁ h₂
      rw [h₁, h₂]
    · intro x y hCx hCy
      exact ⟨hCx, hCy⟩
  · -- CoreQ48_Malum
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro e
      cases e with
      | entitas _ =>
        exact ⟨False.elim, fun h => h.1 trivial⟩
      | mundusUnus =>
        exact ⟨False.elim, fun h => h.1 trivial⟩
      | privatioCulpa =>
        exact ⟨fun _ => ⟨id, id, .entitas (.homo paulusViator), trivial, Or.inl ⟨rfl, rfl⟩⟩,
          fun _ => trivial⟩
      | privatioPoena =>
        exact ⟨fun _ => ⟨id, id, .entitas (.homo petrusViator), trivial, Or.inr ⟨rfl, rfl⟩⟩,
          fun _ => trivial⟩
    · exact ⟨.privatioCulpa, trivial, trivial, id⟩
    · exact ⟨.privatioCulpa, trivial, trivial⟩
    · intro _ h; exact h
    · intro e hMal
      cases e with
      | entitas _ => cases hMal
      | mundusUnus => cases hMal
      | privatioCulpa =>
        exact ⟨id, .entitas (.homo paulusViator), Or.inl ⟨rfl, rfl⟩, trivial, trivial⟩
      | privatioPoena =>
        exact ⟨id, .entitas (.homo petrusViator), Or.inr ⟨rfl, rfl⟩, trivial, trivial⟩
    · intro e s hMal hSub
      rcases hSub with ⟨_, hs⟩ | ⟨_, hs⟩ <;> rw [hs] <;> trivial
    · intro e s hMal hSub
      rcases hSub with ⟨he, hs⟩ | ⟨he, hs⟩
      · rw [he, hs]
        refine ⟨trivial, ⟨Or.inl ⟨rfl, rfl⟩, rfl⟩, ?_, ?_⟩
        · intro h; cases h.2
        · intro hAll
          have h := hAll .bonumNaturaeSubiectum
          cases h.2
      · rw [he, hs]
        refine ⟨trivial, ⟨Or.inr ⟨rfl, rfl⟩, rfl⟩, ?_, ?_⟩
        · intro h; cases h.2
        · intro hAll
          have h := hAll .bonumNaturaeSubiectum
          cases h.2
    · intro e s hMal hSub _
      rcases hSub with ⟨he, _⟩ | ⟨he, _⟩
      · rw [he]
        exact ⟨Or.inl (Or.inl ⟨rfl, rfl⟩), fun ⟨_, hp⟩ => by
          rcases hp with ⟨_, h⟩ | ⟨h, _⟩ <;> cases h⟩
      · rw [he]
        exact ⟨Or.inr (Or.inr ⟨rfl, rfl⟩), fun ⟨hc, _⟩ => by
          rcases hc with ⟨h, _⟩ | ⟨_, h⟩ <;> cases h⟩
    · intro c p _ _ hC hP
      have hc : c = .privatioCulpa := by
        rcases hC with ⟨h, _⟩ | ⟨_, h⟩
        · exact h
        · cases h
      have hp : p = .privatioPoena := by
        rcases hP with ⟨_, h⟩ | ⟨h, _⟩
        · cases h
        · exact h
      rw [hc, hp]
      refine ⟨rfl, rfl, rfl, ?_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, by decide⟩
      intro h; cases h

/--
@non_trivial_witness
Distinctness theorem certifying `|D| > 1` on `Ω₀`'s rational agents (`petrusViator ≠ paulusViator`).
-/
theorem witness_distinct_agents : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

/-- Distinctness theorem certifying `|witnessState.U| > 1` over embedded `Ω₀` rational agents. -/
theorem witness_distinct_domain_elements :
    DeCreatioEntity.entitas (.homo petrusViator) ≠
      DeCreatioEntity.entitas (.homo paulusViator) := by
  decide

/-- Distinctness theorem certifying that `culpa` and `poena` are distinct privations in `witnessState.U`. -/
theorem witness_distinct_evil_species :
    DeCreatioEntity.privatioCulpa ≠ DeCreatioEntity.privatioPoena := by
  decide

/-- Non-triviality witness certifying `I.q44.a1`..`I.q48.a6` act on distinct concrete elements of `Ω₀`. -/
theorem witness_distinct_perfection_grades :
    witnessState.gradusPerfectionis (.entitas .angelusMichael) ≠
      witnessState.gradusPerfectionis (.entitas (.homo petrusViator)) := by
  decide

end FormalSumma.Models.I_Q44_Q48_DeCreatioModel
