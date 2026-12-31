import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q64_DeAngelis

/-!
@provenance st_id="I.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "Virtus", "Ratio", "Conveniens", "SubstantiaSeparata", "Intellectus", "Voluntas", "LiberumArbitrium", "Passio", "Simpliciter", "SecundumQuid", "StatusViae"]
@english_summary "Explicit non-trivial semantic model for ST I, q. 64 (I_Q64_DeAngelis) grounded in the canonical Thomistic universe Ω₀, petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody witnessState."
-/

namespace FormalSumma.Models.I_Q64_DeAngelisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q64_DeAngelis
open FormalSumma.Adjudicated.I_Q64_DeAngelis

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity equating `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
Witness carrier lifting `EntitasUniversi` with a distinct fallen angelic substance (`daemonSpirit`)
so that both `daemon` and `angelusBonus` belong to `GradusEntis.substantiaSeparataAngelus`
under `omega0Ontologia` while remaining distinct individuals.
-/
inductive DeAngelisEntity where
  | base (e : EntitasUniversi)
  | daemonSpirit
  deriving DecidableEq, Repr

/-- Projection mapping every `DeAngelisEntity` onto `EntitasUniversi`. -/
def toEntitas : DeAngelisEntity → EntitasUniversi
  | .base e => e
  | .daemonSpirit => .angelusMichael

/-- `OntologiaPrima` instance grounded directly in `omega0Ontologia` via `toEntitas`. -/
def witnessOntologia : OntologiaPrima DeAngelisEntity where
  gradus               := fun x => omega0Ontologia.gradus (toEntitas x)
  esseIdemCumEssentia  := fun x => omega0Ontologia.esseIdemCumEssentia (toEntitas x)
  habetPotentiamPass   := fun x => omega0Ontologia.habetPotentiamPass (toEntitas x)
  materiaPrima         := fun x => omega0Ontologia.materiaPrima (toEntitas x)
  formaSubstantialis   := fun x => omega0Ontologia.formaSubstantialis (toEntitas x)
  aptitudoAdSubiectum  := fun x => omega0Ontologia.aptitudoAdSubiectum (toEntitas x)
  inhaerentiaActualis  := fun x => omega0Ontologia.inhaerentiaActualis (toEntitas x)
  actusPurus_simplicitas := fun x hx => omega0Ontologia.actusPurus_simplicitas (toEntitas x) hx
  accidens_aptitudo      := fun x hx => omega0Ontologia.accidens_aptitudo (toEntitas x) hx
  inhaerens_actualis     := fun x hx => omega0Ontologia.inhaerens_actualis (toEntitas x) hx
  species_sine_subiecto  := fun x hx => omega0Ontologia.species_sine_subiecto (toEntitas x) hx

/-- Three-tier modal witness preserving `necessariumExSuppositione` and `conveniens → possibile` without collapsing into absolute necessity. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

def witnessHasObjectionBool (a : ArticulusCluster) (o : ObjectionTag) : Bool :=
  match a, o with
  | .I_q64_a1, _ => true
  | .I_q64_a2, _ => true
  | .I_q64_a3, .obj1 | .I_q64_a3, .obj2 | .I_q64_a3, .obj3 => true
  | .I_q64_a4, .obj1 | .I_q64_a4, .obj2 | .I_q64_a4, .obj3 => true
  | _, _ => false

def witnessHasObjection (a : ArticulusCluster) (o : ObjectionTag) : Prop :=
  witnessHasObjectionBool a o = true

def witnessHasSedContra (_ : ArticulusCluster) (_ : SedContraTag) : Prop :=
  (true : Bool) = true

def witnessHasReplyBool (a : ArticulusCluster) (r : ReplyTag) : Bool :=
  match a, r with
  | .I_q64_a1, _ => true
  | .I_q64_a2, _ => true
  | .I_q64_a3, .res1 | .I_q64_a3, .res2 | .I_q64_a3, .res3 => true
  | .I_q64_a4, .res1 | .I_q64_a4, .res2 | .I_q64_a4, .res3 => true
  | _, _ => false

def witnessHasReply (a : ArticulusCluster) (r : ReplyTag) : Prop :=
  witnessHasReplyBool a r = true

def witnessReplyResolves (a : ArticulusCluster) (r : ReplyTag)
    (t : DisputatioTarget) (m : ResolutionMode) : Prop :=
  (r, t, m) ∈ (disputatioOf a).replyMappings

/-- Concrete Thomistic model state for `I_Q64_DeAngelis` grounded in `Ω₀`, `petrusViator`,
`paulusViator`, and `omega0Ontologia`. -/
def witnessState : I_Q64_DeAngelisState where
  ip                                   := defaultIP
  U                                    := DeAngelisEntity
  onto                                 := witnessOntologia
  modalis                              := witnessModalis
  daemon                               := .daemonSpirit
  angelusBonus                         := .base .angelusMichael
  homo                                 := .base (.homo petrusViator)
  statusAngeliBoni                     := .comprehensorBeatus
  statusDaemonis                       := .damnatus
  statusHominisInVia                   := petrusViator.statusViae
  hasObjection                         := witnessHasObjection
  hasSedContra                         := witnessHasSedContra
  hasReply                             := witnessHasReply
  replyResolves                        := witnessReplyResolves
  -- Article 1
  cognitioInDaemoneAblata              := fun g => g = .gratiaeAffectivaSapientiae
  cognitioInDaemoneDiminuta            := fun g => g = .gratiaeSpeculativa
  potestSubtrahiExNaturaAngeli         := False
  donaNaturaliaIntegraManent           := True
  privatiCaritate                      := True
  revelatioDivinaPerAngelosVelEffectus := True
  revelatioPlenaInVerbo                := fun x => x = .base .angelusMichael
  cognitioNaturalisEssentiaeDei        := fun _ => False
  puritasNaturae                       := fun x => x = .daemonSpirit ∨ x = .base .angelusMichael
  puritasGratiae                       := fun x => x = .base .angelusMichael
  habetModumCognitionis                := fun x m =>
    (x = .daemonSpirit ∧ m = .nocturnaNonRelataAdDeum) ∨
    (x = .base .angelusMichael ∧ (m = .matutinaInVerbo ∨ m = .vespertinaAdLaudemCreatoris))
  cognitioPerSubtilitatemNaturae       := True
  cognitioPerRevelationemAngelorum     := True
  cognitioPerLongamExperientiam        := True
  -- Article 2
  positioOrigenisDeFlexibilitate       := False
  tollitStabilitatemBeatitudinis       := True
  confirmataInBono                     := fun x => x = .base .angelusMichael
  obstinataInMalo                      := fun x => x = .daemonSpirit
  obstinatioExGravitateCulpae          := False
  obstinatioExConditioneNaturaeEtStatus := True
  appetitusProportionaturApprehensivo  := True
  apprehenditImmobiliter               := fun x => x = .daemonSpirit ∨ x = .base .angelusMichael
  apprehenditMobiliterDiscurrendo      := fun x => match x with | .base (.homo _) => True | _ => False
  flexibileAnteElectionem              := fun _ => True
  flexibilePostElectionem              := fun x => match x with | .base (.homo _) => True | _ => False
  adhaeretImmobiliterPostElectionem    := fun x => x = .daemonSpirit ∨ x = .base .angelusMichael
  capaxPoenitentiae                    := fun x => match x with | .base (.homo _) => True | _ => False
  actusDeliberatusSemperMalus          := fun x => x = .daemonSpirit
  actusNaturalisBonus                  := fun _ => True
  -- Article 3
  dolorQual                            :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x => x = .daemonSpirit ∧ r = .utSimplexActusVoluntatis }
  timorQual                            :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x => x = .daemonSpirit ∧ r = .utSimplexActusVoluntatis }
  gaudiumQual                          :=
    { simpliciter  := fun _ => False
      secundumQuid := fun _ _ => False }
  appetitusSensitivusInOrganoCorporali := True
  habetOrganumCorporale                := fun x => match x with
    | .base (.homo _) | .base .panisSubstantia => True
    | _ => False
  dolorUtRenisusVoluntatis             := True
  multaVellentNonEsseQuaeSunt          := True
  poenaRepugnatVoluntati               := True
  privatiBeatitudineNaturaliterAppetita := True
  iniquaVoluntasCohibetur              := True
  dolorPropterPeccatum                 := fun _ => False
  dolorPropterPoenam                   := fun x => x = .daemonSpirit
  testaturBonitatemVoluntatis          := True
  testaturBonitatemNaturae             := True
  -- Article 4
  angeliMediiInterDeumEtHomines        := True
  providentiaProcureturInferioraPerSup := True
  procuratioBoniHumaniDirecta          := True
  procuratioBoniHumaniIndirecta        := True
  procuratioIndirectaCausalitas        := CausalitasModus.perAccidens
  debeturLocusPoenalis                 := fun _ => True
  aerCaliginosusUsqueAdIudicium        := True
  omnesMaliInInfernoPostIudicium      := True
  omnesBoniInCaeloPostIudicium         := True
  locusMutatNaturamAngeli              := False
  locusContristatVoluntatem            := True
  poenaDiminutaInAere                  := False

/--
@non_trivial_witness
Proves non-triviality of the model domain (`|D| > 1`): `petrusViator` and `paulusViator`
in `witnessUniverse = Ω₀` are distinct rational agents, and `daemon`, `angelusBonus`, and
`homo` are mutually distinct entities in `witnessState.U`.
-/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧
    witnessState.daemon ≠ witnessState.angelusBonus ∧
    witnessState.daemon ≠ witnessState.homo ∧
    witnessState.angelusBonus ≠ witnessState.homo ∧
    DeAngelisEntity.base (.homo petrusViator) ≠ DeAngelisEntity.base (.homo paulusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_, ?_⟩
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · intro h
    injection h with hEnt
    injection hEnt with hAg
    exact omega0_non_trivial_agents hAg

private theorem witness_disputatio_well_formed : DisputatioWellFormed witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a o ho
    cases a <;> cases o
    · exact ⟨.res1, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res2, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res3, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res4, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res5, .distinguishedSecundumQuid, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res1, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res2, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res3, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res4, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res5, .distinguishedSecundumQuid, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res1, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res2, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res3, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · cases ho
    · cases ho
    · exact ⟨.res1, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res2, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · exact ⟨.res3, .refutedPremise, rfl, by simp [witnessState, witnessReplyResolves, disputatioOf]⟩
    · cases ho
    · cases ho
  · intro _ _ _ _ h; exact h
  · intro _ _ _ _ h; exact h
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, by intro h; cases h⟩
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, by intro h; cases h⟩

/-- Main satisfaction proof: `witnessState` satisfies every conjunct of `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, witness_disputatio_well_formed, ?_, ?_, ?_, ?_⟩
  · -- CoreQ64_a1
    refine ⟨rfl, rfl, ?_, ?_, ?_, trivial, ?_, rfl, trivial, ?_, rfl, rfl, trivial,
            ?_, ?_, Or.inl rfl, ?_, ?_, ?_, Or.inl ⟨rfl, rfl⟩,
            Or.inr ⟨rfl, Or.inl rfl⟩, Or.inr ⟨rfl, Or.inr rfl⟩, trivial, trivial, trivial⟩
    · intro h; cases h
    · intro h; cases h
    · intro h; exact h
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
    · intro h
      rcases h with ⟨_, hm⟩ | ⟨hEq, _⟩
      · cases hm
      · cases hEq
    · intro h
      rcases h with ⟨_, hm⟩ | ⟨hEq, _⟩
      · cases hm
      · cases hEq
  · -- CoreQ64_a2
    refine ⟨rfl, rfl, rfl, ?_, trivial, rfl, rfl, ?_, trivial, trivial,
            Or.inl rfl, Or.inr rfl, trivial, trivial, ?_, Or.inl rfl, Or.inr rfl,
            trivial, trivial, ?_, rfl, trivial⟩
    · intro h; exact h
    · intro h; exact h
    · intro h; exact h
    · intro h; exact h
  · -- CoreQ64_a3
    refine ⟨?_, trivial, ?_, ?_, ⟨rfl, rfl⟩, ?_, ?_, ⟨rfl, rfl⟩, ?_,
            trivial, trivial, trivial, trivial, trivial, ?_, rfl, trivial, trivial⟩
    · intro h; exact h
    · intro h; exact h
    · intro h; cases h.2
    · intro h; exact h
    · intro h; cases h.2
    · intro h; exact h
    · intro h; exact h
  · -- CoreQ64_a4
    exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, rfl,
           trivial, trivial, trivial, trivial, trivial, fun h => h, trivial, fun h => h⟩

end FormalSumma.Models.I_Q64_DeAngelisModel
