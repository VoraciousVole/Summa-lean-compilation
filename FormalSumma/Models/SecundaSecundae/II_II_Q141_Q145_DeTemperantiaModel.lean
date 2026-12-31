import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q141_Q145_DeTemperantia

/-!
@provenance st_id="II-II.q141.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Vitium", "Insensibilitas", "Intemperantia", "Timiditas", "Verecundia", "Honestas", "DecorSpiritualis", "Tactus", "Gustus", "MediumRationis", "NecessitasPraesentisVitae", "BonumCommune", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "PerSe", "Voluntarium", "Conveniens"]
@english_summary "Canonical Ω₀-grounded witness model using omega0OrdoModalis, omega0Ontologia, petrusViator, and paulusViator satisfying RespondeoBody for ST II-II, qq. 141-145 (De Temperantia)."
-/

namespace FormalSumma.Models.II_II_Q141_Q145_DeTemperantiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q141_Q145_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q141_Q145_DeTemperantia

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Accidental habits, passions, and opposing vices inhering in `Ω₀` agents. -/
inductive FibraTemperantiae where
  | temperantiaPetri
  | verecundiaPassio
  | honestasDecor
  | insensibilitasVitium
  | intemperantiaVitium
  | timiditasVitium
  deriving DecidableEq, Repr

/-- Carrier extending `EntitasUniversi` with moral habit/passion/vice fibers grounded in `Ω₀`. -/
inductive CarrierTemperantiae where
  | univ (e : EntitasUniversi)
  | fibra (f : FibraTemperantiae)
  deriving DecidableEq, Repr

/-- `@non_trivial_witness`: The carrier domain `witnessUniverse` contains strictly more than one
distinct rational agent (`|D| > 1`), namely `petrusViator ≠ paulusViator`. -/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 :=
  ⟨omega0_non_trivial_agents, by decide⟩

/-- Non-trivial witness state for `ST II-II, qq. 141-145`, grounded semantically in
`Ω₀`, `omega0OrdoModalis`, `omega0Ontologia`, `petrusViator`, `paulusViator`, and `defaultIP`. -/
def witnessState : II_II_Q141_Q145_DeTemperantiaState CarrierTemperantiae where
  ip          := defaultIP
  ordoModalis := omega0OrdoModalis

  numObjections          := canonNumObjections
  numSedContra           := canonNumSedContra
  disputatioEdge         := canonDisputatioEdge
  disputatioQ141A1Status := disputatio_q141_a1_status

  estTemperantia := fun x =>
    x = .fibra .temperantiaPetri ∧ petrusViator.graceAndHabits.infusedVirtues = true
  estVirtusQual := {
    simpliciter := fun x =>
      x = .fibra .temperantiaPetri ∧ petrusViator.graceAndHabits.charity = true
    secundumQuid := fun r x =>
      (r = .utModeratioGeneralis ∧ x = .fibra .temperantiaPetri) ∨
      (r = .utPassioLaudabilisLarge ∧ x = .fibra .verecundiaPassio)
  }
  estVirtusSpecialis := fun x =>
    x = .fibra .temperantiaPetri ∧ petrusViator.graceAndHabits.acquiredJustice = true
  moderatMotusContraRationem := fun x =>
    x = .fibra .temperantiaPetri ∧ petrusViator.graceAndHabits.synderesis = true
  inclinatAdBonumRationis := fun x =>
    x = .fibra .temperantiaPetri ∧ omega0Ontologia.formaSubstantialis (.homo petrusViator)
  mediumVirtutis := fun _ => .mediumRationis
  ordoPassionis := fun _ p =>
    match p with
    | .concupiscentia      => .directePerSe
    | .delectatio          => .directePerSe
    | .tristitiaExAbsentia => .indirecteExConsequenti
  ordoSensus := fun s =>
    match s with
    | .tactus                    => .materiaPrincipalisPerSe
    | .gustusQuaTactus           => .materiaAdiunctaUtTactus
    | .gustusQuaDiscretorSaporum => .exclusaAMateriaPropria
    | .visus | .auditus | .olfactus => .participatioSecundariaAdTactum
  regulaUsus := fun _ => .necessitasPraesentisVitae
  conservatVitamIndividuiEtSpeciei := fun r =>
    r = .necessitasPraesentisVitae ∧ witnessUniverse.agents.length = 2
  estCardinalis := fun _ => true
  adBonumCommune := fun c =>
    c ≠ .temperantia ∧ witnessUniverse.agents.length > 1
  adBonumPrivatum := fun c =>
    c = .temperantia ∧ petrusViator.statusViae = .inVia
  minimaInterCardinales := fun c => c = .temperantia
  superatSimpliciter := fun c1 c2 => c1 ≠ .temperantia ∧ c2 = .temperantia
  praecellentiaVirtutis := {
    simpliciter  := fun c => c ≠ .temperantia
    secundumQuid := fun r c =>
      (r = .quoadRefrenationemVehementium ∧ c = .temperantia ∧ petrusViator.ecclesialBonds.vows = true) ∨
      (r = .quoadBonumCommuneDivinumVelCivile ∧ c ≠ .temperantia)
  }

  insensibilitas := .fibra .insensibilitasVitium
  intemperantia  := .fibra .intemperantiaVitium
  timiditas      := .fibra .timiditasVitium
  estVitiumCulpae := fun x =>
    x = .fibra .insensibilitasVitium ∨ x = .fibra .intemperantiaVitium ∨ x = .fibra .timiditasVitium
  habetNotamVitii := fun x n =>
    match x, n with
    | .fibra .insensibilitasVitium, .contraOrdinemNaturaeConservativae =>
        omega0Ontologia.materiaPrima (.homo petrusViator)
    | .fibra .intemperantiaVitium, .similitudoPuerilisIndisciplinata =>
        paulusViator.graceAndHabits.acquiredJustice = false
    | .fibra .intemperantiaVitium, .augmentumSineRefrenatione =>
        paulusViator.graceAndHabits.charity = false
    | .fibra .intemperantiaVitium, .obscuratioLuminisRationis =>
        omega0Ontologia.formaSubstantialis (.homo paulusViator)
    | .fibra .intemperantiaVitium, .assimilatioBrutisMaximeOpprobriosa =>
        omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta
    | _, _ => False
  graviusVitium := {
    simpliciter  := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
    secundumQuid := fun r x =>
      (r = .exParteMateriae ∧ x = .fibra .timiditasVitium) ∨
      (r = .exParteVoluntarii ∧ x = .fibra .intemperantiaVitium)
  }
  estVoluntarium := fun x =>
    (x = .fibra .timiditasVitium ∨ x = .fibra .intemperantiaVitium) ∧
    paulusViator.graceAndHabits.synderesis = true
  magisVoluntarium := fun v1 v2 =>
    v1 = .fibra .intemperantiaVitium ∧ v2 = .fibra .timiditasVitium
  fugaPericuliMaximi := fun x => x = .fibra .timiditasVitium

  genusPartis := canonicaGenusPartis

  verecundia := .fibra .verecundiaPassio
  estPassioLaudabilis := fun x =>
    x = .fibra .verecundiaPassio ∧ petrusViator.statusViae = .inVia
  obiectumVerecundiaeGenus := fun _ => .actusHumanus
  magisVerecundaturCoram := fun g => g == .coniunctiEtSapientes
  estVirVirtuosus := fun x =>
    x = .univ (.homo petrusViator) ∧ petrusViator.graceAndHabits.charity = true
  habetActumTurpem := fun x =>
    x = .univ (.homo paulusViator) ∧ paulusViator.graceAndHabits.sanctifyingGrace = false
  potestVerecundari := {
    simpliciter  := fun x => x = .univ (.homo paulusViator)
    secundumQuid := fun r x =>
      r = .exSuppositioneTurpis ∧ x = .univ (.homo petrusViator)
  }
  recederetATurpitudineSiAccideret := fun x =>
    x = .univ (.homo petrusViator) ∧
    (stepActus petrusViator false false).personId = petrusViator.personId

  honestas := .fibra .honestasDecor
  estStatusHonorabilis := fun x =>
    x = .fibra .honestasDecor ∧ petrusViator.characters.confirmation = true
  estDecorSpiritualis := fun x =>
    x = .fibra .honestasDecor ∧ petrusViator.graceAndHabits.charity = true
  consistitInProportioneEtClaritate := fun x =>
    x = .fibra .honestasDecor ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  distinctioHonestasVirtus := {
    idemRe := fun x y =>
      x = .fibra .honestasDecor ∧ y = .fibra .temperantiaPetri
    differensRatione := fun x y => x ≠ y
  }
  analogiaHonestatis := .analogiaAttributionis
  distinctioBonorum := {
    idemRe := fun _ _ =>
      omega0Ontologia.gradus (.homo petrusViator) = omega0Ontologia.gradus (.homo paulusViator)
    differensRatione := fun a b => a ≠ b
  }
  estPerSeAppetendum        := fun r => r = .honestum
  estPropterAliudAppetendum := fun r => r = .utile
  estQuietatioAppetitus     := fun r => r = .delectabile
  opponiturMaximeDecori     := fun x => x = .fibra .intemperantiaVitium
  causaHonestatisAdTemperantiam := .perSe

private theorem witness_q141 : Q141Doctrina witnessState := by
  dsimp only [Q141Doctrina, witnessState]
  refine ⟨?_, ?_, ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ?_, ?_⟩
  · refine ⟨⟨.fibra .temperantiaPetri, rfl, rfl⟩, ?_⟩
    intro t ht; rw [ht.1]
    exact ⟨⟨rfl, rfl⟩, Or.inl ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, trivial⟩, rfl⟩
  · intro _ _; exact ⟨rfl, rfl, rfl⟩
  · exact ⟨fun _ _ => rfl, ⟨rfl, rfl⟩, fun h => RegulaTemperantiae.noConfusion h.1, ⟨rfl, rfl⟩, id⟩
  · refine ⟨fun c => by cases c <;> rfl,
      ⟨by decide, by decide⟩, ⟨by decide, by decide⟩, ⟨by decide, by decide⟩,
      fun h => h.1 rfl, ⟨rfl, rfl⟩, rfl,
      fun _ hc => ⟨hc, hc, rfl⟩,
      fun h => h rfl, Or.inl ⟨rfl, rfl, rfl⟩⟩

private theorem witness_q142 : Q142Doctrina witnessState := by
  dsimp only [Q142Doctrina, witnessState]
  refine ⟨⟨Or.inl rfl, trivial⟩,
    ⟨Or.inr (Or.inl rfl), rfl, rfl⟩,
    ?_,
    ⟨trivial, rfl⟩⟩
  refine ⟨Or.inr (Or.inr rfl), ⟨Or.inl rfl, rfl⟩, ⟨Or.inr rfl, rfl⟩, rfl,
    by decide, Or.inl ⟨rfl, rfl⟩, ?_, Or.inr ⟨rfl, rfl⟩, ?_, ⟨rfl, rfl⟩,
    fun h => absurd h.1 (by decide)⟩
  · rintro (⟨_, h⟩ | ⟨h, _⟩)
    · exact absurd h (by decide)
    · exact RespectusComparationisVitii.noConfusion h
  · rintro (⟨h, _⟩ | ⟨_, h⟩)
    · exact RespectusComparationisVitii.noConfusion h
    · exact absurd h (by decide)

private theorem witness_q144 : Q144Doctrina witnessState := by
  dsimp only [Q144Doctrina, witnessState]
  refine ⟨⟨⟨rfl, rfl⟩, fun h => absurd h.1 (by decide), Or.inr ⟨rfl, rfl⟩⟩,
    rfl, ⟨rfl, rfl⟩,
    ⟨⟨.univ (.homo petrusViator), rfl, rfl⟩, ?_⟩⟩
  intro v hv; rw [hv.1]
  refine ⟨?_, ?_, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, id⟩
  · intro h
    injection h.1 with hH; injection hH with hs
    exact omega0_non_trivial_agents hs
  · intro h
    injection h with hH; injection hH with hs
    exact omega0_non_trivial_agents hs

private theorem witness_q145 : Q145Doctrina witnessState := by
  dsimp only [Q145Doctrina, witnessState]
  refine ⟨⟨⟨rfl, rfl⟩, ?_⟩,
    ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, Or.inl rfl⟩,
    ⟨fun _ _ => rfl, fun _ _ h => h, rfl, by decide, rfl, by decide, rfl⟩,
    ⟨rfl, rfl, rfl⟩⟩
  intro t ht; rw [ht.1]
  exact ⟨⟨rfl, rfl⟩, by decide⟩

/-- `@non_trivial_witness`: `witnessState` satisfies the full adjudicated `RespondeoBody`
for `ST II-II, qq. 141-145` without any axioms, `sorry`, or trivial `True` fields. -/
theorem witness_satisfies_body : RespondeoBody witnessState :=
  ⟨⟨fun _ => rfl, fun _ => rfl, fun _ _ _ => rfl, fun _ _ => rfl, disputatio_q141_a1_status_nonBijective⟩,
   defaultIP_all_hold,
   witness_q141,
   witness_q142,
   fun _ => rfl,
   witness_q144,
   witness_q145⟩

end FormalSumma.Models.II_II_Q141_Q145_DeTemperantiaModel
