import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q50_Q54_DeAngelis

/-!
@provenance st_id="I.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Esse", "ActusPurus", "Virtus", "QuodIntelligitur", "Motus", "Natura", "Simpliciter", "SecundumQuid", "Ratio", "Possibile"]
@english_summary "Canonical Omega_0-grounded model prover for Summa Theologiae, Prima Pars, qq. 50-54 (De Angelis, 19 articles), instantiating I_Q50_Q54_DeAngelisState over an extension of CanonicalThomisticUniverse (Ω₀) via omega0Ontologia, petrusViator, and paulusViator, and proving RespondeoBody witnessState."
-/

namespace FormalSumma.Models.I_Q50_Q54_DeAngelisModel

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q50_Q54_DeAngelis
open FormalSumma.Adjudicated.I_Q50_Q54_DeAngelis

/-- Canonical Thomistic universe witness anchored to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
Multi-grade carrier extending `EntitasUniversi` (from `Ω₀`) with a second distinct
separated substance (`angelusGabriel`) so `I.q50.a4` (`a₁ ≠ a₂`) and `I.q52.a3`
are witnessed non-vacuously while preserving `omega0Ontologia`.
-/
inductive DeAngelisEntity where
  | base (e : EntitasUniversi)
  | angelusGabriel
  deriving DecidableEq, Repr

/-- Projection from `DeAngelisEntity` to `EntitasUniversi` preserving `GradusEntis`. -/
def toCanonicalEntity : DeAngelisEntity → EntitasUniversi
  | .base e => e
  | .angelusGabriel => .angelusMichael

/-- `OntologiaPrima` instance grounded directly in `omega0Ontologia`. -/
def deAngelisOntologia : OntologiaPrima DeAngelisEntity where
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

/-- Standard modal order for the canonical witness. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/--
Canonical `I_Q50_Q54_DeAngelisState` witness grounded in `Ω₀` (`petrusViator`,
`paulusViator`, `omega0Ontologia`).
-/
def witnessState : I_Q50_Q54_DeAngelisState where
  ip := defaultIP
  U := DeAngelisEntity
  ontologia := deAngelisOntologia
  ordoModalis := witnessOrdoModalis
  deus := .base .deusActusPurus
  Locus := DeAngelisEntity
  Species := DeAngelisEntity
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
  perfectioUniversi := True
  assimilatioEffectusAdCausam := True
  intelligereActusCorporis := False
  omneCorpusDeterminatumAdHicEtNunc := True
  angelus := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  corpus := fun x => x = .base .panisSubstantia
  incorporea := fun x =>
    x = .base .deusActusPurus ∨ x = .base .angelusMichael ∨ x = .angelusGabriel
  creaturaIntellectualis := fun x =>
    x = .base .angelusMichael ∨ x = .angelusGabriel ∨
    x = .base (.homo petrusViator) ∨ x = .base (.homo paulusViator)
  eademMateriaUniversaliter := False
  materiaDividiturSubQuantitate := True
  compositaExMateriaEtForma := fun x =>
    (∃ s, x = .base (.homo s)) ∨ x = .base .panisSubstantia
  formaSubsistens := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  distinctioIntellectualisImplRealis := False
  multitudoAngelorumMaxima := True
  exceditMultitudinemMaterialem := True
  speciesOf := fun x => x
  individuatioPerMateriam := True
  corruptioPerSeparationemFormae := True
  essePerSeConvenitFormae := True
  incorruptibilisSecundumNaturam := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  obiectumIntelligibileSupraTempus := True
  unioCorporisNaturalis :=
    ⟨fun _ => False,
     fun r x => r = .imperfectioIntellectusHumani ∧ x = .base (.homo petrusViator)⟩
  animaHumanaImperfectaInGenereInt := fun x =>
    x = .base (.homo petrusViator) ∨ x = .base (.homo paulusViator)
  angelusPerfectusInNaturaInt := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  habetCorpusNaturaliterUnitum := fun x => ∃ s, x = .base (.homo s)
  visioImaginariaTantum := False
  visioCorporeaCommunisOmnibus := True
  interdumAssumitCorpus := fun x _ => x = .base .angelusMichael ∨ x = .angelusGabriel
  exercetOperaCommuniaInAssumpto := fun x _ => x = .base .angelusMichael ∨ x = .angelusGabriel
  exercetOperaPropriaVitaeInAssumpto := fun _ _ => False
  potentiaEtActusSuntEiusdem := True
  inLocoQual := fun m x l =>
    (m = .circumscriptive ∧ x = .base .panisSubstantia) ∨
    (m = .definitive ∧ (x = .base .angelusMichael ∨ x = .angelusGabriel) ∧ l = x) ∨
    (m = .repletive ∧ x = .base .deusActusPurus)
  analogiaLociCorpusEtAngelus := .aequivocum
  quantitasDimensiva := fun x => x = .base .panisSubstantia
  quantitasVirtualis := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  applicatioVirtutis := fun x l => (x = .base .angelusMichael ∨ x = .angelusGabriel) ∧ l = x
  commensuraturLoco := fun x _ => x = .base .panisSubstantia
  contineturALoco := fun x _ => x = .base .panisSubstantia
  continetLocumVirtualiter := fun x l => (x = .base .angelusMichael ∨ x = .angelusGabriel) ∧ l = x
  virtusEtEssentiaFinita := fun x => x ≠ .base .deusActusPurus
  inUnoLocoTantum := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  ubique := fun x => x = .base .deusActusPurus
  locusPunctalisTantum := fun _ => False
  duaeCausaeCompletaeImmediatae := False
  angelusBeatus := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  potestMoveriLocaliter := fun _ x => x = .base .angelusMichael ∨ x = .angelusGabriel
  analogiaMotusCorpusEtAngelus := .aequivocum
  successioContactuumVirtutis := fun x => x = .base .angelusMichael ∨ x = .angelusGabriel
  transitPerMedium := fun m _ => m = .continuus
  infinitaMediaInPotentia := fun _ _ => True
  numeratioActuInfinitorum := False
  motusInInstanti := fun _ => False
  motusInTempore := fun _ x t => (x = .base .angelusMichael ∨ x = .angelusGabriel) ∧ t = true
  motusTerminusAlteriusMotus := fun _ => False
  tempusCaeleste := false
  tempusAngelicum := true
  actioActusVirtutis := True
  intelligereIdemCumSubstantia := fun x => x = .base .deusActusPurus
  intelligereSubsistensUnicum := True
  gradusInIntelligendo := True
  genusActionis := fun _ => .manensInAgente
  actioTransiensImmutatExterius := True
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
  potentiaOrdinaturAdActum := True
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

/--
@non_trivial_witness
`witnessState` is non-trivial (`|D| > 1`) across both rational viatores in `Ω₀`
(`petrusViator ≠ paulusViator`) and angelic/corporeal/divine entities in `DeAngelisEntity`.
-/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧
    DeAngelisEntity.base (.homo petrusViator) ≠ DeAngelisEntity.base (.homo paulusViator) ∧
    DeAngelisEntity.base .angelusMichael ≠ DeAngelisEntity.angelusGabriel ∧
    DeAngelisEntity.base .deusActusPurus ≠ DeAngelisEntity.base .panisSubstantia := by
  decide

/-- The `Ω₀`-grounded witness `witnessState` satisfies the full `RespondeoBody` of `I_Q50_Q54_DeAngelis`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨⟨?_, ?_, ?_, ?_⟩, fun _ _ _ _ h => h, fun _ _ h => h, ?_⟩
    · exact ⟨trivial, trivial, trivial, trivial, fun _ h => h,
        by simp [witnessState, disputatioOf],
        by simp [witnessState, disputatioOf],
        by simp [witnessState, disputatioOf], rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, fun _ h => h,
        by simp [witnessState, disputatioOf],
        by simp [witnessState, disputatioOf],
        by simp [witnessState, disputatioOf], rfl⟩
    · exact ⟨trivial, trivial, id, trivial, trivial, trivial, trivial,
        by simp [witnessState, disputatioOf],
        by simp [witnessState, disputatioOf],
        by simp [witnessState, disputatioOf], rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, fun _ h => h,
        by simp [witnessState, disputatioOf],
        by simp [witnessState, disputatioOf],
        by simp [witnessState, disputatioOf], rfl⟩
    · intro a
      cases a <;> decide
  · -- CoreQ50_DeSubstantiaAngelorum
    refine ⟨⟨rfl, trivial, trivial, trivial, id, ⟨.base .angelusMichael, Or.inl rfl⟩, ?_⟩,
            ⟨trivial, id, id, ?_⟩,
            ⟨trivial, trivial, trivial⟩,
            ⟨trivial, ⟨.base .angelusMichael, .angelusGabriel, Or.inl rfl, Or.inr rfl, (fun h => by cases h)⟩,
             fun _ _ _ _ h => h⟩,
            ⟨trivial, trivial, trivial, ?_⟩⟩
    · intro a ha
      rcases ha with rfl | rfl <;>
        exact ⟨rfl, (by simp [witnessState]), (by simp [witnessState]), (fun h => by cases h)⟩
    · intro a ha
      rcases ha with rfl | rfl
      · exact ⟨(fun h => by cases h), (fun h => by rcases h with ⟨_, h⟩ | h <;> cases h),
               Or.inl rfl, trivial⟩
      · exact ⟨(fun h => by cases h), (fun h => by rcases h with ⟨_, h⟩ | h <;> cases h),
               Or.inr rfl, trivial⟩
    · intro a ha
      exact ⟨ha, ha⟩
  · -- CoreQ51_DeComparationeAdCorpora
    refine ⟨⟨?_, ⟨.base (.homo petrusViator), Or.inl rfl, (fun h => h), ⟨rfl, rfl⟩⟩⟩,
            ⟨id, trivial, ?_⟩,
            ⟨trivial, ?_⟩⟩
    · intro a ha
      exact ⟨ha, (fun h => h),
             (fun h => by
               rcases ha with rfl | rfl
               · rcases h with ⟨_, h⟩; cases h
               · rcases h with ⟨_, h⟩; cases h)⟩
    · intro a ha
      exact ⟨(fun h => by rcases ha with rfl | rfl <;> cases h),
             (fun h => by rcases ha with rfl | rfl <;> rcases h with ⟨_, h⟩ <;> cases h),
             ⟨(), ha⟩⟩
    · intro a _ ha _
      exact ⟨ha, id⟩
  · -- CoreQ52_DeComparationeAdLoca
    refine ⟨⟨rfl, ?_, ?_, ?_⟩,
            ⟨(fun h => h rfl), rfl, ?_, ?_⟩,
            ⟨id, ?_⟩⟩
    · intro c _ hc
      subst hc
      exact ⟨rfl, Or.inl ⟨rfl, rfl⟩, rfl, rfl⟩
    · intro a l ha
      refine ⟨ha, fun ⟨_, hEq⟩ => ⟨Or.inr (Or.inl ⟨rfl, ha, hEq⟩), ?_, ?_, ?_, ⟨ha, hEq⟩⟩⟩
      · intro h
        rcases h with ⟨_, h⟩ | ⟨h, _⟩ | ⟨h, _⟩ <;>
          (rcases ha with rfl | rfl <;> cases h)
      · intro h; rcases ha with rfl | rfl <;> cases h
      · intro h; rcases ha with rfl | rfl <;> cases h
    · intro a ha
      exact ⟨a, ha, rfl⟩
    · intro _
      exact ⟨Or.inr (Or.inr ⟨rfl, rfl⟩),
             (fun h => by
               rcases h with ⟨_, h⟩ | ⟨_, h, _⟩ | ⟨h, _⟩
               · cases h
               · rcases h with h | h <;> cases h
               · cases h),
             (fun h => by
               rcases h with ⟨_, h⟩ | ⟨_, h, _⟩ | ⟨h, _⟩
               · cases h
               · rcases h with h | h <;> cases h
               · cases h)⟩
    · intro a ha
      refine ⟨(fun h => by rcases ha with rfl | rfl <;> cases h),
              ha,
              (fun h => by rcases ha with rfl | rfl <;> cases h),
              id, ?_⟩
      intro l₁ l₂ h₁ h₂
      rcases h₁ with ⟨h, _⟩ | ⟨_, _, h1⟩ | ⟨h, _⟩ <;>
        (try (rcases ha with rfl | rfl <;> cases h))
      rcases h₂ with ⟨h, _⟩ | ⟨_, _, h2⟩ | ⟨h, _⟩ <;>
        (try (rcases ha with rfl | rfl <;> cases h))
      exact h1.trans h2.symm
    · intro a₁ a₂ l ha₁ ha₂ hNe h1 h2
      rcases h1 with ⟨h, _⟩ | ⟨_, _, h1⟩ | ⟨h, _⟩ <;>
        (try (rcases ha₁ with rfl | rfl <;> cases h))
      rcases h2 with ⟨h, _⟩ | ⟨_, _, h2⟩ | ⟨h, _⟩ <;>
        (try (rcases ha₂ with rfl | rfl <;> cases h))
      exact hNe (h1.symm.trans h2)
  · -- CoreQ53_DeMotuLocali
    refine ⟨⟨rfl, ?_⟩,
            ⟨fun _ _ _ => trivial, id, ?_⟩,
            ⟨(fun h => by cases h), ?_⟩⟩
    · intro a ha _
      exact ⟨ha, ha, ha⟩
    · intro a _
      exact ⟨rfl, (fun h => by cases h)⟩
    · intro a ha
      exact ⟨id, id, ⟨ha, rfl⟩, ⟨ha, rfl⟩⟩
  · -- CoreQ54_DeCognitioneAngelorum
    refine ⟨⟨trivial, trivial, trivial, rfl, ?_⟩,
            ⟨rfl, rfl, rfl, trivial, Or.inl rfl, Or.inr rfl, ?_, ⟨rfl, rfl⟩, rfl, rfl, ?_⟩,
            ⟨trivial, rfl, ?_⟩,
            ?_,
            ⟨Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl), ?_, ?_, ?_⟩⟩
    · intro a ha hEq
      rcases ha with rfl | rfl <;> cases hEq
    · intro h
      rcases h with h | h <;> cases h
    · intro a ha
      rcases ha with rfl | rfl <;>
        exact ⟨(fun h => by cases h), (fun h => by cases h), (fun h => by cases h)⟩
    · intro a ha
      rcases ha with rfl | rfl <;>
        exact ⟨(fun h => by cases h), (fun h => by cases h)⟩
    · intro a ha
      exact ⟨(fun h => by
               rcases ha with rfl | rfl <;> rcases h with ⟨_, h⟩ <;> cases h),
             ha, id,
             (fun h => by rcases h.2 with h1 | h1 <;> cases h1),
             (fun h => by rcases h.2 with h1 | h1 <;> cases h1),
             ⟨rfl, ha⟩⟩
    · intro h
      rcases h with h | h | h <;> cases h
    · intro h
      rcases h with h | h | h <;> cases h
    · intro a ha
      exact ⟨⟨ha, Or.inl rfl⟩, ⟨ha, Or.inr rfl⟩,
             (fun h => by rcases h.2 with h1 | h1 <;> cases h1),
             (fun h => by rcases h.2 with h1 | h1 <;> cases h1),
             (fun h => by rcases h.2 with h1 | h1 <;> cases h1),
             id, ⟨rfl, ha⟩⟩

end FormalSumma.Models.I_Q50_Q54_DeAngelisModel
