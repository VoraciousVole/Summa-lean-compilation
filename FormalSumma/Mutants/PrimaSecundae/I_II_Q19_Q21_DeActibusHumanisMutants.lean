import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q19_Q21_DeActibusHumanis

/-!
@provenance st_id="I-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Conscientia", "Intentio", "LexAeterna", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Iustitia"]
@english_summary "Phase 5 D3_FIRST_ORDER_DEEP adversarial mutant suite for cluster I_II_Q19_Q21_DeActibusHumanis (8 dual-proven mutants: 4 OBJ-* Scholastic objection mutants and 4 MUT-* historical/structural counter-positions). Every mutant is refuted under RespondeoBody and proven counterfeit-satisfiable via 100% structural overrides over ActusCorridorSpec, QualifiedPred, relational predicates, and Option Disputatio maps with zero *Model imports and zero bare-Prop flips."
-/

namespace FormalSumma.Mutants.I_II_Q19_Q21_DeActibusHumanisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q19_Q21_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q19_Q21_DeActibusHumanis

/-! ## Standalone First-Order Countermodel Carrier (`ZERO` `*Model` Imports) -/

/-- Minimal standalone act carrier for structural mutant countermodels over `EntitasUniversi`. -/
inductive MutantCarrier where
  | ent (e : EntitasUniversi)
  | volRecta
  | volContraConscientiamErr
  | volVincibilisErrans
  | volMalumObiectumBonusFinis
  | extBonumDeterminatum
  | extIndifferensAdFinem
  | extEventusPerAccidens
  | motusSubiacens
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

private def baseCorridor :
    MutantCarrier → ActusCorridorSpec MutantCarrier MutantCarrier MutantCarrier
  | .volRecta =>
      { agens := .ent (.homo petrusViator), genus := .actusHumanus,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .deusActusPurus,
        qualObiecti := .bonum, qualCircumstantiae := .bonum, qualFinis := .bonum,
        modusEffectus := .perSeIntentum, conscientia := .recta,
        sequiturConscientiam := true, proportioDebita := true }
  | .volContraConscientiamErr =>
      { agens := .ent (.homo paulusViator), genus := .actusHumanus,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .deusActusPurus,
        qualObiecti := .bonum, qualCircumstantiae := .bonum, qualFinis := .bonum,
        modusEffectus := .perSeIntentum, conscientia := .erroneaInvincibilis,
        sequiturConscientiam := false, proportioDebita := true }
  | .volVincibilisErrans =>
      { agens := .ent (.homo paulusViator), genus := .actusHumanus,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .deusActusPurus,
        qualObiecti := .malum, qualCircumstantiae := .bonum, qualFinis := .bonum,
        modusEffectus := .perSeIntentum, conscientia := .erroneaVincibilis,
        sequiturConscientiam := true, proportioDebita := false }
  | .volMalumObiectumBonusFinis =>
      { agens := .ent (.homo paulusViator), genus := .actusHumanus,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .deusActusPurus,
        qualObiecti := .malum, qualCircumstantiae := .bonum, qualFinis := .bonum,
        modusEffectus := .perSeIntentum, conscientia := .recta,
        sequiturConscientiam := true, proportioDebita := false }
  | .extBonumDeterminatum =>
      { agens := .ent (.homo petrusViator), genus := .actusHumanus,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .deusActusPurus,
        qualObiecti := .bonum, qualCircumstantiae := .bonum, qualFinis := .bonum,
        modusEffectus := .perSeIntentum, conscientia := .recta,
        sequiturConscientiam := true, proportioDebita := true }
  | .extIndifferensAdFinem =>
      { agens := .ent (.homo petrusViator), genus := .actusHumanus,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .deusActusPurus,
        qualObiecti := .indifferensInSpecie, qualCircumstantiae := .bonum, qualFinis := .bonum,
        modusEffectus := .perSeIntentum, conscientia := .recta,
        sequiturConscientiam := true, proportioDebita := true }
  | .extEventusPerAccidens =>
      { agens := .ent (.homo petrusViator), genus := .actusHumanus,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .deusActusPurus,
        qualObiecti := .bonum, qualCircumstantiae := .bonum, qualFinis := .bonum,
        modusEffectus := .praeterIntentionem, conscientia := .recta,
        sequiturConscientiam := true, proportioDebita := true }
  | _ =>
      { agens := .ent (.homo paulusViator), genus := .actusHominis,
        obiectumExterius := .ent .panisSubstantia, finisOperantis := .ent .panisSubstantia,
        qualObiecti := .indifferensInSpecie, qualCircumstantiae := .indifferensInSpecie,
        qualFinis := .indifferensInSpecie, modusEffectus := .praeterIntentionem,
        conscientia := .recta, sequiturConscientiam := true, proportioDebita := true }

private def baseEstVol : MutantCarrier → Prop
  | .volRecta | .volContraConscientiamErr | .volVincibilisErrans | .volMalumObiectumBonusFinis => True
  | _ => False

private def baseEstExt : MutantCarrier → Prop
  | .extBonumDeterminatum | .extIndifferensAdFinem | .extEventusPerAccidens => True
  | _ => False

private def baseInteriorOf : MutantCarrier → MutantCarrier
  | .extBonumDeterminatum | .extIndifferensAdFinem | .extEventusPerAccidens => .volRecta
  | u => u

/-- Standalone base state over `MutantCarrier` constructed independently of `*Model.lean`. -/
private def baseState : I_II_Q19_Q21_DeActibusHumanisState MutantCarrier where
  ip              := defaultIP
  ontologia       := baseOntologia
  ordoModalis     := omega0OrdoModalis
  deusRegulaPrima := .ent .deusActusPurus
  lexAeterna :=
    { estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      adBonumCommune       := petrusViator ≠ paulusViator
      aCuraCommunitatis    := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
      promulgatio          := petrusViator.graceAndHabits.synderesis = true
      praecipit            := fun u => estActusBonusSimpliciter (baseCorridor u) }
  numObjections  := canonNumObjections
  numSedContra   := canonNumSedContra
  numResolutions := canonNumResolutions
  disputatioEdge := canonDisputatioEdge

  actusCorridor            := baseCorridor
  estActusVoluntatis       := baseEstVol
  estActusExterior         := baseEstExt
  actusInteriorDeExteriore := baseInteriorOf

  speciesMoralisExObiecto      := fun u => (baseCorridor u).qualObiecti
  differentiaMoralisVoluntatis := fun _ => .perSe
  bonitasExSoloObiecto :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r u => r = .exObiectoEssentialiter ∧ (baseCorridor u).qualObiecti = .bonum }
  obiectumPropositumARatione := fun u o => o = (baseCorridor u).obiectumExterius
  mensuraturARegula          := fun u _ => (baseCorridor u).genus = .actusHumanus
  subordinatioRegulae        := fun r1 r2 => r1 = .ratioHumanaRegulaProxima ∧ r2 = .lexAeternaRegulaSuprema

  dictamenConscientiae := fun u => (baseCorridor u).conscientia
  apprehensioSubRationeMali :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ => r = .perAccidensExApprehensioneRationis }
  causalitasApprehensionisErroneae := fun _ => .perAccidens
  genusIgnorantiaeActus := fun u =>
    match (baseCorridor u).conscientia with
    | .recta               => none
    | .erroneaInvincibilis => some .ignorantiaInvincibilisCircumstantiae
    | .erroneaVincibilis   => some .ignorantiaVoluntariaVelIuris

  ordinaturAdFinemIntentionis := fun u f => f = (baseCorridor u).finisOperantis
  mensuraQuantitatisFinis     := fun _ => 10
  gradusIntensionisVoluntatis := fun _ => 2
  quantitasBonitatisVoluntatis := fun _ _ => 10
  conformisVoluntatiDivinae    := fun u => estActusBonusSimpliciter (baseCorridor u)
  conformitasDivinaQualificata :=
    { simpliciter  := fun _ => False
      secundumQuid := fun m u => m = .formaliterInRationeVolendi ∧ estActusBonusSimpliciter (baseCorridor u) }

  habetBonitatemExteriorem := fun e r =>
    match r with
    | .secundumOrdinemAdFinem => (baseCorridor e).qualFinis = .bonum
    | .secundumDebitamMateriamEtCircumstantias => (baseCorridor e).qualObiecti = .bonum
  prioritasBonitatisExFine := fun p1 p2 => p1 = .actusInterior ∧ p2 = .actusExterior
  totaBonitasExteriorisExVoluntate :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r e => r = .secundumOrdinemAdFinem ∧ baseEstExt e }
  distinctioActusInteriorisEtExterioris :=
    { idemRe          := fun x y => x = y ∨ x = baseInteriorOf y
      differensRatione := fun x y => x ≠ y }
  modusComparataeBonitatis := fun e =>
    if (baseCorridor e).qualObiecti = .indifferensInSpecie then .bonitasExFineTantum
    else .bonitasExMateriaEtCircumstantiis
  unaEtEademBonitasCumInteriore := fun e => (baseCorridor e).qualObiecti = .indifferensInSpecie
  bonitasMateriaOrdinataAdIntentionem := fun e i =>
    baseEstExt e ∧ i = baseInteriorOf e ∧ (baseCorridor e).qualObiecti ≠ .indifferensInSpecie
  additBonitatemExteriorem :=
    { simpliciter  := fun _ => False
      secundumQuid := fun m e => m = .bonitasExMateriaEtCircumstantiis ∧ baseEstExt e }
  modusEventusActus := fun e =>
    match e with
    | .extEventusPerAccidens => .nonPraecogitatusEtPerAccidens
    | _                      => .praecogitatusVelPerSe
  causalitasEventusSequentis := fun e =>
    match e with
    | .extEventusPerAccidens => .perAccidens
    | _                      => .perSe
  imputabilitasEventusSequentis :=
    { simpliciter  := fun _ => False
      secundumQuid := fun m e => m = .praecogitatusVelPerSe ∧ baseEstExt e }
  motusNaturalisSubiacens := fun _ => .motusSubiacens

  estMalumInGenereNaturae   := fun u => estActusMalusSimpliciter (baseCorridor u)
  habetRationemRecti        := fun u => estActusBonusSimpliciter (baseCorridor u)
  habetRationemPeccati      := fun u => estActusMalusSimpliciter (baseCorridor u)
  statusAgentis             := fun _ => .inVia
  mediumMeriti              := fun _ => .mediumRei
  estInPotestateVoluntatis  := fun u => (baseCorridor u).genus = .actusHumanus
  estLaudabilis             := fun u => estActusBonusSimpliciter (baseCorridor u)
  habetRationemCulpae       := fun u => estActusMalusSimpliciter (baseCorridor u)
  relatioMeritiEtIustitiae :=
    { ipsaResIusta := fun u => (baseCorridor u).genus = .actusHumanus
      ratioIuris   := fun l _ => l = .ent .deusActusPurus
      species      := fun _ => .iusNaturale
      estAlteritas := fun _ => petrusViator ≠ paulusViator }
  retributioDebitaVersus := fun u t => (baseCorridor u).genus = .actusHumanus ∧ t = .ent .deusActusPurus
  meritoriusVelDemeritoriusApudDeum :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r u => r = .secundumProportionemGubernationisDivinae ∧ (baseCorridor u).genus = .actusHumanus }

/-! ## Scholastic Objection Mutants (`OBJ-1` .. `OBJ-4`) -/

/--
`OBJ_Q19A5_VoluntasContraConscientiamErroneamRecta` (`ST I-II, q. 19, a. 5, obj. 1–3`):
Asserts that an interior act of the will acting against an erring conscience (`conscientia ≠ .recta`,
`sequiturConscientiam = false`) about an exteriorly good object possesses moral rectitude (`habetRationemRecti`).
-/
def OBJ_Q19A5_VoluntasContraConscientiamErroneamRecta
    {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  ∃ u, M.estActusVoluntatis u ∧
    (M.actusCorridor u).conscientia ≠ .recta ∧
    (M.actusCorridor u).sequiturConscientiam = false ∧
    M.habetRationemRecti u

theorem OBJ_Q19A5_VoluntasContraConscientiamErroneamRecta_refuted :
    ∀ {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U),
      RespondeoBody M → ¬ OBJ_Q19A5_VoluntasContraConscientiamErroneamRecta M := by
  intro U M hB ⟨u, hu, _, hSeqF, hRect⟩
  have hMal := (thm_I_II_q19_a5 M hB).1 u hu hSeqF
  have hHum := (hB.2.2.1 hB.1.1).2.1 u hu
  have hRectIff := ((hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hB.1.2.2.2.2).2.2.2 u hHum.1).2.2.2.1
  exact hMal.2 (hRectIff.mpr hRect)

theorem OBJ_Q19A5_VoluntasContraConscientiamErroneamRecta_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q19_Q21_DeActibusHumanisState U),
      OBJ_Q19A5_VoluntasContraConscientiamErroneamRecta M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState MutantCarrier :=
    { baseState with
      habetRationemRecti := fun u =>
        (baseCorridor u).genus = .actusHumanus ∧ (baseCorridor u).qualObiecti = .bonum }
  have hMut : OBJ_Q19A5_VoluntasContraConscientiamErroneamRecta M_counter :=
    ⟨.volContraConscientiamErr, trivial, by decide, rfl, ⟨rfl, rfl⟩⟩
  refine ⟨MutantCarrier, M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_Q19A5_VoluntasContraConscientiamErroneamRecta_refuted M_counter hB hMut

/--
`OBJ_Q19A6_ConscientiaVincibilisExcusatUtInvincibilis` (`ST I-II, q. 19, a. 6, obj. 1–3`):
Collapses vincible/legal ignorance (`conscientia = .erroneaVincibilis`) into excusing invincible
circumstantial ignorance (`ignorantiaInvincibilisCircumstantiae`) with moral praise (`estLaudabilis`).
-/
def OBJ_Q19A6_ConscientiaVincibilisExcusatUtInvincibilis
    {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  ∃ u, M.estActusVoluntatis u ∧
    (M.actusCorridor u).conscientia = .erroneaVincibilis ∧
    (M.genusIgnorantiaeActus u = some .ignorantiaInvincibilisCircumstantiae ∨ M.estLaudabilis u)

theorem OBJ_Q19A6_ConscientiaVincibilisExcusatUtInvincibilis_refuted :
    ∀ {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U),
      RespondeoBody M → ¬ OBJ_Q19A6_ConscientiaVincibilisExcusatUtInvincibilis M := by
  intro U M hB ⟨u, hu, hCV, hDisj⟩
  have ⟨hGen, _, hNBon⟩ := (thm_I_II_q19_a6 M hB).1 u hu hCV
  rcases hDisj with hInv | hLaud
  · rw [hGen] at hInv; cases hInv
  · have hHum := ((hB.2.2.1 hB.1.1).2.1 u hu).1
    have hLaudIff := ((thm_I_II_q21_a2 M hB).2.1 u hHum).2.2.1
    exact hNBon (hLaudIff.mpr hLaud)

theorem OBJ_Q19A6_ConscientiaVincibilisExcusatUtInvincibilis_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q19_Q21_DeActibusHumanisState U),
      OBJ_Q19A6_ConscientiaVincibilisExcusatUtInvincibilis M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState MutantCarrier :=
    { baseState with
      genusIgnorantiaeActus := fun u =>
        if (baseCorridor u).sequiturConscientiam then
          some .ignorantiaInvincibilisCircumstantiae
        else none
      estLaudabilis := fun u => (baseCorridor u).sequiturConscientiam = true }
  have hMut : OBJ_Q19A6_ConscientiaVincibilisExcusatUtInvincibilis M_counter :=
    ⟨.volVincibilisErrans, trivial, rfl, Or.inl rfl⟩
  refine ⟨MutantCarrier, M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_Q19A6_ConscientiaVincibilisExcusatUtInvincibilis_refuted M_counter hB hMut

/--
`OBJ_Q19A7_IntentioBonaExcusatMediumIntrinseceMalum` (`ST I-II, q. 19, a. 7, obj. 1–3`):
Asserts that an interior act of the will choosing an intrinsically evil object (`qualObiecti = .malum`)
for a good end (`qualFinis = .bonum`) conforms to the Divine will (`conformisVoluntatiDivinae`).
-/
def OBJ_Q19A7_IntentioBonaExcusatMediumIntrinseceMalum
    {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  ∃ u, M.estActusVoluntatis u ∧
    (M.actusCorridor u).qualObiecti = .malum ∧
    (M.actusCorridor u).qualFinis = .bonum ∧
    M.conformisVoluntatiDivinae u

theorem OBJ_Q19A7_IntentioBonaExcusatMediumIntrinseceMalum_refuted :
    ∀ {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U),
      RespondeoBody M → ¬ OBJ_Q19A7_IntentioBonaExcusatMediumIntrinseceMalum M := by
  intro U M hB ⟨u, hu, hMalObj, _, hConf⟩
  have hNBon := ((thm_I_II_q19_a7 M hB).2.1 u hu hMalObj).2
  have hConfIff := ((thm_I_II_q19_a9 M hB).2.1 u hu).1
  exact hNBon (hConfIff.mpr hConf)

theorem OBJ_Q19A7_IntentioBonaExcusatMediumIntrinseceMalum_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q19_Q21_DeActibusHumanisState U),
      OBJ_Q19A7_IntentioBonaExcusatMediumIntrinseceMalum M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState MutantCarrier :=
    { baseState with
      conformisVoluntatiDivinae := fun u =>
        (baseCorridor u).genus = .actusHumanus ∧ (baseCorridor u).qualFinis = .bonum }
  have hMut : OBJ_Q19A7_IntentioBonaExcusatMediumIntrinseceMalum M_counter :=
    ⟨.volMalumObiectumBonusFinis, trivial, rfl, rfl, ⟨rfl, rfl⟩⟩
  refine ⟨MutantCarrier, M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_Q19A7_IntentioBonaExcusatMediumIntrinseceMalum_refuted M_counter hB hMut

/--
`OBJ_Q20A6_IdemActusMoralisSimulRectusEtPeccatum` (`ST I-II, q. 20, a. 6, obj. 1–3`):
Asserts that one and the same deliberate human act (`genus = .actusHumanus`) is simultaneously
morally right and sinful (`habetRationemRecti u ∧ habetRationemPeccati u`).
-/
def OBJ_Q20A6_IdemActusMoralisSimulRectusEtPeccatum
    {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  ∃ u, (M.actusCorridor u).genus = .actusHumanus ∧
    M.habetRationemRecti u ∧ M.habetRationemPeccati u

theorem OBJ_Q20A6_IdemActusMoralisSimulRectusEtPeccatum_refuted :
    ∀ {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U),
      RespondeoBody M → ¬ OBJ_Q20A6_IdemActusMoralisSimulRectusEtPeccatum M := by
  intro U M hB ⟨u, hHum, hRect, hPecc⟩
  exact ((thm_I_II_q21_a1 M hB).2.2.2.1 u hHum).2.2.2 ⟨hRect, hPecc⟩

theorem OBJ_Q20A6_IdemActusMoralisSimulRectusEtPeccatum_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q19_Q21_DeActibusHumanisState U),
      OBJ_Q20A6_IdemActusMoralisSimulRectusEtPeccatum M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState MutantCarrier :=
    { baseState with
      habetRationemRecti   := fun u => (baseCorridor u).qualFinis = .bonum
      habetRationemPeccati := fun u => (baseCorridor u).qualObiecti = .malum }
  have hMut : OBJ_Q20A6_IdemActusMoralisSimulRectusEtPeccatum M_counter :=
    ⟨.volMalumObiectumBonusFinis, rfl, rfl, rfl⟩
  refine ⟨MutantCarrier, M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_Q20A6_IdemActusMoralisSimulRectusEtPeccatum_refuted M_counter hB hMut

/-! ## Historical & Structural Counter-Position Mutants (`MUT-5` .. `MUT-8`) -/

/--
`MUT_AbelardianPureIntentionalism` (`ST I-II, q. 20, aa. 2, 4` — Abelardian *Ethica*):
Structural `QualifiedPred` collapse asserting that even for a materially determinate exterior act
(`qualObiecti = .bonum`), the whole goodness of the exterior act comes from the will *simpliciter*
(`totaBonitasExteriorisExVoluntate.simpliciter e`) and external execution adds zero perfection
*secundum materiam et circumstantias*.
-/
def MUT_AbelardianPureIntentionalism
    {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  ∃ e, M.estActusExterior e ∧
    (M.actusCorridor e).qualObiecti = .bonum ∧
    M.totaBonitasExteriorisExVoluntate.simpliciter e ∧
    ¬ M.additBonitatemExteriorem.secundumQuid .bonitasExMateriaEtCircumstantiis e

theorem MUT_AbelardianPureIntentionalism_refuted :
    ∀ {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U),
      RespondeoBody M → ¬ MUT_AbelardianPureIntentionalism M := by
  intro U M hB ⟨e, he, hBon, hSimp, _⟩
  have hNInd : (M.actusCorridor e).qualObiecti ≠ .indifferensInSpecie := by
    rw [hBon]; decide
  exact ((thm_I_II_q20_a2 M hB).2.1 e he hNInd).2.1 hSimp

theorem MUT_AbelardianPureIntentionalism_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q19_Q21_DeActibusHumanisState U),
      MUT_AbelardianPureIntentionalism M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState MutantCarrier :=
    { baseState with
      totaBonitasExteriorisExVoluntate :=
        { simpliciter  := fun e => baseEstExt e ∧ (baseCorridor e).qualFinis = .bonum
          secundumQuid := fun _ e => baseEstExt e }
      additBonitatemExteriorem :=
        { simpliciter  := fun _ => False
          secundumQuid := fun _ _ => False } }
  have hMut : MUT_AbelardianPureIntentionalism M_counter :=
    ⟨.extBonumDeterminatum, trivial, rfl, ⟨trivial, rfl⟩, False.elim⟩
  refine ⟨MutantCarrier, M_counter, hMut, ?_⟩
  intro hB
  exact MUT_AbelardianPureIntentionalism_refuted M_counter hB hMut

/--
`MUT_Q20A3_CollapseDualGoodnessIntoSingle` (`ST I-II, q. 20, a. 3` — Wave-2 Single-vs-Dual Collapse):
Collapses `ModusBonitatisComparataeQ20A3` so that a materially determinate exterior good act
(`qualObiecti = .bonum`) is classified as `bonitasExFineTantum` with `unaEtEademBonitasCumInteriore`.
-/
def MUT_Q20A3_CollapseDualGoodnessIntoSingle
    {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  ∃ e, M.estActusExterior e ∧
    (M.actusCorridor e).qualObiecti = .bonum ∧
    (M.modusComparataeBonitatis e = .bonitasExFineTantum ∨ M.unaEtEademBonitasCumInteriore e)

theorem MUT_Q20A3_CollapseDualGoodnessIntoSingle_refuted :
    ∀ {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U),
      RespondeoBody M → ¬ MUT_Q20A3_CollapseDualGoodnessIntoSingle M := by
  intro U M hB ⟨e, he, hBon, hDisj⟩
  have hNInd : (M.actusCorridor e).qualObiecti ≠ .indifferensInSpecie := by
    rw [hBon]; decide
  have hMat := ((hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hB.1.2.2.2.1).1 e he).2.2.2 hNInd
  rcases hDisj with hMod | hUna
  · rw [hMat.1] at hMod; cases hMod
  · exact hMat.2.1 hUna

theorem MUT_Q20A3_CollapseDualGoodnessIntoSingle_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q19_Q21_DeActibusHumanisState U),
      MUT_Q20A3_CollapseDualGoodnessIntoSingle M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState MutantCarrier :=
    { baseState with
      modusComparataeBonitatis      := fun _ => .bonitasExFineTantum
      unaEtEademBonitasCumInteriore := fun e => baseEstExt e }
  have hMut : MUT_Q20A3_CollapseDualGoodnessIntoSingle M_counter :=
    ⟨.extBonumDeterminatum, trivial, rfl, Or.inl rfl⟩
  refine ⟨MutantCarrier, M_counter, hMut, ?_⟩
  intro hB
  exact MUT_Q20A3_CollapseDualGoodnessIntoSingle_refuted M_counter hB hMut

/--
`MUT_StrictMoralLuckPerAccidensImputed` (`ST I-II, q. 20, a. 5` — Strict consequentialism / moral luck):
Structural `QualifiedPred` + causal-mode collapse asserting that unforeseen *per accidens* consequences
(`modusEventusActus e = .nonPraecogitatusEtPerAccidens`) add moral goodness or malice.
-/
def MUT_StrictMoralLuckPerAccidensImputed
    {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  ∃ e, M.estActusExterior e ∧
    M.modusEventusActus e = .nonPraecogitatusEtPerAccidens ∧
    M.imputabilitasEventusSequentis.secundumQuid .nonPraecogitatusEtPerAccidens e

theorem MUT_StrictMoralLuckPerAccidensImputed_refuted :
    ∀ {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U),
      RespondeoBody M → ¬ MUT_StrictMoralLuckPerAccidensImputed M := by
  intro U M hB ⟨e, he, hPA, hImp⟩
  have hRule := ((hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hB.1.2.2.2.1).1 e he).2 hPA
  exact hRule.2.2.2 hImp

theorem MUT_StrictMoralLuckPerAccidensImputed_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q19_Q21_DeActibusHumanisState U),
      MUT_StrictMoralLuckPerAccidensImputed M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState MutantCarrier :=
    { baseState with
      imputabilitasEventusSequentis :=
        { simpliciter  := fun e => baseEstExt e
          secundumQuid := fun _ e => baseEstExt e } }
  have hMut : MUT_StrictMoralLuckPerAccidensImputed M_counter :=
    ⟨.extEventusPerAccidens, trivial, rfl, trivial⟩
  refine ⟨MutantCarrier, M_counter, hMut, ?_⟩
  intro hB
  exact MUT_StrictMoralLuckPerAccidensImputed_refuted M_counter hB hMut

/--
`MUT_Q19A10_MaterialVolitumAndFlattenedDisputatio` (`ST I-II, q. 19, a. 10`):
Dual doctrinal + *Disputatio* structural mutant that either forces righteous human willing into
material conformity in every particular *volitum* (`materialiterInOmniVolito`) OR flattens
`I-II.q19.a10`'s Wave-1 multi-`SC` non-bijective *Disputatio* (`3 OBJ, 3 SC, 5 RES, DirectResp:OBJ_3`)
into a standard 3-objection bijective `RES_3 -> OBJ_3` edge.
-/
def MUT_Q19A10_MaterialVolitumAndFlattenedDisputatio
    {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  (∃ u, M.estActusVoluntatis u ∧ M.conformisVoluntatiDivinae u ∧
    M.conformitasDivinaQualificata.secundumQuid .materialiterInOmniVolito u) ∨
  M.disputatioEdge .q19_a10 .res3 .obj3 = some .refutedPremise ∨
  M.numSedContra .q19_a10 = 1

theorem MUT_Q19A10_MaterialVolitumAndFlattenedDisputatio_refuted :
    ∀ {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U),
      RespondeoBody M → ¬ MUT_Q19A10_MaterialVolitumAndFlattenedDisputatio M := by
  intro U M hB hMut
  have h10 := thm_I_II_q19_a10 M hB
  rcases hMut with ⟨u, hu, hConf, hMat⟩ | hEdge | hSC
  · exact (h10.2.1 u hu hConf).2.2.1 hMat
  · have hNone := h10.2.2.2.2.2.2.2.2.2.2.2 .res3 (by decide)
    rw [hNone] at hEdge; cases hEdge
  · have h3 := h10.2.2.2.1
    rw [h3] at hSC; cases hSC

theorem MUT_Q19A10_MaterialVolitumAndFlattenedDisputatio_counterfeit_sat :
    ∃ (U : Type) (M_counter : I_II_Q19_Q21_DeActibusHumanisState U),
      MUT_Q19A10_MaterialVolitumAndFlattenedDisputatio M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q19_Q21_DeActibusHumanisState MutantCarrier :=
    { baseState with
      numSedContra := fun _ => 1
      disputatioEdge := fun a src tgt =>
        match a, src, tgt with
        | .q19_a10, .res3, .obj3 => some .refutedPremise
        | _, _, _                => canonDisputatioEdge a src tgt
      conformitasDivinaQualificata :=
        { simpliciter  := fun u => estActusBonusSimpliciter (baseCorridor u)
          secundumQuid := fun _ u => estActusBonusSimpliciter (baseCorridor u) } }
  have hMut : MUT_Q19A10_MaterialVolitumAndFlattenedDisputatio M_counter :=
    Or.inr (Or.inl rfl)
  refine ⟨MutantCarrier, M_counter, hMut, ?_⟩
  intro hB
  exact MUT_Q19A10_MaterialVolitumAndFlattenedDisputatio_refuted M_counter hB hMut

end FormalSumma.Mutants.I_II_Q19_Q21_DeActibusHumanisMutants
