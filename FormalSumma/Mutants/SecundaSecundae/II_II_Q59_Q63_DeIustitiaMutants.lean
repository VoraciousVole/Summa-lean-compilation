import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q59_Q63_DeIustitia

/-!
@provenance st_id="II-II.q59.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "BonumCommune", "Ius", "IusNaturale", "IusPositivum", "Lex", "IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Simpliciter", "Voluntarium", "Virtus", "Habitus", "MediumRei"]
@english_summary "Wave 5B.1 structural adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 59-63 (De Iustitia) comprising 10 dual-proven first-order mutants (5 OBJ-* objection mutants and 5 MUT-* historical/structural counter-positions). Every mutant mutates first-order relational predicates, OrdoModalis, Lex, RelatioIurisEtLegis, quantitative/judicial restitution functions, cooperation rules, respect-of-persons classifiers, or negatively-guarded Option Disputatio tables over Ω₀ (0 bare-Prop flips, 0 *Model imports)."
-/
namespace FormalSumma.Mutants.II_II_Q59_Q63_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q59_Q63_DeIustitia
open FormalSumma.Adjudicated.II_II_Q59_Q63_DeIustitia

/-! ### Self-Contained `Ω₀`-Grounded First-Order Baseline Counterfeit State (Zero `*Model` Import) -/

private def petrusPubCounter  : EntitasUniversi := .homo petrusViator
private def paulusPrivCounter : EntitasUniversi := .homo (stepActus paulusViator true false)

private def isRatCounter : EntitasUniversi → Prop
  | .homo _ => petrusViator.statusViae = .inVia
  | _       => petrusViator = paulusViator

private def hasAuthCounter : EntitasUniversi → Bool
  | .homo s => s.ecclesialBonds.jurisdiction
  | _       => false

private def counterIP : ImplicitPremisesII_II_Q59_Q63_DeIustitia where
  ip0591_illegalitas_bonum_commune          := ratioLegalis ≠ ratioParticularis
  ip0592_volenti_non_fit_iniuria            := petrusViator.personId ≠ paulusViator.personId
  ip0593_epikeia_defectus_legis_universalis := omega0Ontologia.habetPotentiamPass petrusPubCounter
  ip0594_commensurabilitas_medii_rei        := petrusViator.graceAndHabits.synderesis = true
  ip0595_restitutio_dominium_salus          := paulusViator.statusViae = .inVia
  bridge_ip0591_illegalitas                 := fun _ =>
    ⟨⟨fun _ _ => petrusViator ≠ paulusViator, fun a b => a ≠ b⟩, by decide⟩
  bridge_ip0592_volenti                     := fun _ =>
    ⟨by decide, ⟨⟨fun _ => petrusViator = paulusViator, fun c _ => c = CausalitasModus.perAccidens⟩,
      omega0_non_trivial_agents, rfl⟩⟩
  bridge_ip0593_epikeia                     := fun _ => ⟨by decide, by decide⟩
  bridge_ip0594_commensurabilitas           := fun _ => by decide
  bridge_ip0595_restitutio                  := fun _ =>
    ⟨fun O _ h => O.supp_impl_poss _ h,
     ⟨omega0OrdoModalis, petrusViator.statusViae = .inVia, rfl, id⟩⟩

private def baseCounterState : II_II_Q59_Q63_DeIustitiaState EntitasUniversi where
  ip          := counterIP
  ontologia   := omega0Ontologia
  ordoModalis := omega0OrdoModalis

  estPersonaRationalis         := isRatCounter
  estResExternaCommensurabilis := fun x => x = .panisSubstantia
  habetAuctoritatemPublicam    := hasAuthCounter
  teneturExOfficioImpedire     := hasAuthCounter
  habitusIustitiaeSubiecti := fun _ x =>
    match x with
    | .homo s =>
        { subiectum       := .homo s
          facultas        := .voluntas
          ratioFormalis   := ⟨"ipsaResIustaInAlteritate"⟩
          origo           := if s.graceAndHabits.infusedVirtues then .infususADeo else .acquisitusPerActus
          medium          := .mediumRei
          habetCaritatem  := s.graceAndHabits.charity
          habetPrudentiam := s.graceAndHabits.infusedVirtues }
    | e =>
        { subiectum       := e
          facultas        := .voluntas
          ratioFormalis   := ⟨"ipsaResIustaInAlteritate"⟩
          origo           := .acquisitusPerActus
          medium          := .mediumRei
          habetCaritatem  := false
          habetPrudentiam := false }
  actusMoralisDeIustitia := fun t x =>
    match t with
    | .iudiciumPublicumRectum | .restitutioReiAblatae =>
        { agens                := x
          genus                := .actusHumanus
          obiectumExterius     := t
          finisOperantis       := .observantiaIustitiaeEtBoniCommunis
          qualObiecti          := .bonum
          qualCircumstantiae   := .bonum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := true }
    | evilTitle =>
        { agens                := x
          genus                := .actusHumanus
          obiectumExterius     := evilTitle
          finisOperantis       := .favorPrivatusPersonae
          qualObiecti          := .malum
          qualCircumstantiae   := .malum
          qualFinis            := .malum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := false }

  lexCasusIudicialis := fun c =>
    match c with
    | .statutumContraIusNaturale =>
        { estOrdinatioRationis := petrusViator = paulusViator
          adBonumCommune       := petrusViator = paulusViator
          aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
          promulgatio          := Ω₀.agents.length = 2
          praecipit            := fun x => x = .panisSubstantia }
    | _ =>
        { estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
          adBonumCommune       := Ω₀.agents.length = 2
          aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
          promulgatio          := paulusViator.statusViae = .inVia
          praecipit            := fun x => x = .panisSubstantia }
  modusIniustitiaeOppositus := fun sp =>
    match sp with
    | .iustitiaLegalis => .vitiumGenerale
    | _                => .vitiumSpeciale
  distRatioIniustitiae :=
    { idemRe           := fun _ _ => petrusViator ≠ paulusViator
      differensRatione := fun r1 r2 => r1 ≠ r2 }
  causalitasPrincipiiIniusti := fun p =>
    match p with
    | .exElectioneEtHabitu               => .perSe
    | .exPassioneVelIgnorantiaSineHabitu => .perAccidens
  qualIniusteAgere :=
    { simpliciter  := fun p => p = .exElectioneEtHabitu
      secundumQuid := fun r p =>
        r = .perAccidensSineHabitu ∧ p = .exPassioneVelIgnorantiaSineHabitu }
  patiturIniustumFormaliter := fun a b volens =>
    a ≠ b ∧ isRatCounter a ∧ isRatCounter b ∧ volens = false
  qualPatiVolens :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r tok =>
        r = .perAccidensQuoadNocumentum ∧ tok = ratioPatiVolens }
  gravitasIniustitiae := fun c =>
    match c with
    | .plenitudoActusInMateriaGravi => .peccatumMortale
    | _                             => .peccatumVeniale
  qualIniustitiaMortale :=
    { simpliciter  := fun c => c = .plenitudoActusInMateriaGravi
      secundumQuid := fun r c =>
        (r = .exParvitateMateriae ∧ c = .parvitasMateriae) ∨
        (r = .exImperfectioneActus ∧ c = .imperfectioActusSubreptitii) }

  facultasCondicionisIudicii := fun c =>
    match c with
    | .certitudoPrudentiae => .ratioPractica
    | _                    => .voluntas
  evalStatusIudicii := fun cond =>
    if !cond .auctoritasPublica then .iudiciumUsurpatum
    else if !cond .inclinatioIustitiae then .iudiciumIniquum
    else if !cond .certitudoPrudentiae then .iudiciumTemerarium
    else .iudiciumRectum
  statusExFundamento := fun f =>
    match f with
    | .indiciaCertaEtProbata => .iudiciumRectum
    | _                      => .iudiciumTemerarium
  regulaInDubiis := fun _ => .interpretatioInMelioremPartem
  relatioIurisCasus :=
    { ipsaResIusta := fun c => c ≠ .statutumContraIusNaturale
      ratioIuris   := fun l c => l.adBonumCommune ∧ c ≠ .statutumContraIusNaturale
      species      := fun c =>
        match c with
        | .lexScriptaIustaConcordansCasui => .iusPositivum
        | _                               => .iusNaturale
      estAlteritas := fun _ => petrusViator.personId ≠ paulusViator.personId }
  derivatioCasusLegis := fun c =>
    match c with
    | .lexScriptaIustaConcordansCasui => .determinatio
    | _                               => .conclusioExPrincipiis
  obligatSubditosSententia := fun s => s == .iudiciumRectum

  ordoPartiumIustitiae := fun sp a b =>
    match sp with
    | .iustitiaCommutativa  => a ≠ b ∧ isRatCounter a ∧ isRatCounter b
    | .iustitiaDistributiva => hasAuthCounter a = true ∧ hasAuthCounter b = false
    | .iustitiaLegalis      => isRatCounter a ∧ hasAuthCounter b = true
  mediumSpecieiIustitiae := fun _ => .mediumRei
  proportionalitasSpeciei := fun sp =>
    match sp with
    | .iustitiaCommutativa  => some .arithmetica
    | .iustitiaDistributiva => some .geometrica
    | .iustitiaLegalis      => none
  aequalitasProportionalis := fun m a b c d =>
    match m with
    | .arithmetica => a + d = b + c
    | .geometrica  => a * d = b * c
  materiaProximaSpeciei := fun sp =>
    match sp with
    | .iustitiaCommutativa  => some .commutatioVoluntariaEtInvoluntaria
    | .iustitiaDistributiva => some .distributioBonorumCommunium
    | .iustitiaLegalis      => none
  qualContrapassum :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r sp =>
        r = .quoadAequalitatemReiCommutativae ∧ sp = .iustitiaCommutativa }

  speciesActusRestitutionis := fun _ => .iustitiaCommutativa
  obligatioRestitutionisSalus := fun t x =>
    isRatCounter x ∧ t ≠ .debitumRemissumAVeroDomino
  sufficitVotumRestituendi := fun c => c == .impossibilitasPhysicaCumVoto
  quantumRestituendum := fun m sententia d =>
    match m, sententia with
    | .restitutioMultiplicataPoenalis, true => 2 * d
    | _, _                                  => d
  modusExCasuDamni := fun c =>
    match c with
    | .acceptioReiCumDamno          => some .restitutioSimplex
    | .damnumIniustumSineAcceptione => some .compensatioAequivalens
    | .necAcceptioNecDamnumIniustum => none
  dispositioErgaDominum := fun s =>
    match s with
    | .dominusSinePericuloGravi       => .reddereDirecteVeroDomino
    | .dominusSubPericuloGraviNocendi => .retinereCustodiaeVelPiisUsibus
  ordoCooperationis := fun m x alio =>
    if alio then .nullaObligatioRestituendi
    else match m with
      | .mutus | .nonObstans | .nonManifestans =>
          if hasAuthCounter x then .obligatioSubsidiariaCooperatoris
          else .nullaObligatioRestituendi
      | _ => .obligatioSubsidiariaCooperatoris
  excusatDilationemStatim := fun _ => true
  qualRestitutioImmediata :=
    { simpliciter  := fun t => t ≠ .debitumRemissumAVeroDomino
      secundumQuid := fun r t =>
        r = .inCasuNecessitatisExtremaeVelExcusationis ∧ t ≠ .debitumRemissumAVeroDomino }

  gravitasAcceptionisPersonarum := fun sp c =>
    match sp with
    | .donumPrivatumExLiberalitate | .sacramentumIdoneoVelGratiaGratisData => .nullumPeccatum
    | _ =>
        match c with
        | .condicioPersonalisIrrelevans => .peccatumMortale
        | _                             => .nullumPeccatum
  corrumpitSpeciemIustitiae := fun spB spI =>
    match spB, spI with
    | .sententiaIudicialis, .iustitiaDistributiva => true
    | .sententiaIudicialis, .iustitiaCommutativa  => true
    | .bonumTemporaleCommune, .iustitiaDistributiva => true
    | .officiumEcclesiasticumSpirituale, .iustitiaDistributiva => true
    | .honorExterior, .iustitiaDistributiva => true
    | _, _ => false

  numObiectiones            := canonNumObiectiones
  numSedContra              := canonNumSedContra
  numResponsiones           := canonNumResponsiones
  directeResponsus          := canonDirecteResponsus
  estArticulusNonBijectivus := canonNonBijectivus
  disputatioEdge            := canonDisputatioEdge
  articulusIdMap            := articulusIdOf

/-! ### Objection Mutants (`OBJ-*`, 5 Structural Mutants) -/

/-- `ST II-II, q. 59, a. 1, obj. 1-3`: Collapses particular injustice into general vice and erases `differensRatione` between legal and particular injustice. -/
def OBJ_q59_a1_IniustitiaTantumGenerale {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.modusIniustitiaeOppositus .iustitiaCommutativa = .vitiumGenerale ∧
  ¬ M.distRatioIniustitiae.differensRatione ratioLegalis ratioParticularis

theorem OBJ_q59_a1_IniustitiaTantumGenerale_refuted {U : Type} :
    ∀ (M : II_II_Q59_Q63_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q59_a1_IniustitiaTantumGenerale M := by
  intro M hB ⟨_, hNDiff⟩
  exact hNDiff (thm_II_II_q59_a1 M hB).2.2.2.2.2.1

theorem OBJ_q59_a1_IniustitiaTantumGenerale_counterfeit_sat :
    ∃ (M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi),
      OBJ_q59_a1_IniustitiaTantumGenerale M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      modusIniustitiaeOppositus := fun _ => .vitiumGenerale
      distRatioIniustitiae :=
        { idemRe := fun _ _ => petrusViator ≠ paulusViator
          differensRatione := fun _ _ => petrusViator = paulusViator } }
  have hMut : OBJ_q59_a1_IniustitiaTantumGenerale M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q59_a1_IniustitiaTantumGenerale_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 59, a. 3, obj. 1-3`: Denies *volenti non fit iniuria*, allowing formal suffering of injustice with `volens = true` and `qualPatiVolens.simpliciter`. -/
def OBJ_q59_a3_VolensPatiturIniustum {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.qualPatiVolens.simpliciter ratioPatiVolens ∧
  ∃ a b : U, M.patiturIniustumFormaliter a b true

theorem OBJ_q59_a3_VolensPatiturIniustum_refuted {U : Type} :
    ∀ (M : II_II_Q59_Q63_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q59_a3_VolensPatiturIniustum M := by
  intro M hB ⟨_, a, b, hVol⟩
  exact (thm_II_II_q59_a3 M hB).1 a b hVol

theorem OBJ_q59_a3_VolensPatiturIniustum_counterfeit_sat :
    ∃ (M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi),
      OBJ_q59_a3_VolensPatiturIniustum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      patiturIniustumFormaliter := fun a b _ => a ≠ b ∧ isRatCounter a ∧ isRatCounter b
      qualPatiVolens :=
        { baseCounterState.qualPatiVolens with
          simpliciter := fun tok => tok = ratioPatiVolens } }
  have hMut : OBJ_q59_a3_VolensPatiturIniustum M_counter :=
    ⟨rfl, petrusPubCounter, paulusPrivCounter, by decide, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q59_a3_VolensPatiturIniustum_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 60, a. 3-4, obj. 1-3`: Treats judgment from slight suspicion as `iudiciumRectum` and mandates inward definitive condemnation in doubts. -/
def OBJ_q60_a3_SuspicioRectaEtDubiaInDeterius {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.statusExFundamento .levisSuspicio = .iudiciumRectum ∧
  M.regulaInDubiis .dubiumSineIndiciisMalitiae = .condemnatioDefinitivaExDubio

theorem OBJ_q60_a3_SuspicioRectaEtDubiaInDeterius_refuted {U : Type} :
    ∀ (M : II_II_Q59_Q63_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q60_a3_SuspicioRectaEtDubiaInDeterius M := by
  intro M hB ⟨_, hCond⟩
  exact (thm_II_II_q60_a4 M hB).2.1 hCond

theorem OBJ_q60_a3_SuspicioRectaEtDubiaInDeterius_counterfeit_sat :
    ∃ (M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi),
      OBJ_q60_a3_SuspicioRectaEtDubiaInDeterius M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      statusExFundamento := fun _ => .iudiciumRectum
      regulaInDubiis := fun _ => .condemnatioDefinitivaExDubio }
  have hMut : OBJ_q60_a3_SuspicioRectaEtDubiaInDeterius M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q60_a3_SuspicioRectaEtDubiaInDeterius_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 62, a. 2, obj. 1-4`: Collapses suppositional necessity of restitution into absolute necessity (`necessariumAbsolute`) and denies remission by the true owner. -/
def OBJ_q62_a2_RestitutioNecessariaAbsolute {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  ∃ x : U, M.estPersonaRationalis x ∧
    M.obligatioRestitutionisSalus .debitumRemissumAVeroDomino x ∧
    M.ordoModalis.necessariumAbsolute (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus x)

theorem OBJ_q62_a2_RestitutioNecessariaAbsolute_refuted {U : Type} :
    ∀ (M : II_II_Q59_Q63_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q62_a2_RestitutioNecessariaAbsolute M := by
  intro M hB ⟨x, hRx, _, hAbs⟩
  exact ((thm_II_II_q62_a2 M hB).1 x hRx).2.2.2.2 hAbs

theorem OBJ_q62_a2_RestitutioNecessariaAbsolute_counterfeit_sat :
    ∃ (M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi),
      OBJ_q62_a2_RestitutioNecessariaAbsolute M_counter ∧ ¬ RespondeoBody M_counter := by
  let modalCollapse : OrdoModalis :=
    { necessariumAbsolute       := fun p => p ∧ petrusViator.statusViae = .inVia
      necessariumExSuppositione := fun p => p
      conveniens                := fun p => p
      possibile                 := fun p => p
      abs_impl_supp             := fun _ h => h.1
      supp_impl_poss            := fun _ h => h
      conv_impl_poss            := fun _ h => h }
  let M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      ordoModalis := modalCollapse
      obligatioRestitutionisSalus := fun _ x => isRatCounter x }
  have hMut : OBJ_q62_a2_RestitutioNecessariaAbsolute M_counter :=
    ⟨petrusPubCounter, rfl, rfl, ⟨rfl, rfl⟩⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q62_a2_RestitutioNecessariaAbsolute_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 63, a. 2, obj. 1-4`: Condemns gratuitous sacramental/grace conferral as mortal respect of persons while excusing biased ecclesiastical office appointments. -/
def OBJ_q63_a2_GratiaEtOfficiaInversa {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.gravitasAcceptionisPersonarum .sacramentumIdoneoVelGratiaGratisData .condicioPersonalisIrrelevans = .peccatumMortale ∧
  M.gravitasAcceptionisPersonarum .officiumEcclesiasticumSpirituale .condicioPersonalisIrrelevans = .nullumPeccatum

theorem OBJ_q63_a2_GratiaEtOfficiaInversa_refuted {U : Type} :
    ∀ (M : II_II_Q59_Q63_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q63_a2_GratiaEtOfficiaInversa M := by
  intro M hB ⟨_, hOff⟩
  have h2 := (thm_II_II_q63_a2 M hB).1
  rw [hOff] at h2
  cases h2

theorem OBJ_q63_a2_GratiaEtOfficiaInversa_counterfeit_sat :
    ∃ (M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi),
      OBJ_q63_a2_GratiaEtOfficiaInversa M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      gravitasAcceptionisPersonarum := fun sp _ =>
        match sp with
        | .sacramentumIdoneoVelGratiaGratisData => .peccatumMortale
        | _                                     => .nullumPeccatum }
  have hMut : OBJ_q63_a2_GratiaEtOfficiaInversa M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q63_a2_GratiaEtOfficiaInversa_refuted M_counter hB hMut⟩

/-! ### Historical & Structural Counter-Position Mutants (`MUT-*`, 5 Structural Mutants) -/

/-- Rigid legal positivism (`ST II-II, q. 60, a. 5`): validates statutes contrary to natural right as `estLexVera`, subordinates *epikeia* to `iusPositivum`, and injects a spurious `disputatioEdge` on `(q60_a5, 3, 3)`. -/
def MUT_q60_a5_LegalismStrictLetter {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  estLexVera (M.lexCasusIudicialis .statutumContraIusNaturale) ∧
  M.relatioIurisCasus.species .lexUniversalisDeficiensInCasuEpikeiae = .iusPositivum ∧
  M.disputatioEdge .q60_a5 3 3 = some .refutedPremise

theorem MUT_q60_a5_LegalismStrictLetter_refuted {U : Type} :
    ∀ (M : II_II_Q59_Q63_DeIustitiaState U), RespondeoBody M →
      ¬ MUT_q60_a5_LegalismStrictLetter M := by
  intro M hB ⟨hVera, _, _⟩
  exact (thm_II_II_q60_a5 M hB).2.1 hVera

theorem MUT_q60_a5_LegalismStrictLetter_counterfeit_sat :
    ∃ (M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi),
      MUT_q60_a5_LegalismStrictLetter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      lexCasusIudicialis := fun _ =>
        baseCounterState.lexCasusIudicialis .lexScriptaIustaConcordansCasui
      relatioIurisCasus :=
        { baseCounterState.relatioIurisCasus with
          species := fun _ => .iusPositivum }
      disputatioEdge := fun a r o =>
        if a == .q60_a5 && r == 3 && o == 3 then some .refutedPremise
        else canonDisputatioEdge a r o }
  have hMut : MUT_q60_a5_LegalismStrictLetter M_counter :=
    ⟨⟨rfl, rfl, rfl, rfl⟩, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q60_a5_LegalismStrictLetter_refuted M_counter hB hMut⟩

/-- Egalitarian-commutative collapse (`ST II-II, q. 61, a. 2`) erasing geometric proportionality in distributive justice and assigning `arithmetica` to both species. -/
def MUT_q61_a2_CommutativaEtDistributivaEademProportio {U : Type}
    (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.proportionalitasSpeciei .iustitiaCommutativa =
    M.proportionalitasSpeciei .iustitiaDistributiva ∧
  M.materiaProximaSpeciei .iustitiaCommutativa =
    M.materiaProximaSpeciei .iustitiaDistributiva

theorem MUT_q61_a2_CommutativaEtDistributivaEademProportio_refuted {U : Type} :
    ∀ (M : II_II_Q59_Q63_DeIustitiaState U), RespondeoBody M →
      ¬ MUT_q61_a2_CommutativaEtDistributivaEademProportio M := by
  intro M hB ⟨hSameP, _⟩
  exact (thm_II_II_q61_a2 M hB).2.2.2.1 hSameP

theorem MUT_q61_a2_CommutativaEtDistributivaEademProportio_counterfeit_sat :
    ∃ (M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi),
      MUT_q61_a2_CommutativaEtDistributivaEademProportio M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      proportionalitasSpeciei := fun _ => some .arithmetica
      materiaProximaSpeciei := fun _ => some .commutatioVoluntariaEtInvoluntaria }
  have hMut : MUT_q61_a2_CommutativaEtDistributivaEademProportio M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut,
    fun hB => MUT_q61_a2_CommutativaEtDistributivaEademProportio_refuted M_counter hB hMut⟩

/-- Pythagorean *lex talionis* (`ST II-II, q. 61, a. 4`): asserts `qualContrapassum.simpliciter` across both commutative and distributive justice. -/
def MUT_q61_a4_PythagoreanContrapassum {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.qualContrapassum.simpliciter .iustitiaCommutativa ∧
  M.qualContrapassum.simpliciter .iustitiaDistributiva

theorem MUT_q61_a4_PythagoreanContrapassum_refuted {U : Type} :
    ∀ (M : II_II_Q59_Q63_DeIustitiaState U), RespondeoBody M →
      ¬ MUT_q61_a4_PythagoreanContrapassum M := by
  intro M hB ⟨hSimpC, _⟩
  exact (thm_II_II_q61_a4 M hB).1 hSimpC

theorem MUT_q61_a4_PythagoreanContrapassum_counterfeit_sat :
    ∃ (M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi),
      MUT_q61_a4_PythagoreanContrapassum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      qualContrapassum :=
        { baseCounterState.qualContrapassum with
          simpliciter := fun _ => petrusViator.statusViae = .inVia } }
  have hMut : MUT_q61_a4_PythagoreanContrapassum M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q61_a4_PythagoreanContrapassum_refuted M_counter hB hMut⟩

/-- Distributive-punitive restitution conflation (`ST II-II, q. 62, aa. 1, 3`): assigns restitution to distributive justice and demands multiple restitution (`> d`) even without a judicial sentence (`false`). -/
def MUT_q62_a1_RestitutioDistributivaEtMultiplicataSineSententia {U : Type}
    (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.speciesActusRestitutionis .restitutioSimplex = .iustitiaDistributiva ∧
  M.quantumRestituendum .restitutioMultiplicataPoenalis false 5 > 5

theorem MUT_q62_a1_RestitutioDistributivaEtMultiplicataSineSententia_refuted {U : Type} :
    ∀ (M : II_II_Q59_Q63_DeIustitiaState U), RespondeoBody M →
      ¬ MUT_q62_a1_RestitutioDistributivaEtMultiplicataSineSententia M := by
  intro M hB ⟨hDist, _⟩
  exact (thm_II_II_q62_a1 M hB).2.1 hDist

theorem MUT_q62_a1_RestitutioDistributivaEtMultiplicataSineSententia_counterfeit_sat :
    ∃ (M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi),
      MUT_q62_a1_RestitutioDistributivaEtMultiplicataSineSententia M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      speciesActusRestitutionis := fun _ => .iustitiaDistributiva
      quantumRestituendum := fun _ _ d => 2 * d }
  have hMut : MUT_q62_a1_RestitutioDistributivaEtMultiplicataSineSententia M_counter :=
    ⟨rfl, by decide⟩
  exact ⟨M_counter, hMut,
    fun hB => MUT_q62_a1_RestitutioDistributivaEtMultiplicataSineSententia_refuted M_counter hB hMut⟩

/-- Rigorist bystander liability (`ST II-II, q. 62, a. 7`): binds private bystanders without office (`teneturExOfficioImpedire = false`) for mere silence (`mutus`) and denies discharge *in solidum* when another has made full restitution (`true`). -/
def MUT_q62_a7_OmissioSineOfficioEtNullaLiberatioInSolidum {U : Type}
    (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  ∃ x : U, M.estPersonaRationalis x ∧
    M.teneturExOfficioImpedire x = false ∧
    M.ordoCooperationis .mutus x false = .obligatioSubsidiariaCooperatoris ∧
    M.ordoCooperationis .iussio x true = .obligatioSubsidiariaCooperatoris

theorem MUT_q62_a7_OmissioSineOfficioEtNullaLiberatioInSolidum_refuted {U : Type} :
    ∀ (M : II_II_Q59_Q63_DeIustitiaState U), RespondeoBody M →
      ¬ MUT_q62_a7_OmissioSineOfficioEtNullaLiberatioInSolidum M := by
  intro M hB ⟨x, hRx, hNoOff, hMutus, _⟩
  have hCoop := hB.2.2.2.2.2.1.2.2.2.2.2.2.2.2.2.1 x hRx
  have hNull := (hCoop.2.2.2.2.2.2.2.1 hNoOff).1
  rw [hMutus] at hNull
  cases hNull

theorem MUT_q62_a7_OmissioSineOfficioEtNullaLiberatioInSolidum_counterfeit_sat :
    ∃ (M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi),
      MUT_q62_a7_OmissioSineOfficioEtNullaLiberatioInSolidum M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q59_Q63_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      ordoCooperationis := fun _ _ _ => .obligatioSubsidiariaCooperatoris }
  have hMut : MUT_q62_a7_OmissioSineOfficioEtNullaLiberatioInSolidum M_counter :=
    ⟨paulusPrivCounter, rfl, rfl, rfl, rfl⟩
  exact ⟨M_counter, hMut,
    fun hB => MUT_q62_a7_OmissioSineOfficioEtNullaLiberatioInSolidum_refuted M_counter hB hMut⟩

/-! ### Complete 10-Mutant Suite Summary Theorem -/

/-- Bundles all 10 first-order structural mutant refutations (`5 OBJ-*` + `5 MUT-*`). -/
theorem all_mutants_refuted {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    ¬ OBJ_q59_a1_IniustitiaTantumGenerale M ∧
    ¬ OBJ_q59_a3_VolensPatiturIniustum M ∧
    ¬ OBJ_q60_a3_SuspicioRectaEtDubiaInDeterius M ∧
    ¬ OBJ_q62_a2_RestitutioNecessariaAbsolute M ∧
    ¬ OBJ_q63_a2_GratiaEtOfficiaInversa M ∧
    ¬ MUT_q60_a5_LegalismStrictLetter M ∧
    ¬ MUT_q61_a2_CommutativaEtDistributivaEademProportio M ∧
    ¬ MUT_q61_a4_PythagoreanContrapassum M ∧
    ¬ MUT_q62_a1_RestitutioDistributivaEtMultiplicataSineSententia M ∧
    ¬ MUT_q62_a7_OmissioSineOfficioEtNullaLiberatioInSolidum M :=
  ⟨OBJ_q59_a1_IniustitiaTantumGenerale_refuted M hB,
   OBJ_q59_a3_VolensPatiturIniustum_refuted M hB,
   OBJ_q60_a3_SuspicioRectaEtDubiaInDeterius_refuted M hB,
   OBJ_q62_a2_RestitutioNecessariaAbsolute_refuted M hB,
   OBJ_q63_a2_GratiaEtOfficiaInversa_refuted M hB,
   MUT_q60_a5_LegalismStrictLetter_refuted M hB,
   MUT_q61_a2_CommutativaEtDistributivaEademProportio_refuted M hB,
   MUT_q61_a4_PythagoreanContrapassum_refuted M hB,
   MUT_q62_a1_RestitutioDistributivaEtMultiplicataSineSententia_refuted M hB,
   MUT_q62_a7_OmissioSineOfficioEtNullaLiberatioInSolidum_refuted M hB⟩

end FormalSumma.Mutants.II_II_Q59_Q63_DeIustitiaMutants
