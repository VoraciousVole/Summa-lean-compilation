import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q16_Q18_DeActibusHumanis

/-!
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "UltimusFinis", "Electio", "Ratio", "Imperium", "Habitus", "Virtus", "Simpliciter", "SecundumQuid", "Ens", "Esse", "Substantia", "Accidens", "Motus", "Conveniens", "PerSe", "PerAccidens", "Natura", "Circumstantia"]
@english_summary "Concrete Ω₀-grounded witness model proving joint satisfiability and non-triviality of the Wave-4 Tier-1 deepened RespondeoBody for ST I-II, qq. 16-18 (De usu, De imperio, and De bonitate et malitia humanorum actuum in generali) over EntitasUniversi, petrusViator, paulusViator, omega0Ontologia, and omega0OrdoModalis."
-/

namespace FormalSumma.Models.I_II_Q16_Q18_DeActibusHumanisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q16_Q18_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q16_Q18_DeActibusHumanis

/-- Canonical Thomistic universe witness bound identically to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact `rfl` unification between `witnessUniverse` and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-! ### Concrete Action, Object, and Moral-Species Fibers over `Ω₀` -/

/-- Moral objects spanning ultimate beatitude, salutary intermediate means, evil theft, and indifferent objects. -/
inductive ObiectumOmega0 where
  | beatitudoUltima
  | eleemosynaMedia
  | furtumRepugnans
  | levatioFestucaeNeutra
  deriving DecidableEq, Repr

/-- Moral species illustrating *per se* containment (almsgiving under charity) and *per accidens* non-containment (theft for alms / walking). -/
inductive SpeciesMoralisOmega0 where
  | speciesCaritatisFinis
  | speciesEleemosynaeObiecti
  | speciesFurtiObiecti
  | speciesIndifferensAmbulationis
  deriving DecidableEq, Repr

/-- Concrete action tokens covering all 24 articles of `ST I-II, qq. 16-18`. -/
inductive ActusOmega0 where
  | fruitioBeatitudinis
  | electioInternaPetri
  | ususReferensRationis
  | imperiumRationisPetri
  | ususExecutivusVoluntatis
  | primusMotusNaturalisVoluntatis
  | motusBrutiInstinctivus
  | apprehensioEvidensRationis
  | assensusVoluntariusFidei
  | motusSensitivusObediens
  | motusSensitivusResistens
  | operatioVegetabilisCumDisp
  | motusMembriVoluntariusLiber
  | motusMembriImpeditusCorporaliter
  | actusInteriorCaritatis
  | actusExteriorEleemosynaPerSe
  | actusExteriorFurtumPerAccidens
  | actusHumanusCircumstantiaDeficiens
  | actusHumanusIndifferensInSpecieBonusInIndividuo
  | actusHominisIndifferensIndividuus
  deriving DecidableEq, Repr

private def agensActusOmega0 : ActusOmega0 → EntitasUniversi
  | .motusBrutiInstinctivus        => .animalIrrationaleBrutum
  | .actusExteriorFurtumPerAccidens => .homo paulusViator
  | _                              => .homo petrusViator

private def facultasActusOmega0 : ActusOmega0 → FacultasActus
  | .ususReferensRationis       => .ratio
  | .imperiumRationisPetri      => .ratio
  | .apprehensioEvidensRationis => .ratio
  | .assensusVoluntariusFidei   => .ratio
  | .motusSensitivusObediens    => .appetitusSensitivus
  | .motusSensitivusResistens   => .appetitusSensitivus
  | .operatioVegetabilisCumDisp => .animaVegetabilis
  | .motusMembriVoluntariusLiber => .potentiaMotivaExterna
  | .motusMembriImpeditusCorporaliter => .potentiaMotivaExterna
  | .actusExteriorEleemosynaPerSe => .potentiaMotivaExterna
  | .actusExteriorFurtumPerAccidens => .potentiaMotivaExterna
  | .motusBrutiInstinctivus     => .appetitusSensitivus
  | _                           => .voluntas

private def genusActusOmega0 : ActusOmega0 → GenusActus
  | .motusBrutiInstinctivus            => .actusHominis
  | .operatioVegetabilisCumDisp        => .actusHominis
  | .motusMembriImpeditusCorporaliter  => .actusHominis
  | .actusHominisIndifferensIndividuus => .actusHominis
  | _                                  => .actusHumanus

private def ordoActusOmega0 : ActusOmega0 → GradusExecutionis
  | .electioInternaPetri      => .electioInterna
  | .ususReferensRationis     => .ususInRationeReferente
  | .imperiumRationisPetri    => .imperiumRationis
  | .ususExecutivusVoluntatis => .ususPotentiaeExecutivae
  | _                         => .actusAlius

private def stageRankOmega0 : GradusExecutionis → Option Nat
  | .electioInterna          => some 0
  | .ususInRationeReferente  => some 1
  | .imperiumRationis        => some 2
  | .ususPotentiaeExecutivae => some 3
  | .actusAlius              => none

private def praeceditOmega0 (a b : ActusOmega0) : Prop :=
  match stageRankOmega0 (ordoActusOmega0 a), stageRankOmega0 (ordoActusOmega0 b) with
  | some ra, some rb => ra < rb
  | _,       _       => False

private def conditioObiectiOmega0 : ActusOmega0 → ConditioObiecti
  | .actusExteriorFurtumPerAccidens                  => .repugnansRationi
  | .actusHumanusIndifferensInSpecieBonusInIndividuo => .neuterAdRationem
  | .actusHominisIndifferensIndividuus               => .neuterAdRationem
  | _                                                => .conveniensRationi

private def circumstantiaeDebitaeOmega0 : ActusOmega0 → Bool
  | .actusHumanusCircumstantiaDeficiens => false
  | _                                   => true

private def finisDebitusOmega0 : ActusOmega0 → Bool
  | .actusExteriorFurtumPerAccidens => false
  | _                               => true

private def estBonumHumanumSimpliciter (a : ActusOmega0) : Bool :=
  (genusActusOmega0 a == .actusHumanus) &&
  (conditioObiectiOmega0 a != .repugnansRationi) &&
  circumstantiaeDebitaeOmega0 a &&
  finisDebitusOmega0 a

private def estMalumHumanumSimpliciter (a : ActusOmega0) : Bool :=
  (genusActusOmega0 a == .actusHumanus) &&
  ((conditioObiectiOmega0 a == .repugnansRationi) ||
   (!circumstantiaeDebitaeOmega0 a) ||
   (!finisDebitusOmega0 a))

private def qualitasSpecieiOmega0 (a : ActusOmega0) : QualitasMoralis :=
  match conditioObiectiOmega0 a with
  | .conveniensRationi => .bonum
  | .repugnansRationi  => .malum
  | .neuterAdRationem  => .indifferens

private def qualitasIndividuiOmega0 (a : ActusOmega0) : QualitasMoralis :=
  match genusActusOmega0 a with
  | .actusHumanus => if estBonumHumanumSimpliciter a then .bonum else .malum
  | .actusHominis => qualitasSpecieiOmega0 a

private def obiectumActusOmega0 : ActusOmega0 → ObiectumOmega0
  | .fruitioBeatitudinis                              => .beatitudoUltima
  | .actusInteriorCaritatis                           => .beatitudoUltima
  | .actusExteriorEleemosynaPerSe                     => .eleemosynaMedia
  | .actusExteriorFurtumPerAccidens                   => .furtumRepugnans
  | .actusHumanusIndifferensInSpecieBonusInIndividuo  => .levatioFestucaeNeutra
  | .actusHominisIndifferensIndividuus                => .levatioFestucaeNeutra
  | _                                                 => .eleemosynaMedia

private def finisActusOmega0 : ActusOmega0 → ObiectumOmega0
  | _ => .beatitudoUltima

private def actusInteriorOmega0 : ActusOmega0 → ActusOmega0
  | _ => .actusInteriorCaritatis

private def speciesExObiectoOmega0 : ActusOmega0 → SpeciesMoralisOmega0
  | .fruitioBeatitudinis          => .speciesCaritatisFinis
  | .actusInteriorCaritatis       => .speciesCaritatisFinis
  | .actusExteriorEleemosynaPerSe => .speciesEleemosynaeObiecti
  | .actusExteriorFurtumPerAccidens => .speciesFurtiObiecti
  | .actusHumanusIndifferensInSpecieBonusInIndividuo => .speciesIndifferensAmbulationis
  | .actusHominisIndifferensIndividuus => .speciesIndifferensAmbulationis
  | _                             => .speciesEleemosynaeObiecti

private def speciesExFineOmega0 (a : ActusOmega0) : SpeciesMoralisOmega0 :=
  speciesExObiectoOmega0 (actusInteriorOmega0 a)

private def imperariSimpliciterOmega0 : ActusOmega0 → Prop
  | .ususExecutivusVoluntatis   => True
  | .assensusVoluntariusFidei   => True
  | .motusSensitivusObediens    => True
  | .motusMembriVoluntariusLiber => True
  | .actusExteriorEleemosynaPerSe => True
  | _                           => False

private def mappaOrdQ16Q18Omega0 (art : ArticulusQ16Q18) (r o : Nat) : Option ModusResponsionis :=
  if estArticulusBijectivus art && decide (r = o) then some .refutatioPraemissae else none

/-! ### Canonical Witness State Grounded in `Ω₀` -/

/--
@non_trivial_witness
Concrete `I_II_Q16_Q18_DeActibusHumanisState` instantiated over `Ω₀`, `EntitasUniversi`,
`petrusViator`, `paulusViator`, `omega0Ontologia`, `omega0OrdoModalis`, and `defaultIP`.
-/
def witnessState : I_II_Q16_Q18_DeActibusHumanisState where
  Entitas        := EntitasUniversi
  Actus          := ActusOmega0
  Obiectum       := ObiectumOmega0
  SpeciesMoralis := SpeciesMoralisOmega0
  ontologia      := omega0Ontologia
  ordoModalis    := omega0OrdoModalis
  ip             := defaultIP
  ususObiectiPred := {
    simpliciter := fun o => o ≠ .beatitudoUltima
    secundumQuid := fun r o =>
      match r with
      | .finisIntermedius   => o = .eleemosynaMedia
      | .finisUltimusPerSe  => False
      | _                   => o ≠ .beatitudoUltima
  }
  ususAgentisPred := {
    simpliciter := fun e => omega0Ontologia.gradus e = .substantiaCompositaRationalis
    secundumQuid := fun r e =>
      r = .instinctusNaturalis ∧ e = .animalIrrationaleBrutum
  }
  imperiumQualPred := {
    simpliciter := fun a => a = .imperiumRationisPetri
    secundumQuid := fun r a =>
      r = .secundumVirtutemMoventemVoluntatis ∧ a = .imperiumRationisPetri
  }
  imperariPred := {
    simpliciter := imperariSimpliciterOmega0
    secundumQuid := fun r a =>
      match r, a with
      | .secundumExercitiumActus,           .apprehensioEvidensRationis => True
      | .secundumExercitiumActus,           .assensusVoluntariusFidei   => True
      | .secundumAssensumNonEvidentem,      .assensusVoluntariusFidei   => True
      | .actusPraeviusAutDispositioCorporis, .operatioVegetabilisCumDisp => True
      | _,                                  _                           => False
  }
  unumInGenereMoris := {
    simpliciter := fun p =>
      p = (.imperiumRationisPetri, .motusMembriVoluntariusLiber)
    secundumQuid := fun r p =>
      r = .secundumFormamEtMateriamActusHumani ∧
      p = (.imperiumRationisPetri, .motusMembriVoluntariusLiber)
  }
  distinctioImperiiEtImperati := {
    idemRe := fun x y => facultasActusOmega0 x = facultasActusOmega0 y
    differensRatione := fun x y => x ≠ y
  }
  bonitasPred := {
    simpliciter := fun a => estBonumHumanumSimpliciter a = true
    secundumQuid := fun r a =>
      match r with
      | .secundumEsseActuale    => True
      | .secundumObiectum       => conditioObiectiOmega0 a = .conveniensRationi
      | .secundumCircumstantiam => circumstantiaeDebitaeOmega0 a = true
      | .secundumFinem          => finisDebitusOmega0 a = true
  }
  malitiaPred := {
    simpliciter := fun a => estMalumHumanumSimpliciter a = true
    secundumQuid := fun r a =>
      match r with
      | .secundumEsseActuale    => False
      | .secundumObiectum       => conditioObiectiOmega0 a = .repugnansRationi
      | .secundumCircumstantiam => circumstantiaeDebitaeOmega0 a = false
      | .secundumFinem          => finisDebitusOmega0 a = false
  }
  agensActus                                  := agensActusOmega0
  facultasActus                               := facultasActusOmega0
  genusActus                                  := genusActusOmega0
  applicatAdOperationem                       := fun a e =>
    (a == .ususExecutivusVoluntatis) && (e == .homo petrusViator)
  praesupponitActumRationis                   := fun _ => true
  estAnimalBrutum                             := fun e => e == .animalIrrationaleBrutum
  cognoscitProportionemAdFinem                := fun e =>
    decide (omega0Ontologia.gradus e = .substantiaCompositaRationalis)
  agitImpetuNaturali                          := fun e => e == .animalIrrationaleBrutum
  estFinisIntermedius                         := fun o => o == .eleemosynaMedia
  ordoActusHumani                             := ordoActusOmega0
  habitudoVoluntatisActus                     := fun a =>
    match ordoActusOmega0 a with
    | .electioInterna          => some .proportioInternaAdRem
    | .ususPotentiaeExecutivae => some .realisAssecutioVelExsecutio
    | _                        => none
  estImperiumActus                            := fun a => a == .imperiumRationisPetri
  ordinatCumIntimatione                       := fun a => a == .imperiumRationisPetri
  praesupponitVirtutemVoluntatis              := fun a => a == .imperiumRationisPetri
  estActusVoluntatisInPotestate               := fun a => a == .ususExecutivusVoluntatis
  estPrimusMotusNaturalisVoluntatis           := fun a => a == .primusMotusNaturalisVoluntatis
  modusAppetitusActus                         := fun a =>
    match facultasActusOmega0 a with
    | .animaVegetabilis    => .appetitusNaturalis
    | .appetitusSensitivus => .appetitusAnimalis
    | _                    => .appetitusRationalis
  principatusRationisSuper                    := fun f =>
    match f with
    | .appetitusSensitivus => some .politicusEtRegalis
    | _                    => none
  potestResisterePerPassionesVelImaginationem := fun a => a == .motusSensitivusResistens
  habetDispositionemPraeviaCorporis           := fun a => a == .operatioVegetabilisCumDisp
  habetEsseActualeActus                       := fun _ => true
  habetPlenitudinemEssendiDebitam             := estBonumHumanumSimpliciter
  conditioObiectiActus                        := conditioObiectiOmega0
  circumstantiaEntitasQ18                     := fun _ => .albedoInhaerens
  circumstantiaeDebitae                       := circumstantiaeDebitaeOmega0
  finisDebitus                                := finisDebitusOmega0
  qualitasSpecieiExObiecto                    := qualitasSpecieiOmega0
  qualitasIndividuiActus                      := qualitasIndividuiOmega0
  obiectumActus                               := obiectumActusOmega0
  finisActus                                  := finisActusOmega0
  actusInteriorVoluntatis                     := actusInteriorOmega0
  estActusExteriorImperatus                   := fun a =>
    (a == .actusExteriorEleemosynaPerSe) || (a == .actusExteriorFurtumPerAccidens)
  speciesExObiecto                            := speciesExObiectoOmega0
  speciesExFine                               := speciesExFineOmega0
  relatioObiectiAdFinem                       := fun a =>
    if a == .actusExteriorFurtumPerAccidens then .perAccidens else .perSe
  conditioCircumstantiaeActus                 := fun a =>
    if a == .actusExteriorFurtumPerAccidens then .mutatOrdinemRationisSpecialem
    else .augetQuantitatemTantum
  circumstantiaAugetGradum                    := fun _ => true
  mappaDisputatioQ17A6                        := canonicalMappaDisputatioQ17A6
  directRespQ17A6                             := canonicalDirectRespQ17A6
  mappaDisputatioQ17A8                        := canonicalMappaDisputatioQ17A8
  mappaDisputatioOrdinaria                    := mappaOrdQ16Q18Omega0
  estUsusActus                                := fun a => a = .ususExecutivusVoluntatis
  utitur                                      := fun u o =>
    u = .ususExecutivusVoluntatis ∧ o = .eleemosynaMedia
  estFruitio                                  := fun a => a = .fruitioBeatitudinis
  fruitur                                     := fun a o =>
    a = .fruitioBeatitudinis ∧ o = .beatitudoUltima
  estUltimusFinis                             := fun o => o = .beatitudoUltima
  estAdFinem                                  := fun o => o ≠ .beatitudoUltima
  praeceditInOrdineActus                      := praeceditOmega0
  imperatActum                                := fun c a =>
    c = .imperiumRationisPetri ∧ a = .motusMembriVoluntariusLiber
  estExercitiumRationis                       := fun a =>
    a = .apprehensioEvidensRationis ∨ a = .assensusVoluntariusFidei
  estApprehensioEvidens                       := fun a => a = .apprehensioEvidensRationis
  estAssensusVoluntarius                      := fun a => a = .assensusVoluntariusFidei
  organumPotentiaeMotivae                     := fun m =>
    m = .motusMembriVoluntariusLiber ∨ m = .motusMembriImpeditusCorporaliter
  motusVoluntariusMembri                      := fun m => m = .motusMembriVoluntariusLiber
  impedimentumOrgani                          := fun m => m = .motusMembriImpeditusCorporaliter
  speciesFormalis                             := fun a s => s = speciesExFineOmega0 a
  speciesMaterialis                           := fun a s => s = speciesExObiectoOmega0 a
  contineturSubGenere                         := fun sSub sSup =>
    sSub = .speciesEleemosynaeObiecti ∧ sSup = .speciesCaritatisFinis
  circumstantiaConstituitNovamSpeciem         := fun a =>
    a = .actusExteriorFurtumPerAccidens

/-! ### Joint Satisfiability & Non-Triviality Theorems -/

/-- Note on typo-free constructor naming: verify `operatioVegetabilisCumDisp` above. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, defaultIP_all_hold⟩
  · -- RespondeoQ16
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- q16.a1
      refine ⟨?_, ⟨.ususExecutivusVoluntatis, rfl⟩⟩
      intro u rfl
      exact ⟨rfl, rfl, ⟨.homo petrusViator, rfl⟩⟩
    · -- q16.a2
      refine ⟨?_, ?_, ⟨.homo petrusViator, .animalIrrationaleBrutum, rfl, rfl⟩⟩
      · intro e hRat
        exact ⟨decide_eq_true hRat, hRat⟩
      · intro e hBr
        cases e <;> simp [witnessState] at hBr
        exact ⟨rfl, rfl, (fun h => by cases h), ⟨rfl, rfl⟩⟩
    · -- q16.a3
      refine ⟨?_, ?_, ?_, ⟨.beatitudoUltima, rfl⟩,
              ⟨.ususExecutivusVoluntatis, .eleemosynaMedia, ⟨rfl, rfl⟩, rfl⟩⟩
      · intro _ rfl
        exact ⟨⟨.fruitioBeatitudinis, rfl, rfl, rfl⟩,
               fun h => h rfl, id,
               fun _ ⟨_, hO⟩ => ObiectumOmega0.noConfusion hO⟩
      · intro u x ⟨hu, hx⟩
        subst hu; subst hx
        exact ⟨rfl, (fun h => by cases h), (fun h => by cases h), (fun h => by cases h)⟩
      · intro x hx
        cases x <;> simp [witnessState] at hx
        exact ⟨(fun h => by cases h), (fun h => by cases h), rfl⟩
    · -- q16.a4
      refine ⟨?_, ⟨.electioInternaPetri, .ususExecutivusVoluntatis, rfl, rfl⟩⟩
      intro el ue hEl hUe
      cases el <;> simp [witnessState, ordoActusOmega0] at hEl
      cases ue <;> simp [witnessState, ordoActusOmega0] at hUe
      dsimp [witnessState, praeceditOmega0, ordoActusOmega0, stageRankOmega0]
      exact ⟨rfl, rfl, (by decide), (by decide)⟩
  · -- RespondeoQ17
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- q17.a1
      refine ⟨?_, ⟨.imperiumRationisPetri, rfl⟩⟩
      intro i hi
      cases i <;> simp [witnessState] at hi
      exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
    · -- q17.a2
      refine ⟨?_, ⟨.motusBrutiInstinctivus, rfl⟩⟩
      intro a ha
      cases a <;> simp [witnessState, agensActusOmega0] at ha ⊢
    · -- q17.a3
      refine ⟨?_, ⟨.ususReferensRationis, .imperiumRationisPetri, .ususExecutivusVoluntatis, rfl, rfl, rfl⟩⟩
      intro ur imp ue hUr hImp hUe
      cases ur <;> simp [witnessState, ordoActusOmega0] at hUr
      cases imp <;> simp [witnessState, ordoActusOmega0] at hImp
      cases ue <;> simp [witnessState, ordoActusOmega0] at hUe
      dsimp [witnessState, praeceditOmega0, ordoActusOmega0, stageRankOmega0]
      exact ⟨(by decide), (by decide), (by decide), (by decide)⟩
    · -- q17.a4
      refine ⟨?_, ⟨.imperiumRationisPetri, .motusMembriVoluntariusLiber, rfl, rfl⟩⟩
      intro c a ⟨hc, ha⟩
      subst hc; subst ha
      exact ⟨rfl, (fun h => by cases h), rfl, ⟨rfl, rfl⟩,
             fun h => RespectusUnitatisImperii.noConfusion h.1,
             (fun h => by cases h), (fun h => by cases h)⟩
    · -- q17.a5
      refine ⟨?_, ?_, ⟨.ususExecutivusVoluntatis, .primusMotusNaturalisVoluntatis, rfl, rfl⟩⟩
      · intro a ha
        cases a <;> simp [witnessState] at ha
        exact ⟨rfl, trivial⟩
      · intro a ha
        cases a <;> simp [witnessState] at ha
        exact ⟨rfl, id⟩
    · -- q17.a6
      refine ⟨?_, ?_, ?_, ?_,
              ⟨.apprehensioEvidensRationis, .assensusVoluntariusFidei, rfl, rfl, Or.inl rfl, rfl, rfl⟩⟩
      · intro _ _ hEx
        rcases hEx with rfl | rfl <;> trivial
      · intro _ _ rfl
        exact ⟨id, id⟩
      · intro _ _ rfl
        exact ⟨trivial, trivial⟩
      · intro a ⟨ha, h⟩
        subst ha
        cases h
    · -- q17.a7
      refine ⟨?_, rfl, (fun h => by cases h),
              ⟨.motusSensitivusObediens, .motusSensitivusResistens,
                rfl, trivial, rfl, rfl, trivial, id⟩⟩
      intro a ha
      cases a <;> simp [witnessState, facultasActusOmega0] at ha ⊢
    · -- q17.a8
      refine ⟨?_, ⟨.operatioVegetabilisCumDisp, rfl, rfl⟩⟩
      intro a ha
      cases a <;> simp [witnessState, facultasActusOmega0] at ha
      exact ⟨rfl, id, id, fun _ => trivial⟩
    · -- q17.a9
      refine ⟨?_, ?_, ?_,
              ⟨.motusMembriVoluntariusLiber, .motusMembriImpeditusCorporaliter,
                Or.inl rfl, rfl, (fun h => by cases h), Or.inr rfl, Or.inr rfl⟩⟩
      · intro m hOrg
        rcases hOrg with rfl | rfl <;> rfl
      · intro _ _ rfl _
        exact trivial
      · intro m hOrg hDisj
        rcases hOrg with rfl | rfl
        · rcases hDisj with hNV | hImp
          · exact False.elim (hNV rfl)
          · cases hImp
        · exact id
  · -- RespondeoQ18
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- q18.a1
      refine ⟨fun _ _ => trivial, fun _ _ => Iff.rfl,
              ⟨.actusExteriorFurtumPerAccidens, rfl, rfl, rfl, (fun h => by cases h)⟩⟩
    · -- q18.a2
      refine ⟨?_, ?_⟩
      · intro a hC
        exact ⟨hC, fun hR => ConditioObiecti.noConfusion (hC.symm.trans hR)⟩
      · intro a hR
        exact ⟨hR, fun hC => ConditioObiecti.noConfusion (hR.symm.trans hC)⟩
    · -- q18.a3
      refine ⟨fun _ => rfl, ?_⟩
      intro a hG hCD
      cases a <;> simp [witnessState, genusActusOmega0, circumstantiaeDebitaeOmega0,
        estMalumHumanumSimpliciter, estBonumHumanumSimpliciter] at hG hCD ⊢
    · -- q18.a4
      refine ⟨fun _ h => h, fun _ h => h, ?_, ?_⟩
      · intro a hG
        cases a <;> simp [witnessState, genusActusOmega0, estBonumHumanumSimpliciter,
          conditioObiectiOmega0, circumstantiaeDebitaeOmega0, finisDebitusOmega0] at hG ⊢
      · intro a hG
        cases a <;> simp [witnessState, genusActusOmega0, estMalumHumanumSimpliciter,
          conditioObiectiOmega0, circumstantiaeDebitaeOmega0, finisDebitusOmega0] at hG ⊢
    · -- q18.a5
      refine ⟨?_, ⟨.actusExteriorEleemosynaPerSe, .actusExteriorFurtumPerAccidens, rfl, rfl, rfl, rfl⟩⟩
      intro a
      dsimp [witnessState, qualitasSpecieiOmega0, conditioObiectiOmega0]
      cases a <;> decide
    · -- q18.a6
      refine ⟨fun _ => rfl, fun _ => rfl, fun _ _ => ⟨rfl, rfl⟩,
              ⟨.actusExteriorEleemosynaPerSe, rfl, (fun h => by cases h)⟩⟩
    · -- q18.a7
      refine ⟨?_, ?_,
              ⟨.actusExteriorEleemosynaPerSe, .actusExteriorFurtumPerAccidens, rfl, rfl, rfl, rfl⟩⟩
      · intro a hExt hPS
        cases a <;> simp [witnessState] at hExt hPS
        exact ⟨⟨rfl, rfl⟩, (fun ⟨h, _⟩ => by cases h)⟩
      · intro a hExt hPA
        cases a <;> simp [witnessState] at hExt hPA
        exact ⟨(fun ⟨h, _⟩ => by cases h), (fun ⟨h, _⟩ => by cases h)⟩
    · -- q18.a8
      exact ⟨.actusHumanusIndifferensInSpecieBonusInIndividuo, rfl, rfl, rfl⟩
    · -- q18.a9
      refine ⟨?_, ⟨.actusHominisIndifferensIndividuus, rfl, rfl,
                   (fun h => by cases h), (fun h => by cases h)⟩⟩
      intro a hG
      dsimp [witnessState, genusActusOmega0, qualitasIndividuiOmega0,
        estBonumHumanumSimpliciter, estMalumHumanumSimpliciter,
        conditioObiectiOmega0, circumstantiaeDebitaeOmega0, finisDebitusOmega0] at hG ⊢
      cases a <;> simp at hG <;> decide
    · -- q18.a10
      refine ⟨?_, ⟨.actusExteriorFurtumPerAccidens, rfl⟩⟩
      intro a
      dsimp [witnessState]
      cases a <;> decide
    · -- q18.a11
      exact ⟨.actusExteriorEleemosynaPerSe, rfl, rfl, (fun h => by cases h)⟩
  · -- RespondeoDisputatio
    refine ⟨⟨rfl, rfl, ?_, rfl, rfl, rfl, fun _ _ => rfl⟩,
            ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, fun _ _ => rfl⟩,
            ?_⟩
    · intro r; cases r <;> decide
    · intro art hBij
      refine ⟨hBij, ?_, ?_⟩
      · intro n _
        simp [witnessState, mappaOrdQ16Q18Omega0, hBij]
      · intro r o hNe
        simp [witnessState, mappaOrdQ16Q18Omega0, hNe]

/--
@non_trivial_witness
Cardinality witness confirming `|D| > 1` in `witnessUniverse = Ω₀`: `petrusViator` and
`paulusViator` are distinct rational agents, and `omega0Ontologia` separates rational composite
substance from brute corporeal substance.
-/
theorem witness_non_trivial_distinct_agents :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.animalIrrationaleBrutum := by
  refine ⟨omega0_non_trivial_agents, Nat.lt_succ_self 1, ?_⟩
  intro h
  cases h

end FormalSumma.Models.I_II_Q16_Q18_DeActibusHumanisModel
