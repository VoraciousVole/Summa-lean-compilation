import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q10_Q14_DeIncarnatione

/-!
@provenance st_id="III.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Simpliciter", "Virtus", "Ens", "SecundumQuid", "Essentia", "PotentiaPassiva", "Conveniens", "Viator", "Esse", "Habitus", "Gratia", "Motus", "Natura", "PotentiaActiva", "PerSe"]
@english_summary "Explicit non-trivial canonical witness model grounded in Ω₀ (CanonicalThomisticUniverse) proving consistency and satisfiability of FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody across all 22 articles of ST III, qq. 10-14."
-/

namespace FormalSumma.Models.III_Q10_Q14_DeIncarnationeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q10_Q14_DeIncarnatione
open FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Distinctness theorem (`|D| > 1`) verifying that `witnessUniverse` (`Ω₀`) carries distinct
rational agents (`petrusViator ≠ paulusViator`), distinct ontological grades (`ActusPurus`
vs. composite rational substance), and distinct species/accidents.
-/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator ∧
    witnessUniverse.agents.length > 1 := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_⟩
  · intro h
    cases h
  · intro h
    cases h
  · decide

/-- Witness species type separating infused and acquired cognitive media. -/
inductive WitnessSpecies where
  | speciesInfusa
  | speciesAcquisita
  deriving DecidableEq, Repr

/-- Witness science-aspect carrier separating habit essence from experiential effect (`III.q12.a2`). -/
inductive WitnessScientia where
  | essentiaHabitus
  | effectusExperientialis
  deriving DecidableEq, Repr

/-- Witness will-act carrier separating proper natural acts from miraculous instrumental acts (`III.q13.a4`). -/
inductive WitnessVoluntas where
  | naturalisPerSe
  | miraculosaPerVerbum
  deriving DecidableEq, Repr

/-- Canonical modal order separating `conveniens` and `necessariumExSuppositione` from `necessariumAbsolute`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Decidable objection membership matching each article's exact objection count in `disputatioOf`. -/
def witnessHasObjection (a : ArticulusCluster) (o : ObjectionTag) : Bool :=
  match o with
  | .obj1 | .obj2 | .obj3 => true
  | .obj4 => a == .III_q14_a1

/-- Decidable standalone reply membership matching `disputatioOf` (0 replies in `III.q11.a4`, 4 in `III.q14.a1`, 3 elsewhere). -/
def witnessHasReply (a : ArticulusCluster) (r : ReplyTag) : Bool :=
  match a with
  | .III_q11_a4 => false
  | .III_q14_a1 => true
  | _ => r != .res4

/-- Decidable reply-resolution membership matching `disputatioOf` for each article. -/
def witnessReplyResolves (a : ArticulusCluster) (r : ReplyTag) (t : DisputatioTarget) (m : ResolutionMode) : Bool :=
  decide ((r, t, m) ∈ (disputatioOf a).replyMappings)

/-- Decidable direct-Respondeo resolution matching `disputatioOf` (specifically `III.q11.a4`). -/
def witnessDirectResp (a : ArticulusCluster) (o : ObjectionTag) : Bool :=
  decide (o ∈ (disputatioOf a).directRespObjs)

/-- Concrete witness state grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState : FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.III_Q10_Q14_DeIncarnationeState where
  ip          := defaultIP
  U           := EntitasUniversi
  ontologia   := omega0Ontologia
  ordoModalis := witnessOrdoModalis
  Species     := WitnessSpecies
  ScientiaT   := WitnessScientia
  Voluntas    := WitnessVoluntas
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
  cognitioMedInfusa     := ⟨EntitasUniversi.angelusMichael, WitnessSpecies.speciesInfusa⟩
  distinctioScientiae   := { idemRe := fun a b => a = b, differensRatione := fun a b => a ≠ b }
  scientiaEssentia      := WitnessScientia.essentiaHabitus
  scientiaEffectus      := WitnessScientia.effectusExperientialis
  modusCausalitatisInstr := CausalitasModus.perSe
  hasObjection            := fun a o => witnessHasObjection a o = true
  hasSedContra            := fun _ s => s = .sc1
  hasReply                := fun a r => witnessHasReply a r = true
  replyResolvesTarget     := fun a r t m => witnessReplyResolves a r t m = true
  directRespondeoResolves := fun a o => witnessDirectResp a o = true
  obiectioHold            := fun _ _ => False
  sedContraHold           := fun _ s => s = .sc1
  respondeoHold           := fun _ => True
  responsioHold           := fun a r => witnessHasReply a r = true
  -- Question 10
  unioInPersona            := fun a v => a = EntitasUniversi.homo petrusViator ∧ v = EntitasUniversi.deusActusPurus
  naturaeInconfusae        := fun nd nh => nd.principium = EntitasUniversi.deusActusPurus ∧ nh.principium = EntitasUniversi.homo petrusViator
  videtInVerbo             := fun a o => a = EntitasUniversi.homo petrusViator ∧ o = EntitasUniversi.deusActusPurus
  videtTotamEssentiam      := fun a => a = EntitasUniversi.homo petrusViator
  videtClariusOmniCreatura := fun a => a = EntitasUniversi.homo petrusViator
  comprehenditPred         :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r a => r = .quoadTotamEssentiamVisam ∧ a = EntitasUniversi.homo petrusViator }
  estCreatura              := fun x => x ≠ EntitasUniversi.deusActusPurus
  statusInVerbo            := fun x s => match s with
    | .actuExsistens       => x = .homo petrusViator ∨ x = .homo paulusViator ∨ x = .angelusMichael
    | .inPotentiaCreaturae => x = .panisSubstantia
    | .inSolaPotentiaDivina => x = .albedoInhaerens
  scitInVerbo              := fun a x => a = EntitasUniversi.homo petrusViator ∧ x ≠ EntitasUniversi.albedoInhaerens
  scitInfinitaPred         :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r a => r = .quoadPotentiamCreaturae ∧ a = EntitasUniversi.homo petrusViator }
  -- Question 11
  potentiaPassivaNaturalis    := fun a => a = EntitasUniversi.homo petrusViator
  potentiaObedientialis       := fun a => a = EntitasUniversi.homo petrusViator
  reductaAdActumPerInfusam    := fun a => a = EntitasUniversi.homo petrusViator
  scitPerScientiam            := fun m a x => match m with
    | .infusa    => a = EntitasUniversi.homo petrusViator ∧ x ≠ EntitasUniversi.deusActusPurus
    | .acquisita => a = EntitasUniversi.homo petrusViator ∧ (x = .panisSubstantia ∨ x = .homo paulusViator)
    | .beata     => a = EntitasUniversi.homo petrusViator ∧ x ≠ EntitasUniversi.albedoInhaerens
  intelligibiliaNaturalia     := fun x => x = EntitasUniversi.panisSubstantia
  revelataDivinitus           := fun x => x = EntitasUniversi.speciesEucharisticaSineSubiecto
  substantiaSeparata          := fun x => x = EntitasUniversi.angelusMichael
  singulare                   := fun x => x = EntitasUniversi.homo paulusViator
  subiectaCorpori             := fun _ => False
  potestUtiSinePhantasmatibus := fun a => a = EntitasUniversi.homo petrusViator
  potestUtiCumPhantasmatibus  := fun a => a = EntitasUniversi.homo petrusViator
  collativePred               :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r a => r = .quoadUsum ∧ a = EntitasUniversi.homo petrusViator }
  exceditScientiamAngelicamPred :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r a => r = .quoadCausamInfluentem ∧ a = EntitasUniversi.homo petrusViator }
  scientiaInfusaHabitualis        := fun a => a = EntitasUniversi.homo petrusViator
  adImperiumVoluntatisReducibilis := fun a => a = EntitasUniversi.homo petrusViator
  distinctaPerDiversosHabitus     := fun a => a = EntitasUniversi.homo petrusViator
  -- Question 12
  habetIntellectumAgentem       := fun a => a = EntitasUniversi.homo petrusViator
  abstrahitSpeciesAPhantasmate  := fun a => a = EntitasUniversi.homo petrusViator
  cognoscibiliaPerAgentem       := fun x => x = EntitasUniversi.panisSubstantia ∨ x = EntitasUniversi.homo paulusViator
  profecitInScientiaPred        :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r m => m = .acquisita ∧ (r = .quoadEffectum ∨ r = .quoadEssentiamHabitus) }
  augmentaturHabitualiter       := fun m => m = ModusScientiaeChristi.acquisita
  primusMovensInDoctrina        := fun a => a = EntitasUniversi.homo petrusViator
  didicitAbHomine               := fun _ => False
  accepitScientiamAbAngelis     := fun _ => False
  illuminataImmediateAVerbo     := fun a => a = EntitasUniversi.homo petrusViator
  -- Question 13
  omnipotensPred :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r a => r = .quoadInstrumentumVerbi ∧ a = EntitasUniversi.homo petrusViator }
  potestasCreatioEtAnnihilatio            := fun _ => False
  transmutatioCreaturarum                 := fun x g => match g with
    | .miraculosa        => x = EntitasUniversi.panisSubstantia
    | .naturalis         => x = EntitasUniversi.homo paulusViator
    | .inNihilumReductio => x = EntitasUniversi.albedoInhaerens
  potestImmutareUtInstrumentum            := fun a x => a = EntitasUniversi.homo petrusViator ∧ x = EntitasUniversi.panisSubstantia
  potestDisponerePropriumCorpusUtInstrumentum := fun a => a = EntitasUniversi.homo petrusViator
  immutatPropriumCorpusPerSe              := fun _ => False
  voluntasPerSeImplenda                   := fun v => v = WitnessVoluntas.naturalisPerSe
  voluntasPerVirtutemDivinam              := fun v => v = WitnessVoluntas.miraculosaPerVerbum
  impleturPropriaVirtute                  := fun v => v = WitnessVoluntas.naturalisPerSe
  impleturInstrumentaliter                := fun v => v = WitnessVoluntas.miraculosaPerVerbum
  -- Question 14
  corpusPassibile                   := fun c => c = EntitasUniversi.homo paulusViator
  assumptioDefectuumFinis           := petrusViator ≠ paulusViator
  satisfactioProPeccato             := petrusViator ≠ paulusViator
  fidesIncarnationis                := petrusViator ≠ paulusViator
  exemplumPatientiae                := petrusViator ≠ paulusViator
  subiacetDefectui                  := fun c d => c = EntitasUniversi.homo paulusViator ∧ d = GenusDefectus.passioNaturalisIndetractibilis
  genusDefectus                     := id
  necessitasDefectuum               := fun m => m = NecessitatisModus.naturalisExMateria
  contrariumVoluntatiDivinae        := False
  contrariumVoluntatiDeliberatae    := False
  contrariumMotuiNaturaliVoluntatis := petrusViator ≠ paulusViator
  contraxitDefectusExPeccato        := fun _ => False
  assumpsitDefectusVoluntarie       := fun c => c = EntitasUniversi.homo paulusViator
  sinePeccato                       := fun a => a = EntitasUniversi.homo petrusViator
  assumpsitOmnesDefectus            := fun _ => False

private theorem witness_disputatio_global : DisputatioGlobal witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro a o h
    cases a <;> cases o <;>
      first
      | exact absurd h Bool.false_ne_true
      | exact Or.inr rfl
      | exact Or.inl ⟨.res1, .refutedPremise, rfl, rfl⟩
      | exact Or.inl ⟨.res1, .distinguishedSecundumQuid, rfl, rfl⟩
      | exact Or.inl ⟨.res2, .refutedPremise, rfl, rfl⟩
      | exact Or.inl ⟨.res2, .distinguishedSecundumQuid, rfl, rfl⟩
      | exact Or.inl ⟨.res3, .refutedPremise, rfl, rfl⟩
      | exact Or.inl ⟨.res3, .distinguishedSecundumQuid, rfl, rfl⟩
      | exact Or.inl ⟨.res4, .refutedPremise, rfl, rfl⟩
  · intro a r o m h
    refine ⟨?_, id⟩
    have hMem : (r, .obj o, m) ∈ (disputatioOf a).replyMappings := of_decide_eq_true h
    cases a <;> cases r <;> first | exact rfl | (simp [disputatioOf] at hMem)
  · intro a o _
    exact ⟨trivial, id⟩
  · intro a r t m h
    exact of_decide_eq_true h

private theorem witness_disputatio_well_formed : DisputatioWellFormed witnessState := by
  refine ⟨witness_disputatio_global, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, ?_, trivial, rfl, rfl, rfl, rfl⟩
    intro r h
    cases r <;> exact absurd h Bool.false_ne_true
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨trivial, rfl, rfl, rfl, rfl⟩
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, trivial, rfl, rfl, rfl, rfl, rfl, rfl⟩

private theorem witness_core_q10 : CoreQ10 witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, rfl, rfl, id, ⟨rfl, rfl⟩⟩
  · refine ⟨?_, ?_⟩
    · intro x hx
      refine ⟨rfl, ?_⟩
      rcases hx with hx | hx
      · rcases hx with h1 | h2 | h3
        · subst h1; intro h; cases h
        · subst h2; intro h; cases h
        · subst h3; intro h; cases h
      · subst hx; intro h; cases h
    · refine ⟨EntitasUniversi.albedoInhaerens, rfl, ?_⟩
      intro h
      exact h.2 rfl
  · refine ⟨id, ?_, ⟨rfl, rfl⟩⟩
    intro h
    cases h.1
  · refine ⟨⟨rfl, rfl⟩, rfl, ?_⟩
    intro _ _ _
    rfl

private theorem witness_core_q11 : CoreQ11 witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨rfl, rfl, rfl, ?_, ?_⟩
    · intro x hx
      refine ⟨rfl, ?_⟩
      rcases hx with h1 | h2 | h3 | h4
      · subst h1; intro h; cases h
      · subst h2; intro h; cases h
      · subst h3; intro h; cases h
      · subst h4; intro h; cases h
    · intro h
      exact h.2 rfl
  · exact ⟨rfl, rfl, id, rfl, rfl⟩
  · refine ⟨id, ?_, ⟨rfl, rfl⟩⟩
    intro h
    cases h.1
  · refine ⟨id, ⟨rfl, rfl⟩, ?_⟩
    intro h
    cases h.1
  · exact ⟨rfl, rfl⟩
  · exact ⟨rfl, rfl⟩

private theorem witness_core_q12 : CoreQ12 witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ⟨rfl, rfl, ?_, ?_⟩
    · intro x hx
      exact ⟨rfl, hx⟩
    · refine ⟨EntitasUniversi.angelusMichael, rfl, ?_, ⟨rfl, ?_⟩⟩
      · intro h
        rcases h.2 with h1 | h2
        · cases h1
        · cases h2
      · intro h; cases h
  · refine ⟨?_, ?_, ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩, rfl, ?_, ?_⟩
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
  · exact ⟨rfl, id⟩
  · exact ⟨rfl, id⟩

private theorem witness_core_q13 : CoreQ13 witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact ⟨rfl, rfl, id, id, ⟨rfl, rfl⟩, rfl⟩
  · refine ⟨id, ⟨rfl, rfl⟩, ?_, ?_, ?_⟩
    · intro h; cases h.1
    · intro x hx
      exact ⟨rfl, hx⟩
    · intro x hx hIm
      subst hx
      cases hIm.2
  · exact ⟨id, rfl⟩
  · refine ⟨?_, ?_⟩
    · intro v hv
      exact hv
    · intro v hv
      subst hv
      refine ⟨?_, rfl⟩
      intro h; cases h

private theorem witness_core_q14 : CoreQ14 witnessState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact ⟨rfl, omega0_non_trivial_agents, omega0_non_trivial_agents, omega0_non_trivial_agents,
      omega0_non_trivial_agents, omega0_non_trivial_agents, id⟩
  · refine ⟨rfl, ?_, id, id, omega0_non_trivial_agents⟩
    intro h; cases h
  · exact ⟨rfl, id, rfl⟩
  · refine ⟨id, ?_, ?_⟩
    · intro d hd
      exact ⟨rfl, hd⟩
    · intro d hd hSub
      have hEq : d = GenusDefectus.passioNaturalisIndetractibilis := hSub.2
      rw [hEq] at hd
      rcases hd with h | h <;> cases h

/-- Soundness certificate: `witnessState` satisfies the full `RespondeoBody` of `III_Q10_Q14_DeIncarnatione`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione.RespondeoBody witnessState :=
  ⟨defaultIP_conjunction,
   witness_disputatio_well_formed,
   witness_core_q10,
   witness_core_q11,
   witness_core_q12,
   witness_core_q13,
   witness_core_q14⟩

end FormalSumma.Models.III_Q10_Q14_DeIncarnationeModel
