import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Models.CorridorProjection
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q59_Q63_DeIustitia

/-!
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "BonumCommune", "Ius", "IusNaturale", "IusPositivum", "Lex", "IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Simpliciter", "Voluntarium", "Participatio", "Consilium", "Consensus", "Virtus", "Habitus", "Accidens", "PerSe", "PerAccidens", "SecundumSe", "PeccatumMortale", "Determinatio", "MediumRei"]
@english_summary "Concrete first-order D3_FIRST_ORDER_DEEP model witness for ST II-II qq. 59-63 (De Iustitia) grounded directly in the canonical Thomistic universe Ω₀ (EntitasUniversi, omega0Ontologia, omega0OrdoModalis, petrusViator, paulusViator, CorridorProjection), constructively proving RespondeoBody across all 26 articles (including all 6 non-bijective Disputatio topologies)."
-/
namespace FormalSumma.Models.II_II_Q59_Q63_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Models.CorridorProjection
open FormalSumma.ImplicitPremises.II_II_Q59_Q63_DeIustitia
open FormalSumma.Adjudicated.II_II_Q59_Q63_DeIustitia

/-! ### Direct Unification with Canonical Universe `Ω₀` & `CorridorProjection` -/

/-- Canonical universe witness bound definitionally to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact binding of `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

def petrusPublicEntity  : EntitasUniversi := .homo petrusViator
def paulusPrivateEntity : EntitasUniversi := .homo (stepActus paulusViator true false)
def panisExternalEntity : EntitasUniversi := .panisSubstantia

/--
@non_trivial_witness
Certifies that the witness domain `|D| > 1`: `petrusViator` and `paulusViator` are
distinct rational agents in `Ω₀` (`personId 1` with `jurisdiction = true` vs. `personId 2` with
`jurisdiction = false`), and `omega0Ontologia` separates `deusActusPurus`, rational persons, and `panisSubstantia`.
-/
theorem witness_distinct_agents :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusPublicEntity ≠ paulusPrivateEntity ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusPublicEntity ∧
    omega0Ontologia.gradus petrusPublicEntity ≠ omega0Ontologia.gradus panisExternalEntity := by
  refine ⟨omega0_non_trivial_agents, by decide, by decide, by decide, by decide⟩

/-! ### Grounded `Ω₀` Implicit Premises & Helper Projections -/

def witnessIP : ImplicitPremisesII_II_Q59_Q63_DeIustitia where
  ip0591_illegalitas_bonum_commune          := ratioLegalis ≠ ratioParticularis
  ip0592_volenti_non_fit_iniuria            := petrusViator.personId ≠ paulusViator.personId
  ip0593_epikeia_defectus_legis_universalis := omega0Ontologia.habetPotentiamPass petrusPublicEntity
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

def isRationalEntity : EntitasUniversi → Prop
  | .homo _ => petrusViator.statusViae = .inVia
  | _       => petrusViator = paulusViator

def hasPublicAuthority : EntitasUniversi → Bool
  | .homo s => s.ecclesialBonds.jurisdiction
  | _       => false

def modelHabitusDeIustitia (_ : SpeciesIustitiae) (x : EntitasUniversi) :
    HabitusCorridorSpec EntitasUniversi FacultasDeIustitia Ratio :=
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

def modelActusDeIustitia (t : TitulusActusDeIustitia) (x : EntitasUniversi) :
    ActusCorridorSpec EntitasUniversi TitulusActusDeIustitia FinisActusDeIustitia :=
  match t with
  | .iudiciumPublicumRectum =>
      { agens                := x
        genus                := omega0ActusDefensioLicita.genus
        obiectumExterius     := .iudiciumPublicumRectum
        finisOperantis       := .observantiaIustitiaeEtBoniCommunis
        qualObiecti          := .bonum
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }
  | .restitutioReiAblatae =>
      { agens                := x
        genus                := .actusHumanus
        obiectumExterius     := .restitutioReiAblatae
        finisOperantis       := .restauratioAequalitatisCommutativae
        qualObiecti          := .bonum
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }
  | evilTitle =>
      { agens                := x
        genus                := omega0ActusMendaciumOfficiosum.genus
        obiectumExterius     := evilTitle
        finisOperantis       := .favorPrivatusPersonae
        qualObiecti          := omega0ActusMendaciumOfficiosum.qualObiecti
        qualCircumstantiae   := .malum
        qualFinis            := .malum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := false }

/-- Definitional corridor alignment between `modelHabitusDeIustitia` and `CorridorProjection`. -/
theorem witness_corridor_alignment :
    (modelHabitusDeIustitia .iustitiaCommutativa paulusPrivateEntity).medium =
      omega0HabitusIustitiaAcquisitaSineCaritate.medium ∧
    (modelHabitusDeIustitia .iustitiaCommutativa petrusPublicEntity).habetCaritatem =
      omega0HabitusCaritas.habetCaritatem :=
  ⟨rfl, rfl⟩

def modelLexCasus (c : CasusLegisIudicialis) : Lex EntitasUniversi :=
  match c with
  | .statutumContraIusNaturale =>
      { estOrdinatioRationis := petrusViator = paulusViator
        adBonumCommune       := petrusViator = paulusViator
        aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
        promulgatio          := witnessUniverse.agents.length = 2
        praecipit            := fun x => x = panisExternalEntity }
  | _ =>
      { estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
        adBonumCommune       := witnessUniverse.agents.length = 2
        aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
        promulgatio          := paulusViator.statusViae = .inVia
        praecipit            := fun x => x = panisExternalEntity }

def modelEvalStatusIudicii (cond : CondicioIudiciiRecti → Bool) : StatusIudicii :=
  if !cond .auctoritasPublica then .iudiciumUsurpatum
  else if !cond .inclinatioIustitiae then .iudiciumIniquum
  else if !cond .certitudoPrudentiae then .iudiciumTemerarium
  else .iudiciumRectum

def modelOrdoCooperationis (m : ModusCooperationisRestitutio) (x : EntitasUniversi)
    (alioRestituente : Bool) : OrdoObligationisRestitutionis :=
  if alioRestituente then .nullaObligatioRestituendi
  else match m with
    | .mutus | .nonObstans | .nonManifestans =>
        if hasPublicAuthority x then .obligatioSubsidiariaCooperatoris
        else .nullaObligatioRestituendi
    | _ => .obligatioSubsidiariaCooperatoris

def modelGravitasAcceptionis (sp : SpeciesBoniDistributi) (c : CausaDignitatis) : GravitasPeccati :=
  match sp with
  | .donumPrivatumExLiberalitate | .sacramentumIdoneoVelGratiaGratisData => .nullumPeccatum
  | _ =>
      match c with
      | .condicioPersonalisIrrelevans => .peccatumMortale
      | _                             => .nullumPeccatum

/-! ### Canonical `II_II_Q59_Q63_DeIustitiaState EntitasUniversi` Witness over `Ω₀` -/

/--
@non_trivial_witness
Complete constructive first-order instantiation of `II_II_Q59_Q63_DeIustitiaState EntitasUniversi`
grounded in `Ω₀`, `petrusViator`, `paulusViator`, `omega0Ontologia`, `omega0OrdoModalis`, and `CorridorProjection`.
-/
def witnessState : II_II_Q59_Q63_DeIustitiaState EntitasUniversi where
  ip          := witnessIP
  ontologia   := omega0Ontologia
  ordoModalis := omega0OrdoModalis

  estPersonaRationalis         := isRationalEntity
  estResExternaCommensurabilis := fun x => x = panisExternalEntity
  habetAuctoritatemPublicam    := hasPublicAuthority
  teneturExOfficioImpedire     := hasPublicAuthority
  habitusIustitiaeSubiecti     := modelHabitusDeIustitia
  actusMoralisDeIustitia       := modelActusDeIustitia

  -- Q59
  lexCasusIudicialis := modelLexCasus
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
    a ≠ b ∧ isRationalEntity a ∧ isRationalEntity b ∧ volens = false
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

  -- Q60
  facultasCondicionisIudicii := fun c =>
    match c with
    | .certitudoPrudentiae => .ratioPractica
    | _                    => .voluntas
  evalStatusIudicii := modelEvalStatusIudicii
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

  -- Q61
  ordoPartiumIustitiae := fun sp a b =>
    match sp with
    | .iustitiaCommutativa  => a ≠ b ∧ isRationalEntity a ∧ isRationalEntity b
    | .iustitiaDistributiva => hasPublicAuthority a = true ∧ hasPublicAuthority b = false
    | .iustitiaLegalis      => isRationalEntity a ∧ hasPublicAuthority b = true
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

  -- Q62
  speciesActusRestitutionis := fun _ => .iustitiaCommutativa
  obligatioRestitutionisSalus := fun t x =>
    isRationalEntity x ∧ t ≠ .debitumRemissumAVeroDomino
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
    | .dominusSinePericuloGravi      => .reddereDirecteVeroDomino
    | .dominusSubPericuloGraviNocendi => .retinereCustodiaeVelPiisUsibus
  ordoCooperationis       := modelOrdoCooperationis
  excusatDilationemStatim := fun _ => true
  qualRestitutioImmediata :=
    { simpliciter  := fun t => t ≠ .debitumRemissumAVeroDomino
      secundumQuid := fun r t =>
        r = .inCasuNecessitatisExtremaeVelExcusationis ∧ t ≠ .debitumRemissumAVeroDomino }

  -- Q63
  gravitasAcceptionisPersonarum := modelGravitasAcceptionis
  corrumpitSpeciemIustitiae := fun spB spI =>
    match spB, spI with
    | .sententiaIudicialis, .iustitiaDistributiva => true
    | .sententiaIudicialis, .iustitiaCommutativa  => true
    | .bonumTemporaleCommune, .iustitiaDistributiva => true
    | .officiumEcclesiasticumSpirituale, .iustitiaDistributiva => true
    | .honorExterior, .iustitiaDistributiva => true
    | _, _ => false

  -- Disputatio
  numObiectiones            := canonNumObiectiones
  numSedContra              := canonNumSedContra
  numResponsiones           := canonNumResponsiones
  directeResponsus          := canonDirecteResponsus
  estArticulusNonBijectivus := canonNonBijectivus
  disputatioEdge            := canonDisputatioEdge
  articulusIdMap            := articulusIdOf

/-! ### Modular Satisfaction Proofs -/

private theorem witness_satisfies_ip : ImplicitPremisesApplied witnessState := by
  dsimp [ImplicitPremisesApplied, witnessState, witnessIP, omega0Ontologia]
  exact ⟨by decide, by decide, by decide, rfl, rfl⟩

private theorem witness_satisfies_corridor : CarrierCorridorSound witnessState := by
  refine ⟨⟨petrusPublicEntity, paulusPrivateEntity, by decide,
            rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
          ⟨panisExternalEntity, rfl, rfl⟩,
          ?_, ?_⟩
  · intro _ x hx
    cases x with
    | homo _ => exact ⟨rfl, rfl, rfl⟩
    | _ => exact False.elim (omega0_non_trivial_agents hx)
  · intro _ _
    exact ⟨⟨rfl, fun h => QualitasMoralis.noConfusion h, fun h => QualitasMoralis.noConfusion h, rfl, rfl, Or.inl rfl⟩,
           ⟨rfl, fun h => QualitasMoralis.noConfusion h, fun h => QualitasMoralis.noConfusion h, rfl, rfl, Or.inl rfl⟩,
           rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

private theorem witness_satisfies_Q59 : Q59Doctrine witnessState := by
  dsimp only [Q59Doctrine, witnessState]
  refine ⟨rfl, rfl, rfl, omega0_non_trivial_agents, by decide,
    rfl, rfl, rfl, by decide, ⟨rfl, rfl⟩,
    fun _ _ _ => Iff.rfl, omega0_non_trivial_agents, ⟨rfl, rfl⟩,
    rfl, rfl, rfl, rfl, by decide, Or.inl ⟨rfl, rfl⟩, by decide, Or.inr ⟨rfl, rfl⟩⟩

private theorem witness_satisfies_Q60 : Q60Doctrine witnessState := by
  dsimp only [Q60Doctrine, witnessState, estLexVera]
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
    ⟨rfl, rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl, rfl⟩,
    fun h => omega0_non_trivial_agents h.1,
    by decide, by decide, fun h => h rfl,
    ⟨rfl, by decide⟩, rfl, rfl, rfl, rfl,
    rfl, rfl, rfl⟩

private theorem witness_satisfies_Q61 : Q61Doctrine witnessState := by
  dsimp only [Q61Doctrine, witnessState]
  have hNoDist : ¬ (hasPublicAuthority paulusPrivateEntity = true ∧
      hasPublicAuthority petrusPublicEntity = false) := by
    rintro ⟨h, _⟩; cases h
  have hNoContraDist : ¬ (RespectusQualificatio.quoadAequalitatemReiCommutativae =
      .quoadAequalitatemReiCommutativae ∧ SpeciesIustitiae.iustitiaDistributiva = .iustitiaCommutativa) := by
    rintro ⟨_, h⟩; cases h
  refine ⟨⟨petrusPublicEntity, paulusPrivateEntity, by decide,
            ⟨by decide, rfl, rfl⟩, ⟨rfl, rfl⟩, hNoDist⟩,
    rfl, rfl, rfl, rfl, rfl,
    fun _ _ _ _ => Iff.rfl,
    fun _ _ _ _ => Iff.rfl,
    rfl, rfl, rfl,
    omega0_non_trivial_agents, omega0_non_trivial_agents,
    hNoContraDist,
    ⟨rfl, rfl⟩⟩

private theorem witness_satisfies_Q62 : Q62Doctrine witnessState := by
  dsimp only [Q62Doctrine, witnessState]
  refine ⟨fun _ => rfl,
          ?_,
          rfl,
          ?_,
          rfl, rfl, rfl, rfl, rfl,
          ?_,
          fun _ => rfl,
          by decide,
          fun h => h rfl,
          ⟨rfl, by decide⟩⟩
  · intro x hx
    exact ⟨⟨hx, by decide⟩, ⟨hx, by decide⟩,
           fun h => h.2 rfl, ⟨hx, by decide⟩, id⟩
  · intro d
    refine ⟨rfl, rfl, rfl, rfl, ?_⟩
    intro hd
    omega
  · intro x _
    refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, ?_, ?_, fun _ => rfl⟩
    · intro hT
      dsimp [modelOrdoCooperationis]
      rw [hT]
      exact ⟨rfl, rfl, rfl⟩
    · intro hF
      dsimp [modelOrdoCooperationis]
      rw [hF]
      exact ⟨rfl, rfl, rfl⟩

private theorem witness_satisfies_Q63 : Q63Doctrine witnessState :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

private theorem witness_satisfies_disputatio : DisputatioSoundness witnessState := by
  refine ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl,
    fun _ _ => rfl, fun _ => rfl, fun _ _ _ => rfl, ?_⟩
  repeat' constructor

/--
@non_trivial_witness
Main soundness theorem proving that `witnessState` grounded in `Ω₀` satisfies the full
D3_FIRST_ORDER_DEEP `RespondeoBody` of `ST II-II, qq. 59-63`.
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q59_Q63_DeIustitia.RespondeoBody witnessState :=
  ⟨witness_satisfies_ip,
   witness_satisfies_corridor,
   witness_satisfies_Q59,
   witness_satisfies_Q60,
   witness_satisfies_Q61,
   witness_satisfies_Q62,
   witness_satisfies_Q63,
   witness_satisfies_disputatio⟩

end FormalSumma.Models.II_II_Q59_Q63_DeIustitiaModel
