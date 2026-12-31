import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q57_Q58

/-!
@provenance st_id="II-II.q57.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "IusNaturale", "IusGentium", "Iustitia", "IustitiaLegalis", "BonumCommune", "MediumRei", "MediumRationis", "Imperium", "IdemRe", "DifferensRatione"]
@english_summary "Wave 5B.1 structural adversarial counterfeit-satisfiable mutant suite for Phase-2 Pilot 3 ST II-II qq. 57-58 comprising 10 dual-proven first-order mutants (6 OBJ-* objection mutants and 4 MUT-* historical/structural counter-positions). Every mutant mutates first-order relational predicates, HabitusCorridorSpec faculties/means, RelatioIurisEtLegis, DistinctioReEtRatione, QualifiedPred, or negatively-guarded Option Disputatio maps over Ω₀ (0 bare-Prop flips, 0 *Model imports)."
-/
namespace FormalSumma.Mutants.II_II_Q57_Q58Mutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q57_Q58
open FormalSumma.Adjudicated.II_II_Q57_Q58

/-! ### Local `Ω₀`-Grounded First-Order Baseline Counterfeit State (Zero `*Model` Import) -/

private def paulusCounter : RationalAgentState :=
  stepActus paulusViator true false

private def filiusCounter : RationalAgentState :=
  { personId := 3
    statusViae := .inVia
    characters := ⟨true, false, none⟩
    graceAndHabits := ⟨true, true, true, false, true⟩
    ecclesialBonds := ⟨false, false, false⟩ }

private def servusCounter : RationalAgentState :=
  { personId := 4
    statusViae := .inVia
    characters := ⟨true, false, none⟩
    graceAndHabits := ⟨false, false, false, true, true⟩
    ecclesialBonds := ⟨false, false, false⟩ }

private def isRatCounter : EntitasUniversi → Prop
  | .homo _ => petrusViator.statusViae = .inVia
  | _       => petrusViator = paulusViator

private def alterityCounter (a b : EntitasUniversi) : GenusAlteritatis :=
  if a == b then .alteritasMetaphoricaIntraSe
  else match a, b with
    | .homo sa, .homo sb =>
        if sa.personId == 1 && sb.personId == 3 then .alteritasDomesticaPaterna
        else if sa.personId == 1 && sb.personId == 4 then .alteritasDominativa
        else .alteritasSimpliciter
    | _, _ => .alteritasSimpliciter

private def exemplarCounter : SpeciesIuris → EntitasUniversi
  | .iusNaturale    => .panisSubstantia
  | .iusPositivum   => .corpusNaturaleLapideum
  | .iusGentium     => .homo paulusViator
  | .iusPaternum    => .homo filiusCounter
  | .iusDominativum => .homo servusCounter

private def speciesCounter : EntitasUniversi → SpeciesIuris
  | .panisSubstantia        => .iusNaturale
  | .corpusNaturaleLapideum => .iusPositivum
  | .homo s =>
      if s.personId == 3 then .iusPaternum
      else if s.personId == 4 then .iusDominativum
      else .iusGentium
  | _ => .iusNaturale

private def isResCounter : EntitasUniversi → Prop
  | .panisSubstantia | .corpusNaturaleLapideum | .homo _ => petrusViator.statusViae = .inVia
  | _ => petrusViator = paulusViator

private def baseCounterState : II_II_Q57_Q58State EntitasUniversi where
  ip          := defaultIP
  ontologia   := omega0Ontologia
  ordoModalis := omega0OrdoModalis

  estPersonaRationalis     := isRatCounter
  estAnimalIrrationale     := fun x => x = .animalIrrationaleBrutum
  estResExternaIusta       := fun x => x = .panisSubstantia ∨ x = .corpusNaturaleLapideum
  estExemplarLegisScriptae := fun x => x = .habitusQualitasInhaerens
  lexHumana :=
    { estOrdinatioRationis := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
      adBonumCommune       := Ω₀.agents.length = 2
      aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
      promulgatio          := petrusViator.statusViae = .inVia
      praecipit            := fun x => x = .panisSubstantia ∨ x = .corpusNaturaleLapideum }
  relatioIurisLegis :=
    { ipsaResIusta := isResCounter
      ratioIuris   := fun l r => l.adBonumCommune ∧ (r = .panisSubstantia ∨ r = .corpusNaturaleLapideum)
      species      := speciesCounter
      estAlteritas := fun r => isResCounter r ∧ petrusViator.personId ≠ paulusViator.personId }
  distIusEtLex :=
    { idemRe           := fun a b => a = b
      differensRatione := fun a b => a ≠ b }

  exemplarSpecieiIuris := exemplarCounter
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
  relatioAlteritatis := alterityCounter
  estSubditusDomesticus := fun sup sub sp =>
    (sup = .homo petrusViator ∧ sub = .homo filiusCounter ∧ sp = .iusPaternum) ∨
    (sup = .homo petrusViator ∧ sub = .homo servusCounter ∧ sp = .iusDominativum)

  habitusVirtutis := fun v x =>
    let fac : PotentiaSubiecti :=
      match v with
      | .fortitudoCircaTimores           => .appetitusIrascibilis
      | .temperantiaCircaConcupiscentias => .appetitusConcupiscibilis
      | _                                => .voluntas
    let med : MediumVirtutis :=
      match v with
      | .fortitudoCircaTimores | .temperantiaCircaConcupiscentias => .mediumRationis
      | _ => .mediumRei
    match x with
    | .homo s =>
        { subiectum       := .homo s
          facultas        := fac
          ratioFormalis   := ⟨"ipsaResIustaInAlteritate"⟩
          origo           := if s.graceAndHabits.infusedVirtues then .infususADeo else .acquisitusPerActus
          medium          := med
          habetCaritatem  := s.graceAndHabits.charity
          habetPrudentiam := s.graceAndHabits.infusedVirtues }
    | e =>
        { subiectum       := e
          facultas        := fac
          ratioFormalis   := ⟨"ipsaResIustaInAlteritate"⟩
          origo           := .acquisitusPerActus
          medium          := med
          habetCaritatem  := false
          habetPrudentiam := false }
  actusIustitiae := fun t a _ =>
    match t with
    | .reddereDebitumAlteriCivi =>
        { agens                := a
          genus                := .actusHumanus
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
          genus                := .actusHumanus
          obiectumExterius     := .usurpatioReiAlienaeContraIus
          finisOperantis       := .commodumPrivatumContraIus
          qualObiecti          := .malum
          qualCircumstantiae   := .malum
          qualFinis            := .malum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := false }
  reddereUnicuiqueSuum := fun a b r =>
    a = .homo petrusViator ∧ b = .homo paulusCounter ∧ r = .panisSubstantia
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
    | .iustitiaLegalis                 => 4
    | .virtusGeneralisAdBonumCommune   => 4
    | .iustitiaParticularis            => 3
    | .fortitudoCircaTimores           => 2
    | .temperantiaCircaConcupiscentias => 1

  numObiectiones            := canonNumObiectiones
  numSedContra              := canonNumSedContra
  numResponsiones           := canonNumResponsiones
  directeResponsus          := canonDirecteResponsus
  estArticulusNonBijectivus := canonNonBijectivus
  disputatioEdge            := canonDisputatioEdge
  articulusIdMap            := articulusIdOf

/-! ### Objection Mutants (`OBJ-*`, 6 Structural Mutants) -/

/-- `ST II-II, q. 57, a. 1, obj. 2`: Identifies written law exemplars in `U` directly with `ipsaResIusta`. -/
def OBJ_IusIdemCumLegeScripta {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  ∃ l : U, M.estExemplarLegisScriptae l ∧ M.relatioIurisLegis.ipsaResIusta l

theorem OBJ_IusIdemCumLegeScripta_refuted {U : Type} :
    ∀ (M : II_II_Q57_Q58State U), RespondeoBody M → ¬ OBJ_IusIdemCumLegeScripta M := by
  intro M hB ⟨l, hExL, hIpsa⟩
  exact hB.2.1.2.2.2.2.1 l hExL hIpsa

theorem OBJ_IusIdemCumLegeScripta_counterfeit_sat :
    ∃ (M_counter : II_II_Q57_Q58State EntitasUniversi),
      OBJ_IusIdemCumLegeScripta M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State EntitasUniversi :=
    { baseCounterState with
      relatioIurisLegis :=
        { baseCounterState.relatioIurisLegis with
          ipsaResIusta := fun x => isResCounter x ∨ x = .habitusQualitasInhaerens } }
  have hMut : OBJ_IusIdemCumLegeScripta M_counter := ⟨.habitusQualitasInhaerens, rfl, Or.inr rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_IusIdemCumLegeScripta_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 57, a. 3, obj. 1-2`: Collapses `ius gentium` into animal-common natural right `simpliciter`. -/
def OBJ_IusGentiumIdemCumNaturali {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.competitNaturaeAnimali .iusGentium = true ∧
  M.qualIusNaturale.simpliciter .iusGentium

theorem OBJ_IusGentiumIdemCumNaturali_refuted {U : Type} :
    ∀ (M : II_II_Q57_Q58State U), RespondeoBody M → ¬ OBJ_IusGentiumIdemCumNaturali M := by
  intro M hB ⟨_, hSimp⟩
  exact (thm_II_II_q57_a3 M hB).2.2.2.2.2.2.2.1.1 hSimp

theorem OBJ_IusGentiumIdemCumNaturali_counterfeit_sat :
    ∃ (M_counter : II_II_Q57_Q58State EntitasUniversi),
      OBJ_IusGentiumIdemCumNaturali M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State EntitasUniversi :=
    { baseCounterState with
      competitNaturaeAnimali := fun sp => sp == .iusNaturale || sp == .iusGentium
      qualIusNaturale :=
        { baseCounterState.qualIusNaturale with
          simpliciter := fun sp => sp = .iusNaturale ∨ sp = .iusGentium } }
  have hMut : OBJ_IusGentiumIdemCumNaturali M_counter := ⟨rfl, Or.inr rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_IusGentiumIdemCumNaturali_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 58, a. 2, obj. 1-2`: Claims reflexive intra-agent justice is `alteritasSimpliciter` and `simpliciter` ad alterum. -/
def OBJ_IustitiaIntraSeProprie {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.qualIustitiaAdAlterum.simpliciter .alteritasMetaphoricaIntraSe ∧
  ∃ x : U, M.estPersonaRationalis x ∧ M.relatioAlteritatis x x = .alteritasSimpliciter

theorem OBJ_IustitiaIntraSeProprie_refuted {U : Type} :
    ∀ (M : II_II_Q57_Q58State U), RespondeoBody M → ¬ OBJ_IustitiaIntraSeProprie M := by
  intro M hB ⟨hSimp, _⟩
  exact (thm_II_II_q58_a2 M hB).2.2.1.1 hSimp

theorem OBJ_IustitiaIntraSeProprie_counterfeit_sat :
    ∃ (M_counter : II_II_Q57_Q58State EntitasUniversi),
      OBJ_IustitiaIntraSeProprie M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State EntitasUniversi :=
    { baseCounterState with
      relatioAlteritatis := fun _ _ => .alteritasSimpliciter
      qualIustitiaAdAlterum :=
        { baseCounterState.qualIustitiaAdAlterum with
          simpliciter := fun _ => petrusViator.statusViae = .inVia } }
  have hMut : OBJ_IustitiaIntraSeProprie M_counter := ⟨rfl, .homo petrusViator, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_IustitiaIntraSeProprie_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 58, a. 4, obj. 1-3`: Misplaces the subject of justice in the intellect or concupiscible appetite. -/
def OBJ_SubiectumIustitiaeExtraVoluntatem {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  ∃ x : U, M.estPersonaRationalis x ∧
    (M.habitusVirtutis .iustitiaParticularis x).facultas = .intellectus

theorem OBJ_SubiectumIustitiaeExtraVoluntatem_refuted {U : Type} :
    ∀ (M : II_II_Q57_Q58State U), RespondeoBody M → ¬ OBJ_SubiectumIustitiaeExtraVoluntatem M := by
  intro M hB ⟨x, hRx, hFac⟩
  exact ((thm_II_II_q58_a4 M hB).2.1 x hRx).2.2.1 hFac

theorem OBJ_SubiectumIustitiaeExtraVoluntatem_counterfeit_sat :
    ∃ (M_counter : II_II_Q57_Q58State EntitasUniversi),
      OBJ_SubiectumIustitiaeExtraVoluntatem M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State EntitasUniversi :=
    { baseCounterState with
      habitusVirtutis := fun v x =>
        match v with
        | .iustitiaParticularis =>
            { (baseCounterState.habitusVirtutis .iustitiaParticularis x) with
              facultas := .intellectus }
        | other => baseCounterState.habitusVirtutis other x }
  have hMut : OBJ_SubiectumIustitiaeExtraVoluntatem M_counter := ⟨.homo petrusViator, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_SubiectumIustitiaeExtraVoluntatem_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 58, a. 6, obj. 1-2`: Treats generality of legal justice as univocal predication and `idemRe` with temperance, while injecting a spurious bijective `disputatioEdge` on `(q58_a6, 2, 2)`. -/
def OBJ_IustitiaLegalisPerPraedicationem {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.modusGeneralitatis .iustitiaLegalisGeneralis = some .perPraedicationem ∧
  M.distVirtutum.idemRe .iustitiaLegalis .temperantiaCircaConcupiscentias ∧
  M.disputatioEdge .q58_a6 2 2 = some .refutedPremise

theorem OBJ_IustitiaLegalisPerPraedicationem_refuted {U : Type} :
    ∀ (M : II_II_Q57_Q58State U), RespondeoBody M → ¬ OBJ_IustitiaLegalisPerPraedicationem M := by
  intro M hB ⟨hMod, _, _⟩
  exact (thm_II_II_q58_a6 M hB).2.2.2.1 hMod

theorem OBJ_IustitiaLegalisPerPraedicationem_counterfeit_sat :
    ∃ (M_counter : II_II_Q57_Q58State EntitasUniversi),
      OBJ_IustitiaLegalisPerPraedicationem M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State EntitasUniversi :=
    { baseCounterState with
      modusGeneralitatis := fun _ => some .perPraedicationem
      distVirtutum :=
        { baseCounterState.distVirtutum with
          idemRe := fun _ _ => petrusViator.statusViae = .inVia }
      disputatioEdge := fun a r o =>
        if a == .q58_a6 && r == 2 && o == 2 then some .refutedPremise
        else canonDisputatioEdge a r o }
  have hMut : OBJ_IustitiaLegalisPerPraedicationem M_counter := ⟨rfl, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_IustitiaLegalisPerPraedicationem_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 58, a. 10, obj. 1-3`: Reduces the mean of `HabitusCorridorSpec` for justice to `mediumRationis`. -/
def OBJ_MediumIustitiaeTantumRationis {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  ∃ x : U, M.estPersonaRationalis x ∧
    (M.habitusVirtutis .iustitiaParticularis x).medium = .mediumRationis

theorem OBJ_MediumIustitiaeTantumRationis_refuted {U : Type} :
    ∀ (M : II_II_Q57_Q58State U), RespondeoBody M → ¬ OBJ_MediumIustitiaeTantumRationis M := by
  intro M hB ⟨x, hRx, hMed⟩
  have h10 := ((thm_II_II_q58_a10 M hB).1 x hRx).1
  rw [hMed] at h10
  cases h10

theorem OBJ_MediumIustitiaeTantumRationis_counterfeit_sat :
    ∃ (M_counter : II_II_Q57_Q58State EntitasUniversi),
      OBJ_MediumIustitiaeTantumRationis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State EntitasUniversi :=
    { baseCounterState with
      habitusVirtutis := fun v x =>
        { (baseCounterState.habitusVirtutis v x) with medium := .mediumRationis } }
  have hMut : OBJ_MediumIustitiaeTantumRationis M_counter := ⟨.homo paulusCounter, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_MediumIustitiaeTantumRationis_refuted M_counter hB hMut⟩

/-! ### Historical & Structural Counter-Position Mutants (`MUT-*`, 4 Structural Mutants) -/

/-- Legal textualism collapsing `distIusEtLex` into universal real identity (`idemRe`) without distinction of `ratio`. -/
def MUT_LegalTextualism {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  ∀ l r : U, M.estExemplarLegisScriptae l → M.estResExternaIusta r →
    M.distIusEtLex.idemRe l r ∧ ¬ M.distIusEtLex.differensRatione l r

theorem MUT_LegalTextualism_refuted {U : Type} :
    ∀ (M : II_II_Q57_Q58State U), RespondeoBody M → ¬ MUT_LegalTextualism M := by
  intro M hB hMut
  rcases (thm_II_II_q57_a1 M hB).2.1 with ⟨r, l, _, hRes, hExL, _, _, _, _, hNId, _⟩
  exact hNId (hMut l r hExL hRes).1

theorem MUT_LegalTextualism_counterfeit_sat :
    ∃ (M_counter : II_II_Q57_Q58State EntitasUniversi),
      MUT_LegalTextualism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State EntitasUniversi :=
    { baseCounterState with
      distIusEtLex :=
        { idemRe           := fun _ _ => petrusViator.statusViae = .inVia
          differensRatione := fun _ _ => petrusViator = paulusViator } }
  have hMut : MUT_LegalTextualism M_counter := fun _ _ _ _ => ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_LegalTextualism_refuted M_counter hB hMut⟩

/-- Hobbesian conventionalism reducing all `origoCommensurationis` (including `.iusNaturale` and `.iusGentium`) to positive compact. -/
def MUT_HobbesianNoNaturalRight {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.origoCommensurationis .iusNaturale = .exCondictoPrivatoVelPublico ∧
  M.origoCommensurationis .iusGentium = .exCondictoPrivatoVelPublico ∧
  M.derivatioExLegeNaturali .iusGentium = some .determinatio

theorem MUT_HobbesianNoNaturalRight_refuted {U : Type} :
    ∀ (M : II_II_Q57_Q58State U), RespondeoBody M → ¬ MUT_HobbesianNoNaturalRight M := by
  intro M hB ⟨_, hOG, _⟩
  have h3 := (thm_II_II_q57_a3 M hB).2.2.2.1
  rw [hOG] at h3
  cases h3

theorem MUT_HobbesianNoNaturalRight_counterfeit_sat :
    ∃ (M_counter : II_II_Q57_Q58State EntitasUniversi),
      MUT_HobbesianNoNaturalRight M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State EntitasUniversi :=
    { baseCounterState with
      origoCommensurationis := fun _ => .exCondictoPrivatoVelPublico
      derivatioExLegeNaturali := fun _ => some .determinatio }
  have hMut : MUT_HobbesianNoNaturalRight M_counter := ⟨rfl, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_HobbesianNoNaturalRight_refuted M_counter hB hMut⟩

/-- Internalist passion reduction assigning `materiaPropriaVirtutis .iustitiaParticularis` to `passioInterna` and allowing reflexive `reddereUnicuiqueSuum`. -/
def MUT_InternalPassionReduction {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.materiaPropriaVirtutis .iustitiaParticularis = .passioInterna ∧
  ∃ a r : U, M.reddereUnicuiqueSuum a a r

theorem MUT_InternalPassionReduction_refuted {U : Type} :
    ∀ (M : II_II_Q57_Q58State U), RespondeoBody M → ¬ MUT_InternalPassionReduction M := by
  intro M hB ⟨hPass, _⟩
  exact (thm_II_II_q58_a8 M hB).2.1 hPass

theorem MUT_InternalPassionReduction_counterfeit_sat :
    ∃ (M_counter : II_II_Q57_Q58State EntitasUniversi),
      MUT_InternalPassionReduction M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State EntitasUniversi :=
    { baseCounterState with
      materiaPropriaVirtutis := fun _ => .passioInterna
      reddereUnicuiqueSuum := fun a b r =>
        a = .homo petrusViator ∧ b = .homo petrusViator ∧ r = .panisSubstantia }
  have hMut : MUT_InternalPassionReduction M_counter :=
    ⟨rfl, .homo petrusViator, .panisSubstantia, rfl, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_InternalPassionReduction_refuted M_counter hB hMut⟩

/-- Atomistic individualism inverting `ordinatAdBonum`, stripping legal-justice command over virtues, and ranking temperance above legal justice. -/
def MUT_AtomismNoBonumCommune {U : Type} (M : II_II_Q57_Q58State U) : Prop :=
  M.ordinatAdBonum .iustitiaLegalisGeneralis = .bonumSingulareAlteriusPersonae ∧
  M.imperatActumVirtutis .iustitiaLegalisGeneralis .fortitudoCircaTimores = false ∧
  M.gradusExcellentiaeVirtutis .temperantiaCircaConcupiscentias >
    M.gradusExcellentiaeVirtutis .iustitiaLegalis

theorem MUT_AtomismNoBonumCommune_refuted {U : Type} :
    ∀ (M : II_II_Q57_Q58State U), RespondeoBody M → ¬ MUT_AtomismNoBonumCommune M := by
  intro M hB ⟨hOrd, _, _⟩
  have h5 := (thm_II_II_q58_a5 M hB).2.1
  rw [hOrd] at h5
  cases h5

theorem MUT_AtomismNoBonumCommune_counterfeit_sat :
    ∃ (M_counter : II_II_Q57_Q58State EntitasUniversi),
      MUT_AtomismNoBonumCommune M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State EntitasUniversi :=
    { baseCounterState with
      ordinatAdBonum := fun _ => .bonumSingulareAlteriusPersonae
      imperatActumVirtutis := fun _ _ => false
      gradusExcellentiaeVirtutis := fun v =>
        match v with
        | .temperantiaCircaConcupiscentias => 5
        | _                                => 1 }
  have hMut : MUT_AtomismNoBonumCommune M_counter := ⟨rfl, rfl, by decide⟩
  exact ⟨M_counter, hMut, fun hB => MUT_AtomismNoBonumCommune_refuted M_counter hB hMut⟩

/-! ### Complete 10-Mutant Suite Summary Theorem -/

/-- Bundles all 10 first-order structural mutant refutations (`6 OBJ-*` + `4 MUT-*`). -/
theorem all_mutants_refuted {U : Type} (M : II_II_Q57_Q58State U) (hB : RespondeoBody M) :
    ¬ OBJ_IusIdemCumLegeScripta M ∧
    ¬ OBJ_IusGentiumIdemCumNaturali M ∧
    ¬ OBJ_IustitiaIntraSeProprie M ∧
    ¬ OBJ_SubiectumIustitiaeExtraVoluntatem M ∧
    ¬ OBJ_IustitiaLegalisPerPraedicationem M ∧
    ¬ OBJ_MediumIustitiaeTantumRationis M ∧
    ¬ MUT_LegalTextualism M ∧
    ¬ MUT_HobbesianNoNaturalRight M ∧
    ¬ MUT_InternalPassionReduction M ∧
    ¬ MUT_AtomismNoBonumCommune M :=
  ⟨OBJ_IusIdemCumLegeScripta_refuted M hB,
   OBJ_IusGentiumIdemCumNaturali_refuted M hB,
   OBJ_IustitiaIntraSeProprie_refuted M hB,
   OBJ_SubiectumIustitiaeExtraVoluntatem_refuted M hB,
   OBJ_IustitiaLegalisPerPraedicationem_refuted M hB,
   OBJ_MediumIustitiaeTantumRationis_refuted M hB,
   MUT_LegalTextualism_refuted M hB,
   MUT_HobbesianNoNaturalRight_refuted M hB,
   MUT_InternalPassionReduction_refuted M hB,
   MUT_AtomismNoBonumCommune_refuted M hB⟩

end FormalSumma.Mutants.II_II_Q57_Q58Mutants
