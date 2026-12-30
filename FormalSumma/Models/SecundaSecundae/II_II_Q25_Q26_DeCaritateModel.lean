import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q25_Q26_DeCaritate

/-!
@provenance st_id="II-II.q25.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorConcupiscentiae", "Beatitudo", "Ratio", "Natura", "Habitus", "Virtus", "BonumCommune", "StatusViae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Participatio", "IdemRe", "DifferensRatione", "Conveniens", "GradusEntis", "ActusPurus"]
@english_summary "Adversarial model witness instantiating the adjudicated ST II-II qq. 25-26 state (II_II_Q25_Q26_DeCaritateState) directly over the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse), linking rational agents (petrusViator, paulusViator), omega0Ontologia, ImplicitPremises IP-0251..IP-0255, and all 25 Disputatio graphs with constructive satisfiability and non-triviality proofs."
-/
namespace FormalSumma.Models.II_II_Q25_Q26_DeCaritateModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q25_Q26_DeCaritate
open FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate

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

/-- Definitional `omega0Ontologia` grade proofs grounding God, angels, rational agents, and irrational creatures. -/
theorem witness_deus_gradus :
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus := rfl

theorem witness_angelus_gradus :
    omega0Ontologia.gradus angelusEntity = GradusEntis.substantiaSeparataAngelus := rfl

theorem witness_petrus_gradus :
    omega0Ontologia.gradus petrusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_paulus_gradus :
    omega0Ontologia.gradus paulusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_panis_gradus :
    omega0Ontologia.gradus panisEntity = GradusEntis.substantiaCorporeaBruta := rfl

/-- Grace-infusion step elevating Paul into charity while preserving his `personId` in `Ω₀`. -/
def paulusInCaritate : RationalAgentState :=
  stepGratia paulusViator

theorem witness_stepGratia_preserves_paulus_id :
    paulusInCaritate.personId = paulusViator.personId := rfl

/-! ### Explicit Implicit Premises (`IP-0251` .. `IP-0255`) Grounded over `Ω₀` -/

/--
@provenance st_id="II-II.q25.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorConcupiscentiae", "Beatitudo", "Ratio", "Natura", "Habitus", "BonumCommune", "StatusViae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Non-vacuous ImplicitPremisesII_II_Q25_Q26_DeCaritate witness coupling IP-0251..IP-0255 directly to Ω₀ agents (petrusViator, paulusViator), omega0Ontologia grades, and Kernel distinctions."
-/
def omega0IP : ImplicitPremisesII_II_Q25_Q26_DeCaritate where
  ip_0251_unitas_habitus_et_ratio_diligendi :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus ∧
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    ∃ (D : DistinctioReEtRatione LocusCaritatis),
      D.idemRe .deusIpse .proximusIustus ∧
      D.differensRatione .deusIpse .proximusIustus
  ip_0252_amicitia_beatitudinis_vs_concupiscentia :=
    petrusViator.graceAndHabits.charity = true ∧
    StatusViae.inVia ≠ StatusViae.damnatus ∧
    StatusViae.comprehensorBeatus ≠ StatusViae.damnatus ∧
    omega0Ontologia.gradus angelusEntity = .substantiaSeparataAngelus
  ip_0253_prioritas_unitatis_et_duplicis_hominis :=
    petrusViator.personId ≠ paulusViator.personId ∧
    witnessUniverse.agents.length > 1 ∧
    ∃ (P : QualifiedPred LocusCaritatis Ratio),
      ¬ P.simpliciter .proximusPeccator ∧
      P.secundumQuid ratio_SecundumSensibilemNaturam .proximusPeccator
  ip_0254_ordo_ad_principium_et_pars_totum :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    paulusInCaritate.graceAndHabits.charity = true ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune)
  ip_0255_duplex_mensura_affectus_et_benefactoris :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    MensuraCaritatis.exParteObiecti ≠ MensuraCaritatis.exParteDiligentis ∧
    petrusViator ≠ paulusViator

theorem omega0IP_0251_holds : omega0IP.ip_0251_unitas_habitus_et_ratio_diligendi := by
  refine ⟨rfl, rfl, ⟨fun a b => (a = .deusIpse ∧ b = .proximusIustus) ∨ a = b,
                  fun a b => a ≠ b⟩, Or.inl ⟨rfl, rfl⟩, ?_⟩
  decide

theorem omega0IP_0252_holds : omega0IP.ip_0252_amicitia_beatitudinis_vs_concupiscentia := by
  refine ⟨rfl, ?_, ?_, rfl⟩ <;> decide

theorem omega0IP_0253_holds : omega0IP.ip_0253_prioritas_unitatis_et_duplicis_hominis := by
  refine ⟨by decide, by decide,
          ⟨fun _ => False, fun r x => r = ratio_SecundumSensibilemNaturam ∧ x = .proximusPeccator⟩,
          id, ⟨rfl, rfl⟩⟩

theorem omega0IP_0254_holds : omega0IP.ip_0254_ordo_ad_principium_et_pars_totum := by
  refine ⟨rfl, rfl, ?_⟩
  intro _ _ hl
  exact hl.2.1

theorem omega0IP_0255_holds : omega0IP.ip_0255_duplex_mensura_affectus_et_benefactoris := by
  refine ⟨by decide, by decide, by decide⟩

/-! ### Canonical `II_II_Q25_Q26_DeCaritateState` Witness Instantiated over `Ω₀` -/

/--
@provenance st_id="II-II.q25.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorConcupiscentiae", "Beatitudo", "Ratio", "Natura", "Habitus", "StatusViae"]
@english_summary "Constructive witness state for ST II-II qq. 25-26 instantiated directly over Ω₀, linking charity habitus and beatitude fellowship to petrusViator, paulusViator, paulusInCaritate, and omega0Ontologia across all 25 Disputatio topologies."
-/
def witnessState : FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.II_II_Q25_Q26_DeCaritateState where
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
  distHabitusDeiEtProximi := {
    idemRe := fun a b => (a = .deusIpse ∧ b = .proximusIustus) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  distNaturaEtCulpa := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualCaritasIrrationalium := {
    simpliciter := fun x => x = .deusIpse ∨ x = .proximusIustus
    secundumQuid := fun r x => r = ratio_ExConcupiscentia ∧ x = .creaturaIrrationalis
  }
  qualAmorSuiPeccatorum := {
    simpliciter := fun x => x = .proximusIustus
    secundumQuid := fun r x => r = ratio_SecundumSensibilemNaturam ∧ x = .proximusPeccator
  }
  qualPraecedentiaSanguinis := {
    simpliciter := fun x => x = .pater ∨ x = .mater ∨ x = .filius
    secundumQuid := fun r x => r = ratio_SecundumAliamNecessitudinem ∧ x = .proximusIustus
  }
  statusLoci := fun x =>
    match x with
    | .angelusBeatus => .comprehensorBeatus
    | .daemonDamnatus => .damnatus
    | _ => .inVia
  modusAmorisLoci := fun x =>
    match x with
    | .habitusCaritatis => .amorConcupiscentiae
    | .creaturaIrrationalis => .amorConcupiscentiae
    | .corpusProprium => .amorConcupiscentiae
    | _ => .amorAmicitiae
  causalitasPaterna := .perSe

  -- Quaestio 25 (De Obiecto Caritatis) grounded in Ω₀
  caritasExtenditAdProximum :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  solusDeusSineProximoDiligendus :=
    petrusViator.personId = paulusViator.personId
  ratioDiligendiProximumEstDeus :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  unusHabitusCaritatisDeiEtProximi :=
    petrusViator.graceAndHabits.charity = true
  caritasEstExCaritateDiligenda :=
    paulusInCaritate.graceAndHabits.charity = true
  caritasDiligiturAmoreAmicitiae :=
    ModusAmoris.amorConcupiscentiae = ModusAmoris.amorAmicitiae
  caritasDiligiturUtBonumQuoDiligimus :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    petrusViator.graceAndHabits.charity = true
  irrationalesDiligunturAmoreAmicitiae :=
    omega0Ontologia.gradus panisEntity = .substantiaCompositaRationalis
  irrationalesDiligunturAdHonoremDei :=
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta ∧
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  homoDebetSeipsumDiligereExCaritate :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    petrusViator.graceAndHabits.charity = true
  unitasCumSeipsoPriorUnioneCumAltero :=
    petrusViator.personId = petrusViator.personId ∧
    petrusViator.personId ≠ paulusViator.personId
  corpusPropriumSecundumNaturamDiligendum :=
    omega0Ontologia.formaSubstantialis petrusEntity ∧
    omega0Ontologia.materiaPrima petrusEntity
  corruptioCulpaeInCorporeDiligenda :=
    paulusViator.graceAndHabits.charity = true
  peccatoresDiligendiSecundumNaturam :=
    omega0Ontologia.gradus paulusEntity = .substantiaCompositaRationalis ∧
    paulusViator.statusViae = .inVia
  peccatoresDiligendiSecundumCulpam :=
    paulusViator.graceAndHabits.sanctifyingGrace = true
  peccatoresSeipsosDiliguntSimpliciter :=
    paulusViator.graceAndHabits.infusedVirtues = true
  peccatoresSeipsosDiliguntSecundumQuid :=
    paulusViator.graceAndHabits.synderesis = true
  inimiciDiligendiInCommuniEtPraeparatione :=
    paulusViator ∈ witnessUniverse.agents ∧ paulusViator.statusViae = .inVia
  inimiciDiligendiInquantumInimici :=
    StatusViae.inVia = StatusViae.damnatus
  signaCommuniaInimicisNonSubtrahenda :=
    witnessUniverse.agents.length > 1
  signaSpecialiaSemperNecessariaAdSalutem :=
    petrusViator = paulusViator
  signaSpecialiaInNecessitateDebita :=
    petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
  angeliExCaritateDiligendi :=
    omega0Ontologia.gradus angelusEntity = .substantiaSeparataAngelus
  angeliSociiBeatitudinis :=
    omega0Ontologia.formaSubstantialis angelusEntity ∧
    StatusViae.comprehensorBeatus ≠ StatusViae.damnatus
  daemonesExCaritateDiligendi :=
    StatusViae.damnatus = StatusViae.comprehensorBeatus
  obstinatioDaemonumExcluditBeatitudinem :=
    StatusViae.damnatus ≠ StatusViae.inVia ∧
    StatusViae.damnatus ≠ StatusViae.comprehensorBeatus
  enumeratioQuattuorDiligendorumConveniens :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus ∧
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    omega0Ontologia.gradus paulusEntity = .substantiaCompositaRationalis ∧
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  quattuorDiligendaSuntDeusIpseEtProximusEtCorpus :=
    LocusCaritatis.deusIpse ≠ LocusCaritatis.homoIpse ∧
    LocusCaritatis.proximusIustus ≠ LocusCaritatis.corpusProprium

  -- Quaestio 26 (De Ordine Caritatis) grounded in Ω₀
  estOrdoInCaritate :=
    petrusViator.graceAndHabits.charity = true ∧ witnessUniverse.agents.length = 2
  ordoSecundumRelationemAdPrincipium :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  deusDiligendusPlusQuamProximus :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus paulusEntity
  proximusPerParticipationemBeatitudinis :=
    omega0Ontologia.habetPotentiamPass paulusEntity
  deusDiligendusPlusQuamSeipsum :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    omega0Ontologia.habetPotentiamPass petrusEntity
  parsAmatTotumPlusQuamSeipsam :=
    petrusViator ∈ witnessUniverse.agents ∧ witnessUniverse.agents.length > 1
  seipsumPlusQuamProximumQuoadSpiritualia :=
    petrusViator.personId ≠ paulusViator.personId ∧
    petrusViator.graceAndHabits.sanctifyingGrace = true
  licetPeccareProProximo :=
    omega0Ontologia.esseIdemCumEssentia petrusEntity
  proximusDiligendusPlusQuamCorpus :=
    omega0Ontologia.gradus paulusEntity ≠ omega0Ontologia.gradus panisEntity
  corpusDiligendumPlusQuamProximum :=
    omega0Ontologia.gradus paulusEntity = .substantiaCorporeaBruta
  unusProximusDiligendusPlusQuamAlter :=
    petrusViator ≠ paulusViator
  omnesProximiAequaliterDiligendiAffectu :=
    petrusViator.ecclesialBonds = paulusViator.ecclesialBonds
  melioriOptandumMaiusBonumExObiecto :=
    petrusViator.graceAndHabits.charity = true ∧
    paulusViator.graceAndHabits.charity = false
  coniunctusDiligiturIntensiusExDiligente :=
    petrusViator.ecclesialBonds.jurisdiction = true ∨ paulusViator.ecclesialBonds.matrimony = true
  meliorSemperIntensiusDiligitur :=
    MensuraCaritatis.exParteObiecti = MensuraCaritatis.exParteDiligentis
  consanguineiSimpliciterMagisDiligendi :=
    LocusCaritatis.pater ≠ LocusCaritatis.proximusIustus
  aliaeNecessitudinesInSuoGenere :=
    paulusViator.ecclesialBonds.matrimony = true
  paterMagisDiligendusUtPrincipium :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  filiusDiligiturIntensiusUtOpusProprium :=
    LocusCaritatis.pater ≠ LocusCaritatis.filius
  paterPlusPerSeSecundumRationemPrincipii :=
    LocusCaritatis.pater ≠ LocusCaritatis.mater
  materPlusSecundumAffectumLaboris :=
    LocusCaritatis.mater ≠ LocusCaritatis.pater
  parentesMagisUtPrincipiumEtReverentia :=
    LocusCaritatis.pater ≠ LocusCaritatis.uxor
  uxorMagisSecundumConiunctionemIntensius :=
    paulusViator.ecclesialBonds.matrimony = true ∧
    LocusCaritatis.uxor ≠ LocusCaritatis.mater
  benefactorMagisExDebitoGratitudinis :=
    LocusCaritatis.benefactor ≠ LocusCaritatis.beneficiatus
  benefactorDiligitBeneficiatumIntensius :=
    LocusCaritatis.beneficiatus ≠ LocusCaritatis.benefactor
  ordoCaritatisManetInPatria :=
    StatusViae.comprehensorBeatus ≠ StatusViae.damnatus ∧
    omega0Ontologia.gradus angelusEntity = .substantiaSeparataAngelus
  ordoCaritatisCessatInPatria :=
    StatusViae.comprehensorBeatus = StatusViae.inVia

  -- All 25 Disputatio topologies (including the 5 non-bijective articles)
  numObiectiones := fun aid =>
    if aid = id_II_II_q25_a6 then 5 else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q25_a6 then 5
    else if aid = id_II_II_q26_a11 then 4
    else if aid = id_II_II_q25_a4 ∨ aid = id_II_II_q26_a10 then 2
    else if aid = id_II_II_q25_a9 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q25_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a10 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a11 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a12 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q26_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q26_a9 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a10 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a11 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q26_a12 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a13 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  resolvitSedContra := fun aid res sc mode =>
    aid = id_II_II_q26_a11 ∧ res = 4 ∧ sc = 1 ∧ mode = .qualifiedSedContra
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q25_a4 ∧ obj = 2) ∨
    (aid = id_II_II_q25_a9 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q26_a10 ∧ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q25_a3 ∨ aid = id_II_II_q25_a4 ∨ aid = id_II_II_q25_a9 ∨
    aid = id_II_II_q26_a10 ∨ aid = id_II_II_q26_a11

/-! ### Main Model-Satisfaction Proof -/

/--
@provenance st_id="II-II.q26.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Beatitudo", "Amicitia", "Ratio", "Natura"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ satisfies the full adjudicated RespondeoBody for ST II-II qq. 25-26."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody witnessState := by
  refine ⟨⟨omega0IP_0251_holds, omega0IP_0252_holds, omega0IP_0253_holds,
           omega0IP_0254_holds, omega0IP_0255_holds⟩, ?_⟩
  simp [body_q25, body_q26, body_disputatio, witnessState, witnessUniverse, Ω₀,
        petrusViator, paulusViator, paulusInCaritate, stepGratia,
        petrusEntity, paulusEntity, angelusEntity, panisEntity,
        omega0Ontologia, gradusOf,
        disputatio_q25_a1, disputatio_q25_a2, disputatio_q25_a3,
        disputatio_q25_a4, disputatio_q25_a5, disputatio_q25_a6,
        disputatio_q25_a7, disputatio_q25_a8, disputatio_q25_a9,
        disputatio_q25_a10, disputatio_q25_a11, disputatio_q25_a12,
        disputatio_q26_a1, disputatio_q26_a2, disputatio_q26_a3,
        disputatio_q26_a4, disputatio_q26_a5, disputatio_q26_a6,
        disputatio_q26_a7, disputatio_q26_a8, disputatio_q26_a9,
        disputatio_q26_a10, disputatio_q26_a11, disputatio_q26_a12,
        disputatio_q26_a13,
        id_II_II_q25_a1, id_II_II_q25_a2, id_II_II_q25_a3,
        id_II_II_q25_a4, id_II_II_q25_a5, id_II_II_q25_a6,
        id_II_II_q25_a7, id_II_II_q25_a8, id_II_II_q25_a9,
        id_II_II_q25_a10, id_II_II_q25_a11, id_II_II_q25_a12,
        id_II_II_q26_a1, id_II_II_q26_a2, id_II_II_q26_a3,
        id_II_II_q26_a4, id_II_II_q26_a5, id_II_II_q26_a6,
        id_II_II_q26_a7, id_II_II_q26_a8, id_II_II_q26_a9,
        id_II_II_q26_a10, id_II_II_q26_a11, id_II_II_q26_a12,
        id_II_II_q26_a13,
        ratio_ExConcupiscentia, ratio_SecundumSensibilemNaturam,
        ratio_SecundumAliamNecessitudinem]

/-! ### Non-Triviality Witnesses (`|D| > 1`) -/

/--
@non_trivial_witness
Proves that the model domain over `Ω₀` is strictly non-trivial (`|D| > 1`):
`petrusViator` and `paulusViator` are distinct rational agents with distinct `personId`s,
`witnessUniverse.agents.length > 1`, `petrusEntity` and `paulusEntity` are distinct
`EntitasUniversi` inhabitants, `paulusInCaritate` strictly changes Paul's grace ledger,
and the charity loci and measures are non-degenerate.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusEntity ≠ paulusEntity ∧
    paulusInCaritate ≠ paulusViator ∧
    LocusCaritatis.deusIpse ≠ LocusCaritatis.proximusIustus ∧
    MensuraCaritatis.exParteObiecti ≠ MensuraCaritatis.exParteDiligentis := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Distinctness of ontological grades separating God, angels, rational agents, and irrational creatures. -/
theorem witness_non_trivial_grades :
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus angelusEntity ∧
    omega0Ontologia.gradus angelusEntity ≠ omega0Ontologia.gradus petrusEntity ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus panisEntity := by
  decide

end FormalSumma.Models.II_II_Q25_Q26_DeCaritateModel
