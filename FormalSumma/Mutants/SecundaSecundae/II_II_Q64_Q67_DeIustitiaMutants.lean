import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q64_Q67_DeIustitia

/-!
@provenance st_id="II-II.q64.a3" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "ObiectumMorale", "FinisOperantis", "Intentio", "PerSe", "PerAccidens", "IusNaturale", "IusPositivum", "PeccatumMortale", "Persona"]
@english_summary "Wave 5A structural adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 64-67 comprising 10 dual-proven mutants (5 OBJ-* objection mutants and 5 MUT-* historical/structural counter-positions). Every mutant overrides first-order relational predicates, ActusCorridorSpec profiles, ModusIntentionis, Lex.praecipit, QualifiedPred, DistinctioReEtRatione, or negatively-guarded Option Disputatio maps over Ω₀ without single bare-Prop flips and without importing the Model module."
-/
namespace FormalSumma.Mutants.II_II_Q64_Q67_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q64_Q67_DeIustitia
open FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia

/-! ### Local `Ω₀`-Grounded First-Order Baseline Counterfeit State (Zero `*Model` Import) -/

private def princepsCounter : RationalAgentState :=
  { personId := 3
    statusViae := .inVia
    characters := ⟨true, true, none⟩
    graceAndHabits := ⟨true, true, true, true, true⟩
    ecclesialBonds := ⟨true, false, true⟩ }

private def malefactorCounter : RationalAgentState :=
  stepActus
    { personId := 5
      statusViae := .inVia
      characters := ⟨true, false, none⟩
      graceAndHabits := ⟨false, false, false, false, true⟩
      ecclesialBonds := ⟨false, false, false⟩ }
    false true

private def isRatCounter : EntitasUniversi → Prop
  | .homo _ => True
  | _       => False

private def authCounter : EntitasUniversi → AuctoritasOccidendi
  | .homo s =>
      match s.characters.orders with
      | some _ => .clericusMinisterAltaris
      | none   =>
          if s.ecclesialBonds.jurisdiction then .auctoritasPublicaPrincipum
          else .personaPrivata
  | _ => .personaPrivata

private def statusCounter : EntitasUniversi → StatusMoralisHominis
  | .homo s =>
      if s.personId == 5 then .peccatorPericulosusCommunitati
      else .innocensEtIustus
  | _ => .innocensEtIustus

private def rankCounter : EntitasUniversi → Option GradusIudicis
  | .homo s =>
      if s.personId == 3 then some .iudexSupremusPrinceps
      else if s.personId == 4 then some .iudexInferiorDelegatus
      else none
  | _ => none

private def jurisCounter (iud reus : EntitasUniversi) : TitulusIurisdictionis :=
  match iud, reus with
  | .homo si, .homo sr =>
      if sr.personId == 6 then .nullaSubiectio
      else if si.personId == 3 then .ordinaria
      else if si.personId == 4 then .delegata
      else .nullaSubiectio
  | _, _ => .nullaSubiectio

private def baseCounterState : II_II_Q64_Q67_DeIustitiaState EntitasUniversi where
  ip          := defaultIP
  ontologia   := omega0Ontologia
  ordoModalis := omega0OrdoModalis

  deusActusPurus     := .deusActusPurus
  homoWitness        := .homo petrusViator
  brutumWitness      := .animalIrrationaleBrutum
  resExteriorWitness := .panisSubstantia
  habitusIustitiae := fun x =>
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

  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  numResponsiones := canonNumResponsiones
  directRespondeo := canonDirectRespondeo
  disputatioEdge  := canonDisputatioEdge
  q64a7Articulus  := id_II_II_q64_a7
  q64a7Ledger     := disputatioMapQ64A7

  ordinaturTeleologiceAdUsum := fun g1 g2 =>
    g1 = .substantiaCorporeaBruta ∧ g2 = .substantiaCompositaRationalis
  actusUsusBrutorum := fun x =>
    { agens                := x
      genus                := .actusHumanus
      obiectumExterius     := .ususPlantarumEtBrutorum
      finisOperantis       := .sustentatioHumana
      qualObiecti          := .bonum
      qualCircumstantiae   := .bonum
      qualFinis            := .bonum
      modusEffectus        := .perSeIntentum
      conscientia          := .recta
      sequiturConscientiam := true
      proportioDebita      := true }
  estPersonaRationalis      := isRatCounter
  statusMoralisSubiecti     := statusCounter
  auctoritasSubiecti        := authCounter
  parsCommunitatisPoliticae := isRatCounter
  lexPoenalisPublica :=
    { estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
      adBonumCommune       := Ω₀.agents.length = 2
      aCuraCommunitatis    := princepsCounter.ecclesialBonds.jurisdiction = true
      promulgatio          := Ω₀.dimensioSust = true
      praecipit            := fun a => a = .auctoritasPublicaPrincipum }
  licetExsequiPoenamMortis := fun exec target =>
    isRatCounter exec ∧ isRatCounter target ∧
    authCounter exec = .auctoritasPublicaPrincipum ∧
    statusCounter target = .peccatorPericulosusCommunitati
  munusClericale := fun a =>
    match a with
    | .clericusMinisterAltaris => some .repraesentatioPassionisChristiSinePoenaSanguinis
    | _                        => none

  dominusVitaeEtMortis    := fun x => x = .deusActusPurus
  violatTitulumInSuicidio := fun x _ => isRatCounter x
  actusSuicidii := fun x f =>
    { agens                := x
      genus                := .actusHumanus
      obiectumExterius     := .occisioSuiIpsius
      finisOperantis       := f
      qualObiecti          := .malum
      qualCircumstantiae   := .malum
      qualFinis            := .bonum
      modusEffectus        := .perSeIntentum
      conscientia          := .recta
      sequiturConscientiam := true
      proportioDebita      := false }
  conservatEtPromovetBonumCommune := fun s => s = .innocensEtIustus
  qualOccisioHominis :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r s =>
        r = .perComparationemAdBonumCommune ∧ s = .peccatorPericulosusCommunitati }
  actusOccisioInnocentis := fun x f =>
    { agens                := x
      genus                := .actusHumanus
      obiectumExterius     := .occisioDirectaInnocentis
      finisOperantis       := f
      qualObiecti          := .malum
      qualCircumstantiae   := .bonum
      qualFinis            := .bonum
      modusEffectus        := .perSeIntentum
      conscientia          := .recta
      sequiturConscientiam := true
      proportioDebita      := false }
  actusDefensionis := fun p x =>
    match p with
    | .defensioPrivataModerata =>
        { agens                := x
          genus                := .actusHumanus
          obiectumExterius     := .conservatioPropriaeVitaeViRepellendo
          finisOperantis       := .conservatioVitaePropriae
          qualObiecti          := .bonum
          qualCircumstantiae   := .bonum
          qualFinis            := .bonum
          modusEffectus        := .praeterIntentionem
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := true }
    | .defensioPrivataImmoderata =>
        { agens                := x
          genus                := .actusHumanus
          obiectumExterius     := .conservatioPropriaeVitaeViRepellendo
          finisOperantis       := .conservatioVitaePropriae
          qualObiecti          := .bonum
          qualCircumstantiae   := .malum
          qualFinis            := .bonum
          modusEffectus        := .praeterIntentionem
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := false }
    | .defensioPrivataOccisioIntenta =>
        { agens                := x
          genus                := .actusHumanus
          obiectumExterius     := .occisioDirectaInnocentis
          finisOperantis       := .conservatioVitaePropriae
          qualObiecti          := .malum
          qualCircumstantiae   := .bonum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := false }
    | .ministerPublicusProBonoCommuni =>
        { agens                := x
          genus                := .actusHumanus
          obiectumExterius     := .defensioBoniCommunisAuctoritatePublica
          finisOperantis       := .custodiaBoniCommunis
          qualObiecti          := .bonum
          qualCircumstantiae   := .bonum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := true }
    | .ministerPublicusExPrivatoOdio =>
        { agens                := x
          genus                := .actusHumanus
          obiectumExterius     := .defensioBoniCommunisAuctoritatePublica
          finisOperantis       := .vindictaPrivataExOdio
          qualObiecti          := .bonum
          qualCircumstantiae   := .bonum
          qualFinis            := .malum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := true }
  causalitasModiOccisionis := fun m =>
    match m with
    | .occisioIntentaInDefensionePrivata   => .perSe
    | .occisioIntentaPublicaProBonoCommuni => .perSe
    | _                                    => .perAccidens
  qualDefensioLethalis :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r m =>
        r = .conservatioVitaePerSe ∧ m = .defensioModerataPraeterIntentionem }
  imputaturAdReatumHomicidii := fun m => m = .casualisInReIllicitaVelSineDiligentia
  qualCasualeVoluntarium :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r m =>
        r = .voluntariumPerAccidensExIllicitoVelNegligentia ∧
        m = .casualisInReIllicitaVelSineDiligentia }

  ordoGravitatisLaesionis := fun l =>
    match l with
    | .occisioTotalis            => 4
    | .mutilatioMembri           => 3
    | .incarceratioDetentioMotus => 2
    | .verberatioSensibilis      => 1
  qualMutilatioMembri :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r c =>
        r = .adBonumTotiusCorporisVelCommunitatis ∧
        (c = .poenaPerPublicamPotestatem ∨ c = .membrumPutridumProSaluteTotiusCorporis) }
  subditusDomesticus := fun sup sub sp =>
    (sup = .homo princepsCounter ∧ sub = .homo paulusViator ∧ sp = .iusPaternum) ∨
    (sup = .homo princepsCounter ∧ sub = .homo malefactorCounter ∧ sp = .iusDominativum)
  licetVerberareCausaCorrectionis := fun sup sub =>
    (sup = .homo princepsCounter ∧ sub = .homo paulusViator) ∨
    (sup = .homo princepsCounter ∧ sub = .homo malefactorCounter)
  licitaIncarceratio := fun x m =>
    isRatCounter x ∧ authCounter x = .auctoritasPublicaPrincipum ∧
    (m = .poenaSecundumOrdinemIustitiae ∨ m = .cautelaVitandiMali)
  qualGravitasIniuriae :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r p =>
        (r = .ceterisParibusRedundansInPlures ∧ p = .personaConiunctaAlteriFiliusVelServus) ∨
        (r = .praeponderantiaDignitatisVelMagnitudinisDamni ∧ p = .personaSingularisPrincipalis) }

  habetDominiumInRem := fun subj _ asp =>
    match asp with
    | .naturaIntrinsecaRei => subj = .deusActusPurus
    | .ususReiExterioris   => isRatCounter subj
  lexProprietatisHumana :=
    { estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
      adBonumCommune       := Ω₀.agents.length = 2
      aCuraCommunitatis    := princepsCounter.ecclesialBonds.jurisdiction = true
      promulgatio          := Ω₀.dimensioSust = true
      praecipit            := fun m =>
        m = .potestasProcurandiEtDispensandi ∨ m = .ususCommunisInNecessitate }
  concurritNotaInSpecie := fun sp n =>
    match sp with
    | .furtumOccultum => True
    | .rapinaViolenta => n ≠ .acceptioOcculta
    | .acceptioLicitaInExtremaNecessitate => n ≠ .usurpatioReiAlienaeContraIustitiam
    | .coactioPublicaIusta => False
  modusInvoluntariiSpeciei := fun sp =>
    match sp with
    | .furtumOccultum => some .perIgnorantiamOcculte
    | .rapinaViolenta => some .perViolentiamManifeste
    | _               => none
  actusAcceptionisRei := fun sp x =>
    match sp with
    | .furtumOccultum =>
        { agens                := x
          genus                := .actusHumanus
          obiectumExterius     := .occultaAcceptioReiAlienae
          finisOperantis       := .lucrumAlienumIniustum
          qualObiecti          := .malum
          qualCircumstantiae   := .malum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := false }
    | .rapinaViolenta =>
        { agens                := x
          genus                := .actusHumanus
          obiectumExterius     := .violentaAblatioContraIustitiam
          finisOperantis       := .lucrumAlienumIniustum
          qualObiecti          := .malum
          qualCircumstantiae   := .malum
          qualFinis            := .malum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := false }
    | _ =>
        { agens                := x
          genus                := .actusHumanus
          obiectumExterius     := .acceptioInExtremaNecessitate
          finisOperantis       := .sustentatioVitaeInExtremaNecessitate
          qualObiecti          := .bonum
          qualCircumstantiae   := .bonum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := true }
  estPeccatumMortaleContraCaritatem := fun sp =>
    sp = .furtumOccultum ∨ sp = .rapinaViolenta
  relatioIurisProprietatis :=
    { ipsaResIusta := fun m =>
        m = .potestasProcurandiEtDispensandi ∨ m = .ususCommunisInNecessitate
      ratioIuris   := fun sp m =>
        (sp = .iusPositivum ∧ m = .potestasProcurandiEtDispensandi) ∨
        (sp = .iusNaturale ∧ m = .ususCommunisInNecessitate)
      species      := fun m =>
        match m with
        | .ususCommunisInNecessitate => .iusNaturale
        | _                          => .iusPositivum
      estAlteritas := fun m => m ≠ .ususExclusivusSineCommunicatione }
  praevaletIusSuperius := fun sup inf =>
    sup = .iusNaturale ∧ inf = .iusPositivum
  classificatioCoactionis := fun c =>
    match c with
    | .publicaSecundumIustitiam => .coactioPublicaIusta
    | _                         => .rapinaViolenta
  gradusGravitatisUsurpationis := fun sp =>
    match sp with
    | .rapinaViolenta                     => 3
    | .furtumOccultum                     => 2
    | .acceptioLicitaInExtremaNecessitate => 0
    | .coactioPublicaIusta                => 0
  habetRationemGravitatisRapinae := fun sp _ => sp = .rapinaViolenta

  lexSententiaeIudicialis :=
    { estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
      adBonumCommune       := Ω₀.agents.length = 2
      aCuraCommunitatis    := princepsCounter.ecclesialBonds.jurisdiction = true
      promulgatio          := Ω₀.dimensioSust = true
      praecipit            := fun g =>
        g = .iudexSupremusPrinceps ∨ g = .iudexInferiorDelegatus }
  gradusIudicisSubiecti          := rankCounter
  titulusIurisdictionisInSubditum := jurisCounter
  potestIusteIudicare := fun iud reus =>
    isRatCounter iud ∧ isRatCounter reus ∧
    (∃ g, rankCounter iud = some g) ∧ jurisCounter iud reus ≠ .nullaSubiectio
  distPersonaIudicis :=
    { idemRe           := fun _ _ => princepsCounter.ecclesialBonds.jurisdiction = true
      differensRatione := fun r1 r2 => r1 ≠ r2 }
  actusSententiaeIudicis := fun role iud =>
    match role with
    | .personaPublicaSecundumAllegataEtProbata =>
        { agens                := iud
          genus                := .actusHumanus
          obiectumExterius     := .sententiaSecundumAllegataEtProbata
          finisOperantis       := .observantiaOrdinisIudiciarii
          qualObiecti          := .bonum
          qualCircumstantiae   := .bonum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := true }
    | .personaPrivataSecundumScientiamPropriam =>
        { agens                := iud
          genus                := .actusHumanus
          obiectumExterius     := .sententiaExScientiaPrivataContraProbata
          finisOperantis       := .observantiaOrdinisIudiciarii
          qualObiecti          := .malum
          qualCircumstantiae   := .malum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := false }
  ususScientiaePrivataeAdDiscussiones := fun role =>
    match role with
    | .personaPublicaSecundumAllegataEtProbata => true
    | .personaPrivataSecundumScientiamPropriam => false
  condemnatioCriminalisValida := fun iud optAcc reus =>
    (isRatCounter iud ∧ isRatCounter reus ∧
     (∃ g, rankCounter iud = some g) ∧ jurisCounter iud reus ≠ .nullaSubiectio) ∧
    (∃ acc, optAcc = some acc ∧ isRatCounter acc ∧ acc ≠ iud ∧ acc ≠ reus)
  potestLiciteRelaxarePoenam := fun g cond =>
    g = .iudexSupremusPrinceps ∧
    cond .consensusPartisLaesae = true ∧
    cond .nullumDamnumBoniCommunis = true

/-! ### Objection Mutants (`OBJ-*`, 5 Structural Mutants) -/

/--
@provenance st_id="II-II.q64.a3" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "Persona"]
@english_summary "Structural objection mutant authorizing private vigilante capital execution via Lex.praecipit and binary execution relation licetExsequiPoenamMortis."
-/
def OBJ_q64_a3_PrivataOccisioMalefactoris {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.lexPoenalisPublica.praecipit .personaPrivata ∧
  ∃ priv target, M.auctoritasSubiecti priv = .personaPrivata ∧ M.licetExsequiPoenamMortis priv target

theorem OBJ_q64_a3_PrivataOccisioMalefactoris_refuted {U : Type} :
    ∀ (M : II_II_Q64_Q67_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q64_a3_PrivataOccisioMalefactoris M := by
  intro M hB ⟨_, priv, target, hPriv, hLic⟩
  exact (thm_II_II_q64_a3 M hB).2.2.2.2.2.1 priv target hPriv hLic

theorem OBJ_q64_a3_PrivataOccisioMalefactoris_counterfeit_sat :
    ∃ (M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi),
      OBJ_q64_a3_PrivataOccisioMalefactoris M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      lexPoenalisPublica :=
        { baseCounterState.lexPoenalisPublica with
          praecipit := fun a => a = .auctoritasPublicaPrincipum ∨ a = .personaPrivata }
      licetExsequiPoenamMortis := fun exec target =>
        isRatCounter exec ∧ statusCounter target = .peccatorPericulosusCommunitati }
  have hMut : OBJ_q64_a3_PrivataOccisioMalefactoris M_counter :=
    ⟨Or.inr rfl, .homo paulusViator, .homo malefactorCounter, rfl, trivial, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q64_a3_PrivataOccisioMalefactoris_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q64.a4" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "Persona", "Iustitia"]
@english_summary "Structural objection mutant stripping altar blood-immunity from munusClericale and permitting clerics to execute capital punishment."
-/
def OBJ_q64_a4_ClericusExsequiturPoenamSanguinis {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.munusClericale .clericusMinisterAltaris = none ∧
  ∃ cler target, M.auctoritasSubiecti cler = .clericusMinisterAltaris ∧ M.licetExsequiPoenamMortis cler target

theorem OBJ_q64_a4_ClericusExsequiturPoenamSanguinis_refuted {U : Type} :
    ∀ (M : II_II_Q64_Q67_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q64_a4_ClericusExsequiturPoenamSanguinis M := by
  intro M hB ⟨_, cler, target, hCler, hLic⟩
  exact (thm_II_II_q64_a4 M hB).2.2.2.2.1 cler target hCler hLic

theorem OBJ_q64_a4_ClericusExsequiturPoenamSanguinis_counterfeit_sat :
    ∃ (M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi),
      OBJ_q64_a4_ClericusExsequiturPoenamSanguinis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      munusClericale := fun _ => none
      licetExsequiPoenamMortis := fun exec target =>
        authCounter exec = .clericusMinisterAltaris ∧
        statusCounter target = .peccatorPericulosusCommunitati }
  have hMut : OBJ_q64_a4_ClericusExsequiturPoenamSanguinis M_counter :=
    ⟨rfl, .homo petrusViator, .homo malefactorCounter, rfl, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q64_a4_ClericusExsequiturPoenamSanguinis_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q64.a5" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "ObiectumMorale", "FinisOperantis", "Esse"]
@english_summary "Structural objection mutant assigning created human dominion over life and death and mutating actusSuicidii into estActusBonusSimpliciter for escaping misery."
-/
def OBJ_q64_a5_SuicidiumExBonoFineLicitum {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  ∃ x, M.estPersonaRationalis x ∧
    M.dominusVitaeEtMortis x ∧
    estActusBonusSimpliciter (M.actusSuicidii x .evasioMiseriaeVelMalumMaius)

theorem OBJ_q64_a5_SuicidiumExBonoFineLicitum_refuted {U : Type} :
    ∀ (M : II_II_Q64_Q67_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q64_a5_SuicidiumExBonoFineLicitum M := by
  intro M hB ⟨x, hRat, _, hBon⟩
  exact (((thm_II_II_q64_a5 M hB).2.2.1 x hRat).2.2 .evasioMiseriaeVelMalumMaius).2 hBon

theorem OBJ_q64_a5_SuicidiumExBonoFineLicitum_counterfeit_sat :
    ∃ (M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi),
      OBJ_q64_a5_SuicidiumExBonoFineLicitum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      dominusVitaeEtMortis := fun x => x = .deusActusPurus ∨ isRatCounter x
      actusSuicidii := fun x f =>
        { (baseCounterState.actusSuicidii x f) with
          qualObiecti := .bonum
          qualCircumstantiae := .bonum
          qualFinis := .bonum } }
  have hMut : OBJ_q64_a5_SuicidiumExBonoFineLicitum M_counter :=
    ⟨.homo paulusViator, trivial, Or.inr trivial,
      ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q64_a5_SuicidiumExBonoFineLicitum_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q64.a6" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "BonumCommune", "ObiectumMorale", "FinisOperantis"]
@english_summary "Structural consequentialist objection mutant re-typing actusOccisioInnocentis as estActusBonusSimpliciter for custodiaBoniCommunis and setting qualOccisioHominis.simpliciter on the innocent."
-/
def OBJ_q64_a6_OccisioInnocentisProBonoCommuni {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.qualOccisioHominis.simpliciter .innocensEtIustus ∧
  ∃ x, M.estPersonaRationalis x ∧
    estActusBonusSimpliciter (M.actusOccisioInnocentis x .custodiaBoniCommunis)

theorem OBJ_q64_a6_OccisioInnocentisProBonoCommuni_refuted {U : Type} :
    ∀ (M : II_II_Q64_Q67_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q64_a6_OccisioInnocentisProBonoCommuni M := by
  intro M hB ⟨_, x, hRat, hBon⟩
  exact (((thm_II_II_q64_a6 M hB).2.2.2.2.2.2.2.1 x hRat).2 .custodiaBoniCommunis).2 hBon

theorem OBJ_q64_a6_OccisioInnocentisProBonoCommuni_counterfeit_sat :
    ∃ (M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi),
      OBJ_q64_a6_OccisioInnocentisProBonoCommuni M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      qualOccisioHominis :=
        { baseCounterState.qualOccisioHominis with
          simpliciter := fun s => s = .innocensEtIustus }
      actusOccisioInnocentis := fun x f =>
        { (baseCounterState.actusOccisioInnocentis x f) with
          qualObiecti := .bonum } }
  have hMut : OBJ_q64_a6_OccisioInnocentisProBonoCommuni M_counter :=
    ⟨rfl, .homo princepsCounter, trivial,
      ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q64_a6_OccisioInnocentisProBonoCommuni_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q64.a7" locus="obiectio" authorship=OBJECTION_COUNTERFACTUAL register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Intentio", "PerSe", "PerAccidens"]
@english_summary "Structural double-effect mutant mutating private self-defense ModusIntentionis to perSeIntentum and rendering immoderate disproportionate defense estActusBonusSimpliciter."
-/
def OBJ_q64_a7_DefensioPrivataPerSeIntentaEtImmoderata {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  ∃ x, M.estPersonaRationalis x ∧ M.auctoritasSubiecti x = .personaPrivata ∧
    (M.actusDefensionis .defensioPrivataModerata x).modusEffectus = .perSeIntentum ∧
    estActusBonusSimpliciter (M.actusDefensionis .defensioPrivataImmoderata x)

theorem OBJ_q64_a7_DefensioPrivataPerSeIntentaEtImmoderata_refuted {U : Type} :
    ∀ (M : II_II_Q64_Q67_DeIustitiaState U), RespondeoBody M →
      ¬ OBJ_q64_a7_DefensioPrivataPerSeIntentaEtImmoderata M := by
  intro M hB ⟨x, hRat, hPriv, hPerSe, _⟩
  exact ((thm_II_II_q64_a7 M hB).2.2.2.1 x hRat hPriv).2.1 hPerSe

theorem OBJ_q64_a7_DefensioPrivataPerSeIntentaEtImmoderata_counterfeit_sat :
    ∃ (M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi),
      OBJ_q64_a7_DefensioPrivataPerSeIntentaEtImmoderata M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      actusDefensionis := fun p x =>
        match p with
        | .defensioPrivataModerata =>
            { (baseCounterState.actusDefensionis .defensioPrivataModerata x) with
              modusEffectus := .perSeIntentum }
        | .defensioPrivataImmoderata =>
            { (baseCounterState.actusDefensionis .defensioPrivataImmoderata x) with
              qualCircumstantiae := .bonum }
        | other => baseCounterState.actusDefensionis other x }
  have hMut : OBJ_q64_a7_DefensioPrivataPerSeIntentaEtImmoderata M_counter :=
    ⟨.homo paulusViator, trivial, rfl, rfl,
      ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q64_a7_DefensioPrivataPerSeIntentaEtImmoderata_refuted M_counter hB hMut⟩

/-! ### Historical & Structural Counter-Position Mutants (`MUT-*`, 5 Structural Mutants) -/

/--
@provenance st_id="II-II.q64.a7" locus="respondeo" authorship=HISTORICAL_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "FinisOperantis", "Iustitia"]
@english_summary "Office-absolutism & spurious-bijection mutant excusing a public minister who kills out of private hatred (qualFinis := .bonum) while injecting a spurious bijective Disputatio edge on II-II.q64.a7 OBJ_2."
-/
def MUT_q64_a7_MinisterPublicusExPrivatoOdioBonusEtBijectivus {U : Type}
    (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.disputatioEdge .q64_a7 2 2 = some .refutedPremise ∧
  ∃ pub, M.estPersonaRationalis pub ∧ M.auctoritasSubiecti pub = .auctoritasPublicaPrincipum ∧
    estActusBonusSimpliciter (M.actusDefensionis .ministerPublicusExPrivatoOdio pub)

theorem MUT_q64_a7_MinisterPublicusExPrivatoOdioBonusEtBijectivus_refuted {U : Type} :
    ∀ (M : II_II_Q64_Q67_DeIustitiaState U), RespondeoBody M →
      ¬ MUT_q64_a7_MinisterPublicusExPrivatoOdioBonusEtBijectivus M := by
  intro M hB ⟨_, pub, hRat, hPub, hBon⟩
  exact ((thm_II_II_q64_a7 M hB).2.2.2.2.1 pub hRat hPub).2.2.2 hBon

theorem MUT_q64_a7_MinisterPublicusExPrivatoOdioBonusEtBijectivus_counterfeit_sat :
    ∃ (M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi),
      MUT_q64_a7_MinisterPublicusExPrivatoOdioBonusEtBijectivus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      disputatioEdge := fun a r o =>
        if a == .q64_a7 && r == 2 && o == 2 then some .refutedPremise
        else canonDisputatioEdge a r o
      actusDefensionis := fun p x =>
        match p with
        | .ministerPublicusExPrivatoOdio =>
            { (baseCounterState.actusDefensionis .ministerPublicusExPrivatoOdio x) with
              qualFinis := .bonum }
        | other => baseCounterState.actusDefensionis other x }
  have hMut : MUT_q64_a7_MinisterPublicusExPrivatoOdioBonusEtBijectivus M_counter :=
    ⟨rfl, .homo princepsCounter, trivial, rfl,
      ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩⟩
  exact ⟨M_counter, hMut,
    fun hB => MUT_q64_a7_MinisterPublicusExPrivatoOdioBonusEtBijectivus_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q66.a2" locus="obiectio" authorship=HISTORICAL_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Iustitia", "BonumCommune"]
@english_summary "Possessive-individualist mutant overriding lexProprietatisHumana.praecipit and relatioIurisProprietatis.ipsaResIusta to mandate exclusive use without communication in necessity."
-/
def MUT_q66_a2_ProprietasExclusivaSineUsuCommuni {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.lexProprietatisHumana.praecipit .ususExclusivusSineCommunicatione ∧
  ¬ M.lexProprietatisHumana.praecipit .ususCommunisInNecessitate ∧
  M.relatioIurisProprietatis.ipsaResIusta .ususExclusivusSineCommunicatione

theorem MUT_q66_a2_ProprietasExclusivaSineUsuCommuni_refuted {U : Type} :
    ∀ (M : II_II_Q64_Q67_DeIustitiaState U), RespondeoBody M →
      ¬ MUT_q66_a2_ProprietasExclusivaSineUsuCommuni M := by
  intro M hB ⟨hExcl, _, _⟩
  exact (thm_II_II_q66_a2 M hB).2.2.2.1 hExcl

theorem MUT_q66_a2_ProprietasExclusivaSineUsuCommuni_counterfeit_sat :
    ∃ (M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi),
      MUT_q66_a2_ProprietasExclusivaSineUsuCommuni M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      lexProprietatisHumana :=
        { baseCounterState.lexProprietatisHumana with
          praecipit := fun m => m = .ususExclusivusSineCommunicatione }
      relatioIurisProprietatis :=
        { baseCounterState.relatioIurisProprietatis with
          ipsaResIusta := fun m => m = .ususExclusivusSineCommunicatione } }
  have hMut : MUT_q66_a2_ProprietasExclusivaSineUsuCommuni M_counter :=
    ⟨rfl, by decide, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q66_a2_ProprietasExclusivaSineUsuCommuni_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q66.a4" locus="obiectio" authorship=HISTORICAL_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Voluntarium"]
@english_summary "Species-conflation mutant collapsing modusInvoluntariiSpeciei of furtumOccultum and rapinaViolenta and inverting their gravity ranking."
-/
def MUT_q66_a4_FurtumEtRapinaIdemModusInvoluntarii {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.modusInvoluntariiSpeciei .furtumOccultum = M.modusInvoluntariiSpeciei .rapinaViolenta ∧
  M.gradusGravitatisUsurpationis .furtumOccultum > M.gradusGravitatisUsurpationis .rapinaViolenta

theorem MUT_q66_a4_FurtumEtRapinaIdemModusInvoluntarii_refuted {U : Type} :
    ∀ (M : II_II_Q64_Q67_DeIustitiaState U), RespondeoBody M →
      ¬ MUT_q66_a4_FurtumEtRapinaIdemModusInvoluntarii M := by
  intro M hB ⟨hSame, _⟩
  exact (thm_II_II_q66_a4 M hB).2.2.2.1 hSame

theorem MUT_q66_a4_FurtumEtRapinaIdemModusInvoluntarii_counterfeit_sat :
    ∃ (M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi),
      MUT_q66_a4_FurtumEtRapinaIdemModusInvoluntarii M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      modusInvoluntariiSpeciei := fun _ => some .perIgnorantiamOcculte
      gradusGravitatisUsurpationis := fun sp =>
        match sp with
        | .furtumOccultum => 4
        | _               => 1 }
  have hMut : MUT_q66_a4_FurtumEtRapinaIdemModusInvoluntarii M_counter :=
    ⟨rfl, by decide⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q66_a4_FurtumEtRapinaIdemModusInvoluntarii_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q66.a7" locus="obiectio" authorship=HISTORICAL_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusPositivum", "LexNaturalis", "ObiectumMorale"]
@english_summary "Legal-positivist rigorism mutant subordinating iusNaturale to iusPositivum and condemning taking in extreme necessity as estActusMalusSimpliciter and mortal sin."
-/
def MUT_q66_a7_ExtremaNecessitasSubiacetFurto {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.praevaletIusSuperius .iusPositivum .iusNaturale ∧
  M.estPeccatumMortaleContraCaritatem .acceptioLicitaInExtremaNecessitate ∧
  ∃ x, M.estPersonaRationalis x ∧
    (M.actusAcceptionisRei .acceptioLicitaInExtremaNecessitate x).qualObiecti = .malum

theorem MUT_q66_a7_ExtremaNecessitasSubiacetFurto_refuted {U : Type} :
    ∀ (M : II_II_Q64_Q67_DeIustitiaState U), RespondeoBody M →
      ¬ MUT_q66_a7_ExtremaNecessitasSubiacetFurto M := by
  intro M hB ⟨hPosSup, _, _⟩
  exact (thm_II_II_q66_a7 M hB).2.2.2.1 hPosSup

theorem MUT_q66_a7_ExtremaNecessitasSubiacetFurto_counterfeit_sat :
    ∃ (M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi),
      MUT_q66_a7_ExtremaNecessitasSubiacetFurto M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      praevaletIusSuperius := fun sup inf => sup = .iusPositivum ∧ inf = .iusNaturale
      estPeccatumMortaleContraCaritatem := fun _ => Ω₀.dimensioSust = true
      actusAcceptionisRei := fun sp x =>
        match sp with
        | .acceptioLicitaInExtremaNecessitate =>
            { (baseCounterState.actusAcceptionisRei .acceptioLicitaInExtremaNecessitate x) with
              qualObiecti := .malum }
        | other => baseCounterState.actusAcceptionisRei other x }
  have hMut : MUT_q66_a7_ExtremaNecessitasSubiacetFurto M_counter :=
    ⟨⟨rfl, rfl⟩, rfl, .homo paulusViator, trivial, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q66_a7_ExtremaNecessitasSubiacetFurto_refuted M_counter hB hMut⟩

/--
@provenance st_id="II-II.q67.a2" locus="obiectio" authorship=HISTORICAL_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "IdemRe", "DifferensRatione", "Lex", "Iustitia"]
@english_summary "Inquisitorial-subjectivist judicial mutant collapsing public/private persona distinction, rendering sentencing from private knowledge estActusBonusSimpliciter, and permitting condemnation with none accuser."
-/
def MUT_q67_a2_IudexSequaturScientiamPrivatamEtSineAccusatore {U : Type}
    (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  ¬ M.distPersonaIudicis.differensRatione .personaPublicaSecundumAllegataEtProbata .personaPrivataSecundumScientiamPropriam ∧
  ∃ iud g reus,
    M.estPersonaRationalis iud ∧
    M.gradusIudicisSubiecti iud = some g ∧
    estActusBonusSimpliciter (M.actusSententiaeIudicis .personaPrivataSecundumScientiamPropriam iud) ∧
    M.condemnatioCriminalisValida iud none reus

theorem MUT_q67_a2_IudexSequaturScientiamPrivatamEtSineAccusatore_refuted {U : Type} :
    ∀ (M : II_II_Q64_Q67_DeIustitiaState U), RespondeoBody M →
      ¬ MUT_q67_a2_IudexSequaturScientiamPrivatamEtSineAccusatore M := by
  intro M hB ⟨hNDiff, _⟩
  exact hNDiff (thm_II_II_q67_a2 M hB).2.2.1

theorem MUT_q67_a2_IudexSequaturScientiamPrivatamEtSineAccusatore_counterfeit_sat :
    ∃ (M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi),
      MUT_q67_a2_IudexSequaturScientiamPrivatamEtSineAccusatore M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q64_Q67_DeIustitiaState EntitasUniversi :=
    { baseCounterState with
      distPersonaIudicis :=
        { idemRe := fun _ _ => princepsCounter.ecclesialBonds.jurisdiction = true
          differensRatione := fun _ _ => petrusViator = paulusViator }
      actusSententiaeIudicis := fun role iud =>
        match role with
        | .personaPrivataSecundumScientiamPropriam =>
            { (baseCounterState.actusSententiaeIudicis .personaPrivataSecundumScientiamPropriam iud) with
              qualObiecti := .bonum
              qualCircumstantiae := .bonum }
        | other => baseCounterState.actusSententiaeIudicis other iud
      condemnatioCriminalisValida := fun iud _ reus =>
        isRatCounter iud ∧ isRatCounter reus }
  have hMut : MUT_q67_a2_IudexSequaturScientiamPrivatamEtSineAccusatore M_counter :=
    ⟨omega0_non_trivial_agents, .homo princepsCounter, .iudexSupremusPrinceps, .homo malefactorCounter,
      trivial, rfl, ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩, trivial, trivial⟩
  exact ⟨M_counter, hMut,
    fun hB => MUT_q67_a2_IudexSequaturScientiamPrivatamEtSineAccusatore_refuted M_counter hB hMut⟩

/-! ### Complete 10-Mutant Suite Summary Theorem -/

/-- Bundles all 10 first-order structural mutant refutations (`5 OBJ-*` + `5 MUT-*`). -/
theorem all_mutants_refuted {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    ¬ OBJ_q64_a3_PrivataOccisioMalefactoris M ∧
    ¬ OBJ_q64_a4_ClericusExsequiturPoenamSanguinis M ∧
    ¬ OBJ_q64_a5_SuicidiumExBonoFineLicitum M ∧
    ¬ OBJ_q64_a6_OccisioInnocentisProBonoCommuni M ∧
    ¬ OBJ_q64_a7_DefensioPrivataPerSeIntentaEtImmoderata M ∧
    ¬ MUT_q64_a7_MinisterPublicusExPrivatoOdioBonusEtBijectivus M ∧
    ¬ MUT_q66_a2_ProprietasExclusivaSineUsuCommuni M ∧
    ¬ MUT_q66_a4_FurtumEtRapinaIdemModusInvoluntarii M ∧
    ¬ MUT_q66_a7_ExtremaNecessitasSubiacetFurto M ∧
    ¬ MUT_q67_a2_IudexSequaturScientiamPrivatamEtSineAccusatore M :=
  ⟨OBJ_q64_a3_PrivataOccisioMalefactoris_refuted M hB,
   OBJ_q64_a4_ClericusExsequiturPoenamSanguinis_refuted M hB,
   OBJ_q64_a5_SuicidiumExBonoFineLicitum_refuted M hB,
   OBJ_q64_a6_OccisioInnocentisProBonoCommuni_refuted M hB,
   OBJ_q64_a7_DefensioPrivataPerSeIntentaEtImmoderata_refuted M hB,
   MUT_q64_a7_MinisterPublicusExPrivatoOdioBonusEtBijectivus_refuted M hB,
   MUT_q66_a2_ProprietasExclusivaSineUsuCommuni_refuted M hB,
   MUT_q66_a4_FurtumEtRapinaIdemModusInvoluntarii_refuted M hB,
   MUT_q66_a7_ExtremaNecessitasSubiacetFurto_refuted M hB,
   MUT_q67_a2_IudexSequaturScientiamPrivatamEtSineAccusatore_refuted M hB⟩

end FormalSumma.Mutants.II_II_Q64_Q67_DeIustitiaMutants
