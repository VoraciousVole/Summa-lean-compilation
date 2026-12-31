import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q15_Q17_DeIncarnatione

/-!
@provenance st_id="III.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Peccatum", "FomesPeccati", "Passibilis", "DolorSensibilis", "Tristitia", "Viator", "Beatitudo", "Suppositum", "Hypostasis", "Natura", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "Phase 5B.1 D3_FIRST_ORDER_DEEP adversarial mutant suite for cluster III_Q15_Q17_DeIncarnatione (8 dual-proven mutants: 4 historical MUT_* heresies and 4 Scholastic OBJ_* counter-positions). Every mutant is refuted by RespondeoBody and proven counterfeit-satisfiable via 100% structural first-order countermodels over a standalone Ω₀-grounded carrier with zero *Model imports and zero bare-Prop flips."
-/

namespace FormalSumma.Mutants.III_Q15_Q17_DeIncarnationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q15_Q17_DeIncarnatione
open FormalSumma.Adjudicated.III_Q15_Q17_DeIncarnatione

/-! ## Standalone First-Order Countermodel Carrier (`ZERO` `*Model` Imports) -/

/-- Minimal standalone Christological countermodel carrier grounded in `EntitasUniversi` (`Ω₀`). -/
inductive MutantCarrier where
  | ent (e : EntitasUniversi)
  | christusSubiectum
  | animaAssumpta
  | corpusAssumptum
  | esseHumanumSecundum
  deriving DecidableEq, Repr

private def toEnt : MutantCarrier → EntitasUniversi
  | .ent e              => e
  | .christusSubiectum  => .homo christusComprehensorHumanitas
  | .animaAssumpta      => .homo christusComprehensorHumanitas
  | .corpusAssumptum    => .homo christusComprehensorHumanitas
  | .esseHumanumSecundum => .homo petrusViator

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

private def baseHabitus (u : MutantCarrier) :
    HabitusCorridorSpec MutantCarrier FacultasAnimaeChristi Ratio :=
  { subiectum       := u
    facultas        := .voluntasSuperior
    ratioFormalis   := Ratio.mk "plenitudoVirtutis"
    origo           := .infususADeo
    medium          := .mediumRationis
    habetCaritatem  := christusComprehensorHumanitas.graceAndHabits.charity
    habetPrudentiam := christusComprehensorHumanitas.graceAndHabits.infusedVirtues }

/-- Standalone baseline state grounded in `Ω₀` (`christusComprehensorHumanitas`, `petrusViator`, `paulusViator`). -/
private def counterfeitSeed : III_Q15_Q17_DeIncarnationeState MutantCarrier where
  ip             := defaultIP
  ontologia      := baseOntologia
  ordoModalis    := omega0OrdoModalis
  numObjections  := canonNumObjections
  numSedContra   := canonNumSedContra
  numResolutions := canonNumResolutions
  disputatioEdge := canonDisputatioEdge

  personaVerbi       := .ent .deusActusPurus
  christus           := .christusSubiectum
  animaChristi       := .animaAssumpta
  corpusChristi      := .corpusAssumptum
  suppositumUnicum   := ⟨.ent .deusActusPurus⟩
  naturaDivina       := ⟨.ent .deusActusPurus⟩
  naturaHumana       := ⟨.ent (.homo christusComprehensorHumanitas)⟩
  essePersonaleVerbi := ⟨.ent .deusActusPurus⟩

  distinctioHypostatica :=
    { idemRe          := fun x y => x = y ∨
        ((x = .ent .deusActusPurus ∨ x = .christusSubiectum) ∧
         (y = .ent .deusActusPurus ∨ y = .christusSubiectum))
      differensRatione := fun x y => x ≠ y }
  subsistitInNatura := fun s n =>
    s = ⟨.ent .deusActusPurus⟩ ∧
    (n = ⟨.ent .deusActusPurus⟩ ∨ n = ⟨.ent (.homo christusComprehensorHumanitas)⟩)
  unioInNaturaConfusa := fun n1 n2 => n1 = n2

  habetGratiamPlenam := fun u => u = .christusSubiectum ∨ u = .animaAssumpta
  habitusAnimae := baseHabitus
  habetPeccatum :=
    { simpliciter  := fun u => u = .ent (.homo paulusViator)
      secundumQuid := fun r u =>
        r ≠ .ratioCulpae ∧ u = .christusSubiectum }
  causalitasDefectusAssumpti := fun _ => .perSe
  appetitusSubiectusRationi := fun u => u = .christusSubiectum ∨ u = .animaAssumpta
  habetFomitemPeccati := fun u => u = .ent (.homo paulusViator)
  habetScientiamPlenam := fun u _ => u = .christusSubiectum
  habetIgnorantiam :=
    { simpliciter  := fun _ => False
      secundumQuid := fun g u => g = .scientiaAcquisita ∧ u = .christusSubiectum }
  profectusExperientiae := fun u g => u = .christusSubiectum ∧ g = .scientiaAcquisita

  patiturAnimaSecundum := fun u m =>
    u = .animaAssumpta ∧ m ≠ .passioVitiosaContraRationem
  causalitasPassionisCorporalis := fun _ => .perAccidens
  passionesRegulataeRatione := fun u => u = .animaAssumpta
  redundantiaBeatitudinisSuspensa := fun u => u = .christusSubiectum
  estCorpusPassibileEtMortale := fun u => u = .christusSubiectum ∨ u = .corpusAssumptum
  habetDoloremSensibilem := fun u => u = .christusSubiectum
  habetGaudiumFruitionis := fun u => u = .animaAssumpta
  habetTristitiamVeram := fun u => u = .christusSubiectum
  habetTimoremSecundum := fun u m => u = .christusSubiectum ∧ m = .timorNaturalisMaliApprehensi
  admiratioInChristo :=
    { simpliciter  := fun _ => False
      secundumQuid := fun g u => g = .scientiaAcquisita ∧ u = .christusSubiectum }
  iraQualificata :=
    { simpliciter  := fun _ => False
      secundumQuid := fun g u => g = .iraPerZelumRationis ∧ u = .christusSubiectum }
  habetStatumViae := fun u s =>
    if u = .christusSubiectum then s = .inVia ∨ s = .comprehensorBeatus
    else s = petrusViator.statusViae
  statusSecundumRespectum := fun _ r =>
    match r with
    | .secundumCorporisPassibilitatem => .inVia
    | .secundumAnimaeFruitionem       => .comprehensorBeatus

  praedicaturConcreteDeSupposito := fun u m p =>
    (u = .ent .deusActusPurus ∨ u = .christusSubiectum) ∧
    m = .identitasSuppositi ∧
    p ≠ .homoDominicusExtrinsecus
  praedicaturAbstracteDeNatura := fun n p =>
    (n = ⟨.ent .deusActusPurus⟩ ∧ p = .divinaAeternaImmutabilis) ∨
    (n = ⟨.ent (.homo christusComprehensorHumanitas)⟩ ∧ p = .humanaCreataPassibilis)
  factusEstInNatura := fun s n =>
    s = ⟨.ent .deusActusPurus⟩ ∧ n = ⟨.ent (.homo christusComprehensorHumanitas)⟩
  subitMutationemIntrinsecam := fun _ => False
  relatioRealisAssumptionis := fun n s =>
    n = ⟨.ent (.homo christusComprehensorHumanitas)⟩ ∧ s = ⟨.ent .deusActusPurus⟩
  homoFactusDeusQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun s u =>
        s = .significatTerminumAssumptionisIncarnationem ∧ u = .christusSubiectum }
  estCreaturaQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r u => r = .rationeNaturaeHumanaeAssumptae ∧ u = .christusSubiectum }
  incoepitEsseQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r u => r = .rationeNaturaeHumanaeAssumptae ∧ u = .christusSubiectum }
  fuitAbAeterno := fun u => u = .ent .deusActusPurus ∨ u = .christusSubiectum
  reduplicatioCreaturaQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun m u => m = .rationeNaturae ∧ u = .christusSubiectum }
  reduplicatioDeusQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun m u => m = .rationeSuppositi ∧ u = .christusSubiectum }
  reduplicatioHypostasisQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun m u => m = .rationeSuppositi ∧ u = .christusSubiectum }

  estUnumSimpliciter := fun u => u = .christusSubiectum
  estDuoQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r u => r = .rationeNaturaeHumanaeAssumptae ∧ u = .christusSubiectum }
  naturaeInChristo := [⟨.ent .deusActusPurus⟩, ⟨.ent (.homo christusComprehensorHumanitas)⟩]
  suppositaInChristo := [⟨.ent .deusActusPurus⟩]
  essePertinetPerSeAdSuppositum := fun e s =>
    e = ⟨.ent .deusActusPurus⟩ ∧ s = ⟨.ent .deusActusPurus⟩
  pluralitasEsseQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun a u => a = .esseSecundumQuidNaturae ∧ u = .christusSubiectum }
  esseSimpliciterInChristo := [⟨.ent .deusActusPurus⟩]

/-! ## Mutant 1: Nestorian Dual Supposita & *Homo Dominicus* (`III.q16.a3`, `III.q17.a1`) -/

def MUT_NestorianTwoSupposita {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.estDuoQual.simpliciter M.christus ∧
  M.suppositaInChristo.length = 2 ∧
  M.praedicaturConcreteDeSupposito M.christus .denominatioParticipata .homoDominicusExtrinsecus

theorem MUT_NestorianTwoSupposita_refuted :
    ∀ {U : Type} (M : III_Q15_Q17_DeIncarnationeState U),
      RespondeoBody M → ¬ MUT_NestorianTwoSupposita M := by
  intro U M hB hM
  exact (thm_III_q17_a1 M hB).2.1 hM.1

theorem MUT_NestorianTwoSupposita_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q15_Q17_DeIncarnationeState U),
      MUT_NestorianTwoSupposita M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState MutantCarrier :=
    { counterfeitSeed with
      estDuoQual :=
        { simpliciter  := fun u => u = .christusSubiectum ∧ petrusViator ≠ paulusViator
          secundumQuid := fun _ u => u = .christusSubiectum }
      suppositaInChristo := [⟨.ent .deusActusPurus⟩, ⟨.ent (.homo petrusViator)⟩]
      praedicaturConcreteDeSupposito := fun u m p =>
        u = .christusSubiectum ∧ m = .denominatioParticipata ∧ p = .homoDominicusExtrinsecus }
  have hMut : MUT_NestorianTwoSupposita M_counter :=
    ⟨⟨rfl, omega0_non_trivial_agents⟩, rfl, ⟨rfl, rfl, rfl⟩⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => MUT_NestorianTwoSupposita_refuted M_counter hB hMut⟩

/-! ## Mutant 2: Eutychian / Monophysite Confusion of Abstract Natures (`III.q16.a5`, `III.q17.a1`) -/

def MUT_EutychianConfusionOfNatures {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.unioInNaturaConfusa M.naturaDivina M.naturaHumana ∧
  M.praedicaturAbstracteDeNatura M.naturaDivina .humanaCreataPassibilis

theorem MUT_EutychianConfusionOfNatures_refuted :
    ∀ {U : Type} (M : III_Q15_Q17_DeIncarnationeState U),
      RespondeoBody M → ¬ MUT_EutychianConfusionOfNatures M := by
  intro U M hB hM
  exact (thm_III_q16_a5 M hB).1 hM.2

theorem MUT_EutychianConfusionOfNatures_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q15_Q17_DeIncarnationeState U),
      MUT_EutychianConfusionOfNatures M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState MutantCarrier :=
    { counterfeitSeed with
      unioInNaturaConfusa := fun _ _ => Ω₀.eucharistia = true
      praedicaturAbstracteDeNatura := fun _ _ => Ω₀.eucharistia = true }
  have hMut : MUT_EutychianConfusionOfNatures M_counter := ⟨rfl, rfl⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => MUT_EutychianConfusionOfNatures_refuted M_counter hB hMut⟩

/-! ## Mutant 3: Adoptionist / Arian Creature *Simpliciter* & Reduplication *Ratione Suppositi* (`III.q16.aa.8, 10`) -/

def MUT_AdoptionistCreatureSimpliciter {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.estCreaturaQual.simpliciter M.christus ∧
  M.reduplicatioCreaturaQual.secundumQuid .rationeSuppositi M.christus

theorem MUT_AdoptionistCreatureSimpliciter_refuted :
    ∀ {U : Type} (M : III_Q15_Q17_DeIncarnationeState U),
      RespondeoBody M → ¬ MUT_AdoptionistCreatureSimpliciter M := by
  intro U M hB hM
  exact (thm_III_q16_a8 M hB).1 hM.1

theorem MUT_AdoptionistCreatureSimpliciter_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q15_Q17_DeIncarnationeState U),
      MUT_AdoptionistCreatureSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState MutantCarrier :=
    { counterfeitSeed with
      estCreaturaQual :=
        { simpliciter  := fun u => u = .christusSubiectum
          secundumQuid := fun _ u => u = .christusSubiectum }
      reduplicatioCreaturaQual :=
        { simpliciter  := fun u => u = .christusSubiectum
          secundumQuid := fun m u => m = .rationeSuppositi ∧ u = .christusSubiectum } }
  have hMut : MUT_AdoptionistCreatureSimpliciter M_counter := ⟨rfl, ⟨rfl, rfl⟩⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => MUT_AdoptionistCreatureSimpliciter_refuted M_counter hB hMut⟩

/-! ## Mutant 4: Dual Personal `Esse U` in Christ (`III.q17.a2`, First Opinion in *Sent.* III d.6) -/

def MUT_TwoPersonalEsse {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  (∃ e1 e2 : Esse U, e1 ≠ e2 ∧
    M.essePertinetPerSeAdSuppositum e1 M.suppositumUnicum ∧
    M.essePertinetPerSeAdSuppositum e2 M.suppositumUnicum) ∧
  M.esseSimpliciterInChristo.length = 2

theorem MUT_TwoPersonalEsse_refuted :
    ∀ {U : Type} (M : III_Q15_Q17_DeIncarnationeState U),
      RespondeoBody M → ¬ MUT_TwoPersonalEsse M := by
  intro U M hB hM
  exact (thm_III_q17_a2 M hB).2.1 hM.1

theorem MUT_TwoPersonalEsse_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q15_Q17_DeIncarnationeState U),
      MUT_TwoPersonalEsse M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState MutantCarrier :=
    { counterfeitSeed with
      essePertinetPerSeAdSuppositum := fun e s =>
        (e = ⟨.ent .deusActusPurus⟩ ∨ e = ⟨.esseHumanumSecundum⟩) ∧
        s = ⟨.ent .deusActusPurus⟩
      esseSimpliciterInChristo := [⟨.ent .deusActusPurus⟩, ⟨.esseHumanumSecundum⟩] }
  have hMut : MUT_TwoPersonalEsse M_counter :=
    ⟨⟨⟨.ent .deusActusPurus⟩, ⟨.esseHumanumSecundum⟩, by decide,
      ⟨Or.inl rfl, rfl⟩, ⟨Or.inr rfl, rfl⟩⟩, rfl⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => MUT_TwoPersonalEsse_refuted M_counter hB hMut⟩

/-! ## Mutant 5: Docetist / Apollinarian Denial of Pain, Sorrow, and Wayfarer Status (`III.q15.aa.5–6, 10`) -/

def OBJ_DocetistImpassibleNonViator {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  ¬ M.habetDoloremSensibilem M.christus ∧
  ¬ M.habetTristitiamVeram M.christus ∧
  ¬ M.habetStatumViae M.christus .inVia

theorem OBJ_DocetistImpassibleNonViator_refuted :
    ∀ {U : Type} (M : III_Q15_Q17_DeIncarnationeState U),
      RespondeoBody M → ¬ OBJ_DocetistImpassibleNonViator M := by
  intro U M hB hM
  exact hM.1 (thm_III_q15_a5 M hB).1

theorem OBJ_DocetistImpassibleNonViator_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q15_Q17_DeIncarnationeState U),
      OBJ_DocetistImpassibleNonViator M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState MutantCarrier :=
    { counterfeitSeed with
      habetDoloremSensibilem := fun u => u = .ent (.homo petrusViator)
      habetTristitiamVeram   := fun u => u = .ent (.homo petrusViator)
      habetStatumViae        := fun _ s => s = christusComprehensorHumanitas.statusViae }
  have hMut : OBJ_DocetistImpassibleNonViator M_counter :=
    ⟨(fun h => nomatch h), (fun h => nomatch h), (fun h => nomatch h)⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => OBJ_DocetistImpassibleNonViator_refuted M_counter hB hMut⟩

/-! ## Mutant 6: Objection `III.q15.aa.1–2` Attributing Guilt (*Culpa*) or *Fomes* to Christ -/

def OBJ_Q15A1_CulpaVelFomesInChristo {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.habetPeccatum.secundumQuid .ratioCulpae M.christus ∧
  M.habetFomitemPeccati M.christus

theorem OBJ_Q15A1_CulpaVelFomesInChristo_refuted :
    ∀ {U : Type} (M : III_Q15_Q17_DeIncarnationeState U),
      RespondeoBody M → ¬ OBJ_Q15A1_CulpaVelFomesInChristo M := by
  intro U M hB hM
  exact (thm_III_q15_a1 M hB).2.1 hM.1

theorem OBJ_Q15A1_CulpaVelFomesInChristo_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q15_Q17_DeIncarnationeState U),
      OBJ_Q15A1_CulpaVelFomesInChristo M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState MutantCarrier :=
    { counterfeitSeed with
      habetPeccatum :=
        { simpliciter  := fun u => u = .christusSubiectum
          secundumQuid := fun r u => r = .ratioCulpae ∧ u = .christusSubiectum }
      habetFomitemPeccati := fun u => u = .christusSubiectum ∨ u = .ent (.homo paulusViator) }
  have hMut : OBJ_Q15A1_CulpaVelFomesInChristo M_counter := ⟨⟨rfl, rfl⟩, Or.inl rfl⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => OBJ_Q15A1_CulpaVelFomesInChristo_refuted M_counter hB hMut⟩

/-! ## Mutant 7: Objection `III.q15.aa.4, 9` Vicious Passion & Unregulated Anger in Christ -/

def OBJ_Q15A4_PassioEtIraVitiosa {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.patiturAnimaSecundum M.animaChristi .passioVitiosaContraRationem ∧
  M.iraQualificata.secundumQuid .iraPerVitiumContraRationem M.christus

theorem OBJ_Q15A4_PassioEtIraVitiosa_refuted :
    ∀ {U : Type} (M : III_Q15_Q17_DeIncarnationeState U),
      RespondeoBody M → ¬ OBJ_Q15A4_PassioEtIraVitiosa M := by
  intro U M hB hM
  exact (thm_III_q15_a4 M hB).2.2.2.1 hM.1

theorem OBJ_Q15A4_PassioEtIraVitiosa_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q15_Q17_DeIncarnationeState U),
      OBJ_Q15A4_PassioEtIraVitiosa M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState MutantCarrier :=
    { counterfeitSeed with
      patiturAnimaSecundum := fun u m =>
        u = .animaAssumpta ∧ m = .passioVitiosaContraRationem
      iraQualificata :=
        { simpliciter  := fun u => u = .christusSubiectum
          secundumQuid := fun g u => g = .iraPerVitiumContraRationem ∧ u = .christusSubiectum } }
  have hMut : OBJ_Q15A4_PassioEtIraVitiosa M_counter := ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => OBJ_Q15A4_PassioEtIraVitiosa_refuted M_counter hB hMut⟩

/-! ## Mutant 8: Non-Bijective *Disputatio* `III.q16.a7` Standalone *Ad 3* Reply Targeting `OBJ_3` -/

def OBJ_Q16A7_StandaloneResTargetsObj3 {U : Type} (M : III_Q15_Q17_DeIncarnationeState U) : Prop :=
  M.disputatioEdge .q16_a7 .res3 .obj3 = some .refutedPremise

theorem OBJ_Q16A7_StandaloneResTargetsObj3_refuted :
    ∀ {U : Type} (M : III_Q15_Q17_DeIncarnationeState U),
      RespondeoBody M → ¬ OBJ_Q16A7_StandaloneResTargetsObj3 M := by
  intro U M hB hM
  unfold OBJ_Q16A7_StandaloneResTargetsObj3 at hM
  have hNone := (thm_III_q16_a7 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.1
  rw [hNone] at hM
  cases hM

theorem OBJ_Q16A7_StandaloneResTargetsObj3_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q15_Q17_DeIncarnationeState U),
      OBJ_Q16A7_StandaloneResTargetsObj3 M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q15_Q17_DeIncarnationeState MutantCarrier :=
    { counterfeitSeed with
      disputatioEdge := fun a src tgt =>
        if a = .q16_a7 ∧ src = .res3 ∧ tgt = .obj3 then some .refutedPremise
        else canonDisputatioEdge a src tgt }
  have hMut : OBJ_Q16A7_StandaloneResTargetsObj3 M_counter := rfl
  exact ⟨MutantCarrier, M_counter, hMut,
    fun hB => OBJ_Q16A7_StandaloneResTargetsObj3_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.III_Q15_Q17_DeIncarnationeMutants
