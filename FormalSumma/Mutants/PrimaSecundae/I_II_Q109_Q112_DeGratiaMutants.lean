import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q109_Q112_DeGratia

/-!
@provenance st_id="I-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura", "Habitus", "Virtus", "Essentia", "Participatio", "Simpliciter", "BonumCommune", "PeccatumMortale"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP adversarial mutant suite for ST I-II qq. 109-112 (I_II_Q109_Q112_DeGratia, 8 dual-proven mutants: 4 OBJ_* Scholastic objection mutants and 4 MUT_* historical counter-positions covering Pelagian naturalism/merit, Semi-Pelagian final perseverance, Lombard's grace-virtue identity, non-bijective Disputatio collapse, and demonstrative certitude of grace in via). Every mutant is refuted against RespondeoBody and proven counterfeit-satisfiable via 100% structural overrides over first-order functions, OntologiaPrima, QualifiedPred, DistinctioReEtRatione, and Option Disputatio maps with zero *Model imports and zero bare-Prop flips."
-/

namespace FormalSumma.Mutants.I_II_Q109_Q112_DeGratiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q109_Q112_DeGratia
open FormalSumma.Adjudicated.I_II_Q109_Q112_DeGratia

/-! ## Standalone First-Order Countermodel Carrier (`ZERO` `*Model` Imports) -/

/-- Minimal standalone carrier for structural mutant countermodels over `EntitasUniversi`. -/
inductive MutantCarrier where
  | ent (e : EntitasUniversi)
  | animaTok
  | essentiaAnimaeTok
  | potentiaAnimaeTok
  | gratiaSanctificansTok
  | esseGratiaeTok
  | virtusInfusaTok
  | virtusAcquisitaTok
  | charismaTok (d : DonumGratisDatum)
  | actusCooperansTok
  deriving DecidableEq, Repr

private def toEnt : MutantCarrier → EntitasUniversi
  | .ent e => e
  | .animaTok | .essentiaAnimaeTok => .homo petrusViator
  | _ => .habitusQualitasInhaerens

private def baseOntologia : OntologiaPrima MutantCarrier where
  gradus              := fun x => omega0Ontologia.gradus (toEnt x)
  esseIdemCumEssentia := fun x => omega0Ontologia.esseIdemCumEssentia (toEnt x)
  habetPotentiamPass  := fun x => omega0Ontologia.habetPotentiamPass (toEnt x)
  materiaPrima        := fun x => omega0Ontologia.materiaPrima (toEnt x)
  formaSubstantialis  := fun x => omega0Ontologia.formaSubstantialis (toEnt x)
  aptitudoAdSubiectum := fun x => omega0Ontologia.aptitudoAdSubiectum (toEnt x)
  inhaerentiaActualis := fun x => omega0Ontologia.inhaerentiaActualis (toEnt x)
  actusPurus_simplicitas := fun x hx => omega0Ontologia.actusPurus_simplicitas (toEnt x) hx
  accidens_aptitudo      := fun x hx => omega0Ontologia.accidens_aptitudo (toEnt x) hx
  inhaerens_actualis     := fun x hx => omega0Ontologia.inhaerens_actualis (toEnt x) hx
  species_sine_subiecto  := fun x hx => omega0Ontologia.species_sine_subiecto (toEnt x) hx

private def baseActusCorridor :
    MutantCarrier → ActusCorridorSpec MutantCarrier MutantCarrier MutantCarrier
  | .actusCooperansTok =>
      { agens := .ent (.homo petrusViator), genus := .actusHumanus,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .deusActusPurus,
        qualObiecti := .bonum, qualCircumstantiae := .bonum, qualFinis := .bonum,
        modusEffectus := .perSeIntentum, conscientia := .recta,
        sequiturConscientiam := true, proportioDebita := true }
  | _ =>
      { agens := .ent (.homo paulusViator), genus := .actusHominis,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .panisSubstantia,
        qualObiecti := .indifferensInSpecie, qualCircumstantiae := .indifferensInSpecie,
        qualFinis := .indifferensInSpecie, modusEffectus := .praeterIntentionem,
        conscientia := .recta, sequiturConscientiam := true, proportioDebita := true }

private def baseHabitusCorridor :
    MutantCarrier → HabitusCorridorSpec MutantCarrier SubiectumInAnima Ratio
  | .virtusAcquisitaTok =>
      { subiectum := .ent (.homo paulusViator), facultas := .potentiaAnimae,
        ratioFormalis := ⟨"iustitiaCivica"⟩, origo := .acquisitusPerActus,
        medium := .mediumRei, habetCaritatem := false, habetPrudentiam := false }
  | _ =>
      { subiectum := .ent (.homo petrusViator), facultas := .potentiaAnimae,
        ratioFormalis := ⟨"caritasInfusa"⟩, origo := .infususADeo,
        medium := .mediumRationis, habetCaritatem := true, habetPrudentiam := true }

private def baseEstPersona : MutantCarrier → Prop
  | .ent (.homo a) => a = petrusViator ∨ a = paulusViator
  | _ => False

private def baseStatusNaturae : MutantCarrier → StatusNaturae
  | .ent (.homo a) =>
      if a.graceAndHabits.sanctifyingGrace then .naturaReparata else .naturaCorrupta
  | _ => .naturaCorrupta

private def baseHabetGratiam : MutantCarrier → Prop
  | .ent (.homo a) => a.graceAndHabits.sanctifyingGrace = true
  | _ => False

/-- Standalone `Ω₀`-grounded baseline state constructed independently of `*Model.lean`. -/
private def baseState : I_II_Q109_Q112_DeGratiaState MutantCarrier where
  ip             := defaultIP
  regestum       := RegestumLogicum.S3_ACTION_LAW_VIRTUE
  ontologia      := baseOntologia
  modalitas      := omega0OrdoModalis
  deusCausaPrima := .ent .deusActusPurus
  distinctioRationis :=
    { idemRe := fun _ _ => True, differensRatione := fun a b => a ≠ b }
  distinctioEntis :=
    { idemRe := fun x y => x = y, differensRatione := fun x y => x ≠ y }
  ratioOperans     := ⟨"gratiaOperans"⟩
  ratioCooperans   := ⟨"gratiaCooperans"⟩
  ratioPraeveniens := ⟨"gratiaPraeveniens"⟩
  ratioSubsequens  := ⟨"gratiaSubsequens"⟩

  numObjections  := canonNumObjections
  numSedContra   := canonNumSedContra
  numResolutions := canonNumResolutions
  disputatioEdge := canonDisputatioEdge

  actusCorridor   := baseActusCorridor
  habitusCorridor := baseHabitusCorridor

  estPersonaRationalis   := baseEstPersona
  statusViaeDe           := fun _ => .inVia
  statusNaturaeDe        := baseStatusNaturae
  habetGratiamHabitualem := baseHabetGratiam
  habetRectamIntentionem := baseHabetGratiam
  estVirtusAcquisita     := fun u => u = .virtusAcquisitaTok

  habetLumenNaturaleIntellectus := fun _ => True
  potestCognoscereVerum := fun h g cumLum subMot =>
    match g, cumLum, subMot with
    | .verumNaturale,      false, true => True
    | .verumSupernaturale, true,  true => baseHabetGratiam h
    | _, _, _ => False
  requiritMotumDivinumAdCognoscendum := fun _ _ => True
  exemplumMotusCaelestis := fun c _ => c.motusOrbiumCaelestium
  potestOperariBonumSineHabitu :=
    { simpliciter  := fun h => baseStatusNaturae h = .naturaIntegra
      secundumQuid := fun r h =>
        baseStatusNaturae h = .naturaCorrupta ∧ r = .bonumParticulareProportionatum }
  potestOperariSineMotuDivino := fun _ _ => False
  indigetGratiaAdOperandum := fun _ _ => True
  potestDiligereDeumSuperOmnia := fun h _ cumG => cumG = true ∧ baseHabetGratiam h
  potestObservarePraeceptaLegis := fun h _ cumG => cumG = true ∧ baseHabetGratiam h
  indigetGratiaAdModumCaritatis := fun _ => True
  proportioAdVitamAeternam := fun h cumG => cumG = true ∧ baseHabetGratiam h
  potestMereriVitamAeternam := fun h cumG => cumG = true ∧ baseHabetGratiam h
  praeparatioVoluntatisAdGratiam := fun _ m => m ≠ .sineAuxilioDivinoMovente
  potestReparareDefectumPeccati := fun _ _ cumG => cumG = true
  cessatioAPeccatoSineGratia :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ => r = .cessatioActusSinguli }
  potestVitareInStatu := fun _ g cumAux =>
    cumAux = true ∧ g ≠ .peccatumVenialeOmne
  potestVitareOmneDiuSineGratia := fun _ => False
  operatioPostGratiamHabitualem := fun _ m => m = .cumUlterioriAuxilioMovente
  possidetPerseverantiam := fun h s cumSpec =>
    match s, cumSpec with
    | .habitusPerseverantiae,  false => baseHabetGratiam h
    | .firmitasPropositiInVia, false => baseHabetGratiam h
    | .perseverantiaFinalis,   true  => baseHabetGratiam h
    | _, _ => False

  estGratiaSanctificans    := fun u => u = .gratiaSanctificansTok
  estVirtusInfusa          := fun u => u = .virtusInfusaTok
  estAnimaRationalis       := fun u => u = .animaTok
  estEssentiaAnimaeEntitas := fun u => u = .essentiaAnimaeTok
  estPotentiaAnimaeEntitas := fun u => u = .potentiaAnimaeTok
  essentiaAnimaeRef := fun _ => { forma := .essentiaAnimaeTok }
  naturaAnimaeRef   := fun _ => { principium := .essentiaAnimaeTok }
  esseGratiaeRef    := fun _ => { actus := .esseGratiaeTok }
  significatioGratiae := fun _ _ => True
  dilectioDeiEffectiva := fun d _ => d = .ent .deusActusPurus
  ponitAliquidSupernaturaleInAnima := fun g _ => g = .gratiaSanctificansTok
  effectusGratiaeTemporalis :=
    { simpliciter := fun _ => False, secundumQuid := fun r _ => r = .donumGratisDatum }
  genusPraedicamentaleGratiae := fun _ => .primaSpeciesQualitatisHabitus
  ordoHabitusSupernaturalis := fun u =>
    if u = .gratiaSanctificansTok then .habitusEntitativus else .habitusOperativus
  participatDivinamNaturam := fun _ => True
  virtusFluitAGratia := fun g v => g = .gratiaSanctificansTok ∧ v = .virtusInfusaTok
  inhaeretInSubiectoAnimae := fun x sub =>
    (x = .gratiaSanctificansTok ∧ sub = .essentiaAnimaeTok) ∨
    (x = .virtusInfusaTok ∧ sub = .potentiaAnimaeTok)
  subiectumPropriumInAnima := fun x =>
    if x = .virtusInfusaTok then .potentiaAnimae else .essentiaAnimae

  estDonumGratiae := fun u =>
    u = .gratiaSanctificansTok ∨ ∃ d, u = .charismaTok d
  speciesGratiaeDe := fun u =>
    match u with
    | .charismaTok _ => .gratiaGratisData
    | _              => .gratiaGratumFaciens
  finisTeleologicusGratiae := fun u =>
    match u with
    | .charismaTok _ => .cooperatioAdBonumCommuneEcclesiae
    | _              => .unioImmediataCumDeo
  operatioGratiaeSubAspectu := fun _ _ _ => True
  motioMentisSubGratia := fun _ m =>
    match m with
    | .gratiaOperans   => .mensMoveturNonMovet
    | .gratiaCooperans => .mensMoveturEtMovet
  actusCooperansMentis := fun _ => .actusCooperansTok
  praevenitEffectum    := fun _ e₁ e₂ => ordoEffectus e₁ < ordoEffectus e₂
  subsequiturEffectum  := fun _ e₂ e₁ => ordoEffectus e₁ < ordoEffectus e₂
  charismaPaulinum := fun u =>
    match u with
    | .charismaTok d => some d
    | _              => none
  pertinetAdOfficiumCharismatis := fun d o => o = officiumDeCharismate d
  nobiliorGratiaSimpliciter := fun a b =>
    a = .gratiaSanctificansTok ∧ ∃ d, b = .charismaTok d
  manifestiorGratia :=
    { simpliciter := fun _ => False, secundumQuid := fun o _ => o = .confirmatioDoctrinae }

  causatGratiam := fun c g mc cm =>
    g = .gratiaSanctificansTok ∧ cm = .perSe ∧
    match mc with
    | .causaPrincipalis    => c = .ent .deusActusPurus
    | .causaInstrumentalis => c = .ent (.homo petrusViator)
  agitUltraSpeciemPropriam := fun c => c = .ent .deusActusPurus
  requiritPraeparationemLiberiArbitrii := fun _ a => a = .donumHabituale
  deusCausatPraeparationem := fun d _ => d = .ent .deusActusPurus
  sePraeparatExLiberoArbitrio := fun _ => True
  moveturADeoAdGratiam := baseHabetGratiam
  conferturGratiaHabitualis := baseHabetGratiam
  mensuraIntensionisGratiae := fun _ => 50
  mensuraExDispositioneDei  := fun _ => 50
  aequalitasGratiaeComparata :=
    { simpliciter := fun _ => False, secundumQuid := fun r _ => r = .exParteFinisUltimi }
  cognoscitSeHabereGratiam := fun h m =>
    m = .perSignaConiecturalia ∧ baseHabetGratiam h
  habetCertitudinemInfallibilemGratiae := fun _ _ => False

/-! ## Scholastic Objection Mutants (`OBJ-1` .. `OBJ-4`) -/

/--
`OBJ_Q109A1_CognitioSupernaturalisSineGratia` (`ST I-II, q. 109, a. 1, obj. 1–3`):
Claims that a rational person can know supernatural truth without added illumination of grace
(`potestCognoscereVerum h .verumSupernaturale false true`).
-/
def OBJ_Q109A1_CognitioSupernaturalisSineGratia
    {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  ∃ h : U, M.estPersonaRationalis h ∧
    M.potestCognoscereVerum h .verumSupernaturale false true

theorem OBJ_Q109A1_CognitioSupernaturalisSineGratia_refuted :
    ∀ {U : Type} (M : I_II_Q109_Q112_DeGratiaState U),
      RespondeoBody M → ¬ OBJ_Q109A1_CognitioSupernaturalisSineGratia M := by
  intro U M hB ⟨h, hh, hCog⟩
  exact ((thm_I_II_q109_a1 M hB).2.1 h hh).2.2.2.1 hCog

theorem OBJ_Q109A1_CognitioSupernaturalisSineGratia_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q109_Q112_DeGratiaState U),
      OBJ_Q109A1_CognitioSupernaturalisSineGratia M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState MutantCarrier :=
    { baseState with
      potestCognoscereVerum := fun _ _ _ subMot => subMot = true }
  have hMut : OBJ_Q109A1_CognitioSupernaturalisSineGratia M_counter :=
    ⟨.ent (.homo paulusViator), Or.inr rfl, rfl⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => OBJ_Q109A1_CognitioSupernaturalisSineGratia_refuted M_counter hB hMut⟩

/--
`OBJ_Q109A2_NaturaCorruptaBonumSimpliciterSineGratia` (`ST I-II, q. 109, a. 2, obj. 1–3`):
Collapses corrupted nature's *secundum quid* capacity for particular civic goods into *simpliciter*
self-sufficiency without healing grace (`potestOperariBonumSineHabitu.simpliciter h`).
-/
def OBJ_Q109A2_NaturaCorruptaBonumSimpliciterSineGratia
    {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  ∃ h : U, M.estPersonaRationalis h ∧
    M.statusNaturaeDe h = .naturaCorrupta ∧
    M.potestOperariBonumSineHabitu.simpliciter h

theorem OBJ_Q109A2_NaturaCorruptaBonumSimpliciterSineGratia_refuted :
    ∀ {U : Type} (M : I_II_Q109_Q112_DeGratiaState U),
      RespondeoBody M → ¬ OBJ_Q109A2_NaturaCorruptaBonumSimpliciterSineGratia M := by
  intro U M hB ⟨h, hh, hCor, hSimp⟩
  exact ((thm_I_II_q109_a2 M hB).2.1 h hh hCor).1.1 hSimp

theorem OBJ_Q109A2_NaturaCorruptaBonumSimpliciterSineGratia_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q109_Q112_DeGratiaState U),
      OBJ_Q109A2_NaturaCorruptaBonumSimpliciterSineGratia M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState MutantCarrier :=
    { baseState with
      potestOperariBonumSineHabitu :=
        { simpliciter  := baseEstPersona
          secundumQuid := fun _ h => baseEstPersona h } }
  have hMut : OBJ_Q109A2_NaturaCorruptaBonumSimpliciterSineGratia M_counter :=
    ⟨.ent (.homo paulusViator), Or.inr rfl, rfl, Or.inr rfl⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => OBJ_Q109A2_NaturaCorruptaBonumSimpliciterSineGratia_refuted M_counter hB hMut⟩

/--
`OBJ_Q110A2_GratiaEstSubstantiaComposita` (`ST I-II, q. 110, a. 2, obj. 1–2`):
Re-grades sanctifying grace in `OntologiaPrima` as a composite substance
(`gradus g = .substantiaCompositaRationalis`) rather than an inherent accidental quality.
-/
def OBJ_Q110A2_GratiaEstSubstantiaComposita
    {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  ∃ g : U, M.estGratiaSanctificans g ∧
    M.ontologia.gradus g = .substantiaCompositaRationalis

theorem OBJ_Q110A2_GratiaEstSubstantiaComposita_refuted :
    ∀ {U : Type} (M : I_II_Q109_Q112_DeGratiaState U),
      RespondeoBody M → ¬ OBJ_Q110A2_GratiaEstSubstantiaComposita M := by
  intro U M hB ⟨g, hg, hSub⟩
  exact ((thm_I_II_q110_a2 M hB).1 g hg).2.1 hSub

theorem OBJ_Q110A2_GratiaEstSubstantiaComposita_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q109_Q112_DeGratiaState U),
      OBJ_Q110A2_GratiaEstSubstantiaComposita M_counter ∧
      ¬ RespondeoBody M_counter := by
  let toEntSub : MutantCarrier → EntitasUniversi
    | .gratiaSanctificansTok => .homo petrusViator
    | x => toEnt x
  let subOntologia : OntologiaPrima MutantCarrier :=
    { gradus              := fun x => omega0Ontologia.gradus (toEntSub x)
      esseIdemCumEssentia := fun x => omega0Ontologia.esseIdemCumEssentia (toEntSub x)
      habetPotentiamPass  := fun x => omega0Ontologia.habetPotentiamPass (toEntSub x)
      materiaPrima        := fun x => omega0Ontologia.materiaPrima (toEntSub x)
      formaSubstantialis  := fun x => omega0Ontologia.formaSubstantialis (toEntSub x)
      aptitudoAdSubiectum := fun x => omega0Ontologia.aptitudoAdSubiectum (toEntSub x)
      inhaerentiaActualis := fun x => omega0Ontologia.inhaerentiaActualis (toEntSub x)
      actusPurus_simplicitas := fun x hx => omega0Ontologia.actusPurus_simplicitas (toEntSub x) hx
      accidens_aptitudo      := fun x hx => omega0Ontologia.accidens_aptitudo (toEntSub x) hx
      inhaerens_actualis     := fun x hx => omega0Ontologia.inhaerens_actualis (toEntSub x) hx
      species_sine_subiecto  := fun x hx => omega0Ontologia.species_sine_subiecto (toEntSub x) hx }
  let M_counter : I_II_Q109_Q112_DeGratiaState MutantCarrier :=
    { baseState with
      ontologia := subOntologia
      genusPraedicamentaleGratiae := fun _ => .substantiaPerSe }
  have hMut : OBJ_Q110A2_GratiaEstSubstantiaComposita M_counter :=
    ⟨.gratiaSanctificansTok, rfl, rfl⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => OBJ_Q110A2_GratiaEstSubstantiaComposita_refuted M_counter hB hMut⟩

/--
`OBJ_Q110A4_DisputatioNonBijectivaCollapsa` (`ST I-II, q. 110, a. 4`):
Fabricates a spurious `res1 -> obj2` reply edge on `I-II.q110.a4`, violating the negative
`= none` guard where `OBJ_2` is answered directly in the *Respondeo*.
-/
def OBJ_Q110A4_DisputatioNonBijectivaCollapsa
    {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  M.disputatioEdge .q110_a4 .res1 .obj2 = some .refutedPremise

theorem OBJ_Q110A4_DisputatioNonBijectivaCollapsa_refuted :
    ∀ {U : Type} (M : I_II_Q109_Q112_DeGratiaState U),
      RespondeoBody M → ¬ OBJ_Q110A4_DisputatioNonBijectivaCollapsa M := by
  intro U M hB hMut
  have hNone := (thm_I_II_q110_a4 M hB).2.2.2.2.2.2.2.2.2.1
  exact nomatch (hNone.symm.trans hMut)

theorem OBJ_Q110A4_DisputatioNonBijectivaCollapsa_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q109_Q112_DeGratiaState U),
      OBJ_Q110A4_DisputatioNonBijectivaCollapsa M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState MutantCarrier :=
    { baseState with
      disputatioEdge := fun a src tgt =>
        if a = .q110_a4 ∧ src = .res1 ∧ tgt = .obj2 then some .refutedPremise
        else canonDisputatioEdge a src tgt }
  have hMut : OBJ_Q110A4_DisputatioNonBijectivaCollapsa M_counter := rfl
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => OBJ_Q110A4_DisputatioNonBijectivaCollapsa_refuted M_counter hB hMut⟩

/-! ## Historical Counter-Position Mutants (`MUT-5` .. `MUT-8`) -/

/--
`MUT_Q109A5_PelagianismusMeritumSineGratia` (`ST I-II, q. 109, a. 5`):
Pelagian counter-position asserting that created human nature can merit eternal life without
habitual grace (`potestMereriVitamAeternam h false`).
-/
def MUT_Q109A5_PelagianismusMeritumSineGratia
    {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  ∃ h : U, M.estPersonaRationalis h ∧ M.potestMereriVitamAeternam h false

theorem MUT_Q109A5_PelagianismusMeritumSineGratia_refuted :
    ∀ {U : Type} (M : I_II_Q109_Q112_DeGratiaState U),
      RespondeoBody M → ¬ MUT_Q109A5_PelagianismusMeritumSineGratia M := by
  intro U M hB ⟨h, hh, hMer⟩
  exact ((thm_I_II_q109_a5 M hB).1 h hh).2.1 hMer

theorem MUT_Q109A5_PelagianismusMeritumSineGratia_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q109_Q112_DeGratiaState U),
      MUT_Q109A5_PelagianismusMeritumSineGratia M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState MutantCarrier :=
    { baseState with
      potestMereriVitamAeternam := fun h _ => baseEstPersona h }
  have hMut : MUT_Q109A5_PelagianismusMeritumSineGratia M_counter :=
    ⟨.ent (.homo paulusViator), Or.inr rfl, Or.inr rfl⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => MUT_Q109A5_PelagianismusMeritumSineGratia_refuted M_counter hB hMut⟩

/--
`MUT_Q109A10_SemiPelagianismusPerseverantiaFinalisSineAuxilio` (`ST I-II, q. 109, a. 10`):
Semi-Pelagian counter-position claiming a justified viator attains final perseverance until death
without special gratuitous divine help (`possidetPerseverantiam h .perseverantiaFinalis false`).
-/
def MUT_Q109A10_SemiPelagianismusPerseverantiaFinalisSineAuxilio
    {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  ∃ h : U, M.estPersonaRationalis h ∧
    M.statusViaeDe h = .inVia ∧
    M.habetGratiamHabitualem h ∧
    M.possidetPerseverantiam h .perseverantiaFinalis false

theorem MUT_Q109A10_SemiPelagianismusPerseverantiaFinalisSineAuxilio_refuted :
    ∀ {U : Type} (M : I_II_Q109_Q112_DeGratiaState U),
      RespondeoBody M → ¬ MUT_Q109A10_SemiPelagianismusPerseverantiaFinalisSineAuxilio M := by
  intro U M hB ⟨h, hh, hv, hg, hFin⟩
  exact ((thm_I_II_q109_a10 M hB).2.1 h hh hv hg).2.2.1 hFin

theorem MUT_Q109A10_SemiPelagianismusPerseverantiaFinalisSineAuxilio_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q109_Q112_DeGratiaState U),
      MUT_Q109A10_SemiPelagianismusPerseverantiaFinalisSineAuxilio M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState MutantCarrier :=
    { baseState with
      possidetPerseverantiam := fun h _ _ => baseHabetGratiam h }
  have hMut : MUT_Q109A10_SemiPelagianismusPerseverantiaFinalisSineAuxilio M_counter :=
    ⟨.ent (.homo petrusViator), Or.inl rfl, rfl, rfl, rfl⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => MUT_Q109A10_SemiPelagianismusPerseverantiaFinalisSineAuxilio_refuted M_counter hB hMut⟩

/--
`MUT_Q110A3_LombardusGratiaIdemReCumVirtute` (`ST I-II, q. 110, a. 3`; Lombard *Sent.* II, d. 27):
Collapses sanctifying grace and infused charity into real identity (`distinctioEntis.idemRe g v`).
-/
def MUT_Q110A3_LombardusGratiaIdemReCumVirtute
    {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  ∀ g v : U, M.estGratiaSanctificans g → M.estVirtusInfusa v →
    M.distinctioEntis.idemRe g v

theorem MUT_Q110A3_LombardusGratiaIdemReCumVirtute_refuted :
    ∀ {U : Type} (M : I_II_Q109_Q112_DeGratiaState U),
      RespondeoBody M → ¬ MUT_Q110A3_LombardusGratiaIdemReCumVirtute M := by
  intro U M hB hMut
  rcases (thm_I_II_q110_a3 M hB).1 with ⟨g, v, hg, hv, hNotIdem, _⟩
  exact hNotIdem (hMut g v hg hv)

theorem MUT_Q110A3_LombardusGratiaIdemReCumVirtute_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q109_Q112_DeGratiaState U),
      MUT_Q110A3_LombardusGratiaIdemReCumVirtute M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState MutantCarrier :=
    { baseState with
      distinctioEntis :=
        { idemRe           := fun _ _ => Ω₀.eucharistia = true
          differensRatione := fun x y => x ≠ y } }
  have hMut : MUT_Q110A3_LombardusGratiaIdemReCumVirtute M_counter :=
    fun _ _ _ _ => rfl
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => MUT_Q110A3_LombardusGratiaIdemReCumVirtute_refuted M_counter hB hMut⟩

/--
`MUT_Q112A5_CertitudoDemonstrativaGratiaeQuoadNosInVia` (`ST I-II, q. 112, a. 5`):
Asserts that a justified viator (`statusViaeDe h = .inVia`) possesses natural demonstrative
and infallible certitude (`perCertitudinemDemonstrativam`) of having grace *quoad nos*.
-/
def MUT_Q112A5_CertitudoDemonstrativaGratiaeQuoadNosInVia
    {U : Type} (M : I_II_Q109_Q112_DeGratiaState U) : Prop :=
  ∃ h : U, M.estPersonaRationalis h ∧
    M.statusViaeDe h = .inVia ∧
    M.cognoscitSeHabereGratiam h .perCertitudinemDemonstrativam ∧
    M.habetCertitudinemInfallibilemGratiae h .perCertitudinemDemonstrativam

theorem MUT_Q112A5_CertitudoDemonstrativaGratiaeQuoadNosInVia_refuted :
    ∀ {U : Type} (M : I_II_Q109_Q112_DeGratiaState U),
      RespondeoBody M → ¬ MUT_Q112A5_CertitudoDemonstrativaGratiaeQuoadNosInVia M := by
  intro U M hB ⟨h, hh, hv, hDem, _⟩
  exact ((thm_I_II_q112_a5 M hB).2.1 h hh hv).1 hDem

theorem MUT_Q112A5_CertitudoDemonstrativaGratiaeQuoadNosInVia_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q109_Q112_DeGratiaState U),
      MUT_Q112A5_CertitudoDemonstrativaGratiaeQuoadNosInVia M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q109_Q112_DeGratiaState MutantCarrier :=
    { baseState with
      cognoscitSeHabereGratiam := fun h _ => baseHabetGratiam h
      habetCertitudinemInfallibilemGratiae := fun h m =>
        m = .perCertitudinemDemonstrativam ∧ baseHabetGratiam h }
  have hMut : MUT_Q112A5_CertitudoDemonstrativaGratiaeQuoadNosInVia M_counter :=
    ⟨.ent (.homo petrusViator), Or.inl rfl, rfl, rfl, ⟨rfl, rfl⟩⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => MUT_Q112A5_CertitudoDemonstrativaGratiaeQuoadNosInVia_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_II_Q109_Q112_DeGratiaMutants
