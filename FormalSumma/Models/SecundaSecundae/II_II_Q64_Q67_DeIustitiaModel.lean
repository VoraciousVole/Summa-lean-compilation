import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.CorridorProjection
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q64_Q67_DeIustitia

/-!
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "ActusPurus", "GenusActus", "ActusHumanus", "ObiectumMorale", "FinisOperantis", "Intentio", "SpeciesIuris", "IusNaturale", "IusGentium", "IusPositivum", "IusPaternum", "IusDominativum", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "PeccatumMortale", "Persona", "Voluntarium", "MediumRei"]
@english_summary "Concrete first-order Thomistic model witness for ST II-II qq. 64-67 (De vitiis oppositis iustitiae commutativae in personis, rebus, et iudicio) grounded directly in the canonical orthogonal universe Ω₀ (EntitasUniversi, omega0Ontologia, omega0OrdoModalis, petrusViator, paulusViator, CorridorProjection), constructively proving RespondeoBody across all 25 articles (including non-bijective II-II.q64.a7)."
-/
namespace FormalSumma.Models.II_II_Q64_Q67_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Models.CorridorProjection
open FormalSumma.ImplicitPremises.II_II_Q64_Q67_DeIustitia
open FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia

/-! ### Direct Unification with Canonical Universe `Ω₀` & `CorridorProjection` -/

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming `witnessUniverse` equals `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Wayfarer state of Paul after a just civic act (`acquiredJustice = true`, `charity = false`). -/
def paulusCivicJust : RationalAgentState :=
  stepActus paulusViator true false

/-- Secular supreme prince/judge in `Ω₀` (`personId = 3`, `jurisdiction = true`, `orders = none`, `charity = true`). -/
def princepsSaecularis : RationalAgentState :=
  { personId := 3
    statusViae := .inVia
    characters := ⟨true, true, none⟩
    graceAndHabits := ⟨true, true, true, true, true⟩
    ecclesialBonds := ⟨true, false, true⟩ }

/-- Inferior delegated judge in `Ω₀` (`personId = 4`, `jurisdiction = true`, `orders = none`). -/
def iudexDelegatusState : RationalAgentState :=
  { personId := 4
    statusViae := .inVia
    characters := ⟨true, false, none⟩
    graceAndHabits := ⟨true, true, true, true, true⟩
    ecclesialBonds := ⟨false, false, true⟩ }

/-- Dangerous malefactor in `Ω₀` after mortal sin (`personId = 5`, `sanctifyingGrace = false`, `charity = false`). -/
def malefactorState : RationalAgentState :=
  stepActus
    { personId := 5
      statusViae := .inVia
      characters := ⟨true, false, none⟩
      graceAndHabits := ⟨false, false, false, false, true⟩
      ecclesialBonds := ⟨false, false, false⟩ }
    false true

/-- Foreign/non-subject rational person outside local jurisdiction (`personId = 6`). -/
def extraneusNonSubditus : RationalAgentState :=
  { personId := 6
    statusViae := .inVia
    characters := ⟨true, false, none⟩
    graceAndHabits := ⟨true, true, true, true, true⟩
    ecclesialBonds := ⟨false, false, false⟩ }

def petrusClericusEntity    : EntitasUniversi := .homo petrusViator
def paulusPrivatusEntity    : EntitasUniversi := .homo paulusCivicJust
def princepsPublicusEntity  : EntitasUniversi := .homo princepsSaecularis
def iudexDelegatusEntity    : EntitasUniversi := .homo iudexDelegatusState
def malefactorEntity        : EntitasUniversi := .homo malefactorState
def extraneusEntity         : EntitasUniversi := .homo extraneusNonSubditus

/--
@non_trivial_witness
Non-triviality of domain `D` (`|D| > 1`) in `Ω₀`: distinct rational agents `petrusViator` and
`paulusViator`, distinct `EntitasUniversi` grades in `omega0Ontologia`, and alignment with
`CorridorProjection.omega0_corridor_separation`.
-/
theorem witnessUniverse_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusClericusEntity ≠ paulusPrivatusEntity ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusClericusEntity ∧
    omega0Ontologia.gradus petrusClericusEntity ≠ omega0Ontologia.gradus .animalIrrationaleBrutum ∧
    EntitasUniversi.panisSubstantia ≠ EntitasUniversi.animalIrrationaleBrutum := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-! ### `Ω₀`-Grounded Helper Predicates & Corridor Projections -/

/-- Characterizes rational human subjects (`GradusEntis.substantiaCompositaRationalis`) in `EntitasUniversi`. -/
def isRationalPerson : EntitasUniversi → Prop
  | .homo _ => True
  | _       => False

/-- Maps `EntitasUniversi` inhabitants to `AuctoritasOccidendi` using `Ω₀` sacramental orders and jurisdiction bonds. -/
def authorityOfEntity : EntitasUniversi → AuctoritasOccidendi
  | .homo s =>
      match s.characters.orders with
      | some _ => .clericusMinisterAltaris
      | none   =>
          if s.ecclesialBonds.jurisdiction then .auctoritasPublicaPrincipum
          else .personaPrivata
  | _ => .personaPrivata

/-- Maps `EntitasUniversi` inhabitants to `StatusMoralisHominis` (`malefactorState` vs. innocent citizens). -/
def moralStatusOfEntity : EntitasUniversi → StatusMoralisHominis
  | .homo s =>
      if s.personId == 5 then .peccatorPericulosusCommunitati
      else .innocensEtIustus
  | _ => .innocensEtIustus

/-- Maps `EntitasUniversi` inhabitants to judicial rank (`personId = 3` supreme prince, `personId = 4` delegated judge). -/
def judgeRankOfEntity : EntitasUniversi → Option GradusIudicis
  | .homo s =>
      if s.personId == 3 then some .iudexSupremusPrinceps
      else if s.personId == 4 then some .iudexInferiorDelegatus
      else none
  | _ => none

/-- Jurisdictional subjection relation (`personId = 6` is foreign/non-subject; local citizens are subject). -/
def jurisdictionTitle (iud reus : EntitasUniversi) : TitulusIurisdictionis :=
  match iud, reus with
  | .homo si, .homo sr =>
      if sr.personId == 6 then .nullaSubiectio
      else if si.personId == 3 then .ordinaria
      else if si.personId == 4 then .delegata
      else .nullaSubiectio
  | _, _ => .nullaSubiectio

/-- Projects `CorridorProjection.omega0ActusDefensioLicita` and `omega0ActusMinisterExPrivatoOdio`
    directly into the five `ProfilusDefensionisQ64A7` corridor specs over `EntitasUniversi`. -/
def modelActusDefensionis (p : ProfilusDefensionisQ64A7) (x : EntitasUniversi) :
    ActusCorridorSpec EntitasUniversi ObiectumIustitiaeCommutativae FinisOperantisIustitiae :=
  match p with
  | .defensioPrivataModerata =>
      { agens                := x
        genus                := omega0ActusDefensioLicita.genus
        obiectumExterius     := .conservatioPropriaeVitaeViRepellendo
        finisOperantis       := .conservatioVitaePropriae
        qualObiecti          := omega0ActusDefensioLicita.qualObiecti
        qualCircumstantiae   := omega0ActusDefensioLicita.qualCircumstantiae
        qualFinis            := omega0ActusDefensioLicita.qualFinis
        modusEffectus        := omega0ActusDefensioLicita.modusEffectus
        conscientia          := omega0ActusDefensioLicita.conscientia
        sequiturConscientiam := omega0ActusDefensioLicita.sequiturConscientiam
        proportioDebita      := omega0ActusDefensioLicita.proportioDebita }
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
        genus                := omega0ActusMinisterExPrivatoOdio.genus
        obiectumExterius     := .defensioBoniCommunisAuctoritatePublica
        finisOperantis       := .vindictaPrivataExOdio
        qualObiecti          := omega0ActusMinisterExPrivatoOdio.qualObiecti
        qualCircumstantiae   := omega0ActusMinisterExPrivatoOdio.qualCircumstantiae
        qualFinis            := omega0ActusMinisterExPrivatoOdio.qualFinis
        modusEffectus        := omega0ActusMinisterExPrivatoOdio.modusEffectus
        conscientia          := omega0ActusMinisterExPrivatoOdio.conscientia
        sequiturConscientiam := omega0ActusMinisterExPrivatoOdio.sequiturConscientiam
        proportioDebita      := omega0ActusMinisterExPrivatoOdio.proportioDebita }

/-- Projects `CorridorProjection.omega0HabitusCaritas` and `omega0HabitusIustitiaAcquisitaSineCaritate`
    into `HabitusCorridorSpec` over `EntitasUniversi`. -/
def modelHabitusIustitiae (x : EntitasUniversi) :
    HabitusCorridorSpec EntitasUniversi FacultasIustitiae Ratio :=
  match x with
  | .homo s =>
      { subiectum       := .homo s
        facultas        := .voluntas
        ratioFormalis   := omega0HabitusIustitiaAcquisitaSineCaritate.ratioFormalis
        origo           := if s.graceAndHabits.infusedVirtues then .infususADeo else .acquisitusPerActus
        medium          := omega0HabitusIustitiaAcquisitaSineCaritate.medium
        habetCaritatem  := s.graceAndHabits.charity
        habetPrudentiam := s.graceAndHabits.infusedVirtues }
  | e =>
      { subiectum       := e
        facultas        := .voluntas
        ratioFormalis   := omega0HabitusIustitiaAcquisitaSineCaritate.ratioFormalis
        origo           := .acquisitusPerActus
        medium          := .mediumRei
        habetCaritatem  := false
        habetPrudentiam := false }

/-- Definitional corridor alignment between `modelActusDefensionis` and `CorridorProjection`. -/
theorem witness_corridor_projection_alignment :
    (modelActusDefensionis .defensioPrivataModerata petrusClericusEntity).modusEffectus =
      omega0ActusDefensioLicita.modusEffectus ∧
    (modelActusDefensionis .defensioPrivataModerata petrusClericusEntity).proportioDebita =
      omega0ActusDefensioLicita.proportioDebita ∧
    (modelActusDefensionis .ministerPublicusExPrivatoOdio paulusPrivatusEntity).qualFinis =
      omega0ActusMinisterExPrivatoOdio.qualFinis :=
  ⟨rfl, rfl, rfl⟩

/-! ### Canonical `II_II_Q64_Q67_DeIustitiaState EntitasUniversi` Instantiated over `Ω₀` -/

/--
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "ActusHumanus", "ObiectumMorale", "FinisOperantis", "SpeciesIuris", "PerSe", "PerAccidens", "PeccatumMortale", "Persona"]
@english_summary "Constructive first-order model witness state for ST II-II qq. 64-67 instantiated over EntitasUniversi in Ω₀ with omega0Ontologia, omega0OrdoModalis, CorridorProjection, and all 25 negatively-guarded Disputatio topologies."
-/
def witnessState :
    FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.II_II_Q64_Q67_DeIustitiaState EntitasUniversi where
  ip          := defaultIP
  ontologia   := omega0Ontologia
  ordoModalis := omega0OrdoModalis

  deusActusPurus     := .deusActusPurus
  homoWitness        := petrusClericusEntity
  brutumWitness      := .animalIrrationaleBrutum
  resExteriorWitness := .panisSubstantia
  habitusIustitiae   := modelHabitusIustitiae

  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  numResponsiones := canonNumResponsiones
  directRespondeo := canonDirectRespondeo
  disputatioEdge  := canonDisputatioEdge
  q64a7Articulus  := id_II_II_q64_a7
  q64a7Ledger     := disputatioMapQ64A7

  ordinaturTeleologiceAdUsum := fun gInf gSup =>
    gInf = .substantiaCorporeaBruta ∧ gSup = .substantiaCompositaRationalis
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
  estPersonaRationalis      := isRationalPerson
  statusMoralisSubiecti     := moralStatusOfEntity
  auctoritasSubiecti        := authorityOfEntity
  parsCommunitatisPoliticae := isRationalPerson
  lexPoenalisPublica :=
    { estOrdinatioRationis := princepsSaecularis.graceAndHabits.synderesis = true
      adBonumCommune       := witnessUniverse.agents.length = 2
      aCuraCommunitatis    := princepsSaecularis.ecclesialBonds.jurisdiction = true
      promulgatio          := witnessUniverse.dimensioSust = true
      praecipit            := fun a => a = .auctoritasPublicaPrincipum }
  licetExsequiPoenamMortis := fun exec target =>
    isRationalPerson exec ∧
    isRationalPerson target ∧
    authorityOfEntity exec = .auctoritasPublicaPrincipum ∧
    moralStatusOfEntity target = .peccatorPericulosusCommunitati
  munusClericale := fun a =>
    match a with
    | .clericusMinisterAltaris => some .repraesentatioPassionisChristiSinePoenaSanguinis
    | _                        => none

  dominusVitaeEtMortis    := fun x => x = .deusActusPurus
  violatTitulumInSuicidio := fun x _ => isRationalPerson x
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
  actusDefensionis := modelActusDefensionis
  causalitasModiOccisionis := fun m =>
    match m with
    | .occisioIntentaInDefensionePrivata    => .perSe
    | .occisioIntentaPublicaProBonoCommuni  => .perSe
    | _                                     => .perAccidens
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
    (sup = princepsPublicusEntity ∧ sub = paulusPrivatusEntity ∧ sp = .iusPaternum) ∨
    (sup = princepsPublicusEntity ∧ sub = malefactorEntity ∧ sp = .iusDominativum)
  licetVerberareCausaCorrectionis := fun sup sub =>
    (sup = princepsPublicusEntity ∧ sub = paulusPrivatusEntity) ∨
    (sup = princepsPublicusEntity ∧ sub = malefactorEntity)
  licitaIncarceratio := fun x m =>
    isRationalPerson x ∧
    authorityOfEntity x = .auctoritasPublicaPrincipum ∧
    (m = .poenaSecundumOrdinemIustitiae ∨ m = .cautelaVitandiMali)
  qualGravitasIniuriae :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r p =>
        (r = .ceterisParibusRedundansInPlures ∧ p = .personaConiunctaAlteriFiliusVelServus) ∨
        (r = .praeponderantiaDignitatisVelMagnitudinisDamni ∧ p = .personaSingularisPrincipalis) }

  habetDominiumInRem := fun subj _ asp =>
    match asp with
    | .naturaIntrinsecaRei => subj = .deusActusPurus
    | .ususReiExterioris   => isRationalPerson subj
  lexProprietatisHumana :=
    { estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
      adBonumCommune       := witnessUniverse.agents.length = 2
      aCuraCommunitatis    := princepsSaecularis.ecclesialBonds.jurisdiction = true
      promulgatio          := witnessUniverse.dimensioSust = true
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
    { estOrdinatioRationis := princepsSaecularis.graceAndHabits.synderesis = true
      adBonumCommune       := witnessUniverse.agents.length = 2
      aCuraCommunitatis    := princepsSaecularis.ecclesialBonds.jurisdiction = true
      promulgatio          := witnessUniverse.dimensioSust = true
      praecipit            := fun g =>
        g = .iudexSupremusPrinceps ∨ g = .iudexInferiorDelegatus }
  gradusIudicisSubiecti          := judgeRankOfEntity
  titulusIurisdictionisInSubditum := jurisdictionTitle
  potestIusteIudicare := fun iud reus =>
    isRationalPerson iud ∧
    isRationalPerson reus ∧
    (∃ g, judgeRankOfEntity iud = some g) ∧
    jurisdictionTitle iud reus ≠ .nullaSubiectio
  distPersonaIudicis :=
    { idemRe           := fun _ _ => princepsSaecularis.ecclesialBonds.jurisdiction = true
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
    (isRationalPerson iud ∧
     isRationalPerson reus ∧
     (∃ g, judgeRankOfEntity iud = some g) ∧
     jurisdictionTitle iud reus ≠ .nullaSubiectio) ∧
    (∃ acc, optAcc = some acc ∧ isRationalPerson acc ∧ acc ≠ iud ∧ acc ≠ reus)
  potestLiciteRelaxarePoenam := fun g cond =>
    g = .iudexSupremusPrinceps ∧
    cond .consensusPartisLaesae = true ∧
    cond .nullumDamnumBoniCommunis = true

/-! ### Modular Model-Satisfaction Proofs -/

private theorem witness_q64_holds : RespondeoBodyQ64 witnessState := by
  dsimp only [RespondeoBodyQ64, clause_q64_a1, clause_q64_a2, clause_q64_a3, clause_q64_a4,
    clause_q64_a5, clause_q64_a6, clause_q64_a7, clause_q64_a8,
    witnessState, modelActusDefensionis, omega0ActusDefensioLicita, omega0ActusMinisterExPrivatoOdio,
    estActusBonusSimpliciter, estLicitumPerDuplicemEffectum, estLexVera]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q64.a1
    refine ⟨rfl, rfl, rfl, trivial, id, ⟨rfl, rfl⟩, ?_, ?_⟩
    · intro h; exact GradusEntis.noConfusion h.1
    · intro _ _
      exact ⟨rfl, rfl, rfl,
        ⟨rfl, fun h => QualitasMoralis.noConfusion h, fun h => QualitasMoralis.noConfusion h, rfl, rfl, Or.inl rfl⟩⟩
  · -- q64.a2
    refine ⟨fun _ h => h,
      ⟨princepsPublicusEntity, trivial, rfl⟩,
      ⟨malefactorEntity, trivial, rfl⟩,
      fun _ _ => Iff.rfl⟩
  · -- q64.a3
    refine ⟨⟨rfl, rfl, rfl, rfl⟩, rfl, fun h => AuctoritasOccidendi.noConfusion h,
      ⟨paulusPrivatusEntity, trivial, rfl, rfl⟩⟩
  · -- q64.a4
    refine ⟨fun h => AuctoritasOccidendi.noConfusion h, rfl, rfl, rfl,
      ⟨petrusClericusEntity, trivial, rfl, rfl⟩⟩
  · -- q64.a5
    refine ⟨fun _ => Iff.rfl, id, fun _ h _ => h, ?_⟩
    intro _ _ _
    exact ⟨rfl, rfl, rfl, rfl, rfl⟩
  · -- q64.a6
    refine ⟨rfl, fun h => StatusMoralisHominis.noConfusion h,
      omega0_non_trivial_agents, omega0_non_trivial_agents,
      fun h => RespectusOccisionis.noConfusion h.1,
      fun h => RespectusOccisionis.noConfusion h.1,
      fun h => StatusMoralisHominis.noConfusion h.2,
      ⟨rfl, rfl⟩,
      fun _ _ _ => ⟨rfl, rfl, rfl, rfl, rfl⟩,
      fun _ _ => rfl⟩
  · -- q64.a7
    refine ⟨rfl, rfl, rfl, omega0_non_trivial_agents, ⟨rfl, rfl⟩,
      fun h => RespectusDefensionis.noConfusion h.1,
      omega0_non_trivial_agents, ?_, ?_⟩
    · intro _ _ _
      exact ⟨rfl, rfl, rfl,
        ⟨⟨rfl, fun h => QualitasMoralis.noConfusion h, fun h => QualitasMoralis.noConfusion h, rfl, rfl, Or.inl rfl⟩,
         rfl, rfl⟩,
        rfl, rfl, rfl, rfl, rfl, rfl⟩
    · intro _ _ _
      exact ⟨rfl, rfl, rfl, rfl,
        ⟨rfl, fun h => QualitasMoralis.noConfusion h, fun h => QualitasMoralis.noConfusion h, rfl, rfl, Or.inl rfl⟩,
        rfl, rfl, rfl, rfl, rfl⟩
  · -- q64.a8
    exact ⟨rfl, rfl, fun h => ModusOccisionis.noConfusion h, rfl,
      omega0_non_trivial_agents, omega0_non_trivial_agents,
      fun h => ModusOccisionis.noConfusion h.2, ⟨rfl, rfl⟩⟩

private theorem witness_q65_holds : RespondeoBodyQ65 witnessState := by
  dsimp only [RespondeoBodyQ65, clause_q65_a1, clause_q65_a2, clause_q65_a3, clause_q65_a4, witnessState]
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- q65.a1
    refine ⟨by decide, by decide, by decide, fun _ => omega0_non_trivial_agents, ?_,
      ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩⟩
    rintro ⟨_, h | h⟩ <;> exact CausaMutilationis.noConfusion h
  · -- q65.a2
    refine ⟨⟨princepsPublicusEntity, paulusPrivatusEntity, Or.inl ⟨rfl, rfl, rfl⟩⟩,
      ⟨princepsPublicusEntity, malefactorEntity, Or.inr ⟨rfl, rfl, rfl⟩⟩,
      ⟨petrusClericusEntity, paulusPrivatusEntity, trivial, trivial, by decide, by decide⟩,
      ?_⟩
    intro sup sub
    constructor
    · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
      · exact Or.inl (Or.inl ⟨h1, h2, rfl⟩)
      · exact Or.inr (Or.inr ⟨h1, h2, rfl⟩)
    · rintro ((⟨h1, h2, _⟩ | ⟨_, _, hBad⟩) | (⟨_, _, hBad⟩ | ⟨h1, h2, _⟩))
      · exact Or.inl ⟨h1, h2⟩
      · cases hBad
      · cases hBad
      · exact Or.inr ⟨h1, h2⟩
  · -- q65.a3
    intro _ _
    exact Iff.rfl
  · -- q65.a4
    refine ⟨omega0_non_trivial_agents, omega0_non_trivial_agents,
      Or.inl ⟨rfl, rfl⟩, ?_, Or.inr ⟨rfl, rfl⟩⟩
    rintro (⟨_, h⟩ | ⟨h, _⟩)
    · exact RelatioPersonaeLaesae.noConfusion h
    · exact RespectusGravitatisIniuriae.noConfusion h

private theorem witness_q66_holds : RespondeoBodyQ66 witnessState := by
  dsimp only [RespondeoBodyQ66, clause_q66_a1, clause_q66_a2, clause_q66_a3, clause_q66_a4,
    clause_q66_a5, clause_q66_a6, clause_q66_a7, clause_q66_a8, clause_q66_a9,
    witnessState, modelHabitusIustitiae, estLexVera, estActusBonusSimpliciter,
    estVirtusPerfectaSimpliciter, estVirtusImperfectaSecundumQuid]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- q66.a1
    refine ⟨rfl, by decide, id, rfl, ?_⟩
    intro x hRat
    refine ⟨?_, hRat⟩
    intro hDe
    rw [hDe] at hRat
    exact hRat
  · -- q66.a2
    refine ⟨⟨rfl, rfl, rfl, rfl⟩, Or.inl rfl, Or.inr rfl, ?_, Or.inl rfl, id⟩
    rintro (h | h) <;> exact ModusPossessionisRerum.noConfusion h
  · -- q66.a3
    exact ⟨fun _ => trivial,
      fun h => NotaConstitutivaFurti.noConfusion h,
      fun h => NotaConstitutivaFurti.noConfusion h,
      fun h => h rfl, fun h => h rfl⟩
  · -- q66.a4
    exact ⟨rfl, rfl, rfl, rfl⟩
  · -- q66.a5
    intro _ _
    exact ⟨rfl, rfl, rfl, rfl⟩
  · -- q66.a6
    refine ⟨Or.inl rfl, Or.inr rfl,
      by rintro (h | h) <;> exact SpeciesUsurpationisRei.noConfusion h,
      by rintro (h | h) <;> exact SpeciesUsurpationisRei.noConfusion h,
      ?_,
      ⟨petrusClericusEntity, trivial, rfl, rfl⟩,
      ⟨paulusPrivatusEntity, trivial, rfl, rfl⟩⟩
    intro x hRat
    cases x with
    | homo _ => exact ⟨rfl, rfl, rfl⟩
    | _ => exact False.elim hRat
  · -- q66.a7
    refine ⟨rfl, rfl, Or.inl rfl, Or.inr rfl,
      by rintro (h | h) <;> exact ModusPossessionisRerum.noConfusion h,
      fun h => ModusPossessionisRerum.noConfusion h,
      Or.inr ⟨rfl, rfl⟩, ⟨rfl, rfl⟩,
      fun h => SpeciesIuris.noConfusion h.1, ?_⟩
    intro _ _
    exact ⟨rfl, rfl, rfl,
      ⟨rfl, fun h => QualitasMoralis.noConfusion h, fun h => QualitasMoralis.noConfusion h, rfl, rfl, Or.inl rfl⟩⟩
  · -- q66.a8
    exact ⟨rfl, rfl, rfl, fun _ _ => ⟨rfl, rfl, rfl, rfl⟩⟩
  · -- q66.a9
    exact ⟨by decide, by decide, rfl, rfl,
      fun h => SpeciesUsurpationisRei.noConfusion h,
      fun h => SpeciesUsurpationisRei.noConfusion h⟩

private theorem witness_q67_holds : RespondeoBodyQ67 witnessState := by
  dsimp only [RespondeoBodyQ67, clause_q67_a1, clause_q67_a2, clause_q67_a3, clause_q67_a4,
    witnessState, estLexVera, estActusBonusSimpliciter]
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- q67.a1
    refine ⟨⟨rfl, rfl, rfl, rfl⟩, Or.inl rfl, Or.inr rfl,
      ⟨princepsPublicusEntity, trivial, rfl⟩,
      ⟨iudexDelegatusEntity, trivial, rfl⟩,
      ⟨princepsPublicusEntity, paulusPrivatusEntity, trivial, trivial,
        ⟨.iudexSupremusPrinceps, rfl⟩, by decide⟩,
      ⟨princepsPublicusEntity, extraneusEntity, trivial, trivial,
        ⟨.iudexSupremusPrinceps, rfl⟩, rfl⟩,
      fun _ _ => Iff.rfl⟩
  · -- q67.a2
    refine ⟨rfl, fun h => PersonaIudicialisRole.noConfusion h, fun h => h rfl, rfl, rfl, ?_⟩
    intro _ _ _ _
    exact ⟨rfl, rfl, rfl,
      ⟨rfl, fun h => QualitasMoralis.noConfusion h, fun h => QualitasMoralis.noConfusion h, rfl, rfl, Or.inl rfl⟩,
      rfl, rfl, rfl, rfl⟩
  · -- q67.a3
    refine ⟨⟨princepsPublicusEntity, petrusClericusEntity, malefactorEntity,
        ⟨trivial, trivial, ⟨.iudexSupremusPrinceps, rfl⟩, by decide⟩,
        ⟨petrusClericusEntity, rfl, trivial, by decide, by decide⟩⟩,
      fun _ _ _ => Iff.rfl⟩
  · -- q67.a4
    intro _ _
    exact Iff.rfl

/--
@provenance st_id="II-II.q67.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "Persona"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ (EntitasUniversi) satisfies the full D3_FIRST_ORDER_DEEP RespondeoBody for ST II-II qq. 64-67."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia.RespondeoBody witnessState :=
  ⟨defaultIP_all_hold,
   ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ _ => rfl, fun _ _ _ => rfl, rfl, fun _ => rfl⟩,
   witness_q64_holds,
   witness_q65_holds,
   witness_q66_holds,
   witness_q67_holds⟩

end FormalSumma.Models.II_II_Q64_Q67_DeIustitiaModel
