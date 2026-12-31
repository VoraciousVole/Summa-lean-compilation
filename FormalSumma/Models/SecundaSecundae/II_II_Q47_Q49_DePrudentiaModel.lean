import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q47_Q49_DePrudentia

/-!
@provenance st_id="II-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "RatioPractica", "Consilium", "Habitus", "Virtus", "MediumRationis", "BonumCommune", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Conveniens", "Synderesis", "Providentia", "Sollicitudo"]
@english_summary "Canonical Ω₀-grounded witness model for ST II-II qq. 47-49 (De Prudentia) using omega0OrdoModalis, omega0Ontologia, petrusViator, paulusViator, and stepGratia paulusViator."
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

/-- Newly justified state of `paulusViator` (`sanctifyingGrace = true`, `charity = true`,
    `infusedVirtues = true`, yet `acquiredJustice = false`), witnessing `ST II-II, q. 47, a. 14`
    (possessing infused prudence *simpliciter* while lacking acquired expedition in secular business). -/
def paulusIustificatusSimplex : RationalAgentState := stepGratia paulusViator

/-- Accidental habits, cognitive principles, and causal factors inhering in `Ω₀` agents. -/
inductive FibraPrudentiae where
  | prudentiaPetri
  | synderesisNaturalis
  | iustitiaMoralisPetri
  | arsAedificatoria
  | sollicitudoInordinata
  | causaOblivionis
  | passioCorruptrix
  deriving DecidableEq, Repr

/-- Carrier extending `EntitasUniversi` with accidental habit/cause fibers grounded in `Ω₀`. -/
inductive CarrierPrudentiae where
  | univ (e : EntitasUniversi)
  | fibra (f : FibraPrudentiae)
  deriving DecidableEq, Repr

/-- `@non_trivial_witness`: Domain non-triviality in `Ω₀` (`petrusViator ≠ paulusViator`). -/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 :=
  ⟨omega0_non_trivial_agents, by decide⟩

/-- Canonical `II_II_Q47_Q49_DePrudentiaState CarrierPrudentiae` instantiated semantically over `Ω₀`,
    `omega0OrdoModalis`, `omega0Ontologia`, `petrusViator`, `paulusViator`, and `paulusIustificatusSimplex`. -/
def witnessState : II_II_Q47_Q49_DePrudentiaState CarrierPrudentiae where
  ordoModalis := omega0OrdoModalis
  ip          := defaultIP
  principiaPrimaPractica := {
    quoadSe  := petrusViator.graceAndHabits.synderesis = true ∧
                paulusViator.graceAndHabits.synderesis = true
    quoadNos := ∃ s ∈ Ω₀.agents, s.graceAndHabits.synderesis = true
  }

  numObjections    := canonNumObjections
  numSedContra     := canonNumSedContra
  directRespondeo  := canonDirectRespondeo
  disputatioEdge   := canonDisputatioEdge
  disputatioA6Map  := mappatioA6
  disputatioA7Map  := mappatioA7
  disputatioQ48Map := disputatio_q48_a1

  inFacultate := {
    simpliciter  := fun f => f = .ratioPractica
    secundumQuid := fun r f =>
      (r = .quoadMotumVoluntatis ∧ f = .voluntas) ∨
      (r = .quoadPrincipiaUniversalia ∧ f = .ratioSpeculativa)
  }
  estPrudentia := fun x =>
    x = .fibra .prudentiaPetri ∧ petrusViator.graceAndHabits.infusedVirtues = true
  praesupponitRectitudinemAppetitus := fun x =>
    x = .fibra .prudentiaPetri ∧ petrusViator.graceAndHabits.acquiredJustice = true
  ratioRectaeRationisAgibilium := ratioRectaeRationisAgibiliumCanonical
  ratioObiecti := fun x =>
    match x with
    | .fibra .prudentiaPetri       => ratioRectaeRationisAgibiliumCanonical
    | .fibra .arsAedificatoria     => ratioFactibilis
    | .fibra .iustitiaMoralisPetri => ratioVirtutisMoralis
    | _                            => ratioSpeculabilis
  ordinatGenusActus := fun x g =>
    x = .fibra .prudentiaPetri ∧ g = .actusHumanus
  cognoscitAmbitum := fun x _ =>
    x = .fibra .prudentiaPetri ∧ omega0Ontologia.formaSubstantialis (.homo petrusViator)
  utiturSensuInterno := fun x f =>
    x = .fibra .prudentiaPetri ∧ f = .visCogitativa ∧ omega0Ontologia.materiaPrima (.homo petrusViator)

  estVirtusMoralis := fun x =>
    x = .fibra .iustitiaMoralisPetri ∧ petrusViator.graceAndHabits.acquiredJustice = true
  estArsFactibilium := fun x => x = .fibra .arsAedificatoria
  estHabitusOperativus := fun x =>
    x = .fibra .prudentiaPetri ∨ x = .fibra .arsAedificatoria ∨ x = .fibra .iustitiaMoralisPetri
  confertRectumUsum := fun x =>
    (x = .fibra .prudentiaPetri ∨ x = .fibra .iustitiaMoralisPetri) ∧
    petrusViator.graceAndHabits.charity = true
  estVirtusIntellectualisSpecialis := fun x =>
    x = .fibra .prudentiaPetri ∧ petrusViator.graceAndHabits.synderesis = true

  estSynderesis := fun x =>
    x = .fibra .synderesisNaturalis ∧ petrusViator.graceAndHabits.synderesis = true
  praestituitFinemMoralibus := fun s v =>
    s = .fibra .synderesisNaturalis ∧ v = .fibra .iustitiaMoralisPetri
  disponitEaQuaeSuntAdFinem := fun p v =>
    p = .fibra .prudentiaPetri ∧ v = .fibra .iustitiaMoralisPetri
  constituitMedium := fun p v m =>
    p = .fibra .prudentiaPetri ∧ v = .fibra .iustitiaMoralisPetri ∧ m = .mediumRationis
  ordinatAdConformitatemRationis := fun p v =>
    p = .fibra .prudentiaPetri ∧ v = .fibra .iustitiaMoralisPetri
  qualificatioPrudentiae := {
    simpliciter := fun x =>
      match x with
      | .fibra .prudentiaPetri => petrusViator.graceAndHabits.charity = true
      | .univ (.homo s)        => s.graceAndHabits.sanctifyingGrace = true
      | _                      => False
    secundumQuid := fun r x =>
      match r, x with
      | .quoadImperiumVirtutis, .fibra .prudentiaPetri =>
          petrusViator.graceAndHabits.acquiredJustice = true
      | .quoadRegimenMultitudinis, .fibra .prudentiaPetri =>
          petrusViator.ecclesialBonds.jurisdiction = true
      | .quoadSubditosParticipative, .univ (.homo s) =>
          s.ecclesialBonds.jurisdiction = false ∧ s.graceAndHabits.synderesis = true
      | .quoadFinemParticularem, .univ (.homo s) =>
          s.graceAndHabits.synderesis = true
      | .quoadAptitudinemNaturalem, .fibra .prudentiaPetri =>
          petrusViator.graceAndHabits.synderesis = true
      | .quoadProvidentiamContingens, .fibra .prudentiaPetri =>
          petrusViator.statusViae = .inVia
      | _, _ => False
  }

  elicitaActus := fun p _ => p = .fibra .prudentiaPetri
  estActusPrincipalis := fun a => a == .praeceptum
  includitSollicitudinemRectam := fun p => p = .fibra .prudentiaPetri
  vigilantiaAdExecutionem := fun p =>
    p = .fibra .prudentiaPetri ∧ petrusViator.statusViae = .inVia
  estSollicitudo := {
    simpliciter  := fun p => p = .fibra .prudentiaPetri
    secundumQuid := fun r x =>
      (r = .quoadSollicitudinemRectam ∧ x = .fibra .prudentiaPetri) ∨
      (r = .quoadSollicitudinemInordinatam ∧ x = .fibra .sollicitudoInordinata)
  }
  pertinetAdPrudentiam := fun x => x = .fibra .prudentiaPetri

  finisSpeciei := fun s =>
    match s with
    | .monastica  => .bonumProprium
    | .oeconomica => .bonumDomesticum
    | .regnativa  => .bonumCommuneCivitatis
    | .politica   => .bonumCommuneCivitatis
    | .militaris  => .bonumMilitareDefensionis
  eademSpecie := fun a b => a = b
  distinctioSpeciei := {
    idemRe           := fun _ _ => petrusViator.statusViae = paulusViator.statusViae
    differensRatione := fun a b => a ≠ b
  }
  estPrinceps := fun x =>
    x = .univ (.homo petrusViator) ∧ petrusViator.ecclesialBonds.jurisdiction = true
  estSubditus := fun x =>
    x = .univ (.homo paulusViator) ∧ paulusViator.ecclesialBonds.jurisdiction = false
  habetSpeciemPrudentiae := fun x sp =>
    match x, sp with
    | .univ (.homo s), .regnativa => s.ecclesialBonds.jurisdiction = true
    | .univ (.homo s), .politica  => s.ecclesialBonds.jurisdiction = false ∧ s.graceAndHabits.synderesis = true
    | _, _                        => False

  estPeccator := fun x =>
    x = .univ (.homo paulusViator) ∧ paulusViator.graceAndHabits.sanctifyingGrace = false
  habetGradumVeritatis := fun x g =>
    match x, g with
    | .univ (.homo s), .prudentiaVeraPerfecta   => s.graceAndHabits.charity = true
    | .univ (.homo s), .prudentiaVeraImperfecta => s.graceAndHabits.synderesis = true
    | .univ (.homo s), .prudentiaFalsa          => s.graceAndHabits.charity = false
    | _, _                                      => False
  habetGratiam := fun x =>
    (x = .univ (.homo petrusViator) ∧ petrusViator.graceAndHabits.sanctifyingGrace = true) ∨
    (x = .univ (.homo paulusIustificatusSimplex) ∧ paulusIustificatusSimplex.graceAndHabits.sanctifyingGrace = true)
  habetCaritatem := fun x =>
    match x with
    | .univ (.homo s) => s.graceAndHabits.charity = true
    | _               => False
  connexaCumCaritate := fun x =>
    match x with
    | .univ (.homo s) => s.graceAndHabits.charity = true ∧ s.graceAndHabits.infusedVirtues = true
    | _               => False
  habetPrudentiamInfusam := {
    simpliciter := fun x =>
      match x with
      | .univ (.homo s) => s.graceAndHabits.infusedVirtues = true ∧ s.graceAndHabits.sanctifyingGrace = true
      | _               => False
    secundumQuid := fun r x =>
      match r, x with
      | .quoadStatumGratiae, .univ (.homo s)          => s.graceAndHabits.sanctifyingGrace = true
      | .quoadExpeditamNegotiationem, .univ (.homo s) => s.graceAndHabits.acquiredJustice = true
      | _, _                                          => False
  }
  origoPrudentiaeAcquisitae := fun _ => .acquisitaPerDoctrinamEtExperientiam

  habetOblivionem            := fun c => c = .fibra .causaOblivionis
  habetPassionemCorruptricem := fun c => c = .fibra .passioCorruptrix
  perditurPer := fun m p c =>
    m = .perAccidens ∧ p = .fibra .prudentiaPetri ∧ c = .fibra .causaOblivionis
  impediturPer := fun m p c =>
    m = .perAccidens ∧ p = .fibra .prudentiaPetri ∧ c = .fibra .causaOblivionis
  corrumpiturPer := fun m p c =>
    m = .perSe ∧ p = .fibra .prudentiaPetri ∧ c = .fibra .passioCorruptrix ∧
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  conservaturPerRectitudinemAppetitus := fun p =>
    p = .fibra .prudentiaPetri ∧ petrusViator.graceAndHabits.acquiredJustice = true

  habetGenusPartis             := fun p _ => p = .fibra .prudentiaPetri
  assignatioIntegralis         := fun _ => petrusViator.statusViae = .inVia
  assignatioSubiectiva         := fun _ => Ω₀.agents.length > 1
  assignatioPotentialis        := fun _ => petrusViator.graceAndHabits.synderesis = true
  munusIntegrale               := canonMunusIntegrale
  estPotentiaAnimaeNuda        := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
  qualificatioIntegralis := {
    simpliciter  := fun _ => petrusViator.graceAndHabits.infusedVirtues = true
    secundumQuid := fun r i =>
      (r = .quoadIntellectumFinium ∧ i = .intellectus) ∨
      (r = .quoadCircumstantias ∧ i = .circumspectio)
  }
  estParsIntegralisPrincipalis := fun i => i = .providentia
  ordinatPraesentiaAdFutura    := fun i => i = .providentia
  estProvidentiaDivina         := fun x => x = .univ .deusActusPurus

private theorem witness_core_a1_a8 : CoreDoctrinaQ47A1A8 witnessState := by
  dsimp only [CoreDoctrinaQ47A1A8, witnessState]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact ⟨rfl, by decide, Or.inl ⟨rfl, rfl⟩, by decide,
      ⟨.fibra .prudentiaPetri, rfl, rfl⟩, fun _ hp => ⟨hp.1, rfl⟩⟩
  · refine ⟨by decide, Or.inr ⟨rfl, rfl⟩, rfl, ?_⟩
    intro p hp; rw [hp.1]
    exact ⟨rfl, ⟨rfl, rfl⟩, fun h => GenusActus.noConfusion h.2⟩
  · intro p hp; rw [hp.1]
    exact ⟨⟨rfl, trivial⟩, ⟨rfl, trivial⟩, ⟨rfl, rfl, trivial⟩⟩
  · refine ⟨⟨.fibra .arsAedificatoria, rfl⟩, ?_, ?_⟩
    · intro a ha; rw [ha]
      refine ⟨Or.inr (Or.inl rfl), ?_, rfl⟩
      rintro ⟨(h1 | h2), _⟩
      · exact absurd h1 (by decide)
      · exact absurd h2 (by decide)
    · intro p hp; rw [hp.1]
      exact ⟨Or.inl rfl, ⟨Or.inl rfl, rfl⟩, ⟨rfl, rfl⟩, by decide,
        fun h => absurd h.1 (by decide)⟩
  · refine ⟨⟨.fibra .iustitiaMoralisPetri, rfl, rfl⟩,
      ⟨.fibra .synderesisNaturalis, rfl, rfl⟩, ⟨rfl, rfl⟩, ?_, ?_⟩
    · intro p v hp hv; rw [hp.1, hv.1]
      exact ⟨fun h => absurd h.1 (by decide), ⟨rfl, rfl⟩⟩
    · intro syn v hsyn hv; rw [hsyn.1, hv.1]
      exact ⟨rfl, rfl⟩
  · intro p v hp hv; rw [hp.1, hv.1]
    exact ⟨⟨rfl, rfl, rfl⟩, fun h => MediumVirtutis.noConfusion h.2.2, ⟨rfl, rfl⟩, rfl⟩
  · exact ⟨fun _ hp => ⟨hp.1, hp.1, hp.1⟩, rfl, rfl, rfl⟩

private theorem witness_core_a9_a16 : CoreDoctrinaQ47A9A16 witnessState := by
  dsimp only [CoreDoctrinaQ47A9A16, witnessState]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q47.a9
    refine ⟨?_, ⟨.fibra .sollicitudoInordinata, Or.inr ⟨rfl, rfl⟩⟩, ?_⟩
    · intro p hp; rw [hp.1]
      exact ⟨rfl, ⟨rfl, rfl⟩, Or.inl ⟨rfl, rfl⟩, rfl⟩
    · intro x hx
      rcases hx with ⟨hr, _⟩ | ⟨_, rfl⟩
      · cases hr
      · exact ⟨by decide, fun h => absurd h.1 (by decide)⟩
  · -- q47.a10 & a11
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, by decide, by decide, by decide, rfl, by decide⟩
    intro p hp; rw [hp.1]; rfl
  · -- q47.a12
    exact ⟨⟨.univ (.homo petrusViator), ⟨rfl, rfl⟩, rfl⟩,
      ⟨.univ (.homo paulusViator), ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩⟩
  · -- q47.a13
    refine ⟨⟨.univ (.homo paulusViator), rfl, rfl⟩, ?_,
      ⟨.univ (.homo paulusViator), ⟨rfl, rfl⟩, rfl⟩,
      ⟨.univ (.homo paulusViator), ⟨rfl, rfl⟩, rfl⟩⟩
    intro pec hpec
    rw [hpec.1]
    exact ⟨fun h => Bool.noConfusion h, fun h => Bool.noConfusion h, rfl⟩
  · -- q47.a14
    refine ⟨⟨.univ (.homo petrusViator), Or.inl ⟨rfl, rfl⟩⟩, ?_,
      ⟨.univ (.homo paulusIustificatusSimplex), Or.inr ⟨rfl, rfl⟩, fun h => Bool.noConfusion h⟩⟩
    intro x hx
    rcases hx with ⟨rfl, _⟩ | ⟨rfl, _⟩
    · exact ⟨rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, rfl⟩
    · exact ⟨rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, rfl⟩
  · -- q47.a15
    refine ⟨⟨petrusViator, List.Mem.head _, rfl⟩, ?_⟩
    intro p hp; rw [hp.1]; exact ⟨rfl, rfl⟩
  · -- q47.a16
    refine ⟨⟨.fibra .causaOblivionis, rfl⟩, ⟨.fibra .passioCorruptrix, rfl⟩, ?_⟩
    intro p hp; rw [hp.1]
    refine ⟨⟨rfl, rfl⟩, ?_, ?_⟩
    · intro c hc; rw [hc]
      exact ⟨fun h => CausalitasModus.noConfusion h.1, ⟨rfl, rfl, rfl⟩⟩
    · intro c hc; rw [hc]
      exact ⟨rfl, rfl, rfl, rfl⟩

private theorem witness_core_q48_q49 : CoreDoctrinaQ48Q49 witnessState := by
  dsimp only [CoreDoctrinaQ48Q49, witnessState]
  refine ⟨⟨fun _ _ hp => hp.1, fun _ => rfl, fun _ => by decide, fun _ => rfl,
    ⟨fun _ => rfl, fun _ => by decide, fun _ => rfl⟩, id⟩,
    ⟨fun _ => rfl, fun h => h rfl, fun h => h rfl, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩,
     rfl, rfl, fun _ hi h => hi h, rfl, ?_⟩⟩
  intro p hp; rw [hp.1]
  exact ⟨fun h => CarrierPrudentiae.noConfusion h, rfl⟩

/-- Proof that `witnessState` satisfies the complete adjudicated `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody witnessState :=
  ⟨witness_core_a1_a8,
   witness_core_a9_a16,
   witness_core_q48_q49,
   ⟨fun _ => rfl, fun _ => rfl, fun _ _ => rfl, fun _ _ _ => rfl,
    fun _ => rfl, fun _ => rfl, fun _ => rfl⟩,
   defaultIP_all_hold⟩

end FormalSumma.Models.II_II_Q47_Q49_DePrudentiaModel
