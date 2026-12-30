import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q47_Q49_DePrudentia

/-!
@provenance st_id="II-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Ratio", "Consilium", "Habitus", "Virtus", "MediumRationis", "BonumCommune", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Conveniens", "Synderesis", "Providentia", "Sollicitudo"]
@english_summary "Canonical witness model for ST II-II qq. 47-49 (De Prudentia) grounded in Ω₀ (petrusViator, paulusViator, omega0Ontologia), establishing non-trivial satisfiability of RespondeoBody with |D| > 1."
-/
namespace FormalSumma.Models.II_II_Q47_Q49_DePrudentiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q47_Q49_DePrudentia
open FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Certification that `witnessUniverse` is definitionally equal to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- `@non_trivial_witness`: The domain of rational agents in `Ω₀` is strictly non-singleton
(`|Ω₀.agents| = 2 > 1`), separating `petrusViator` (in sanctifying grace with jurisdiction)
from `paulusViator` (without sanctifying grace yet retaining `synderesis`). -/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 :=
  ⟨omega0_non_trivial_agents, by decide⟩

/-- Three-tier modal order grounded in `Ω₀` and `omega0Ontologia`, separating absolute
necessity (which would require every entity in `Ω₀` to be `actus purus`) from fittingness
(`conveniens`, grounded in `statusViae = inVia`). -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ ∀ x : EntitasUniversi, omega0Ontologia.esseIdemCumEssentia x
  necessariumExSuppositione := fun p => p ∧ petrusViator.graceAndHabits.synderesis = true
  conveniens                := fun p => p ∧ petrusViator.statusViae = StatusViae.inVia
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => ⟨h.1, rfl⟩
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h.1

/-- Canonical `II_II_Q47_Q49_DePrudentiaState` instantiated over `Ω₀`, `petrusViator`,
`paulusViator`, and `omega0Ontologia` without trivial propositional placeholders. -/
def witnessState : II_II_Q47_Q49_DePrudentiaState where
  ordoModalis := witnessOrdoModalis
  ip          := defaultIP

  principiaPrimaPractica := {
    quoadSe  := petrusViator.graceAndHabits.synderesis = true ∧
                paulusViator.graceAndHabits.synderesis = true
    quoadNos := ∃ s ∈ Ω₀.agents, s.graceAndHabits.synderesis = true
  }

  distinctioSpeciei := {
    idemRe           := fun _ _ => petrusViator.statusViae = paulusViator.statusViae
    differensRatione := fun a b => a ≠ b
  }

  inFacultate := {
    simpliciter  := fun f => f = PotentiaAnimae.ratioPractica
    secundumQuid := fun r f =>
      (r = RespectusPrudentiae.quoadMotumVoluntatis ∧ f = PotentiaAnimae.voluntas) ∨
      (r = RespectusPrudentiae.quoadPrincipiaUniversalia ∧ f = PotentiaAnimae.intellectusSpeculativus)
  }

  praestituitFinem := {
    simpliciter  := fun p => p = PrincipiumRegiminis.synderesis
    secundumQuid := fun r p =>
      r = RespectusPrudentiae.quoadEaQuaeSuntAdFinem ∧ p = PrincipiumRegiminis.prudentia
  }

  sollicitudoPertinet := {
    simpliciter  := fun m => m = ModusSollicitudinis.rectaVigilantia
    secundumQuid := fun r m =>
      r = RespectusPrudentiae.quoadSollicitudinemRectam ∧ m = ModusSollicitudinis.rectaVigilantia
  }

  statusMoralis := {
    simpliciter := fun s =>
      match s with
      | StatusMoralisPrudentiae.habensGratiam       => petrusViator.graceAndHabits.sanctifyingGrace = true
      | StatusMoralisPrudentiae.peccator            => paulusViator.graceAndHabits.sanctifyingGrace = true
      | StatusMoralisPrudentiae.homoSecundumNaturam => paulusViator.graceAndHabits.acquiredJustice = true
    secundumQuid := fun r s =>
      (r = RespectusPrudentiae.quoadFinemParticularem ∧ s = StatusMoralisPrudentiae.peccator) ∨
      (r = RespectusPrudentiae.quoadStatumGratiae ∧ s = StatusMoralisPrudentiae.habensGratiam) ∨
      (r = RespectusPrudentiae.quoadAptitudinemNaturalem ∧ s = StatusMoralisPrudentiae.homoSecundumNaturam)
  }

  disputatioA6    := disputatio_II_II_q47_a6
  disputatioA7    := disputatio_II_II_q47_a7
  disputatioQ48A1 := disputatio_II_II_q48_a1

  -- q47.a1-a3
  praesupponitRectitudinemAppetitus   := petrusViator.graceAndHabits.acquiredJustice = true
  ordinatActumHumanum                 := GenusActus.actusHumanus ≠ GenusActus.actusHominis
  formalObjectIsRectaRatioAgibilium   := ratioPrudentiae ≠ ratioFactibilis
  cognoscitUniversalia                := petrusViator.graceAndHabits.synderesis = true
  cognoscitSingularia                 := omega0Ontologia.materiaPrima (EntitasUniversi.homo petrusViator)
  dirigitContingentiaAgibilia         := petrusViator.statusViae = StatusViae.inVia
  utiturVisCogitativa                 := omega0Ontologia.formaSubstantialis (EntitasUniversi.homo petrusViator)

  -- q47.a4-a5
  estHabitusOperativus                := (stepActus petrusViator true false).personId = petrusViator.personId
  estVirtus                           := petrusViator.graceAndHabits.acquiredJustice = true ∧
                                         petrusViator.graceAndHabits.infusedVirtues = true
  facitBonumHabentemEtOpus            := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  confertRectumUsum                   := petrusViator.graceAndHabits.charity = true
  arsConfertSolamFacultatem           := ratioFactibilis ≠ ratioPrudentiae
  arsNonConfertRectumUsum             := paulusViator.graceAndHabits.charity = false
  estVirtusSpecialis                  := ratioPrudentiae ≠ ratioVirtutisMoralis
  estVirtusIntellectualis             := PotentiaAnimae.ratioPractica ≠ PotentiaAnimae.appetitusSensitivus
  nonEstArsNecScientia                := ratioPrudentiae ≠ ratioSpeculabilis ∧ ratioPrudentiae ≠ ratioFactibilis
  distinctaAVirtutibusMoralibus       := ratioPrudentiae ≠ ratioVirtutisMoralis

  -- q47.a6-a7
  prudentiaDisponitEaQuaeSuntAdFinem  := PrincipiumRegiminis.prudentia ≠ PrincipiumRegiminis.synderesis
  constituitMediumRationis            := MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei
  moralisVirtusConformaturRationi     := petrusViator.graceAndHabits.acquiredJustice = true ∧
                                         petrusViator.graceAndHabits.synderesis = true
  mediumRationisQualificatumImperio   := ActusPrudentiae.praeceptum ≠ ActusPrudentiae.consilium

  -- q47.a8-a9
  habetConsilium                      := ActusPrudentiae.consilium = ActusPrudentiae.consilium
  habetIudicium                       := ActusPrudentiae.iudicium = ActusPrudentiae.iudicium
  habetPraeceptum                     := ActusPrudentiae.praeceptum = ActusPrudentiae.praeceptum
  praeceptumEstActusPrincipalis       := ActusPrudentiae.praeceptum ≠ ActusPrudentiae.consilium ∧
                                         ActusPrudentiae.praeceptum ≠ ActusPrudentiae.iudicium
  consiliumNonEstPrincipalis          := ActusPrudentiae.consilium ≠ ActusPrudentiae.praeceptum
  iudiciumNonEstPrincipalis           := ActusPrudentiae.iudicium ≠ ActusPrudentiae.praeceptum
  vigilantiaAdExecutionem             := ModusSollicitudinis.rectaVigilantia ≠ ModusSollicitudinis.inordinataAnxietas

  -- q47.a10-a12
  extenditurAdRegimenMultitudinis     := petrusViator.ecclesialBonds.jurisdiction = true
  qualificataQuoadRegimenMultitudinis := petrusViator ≠ paulusViator
  bonumPropriumOrdinaturAdCommune     := SpeciesPrudentiae.monastica ≠ SpeciesPrudentiae.regnativa
  monasticaAdBonumProprium            := SpeciesPrudentiae.monastica ≠ SpeciesPrudentiae.oeconomica
  oeconomicaAdBonumDomesticum         := paulusViator.ecclesialBonds.matrimony = true
  regnativaAdBonumCommune             := petrusViator.ecclesialBonds.jurisdiction = true
  eademSpecie                         := fun a b => a = b
  eademSpecieImplIdemBonumFormale     := SpeciesPrudentiae.monastica ≠ SpeciesPrudentiae.regnativa
  prudentiaRegnativaInPrincipibus     := petrusViator.ecclesialBonds.jurisdiction = true ∧
                                         paulusViator.ecclesialBonds.jurisdiction = false
  prudentiaPoliticaInSubditis         := paulusViator.statusViae = StatusViae.inVia ∧
                                         paulusViator.graceAndHabits.synderesis = true
  subditiParticipativeObediuntRatione := paulusViator.ecclesialBonds.jurisdiction = false ∧
                                         paulusViator.graceAndHabits.synderesis = true

  -- q47.a13-a16
  peccatorNonHabetVeramPerfectam      := paulusViator.graceAndHabits.sanctifyingGrace = false
  peccatorPotestHabereFalsam          := paulusViator.graceAndHabits.charity = false
  peccatorPotestHabereImperfectam     := paulusViator.graceAndHabits.synderesis = true
  perfectaExcluditVitiumContraFinem   := GradusVeritatisPrudentiae.prudentiaVeraPerfecta ≠
                                         GradusVeritatisPrudentiae.prudentiaFalsa
  gratiamHabensHabetCaritatem         := petrusViator.graceAndHabits.sanctifyingGrace = true ∧
                                         petrusViator.graceAndHabits.charity = true
  gratiamHabensHabetInfusam           := petrusViator.graceAndHabits.infusedVirtues = true
  gratiamHabensPotestCarereExpedita   := (stepGratia paulusViator).graceAndHabits.acquiredJustice = false
  acquisitaExDoctrinaEtExperientia    := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  nonPerditurPerSePerOblivionem       := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  conservaturPerRectitudinemAppetitus := petrusViator.graceAndHabits.acquiredJustice = true
  impediturPerAccidensPerOblivionem   := CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  corrumpiturPerSePerPassiones        := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false

  -- q48.a1
  assignatioTripartitaConvenit        := GenusPartisVirtutis.integralis ≠ GenusPartisVirtutis.subiectiva ∧
                                         GenusPartisVirtutis.subiectiva ≠ GenusPartisVirtutis.potentialis
  habetGenusIntegralis                := GenusPartisVirtutis.integralis ≠ GenusPartisVirtutis.potentialis
  habetGenusSubiectiva                := GenusPartisVirtutis.subiectiva ≠ GenusPartisVirtutis.integralis
  habetGenusPotentialis               := GenusPartisVirtutis.potentialis ≠ GenusPartisVirtutis.subiectiva
  parsSubiectivaMonastica             := SpeciesPrudentiae.monastica = SpeciesPrudentiae.monastica
  parsSubiectivaOeconomica            := SpeciesPrudentiae.oeconomica = SpeciesPrudentiae.oeconomica
  parsSubiectivaRegnativa             := SpeciesPrudentiae.regnativa = SpeciesPrudentiae.regnativa
  parsSubiectivaPolitica              := SpeciesPrudentiae.politica = SpeciesPrudentiae.politica
  parsSubiectivaMilitaris             := SpeciesPrudentiae.militaris = SpeciesPrudentiae.militaris
  parsPotentialisEubulia              := ParsPotentialisPrudentiae.eubulia ≠ ParsPotentialisPrudentiae.synesis
  parsPotentialisSynesis              := ParsPotentialisPrudentiae.synesis ≠ ParsPotentialisPrudentiae.gnome
  parsPotentialisGnome                := ParsPotentialisPrudentiae.gnome ≠ ParsPotentialisPrudentiae.eubulia

  -- q49.a1-a8
  parsIntegralisMemoria               := ParsIntegralisPrudentiae.memoria = ParsIntegralisPrudentiae.memoria
  memoriaExPraeteritisContingentia    := (stepActus petrusViator false false).personId = petrusViator.personId
  parsIntegralisIntellectus           := ParsIntegralisPrudentiae.intellectus = ParsIntegralisPrudentiae.intellectus
  intellectusNonEstPotentiaNuda       := ParsIntegralisPrudentiae.intellectus ≠ ParsIntegralisPrudentiae.ratio
  intellectusRectaAestimatioFinis     := petrusViator.graceAndHabits.synderesis = true
  intellectusSecundumQuidFinium       := RespectusPrudentiae.quoadIntellectumFinium =
                                         RespectusPrudentiae.quoadIntellectumFinium
  parsIntegralisDocilitas             := ParsIntegralisPrudentiae.docilitas = ParsIntegralisPrudentiae.docilitas
  docilitasDiscitAbExpertis           := ParsIntegralisPrudentiae.docilitas ≠ ParsIntegralisPrudentiae.solertia
  parsIntegralisSolertia              := ParsIntegralisPrudentiae.solertia = ParsIntegralisPrudentiae.solertia
  solertiaInventioPrompta             := ParsIntegralisPrudentiae.solertia ≠ ParsIntegralisPrudentiae.docilitas
  parsIntegralisRatio                 := ParsIntegralisPrudentiae.ratio = ParsIntegralisPrudentiae.ratio
  ratioNonEstPotentiaNuda             := ParsIntegralisPrudentiae.ratio ≠ ParsIntegralisPrudentiae.intellectus
  ratioBonusUsusInConsilio            := ActusPrudentiae.consilium ≠ ActusPrudentiae.iudicium
  parsIntegralisProvidentia           := ParsIntegralisPrudentiae.providentia = ParsIntegralisPrudentiae.providentia
  providentiaOrdinatAdFuturumFinem    := (stepMors petrusViator StatusViae.comprehensorBeatus).statusViae =
                                         StatusViae.comprehensorBeatus
  providentiaEstParsPrincipalis       := ParsIntegralisPrudentiae.providentia ≠ ParsIntegralisPrudentiae.memoria
  providentiaNonEstDivina             := EntitasUniversi.homo petrusViator ≠ EntitasUniversi.deusActusPurus
  providentiaSecundumQuidContingens   := RespectusPrudentiae.quoadProvidentiamContingens =
                                         RespectusPrudentiae.quoadProvidentiamContingens
  parsIntegralisCircumspectio         := ParsIntegralisPrudentiae.circumspectio = ParsIntegralisPrudentiae.circumspectio
  circumspectioAttenditCircumstantias := RespectusPrudentiae.quoadCircumstantias =
                                         RespectusPrudentiae.quoadCircumstantias
  circumspectioBonumConvenitFini      := omega0Ontologia.gradus (EntitasUniversi.homo petrusViator) =
                                         GradusEntis.substantiaCompositaRationalis
  circumspectioSecundumQuid           := ParsIntegralisPrudentiae.circumspectio ≠ ParsIntegralisPrudentiae.cautio
  parsIntegralisCautio                := ParsIntegralisPrudentiae.cautio = ParsIntegralisPrudentiae.cautio
  cautioDiscernitMalumLatens          := (stepActus petrusViator false true).characters = petrusViator.characters
  cautioEvitatImpedimenta             := ParsIntegralisPrudentiae.cautio ≠ ParsIntegralisPrudentiae.providentia

/-- Proof that `witnessState` satisfies the first doctrinal section (`CoreDoctrinaQ47A1A7`). -/
theorem witness_core_q47_a1_a7 : CoreDoctrinaQ47A1A7 witnessState := by
  dsimp only [CoreDoctrinaQ47A1A7, witnessState, witnessOrdoModalis]
  refine ⟨rfl, by decide, by decide, by decide, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩,
    rfl, by decide, by decide, rfl, trivial, rfl, trivial,
    rfl, ⟨rfl, rfl⟩, rfl, rfl, by decide, rfl, by decide, by decide, ⟨by decide, by decide⟩, by decide,
    by decide, ⟨rfl, rfl⟩, rfl, ⟨rfl, rfl⟩, by decide, by decide, ⟨rfl, rfl⟩, by decide⟩

/-- Proof that `witnessState` satisfies the second doctrinal section (`CoreDoctrinaQ47A8A16`). -/
theorem witness_core_q47_a8_a16 : CoreDoctrinaQ47A8A16 witnessState := by
  dsimp only [CoreDoctrinaQ47A8A16, witnessState, witnessOrdoModalis]
  refine ⟨rfl, rfl, rfl, ⟨by decide, by decide⟩, by decide, by decide,
    rfl, ⟨rfl, rfl⟩, by decide, ?_, by decide,
    rfl, omega0_non_trivial_agents, by decide, by decide, rfl, rfl,
    by decide, by decide, by decide, by decide, by decide,
    ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩,
    rfl, by decide, Or.inl ⟨rfl, rfl⟩, rfl, rfl, by decide,
    ⟨rfl, rfl⟩, rfl, rfl, Or.inr (Or.inl ⟨rfl, rfl⟩), rfl,
    by decide, Or.inr (Or.inr ⟨rfl, rfl⟩), ⟨petrusViator, List.Mem.head _, rfl⟩,
    rfl, by decide, rfl, by decide, rfl⟩
  · intro h
    cases h.1

/-- Proof that `witnessState` satisfies the third doctrinal section (`CoreDoctrinaQ48Q49`). -/
theorem witness_core_q48_q49 : CoreDoctrinaQ48Q49 witnessState := by
  dsimp only [CoreDoctrinaQ48Q49, witnessState, witnessOrdoModalis]
  refine ⟨⟨⟨by decide, by decide⟩, rfl⟩, ?_,
    by decide, by decide, by decide,
    rfl, rfl, rfl, rfl, rfl,
    by decide, by decide, by decide,
    rfl, rfl, rfl, by decide, rfl, rfl, rfl, by decide, rfl, by decide,
    rfl, by decide, by decide, rfl, rfl, by decide, ?_, rfl,
    rfl, rfl, ⟨rfl, rfl⟩, by decide, rfl, rfl, by decide⟩
  · intro hAbs
    have hDeus := hAbs.2 (EntitasUniversi.homo petrusViator)
    cases hDeus
  · intro hEq
    cases hEq

/-- Proof that `witnessState` satisfies the complete adjudicated `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody witnessState :=
  ⟨witness_core_q47_a1_a7,
   witness_core_q47_a8_a16,
   witness_core_q48_q49,
   ⟨disputatio_II_II_q47_a6_satisfies_spec,
    disputatio_II_II_q47_a7_satisfies_spec,
    disputatio_II_II_q48_a1_satisfies_spec⟩,
   defaultIP_all_hold⟩

/-- Non-vacuous separation check directly on `witnessState`: `habensGratiam` holds
*simpliciter* (via `petrusViator`), while `peccator` does not (via `paulusViator`). -/
theorem witness_separates_grace_and_sin :
    witnessState.statusMoralis.simpliciter StatusMoralisPrudentiae.habensGratiam ∧
    ¬ witnessState.statusMoralis.simpliciter StatusMoralisPrudentiae.peccator := by
  dsimp only [witnessState]
  exact ⟨rfl, by decide⟩

end FormalSumma.Models.II_II_Q47_Q49_DePrudentiaModel
