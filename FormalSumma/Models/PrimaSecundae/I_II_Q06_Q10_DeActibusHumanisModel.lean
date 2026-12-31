import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q06_Q10_DeActibusHumanis

/-!
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Motus", "Voluntarium", "Ratio", "Imperium", "Simpliciter", "SecundumQuid", "Accidens", "Circumstantia", "Gratia", "Ens", "Natura", "Substantia", "Conveniens", "SecundumSe", "BonumCommune", "PerAccidens", "CorpusCaeleste", "MateriaPrima", "PerSe", "Beatitudo", "Contingens"]
@english_summary "Canonical Ω₀ witness model proving joint satisfiability and non-triviality of the Wave-4 Tier-1 deepened RespondeoBody for I_II_Q06_Q10_DeActibusHumanis (ST I-II, qq. 6-10) over EntitasUniversi, RationalAgentState (petrusViator, paulusViator, christusComprehensorHumanitas), omega0Ontologia, and omega0OrdoModalis."
-/

namespace FormalSumma.Models.I_II_Q06_Q10_DeActibusHumanisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q06_Q10_DeActibusHumanis

/-! ### Canonical Witness Universe `Ω₀` & Non-Triviality (`|D| > 1`) -/

/-- Canonical Thomistic universe instantiating `I_II_Q06_Q10_DeActibusHumanis`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact `rfl` unification between `witnessUniverse` and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) contains distinct rational agents (`petrusViator ≠ paulusViator`) and
separates all six grades of `omega0Ontologia`.
-/
theorem witness_domain_non_trivial :
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus (.homo petrusViator) ≠ omega0Ontologia.gradus .animalIrrationaleBrutum ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus .angelusMichael ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto := by
  refine ⟨by simp [witnessUniverse, Ω₀], by simp [witnessUniverse, Ω₀],
    omega0_non_trivial_agents, by decide, ?_, ?_, omega0_non_trivial_entitates.2⟩
  · intro h; simp [omega0Ontologia, gradusOf] at h
  · intro h; simp [omega0Ontologia, gradusOf] at h

/-! ### Concrete Psychological & Moral Fibers Grounded in `Ω₀` -/

/-- Will faculty indexed by a rational agent in `Ω₀`. -/
structure VoluntasOmega0 where
  possessor : RationalAgentState
  deriving DecidableEq, Repr

/-- Concrete objects of volition spanning universal beatitude, intermediate/particular goods, and apparent goods. -/
inductive ObiectumOmega0 where
  | beatitudoUniversalis
  | medicinaSalutis
  | delectatioApparensDeficiens
  deriving DecidableEq, Repr

/-- Concrete action instances covering every voluntary, involuntary, non-voluntary, brute, omitted, and passion-bound case of `ST I-II, qq. 6-10`. -/
inductive ActusOmega0 where
  | elicitusPetriInFinemEtMedium
  | elicitusPetriInFinemSolum
  | elicitusPauliSubBonumApparens
  | imperatusExteriorCoercibilis
  | motusBrutiSensitivus
  | omissioCulposaPetri
  | omissioImpossibilisPauli
  | actusCoactusViolentus
  | actusExMetuPauli
  | actusExConcupiscentiaCumRatione
  | actusExConcupiscentiaLigataRatione
  | actusIgnorantiaConcomitans
  | actusIgnorantiaConsequens
  | actusIgnorantiaAntecedensCausalis
  deriving DecidableEq, Repr

/-- Circumstance instances inhabiting `Ω₀` via `albedoInhaerens` / `habitusQualitasInhaerens` (`accidensInhaerens`). -/
structure CircumstantiaOmega0 where
  species : CircumstantiaSpecies
  deriving DecidableEq, Repr

private def agensActusOmega0 : ActusOmega0 → EntitasUniversi
  | .motusBrutiSensitivus              => .animalIrrationaleBrutum
  | .elicitusPauliSubBonumApparens     => .homo paulusViator
  | .omissioImpossibilisPauli          => .homo paulusViator
  | .actusExMetuPauli                  => .homo paulusViator
  | .actusExConcupiscentiaLigataRatione => .homo paulusViator
  | _                                  => .homo petrusViator

private def genusActusOmega0 : ActusOmega0 → GenusActus
  | .motusBrutiSensitivus              => .actusHominis
  | .actusCoactusViolentus             => .actusHominis
  | .actusExConcupiscentiaLigataRatione => .actusHominis
  | .omissioImpossibilisPauli          => .actusHominis
  | _                                  => .actusHumanus

private def principiumIntrinsecumOmega0 : ActusOmega0 → Bool
  | .actusCoactusViolentus    => false
  | .omissioImpossibilisPauli => false
  | _                         => true

private def cognitioFinisOmega0 : ActusOmega0 → GradusCognitionisFinis
  | .motusBrutiSensitivus               => .imperfectaSensitiva
  | .actusCoactusViolentus              => .nullaCognitio
  | .actusExConcupiscentiaLigataRatione => .imperfectaSensitiva
  | .actusIgnorantiaConcomitans         => .nullaCognitio
  | .actusIgnorantiaAntecedensCausalis  => .nullaCognitio
  | _                                   => .perfectaRatioFinis

private def habetUsumRationisOmega0 : ActusOmega0 → Prop
  | .motusBrutiSensitivus               => False
  | .actusCoactusViolentus              => False
  | .actusExConcupiscentiaLigataRatione => False
  | _                                   => True

private def estOmissioOmega0 : ActusOmega0 → Bool
  | .omissioCulposaPetri      => true
  | .omissioImpossibilisPauli => true
  | _                         => false

private def habetActumInterioremOmega0 (a : ActusOmega0) : Bool :=
  match a with
  | .omissioCulposaPetri | .omissioImpossibilisPauli | .actusCoactusViolentus | .motusBrutiSensitivus => false
  | _ => true

private def potestAgereOmega0 : ActusOmega0 → Bool
  | .omissioImpossibilisPauli => false
  | .actusCoactusViolentus    => false
  | _                         => true

private def debetAgereOmega0 : ActusOmega0 → Bool
  | .omissioImpossibilisPauli => false
  | _                         => true

private def modusVoluntariiCausalitasOmega0 : ActusOmega0 → Option CausalitasModus
  | .omissioCulposaPetri               => some .perAccidens
  | .omissioImpossibilisPauli          => none
  | .actusCoactusViolentus             => none
  | .motusBrutiSensitivus              => none
  | .actusExConcupiscentiaLigataRatione => none
  | _                                  => some .perSe

private def modusIgnorantiaeOmega0 : ActusOmega0 → Option ModusIgnorantiae
  | .actusIgnorantiaConcomitans        => some .concomitans
  | .actusIgnorantiaConsequens         => some .consequens
  | .actusIgnorantiaAntecedensCausalis => some .antecedens
  | _                                  => none

private def voluntariumSimpliciterOmega0 : ActusOmega0 → Prop
  | .elicitusPetriInFinemEtMedium   => True
  | .elicitusPetriInFinemSolum      => True
  | .elicitusPauliSubBonumApparens  => True
  | .imperatusExteriorCoercibilis   => True
  | .omissioCulposaPetri            => True
  | .actusExMetuPauli               => True
  | .actusExConcupiscentiaCumRatione => True
  | .actusIgnorantiaConsequens      => True
  | _                               => False

private def voluntariumQualOmega0 : QualifiedPred ActusOmega0 RespectusVoluntarii where
  simpliciter := voluntariumSimpliciterOmega0
  secundumQuid r a :=
    match r, a with
    | .cognitioImperfectaFinis, .motusBrutiSensitivus             => True
    | .exConcupiscentia,        .actusExConcupiscentiaCumRatione  => True
    | _,                        _                                 => False

private def involuntariumQualOmega0 : QualifiedPred ActusOmega0 RespectusVoluntarii where
  simpliciter a :=
    match a with
    | .actusCoactusViolentus             => True
    | .actusIgnorantiaAntecedensCausalis => True
    | _                                  => False
  secundumQuid r a :=
    match r, a with
    | .abstracteSineCircumstantia, .actusExMetuPauli          => True
    | .quoadActumIgnoratum,        .actusIgnorantiaConsequens => True
    | _,                           _                          => False

private def naturaBoniOmega0 : ObiectumOmega0 → GradusBoniObiecti
  | .beatitudoUniversalis        => .bonumUniversaleExOmniParte
  | .medicinaSalutis             => .bonumParticulareDeficiens
  | .delectatioApparensDeficiens => .malumApparensSubSpecieBoni

private def movensObiectiOmega0 : ObiectumOmega0 → EntitasUniversi
  | .beatitudoUniversalis        => .angelusMichael
  | .medicinaSalutis             => .panisSubstantia
  | .delectatioApparensDeficiens => .albedoInhaerens

private def mappaOrdinariaOmega0 (art : ArticulusQ06Q10) (r o : Nat) : Option ModusResponsionis :=
  if estArticulusBijectivus art && decide (r = o) then
    some .refutedPremise
  else
    none

/-! ### Grounded `witnessState` & Satisfiability Proof -/

/--
@non_trivial_witness
Concrete `I_II_Q06_Q10_DeActibusHumanisState` instantiated strictly over `Ω₀`, `EntitasUniversi`,
`RationalAgentState`, `omega0Ontologia`, `omega0OrdoModalis`, and `defaultIP`.
-/
def witnessState : I_II_Q06_Q10_DeActibusHumanisState where
  Entitas                     := EntitasUniversi
  Agens                       := RationalAgentState
  Voluntas                    := VoluntasOmega0
  Actus                       := ActusOmega0
  Obiectum                    := ObiectumOmega0
  CircumstantiaInst           := CircumstantiaOmega0
  ontologia                   := omega0Ontologia
  ordoModalis                 := omega0OrdoModalis
  ip                          := defaultIP
  voluntariumQual             := voluntariumQualOmega0
  involuntariumQual           := involuntariumQualOmega0
  distinctioMotionisVoluntatis := {
    idemRe := fun x y => x = y
    differensRatione := fun x y => x ≠ y
  }
  agensEntitas                           := fun ag => .homo ag
  statusViae                             := fun ag => ag.statusViae
  voluntasAgentis                        := fun ag => ⟨ag⟩
  intellectusAgentis                     := fun _ => .habitusQualitasInhaerens
  appetitusSensitivusAgentis             := fun _ => .albedoInhaerens
  agensActus                             := agensActusOmega0
  genusActus                             := genusActusOmega0
  principiumIntrinsecum                  := principiumIntrinsecumOmega0
  cognitioFinis                          := cognitioFinisOmega0
  habetActumInteriorem                   := habetActumInterioremOmega0
  estOmissioAbsqueActu                   := estOmissioOmega0
  potestAgere                            := potestAgereOmega0
  debetAgere                             := debetAgereOmega0
  modusVoluntariiCausalitas              := modusVoluntariiCausalitasOmega0
  modusIgnorantiae                       := modusIgnorantiaeOmega0
  ligatTotaliterRationem                 := fun a => a == .actusExConcupiscentiaLigataRatione
  circumstantiaEntitas                   := fun _ => .albedoInhaerens
  speciesCircumstantiae                  := fun c => c.species
  attingitActumExtraSubstantiam          := fun _ a => genusActusOmega0 a == .actusHumanus
  pertinetAdBeatitudinemBonitatemMeritum := fun _ => (true, true, true)
  datSpeciemMoralemExFine                := fun c => c.species == .cur
  estObiectumMateriaActus                := fun c => c.species == .circaQuid
  movensObiecti                          := movensObiectiOmega0
  naturaBoniObiecti                      := naturaBoniOmega0
  ordinaturMediumAdFinem                 := fun m f =>
    (m == .medicinaSalutis) && (f == .beatitudoUniversalis)
  obiectumPotentiaeVoluntatis            := fun _ o =>
    (o == .beatitudoUniversalis) || (o == .medicinaSalutis)
  inclinatioNaturalisAdBonumInCommuni    := fun _ o => o == .beatitudoUniversalis
  movetVoluntasPotentiamExercitio        := fun _ e => e == .habitusQualitasInhaerens
  incipitVelleExPotentia                 := fun _ => true
  principiumExteriusExercitii            := fun _ => .deusActusPurus
  conservatNaturamVoluntatis             := fun e _ => e == .deusActusPurus
  directRespQ6A8                         := canonicalDirectRespQ6A8
  adReplyQ6A8                            := fun r => nomatch r
  mappaDisputatioQ8A1                    := canonicalMappaQ8A1
  mappaDisputatioQ8A3                    := canonicalMappaQ8A3
  mappaDisputatioOrdinaria               := mappaOrdinariaOmega0
  actusVoluntatisElicitus                := fun w a =>
    (w.possessor = petrusViator ∧ a = .elicitusPetriInFinemEtMedium) ∨
    (w.possessor = petrusViator ∧ a = .elicitusPetriInFinemSolum) ∨
    (w.possessor = paulusViator ∧ a = .actusExMetuPauli)
  actusVoluntatisImperatus               := fun w a =>
    w.possessor = petrusViator ∧ a = .imperatusExteriorCoercibilis
  patiturViolentiam                      := fun _ a =>
    a = .imperatusExteriorCoercibilis ∨ a = .actusCoactusViolentus
  exViolentia                            := fun a => a = .actusCoactusViolentus
  exMetu                                 := fun a => a = .actusExMetuPauli
  exConcupiscentia                       := fun a =>
    a = .actusExConcupiscentiaCumRatione ∨ a = .actusExConcupiscentiaLigataRatione
  habetUsumRationis                      := habetUsumRationisOmega0
  augetVoluntarium                       := fun a => a = .actusExConcupiscentiaCumRatione
  nonVoluntarium                         := fun a => a = .actusIgnorantiaConcomitans
  voluntariaIgnorantia                   := fun a => a = .actusIgnorantiaConsequens
  causaActusNonAliterFacturi             := fun a => a = .actusIgnorantiaAntecedensCausalis
  vultObiectum                           := fun a o =>
    (a = .elicitusPetriInFinemEtMedium ∧ (o = .beatitudoUniversalis ∨ o = .medicinaSalutis)) ∨
    (a = .elicitusPetriInFinemSolum ∧ o = .beatitudoUniversalis) ∨
    (a = .elicitusPauliSubBonumApparens ∧ o = .delectatioApparensDeficiens)
  apprehenditurSubRationeBoni            := fun _ => True
  bonumVerum                             := fun o =>
    o = .beatitudoUniversalis ∨ o = .medicinaSalutis
  bonumApparens                          := fun o => o = .delectatioApparensDeficiens
  subRationeMaliPerSe                    := fun _ _ => False
  vultFinemPropterQuem                   := fun o => o = .beatitudoUniversalis
  vultMediumUtAdFinem                    := fun o => o = .medicinaSalutis
  actusPropriusVoluntatisCircaFinem      := fun _ o => o = .beatitudoUniversalis
  electioCircaMedia                      := fun _ m => m = .medicinaSalutis
  tenditAdActu                           := fun a o =>
    (a = .elicitusPetriInFinemEtMedium ∧ (o = .beatitudoUniversalis ∨ o = .medicinaSalutis)) ∨
    (a = .elicitusPetriInFinemSolum ∧ o = .beatitudoUniversalis)
  potentiaImmaterialis                   := fun _ => True
  ensCorporeum                           := fun e =>
    e = .corpusNaturaleLapideum ∨ e = .animalIrrationaleBrutum ∨ e = .panisSubstantia
  corpusCaeleste                         := fun e => e = .corpusNaturaleLapideum
  movetDirecte                           := fun e _ => e = .deusActusPurus
  movetSecundumModum                     := fun e w m =>
    match m with
    | .quoadExercitium      => e = .deusActusPurus
    | .quoadSpecificationem =>
      e = .habitusQualitasInhaerens ∨
      e = .albedoInhaerens ∨
      (e = .angelusMichael ∧ w.possessor = christusComprehensorHumanitas)
  movetPerModumCausalitatis              := fun e _ cm =>
    match cm with
    | .perSe       => e = .deusActusPurus ∨ e = .habitusQualitasInhaerens
    | .perAccidens => e = .albedoInhaerens ∨ e = .corpusNaturaleLapideum
  necessitatVoluntatem                   := fun _ _ => False
  movetPerAccidensViaCorpusEtSensum      := fun e _ => e = .corpusNaturaleLapideum
  movetSeipsamRespectu                   := fun _ f m =>
    f = .beatitudoUniversalis ∧ m = .medicinaSalutis
  movetInteriusVoluntatemExercitio       := fun e _ => e = .deusActusPurus
  actualiterConsideratur                 := fun ag o =>
    ag = christusComprehensorHumanitas ∧ o = .beatitudoUniversalis
  movetEfficaciterContingenter           := fun e w a =>
    e = .deusActusPurus ∧ w.possessor = petrusViator ∧ a = .elicitusPetriInFinemEtMedium
  q9a5_celestial_body_only_per_accidens_via_body_and_sense :=
    CausalitasModus.perAccidens ≠ CausalitasModus.perSe ∧
    omega0Ontologia.materiaPrima (.homo petrusViator)

/-- Proof that the canonical `Ω₀` witness `witnessState` satisfies `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, defaultIP_conjunction⟩
  · -- RespondeoQ6
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- q6.a1
      refine ⟨?_, ?_, ⟨.elicitusPetriInFinemEtMedium, rfl, trivial, rfl, rfl⟩⟩
      · intro a hNoOm hIntr hCog hRat hNoIgn
        cases a <;> simp [witnessState, estOmissioOmega0, principiumIntrinsecumOmega0,
          cognitioFinisOmega0, habetUsumRationisOmega0, modusIgnorantiaeOmega0,
          voluntariumQualOmega0, voluntariumSimpliciterOmega0, genusActusOmega0] at hNoOm hIntr hCog hRat hNoIgn ⊢
      · intro a hVol hNoOm
        cases a <;> simp [witnessState, voluntariumQualOmega0, voluntariumSimpliciterOmega0,
          estOmissioOmega0, principiumIntrinsecumOmega0, cognitioFinisOmega0] at hVol hNoOm ⊢
    · -- q6.a2
      refine ⟨?_, ?_, ⟨.motusBrutiSensitivus, rfl, rfl⟩⟩
      · intro a hBr
        cases a <;> simp [witnessState, omega0Ontologia, gradusOf, agensActusOmega0,
          cognitioFinisOmega0, voluntariumQualOmega0, voluntariumSimpliciterOmega0] at hBr ⊢
      · intro a hBr hImp
        cases a <;> simp [witnessState, omega0Ontologia, gradusOf, agensActusOmega0,
          cognitioFinisOmega0, voluntariumQualOmega0] at hBr hImp ⊢
    · -- q6.a3
      refine ⟨?_, ?_, ⟨.omissioCulposaPetri, rfl, rfl, rfl⟩, ⟨.omissioImpossibilisPauli, rfl, by decide⟩⟩
      · intro a hPS
        cases a <;> simp [witnessState, modusVoluntariiCausalitasOmega0, habetActumInterioremOmega0] at hPS ⊢
      · intro a hOm
        cases a <;> simp [witnessState, estOmissioOmega0, habetActumInterioremOmega0,
          modusVoluntariiCausalitasOmega0, voluntariumQualOmega0, voluntariumSimpliciterOmega0,
          potestAgereOmega0, debetAgereOmega0] at hOm ⊢
    · -- q6.a4
      refine ⟨?_, ?_, ⟨⟨petrusViator⟩, .elicitusPetriInFinemEtMedium, Or.inl ⟨rfl, rfl⟩⟩,
              ⟨⟨petrusViator⟩, .imperatusExteriorCoercibilis, ⟨rfl, rfl⟩, Or.inl rfl⟩⟩
      · intro w a hEl
        rcases hEl with ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ <;>
          simp [witnessState, omega0OrdoModalis]
      · intro w a ⟨hEl, ⟨_, hImp⟩⟩
        rcases hEl with ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> cases hImp
    · -- q6.a5
      refine ⟨?_, ⟨.actusCoactusViolentus, rfl⟩⟩
      intro a rfl
      exact ⟨rfl, trivial, id⟩
    · -- q6.a6
      refine ⟨?_, ⟨.actusExMetuPauli, rfl⟩⟩
      intro a rfl
      exact ⟨(fun h => by cases h), trivial, id, trivial⟩
    · -- q6.a7
      refine ⟨?_, ?_, ⟨.actusExConcupiscentiaCumRatione, Or.inl rfl, trivial⟩,
              ⟨.actusExConcupiscentiaLigataRatione, Or.inr rfl, id⟩⟩
      · intro a hC hR
        rcases hC with rfl | rfl
        · exact ⟨trivial, rfl, trivial, id, id⟩
        · exact False.elim hR
      · intro a hC hNR
        rcases hC with rfl | rfl
        · exact False.elim (hNR trivial)
        · exact ⟨(fun h => by cases h), id, id⟩
    · -- q6.a8
      refine ⟨?_, ?_, ?_,
              ⟨.actusIgnorantiaConcomitans, rfl⟩,
              ⟨.actusIgnorantiaConsequens, rfl, rfl⟩,
              ⟨.actusIgnorantiaAntecedensCausalis, rfl, (fun h => by cases h), rfl⟩⟩
      · intro a hM
        cases a <;> simp [witnessState, modusIgnorantiaeOmega0, involuntariumQualOmega0,
          voluntariumQualOmega0, voluntariumSimpliciterOmega0] at hM ⊢
      · intro a hM hV
        cases a <;> simp [witnessState, modusIgnorantiaeOmega0, involuntariumQualOmega0,
          voluntariumQualOmega0, voluntariumSimpliciterOmega0] at hM hV ⊢
      · intro a hM ⟨hNV, hCaus⟩
        cases a <;> simp [witnessState, modusIgnorantiaeOmega0, involuntariumQualOmega0,
          voluntariumQualOmega0, voluntariumSimpliciterOmega0] at hM hNV hCaus ⊢
  · -- RespondeoQ7
    refine ⟨⟨fun _ => rfl, ⟨⟨.cur⟩, .elicitusPetriInFinemEtMedium, rfl, rfl⟩⟩,
            ⟨⟨.cur⟩, rfl⟩,
            ⟨fun s => ⟨⟨s⟩, rfl⟩, rfl⟩,
            ⟨?_, ?_, ?_, ?_⟩⟩
    · intro c; cases c with | mk s => cases s <;> decide
    · intro c; cases c with | mk s => cases s <;> decide
    · intro c₁ c₂ h1 h2
      cases c₁ with | mk s₁ => cases c₂ with | mk s₂ =>
        cases s₁ <;> cases s₂ <;> simp [witnessState] at h1 h2 <;> decide
    · intro c₁ c₂ h1 h2 h3
      cases c₁ with | mk s₁ => cases c₂ with | mk s₂ =>
        cases s₁ <;> cases s₂ <;> simp [witnessState] at h1 h2 h3 <;> decide
  · -- RespondeoQ8
    refine ⟨?_, ?_, ?_⟩
    · -- q8.a1
      refine ⟨?_, ?_,
              ⟨.elicitusPetriInFinemSolum, .beatitudoUniversalis, Or.inr (Or.inl ⟨rfl, rfl⟩), Or.inl rfl⟩,
              ⟨.elicitusPauliSubBonumApparens, .delectatioApparensDeficiens,
                Or.inr (Or.inr ⟨rfl, rfl⟩), rfl, (fun h => by rcases h with h | h <;> cases h)⟩⟩
      · intro a o hV
        rcases hV with ⟨_, rfl | rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩
        · exact ⟨trivial, Or.inl (Or.inl rfl), id⟩
        · exact ⟨trivial, Or.inl (Or.inr rfl), id⟩
        · exact ⟨trivial, Or.inl (Or.inl rfl), id⟩
        · exact ⟨trivial, Or.inr rfl, id⟩
      · intro o
        cases o <;> simp [witnessState]
    · -- q8.a2
      refine ⟨?_, fun _ _ h => h, fun _ _ h => h,
              ⟨⟨petrusViator⟩, .beatitudoUniversalis, .medicinaSalutis, rfl, rfl, (fun h => by cases h)⟩⟩
      intro _ o hOr
      rcases hOr with rfl | rfl <;> rfl
    · -- q8.a3
      refine ⟨⟨.elicitusPetriInFinemSolum, .beatitudoUniversalis, rfl, Or.inr ⟨rfl, rfl⟩, ?_⟩,
              ?_,
              ⟨.beatitudoUniversalis, .medicinaSalutis, (fun h => by cases h), rfl, rfl, rfl,
                ⟨.elicitusPetriInFinemEtMedium, Or.inl ⟨rfl, Or.inl rfl⟩, Or.inl ⟨rfl, Or.inr rfl⟩⟩⟩⟩
      · intro m rfl hT
        rcases hT with ⟨hA, _⟩ | ⟨_, hO⟩
        · cases hA
        · cases hO
      · intro m rfl
        exact ⟨.beatitudoUniversalis, rfl, rfl⟩
  · -- RespondeoQ9
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- q9.a1
      exact ⟨fun _ => ⟨Or.inl rfl, (fun h => by cases h)⟩, fun _ => rfl⟩
    · -- q9.a2
      exact ⟨fun _ => ⟨(fun h => by cases h),
                       (fun h => by rcases h with h | h <;> cases h),
                       (fun h => by cases h)⟩,
             ⟨petrusViator, Or.inl rfl, Or.inr (Or.inl rfl)⟩⟩
    · -- q9.a3
      refine ⟨?_, ?_, ⟨⟨petrusViator⟩, .beatitudoUniversalis, .medicinaSalutis, rfl, rfl⟩⟩
      · intro _ x ⟨h1, h2⟩
        exact absurd (h1.symm.trans h2) (by decide)
      · intro _ f m ⟨hf, hm⟩
        subst hf; subst hm
        exact ⟨(fun h => by cases h), (fun h => by cases h), rfl, rfl, rfl⟩
    · -- q9.a4
      intro ag
      exact ⟨(by simp [witnessState, omega0Ontologia]), rfl, (fun h => by cases h), rfl⟩
    · -- q9.a5
      refine ⟨fun _ => trivial, fun _ rfl => Or.inl rfl,
              ⟨.corpusNaturaleLapideum, ⟨petrusViator⟩, rfl, Or.inl rfl, trivial⟩,
              ?_, ?_⟩
      · intro c _ hCorp _
        rcases hCorp with rfl | rfl | rfl <;>
          exact ⟨(fun h => by cases h),
                 (fun h => by cases h),
                 (fun h => by rcases h with h | h | ⟨h, _⟩ <;> cases h),
                 id⟩
      · intro _ _
        exact ⟨⟨fun h => CausalitasModus.noConfusion h, trivial⟩,
               ⟨.corpusNaturaleLapideum, ⟨petrusViator⟩, rfl, rfl⟩⟩
    · -- q9.a6
      exact ⟨⟨.deusActusPurus, rfl, fun _ => rfl⟩,
             (fun e _ h => by subst h; rfl),
             ⟨.angelusMichael, (fun h => by cases h), fun _ h => EntitasUniversi.noConfusion h⟩⟩
  · -- RespondeoQ10
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- q10.a1
      refine ⟨fun _ => ⟨.beatitudoUniversalis, rfl, rfl⟩, ?_⟩
      intro _ a hEl
      rcases hEl with ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> simp [witnessState]
    · -- q10.a2
      refine ⟨fun _ _ _ => ⟨id, id⟩, ?_, ?_,
              ⟨christusComprehensorHumanitas, .beatitudoUniversalis, rfl, rfl, rfl⟩,
              ⟨petrusViator, .medicinaSalutis, rfl, rfl⟩⟩
      · intro ag o _ ⟨hag, ho⟩
        subst hag; subst ho
        exact Or.inr (Or.inr ⟨rfl, rfl⟩)
      · intro _ o _ hPart
        cases o <;> simp [witnessState, naturaBoniOmega0] at hPart
        exact ⟨id, (fun h => by rcases h with h | h | ⟨h, _⟩ <;> cases h)⟩
    · -- q10.a3
      refine ⟨?_, ?_, ⟨.actusExConcupiscentiaLigataRatione, rfl⟩⟩
      · intro _ a hR
        cases a <;> simp [witnessState, habetUsumRationisOmega0, omega0OrdoModalis] at hR ⊢
      · intro a hL
        cases a <;> simp [witnessState] at hL
        exact ⟨id, rfl⟩
    · -- q10.a4
      refine ⟨?_, ?_, ⟨.deusActusPurus, ⟨petrusViator⟩, .elicitusPetriInFinemEtMedium, rfl, rfl, rfl⟩⟩
      · intro g _ hg
        cases g <;> simp [witnessState, omega0Ontologia, gradusOf] at hg ⊢
      · intro g _ a ⟨hg, hW, ha⟩
        subst hg; subst ha
        exact ⟨rfl, rfl, trivial, ⟨rfl, hW, rfl⟩, ⟨rfl, hW, rfl⟩, id⟩
  · -- DisputatioSoundness
    refine ⟨⟨rfl, rfl, rfl, (fun r => nomatch r), fun _ _ => rfl⟩,
            ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, fun _ _ => rfl⟩,
            ⟨rfl, rfl, rfl, rfl, fun _ _ => rfl, fun _ _ => rfl⟩,
            ?_⟩
    intro art hBij
    refine ⟨hBij, ?_, ?_⟩
    · intro n _
      simp [witnessState, mappaOrdinariaOmega0, hBij]
    · intro r o hNe
      simp [witnessState, mappaOrdinariaOmega0, hNe]

/-- Confirming that `witnessState`'s isolated bridge premises (`defaultIP`) strictly differ from `suspendedIP`. -/
theorem witness_ip_ne_suspended : witnessState.ip ≠ suspendedIP := by
  intro h
  have h61 := congrArg ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia h
  have hTrue : defaultIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia := defaultIP_0061_holds
  change defaultIP.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia = False at h61
  rw [h61] at hTrue
  exact hTrue

/-- Physics-invariance verification over `Ω₀` contrasting `historicalPhysIP` and `detachedPhysIP`. -/
theorem witness_physics_invariant :
    @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
      ModernDetachedCosmology detachedPhysIP ∧
    witnessState.q9a5_celestial_body_only_per_accidens_via_body_and_sense := by
  have hInv := respondeoBody_physics_invariant witnessState witness_satisfies_body
    historicalPhysIP detachedPhysIP
  exact ⟨hInv.2.1.1, hInv.2.2.1, hInv.2.1.2⟩

end FormalSumma.Models.I_II_Q06_Q10_DeActibusHumanisModel
