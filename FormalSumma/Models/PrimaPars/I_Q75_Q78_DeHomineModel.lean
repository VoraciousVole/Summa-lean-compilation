import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.CorridorProjection
import FormalSumma.Adjudicated.PrimaPars.I_Q75_Q78_DeHomine

/-!
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "ActusPrimus", "FormaSubstantialis", "MateriaSignata", "Essentia", "Esse", "AnimaSeparata", "Intentio", "Conveniens", "Simpliciter", "SecundumQuid", "Virtus", "Ratio", "Substantia", "Accidens", "Habitus"]
@english_summary "Constructive Ω₀ witness model for Wave 5B.1 D3_FIRST_ORDER_DEEP ST I, qq. 75-78 (I_Q75_Q78_DeHomine, 27 articles), grounded directly in CanonicalThomisticUniverse Ω₀, omega0Ontologia, omega0OrdoModalis, petrusViator, paulusViator, animalIrrationaleBrutum, corpusNaturaleLapideum, and CorridorProjection (omega0HabitusCaritas, omega0HabitusIustitiaAcquisitaSineCaritate, FacultasCorridor) with rfl unification and full RespondeoBody proof."
-/

namespace FormalSumma.Models.I_Q75_Q78_DeHomineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Models.CorridorProjection
open FormalSumma.ImplicitPremises.I_Q75_Q78_DeHomine
open FormalSumma.Adjudicated.I_Q75_Q78_DeHomine

/-- Canonical Thomistic universe grounding this witness model. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Direct identity witnessing that the model is grounded in `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Exact isomorphism mapping `I_Q75_Q78_DeHomine.FacultasCorridor` onto `CorridorProjection.FacultasCorridor`. -/
def toProjectionFacultas :
    FormalSumma.Adjudicated.I_Q75_Q78_DeHomine.FacultasCorridor →
      FormalSumma.Models.CorridorProjection.FacultasCorridor
  | .intellectusSpeculativus => .intellectusSpeculativus
  | .ratioPractica           => .ratioPractica
  | .voluntas                => .voluntas
  | .irascibilis             => .irascibilis
  | .concupiscibilis         => .concupiscibilis

theorem toProjectionFacultas_voluntas_eq :
    toProjectionFacultas .voluntas = omega0HabitusCaritas.facultas := rfl

/-- First-order carrier extending `EntitasUniversi` with distinct human souls, bodies, and
    accidental power fibers indexed by `RationalAgentState` (`petrusViator`, `paulusViator`),
    `GenusPotentiae`, and `FacultasCorridor`. -/
inductive DeHomineEntity where
  | base (e : EntitasUniversi)
  | anima (state : RationalAgentState)
  | corpus (state : RationalAgentState)
  | potentiaGen (g : GenusPotentiae)
  | potentiaCorr (f : FormalSumma.Adjudicated.I_Q75_Q78_DeHomine.FacultasCorridor)
  deriving DecidableEq, Repr

/-- `OntologiaPrima` instance delegating every `EntitasUniversi` constructor directly to
    `omega0Ontologia` while giving proper metaphysical grades to souls, bodies, and accidental powers. -/
def witnessOntologia : OntologiaPrima DeHomineEntity where
  gradus := fun x =>
    match x with
    | .base e => omega0Ontologia.gradus e
    | .anima _ => GradusEntis.substantiaCompositaRationalis
    | .corpus _ => GradusEntis.substantiaCompositaRationalis
    | .potentiaGen _ | .potentiaCorr _ => GradusEntis.accidensInhaerens
  esseIdemCumEssentia := fun x =>
    match x with
    | .base e => omega0Ontologia.esseIdemCumEssentia e
    | _ => False
  habetPotentiamPass := fun x =>
    match x with
    | .base e => omega0Ontologia.habetPotentiamPass e
    | _ => True
  materiaPrima := fun x =>
    match x with
    | .base e => omega0Ontologia.materiaPrima e
    | .corpus _ => True
    | _ => False
  formaSubstantialis := fun x =>
    match x with
    | .base e => omega0Ontologia.formaSubstantialis e
    | .anima _ => True
    | _ => False
  aptitudoAdSubiectum := fun x =>
    match x with
    | .base e => omega0Ontologia.aptitudoAdSubiectum e
    | .potentiaGen _ | .potentiaCorr _ => True
    | _ => False
  inhaerentiaActualis := fun x =>
    match x with
    | .base e => omega0Ontologia.inhaerentiaActualis e
    | .potentiaGen _ | .potentiaCorr _ => True
    | _ => False
  actusPurus_simplicitas := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.actusPurus_simplicitas e hx
    | anima _ | corpus _ | potentiaGen _ | potentiaCorr _ => cases hx
  accidens_aptitudo := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.accidens_aptitudo e hx
    | potentiaGen _ | potentiaCorr _ => trivial
    | anima _ | corpus _ =>
      cases hx with
      | inl h => cases h
      | inr h => cases h
  inhaerens_actualis := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.inhaerens_actualis e hx
    | potentiaGen _ | potentiaCorr _ => trivial
    | anima _ | corpus _ => cases hx
  species_sine_subiecto := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.species_sine_subiecto e hx
    | anima _ | corpus _ | potentiaGen _ | potentiaCorr _ => cases hx

/-- Real distinction predicate between entities of `DeHomineEntity`. -/
def witnessDistinctioAnimae : DistinctioReEtRatione DeHomineEntity where
  idemRe := fun x y => x = y
  differensRatione := fun x y => x ≠ y

/-- Qualified predication distinguishing `simpliciter` from `secundumQuid` respects across `ST I, qq. 75-78`. -/
def witnessQualificatioAnimae : QualifiedPred DeHomineEntity RespectusAnimae where
  simpliciter := fun _ => False
  secundumQuid := fun r x =>
    match r, x with
    | .secundumCorpusVivum, .corpus _ => True
    | .quoadContactumVirtutis, .anima _ => True
    | .quoadSubsistentiam, .anima _ => True
    | .quoadPraeparationemMateriae, .corpus _ => True
    | .secundumEssentiam, .anima _ => True
    | .secundumPerfectionem, .anima _ => True
    | .secundumObiectumFormale, .potentiaGen .intellectivum => True
    | _, _ => False

private def witnessSubiectumPotentiae : DeHomineEntity → SubiectumPotentiae
  | .potentiaGen .intellectivum
  | .potentiaCorr .intellectusSpeculativus
  | .potentiaCorr .ratioPractica
  | .potentiaCorr .voluntas => .animaSola
  | _ => .compositumAnimaEtCorpus

/-- Canonical `Ω₀`-grounded witness inhabitant of `I_Q75_Q78_DeHomineState DeHomineEntity`. -/
def witnessState : I_Q75_Q78_DeHomineState DeHomineEntity where
  ip := defaultIP
  onto := witnessOntologia
  modalis := omega0OrdoModalis
  distinctioAnimae := witnessDistinctioAnimae
  qualificatioAnimae := witnessQualificatioAnimae
  notitiaQuidditatisAnimae := fun s =>
    match s with
    | .intellectivaHumana => { quoadSe := True, quoadNos := False }
    | _ => { quoadSe := True, quoadNos := True }

  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  numResponsiones := canonNumResponsiones
  disputatioEdge  := canonDisputatioEdge
  directRespondeo := canonDirectRespondeo

  deus                 := .base .deusActusPurus
  angelus              := .base .angelusMichael
  homo                 := .base (.homo petrusViator)
  homoAlter            := .base (.homo paulusViator)
  animaHumana          := .anima petrusViator
  animaHumanaAltera    := .anima paulusViator
  animaBruta           := .base .animalIrrationaleBrutum
  corpusHumanum        := .corpus petrusViator
  corpusHumanumAlterum := .corpus paulusViator
  corpusLapideum       := .base .corpusNaturaleLapideum
  accidensDispositio   := .base .albedoInhaerens
  potentiaGeneris      := .potentiaGen
  potentiaCorridor     := .potentiaCorr

  -- Quaestio 75
  speciesAnimae := fun x =>
    match x with
    | .anima _ => some .intellectivaHumana
    | .base .animalIrrationaleBrutum => some .sensitivaBruta
    | _ => none
  principiumVitaePrimum := fun x =>
    match x with
    | .anima _ | .base .animalIrrationaleBrutum => True
    | _ => False
  estActusPrimusCorporis := fun a c =>
    match a, c with
    | .anima s1, .corpus s2 => s1 = s2
    | _, _ => False
  estCorpusDimensivum := fun x =>
    match x with
    | .corpus _ | .base .corpusNaturaleLapideum | .base .animalIrrationaleBrutum | .base .panisSubstantia => True
    | _ => False
  operaturPerSeSineOrgano := fun x =>
    match x with
    | .anima _ | .base .angelusMichael | .base .deusActusPurus => True
    | _ => False
  indigetOrganoCorporeoInOperando := fun x =>
    match x with
    | .base .animalIrrationaleBrutum => True
    | _ => False
  subsistensPerSe := fun x =>
    match x with
    | .anima _ | .base (.homo _) | .base .angelusMichael | .base .deusActusPurus => True
    | _ => False
  habetEssePerSe := fun x =>
    match x with
    | .anima _ | .base (.homo _) | .base .angelusMichael | .base .deusActusPurus => True
    | _ => False
  compositumExAnimaEtCorpore := fun h a c =>
    match h, a, c with
    | .base (.homo s1), .anima s2, .corpus s3 => s1 = s2 ∧ s2 = s3
    | _, _, _ => False
  sentitUtSuppositum := fun x =>
    match x with
    | .base (.homo _) | .base .animalIrrationaleBrutum => True
    | _ => False
  recipitFormasImmaterialiter := fun x =>
    match x with
    | .anima _ | .base .angelusMichael => True
    | _ => False
  habetContrariumFormale := fun x =>
    match x with
    | .base .corpusNaturaleLapideum => True
    | _ => False
  corruptibilisSecundum := fun m x =>
    match m, x with
    | .perAccidens, .base .animalIrrationaleBrutum => True
    | .perSe, .base .corpusNaturaleLapideum => True
    | _, _ => False
  unibilisCorporiNaturaliter := fun x =>
    match x with
    | .anima _ => True
    | _ => False

  -- Quaestio 76
  formaSubstantialisCorporis := fun a c =>
    match a, c with
    | .anima s1, .corpus s2 => s1 = s2
    | _, _ => False
  intelligitPerAnimam := fun h a =>
    match h, a with
    | .base (.homo s1), .anima s2 => s1 = s2
    | _, _ => False
  individuataPerMateriamSignatam := fun a c =>
    match a, c with
    | .anima s1, .corpus s2 => s1 = s2
    | _, _ => False
  continetVirtualiterGradum := fun x g =>
    match x, g with
    | .anima _, .sensitivaBruta | .anima _, .vegetativa => True
    | .base .animalIrrationaleBrutum, .vegetativa => True
    | _, _ => False
  aliaFormaSubstantialisPraeter := fun _ _ => False
  datEsseSimpliciterComposito := fun a h =>
    match a, h with
    | .anima s1, .base (.homo s2) => s1 = s2
    | _, _ => False
  temperamentumCorporisOptimum := fun x =>
    match x with
    | .corpus _ => True
    | _ => False
  proportioAdTactumEtIntellectum := fun x =>
    match x with
    | .corpus _ => True
    | _ => False
  unitaMedianteAlioCorpore := fun _ _ _ => False
  unitaMedianteAccidenteInEsse := fun _ _ _ => False
  dispositioPraeceditInGeneratione := fun acc c =>
    match acc, c with
    | .base .albedoInhaerens, .corpus _ => True
    | _, _ => False

  -- Quaestio 77 & ActionCorridor
  potentiaFluitAbAnima := fun a p m =>
    match a, p, m with
    | .anima _, .potentiaGen _, .resultantiaNaturalis => True
    | .anima _, .potentiaCorr _, .resultantiaNaturalis => True
    | _, _, _ => False
  adBeatitudinemRequiritPotentiam := fun h p =>
    match h, p with
    | .base (.homo _), .potentiaGen .intellectivum => True
    | .base (.homo _), .potentiaGen .appetitivum => True
    | _, _ => False
  ratioFormalisPotentiae := fun p =>
    match p with
    | .potentiaGen .intellectivum => ⟨"verum_universale_intelligibile"⟩
    | .potentiaGen .appetitivum   => ⟨"bonum_appetibile_in_re"⟩
    | .potentiaGen .sensitivum    => ⟨"sensibile_particulare"⟩
    | .potentiaGen .motivumSecundumLocum => ⟨"terminus_motus_localis"⟩
    | _                           => ⟨"conservatio_corporis_viventis"⟩
  priorInOrdine := fun ord p1 p2 =>
    match ord, p1, p2 with
    | .ordoPerfectionisNaturae, .potentiaGen .intellectivum, .potentiaGen .sensitivum => True
    | .ordoPerfectionisNaturae, .potentiaGen .sensitivum, .potentiaGen .vegetativum => True
    | .ordoGenerationisTemporis, .potentiaGen .vegetativum, .potentiaGen .sensitivum => True
    | .ordoGenerationisTemporis, .potentiaGen .sensitivum, .potentiaGen .intellectivum => True
    | .ordoObiectorum, .potentiaGen .intellectivum, .potentiaGen .appetitivum => True
    | _, _, _ => False
  oriturSecundumNaturamEx := fun p1 p2 =>
    match p1, p2 with
    | .potentiaGen .sensitivum, .potentiaGen .intellectivum => True
    | .potentiaGen .vegetativum, .potentiaGen .sensitivum => True
    | _, _ => False
  subiectumPotentiae := witnessSubiectumPotentiae
  permanentiaIn := fun st p =>
    match st with
    | .coniunctaCorpori => .actualiter
    | .animaSeparata =>
        match witnessSubiectumPotentiae p with
        | .animaSola => .actualiter
        | .compositumAnimaEtCorpus => .virtualiterInRadice
  habitusCorridorFacultatis := fun f x =>
    match x with
    | .base (.homo s) =>
        if s.personId == petrusViator.personId then
          { subiectum       := x
            facultas        := f
            ratioFormalis   := omega0HabitusCaritas.ratioFormalis
            origo           := omega0HabitusCaritas.origo
            medium          := omega0HabitusCaritas.medium
            habetCaritatem  := omega0HabitusCaritas.habetCaritatem
            habetPrudentiam := omega0HabitusCaritas.habetPrudentiam }
        else
          { subiectum       := x
            facultas        := f
            ratioFormalis   := omega0HabitusIustitiaAcquisitaSineCaritate.ratioFormalis
            origo           := omega0HabitusIustitiaAcquisitaSineCaritate.origo
            medium          := omega0HabitusIustitiaAcquisitaSineCaritate.medium
            habetCaritatem  := omega0HabitusIustitiaAcquisitaSineCaritate.habetCaritatem
            habetPrudentiam := omega0HabitusIustitiaAcquisitaSineCaritate.habetPrudentiam }
    | _ =>
        { subiectum       := x
          facultas        := f
          ratioFormalis   := ⟨"habitus_naturalis"⟩
          origo           := .acquisitusPerActus
          medium          := .mediumRationis
          habetCaritatem  := false
          habetPrudentiam := false }

  -- Quaestio 78
  genusPotentiaeOf := fun p =>
    match p with
    | .potentiaGen g => some g
    | _ => none
  habetPartemVegetativam := fun x _ =>
    match x with
    | .base (.homo _) | .base .animalIrrationaleBrutum => True
    | _ => False
  finisVegetativae := fun v =>
    match v with
    | .nutritiva    => .conservatioEssendi
    | .augmentativa => .acquisitioQuantitatis
    | .generativa   => .communicatioSpeciei
  superiorVegetativa := fun v1 v2 =>
    match v1, v2 with
    | .generativa, .augmentativa => True
    | .augmentativa, .nutritiva  => True
    | _, _ => False
  habetSensumExteriorem := fun x _ =>
    match x with
    | .base (.homo _) | .base .animalIrrationaleBrutum => True
    | _ => False
  immutatioOrgani := fun s =>
    match s with
    | .visus    => .tantumSpiritualis
    | .auditus  => .spiritualisCumNaturaliMedii
    | .olfactus => .spiritualisCumNaturaliMedii
    | .gustus   => .spiritualisCumNaturaliOrgani
    | .tactus   => .naturalisImmutatioDuplex
  obiectumSensusDistinctum := fun s =>
    match s with
    | .visus    => ⟨"color_lucidus"⟩
    | .auditus  => ⟨"sonus_immutans_medium"⟩
    | .olfactus => ⟨"odor_evaporativus"⟩
    | .gustus   => ⟨"sapor_humidus"⟩
    | .tactus   => ⟨"qualitates_tangibiles"⟩
  habetSensumInteriorem := fun x _ =>
    match x with
    | .base (.homo _) | .base .animalIrrationaleBrutum => True
    | _ => False
  contentumSensibile := fun s =>
    match s with
    | .sensusCommunis        => .formaSensata
    | .phantasiaImaginatio   => .formaSensata
    | .aestimativaCogitativa => .intentioInsensata
    | .memorativa            => .intentioInsensata
  functioSensitiva := fun s =>
    match s with
    | .sensusCommunis        => .receptio
    | .phantasiaImaginatio   => .retentio
    | .aestimativaCogitativa => .receptio
    | .memorativa            => .retentio

/-- Proof that `witnessState` satisfies the full `RespondeoBody` of `I_Q75_Q78_DeHomine`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  have hIP : ImplicitPremisesActive witnessState := defaultIP_conjunction
  have hDisp : DisputatioWellFormed witnessState :=
    ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ _ _ => rfl, fun _ _ => rfl⟩
  have hOnt : OntologiaWellFormed witnessState := by
    refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, (fun _ => rfl), (fun _ => rfl),
      trivial, trivial, id, trivial, id, ?_, ?_, ?_, ?_, ?_⟩
    · intro h; cases h
    · intro h
      injection h with h'
      injection h' with hAgents
      exact omega0_non_trivial_agents hAgents
    · intro h
      injection h with hAgents
      exact omega0_non_trivial_agents hAgents
    · intro h
      injection h with hAgents
      exact omega0_non_trivial_agents hAgents
    · intro h; cases h
  have hQ75 : CoreQ75 witnessState := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, rfl, rfl, trivial, id, rfl, id, trivial, trivial, id, trivial, trivial, id, trivial, id⟩
    · refine ⟨trivial, id, ?_, trivial, id⟩
      intro x hx
      cases x with
      | base e =>
        cases e <;> simp [witnessState] at hx ⊢
      | anima _ => exact ⟨id, trivial, trivial⟩
      | corpus _ | potentiaGen _ | potentiaCorr _ => cases hx
    · exact ⟨trivial, id, id, id⟩
    · exact ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, id, trivial, id⟩
    · exact ⟨trivial, id⟩
    · exact ⟨id, id, id, id, trivial⟩
    · exact ⟨trivial, id⟩
  have hQ76 : CoreQ76 witnessState := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, rfl, rfl, rfl⟩
    · refine ⟨rfl, rfl, ?_⟩
      intro h
      exact omega0_non_trivial_agents h
    · exact ⟨trivial, trivial, id⟩
    · exact ⟨(fun _ => id), rfl, id⟩
    · exact ⟨⟨trivial, trivial⟩, trivial, trivial⟩
    · exact fun _ => id
    · exact ⟨(fun _ => id), trivial, trivial, id⟩
    · exact ⟨trivial, trivial, id, id⟩
  have hQ77 : CoreQ77 witnessState := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨fun g => ⟨?_, ?_⟩, rfl⟩
      · intro h; cases h
      · intro h; cases h
    · refine ⟨trivial, trivial, id, ?_⟩
      intro g1 g2 hne hEq
      injection hEq with hG
      exact hne hG
    · exact ⟨by decide, by decide, trivial, id⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial⟩
    · refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_, rfl, rfl, rfl, rfl⟩
      intro f x
      cases x with
      | base e =>
        cases e with
        | homo s =>
          by_cases hs : s.personId = petrusViator.personId <;> simp [witnessState, hs]
        | _ => exact ⟨rfl, rfl⟩
      | _ => exact ⟨rfl, rfl⟩
    · exact ⟨fun _ => ⟨trivial, id⟩, fun _ => trivial⟩
    · exact ⟨trivial, trivial⟩
    · refine ⟨?_, ?_, fun _ => rfl⟩
      · intro p hp
        change witnessSubiectumPotentiae p = .animaSola at hp
        show (match witnessSubiectumPotentiae p with
              | .animaSola => ModusPermanentiae.actualiter
              | .compositumAnimaEtCorpus => ModusPermanentiae.virtualiterInRadice) = .actualiter
        rw [hp]
      · intro p hp
        change witnessSubiectumPotentiae p = .compositumAnimaEtCorpus at hp
        show (match witnessSubiectumPotentiae p with
              | .animaSola => ModusPermanentiae.actualiter
              | .compositumAnimaEtCorpus => ModusPermanentiae.virtualiterInRadice) = .virtualiterInRadice
        rw [hp]
  have hQ78 : CoreQ78 witnessState := by
    refine ⟨(fun _ => rfl), ?_, ?_, ?_⟩
    · exact ⟨fun _ => trivial, fun _ => trivial, rfl, rfl, rfl, trivial, trivial⟩
    · refine ⟨fun _ => trivial, rfl, rfl, rfl, rfl, rfl, ?_⟩
      intro s1 s2 hne hEq
      cases s1 <;> cases s2 <;> simp [witnessState] at hne hEq
    · exact ⟨fun _ => trivial, fun _ => trivial, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  exact ⟨hIP, hDisp, hOnt, hQ75, hQ76, hQ77, hQ78⟩

/--
@non_trivial_witness: `witnessUniverse = Ω₀` has domain cardinality `|D| > 1`, containing
distinct rational agents `petrusViator ≠ paulusViator` together with distinct human composites,
distinct human souls, distinct bodies, brute animals, stones, and corridor habits.
-/
theorem witness_non_trivial_agents : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

/-- Distinctness of composite human beings, souls, bodies, natural kinds, and corridor virtues in `witnessState` (`|D| > 1`). -/
theorem witness_non_trivial_domain :
    witnessState.homo ≠ witnessState.homoAlter ∧
    witnessState.animaHumana ≠ witnessState.animaHumanaAltera ∧
    witnessState.corpusHumanum ≠ witnessState.corpusHumanumAlterum ∧
    witnessState.animaBruta ≠ witnessState.corpusLapideum ∧
    estVirtusPerfectaSimpliciter (witnessState.habitusCorridorFacultatis .voluntas witnessState.homo) ∧
    ¬ estVirtusPerfectaSimpliciter (witnessState.habitusCorridorFacultatis .voluntas witnessState.homoAlter) := by
  have h5 := thm_I_q77_a5 witnessState witness_satisfies_body
  refine ⟨?_, ?_, ?_, ?_, h5.2.2.2.2.2.1, h5.2.2.2.2.2.2.2.1⟩
  · intro h
    injection h with h'
    injection h' with hAgents
    exact omega0_non_trivial_agents hAgents
  · intro h
    injection h with hAgents
    exact omega0_non_trivial_agents hAgents
  · intro h
    injection h with hAgents
    exact omega0_non_trivial_agents hAgents
  · intro h
    injection h with h'
    exact omega0_non_trivial_natural_entitates.1 h'.symm

end FormalSumma.Models.I_Q75_Q78_DeHomineModel
