import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q32_Q35_DeCaritate

/-!
@provenance st_id="II-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Eleemosyna", "Misericordia", "Superfluum", "Necessarium", "Iustitia", "Restitutio", "CorrectioFraterna", "Correptio", "Fama", "Odium", "Invidia", "Acedia", "Tristitia", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "StatusViae"]
@english_summary "Adversarial model witness instantiating the adjudicated ST II-II qq. 32-35 state (II_II_Q32_Q35_DeCaritateState) directly over the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse), linking rational agents (petrusViator, paulusViator), omega0Ontologia, ImplicitPremises IP-0321..IP-0351, and all 28 Disputatio graphs with constructive satisfiability and non-triviality proofs."
-/
namespace FormalSumma.Models.II_II_Q32_Q35_DeCaritateModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q32_Q35_DeCaritate
open FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate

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

/-- Definitional `omega0Ontologia` grade proofs grounding God, angels, rational agents, and corporeal goods. -/
theorem witness_deus_gradus :
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus := rfl

theorem witness_petrus_gradus :
    omega0Ontologia.gradus petrusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_paulus_gradus :
    omega0Ontologia.gradus paulusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_panis_gradus :
    omega0Ontologia.gradus panisEntity = GradusEntis.substantiaCorporeaBruta := rfl

/-- Grace-infusion step elevating Paul into charity while preserving his `personId` in `Ω₀`. -/
def paulusInCaritate : RationalAgentState :=
  stepGratia paulusViator

/-- Mortal-sin step for Peter stripping charity while preserving indelible characters. -/
def petrusPostPeccatum : RationalAgentState :=
  stepActus petrusViator false true

theorem witness_stepGratia_preserves_paulus_id :
    paulusInCaritate.personId = paulusViator.personId := rfl

theorem witness_stepActus_preserves_petrus_chars :
    petrusPostPeccatum.characters = petrusViator.characters := rfl

/-! ### Explicit Implicit Premises (`IP-0321` .. `IP-0351`) Grounded over `Ω₀` -/

/--
@provenance st_id="II-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Eleemosyna", "CorrectioFraterna", "Odium", "Acedia", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "StatusViae"]
@english_summary "Non-vacuous ImplicitPremisesII_II_Q32_Q35_DeCaritate witness coupling IP-0321..IP-0351 directly to Ω₀ agents (petrusViator, paulusViator), omega0Ontologia grades, and Kernel distinctions."
-/
def omega0IP : ImplicitPremisesII_II_Q32_Q35_DeCaritate where
  ip_0321_caritas_elicita_et_primatus_boni_spiritualis :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    ∃ (P : QualifiedPred LocusCaritatis Ratio),
      ¬ P.simpliciter .eleemosynaCorporalis ∧
      P.secundumQuid ratio_MedianteMisericordia .eleemosynaCorporalis
  ip_0322_praeceptum_affirmativum_superflua_et_iustitia :=
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    petrusViator.graceAndHabits.acquiredJustice = true
  ip_0331_correctio_fraterna_ordo_et_prudentia :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    petrusViator ≠ paulusViator ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_0341_odium_per_accidens_et_ratio_boni :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    (∃ (D : DistinctioReEtRatione LocusCaritatis),
      D.idemRe .proximusPersona .proximusPersona ∧
      D.differensRatione .proximusPersona .proximusCulpa) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos)
  ip_0351_acedia_tristitia_de_bono_divino :=
    petrusViator.statusViae = StatusViae.inVia ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus .deusActusPurus

theorem omega0IP_0321_holds : omega0IP.ip_0321_caritas_elicita_et_primatus_boni_spiritualis := by
  refine ⟨by decide, rfl,
          ⟨fun x => x = .deusIpse,
           fun r x => r = ratio_MedianteMisericordia ∧ x = .eleemosynaCorporalis⟩,
          by decide, ⟨rfl, rfl⟩⟩

theorem omega0IP_0322_holds : omega0IP.ip_0322_praeceptum_affirmativum_superflua_et_iustitia := by
  refine ⟨fun {_} _ hl => ⟨hl.1, hl.2.1⟩, by decide, rfl⟩

theorem omega0IP_0331_holds : omega0IP.ip_0331_correctio_fraterna_ordo_et_prudentia :=
  ⟨by decide, omega0_non_trivial_agents, conveniens_non_est_necessariumAbsolute⟩

theorem omega0IP_0341_holds : omega0IP.ip_0341_odium_per_accidens_et_ratio_boni := by
  refine ⟨rfl, ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩, perSeNotum_quoadSe_non_semper_quoadNos⟩
  decide

theorem omega0IP_0351_holds : omega0IP.ip_0351_acedia_tristitia_de_bono_divino := by
  refine ⟨rfl, by decide, ?_⟩
  decide

/-! ### Canonical `II_II_Q32_Q35_DeCaritateState` Witness Instantiated over `Ω₀` -/

/--
@provenance st_id="II-II.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Eleemosyna", "CorrectioFraterna", "Odium", "Acedia", "StatusViae"]
@english_summary "Constructive witness state for ST II-II qq. 32-35 instantiated directly over Ω₀, linking almsgiving, fraternal correction, hatred, and sloth to petrusViator, paulusViator, paulusInCaritate, petrusPostPeccatum, and omega0Ontologia across all 28 Disputatio topologies."
-/
def witnessState : FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.II_II_Q32_Q35_DeCaritateState where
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
  distNaturaEtCulpa := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualEleemosynaCaritatis := {
    simpliciter := fun x => x = .deusIpse
    secundumQuid := fun r x =>
      r = ratio_MedianteMisericordia ∧ x = .eleemosynaCorporalis
  }
  qualPrimatusCorporalis := {
    simpliciter := fun x => x = .eleemosynaSpiritualis
    secundumQuid := fun r x =>
      r = ratio_ExExtremaNecessitate ∧ x = .eleemosynaCorporalis
  }
  qualEffectusSpiritualis := {
    simpliciter := fun x => x = .eleemosynaSpiritualis
    secundumQuid := fun r x =>
      r = ratio_ExRadiceCaritatis ∧ x = .eleemosynaCorporalis
  }
  qualCorrectioPraelati := {
    simpliciter := fun x => x = .subditus
    secundumQuid := fun r x =>
      r = ratio_AdmonitioneReverenti ∧ x = .praelatus
  }
  qualGravitasOdiiProximi := {
    simpliciter := fun x => x = .deusIpse
    secundumQuid := fun r x =>
      r = ratio_ExParteAversionisInternae ∧ x = .proximusPersona
  }
  qualAcediaMortalis := {
    simpliciter := fun x => x = .acediaConsensa
    secundumQuid := fun r x =>
      r = ratio_SineConsensuRationis ∧ x = .acediaSensualitatis
  }
  statusOdiiDei := {
    quoadSe := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    quoadNos := omega0Ontologia.esseIdemCumEssentia petrusEntity
  }
  mediumEleemosynae := .mediumRationis
  mediumRestitutionis := .mediumRei
  causalitasOdiiDei := .perAccidens
  statusViaAcediae := petrusViator.statusViae

  -- Quaestio 32 (De Eleemosyna) grounded in Ω₀
  eleemosynaEstActusCaritatisMedianteMisericordia :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator ∈ witnessUniverse.agents
  eleemosynaEstActusElicitusCaritatisImmediate :=
    LocusCaritatis.eleemosynaCorporalis = LocusCaritatis.deusIpse
  enumeratioSeptemEtSeptemEleemosynarumConveniens :=
    LocusCaritatis.eleemosynaSpiritualis ≠ LocusCaritatis.eleemosynaCorporalis ∧
    witnessUniverse.agents.length > 1
  corporalesEtSpiritualesRespondantDefectibus :=
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta ∧
    omega0Ontologia.gradus paulusEntity = .substantiaCompositaRationalis
  eleemosynaSpiritualisPotiorSimpliciter :=
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus panisEntity
  eleemosynaCorporalisPotiorSimpliciter :=
    omega0Ontologia.gradus panisEntity = .substantiaCompositaRationalis
  eleemosynaCorporalisHabetEffectumSpiritualemExCaritate :=
    petrusViator.graceAndHabits.charity = true ∧
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  eleemosynaCorporalisHabetEffectumSpiritualemExMateriaSola :=
    omega0Ontologia.materiaPrima .deusActusPurus
  eleemosynaSubPraeceptoAffirmativo :=
    paulusInCaritate.graceAndHabits.charity = true
  praeceptumObligatExSuperfluoEtExtremaNecessitate :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  dandumDeNecessarioStatusExConsilio :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    petrusViator.graceAndHabits.infusedVirtues = true
  dandumDeNecessarioNaturaeRegulariter :=
    petrusViator.personId = paulusViator.personId
  iniusteAcquisitumCumDebitoRestitutionisNonDandum :=
    petrusViator.graceAndHabits.acquiredJustice = true
  restitutioIustitiaePraeceditEleemosynam :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis
  subditusPotestDareDePeculioVelExtremaNecessitate :=
    paulusViator.statusViae = .inVia
  subditusPotestDareBonaDominiSineLicentiaRegulariter :=
    paulusViator.ecclesialBonds.jurisdiction = true
  magisConiunctisPerSePotiusDandaEleemosyna :=
    petrusViator ≠ paulusViator ∧ petrusViator.graceAndHabits.charity = true
  ordoProximitatisCeditExtremaeNecessitati :=
    paulusViator.statusViae = .inVia ∧ witnessUniverse.agents.length = 2
  eleemosynaDandaAbundanterSecundumRationem :=
    petrusViator.graceAndHabits.synderesis = true ∧
    petrusViator.graceAndHabits.charity = true
  prodigalitasInEleemosynaEstLaudabilis :=
    paulusViator.graceAndHabits.charity = true

  -- Quaestio 33 (De Correctione Fraterna) grounded in Ω₀
  correctioFraternaEstActusCaritatis :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.personId ≠ paulusViator.personId
  correctioFraternaIdemCumCorreptioIustitiae :=
    ModusCorrectionis.correctioFraternaCaritatis = ModusCorrectionis.correptioPraelatiIustitiae
  correctioFraternaEstSubPraeceptoAffirmativo :=
    petrusViator.statusViae = .inVia ∧ petrusViator.graceAndHabits.charity = true
  obligatSemperEtAdSemperSineOpportunitate :=
    petrusViator = paulusViator
  correctioCaritativaOmniumEst :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusInCaritate.graceAndHabits.charity = true
  correptioCoactivaSolorumPraelatorum :=
    petrusViator.ecclesialBonds.jurisdiction = true ∧
    paulusViator.ecclesialBonds.jurisdiction = false
  subditusDebetCorrigerePraelatumCumReverentia :=
    LocusCaritatis.subditus ≠ LocusCaritatis.praelatus ∧
    paulusViator.graceAndHabits.synderesis = true
  subditusHabetCoactionemSuperPraelatum :=
    paulusViator.ecclesialBonds.jurisdiction = true
  peccatorPotestCorrigereCumHumilitate :=
    paulusViator ∈ witnessUniverse.agents ∧ paulusViator.graceAndHabits.synderesis = true
  peccatorFitMinusIdoneusPropterScandalum :=
    petrusPostPeccatum.graceAndHabits.charity = false
  peccatumTollitOmnemPotestatemCorrigendi :=
    paulusViator.graceAndHabits.synderesis = false
  omittendaCorrectioSiProbabiliterFitDeterior :=
    paulusViator.statusViae = .inVia ∧ petrusViator.graceAndHabits.charity = true
  semperCorrigendumEtiamCumCertaDeterioratione :=
    petrusViator.ecclesialBonds.matrimony = true
  secretaAdmonitioPraeceditDenuntiationemInOccultis :=
    LocusCaritatis.proximusPersona ≠ LocusCaritatis.proximusCulpa
  famaProximiCustodiendaQuantumPossibile :=
    paulusViator.statusViae = .inVia ∧
    omega0Ontologia.gradus paulusEntity = .substantiaCompositaRationalis
  testiumInductioPraeceditDenuntiationemPublicam :=
    witnessUniverse.agents.length > 1
  denuntiatioPublicaStatimSineTestibusInOccultis :=
    witnessUniverse.agents.length = 1

  -- Quaestio 34 (De Odio) grounded in Ω₀
  deusOdioHaberiPotestPerAccidensInVia :=
    petrusViator.statusViae = .inVia ∧
    CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  deusOdioHaberiPotestAbIntuentibusEssentiam :=
    StatusViae.comprehensorBeatus = StatusViae.inVia
  odiumDeiEstMaximumPeccatorum :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    petrusPostPeccatum.graceAndHabits.charity = false
  odiumDeiEstMinusInfidelitate :=
    LocusCaritatis.deusIpse = LocusCaritatis.proximusPersona
  odiumNaturaeProximiSemperEstPeccatum :=
    omega0Ontologia.formaSubstantialis paulusEntity ∧
    LocusCaritatis.proximusPersona ≠ LocusCaritatis.proximusCulpa
  odiumCulpaeProximiEstVirtuosum :=
    LocusCaritatis.proximusCulpa ≠ LocusCaritatis.proximusPersona ∧
    petrusViator.graceAndHabits.charity = true
  odiumProximiNonEstMaximumQuoadNocumentumExternum :=
    paulusViator.personId ≠ petrusViator.personId
  odiumProximiEstMaximumExParteAversionisInternae :=
    petrusPostPeccatum.graceAndHabits.charity = false ∧
    petrusViator.graceAndHabits.charity = true
  odiumEstVitiumCapitale :=
    petrusPostPeccatum.graceAndHabits.charity = true
  odiumEstUltimaParsAversionisNonPrincipium :=
    petrusPostPeccatum.graceAndHabits.sanctifyingGrace = false
  odiumProximiOriturExInvidia :=
    petrusViator ≠ paulusViator ∧ paulusViator.graceAndHabits.charity = false
  invidiaApprehenditBonumProximiUtMalumProprium :=
    petrusViator.graceAndHabits.charity = true ∧
    paulusViator.graceAndHabits.charity = false

  -- Quaestio 35 (De Acedia) grounded in Ω₀
  acediaEstTristitiaVoluntariaDeBonoDivino :=
    petrusViator.statusViae = .inVia ∧
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  acediaEstPeccatum :=
    petrusPostPeccatum.graceAndHabits.charity = false
  acediaEstSpecialeVitium :=
    LocusCaritatis.acediaConsensa ≠ LocusCaritatis.acediaSensualitatis
  acediaOpponiturGaudioCaritatis :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusPostPeccatum.graceAndHabits.charity = false
  acediaEstMortaleExGenereSuo :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  acediaSineConsensuRationisEstVenialis :=
    (stepActus petrusViator false false).graceAndHabits.charity = true
  acediaEstVitiumCapitale :=
    petrusViator.statusViae = .inVia ∧
    omega0Ontologia.habetPotentiamPass petrusEntity
  fugaTristitiaeGeneratMultaPeccata :=
    witnessUniverse.agents.length > 1 ∧
    petrusViator.statusViae = .inVia

  -- All 28 Disputatio topologies (including the 7 non-bijective articles)
  numObiectiones := fun aid =>
    if aid = id_II_II_q33_a7 then 5
    else if aid = id_II_II_q32_a1 ∨ aid = id_II_II_q32_a2 ∨ aid = id_II_II_q32_a5 ∨
            aid = id_II_II_q32_a8 ∨ aid = id_II_II_q33_a2 ∨ aid = id_II_II_q33_a8 ∨
            aid = id_II_II_q35_a1 then 4
    else if aid = id_II_II_q34_a4 then 2
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q34_a4 then 2 else 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q33_a7 then 5
    else if aid = id_II_II_q32_a2 ∨ aid = id_II_II_q32_a5 ∨ aid = id_II_II_q33_a2 ∨
            aid = id_II_II_q33_a8 ∨ aid = id_II_II_q35_a1 then 4
    else if aid = id_II_II_q33_a5 then 1
    else if aid = id_II_II_q32_a6 ∨ aid = id_II_II_q34_a4 ∨ aid = id_II_II_q35_a2 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q32_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a9 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q32_a10 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q33_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q33_a5 ∧ (res = 1 ∧ obj = 1 ∧ mode = .refutedPremise)) ∨
    (aid = id_II_II_q33_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q33_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q34_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q34_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q34_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q34_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q34_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q35_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q35_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q35_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q32_a1 ∧ obj = 3) ∨
    (aid = id_II_II_q32_a6 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q32_a8 ∧ obj = 4) ∨
    (aid = id_II_II_q33_a5 ∧ (obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q34_a4 ∧ (obj = 1 ∨ obj = 2)) ∨
    (aid = id_II_II_q35_a2 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3))
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q32_a1 ∨ aid = id_II_II_q32_a6 ∨ aid = id_II_II_q32_a8 ∨
    aid = id_II_II_q33_a3 ∨ aid = id_II_II_q33_a5 ∨ aid = id_II_II_q34_a4 ∨
    aid = id_II_II_q35_a2

/-! ### Main Model-Satisfaction Proof -/

/--
@provenance st_id="II-II.q35.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Eleemosyna", "CorrectioFraterna", "Odium", "Acedia"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ satisfies the full adjudicated RespondeoBody for ST II-II qq. 32-35."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q32_Q35_DeCaritate.RespondeoBody witnessState := by
  refine ⟨⟨omega0IP_0321_holds, omega0IP_0322_holds, omega0IP_0331_holds,
           omega0IP_0341_holds, omega0IP_0351_holds⟩, ?_⟩
  simp [body_q32, body_q33, body_q34, body_q35, body_disputatio,
        witnessState, witnessUniverse, Ω₀,
        petrusViator, paulusViator, paulusInCaritate, petrusPostPeccatum,
        stepGratia, stepActus,
        petrusEntity, paulusEntity, angelusEntity, panisEntity,
        omega0Ontologia, gradusOf,
        disputatio_q32_a1, disputatio_q32_a2, disputatio_q32_a3,
        disputatio_q32_a4, disputatio_q32_a5, disputatio_q32_a6,
        disputatio_q32_a7, disputatio_q32_a8, disputatio_q32_a9,
        disputatio_q32_a10,
        disputatio_q33_a1, disputatio_q33_a2, disputatio_q33_a3,
        disputatio_q33_a4, disputatio_q33_a5, disputatio_q33_a6,
        disputatio_q33_a7, disputatio_q33_a8,
        disputatio_q34_a1, disputatio_q34_a2, disputatio_q34_a3,
        disputatio_q34_a4, disputatio_q34_a5, disputatio_q34_a6,
        disputatio_q35_a1, disputatio_q35_a2, disputatio_q35_a3,
        disputatio_q35_a4,
        id_II_II_q32_a1, id_II_II_q32_a2, id_II_II_q32_a3,
        id_II_II_q32_a4, id_II_II_q32_a5, id_II_II_q32_a6,
        id_II_II_q32_a7, id_II_II_q32_a8, id_II_II_q32_a9,
        id_II_II_q32_a10,
        id_II_II_q33_a1, id_II_II_q33_a2, id_II_II_q33_a3,
        id_II_II_q33_a4, id_II_II_q33_a5, id_II_II_q33_a6,
        id_II_II_q33_a7, id_II_II_q33_a8,
        id_II_II_q34_a1, id_II_II_q34_a2, id_II_II_q34_a3,
        id_II_II_q34_a4, id_II_II_q34_a5, id_II_II_q34_a6,
        id_II_II_q35_a1, id_II_II_q35_a2, id_II_II_q35_a3,
        id_II_II_q35_a4,
        ratio_MedianteMisericordia, ratio_ExExtremaNecessitate,
        ratio_ExRadiceCaritatis, ratio_AdmonitioneReverenti,
        ratio_ExParteAversionisInternae, ratio_SineConsensuRationis]

/-! ### Non-Triviality Witnesses (`|D| > 1`) -/

/--
@non_trivial_witness
Proves that the model domain over `Ω₀` is strictly non-trivial (`|D| > 1`):
`petrusViator` and `paulusViator` are distinct rational agents with distinct `personId`s,
`witnessUniverse.agents.length > 1`, `petrusEntity` and `paulusEntity` are distinct
`EntitasUniversi` inhabitants, `paulusInCaritate` strictly changes Paul's grace ledger,
`petrusPostPeccatum` strictly loses charity under mortal sin, and the charity loci
and virtue means are non-degenerate.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusEntity ≠ paulusEntity ∧
    paulusInCaritate ≠ paulusViator ∧
    petrusPostPeccatum ≠ petrusViator ∧
    LocusCaritatis.proximusPersona ≠ LocusCaritatis.proximusCulpa ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Distinctness of ontological grades separating God, angels, rational agents, and corporeal alms. -/
theorem witness_non_trivial_grades :
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus angelusEntity ∧
    omega0Ontologia.gradus angelusEntity ≠ omega0Ontologia.gradus petrusEntity ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus panisEntity := by
  decide

end FormalSumma.Models.II_II_Q32_Q35_DeCaritateModel
