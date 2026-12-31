import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q66_Q67_DeBaptismoEtConfirmatione

/-!
@provenance st_id="III.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Ablutio", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis", "CausaPrincipalis", "CausaInstrumentalis", "Substantia", "Accidens", "Conveniens", "Simpliciter", "SecundumQuid", "NecessariumExSuppositione", "NecessariumAbsolute", "PersonaDivina", "Ratio", "Intentio", "Ius", "Fideiussor"]
@english_summary "Canonical witness model instantiating III_Q66_Q67_DeBaptismoEtConfirmationeState over the orthogonal Thomistic universe Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving satisfaction of RespondeoBody across all 20 articles of ST III, qq. 66-67."
-/

namespace FormalSumma.Models.III_Q66_Q67_DeBaptismoEtConfirmationeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q66_Q67_DeBaptismoEtConfirmatione
open FormalSumma.Adjudicated.III_Q66_Q67_DeBaptismoEtConfirmatione

/-- Canonical universe binding to the shared orthogonal product-state universe `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Certification that `witnessUniverse` equals `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Grounded proposition asserting `ActusPurus` simplicity in `omega0Ontologia`. -/
private abbrev groundedTrue : Prop :=
  omega0Ontologia.esseIdemCumEssentia EntitasUniversi.deusActusPurus

private theorem groundedTrue_holds : groundedTrue := rfl

/-- Three-tier modal order separating fittingness and suppositional necessity from absolute necessity. -/
private def baptismModalOrder : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/--
@non_trivial_witness
Carrier state for `ST III, qq. 66-67` grounded directly in `Ω₀` (`EntitasUniversi`,
`petrusViator`, `paulusViator`, `omega0Ontologia`). Distinguishes the exterior sign
(`albedoInhaerens`), the intermediate character-bearing subject (`homo paulusViator`,
baptized without sanctifying grace), and the graced subject (`homo petrusViator`,
presbyter in sanctifying grace), with Petrus acting as sponsor (*fideiussor*) for Paulus.
-/
def witnessState : III_Q66_Q67_DeBaptismoEtConfirmationeState where
  ip := defaultIP
  U := EntitasUniversi
  ordoModalis := baptismModalOrder
  ratioBaptismi := ⟨"ablutio_sacramentalis"⟩
  ratioAblutionis := ⟨"ablutio_sacramentalis"⟩
  triplexBaptismus := {
    sacramentumTantum := EntitasUniversi.albedoInhaerens
    resEtSacramentum  := EntitasUniversi.homo paulusViator
    resTantum         := EntitasUniversi.homo petrusViator
  }
  formaInNomineChristi := {
    simpliciter  := fun _ => False
    secundumQuid := fun r _ => r = RespectusSacramentalis.dispensatioPrimitiva
  }
  deNecessitateAblutionis := {
    simpliciter  := fun _ => False
    secundumQuid := fun g m =>
      g = GradusNecessitatisRitus.deSolemnitate ∧ m = ModusAblutionis.immersio
  }
  deNecessitateTrinaeImmersionis := {
    simpliciter  := fun _ => False
    secundumQuid := fun g _ => g = GradusNecessitatisRitus.deSolemnitate
  }
  excellentiaBaptismi := {
    simpliciter  := fun _ => False
    secundumQuid := fun r g =>
      (r = RespectusSacramentalis.quoadEffectumGratiae ∧ g = GenusBaptismi.sanguinis) ∨
      (r = RespectusSacramentalis.quoadRationemSacramenti ∧ g = GenusBaptismi.aquae)
  }
  officiumBaptizandi := {
    simpliciter  := fun c => c = ConditioMinistri.presbyter ∨ c = ConditioMinistri.episcopus
    secundumQuid := fun g c =>
      (g = GradusNecessitatisRitus.exUrgentiNecessitateLiceitatis ∧ c = ConditioMinistri.diaconus) ∨
      (g = GradusNecessitatisRitus.deSolemnitate ∧ c = ConditioMinistri.episcopus)
  }
  deNecessitateSuscipientis := {
    simpliciter  := fun _ => False
    secundumQuid := fun g _ => g = GradusNecessitatisRitus.deNecessitatePraecepti
  }
  baptismusEstAblutio := fun x => x = EntitasUniversi.albedoInhaerens
  estNudaAblutio := fun _ => False
  habetCharacterem := fun x =>
    match x with
    | .homo s => s.characters.baptism = true
    | _ => False
  confertGratiam := fun x =>
    match x with
    | .homo s => s.graceAndHabits.sanctifyingGrace = true
    | _ => False
  significatEtCausat := fun x y =>
    x = EntitasUniversi.albedoInhaerens ∧
    match y with
    | .homo s => s.graceAndHabits.sanctifyingGrace = true
    | _ => False
  virtusExPassioneChristi           := groundedTrue
  institutioInchoataInIordane       := groundedTrue
  obligatioPromulgataPostPassionem  := groundedTrue
  obligatioUniversalisAntePassionem := False
  aquaEstPropriaMateria          := groundedTrue
  aquaConveniensPropterAblutionem := groundedTrue
  aquaNecessariaExInstitutione   := groundedTrue
  materiaValida := fun s =>
    s = SpeciesAquae.aquaSimplex ∨ s = SpeciesAquae.aquaMixtaAccidentaliter
  formaInvocatPersonam := fun p =>
    p = PersonaDivina.pater ∨ p = PersonaDivina.filius ∨ p = PersonaDivina.spiritusSanctus
  formaSignificatAblutionem                   := groundedTrue
  formaDesignatMinistrumEtRecipientem         := groundedTrue
  formaTrinitariaConveniens                   := groundedTrue
  nomenChristiImpliciteSignificatTrinitatem   := groundedTrue
  formaInNomineChristiSineDispensationeValida := False
  formaInNomineChristiCumDispensationeValida  := groundedTrue
  ablutioDeNecessitate                := groundedTrue
  modusAblutionisValidus := fun m =>
    m = ModusAblutionis.immersio ∨ m = ModusAblutionis.infusio ∨ m = ModusAblutionis.aspersio
  immersioConveniens                  := groundedTrue
  immersioUnicusModusNecessarius      := False
  trinaImmersioConveniens             := groundedTrue
  trinaImmersioSignificatTrinitatem   := groundedTrue
  unaImmersioValida                   := groundedTrue
  trinaImmersioDeNecessitateValiditatis := False
  baptizatusValidus := fun x =>
    match x with
    | .homo s => s.characters.baptism = true
    | _ => False
  regeneratioUnica := fun x =>
    match x with
    | .homo s => s.characters.baptism = true
    | _ => False
  characterIndelebilis := fun x =>
    match x with
    | .homo s => s.characters.baptism = true
    | _ => False
  potestReiterari := fun _ => False
  morsChristiUnica := groundedTrue
  ritusEcclesiaeConveniens := groundedTrue
  estDeNecessitateValiditatis := fun e =>
    e = ElementumRitus.materiaAqua ∨ e = ElementumRitus.formaTrinitaria
  estSolemnitasRitus := fun e => e = ElementumRitus.ritusSolemnisEcclesiae
  omissioSolemnitatisInvalidat := False
  distinctionTriplexConveniens := groundedTrue
  estSacramentumProprie := fun g => g = GenusBaptismi.aquae
  confertRemissionemPeccatorum := fun g =>
    g = GenusBaptismi.aquae ∨ g = GenusBaptismi.sanguinis ∨ g = GenusBaptismi.spiritus
  confertGratiarumEffectum := fun g =>
    g = GenusBaptismi.aquae ∨ g = GenusBaptismi.sanguinis ∨ g = GenusBaptismi.spiritus
  imprimitCharacterem := fun g => g = GenusBaptismi.aquae
  sanguinisSuperatAquamQuoadEffectum    := groundedTrue
  sanguinisSuperatSpiritumQuoadEffectum := groundedTrue
  aquaeSuperatSanguinemQuoadSacramentum := groundedTrue
  aquaeSuperatSpiritumQuoadSacramentum  := groundedTrue
  ordoMinistri := fun c =>
    match c with
    | .episcopus     => some OrdoSacramentalis.episcopus
    | .presbyter     => some OrdoSacramentalis.presbyter
    | .diaconus      => some OrdoSacramentalis.diaconus
    | .laicusVir     => none
    | .mulier        => none
    | .nonBaptizatus => none
  potestasEucharistiae := fun c =>
    c = ConditioMinistri.presbyter ∨ c = ConditioMinistri.episcopus
  potestValiditeBaptizare := fun c =>
    c = ConditioMinistri.episcopus ∨
    c = ConditioMinistri.presbyter ∨
    c = ConditioMinistri.diaconus ∨
    c = ConditioMinistri.laicusVir ∨
    c = ConditioMinistri.mulier ∨
    c = ConditioMinistri.nonBaptizatus
  ministerOrdinariusPrimarius := fun c =>
    c = ConditioMinistri.presbyter ∨ c = ConditioMinistri.episcopus
  liciteBaptizat := fun c s =>
    ((c = ConditioMinistri.episcopus ∨ c = ConditioMinistri.presbyter) ∧
      s = StatusLicentiae.exOfficioOrdinarie) ∨
    ((c = ConditioMinistri.episcopus ∨ c = ConditioMinistri.presbyter ∨
      c = ConditioMinistri.diaconus ∨ c = ConditioMinistri.laicusVir ∨
      c = ConditioMinistri.mulier ∨ c = ConditioMinistri.nonBaptizatus) ∧
      s = StatusLicentiae.exNecessitate)
  episcopusSuperiorJurisdictione := groundedTrue
  solusEpiscopusPotestBaptizare  := False
  christusCausaPrincipalis       := groundedTrue
  causalitasChristi              := ModusCausalitatisSacramentalis.causaPrincipalis
  causalitasMinistri             := ModusCausalitatisSacramentalis.causaInstrumentalis
  requiriturIntentioEcclesiae    := groundedTrue
  pluresSimulPossuntBaptizareUnicum := False
  formaDesignatUnumMinistrum        := groundedTrue
  validumAssistenteAlio             := groundedTrue
  patrinusConveniens                    := groundedTrue
  patrinusImitaturGenerationemCorpoream := groundedTrue
  patrinusDeNecessitateValiditatis      := False
  suscepitDeFonte := fun p b =>
    p = EntitasUniversi.homo petrusViator ∧ b = EntitasUniversi.homo paulusViator
  estFideiussor := fun p b =>
    p = EntitasUniversi.homo petrusViator ∧ b = EntitasUniversi.homo paulusViator
  parentesNegliguntInstructionem := fun b => b = EntitasUniversi.homo paulusViator
  obligaturAdInstructionem := fun p b =>
    p = EntitasUniversi.homo petrusViator ∧ b = EntitasUniversi.homo paulusViator
  genusActusSuscipientis := GenusActus.actusHumanus
  iusOfficiiSuscipientis := SpeciesIuris.iusPositivum
  obiectioHold  := fun _ _ => False
  sedContraHold := fun _ j => j = 1
  respondeoHold := fun a => a.stId ≠ ""
  responsioHold := fun _ j => j ≥ 1
  nexusResolvit := fun n =>
    match n.target with
    | .obj i => i ≥ 1 ∧ n.resIndex = some i
    | .sc _  => False

/--
@non_trivial_witness
Non-triviality theorem establishing `|D| > 1` on `Ω₀`: `petrusViator ≠ paulusViator`,
so the character-bearing *res et sacramentum* and graced *res tantum* are distinct agents.
-/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧
    witnessState.triplexBaptismus.resEtSacramentum ≠ witnessState.triplexBaptismus.resTantum ∧
    witnessState.triplexBaptismus.sacramentumTantum ≠ witnessState.triplexBaptismus.resEtSacramentum := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · show EntitasUniversi.homo paulusViator ≠ EntitasUniversi.homo petrusViator
    decide
  · show EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.homo paulusViator
    decide

/-- Proof that `witnessState` satisfies the full 20-article `RespondeoBody` of `ST III, qq. 66-67`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- ImplicitPremisesActive
    exact defaultIP_conjunction
  · -- DisputatioSound
    constructor
    · intro a i j h
      rcases h with ⟨hi, hj⟩
      have hji : j = i := Option.some.inj hj
      exact ⟨by show j ≥ 1; omega, id⟩
    · intro a i j h
      rcases h with ⟨hi, hj⟩
      have hji : j = i := Option.some.inj hj
      exact ⟨by show j ≥ 1; omega, id⟩
  · -- Body_III_q66_a1
    refine ⟨rfl, rfl, id, rfl, rfl, ⟨rfl, rfl⟩, ?_, ?_, ?_, ?_, rfl, ?_, ?_, ?_⟩
    · intro h; cases h
    · intro h; cases h
    · show EntitasUniversi.homo paulusViator ≠ EntitasUniversi.homo petrusViator
      decide
    · simp [witnessState, id_III_q66_a1]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q66_a2
    refine ⟨groundedTrue_holds, groundedTrue_holds, groundedTrue_holds, id, groundedTrue_holds,
      ?_, rfl, ?_, ?_, ?_⟩
    · simp [witnessState, id_III_q66_a2]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q66_a3
    refine ⟨groundedTrue_holds, groundedTrue_holds, groundedTrue_holds, id, ?_,
      ?_, rfl, ?_, ?_, ?_, ?_, ?_⟩
    · intro h; rcases h with h | h <;> cases h
    · simp [witnessState, id_III_q66_a3]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q66_a4
    refine ⟨Or.inl rfl, Or.inr rfl, ?_, ?_, ?_, rfl, ?_, ?_, ?_, ?_, ?_⟩
    · intro h; rcases h with h | h <;> cases h
    · intro h; rcases h with h | h <;> cases h
    · simp [witnessState, id_III_q66_a4]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q66_a5
    refine ⟨groundedTrue_holds, groundedTrue_holds, groundedTrue_holds, groundedTrue_holds, ?_,
      ?_, rfl, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro p; cases p
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr rfl)
    · simp [witnessState, id_III_q66_a5]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q66_a6
    refine ⟨id, rfl, groundedTrue_holds, id, groundedTrue_holds, ?_, rfl, ?_, ?_, ?_⟩
    · simp [witnessState, id_III_q66_a6]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q66_a7
    refine ⟨groundedTrue_holds, Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl),
      groundedTrue_holds, id, id, ⟨rfl, rfl⟩, ?_, rfl, ?_, ?_, ?_⟩
    · simp [witnessState, id_III_q66_a7]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q66_a8
    refine ⟨groundedTrue_holds, groundedTrue_holds, groundedTrue_holds, id, id, rfl,
      ?_, rfl, ?_, ?_, ?_⟩
    · simp [witnessState, id_III_q66_a8]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q66_a9
    refine ⟨groundedTrue_holds, ?_, ?_, rfl, ?_, ?_, ?_, ?_, ?_⟩
    · intro x hx
      cases x <;> first | exact ⟨hx, hx, id⟩ | exact False.elim hx
    · simp [witnessState, id_III_q66_a9]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q66_a10
    refine ⟨groundedTrue_holds, Or.inl rfl, Or.inr rfl, rfl, id, ?_,
      ?_, rfl, ?_, ?_, ?_, ?_⟩
    · intro e he hnec
      rw [he] at hnec
      rcases hnec with h | h <;> cases h
    · simp [witnessState, id_III_q66_a10]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q66_a11
    refine ⟨groundedTrue_holds, rfl, ?_, ?_, rfl, ?_, ?_, ?_, ?_, rfl, ?_, ?_, ?_⟩
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
    · intro g; cases g
      · exact ⟨Or.inl rfl, Or.inl rfl⟩
      · exact ⟨Or.inr (Or.inl rfl), Or.inr (Or.inl rfl)⟩
      · exact ⟨Or.inr (Or.inr rfl), Or.inr (Or.inr rfl)⟩
    · simp [witnessState, id_III_q66_a11]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q66_a12
    refine ⟨Or.inl ⟨rfl, rfl⟩, groundedTrue_holds, groundedTrue_holds,
      Or.inr ⟨rfl, rfl⟩, groundedTrue_holds, groundedTrue_holds,
      ?_, rfl, ?_, ?_, ?_⟩
    · simp [witnessState, id_III_q66_a12]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q67_a1
    refine ⟨rfl, Or.inr (Or.inr (Or.inl rfl)), ?_, Or.inr ⟨Or.inr (Or.inr (Or.inl rfl)), rfl⟩,
      ?_, Or.inl ⟨rfl, rfl⟩, ?_, ?_, rfl, ?_, ?_, ?_⟩
    · intro h; rcases h with h | h <;> cases h
    · intro h; rcases h with h | h <;> cases h
    · intro h; rcases h with ⟨h, _⟩ | ⟨h, _⟩ <;> cases h
    · simp [witnessState, id_III_q67_a1]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q67_a2
    refine ⟨rfl, rfl, Or.inl rfl, Or.inr (Or.inl rfl), Or.inl rfl,
      Or.inl rfl, Or.inr rfl, groundedTrue_holds, id, Or.inl rfl, Or.inr rfl,
      Or.inr ⟨rfl, rfl⟩, ?_, rfl, ?_, ?_, ?_⟩
    · simp [witnessState, id_III_q67_a2]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q67_a3
    refine ⟨rfl, rfl, rfl, Or.inr (Or.inr (Or.inr (Or.inl rfl))),
      Or.inr ⟨Or.inr (Or.inr (Or.inr (Or.inl rfl))), rfl⟩, ?_, groundedTrue_holds,
      ?_, rfl, ?_, ?_, ?_⟩
    · intro h; rcases h with ⟨_, h⟩ | ⟨_, h⟩ <;> cases h
    · simp [witnessState, id_III_q67_a3]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q67_a4
    refine ⟨rfl, rfl, rfl, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))),
      Or.inr ⟨Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))), rfl⟩, ?_, groundedTrue_holds,
      ?_, rfl, ?_, ?_, ?_⟩
    · intro h; rcases h with ⟨_, h⟩ | ⟨_, h⟩ <;> cases h
    · simp [witnessState, id_III_q67_a4]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q67_a5
    refine ⟨rfl, groundedTrue_holds, rfl, rfl,
      Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl)))), groundedTrue_holds,
      ?_, rfl, ?_, ?_, ?_⟩
    · simp [witnessState, id_III_q67_a5]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q67_a6
    refine ⟨id, groundedTrue_holds, groundedTrue_holds, ?_, rfl, ?_, ?_, ?_⟩
    · simp [witnessState, id_III_q67_a6]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q67_a7
    refine ⟨groundedTrue_holds, groundedTrue_holds, id, id, rfl, ?_, rfl, ?_, ?_, ?_⟩
    · simp [witnessState, id_III_q67_a7]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
  · -- Body_III_q67_a8
    refine ⟨rfl, rfl, ?_, ?_, rfl, ?_, ?_, ?_⟩
    · intro p b h; exact ⟨h, h, fun _ => h⟩
    · simp [witnessState, id_III_q67_a8]
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩
    · exact ⟨by omega, rfl⟩

end FormalSumma.Models.III_Q66_Q67_DeBaptismoEtConfirmationeModel
