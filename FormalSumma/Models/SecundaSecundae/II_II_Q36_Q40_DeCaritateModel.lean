import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q36_Q40_DeCaritate

/-!
@provenance st_id="II-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Tristitia", "PeccatumMortale", "PeccatumVeniale", "Vitium", "Discordia", "Concordia", "Contentio", "InanisGloria", "Schisma", "Infidelitas", "CharacterSacramentalis", "Excommunicatio", "BellumIustum", "AuctoritasPrincipis", "BonumCommune", "Intentio", "Insidiae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Conveniens", "Consilium", "Lex", "Ius"]
@english_summary "Adversarial model witness instantiating the adjudicated ST II-II qq. 36-40 state (II_II_Q36_Q40_DeCaritateState) directly over the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse), linking rational agents (petrusViator, paulusViator), omega0Ontologia, ImplicitPremises IP-0361..IP-0365, and all 16 Disputatio graphs with constructive satisfiability and non-triviality proofs."
-/
namespace FormalSumma.Models.II_II_Q36_Q40_DeCaritateModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q36_Q40_DeCaritate
open FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate

/-! ### Direct Unification with Canonical Universe `Ω₀` -/

/-- Canonical universe slot unified definitionally with `FormalSumma.Models.Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Rational-agent entity for Peter embedded into `EntitasUniversi`. -/
def petrusEntity : EntitasUniversi := .homo petrusViator

/-- Rational-agent entity for Paul embedded into `EntitasUniversi`. -/
def paulusEntity : EntitasUniversi := .homo paulusViator

/-- Blessed separated intelligence entity in `EntitasUniversi`. -/
def angelusEntity : EntitasUniversi := .angelusMichael

/-- Irrational corporeal entity in `EntitasUniversi`. -/
def panisEntity : EntitasUniversi := .panisSubstantia

/-- Definitional unification between this model's universe and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Definitional unification between this model's agent list and `Ω₀.agents`. -/
theorem witness_agents_eq_omega0 : witnessUniverse.agents = [petrusViator, paulusViator] := rfl

/-- Definitional agent identity proofs for Peter and Paul inside `Ω₀`. -/
theorem witness_petrus_personId : petrusViator.personId = 1 := rfl
theorem witness_paulus_personId : paulusViator.personId = 2 := rfl

/-- Definitional `omega0Ontologia` grade proofs grounding God, angels, and rational agents. -/
theorem witness_deus_gradus :
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus := rfl

theorem witness_angelus_gradus :
    omega0Ontologia.gradus angelusEntity = GradusEntis.substantiaSeparataAngelus := rfl

theorem witness_petrus_gradus :
    omega0Ontologia.gradus petrusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_paulus_gradus :
    omega0Ontologia.gradus paulusEntity = GradusEntis.substantiaCompositaRationalis := rfl

/-- Grace-infusion step elevating Paul into charity while preserving his `personId` in `Ω₀`. -/
def paulusInCaritate : RationalAgentState :=
  stepGratia paulusViator

/-- Schismatic presbyter transition for Paul: preserves indelible `presbyter` character while lacking charity and jurisdiction. -/
def paulusPresbyterSchismaticus : RationalAgentState :=
  stepActus (stepSacramentum paulusViator (some .presbyter)) false true

theorem witness_stepGratia_preserves_paulus_id :
    paulusInCaritate.personId = paulusViator.personId := rfl

theorem witness_schismatic_preserves_character_and_id :
    paulusPresbyterSchismaticus.personId = paulusViator.personId ∧
    paulusPresbyterSchismaticus.characters.orders = some .presbyter ∧
    paulusPresbyterSchismaticus.ecclesialBonds.jurisdiction = false := by
  exact ⟨rfl, rfl, rfl⟩

/-! ### Explicit Implicit Premises (`IP-0361` .. `IP-0365`) Grounded over `Ω₀` -/

/--
@provenance st_id="II-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Discordia", "Contentio", "Schisma", "BellumIustum", "CharacterSacramentalis", "Simpliciter", "SecundumQuid"]
@english_summary "Non-vacuous ImplicitPremisesII_II_Q36_Q40_DeCaritate witness coupling IP-0361..IP-0365 directly to Ω₀ agents (petrusViator, paulusViator, paulusPresbyterSchismaticus), omega0Ontologia grades, and Kernel distinctions."
-/
def omega0IP : ImplicitPremisesII_II_Q36_Q40_DeCaritate where
  ip_0361_obiectum_invidiae_et_vitium_capitale :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    petrusViator ≠ paulusViator ∧
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis
  ip_0362_specification_concordiae_et_contentionis :=
    (∃ (D : DistinctioReEtRatione RegestumLogicum),
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S1_METAPHYSICS) ∧
    petrusViator.graceAndHabits.charity = true ∧
    paulusViator.graceAndHabits.charity = false
  ip_0363_unitas_ecclesiae_et_ordo_gravitatis :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    witnessUniverse.agents.length > 1
  ip_0364_potestas_ordinis_iurisdictionis_et_poena :=
    (OrdoSacramentalis.presbyter ≠ OrdoSacramentalis.episcopus) ∧
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠ ModusCausalitatisSacramentalis.causaInstrumentalis) ∧
    paulusPresbyterSchismaticus.characters.orders = some .presbyter ∧
    paulusPresbyterSchismaticus.ecclesialBonds.jurisdiction = false
  ip_0365_auctoritas_belli_iusti_et_officia :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.aCuraCommunitatis ∧ l.adBonumCommune) ∧
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    petrusViator.ecclesialBonds.jurisdiction = true ∧
    omega0Ontologia.habetPotentiamPass paulusEntity
  bridge_ip_0361_causalitas_et_actus := fun h => ⟨h.1, h.2.1⟩
  bridge_ip_0362_distinctiones_voluntatis := fun h => h.1
  bridge_ip_0363_gravitas_simpliciter_secundum_quid := fun h => h.1
  bridge_ip_0364_ordo_sacramentalis_et_causa := fun h => ⟨h.1, h.2.1⟩
  bridge_ip_0365_lex_et_modalitas_belli := fun h => ⟨h.1, h.2.1⟩

theorem omega0IP_0361_holds : omega0IP.ip_0361_obiectum_invidiae_et_vitium_capitale := by
  refine ⟨by decide, by decide, by decide, rfl⟩

theorem omega0IP_0362_holds : omega0IP.ip_0362_specification_concordiae_et_contentionis := by
  refine ⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩, rfl, rfl⟩

theorem omega0IP_0363_holds : omega0IP.ip_0363_unitas_ecclesiae_et_ordo_gravitatis := by
  refine ⟨fun P x r hNS hSec => ⟨hNS, hSec⟩, rfl, by decide⟩

theorem omega0IP_0364_holds : omega0IP.ip_0364_potestas_ordinis_iurisdictionis_et_poena := by
  refine ⟨by decide, by decide, rfl, rfl⟩

theorem omega0IP_0365_holds : omega0IP.ip_0365_auctoritas_belli_iusti_et_officia := by
  refine ⟨fun _ hl => ⟨hl.2.2.1, hl.2.1⟩, fun M p hSupp => M.supp_impl_poss p hSupp, rfl, ?_⟩
  simp [omega0Ontologia, paulusEntity]

/-! ### Canonical `II_II_Q36_Q40_DeCaritateState` Witness Instantiated over `Ω₀` -/

/--
@provenance st_id="II-II.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Discordia", "Contentio", "Schisma", "BellumIustum", "CharacterSacramentalis", "BonumCommune"]
@english_summary "Constructive witness state for ST II-II qq. 36-40 instantiated directly over Ω₀, linking envy, discord, contention, schism, and just war predicates to petrusViator, paulusViator, paulusInCaritate, paulusPresbyterSchismaticus, and omega0Ontologia across all 16 Disputatio topologies."
-/
def witnessState : FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.II_II_Q36_Q40_DeCaritateState where
  ip := omega0IP
  ordoModalis := {
    necessariumAbsolute := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h.1
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  distDiscordiaEtOpinio := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualGravitasSchismatis := {
    simpliciter := fun x => x = .infidelitasContraFidem
    secundumQuid := fun r x =>
      r = ratio_ExCircumstantiaContemptus ∧ x = .schismaContraUnitatem
  }
  qualBellumInFestis := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_ExNecessitateSalutis ∧ x = .bellumIustumPublicum
  }
  qualInvidiaMortalis := {
    simpliciter := fun x => x = .invidiaUtTristitia
    secundumQuid := fun r x =>
      r = ratio_ExImperfectioneActus ∧ x = .invidiaUtTristitia
  }
  lexBelliIusti := {
    estOrdinatioRationis := omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis
    adBonumCommune := witnessUniverse.agents.length > 1
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := petrusViator ∈ witnessUniverse.agents
    praecipit := fun x => x = .bellumIustumPublicum
  }
  actusMoralis := .actusHumanus
  causalitasInvidiae := .perSe
  ordoSacramentalisSchismatici := .presbyter
  causalitasCharacteris := .causaInstrumentalis

  -- Quaestio 36 (De Invidia) grounded in Ω₀
  invidiaEstTristitiaDeAlienoBono :=
    petrusViator.personId ≠ paulusViator.personId ∧ witnessUniverse.agents.length > 1
  invidiaEstimatBonumAlienumUtMalumProprium :=
    paulusViator.graceAndHabits.charity = false ∧ petrusViator.graceAndHabits.charity = true
  invidiaEstIdemQuodZelusVelNemesis :=
    SpeciesTristitiaeDeAlienoBono.invidia = SpeciesTristitiaeDeAlienoBono.zelusVirtutis
  invidiaEstPeccatum :=
    paulusPresbyterSchismaticus.graceAndHabits.charity = false
  tristitiaExTimoreNocumentiEstInvidia :=
    SpeciesTristitiaeDeAlienoBono.timorNocumenti = SpeciesTristitiaeDeAlienoBono.invidia
  invidiaOpponiturCaritatiGaudereDeBono :=
    petrusViator.graceAndHabits.charity = true ∧ paulusViator.graceAndHabits.charity = false
  invidiaExGenereEstPeccatumMortale :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  invidiaEstSemperPeccatumVenialeTantum :=
    petrusViator = paulusViator
  invidiaPotestEsseVenialisExImperfectione :=
    omega0Ontologia.habetPotentiamPass petrusEntity ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  invidiaEstVitiumCapitale :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis
  invidiaNonHabetFilias :=
    FiliaInvidiae.susurratio = FiliaInvidiae.odium
  quinqueFiliaeInvidiaeOrdinatae := fun _ =>
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1

  -- Quaestio 37 (De Discordia) grounded in Ω₀
  discordiaEstPeccatum :=
    paulusViator.graceAndHabits.charity = false ∧ petrusViator ≠ paulusViator
  discordiaOpponiturConcordiaeVoluntatum :=
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    petrusViator.graceAndHabits.charity = true
  dissensioInOpinionePerAccidensEstDiscordia :=
    CausalitasModus.perAccidens = CausalitasModus.perSe
  discordiaEstFiliaInanisGloria :=
    omega0Ontologia.habetPotentiamPass paulusEntity
  humilitasFovetConcordiam :=
    paulusInCaritate.graceAndHabits.charity = true ∧
    paulusInCaritate.personId = paulusViator.personId
  discordiaOriturExSolaCaritate :=
    petrusViator.graceAndHabits.charity = false

  -- Quaestio 38 (De Contentione) grounded in Ω₀
  contentioEstContrarietasVerborum :=
    LocusVitiisCaritatis.contentioVerborum ≠ LocusVitiisCaritatis.discordiaVoluntatis
  contentioContraVeritatemEstMortale :=
    (stepActus paulusInCaritate false true).graceAndHabits.charity = false
  modestaDefensioVeritatisEstPeccatum :=
    omega0Ontologia.esseIdemCumEssentia petrusEntity
  contentioEstFiliaInanisGloria :=
    omega0Ontologia.gradus paulusEntity = .substantiaCompositaRationalis
  contentioInanisGloriaePropria :=
    petrusViator.personId ≠ paulusViator.personId
  contentioEstFiliaTemperantiae :=
    StatusViae.inVia = StatusViae.damnatus

  -- Quaestio 39 (De Schismate) grounded in Ω₀
  schismaEstSpecialePeccatum :=
    LocusVitiisCaritatis.schismaContraUnitatem ≠ LocusVitiisCaritatis.infidelitasContraFidem
  schismaScinditUnitatemEcclesiae :=
    paulusPresbyterSchismaticus.ecclesialBonds.jurisdiction = false ∧
    petrusViator.ecclesialBonds.jurisdiction = true
  schismaEstIdemSpecieQuodInfidelitas :=
    LocusVitiisCaritatis.schismaContraUnitatem = LocusVitiisCaritatis.infidelitasContraFidem
  infidelitasEstPerSeGraviorSchismate :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus paulusEntity
  schismaEstPerSeGraviusInfidelitate :=
    omega0Ontologia.gradus .deusActusPurus = omega0Ontologia.gradus paulusEntity
  schismaticiRetinentCharacteremOrdinis :=
    paulusPresbyterSchismaticus.characters.orders = some .presbyter
  schismaticiAmittuntPotestatemIurisdictionis :=
    paulusPresbyterSchismaticus.ecclesialBonds.jurisdiction = false
  schismaticiLiciteUtunturPotestateOrdinis :=
    paulusPresbyterSchismaticus.ecclesialBonds.jurisdiction = true
  schismaticiConveniensPuniunturExcommunicatione :=
    paulusPresbyterSchismaticus.ecclesialBonds.jurisdiction = false ∧
    paulusPresbyterSchismaticus.personId = paulusViator.personId
  excommunicatioRespondetScissioniUnitatis :=
    PotestasSpiritualis.potestasOrdinisSacramentalis ≠ PotestasSpiritualis.potestasIurisdictionis
  excommunicatioSchismaticorumEstIniqua :=
    petrusViator.ecclesialBonds.jurisdiction = false

  -- Quaestio 40 (De Bello) grounded in Ω₀
  aliquodBellumEstLiciteIustum :=
    petrusViator.ecclesialBonds.jurisdiction = true ∧ witnessUniverse.agents.length > 1
  omneBellumEstSemperPeccatum :=
    LocusVitiisCaritatis.bellumIustumPublicum = LocusVitiisCaritatis.mendaciumVelFraus
  requiriturAuctoritasPrincipis :=
    petrusViator.ecclesialBonds.jurisdiction = true
  requiriturCausaIusta :=
    petrusViator.graceAndHabits.acquiredJustice = true
  requiriturIntentioRectaAdPacem :=
    petrusViator.graceAndHabits.charity = true
  clericisEtEpiscopisEstIllicitumBellare :=
    petrusViator.characters.orders = some .presbyter ∧
    LocusVitiisCaritatis.militiaClericalis ≠ LocusVitiisCaritatis.bellumIustumPublicum
  clericisEstLiciteBellarePropriaManu :=
    LocusVitiisCaritatis.militiaClericalis = LocusVitiisCaritatis.bellumIustumPublicum
  clericiPossuntSpiritualiterConsulere :=
    petrusViator.characters.orders = some .presbyter ∧
    petrusViator.graceAndHabits.charity = true
  insidiaePerOccultationemSuntLicitae :=
    LocusVitiisCaritatis.insidiaeOccultatio ≠ LocusVitiisCaritatis.mendaciumVelFraus
  mendaciumVelFallereFidemEstLicitum :=
    LocusVitiisCaritatis.insidiaeOccultatio = LocusVitiisCaritatis.mendaciumVelFraus
  bellumInFestisLicitumExNecessitate :=
    witnessUniverse.agents.length > 1 ∧ omega0Ontologia.habetPotentiamPass paulusEntity
  bellumInFestisLicitumSineNecessitate :=
    petrusViator = paulusViator

  -- All 16 Disputatio topologies (including the 4 non-bijective articles)
  numObiectiones := fun aid =>
    if aid = id_II_II_q36_a1 ∨ aid = id_II_II_q36_a2 ∨ aid = id_II_II_q38_a1 ∨
       aid = id_II_II_q40_a1 ∨ aid = id_II_II_q40_a2 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q36_a1 ∨ aid = id_II_II_q36_a2 ∨ aid = id_II_II_q38_a1 ∨
       aid = id_II_II_q40_a1 ∨ aid = id_II_II_q40_a2 then 4
    else if aid = id_II_II_q36_a3 then 2
    else if aid = id_II_II_q39_a3 ∨ aid = id_II_II_q40_a3 ∨ aid = id_II_II_q40_a4 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q36_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q36_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q36_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q36_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q37_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q37_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q38_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q38_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q39_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q39_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q39_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q40_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q40_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q36_a3 ∧ obj = 2) ∨
    (aid = id_II_II_q39_a3 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q40_a3 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q40_a4 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3))
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q36_a3 ∨ aid = id_II_II_q39_a3 ∨ aid = id_II_II_q40_a3 ∨ aid = id_II_II_q40_a4

/-! ### Main Model-Satisfaction Proof -/

/--
@provenance st_id="II-II.q40.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Invidia", "Discordia", "Contentio", "Schisma", "BellumIustum"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ satisfies the full adjudicated RespondeoBody for ST II-II qq. 36-40."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q36_Q40_DeCaritate.RespondeoBody witnessState := by
  refine ⟨⟨omega0IP_0361_holds, omega0IP_0362_holds, omega0IP_0363_holds,
           omega0IP_0364_holds, omega0IP_0365_holds⟩, ?_⟩
  simp [body_q36, body_q37_q38, body_q39, body_q40, body_disputatio,
        witnessState, witnessUniverse, Ω₀,
        petrusViator, paulusViator, paulusInCaritate, paulusPresbyterSchismaticus,
        stepGratia, stepActus, stepSacramentum,
        petrusEntity, paulusEntity,
        omega0Ontologia, gradusOf, estLexVera,
        disputatio_q36_a1, disputatio_q36_a2, disputatio_q36_a3, disputatio_q36_a4,
        disputatio_q37_a1, disputatio_q37_a2,
        disputatio_q38_a1, disputatio_q38_a2,
        disputatio_q39_a1, disputatio_q39_a2, disputatio_q39_a3, disputatio_q39_a4,
        disputatio_q40_a1, disputatio_q40_a2, disputatio_q40_a3, disputatio_q40_a4,
        id_II_II_q36_a1, id_II_II_q36_a2, id_II_II_q36_a3, id_II_II_q36_a4,
        id_II_II_q37_a1, id_II_II_q37_a2,
        id_II_II_q38_a1, id_II_II_q38_a2,
        id_II_II_q39_a1, id_II_II_q39_a2, id_II_II_q39_a3, id_II_II_q39_a4,
        id_II_II_q40_a1, id_II_II_q40_a2, id_II_II_q40_a3, id_II_II_q40_a4,
        ratio_ExImperfectioneActus, ratio_ExCircumstantiaContemptus,
        ratio_ExNecessitateSalutis]

/-! ### Non-Triviality Witnesses (`|D| > 1`) -/

/--
@non_trivial_witness
Proves that the model domain over `Ω₀` is strictly non-trivial (`|D| > 1`):
`petrusViator` and `paulusViator` are distinct rational agents with distinct `personId`s,
`witnessUniverse.agents.length > 1`, `petrusEntity` and `paulusEntity` are distinct
`EntitasUniversi` inhabitants, `paulusInCaritate` and `paulusPresbyterSchismaticus`
witness distinct moral/sacramental transitions of Paul, and the vices/powers taxonomies
are non-degenerate.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusEntity ≠ paulusEntity ∧
    paulusInCaritate ≠ paulusViator ∧
    paulusPresbyterSchismaticus ≠ paulusInCaritate ∧
    SpeciesTristitiaeDeAlienoBono.invidia ≠ SpeciesTristitiaeDeAlienoBono.zelusVirtutis ∧
    PotestasSpiritualis.potestasOrdinisSacramentalis ≠ PotestasSpiritualis.potestasIurisdictionis := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Distinctness of ontological grades separating God, angels, rational agents, and irrational creatures. -/
theorem witness_non_trivial_grades :
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus angelusEntity ∧
    omega0Ontologia.gradus angelusEntity ≠ omega0Ontologia.gradus petrusEntity ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus panisEntity := by
  decide

end FormalSumma.Models.II_II_Q36_Q40_DeCaritateModel
