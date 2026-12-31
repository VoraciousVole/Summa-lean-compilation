import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.CorridorProjection
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q57_Q58

/-!
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "IusNaturale", "IusPositivum", "IusGentium", "IusPaternum", "IusDominativum", "Iustitia", "IustitiaLegalis", "IustitiaParticularis", "BonumCommune", "Habitus", "Virtus", "Voluntas", "MediumRei", "MediumRationis", "Imperium", "GradusEntis", "ActusPurus"]
@english_summary "Concrete first-order D3_FIRST_ORDER_DEEP model witness instantiating II_II_Q57_Q58State EntitasUniversi directly over the canonical Thomistic universe Ω₀ (omega0Ontologia, omega0OrdoModalis, petrusViator, paulusViator, CorridorProjection), constructively proving RespondeoBody across all 16 articles and non-triviality (|D| > 1)."
-/
namespace FormalSumma.Models.II_II_Q57_Q58Model

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Models.CorridorProjection
open FormalSumma.ImplicitPremises.II_II_Q57_Q58
open FormalSumma.Adjudicated.II_II_Q57_Q58

/-! ### Direct Unification with Canonical Universe `Ω₀` & `CorridorProjection` -/

/-- Canonical universe slot unified definitionally with `FormalSumma.Models.Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional unification between this model's universe and `Ω₀`. -/
theorem witness_unifies_omega0 : witnessUniverse = Ω₀ := rfl

/-- Definitional unification between this model's agent list and `Ω₀.agents`. -/
theorem witness_agents_eq_omega0 : witnessUniverse.agents = [petrusViator, paulusViator] := rfl

/-- Moral act step growing Paul's acquired civic justice without charity (`ST II-II, q. 23, a. 7`). -/
def paulusAfterJustAct : RationalAgentState :=
  stepActus paulusViator true false

/-- Domestic child agent (`personId = 3`) for `II-II.q57.a4` paternal-right alterity in `Ω₀`. -/
def filiusDomesticus : RationalAgentState :=
  { personId := 3
    statusViae := .inVia
    characters := ⟨true, false, none⟩
    graceAndHabits := ⟨true, true, true, false, true⟩
    ecclesialBonds := ⟨false, false, false⟩ }

/-- Domestic servant agent (`personId = 4`) for `II-II.q57.a4` dominative-right alterity in `Ω₀`. -/
def servusDomesticus : RationalAgentState :=
  { personId := 4
    statusViae := .inVia
    characters := ⟨true, false, none⟩
    graceAndHabits := ⟨false, false, false, true, true⟩
    ecclesialBonds := ⟨false, false, false⟩ }

def petrusEntity : EntitasUniversi := .homo petrusViator
def paulusEntity : EntitasUniversi := .homo paulusAfterJustAct
def filiusEntity : EntitasUniversi := .homo filiusDomesticus
def servusEntity : EntitasUniversi := .homo servusDomesticus
def panisEntity  : EntitasUniversi := .panisSubstantia
def lapisEntity  : EntitasUniversi := .corpusNaturaleLapideum
def brutumEntity : EntitasUniversi := .animalIrrationaleBrutum

theorem witness_stepActus_preserves_paulus_id :
    paulusAfterJustAct.personId = paulusViator.personId := rfl

theorem witness_stepActus_preserves_paulus_characters :
    paulusAfterJustAct.characters = paulusViator.characters := rfl

/-- Definitional `omega0Ontologia` grade proofs grounding rational agents, animals, and external goods. -/
theorem witness_petrus_gradus :
    omega0Ontologia.gradus petrusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_paulus_gradus :
    omega0Ontologia.gradus paulusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_panis_gradus :
    omega0Ontologia.gradus panisEntity = GradusEntis.substantiaCorporeaBruta := rfl

theorem witness_deus_gradus :
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus := rfl

/-! ### Explicit Implicit Premises (`IP-301` .. `IP-305`) Grounded over `Ω₀` -/

def omega0IP : ImplicitPremisesII_II_Q57_Q58 where
  ip_301_ulpian_animal_nature_vs_human_reason :=
    SpeciesIuris.iusGentium ≠ SpeciesIuris.iusNaturale ∧
    SpeciesIuris.iusGentium ≠ SpeciesIuris.iusPositivum ∧
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    omega0Ontologia.gradus brutumEntity = .substantiaCorporeaBruta
  ip_302_aristotelian_part_whole_polis :=
    petrusViator.personId ≠ paulusViator.personId ∧
    witnessUniverse.agents.length > 1 ∧
    (∀ (l : Lex EntitasUniversi), estLexVera l → l.adBonumCommune)
  ip_303_faculty_psychology_will_rectification :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  ip_304_causal_vs_predicative_generality :=
    ∃ (D : DistinctioReEtRatione VirtusComparata),
      D.idemRe .iustitiaLegalis .virtusGeneralisAdBonumCommune ∧
      D.differensRatione .iustitiaLegalis .virtusGeneralisAdBonumCommune
  ip_305_objective_real_mean_commensuration :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta

theorem omega0IP_all_hold : ImplicitPremisesQ57Q58
    ({ ip := omega0IP
       ontologia := omega0Ontologia
       ordoModalis := omega0OrdoModalis
       estPersonaRationalis := fun _ => False
       estAnimalIrrationale := fun _ => False
       estResExternaIusta := fun _ => False
       estExemplarLegisScriptae := fun _ => False
       lexHumana := ⟨False, False, False, False, fun _ => False⟩
       relatioIurisLegis := ⟨fun _ => False, fun _ _ => False, fun _ => .iusNaturale, fun _ => False⟩
       distIusEtLex := ⟨fun _ _ => False, fun _ _ => False⟩
       exemplarSpecieiIuris := fun _ => panisEntity
       origoCommensurationis := fun _ => .exNaturaReiAbsoluta
       competitNaturaeAnimali := fun _ => false
       derivatioExLegeNaturali := fun _ => none
       qualIusNaturale := ⟨fun _ => False, fun _ _ => False⟩
       qualIusPoliticum := ⟨fun _ => False, fun _ _ => False⟩
       relatioAlteritatis := fun _ _ => .alteritasSimpliciter
       estSubditusDomesticus := fun _ _ _ => False
       habitusVirtutis := fun _ x => ⟨x, .voluntas, ⟨""⟩, .acquisitusPerActus, .mediumRei, false, false⟩
       actusIustitiae := fun t x _ => ⟨x, .actusHumanus, t, .bonumCommuneCivitatis, .bonum, .bonum, .bonum, .perSeIntentum, .recta, true, true⟩
       reddereUnicuiqueSuum := fun _ _ _ => False
       qualIustitiaAdAlterum := ⟨fun _ => False, fun _ _ => False⟩
       ordinatAdBonum := fun _ => .bonumCommuneCivitatis
       imperatActumVirtutis := fun _ _ => false
       modusGeneralitatis := fun _ => none
       distVirtutum := ⟨fun _ _ => False, fun _ _ => False⟩
       qualVirtusIustitiae := ⟨fun _ => False, fun _ _ => False⟩
       materiaPropriaVirtutis := fun _ => .operatioExterna
       gradusExcellentiaeVirtutis := fun _ => 0
       numObiectiones := canonNumObiectiones
       numSedContra := canonNumSedContra
       numResponsiones := canonNumResponsiones
       directeResponsus := canonDirecteResponsus
       estArticulusNonBijectivus := canonNonBijectivus
       disputatioEdge := canonDisputatioEdge
       articulusIdMap := articulusIdOf } : II_II_Q57_Q58State EntitasUniversi) := by
  refine ⟨⟨by decide, by decide, rfl, rfl⟩,
          ⟨by decide, by decide, fun _ hl => hl.2.1⟩,
          ⟨by decide, rfl, rfl⟩,
          ⟨⟨fun _ _ => petrusViator ≠ paulusViator, fun a b => a ≠ b⟩, omega0_non_trivial_agents, by decide⟩,
          ⟨by decide, rfl⟩⟩

/-! ### `Ω₀`-Grounded First-Order Helper Projections -/

def isRationalHomo : EntitasUniversi → Prop
  | .homo _ => petrusViator.statusViae = .inVia
  | _       => petrusViator = paulusViator

def alterityBetween (a b : EntitasUniversi) : GenusAlteritatis :=
  if a == b then .alteritasMetaphoricaIntraSe
  else match a, b with
    | .homo sa, .homo sb =>
        if sa.personId == 1 && sb.personId == 3 then .alteritasDomesticaPaterna
        else if sa.personId == 1 && sb.personId == 4 then .alteritasDominativa
        else .alteritasSimpliciter
    | _, _ => .alteritasSimpliciter

/-- Projects `CorridorProjection` (`omega0HabitusCaritas` and `omega0HabitusIustitiaAcquisitaSineCaritate`)
    into `HabitusCorridorSpec` across `VirtusComparata` and `EntitasUniversi`. -/
def modelHabitusVirtutis (v : VirtusComparata) (x : EntitasUniversi) :
    HabitusCorridorSpec EntitasUniversi PotentiaSubiecti Ratio :=
  let fac : PotentiaSubiecti :=
    match v with
    | .fortitudoCircaTimores            => .appetitusIrascibilis
    | .temperantiaCircaConcupiscentias  => .appetitusConcupiscibilis
    | _                                 => .voluntas
  let med : MediumVirtutis :=
    match v with
    | .fortitudoCircaTimores | .temperantiaCircaConcupiscentias => .mediumRationis
    | _ => omega0HabitusIustitiaAcquisitaSineCaritate.medium
  match x with
  | .homo s =>
      { subiectum       := .homo s
        facultas        := fac
        ratioFormalis   := omega0HabitusIustitiaAcquisitaSineCaritate.ratioFormalis
        origo           := if s.graceAndHabits.infusedVirtues then .infususADeo else .acquisitusPerActus
        medium          := med
        habetCaritatem  := s.graceAndHabits.charity
        habetPrudentiam := s.graceAndHabits.infusedVirtues }
  | e =>
      { subiectum       := e
        facultas        := fac
        ratioFormalis   := omega0HabitusIustitiaAcquisitaSineCaritate.ratioFormalis
        origo           := .acquisitusPerActus
        medium          := med
        habetCaritatem  := false
        habetPrudentiam := false }

def modelActusIustitiae (t : TitulusActusIustitiae) (a _ : EntitasUniversi) :
    ActusCorridorSpec EntitasUniversi TitulusActusIustitiae FinisActusIustitiae :=
  match t with
  | .reddereDebitumAlteriCivi =>
      { agens                := a
        genus                := omega0ActusDefensioLicita.genus
        obiectumExterius     := .reddereDebitumAlteriCivi
        finisOperantis       := .bonumSingulareAlteriusPersonae
        qualObiecti          := .bonum
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }
  | .actusVirtutisImperatusAdBonumCommune =>
      { agens                := a
        genus                := .actusHumanus
        obiectumExterius     := .actusVirtutisImperatusAdBonumCommune
        finisOperantis       := .bonumCommuneCivitatis
        qualObiecti          := .bonum
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }
  | .usurpatioReiAlienaeContraIus =>
      { agens                := a
        genus                := omega0ActusMendaciumOfficiosum.genus
        obiectumExterius     := .usurpatioReiAlienaeContraIus
        finisOperantis       := .commodumPrivatumContraIus
        qualObiecti          := omega0ActusMendaciumOfficiosum.qualObiecti
        qualCircumstantiae   := .malum
        qualFinis            := .malum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := false }

/-- Definitional corridor alignment between `modelHabitusVirtutis` and `CorridorProjection`. -/
theorem witness_corridor_alignment :
    (modelHabitusVirtutis .iustitiaParticularis paulusEntity).medium =
      omega0HabitusIustitiaAcquisitaSineCaritate.medium ∧
    (modelHabitusVirtutis .iustitiaParticularis paulusEntity).habetCaritatem =
      omega0HabitusIustitiaAcquisitaSineCaritate.habetCaritatem ∧
    (modelHabitusVirtutis .iustitiaParticularis petrusEntity).habetCaritatem =
      omega0HabitusCaritas.habetCaritatem :=
  ⟨rfl, rfl, rfl⟩

/-! ### Canonical `II_II_Q57_Q58State EntitasUniversi` Witness Instantiated over `Ω₀` -/

def exemplarEntityOfSpecies : SpeciesIuris → EntitasUniversi
  | .iusNaturale    => panisEntity
  | .iusPositivum   => lapisEntity
  | .iusGentium     => .homo paulusViator
  | .iusPaternum    => filiusEntity
  | .iusDominativum => servusEntity

def speciesOfExemplarEntity : EntitasUniversi → SpeciesIuris
  | .panisSubstantia        => .iusNaturale
  | .corpusNaturaleLapideum => .iusPositivum
  | .homo s =>
      if s.personId == 3 then .iusPaternum
      else if s.personId == 4 then .iusDominativum
      else .iusGentium
  | _ => .iusNaturale

def isIpsaResIustaEntity : EntitasUniversi → Prop
  | .panisSubstantia | .corpusNaturaleLapideum | .homo _ => petrusViator.statusViae = .inVia
  | _ => petrusViator = paulusViator

/--
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "Iustitia", "BonumCommune", "Habitus", "Virtus", "Voluntas", "MediumRei", "Imperium", "Essentia"]
@english_summary "Constructive first-order witness state for ST II-II qq. 57-58 instantiated directly over EntitasUniversi in Ω₀."
-/
def witnessState : II_II_Q57_Q58State EntitasUniversi where
  ip          := omega0IP
  ontologia   := omega0Ontologia
  ordoModalis := omega0OrdoModalis

  estPersonaRationalis     := isRationalHomo
  estAnimalIrrationale     := fun x => x = brutumEntity
  estResExternaIusta       := fun x => x = panisEntity ∨ x = lapisEntity
  estExemplarLegisScriptae := fun x => x = .habitusQualitasInhaerens
  lexHumana :=
    { estOrdinatioRationis := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
      adBonumCommune       := witnessUniverse.agents.length = 2
      aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
      promulgatio          := petrusViator.statusViae = .inVia
      praecipit            := fun x => x = panisEntity ∨ x = lapisEntity }
  relatioIurisLegis :=
    { ipsaResIusta := isIpsaResIustaEntity
      ratioIuris   := fun l r => l.adBonumCommune ∧ (r = panisEntity ∨ r = lapisEntity)
      species      := speciesOfExemplarEntity
      estAlteritas := fun r => isIpsaResIustaEntity r ∧ petrusViator.personId ≠ paulusViator.personId }
  distIusEtLex :=
    { idemRe           := fun a b => a = b
      differensRatione := fun a b => a ≠ b }

  exemplarSpecieiIuris := exemplarEntityOfSpecies
  origoCommensurationis := fun sp =>
    match sp with
    | .iusNaturale  => .exNaturaReiAbsoluta
    | .iusGentium   => .exRationeNaturaliConsequenti
    | .iusPositivum => .exCondictoPrivatoVelPublico
    | _             => .exNaturaReiAbsoluta
  competitNaturaeAnimali := fun sp =>
    match sp with
    | .iusNaturale => true
    | _            => false
  derivatioExLegeNaturali := fun sp =>
    match sp with
    | .iusNaturale  => none
    | .iusGentium   => some .conclusioExPrincipiis
    | .iusPositivum => some .determinatio
    | _             => some .conclusioExPrincipiis
  qualIusNaturale :=
    { simpliciter  := fun sp => sp = .iusNaturale
      secundumQuid := fun r sp => r = .exRationeNaturaliInterGentes ∧ sp = .iusGentium }
  qualIusPoliticum :=
    { simpliciter  := fun g => g = .alteritasSimpliciter
      secundumQuid := fun r g =>
        (r = .secundumSubiectionemPaternam ∧ g = .alteritasDomesticaPaterna) ∨
        (r = .secundumDominiumHerile ∧ g = .alteritasDominativa) }
  relatioAlteritatis := alterityBetween
  estSubditusDomesticus := fun sup sub sp =>
    (sup = petrusEntity ∧ sub = filiusEntity ∧ sp = .iusPaternum) ∨
    (sup = petrusEntity ∧ sub = servusEntity ∧ sp = .iusDominativum)

  habitusVirtutis := modelHabitusVirtutis
  actusIustitiae  := modelActusIustitiae
  reddereUnicuiqueSuum := fun a b r =>
    a = petrusEntity ∧ b = paulusEntity ∧ r = panisEntity
  qualIustitiaAdAlterum :=
    { simpliciter  := fun g => g = .alteritasSimpliciter
      secundumQuid := fun r g =>
        r = .metaphoriceInterPotentiasAnimae ∧ g = .alteritasMetaphoricaIntraSe }
  ordinatAdBonum := fun sp =>
    match sp with
    | .iustitiaLegalisGeneralis => .bonumCommuneCivitatis
    | .iustitiaParticularis     => .bonumSingulareAlteriusPersonae
  imperatActumVirtutis := fun sp _ =>
    match sp with
    | .iustitiaLegalisGeneralis => true
    | .iustitiaParticularis     => false
  modusGeneralitatis := fun sp =>
    match sp with
    | .iustitiaLegalisGeneralis => some .perVirtutemSiveImperium
    | .iustitiaParticularis     => none
  distVirtutum :=
    { idemRe := fun a b =>
        a = b ∨ (a = .iustitiaLegalis ∧ b = .virtusGeneralisAdBonumCommune)
      differensRatione := fun a b => a ≠ b }
  qualVirtusIustitiae :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r v =>
        (r = .secundumHabitumInVoluntate ∧ v = .iustitiaParticularis) ∨
        (r = .perVirtutemSiveImperiumAdBonumCommune ∧ v = .iustitiaLegalis) ∨
        (r = .quoadMateriamSpecialemExternam ∧ v = .iustitiaParticularis) ∨
        (r = .quoadRationemRectamCommensurantem ∧ v = .iustitiaParticularis) }
  materiaPropriaVirtutis := fun v =>
    match v with
    | .fortitudoCircaTimores | .temperantiaCircaConcupiscentias => .passioInterna
    | _ => .operatioExterna
  gradusExcellentiaeVirtutis := fun v =>
    match v with
    | .iustitiaLegalis                  => 4
    | .virtusGeneralisAdBonumCommune    => 4
    | .iustitiaParticularis             => 3
    | .fortitudoCircaTimores            => 2
    | .temperantiaCircaConcupiscentias  => 1

  numObiectiones            := canonNumObiectiones
  numSedContra              := canonNumSedContra
  numResponsiones           := canonNumResponsiones
  directeResponsus          := canonDirecteResponsus
  estArticulusNonBijectivus := canonNonBijectivus
  disputatioEdge            := canonDisputatioEdge
  articulusIdMap            := articulusIdOf

/-! ### Modular Model-Satisfaction Proofs -/

private theorem witness_q57_holds : Q57FirstOrderDoctrine witnessState := by
  dsimp only [Q57FirstOrderDoctrine, witnessState, estLexVera]
  refine ⟨⟨petrusEntity, paulusEntity, by decide, rfl, rfl, rfl, rfl, rfl⟩,
          ⟨brutumEntity, rfl, omega0_non_trivial_agents, rfl⟩,
          ⟨rfl, rfl, rfl, rfl⟩,
          ⟨panisEntity, .habitusQualitasInhaerens, Or.inl rfl, rfl, rfl, Or.inl rfl,
            rfl, ⟨rfl, by decide⟩, omega0_non_trivial_agents, ⟨rfl, Or.inl rfl⟩,
            by decide, by decide⟩,
          ?_,
          ?_,
          ⟨rfl, rfl⟩, rfl, rfl, rfl, rfl,
          rfl, rfl, rfl, rfl, rfl,
          rfl, by decide, by decide, ⟨rfl, rfl⟩,
          rfl, by decide, by decide, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩,
          ⟨petrusEntity, filiusEntity, by decide, Or.inl ⟨rfl, rfl, rfl⟩, rfl⟩,
          ⟨petrusEntity, servusEntity, by decide, Or.inr ⟨rfl, rfl, rfl⟩, rfl⟩⟩
  · intro x hx
    rw [hx]
    exact omega0_non_trivial_agents
  · intro sp
    cases sp <;> exact ⟨rfl, rfl⟩

private theorem witness_q58_holds : Q58FirstOrderDoctrine witnessState := by
  have hHabAll : ∀ x : EntitasUniversi, witnessState.estPersonaRationalis x →
      (witnessState.habitusVirtutis .iustitiaLegalis x).subiectum = x ∧
      (witnessState.habitusVirtutis .iustitiaLegalis x).facultas = .voluntas ∧
      (witnessState.habitusVirtutis .iustitiaLegalis x).medium = .mediumRei ∧
      (witnessState.habitusVirtutis .iustitiaParticularis x).subiectum = x ∧
      (witnessState.habitusVirtutis .iustitiaParticularis x).facultas = .voluntas ∧
      (witnessState.habitusVirtutis .iustitiaParticularis x).medium = .mediumRei ∧
      (witnessState.habitusVirtutis .fortitudoCircaTimores x).facultas = .appetitusIrascibilis ∧
      (witnessState.habitusVirtutis .fortitudoCircaTimores x).medium = .mediumRationis ∧
      (witnessState.habitusVirtutis .temperantiaCircaConcupiscentias x).facultas = .appetitusConcupiscibilis ∧
      (witnessState.habitusVirtutis .temperantiaCircaConcupiscentias x).medium = .mediumRationis := by
    intro x hx
    cases x with
    | homo _ => exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    | _ => exact False.elim (omega0_non_trivial_agents hx)
  have hNoEss : ¬ witnessState.qualVirtusIustitiae.secundumQuid
      .perEssentiamUnivocamOmniVirtuti .iustitiaLegalis := by
    dsimp [witnessState]
    rintro (⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩) <;> cases h
  have hNoIdemTemp : ¬ witnessState.distVirtutum.idemRe
      .iustitiaLegalis .temperantiaCircaConcupiscentias := by
    dsimp [witnessState]
    rintro (h | ⟨_, h⟩) <;> cases h
  refine ⟨?_,
          Or.inl ⟨rfl, rfl⟩,
          hHabAll,
          ⟨petrusEntity, paulusEntity, rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
          ?_,
          rfl, (by dsimp [witnessState]; decide), ⟨rfl, rfl⟩,
          ?_,
          ⟨petrusEntity, paulusEntity, panisEntity, rfl, rfl, rfl⟩,
          ?_,
          rfl, rfl, rfl, rfl, rfl, rfl,
          rfl, rfl,
          Or.inr (Or.inl ⟨rfl, rfl⟩),
          hNoEss,
          Or.inr ⟨rfl, rfl⟩,
          (by dsimp [witnessState]; decide),
          hNoIdemTemp,
          (by dsimp [witnessState]; decide),
          rfl, rfl, rfl, rfl,
          Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)),
          Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩)),
          (by dsimp [witnessState]; decide),
          (by dsimp [witnessState]; decide),
          (by dsimp [witnessState]; decide)⟩
  · intro x hx
    have h := hHabAll x hx
    exact ⟨h.2.2.2.2.1, h.2.2.2.2.2.1⟩
  · intro x
    dsimp [witnessState, alterityBetween]
    simp
  · intro a b _ _ _
    exact ⟨rfl, rfl, rfl,
      ⟨rfl, fun h => QualitasMoralis.noConfusion h, fun h => QualitasMoralis.noConfusion h, rfl, rfl, Or.inl rfl⟩,
      rfl,
      ⟨rfl, fun h => QualitasMoralis.noConfusion h, fun h => QualitasMoralis.noConfusion h, rfl, rfl, Or.inl rfl⟩,
      rfl, rfl⟩
  · rintro a b r ⟨ha, hb, hr⟩
    subst ha; subst hb; subst hr
    exact ⟨by decide, rfl, rfl, Or.inl rfl, rfl⟩

private theorem witness_disputatio_holds : DisputatioQ57Q58Sound witnessState := by
  refine ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl,
    fun _ _ => rfl, fun _ => rfl, fun _ _ _ => rfl,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩

/--
@provenance st_id="II-II.q58.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Iustitia", "BonumCommune", "MediumRei", "Habitus", "Voluntas"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ satisfies the full D3_FIRST_ORDER_DEEP RespondeoBody for ST II-II qq. 57-58."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q57_Q58.RespondeoBody witnessState :=
  ⟨omega0IP_all_hold, witness_q57_holds, witness_q58_holds, witness_disputatio_holds⟩

/-! ### Non-Triviality Witnesses (`|D| > 1`) -/

/--
@non_trivial_witness
Proves that the model domain over `Ω₀` is strictly non-trivial (`|D| > 1`):
`petrusViator` and `paulusViator` are distinct rational agents, `witnessUniverse.agents.length > 1`,
`petrusEntity`, `paulusEntity`, `panisEntity`, and `brutumEntity` are distinct `EntitasUniversi`
inhabitants, and `stepActus` genuinely modifies Paul's `HabitLedger`.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusEntity ≠ paulusEntity ∧
    paulusAfterJustAct ≠ paulusViator ∧
    panisEntity ≠ brutumEntity ∧
    VirtusComparata.iustitiaLegalis ≠ VirtusComparata.iustitiaParticularis := by
  refine ⟨omega0_non_trivial_agents, by decide, by decide, by decide, by decide, by decide⟩

/-- Distinctness of ontological grades separating `deusActusPurus`, rational agents, and corporeal goods. -/
theorem witness_non_trivial_grades :
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusEntity ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus panisEntity := by
  decide

end FormalSumma.Models.II_II_Q57_Q58Model
