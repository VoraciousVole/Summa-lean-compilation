import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q71_Q73_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Virtus", "Natura", "PeccatumMortale", "PeccatumVeniale", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Ratio", "Iustitia"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP adversarial mutant suite for ST I-II qq. 71-73 (I_II_Q71_Q73_DeVitiisEtPeccatis, 8 dual-proven mutants: 4 OBJ_* Scholastic objection mutants and 4 MUT_* historical/cross-treatise counter-positions). Every mutant is refuted against RespondeoBody and proven counterfeit-satisfiable via 100% structural overrides over first-order functions, QualifiedPred (U × U) pairs, HabitusCorridorSpec, and Option Disputatio maps with zero *Model imports and zero bare-Prop flips."
-/

namespace FormalSumma.Mutants.I_II_Q71_Q73_DeVitiisEtPeccatisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q71_Q73_DeVitiisEtPeccatis
open FormalSumma.Adjudicated.I_II_Q71_Q73_DeVitiisEtPeccatis

/-! ## Standalone First-Order Countermodel Carrier (`ZERO` `*Model` Imports) -/

/-- Minimal standalone carrier for structural countermodels grounded in `EntitasUniversi`. -/
inductive MutantCarrier where
  | ent (e : EntitasUniversi)
  | virtusInfusaCaritatis
  | virtusAcquisitaIustitiae
  | vitiumIntemperantiae
  | actusBonusRectus
  | peccatumSuperbiaeSpirituale
  | peccatumIntemperantiaeCarnale
  | peccatumMendaciiVeniale
  | nocumentumImprovPerSeTok
  deriving DecidableEq, Repr

private def toEnt : MutantCarrier → EntitasUniversi
  | .ent e => e
  | _      => .habitusQualitasInhaerens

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
  | .actusBonusRectus =>
      { agens := .ent (.homo petrusViator), genus := .actusHumanus,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .deusActusPurus,
        qualObiecti := .bonum, qualCircumstantiae := .bonum, qualFinis := .bonum,
        modusEffectus := .perSeIntentum, conscientia := .recta,
        sequiturConscientiam := true, proportioDebita := true }
  | .peccatumSuperbiaeSpirituale | .peccatumIntemperantiaeCarnale =>
      { agens := .ent (.homo petrusViator), genus := .actusHumanus,
        obiectumExterius := .ent .deusActusPurus, finisOperantis := .ent .panisSubstantia,
        qualObiecti := .malum, qualCircumstantiae := .malum, qualFinis := .malum,
        modusEffectus := .perSeIntentum, conscientia := .recta,
        sequiturConscientiam := false, proportioDebita := false }
  | .peccatumMendaciiVeniale =>
      { agens := .ent (.homo paulusViator), genus := .actusHumanus,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .deusActusPurus,
        qualObiecti := .malum, qualCircumstantiae := .bonum, qualFinis := .bonum,
        modusEffectus := .perSeIntentum, conscientia := .recta,
        sequiturConscientiam := true, proportioDebita := true }
  | _ =>
      { agens := .ent (.homo paulusViator), genus := .actusHominis,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .panisSubstantia,
        qualObiecti := .indifferensInSpecie, qualCircumstantiae := .indifferensInSpecie,
        qualFinis := .indifferensInSpecie, modusEffectus := .praeterIntentionem,
        conscientia := .recta, sequiturConscientiam := true, proportioDebita := true }

private def baseHabitusCorridor :
    MutantCarrier → HabitusCorridorSpec MutantCarrier FacultasMoralis Ratio
  | .virtusInfusaCaritatis =>
      { subiectum := .ent (.homo petrusViator), facultas := .voluntas,
        ratioFormalis := ⟨"caritasDivina"⟩, origo := .infususADeo,
        medium := .mediumRationis, habetCaritatem := true, habetPrudentiam := true }
  | _ =>
      { subiectum := .ent (.homo paulusViator), facultas := .voluntas,
        ratioFormalis := ⟨"iustitiaAcquisita"⟩, origo := .acquisitusPerActus,
        medium := .mediumRei, habetCaritatem := false, habetPrudentiam := false }

private def baseEstVirtus : MutantCarrier → Prop
  | .virtusInfusaCaritatis | .virtusAcquisitaIustitiae => True
  | _ => False

private def baseEstVitium : MutantCarrier → Prop
  | .vitiumIntemperantiae => True
  | _ => False

private def baseEstPeccatum : MutantCarrier → Prop
  | .peccatumSuperbiaeSpirituale | .peccatumIntemperantiaeCarnale | .peccatumMendaciiVeniale => True
  | _ => False

private def baseGenusReatus : MutantCarrier → GenusReatus
  | .peccatumMendaciiVeniale => .peccatumVeniale
  | _                        => .peccatumMortale

private def baseDelectatio : MutantCarrier → GenusDelectationis
  | .peccatumIntemperantiaeCarnale => .carnalis
  | _                              => .spiritualis

/-- Standalone `Ω₀`-grounded baseline state constructed independently of `*Model.lean`. -/
private def baseState : I_II_Q71_Q73_DeVitiisEtPeccatisState MutantCarrier where
  ip             := defaultIP
  ontologia      := baseOntologia
  ordoModalis    := omega0OrdoModalis
  deusActusPurus := .ent .deusActusPurus
  lexAeterna :=
    { estOrdinatioRationis := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
      adBonumCommune       := Ω₀.eucharistia = true
      aCuraCommunitatis    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      promulgatio          := petrusViator.graceAndHabits.synderesis = true
      praecipit            := fun u => estActusBonusSimpliciter (baseActusCorridor u) }
  numObjections  := canonNumObjections
  numSedContra   := canonNumSedContra
  numResolutions := canonNumResolutions
  disputatioEdge := canonDisputatioEdge

  actusCorridor   := baseActusCorridor
  habitusCorridor := baseHabitusCorridor

  estVirtus        := baseEstVirtus
  estVitium        := baseEstVitium
  estActusVirtutis := fun u => u = .actusBonusRectus
  estActusPeccati  := baseEstPeccatum
  contrariusHabitus := fun v w => v = .vitiumIntemperantiae ∧ w = .virtusAcquisitaIustitiae
  contrariusActus   := fun s b => s = .peccatumIntemperantiaeCarnale ∧ b = .actusBonusRectus
  vitiumContraNaturam :=
    { simpliciter  := baseEstVitium
      secundumQuid := fun r v => r = .naturaRationalis ∧ baseEstVitium v }
  congruensNaturae := fun u r =>
    match r with
    | .naturaRationalis => baseEstVirtus u
    | .naturaSensitivaParticularis => u = .vitiumIntemperantiae
  gradusInterPotentiamEtActum := fun u =>
    if u = .vitiumIntemperantiae then .habitusMedius else .actusPerfectus
  actusVitiiEiusdem := fun a v =>
    a = .peccatumIntemperantiaeCarnale ∧ v = .vitiumIntemperantiae
  vitiumPeiusActu :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ => r ≠ .inActuEtPerfectione }
  genusReatusPeccati := baseGenusReatus
  simulInSubiectoCumVirtute :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r p =>
        r = .secundumHabitum ∧
        ((baseHabitusCorridor p.2).origo = .acquisitusPerActus ∨
         baseGenusReatus p.1 = .peccatumVeniale) }
  destruitVirtutemStatim := fun s w =>
    (baseHabitusCorridor w).origo = .infususADeo ∧ baseGenusReatus s = .peccatumMortale
  modalitasCommissionisOmissionis := fun _ => .commissio
  estActusInteriorVoluntatis := fun u => u = .actusBonusRectus
  estActusExteriorCommandatus := fun u => u = .actusBonusRectus
  pertinetAdPeccatum := fun a s => a = .actusBonusRectus ∧ baseEstPeccatum s
  actusPraecedensCausaOmissionis := fun _ _ => False
  formaActusAugustini := fun u =>
    match u with
    | .peccatumMendaciiVeniale => .dictum
    | .peccatumSuperbiaeSpirituale => .concupitum
    | _ => .factum
  contraLegemAeternam := baseEstPeccatum

  ratioObiectiFormalis := fun u =>
    match u with
    | .peccatumSuperbiaeSpirituale   => ⟨"superbia"⟩
    | .peccatumIntemperantiaeCarnale => ⟨"intemperantia"⟩
    | _                              => ⟨"mendacium"⟩
  differuntSpeciePeccati := fun s₁ s₂ => s₁ ≠ s₂
  modusSpecificationisObiecti := fun _ => .perSe
  delectatioPeccati := baseDelectatio
  modusCausalitatisSpeciei := fun c =>
    match c with
    | .formalis | .finalis     => .perSe
    | .efficiens | .materialis => .perAccidens
  causaPeccatiInGenere := fun _ _ => ⟨"causa"⟩
  distinctioRationumCausae :=
    { idemRe := fun a b => a = b, differensRatione := fun a b => a ≠ b }
  violatOrdinemProximumDirecte := fun _ _ => True
  distinctioViolationisLegisEtOrdinis :=
    { idemRe := fun _ _ => True, differensRatione := fun x y => x ≠ y }
  avertitAFineUltimoCaritatis := fun s => baseGenusReatus s = .peccatumMortale
  reparabilitasPrincipiiInterni := fun s =>
    match baseGenusReatus s with
    | .peccatumMortale => .irreparabileAbIntrinseco
    | .peccatumVeniale => .reparabileSalvoPrincipio
  reatusPoenaeDeGenere := fun g =>
    match g with
    | .peccatumMortale => .poenaAeterna
    | .peccatumVeniale => .poenaTemporalis
  ordoDifferentiaeMortalisVenialis := fun a =>
    match a with
    | .exDeordinationeCircaFinem => .differentiaConstitutiva
    | .exReatuPoenae             => .differentiaConsequens
  commissioEtOmissioDifferunt :=
    { simpliciter := fun _ => False, secundumQuid := fun r _ => r = .materialiter }
  gradusProcessusPeccati := fun _ => .opus
  idemMotusPeccati := fun s₁ s₂ => s₁ = s₂
  processusDiversificatSpeciem :=
    { simpliciter := fun _ => False, secundumQuid := fun r _ => r = .gradusUniusMotus }
  deviatioAMedioVirtutis := fun _ => some .abundantia
  mediumVirtutisOppositae := fun _ => .mediumRationis
  modusCircumstantiaePeccati := fun _ => .mereAccidens
  additNovamRepugnantiamRationi := fun _ => False

  connexioCumOmniPeccato := fun _ => False
  bonumCommutabileAppetitum := fun u => (baseActusCorridor u).obiectumExterius
  gradusRecessusARatione := fun u =>
    match u with
    | .peccatumSuperbiaeSpirituale   => 80
    | .peccatumIntemperantiaeCarnale => 40
    | .peccatumMendaciiVeniale       => 10
    | _                              => 0
  graviusPeccatumCeterisParibus := fun s₁ s₂ =>
    s₁ = .peccatumSuperbiaeSpirituale ∧ s₂ = .peccatumIntemperantiaeCarnale
  dignitasObiectiMoralis := fun _ => 10
  virtusDirecteOpposita := fun _ => .virtusInfusaCaritatis
  ordoVirtutisDirecteOppositae := fun _ => .virtusTheologica
  gravitasSecundumVirtutemOppositam := fun c => c = .perSe
  carnaleGraviusSpirituali :=
    { simpliciter := fun _ => False
      secundumQuid := fun r p =>
        r = .turpitudoEtInfamia ∧
        baseDelectatio p.1 = .carnalis ∧ baseDelectatio p.2 = .spiritualis }
  origoVoluntariaPeccati := fun _ => .exCertaMalitia
  ceterisParibusVoluntarium := fun _ _ => False
  mutatioVoluntariiAggravat := fun m => m = .augetVoluntarium
  circumstantiaAggravatModis := fun _ _ => False
  estNocumentum := fun u => u = .nocumentumImprovPerSeTok
  relatioNocumentiDe := fun _ _ => .necPraevisumNecIntentumPerSe
  intentioNocumenti := fun _ _ => False
  nocumentumImprovPerSe :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .indirecte }
  personaOffensaPeccati := fun _ => .ent .deusActusPurus
  dignitasPersonae := fun _ => 100
  relatioIustitiaeOffensae :=
    { ipsaResIusta := baseEstPeccatum
      ratioIuris   := fun l _ => l = .ent .deusActusPurus
      species      := fun _ => .iusNaturale
      estAlteritas := fun _ => petrusViator ≠ paulusViator }
  personaPeccans := fun p s =>
    p = .ent (.homo petrusViator) ∧ s = .peccatumSuperbiaeSpirituale
  exDeliberationePeccans := fun s => s = .peccatumSuperbiaeSpirituale
  ratioAggravationisPersonae := fun s _ => s = .peccatumSuperbiaeSpirituale
  personaPeccansAggravat :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .exDeliberatione }

/-! ## Scholastic Objection Mutants (`OBJ-1` .. `OBJ-4`) -/

/--
`OBJ_Q71A2_VitiumNonContraNaturamSimpliciter` (`ST I-II, q. 71, a. 2, obj. 1–3`):
Collapses the *secundum quid* agreement of vice with lower sensitive appetite into denying that
vice is *simpliciter* contrary to human nature (`¬ vitiumContraNaturam.simpliciter v`).
-/
def OBJ_Q71A2_VitiumNonContraNaturamSimpliciter
    {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  ∃ v : U, M.estVitium v ∧
    M.congruensNaturae v .naturaSensitivaParticularis ∧
    ¬ M.vitiumContraNaturam.simpliciter v

theorem OBJ_Q71A2_VitiumNonContraNaturamSimpliciter_refuted :
    ∀ {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      RespondeoBody M → ¬ OBJ_Q71A2_VitiumNonContraNaturamSimpliciter M := by
  intro U M hB ⟨v, hv, _, hNotSimp⟩
  exact hNotSimp ((thm_I_II_q71_a2 M hB).2.1 v hv).1

theorem OBJ_Q71A2_VitiumNonContraNaturamSimpliciter_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      OBJ_Q71A2_VitiumNonContraNaturamSimpliciter M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState MutantCarrier :=
    { baseState with
      vitiumContraNaturam :=
        { simpliciter  := fun v => ¬ (v = .vitiumIntemperantiae)
          secundumQuid := fun r v => r = .naturaRationalis ∧ baseEstVitium v } }
  have hMut : OBJ_Q71A2_VitiumNonContraNaturamSimpliciter M_counter :=
    ⟨.vitiumIntemperantiae, trivial, rfl, fun h => h rfl⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => OBJ_Q71A2_VitiumNonContraNaturamSimpliciter_refuted M_counter hB hMut⟩

/--
`OBJ_Q71A3_VitiumPeiusActuSimpliciter` (`ST I-II, q. 71, a. 3, obj. 1–2`):
Asserts over Wave-2 `QualifiedPred (U × U)` that a habit of vice is *simpliciter* worse than an
act of that same vice (`actusVitiiEiusdem a v ∧ vitiumPeiusActu.simpliciter (v, a)`).
-/
def OBJ_Q71A3_VitiumPeiusActuSimpliciter
    {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  ∃ v a : U, M.estVitium v ∧ M.estActusPeccati a ∧ M.actusVitiiEiusdem a v ∧
    M.vitiumPeiusActu.simpliciter (v, a)

theorem OBJ_Q71A3_VitiumPeiusActuSimpliciter_refuted :
    ∀ {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      RespondeoBody M → ¬ OBJ_Q71A3_VitiumPeiusActuSimpliciter M := by
  intro U M hB ⟨v, a, hv, ha, hav, hSimp⟩
  exact ((thm_I_II_q71_a3 M hB).2.2.2.1 v a hv ha hav).1.1 hSimp

theorem OBJ_Q71A3_VitiumPeiusActuSimpliciter_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      OBJ_Q71A3_VitiumPeiusActuSimpliciter M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState MutantCarrier :=
    { baseState with
      vitiumPeiusActu :=
        { simpliciter  := fun p => baseEstVitium p.1 ∧ baseEstPeccatum p.2
          secundumQuid := fun _ p => baseEstVitium p.1 ∧ baseEstPeccatum p.2 } }
  have hMut : OBJ_Q71A3_VitiumPeiusActuSimpliciter M_counter :=
    ⟨.vitiumIntemperantiae, .peccatumIntemperantiaeCarnale,
     trivial, trivial, ⟨rfl, rfl⟩, ⟨trivial, trivial⟩⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => OBJ_Q71A3_VitiumPeiusActuSimpliciter_refuted M_counter hB hMut⟩

/--
`OBJ_Q72A1_SpecificatioObiectiPerAccidens` (`ST I-II, q. 72, a. 1, obj. 1–2`):
Claims that formal moral objects specify sins only *per accidens* (`modusSpecificationisObiecti s = .perAccidens`).
-/
def OBJ_Q72A1_SpecificatioObiectiPerAccidens
    {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  ∃ s : U, M.estActusPeccati s ∧ M.modusSpecificationisObiecti s = .perAccidens

theorem OBJ_Q72A1_SpecificatioObiectiPerAccidens_refuted :
    ∀ {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      RespondeoBody M → ¬ OBJ_Q72A1_SpecificatioObiectiPerAccidens M := by
  intro U M hB ⟨s, hs, hPA⟩
  exact ((thm_I_II_q72_a1 M hB).1 s hs).2 hPA

theorem OBJ_Q72A1_SpecificatioObiectiPerAccidens_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      OBJ_Q72A1_SpecificatioObiectiPerAccidens M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState MutantCarrier :=
    { baseState with modusSpecificationisObiecti := fun _ => .perAccidens }
  have hMut : OBJ_Q72A1_SpecificatioObiectiPerAccidens M_counter :=
    ⟨.peccatumSuperbiaeSpirituale, trivial, rfl⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => OBJ_Q72A1_SpecificatioObiectiPerAccidens_refuted M_counter hB hMut⟩

/--
`OBJ_Q73A5_CarnaleGraviusSpiritualiSecundumCulpam` (`ST I-II, q. 73, a. 5, obj. 1–3`):
Conflates outward shame (*turpitudo*) with moral guilt (*culpa*) over `QualifiedPred (U × U)`
to rank a carnal sin above a spiritual sin in guilt.
-/
def OBJ_Q73A5_CarnaleGraviusSpiritualiSecundumCulpam
    {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  ∀ sCa sSp : U,
    M.estActusPeccati sCa → M.delectatioPeccati sCa = .carnalis →
    M.estActusPeccati sSp → M.delectatioPeccati sSp = .spiritualis →
    M.carnaleGraviusSpirituali.secundumQuid .culpa (sCa, sSp)

theorem OBJ_Q73A5_CarnaleGraviusSpiritualiSecundumCulpam_refuted :
    ∀ {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      RespondeoBody M → ¬ OBJ_Q73A5_CarnaleGraviusSpiritualiSecundumCulpam M := by
  intro U M hB hMut
  rcases (thm_I_II_q73_a5 M hB).1 with ⟨sSp, sCa, hSp, hDSp, hCa, hDCa, _, _, hNCulp⟩
  exact hNCulp (hMut sCa sSp hCa hDCa hSp hDSp)

theorem OBJ_Q73A5_CarnaleGraviusSpiritualiSecundumCulpam_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      OBJ_Q73A5_CarnaleGraviusSpiritualiSecundumCulpam M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState MutantCarrier :=
    { baseState with
      carnaleGraviusSpirituali :=
        { simpliciter  := fun _ => False
          secundumQuid := fun _ p =>
            baseDelectatio p.1 = .carnalis ∧ baseDelectatio p.2 = .spiritualis } }
  have hMut : OBJ_Q73A5_CarnaleGraviusSpiritualiSecundumCulpam M_counter :=
    fun _ _ _ hDCa _ hDSp => ⟨hDCa, hDSp⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => OBJ_Q73A5_CarnaleGraviusSpiritualiSecundumCulpam_refuted M_counter hB hMut⟩

/-! ## Historical, Corridor, and Structural Counter-Position Mutants (`MUT-5` .. `MUT-8`) -/

/--
`MUT_Q71A4_MortaleCompatibileCumVirtuteInfusa` (`ST I-II, q. 71, a. 4` + `HabitusCorridorSpec`):
Asserts that a mortal sin coexists *secundum habitum* with infused charity (`origo = .infususADeo`)
without immediately destroying it.
-/
def MUT_Q71A4_MortaleCompatibileCumVirtuteInfusa
    {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  ∃ s w : U, M.estActusPeccati s ∧ M.estVirtus w ∧
    (M.habitusCorridor w).origo = .infususADeo ∧
    M.genusReatusPeccati s = .peccatumMortale ∧
    M.simulInSubiectoCumVirtute.secundumQuid .secundumHabitum (s, w) ∧
    ¬ M.destruitVirtutemStatim s w

theorem MUT_Q71A4_MortaleCompatibileCumVirtuteInfusa_refuted :
    ∀ {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      RespondeoBody M → ¬ MUT_Q71A4_MortaleCompatibileCumVirtuteInfusa M := by
  intro U M hB ⟨s, w, hs, hw, hInf, hMort, hSimul, _⟩
  exact ((((thm_I_II_q71_a4 M hB).1 s w hs hw).2.2.2 hInf).2.1 hMort).2 hSimul

theorem MUT_Q71A4_MortaleCompatibileCumVirtuteInfusa_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      MUT_Q71A4_MortaleCompatibileCumVirtuteInfusa M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState MutantCarrier :=
    { baseState with
      simulInSubiectoCumVirtute :=
        { simpliciter  := fun _ => False
          secundumQuid := fun r p =>
            r = .secundumHabitum ∧ baseEstPeccatum p.1 ∧ baseEstVirtus p.2 }
      destruitVirtutemStatim := fun _ _ => False }
  have hMut : MUT_Q71A4_MortaleCompatibileCumVirtuteInfusa M_counter :=
    ⟨.peccatumSuperbiaeSpirituale, .virtusInfusaCaritatis,
     trivial, trivial, rfl, rfl, ⟨rfl, trivial, trivial⟩, id⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => MUT_Q71A4_MortaleCompatibileCumVirtuteInfusa_refuted M_counter hB hMut⟩

/--
`MUT_Q72A2_DisputatioNonBijectivaCollapsa` (`ST I-II, q. 72, a. 2`):
Fabricates a spurious `res1 -> obj2` refutation edge on `I-II.q72.a2`, violating the negative
`= none` guard where `OBJ_2` is resolved directly inside the *Respondeo*.
-/
def MUT_Q72A2_DisputatioNonBijectivaCollapsa
    {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.disputatioEdge .q72_a2 .res1 .obj2 = some .refutedPremise

theorem MUT_Q72A2_DisputatioNonBijectivaCollapsa_refuted :
    ∀ {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      RespondeoBody M → ¬ MUT_Q72A2_DisputatioNonBijectivaCollapsa M := by
  intro U M hB hMut
  have hNone := (thm_I_II_q72_a2 M hB).2.2.2.2.2.2.2.2.2.1
  exact nomatch (hNone.symm.trans hMut)

theorem MUT_Q72A2_DisputatioNonBijectivaCollapsa_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      MUT_Q72A2_DisputatioNonBijectivaCollapsa M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState MutantCarrier :=
    { baseState with
      disputatioEdge := fun a src tgt =>
        if a = .q72_a2 ∧ src = .res1 ∧ tgt = .obj2 then some .refutedPremise
        else canonDisputatioEdge a src tgt }
  have hMut : MUT_Q72A2_DisputatioNonBijectivaCollapsa M_counter := rfl
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => MUT_Q72A2_DisputatioNonBijectivaCollapsa_refuted M_counter hB hMut⟩

/--
`MUT_Q72A5_OmneMalumCorridorAvertitACaritate` (`ST I-II, q. 72, a. 5` + `ActionCorridor`):
Cross-treatise rigorist counter-position collapsing every act marked `estActusMalusSimpliciter`
in `ActionCorridor` into irreparable charity-averting mortal sin, eliminating reparable venial sin.
-/
def MUT_Q72A5_OmneMalumCorridorAvertitACaritate
    {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  ∀ s : U, M.estActusPeccati s → estActusMalusSimpliciter (M.actusCorridor s) →
    M.avertitAFineUltimoCaritatis s

theorem MUT_Q72A5_OmneMalumCorridorAvertitACaritate_refuted :
    ∀ {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      RespondeoBody M → ¬ MUT_Q72A5_OmneMalumCorridorAvertitACaritate M := by
  intro U M hB hMut
  rcases (thm_I_II_q72_a5 M hB).2.2.2.2.2.1 with
    ⟨_, sVen, _, _, _, _, hSV, hMalV, hNotAvert, _⟩
  exact hNotAvert (hMut sVen hSV hMalV)

theorem MUT_Q72A5_OmneMalumCorridorAvertitACaritate_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      MUT_Q72A5_OmneMalumCorridorAvertitACaritate M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState MutantCarrier :=
    { baseState with
      genusReatusPeccati := fun _ => .peccatumMortale
      avertitAFineUltimoCaritatis := fun s => estActusMalusSimpliciter (baseActusCorridor s) }
  have hMut : MUT_Q72A5_OmneMalumCorridorAvertitACaritate M_counter :=
    fun _ _ hMal => hMal
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => MUT_Q72A5_OmneMalumCorridorAvertitACaritate_refuted M_counter hB hMut⟩

/--
`MUT_Q73A2_StoicaParadoxaOmniaPeccataAequalia` (`ST I-II, q. 73, a. 2`, Cicero *Paradoxa Stoicorum*):
Assigns an identical constant measure of departure from reason (`gradusRecessusARatione`) to all sins.
-/
def MUT_Q73A2_StoicaParadoxaOmniaPeccataAequalia
    {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  ∀ s₁ s₂ : U, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
    M.gradusRecessusARatione s₁ = M.gradusRecessusARatione s₂

theorem MUT_Q73A2_StoicaParadoxaOmniaPeccataAequalia_refuted :
    ∀ {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      RespondeoBody M → ¬ MUT_Q73A2_StoicaParadoxaOmniaPeccataAequalia M := by
  intro U M hB hMut
  exact (thm_I_II_q73_a2 M hB).1 hMut

theorem MUT_Q73A2_StoicaParadoxaOmniaPeccataAequalia_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState U),
      MUT_Q73A2_StoicaParadoxaOmniaPeccataAequalia M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState MutantCarrier :=
    { baseState with
      gradusRecessusARatione := fun _ => 1
      graviusPeccatumCeterisParibus := fun _ _ => False }
  have hMut : MUT_Q73A2_StoicaParadoxaOmniaPeccataAequalia M_counter :=
    fun _ _ _ _ => rfl
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => MUT_Q73A2_StoicaParadoxaOmniaPeccataAequalia_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_II_Q71_Q73_DeVitiisEtPeccatisMutants
