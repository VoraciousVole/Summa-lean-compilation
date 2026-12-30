import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q73_Q77_DeIustitia

/-!
@provenance st_id="II-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Intentio", "PeccatumMortale", "PeccatumVeniale", "SecundumSe", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Conveniens", "Vitium", "Ratio"]
@english_summary "Adversarial model witness instantiating the adjudicated ST II-II qq. 73-77 state (II_II_Q73_Q77_DeIustitiaState) directly over the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse), linking rational agents (petrusViator, paulusViator), omega0Ontologia, and all 16 Disputatio graphs (13 bijective + 3 non-bijective) with constructive satisfiability and non-triviality proofs."
-/
namespace FormalSumma.Models.II_II_Q73_Q77_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q73_Q77_DeIustitia
open FormalSumma.Adjudicated.II_II_Q73_Q77_DeIustitia

/-! ### Direct Unification with Canonical Universe `Ω₀` -/

/-- Canonical universe slot unified definitionally with `FormalSumma.Models.Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional unification between this model's universe and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Rational-agent entity for Peter embedded into `EntitasUniversi`. -/
def petrusEntity : EntitasUniversi := .homo petrusViator

/-- Rational-agent entity for Paul embedded into `EntitasUniversi`. -/
def paulusEntity : EntitasUniversi := .homo paulusViator

/-- External corporeal good entity (bread substance) serving as material referent of exchange. -/
def panisEntity : EntitasUniversi := .panisSubstantia

/-- Definitional agent identity and `omega0Ontologia` grade proofs grounding agents and goods in `Ω₀`. -/
theorem witness_petrus_gradus :
    omega0Ontologia.gradus petrusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_paulus_gradus :
    omega0Ontologia.gradus paulusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_panis_gradus :
    omega0Ontologia.gradus panisEntity = GradusEntis.substantiaCorporeaBruta := rfl

theorem witness_deus_gradus :
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus := rfl

/-- Moral act step growing Paul's acquired justice in `Ω₀` while preserving his identity and characters. -/
def paulusAfterJustAct : RationalAgentState :=
  stepActus paulusViator true false

theorem witness_stepActus_preserves_paulus_id :
    paulusAfterJustAct.personId = paulusViator.personId := rfl

/-! ### Explicit Implicit Premises (`IP-0731` .. `IP-0735`) Grounded over `Ω₀` -/

/--
@provenance st_id="II-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "PerSe", "PerAccidens", "MediumRei", "Ratio"]
@english_summary "Non-vacuous ImplicitPremisesII_II_Q73_Q77_DeIustitia witness coupling IP-0731..IP-0735 directly to Ω₀ agents, omega0Ontologia grades, and Kernel distinctions."
-/
def omega0IP : ImplicitPremisesII_II_Q73_Q77_DeIustitia where
  ip_0731_hierarchia_bonorum_et_primatus_famae :=
    ((∃ (P : QualifiedPred Ratio CausalitasModus),
      ¬ P.simpliciter (Ratio.mk "detractioMaterialis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "detractioMaterialis")) ∧
     (GenusActus.actusHumanus ≠ GenusActus.actusHominis)) ∧
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    petrusViator.personId ≠ paulusViator.personId
  ip_0732_intentio_verborum_et_ontologia_amicitiae :=
    (∃ D : DistinctioReEtRatione Ratio,
      D.idemRe (Ratio.mk "peccatumVerbi") (Ratio.mk "peccatumVerbi") ∧
      D.differensRatione (Ratio.mk "susurratio") (Ratio.mk "detractio")) ∧
    witnessUniverse.agents.length > 1
  ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae :=
    ((CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
     (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
       ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)) ∧
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  ip_0734_aequalitas_commutativa_et_occasio_damni :=
    ((MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
     (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune)) ∧
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents
  ip_0735_dichotomia_commutationis_et_ordinatio_lucri :=
    ((∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
     (∃ D : DistinctioReEtRatione Ratio,
       D.idemRe (Ratio.mk "commutatio") (Ratio.mk "commutatio") ∧
       D.differensRatione (Ratio.mk "commutatioNaturalis") (Ratio.mk "negotiatio"))) ∧
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  bridge_ip_0731_fama_et_audiens            := fun h => h.1
  bridge_ip_0732_distinctio_vitiorum_linguae := fun h => h.1
  bridge_ip_0733_maledictio_et_ratio_boni    := fun h => h.1
  bridge_ip_0734_medium_rei_commutativum     := fun h => h.1
  bridge_ip_0735_negotiatio_et_finis         := fun h => h.1

theorem omega0IP_0731_holds : omega0IP.ip_0731_hierarchia_bonorum_et_primatus_famae := by
  refine ⟨⟨⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, id, rfl⟩, by decide⟩,
          rfl, by decide⟩

theorem omega0IP_0732_holds : omega0IP.ip_0732_intentio_verborum_et_ontologia_amicitiae := by
  refine ⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩, by decide⟩

theorem omega0IP_0733_holds : omega0IP.ip_0733_semantica_maledictionis_et_malum_culpae_vs_poenae := by
  refine ⟨⟨by decide, fun P x r hns hs => distinguo_simpliciter_secundumQuid P x r hns hs⟩, rfl⟩

theorem omega0IP_0734_holds : omega0IP.ip_0734_aequalitas_commutativa_et_occasio_damni := by
  refine ⟨⟨by decide, fun _ hl => hl.2.1⟩, ?_, ?_⟩ <;> simp [witnessUniverse, Ω₀]

theorem omega0IP_0735_holds : omega0IP.ip_0735_dichotomia_commutationis_et_ordinatio_lucri := by
  refine ⟨⟨fun M p hp => M.conv_impl_poss p hp,
           ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩⟩, rfl⟩

/-! ### Canonical `II_II_Q73_Q77_DeIustitiaState` Witness Instantiated over `Ω₀` -/

/--
@provenance st_id="II-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Intentio", "PeccatumMortale", "PeccatumVeniale", "SecundumSe", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Constructive witness state for ST II-II qq. 73-77 instantiated directly over Ω₀, linking interpersonal justice and verbal injuries to distinct agents petrusViator and paulusViator, rational-agent and corporeal grades to omega0Ontologia, lawful authority to BondLedger.jurisdiction, and commutative equity to MediumRei and HabitLedger transitions."
-/
def witnessState : II_II_Q73_Q77_DeIustitiaState where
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
  lexJustaeCommutationis := {
    estOrdinatioRationis := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    adBonumCommune :=
      petrusViator.statusViae = .inVia ∧
      paulusViator.statusViae = .inVia ∧
      petrusViator.personId ≠ paulusViator.personId
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := witnessUniverse.agents.length = 2
    praecipit := fun x => x = .commutatioNaturalisOeconomica
  }
  qualDetractioMortale := {
    simpliciter := fun r => r = ratio_DetractioExIntentione
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_DetractioMateriaLevis
  }
  qualMaledictioIllicita := {
    simpliciter := fun r => r = ratio_MaledictioSubRationeMali
    secundumQuid := fun r x =>
      r = ratio_MaledictioSubRationeBoni ∧
      (x = ratio_MaledictioSubRationeBoni ∨ x = ratio_MaledictioIrrationalis)
  }
  qualVenditioPlusLicita := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_VenditioPlusDamnoEmergente
  }
  distSusurratioEtDetractio := {
    idemRe := fun a b =>
      (a = .susurratio ∧ b = .detractio) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  distCommutatioEtNegotiatio := {
    idemRe := fun a b =>
      (a = .commutatioNaturalisOeconomica ∧ b = .negotiatioLucrativa) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  -- Quaestio 73: De detractione (aa. 1-4) grounded in Ω₀
  definitioDetractionisConveniens :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    petrusViator.personId ≠ paulusViator.personId
  detractioDenigratFamamOccultisVerbis :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  detractioDiffertAConvicioOccultoModo :=
    SpeciesPeccatiVerbi.detractio ≠ SpeciesPeccatiVerbi.convicium
  detractioEstPeccatumMortaleExGenere :=
    petrusViator.personId ≠ paulusViator.personId ∧
    petrusViator.graceAndHabits.acquiredJustice = true
  detractioVenialisExLevitateVelMateriaParva :=
    CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  omnisDetractioSemperEstMortalis :=
    petrusViator.personId = paulusViator.personId
  famaEstPraecipuumBonorumExternorum :=
    OrdoBonorumHominis.famaExterna ≠ OrdoBonorumHominis.resPecuniariaExterna
  bonumAnimaeEtCorporisPraecelluntFamam :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  detractioGravissimaOmniumInProximum :=
    omega0Ontologia.gradus panisEntity = .substantiaCompositaRationalis
  detractioGraviorFurto :=
    OrdoBonorumHominis.famaExterna ≠ OrdoBonorumHominis.resPecuniariaExterna ∧
    witnessUniverse.agents.length > 1
  audiensDetractionemConsentiensPeccat :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis
  audiensResistereNonValensAbsqueScandaloPeccat :=
    petrusViator = paulusViator
  genusActusConsentientis := .actusHumanus
  -- Quaestio 74: De susurratione (aa. 1-2) grounded in Ω₀
  susurratioEtDetractioConveniuntInMateria :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    omega0Ontologia.gradus paulusEntity = .substantiaCompositaRationalis
  susurratioIntenditDissolvereAmicitiam :=
    petrusViator.personId ≠ paulusViator.personId
  detractioIntenditDenigrareFamam :=
    paulusViator.personId ≠ petrusViator.personId
  susurratioEstPeccatumDistinctumADetractione :=
    SpeciesPeccatiVerbi.susurratio ≠ SpeciesPeccatiVerbi.detractio
  amicitiaPraecellitHonoremEtFamam :=
    witnessUniverse.agents.length = 2 ∧ petrusViator ≠ paulusViator
  susurratioPerSeGraviorDetractione :=
    petrusViator.personId < paulusViator.personId
  detractioPerSeGraviorSusurratione :=
    paulusViator.personId < petrusViator.personId
  -- Quaestio 75: De derisione (aa. 1-2) grounded in Ω₀
  derisioIntenditErubescentiamExDefectu :=
    petrusViator.personId ≠ paulusViator.personId
  derisioEstPeccatumSpecialeDistinctum :=
    SpeciesPeccatiVerbi.derisio ≠ SpeciesPeccatiVerbi.detractio
  derisioInRebusGravibusVelCumContemptuMortale :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.personId ≠ paulusViator.personId
  derisioLevisSineContemptuVeniale :=
    CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  omnisDerisioSemperEstMortalis :=
    omega0Ontologia.gradus .deusActusPurus = .substantiaCorporeaBruta
  derisioCumContemptuGraviorConvicio :=
    SpeciesPeccatiVerbi.derisio ≠ SpeciesPeccatiVerbi.convicium
  -- Quaestio 76: De maledictione (aa. 1-4) grounded in Ω₀
  maledicereProprieImperativeVelOptative :=
    ModusLocutionisMaledictionis.imperativeCausaliter ≠
    ModusLocutionisMaledictionis.enunciativeIndicative
  maledicereHominiSubRationeMaliIllicitum :=
    petrusViator.personId ≠ paulusViator.personId
  maledicereHominiSubRationeBoniIustitiaeLicitum :=
    petrusViator.ecclesialBonds.jurisdiction = true
  creaturaIrrationalisSubiectaBenedictioniPerSe :=
    omega0Ontologia.gradus panisEntity = .substantiaCompositaRationalis
  maledicereIrrationaliUtCreaturaeDeiBlasphemia :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  maledicereIrrationaliInOrdineAdHominemLicitum :=
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  maledictioExGenereEstPeccatumMortale :=
    petrusViator.graceAndHabits.charity = true
  maledictioOpponiturCaritati :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    petrusViator.personId ≠ paulusViator.personId
  maledictioLevisExSubitaPassioneVenialis :=
    paulusViator.graceAndHabits.synderesis = true
  malumCulpaeGraviorMaloPoenae :=
    SpeciesMali.malumCulpae ≠ SpeciesMali.malumPoenae
  detractioSemperGraviorOmniMaledictione :=
    witnessUniverse.agents.length = 0
  maledictioCulpaeVelCumAuctoritateGravior :=
    petrusViator.ecclesialBonds.jurisdiction = true
  detractioEffectivoDamnoGraviorNudaOptatione :=
    petrusViator.personId ≠ paulusViator.personId
  -- Quaestio 77: De fraudulentia in emptionibus et venditionibus (aa. 1-4) grounded in Ω₀
  mediumCommutationis := .mediumRei
  frausInVenditioneOmninoPeccatum :=
    petrusViator.graceAndHabits.acquiredJustice = true
  venditioPlusValoreSecundumSeIniusta :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis
  venditioPlusLicitaPerAccidensPropterDamnumProprium :=
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  venditioPlusLicitaPropterSolamUtilitatemEmentis :=
    petrusViator.personId = paulusViator.personId
  defectusInSubstantiaMensuraQualitateIllicitum :=
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  venditorSciensDefectumSineSubtractionePeccat :=
    petrusViator.personId ≠ paulusViator.personId
  obligatioRestitutionisExDefectuEtFraude :=
    paulusAfterJustAct.personId = paulusViator.personId
  vitiumOccultumNocivumTeneturVenditorDicere :=
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true ∧
    omega0Ontologia.formaSubstantialis panisEntity
  vitiumManifestumCumMinutoPretioNonTeneturDicere :=
    petrusViator.personId ≠ paulusViator.personId
  negotiatioSecundumSeTenditAdLucrum :=
    SpeciesCommutationis.negotiatioLucrativa ≠
    SpeciesCommutationis.commutatioNaturalisOeconomica
  lucrumMercatorisIntrinseceMalum :=
    omega0Ontologia.gradus petrusEntity = .substantiaCorporeaBruta
  negotiatioLicitaOrdinataAdFinemHonestumVelNecessarium :=
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true ∧
    witnessUniverse.agents.length > 1
  augmentumPretiiExLaboreImproveVelPericuloLicitum :=
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta ∧
    petrusViator.personId ≠ paulusViator.personId
  -- Complete Disputatio topology (13 bijective + 3 non-bijective articles)
  numObiectiones := fun aid =>
    if aid = id_II_II_q76_a1 then 5
    else if aid = id_II_II_q73_a3 ∨ aid = id_II_II_q77_a3 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q76_a1 then 4
    else if aid = id_II_II_q76_a2 ∨ aid = id_II_II_q76_a3 then 0
    else if aid = id_II_II_q73_a3 ∨ aid = id_II_II_q77_a3 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q73_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q73_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q73_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q73_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q74_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q74_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q75_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q75_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q76_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q76_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q77_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q77_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q77_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q77_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q76_a1 ∧ obj = 2) ∨
    (aid = id_II_II_q76_a2 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q76_a3 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3))
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q76_a1 ∨ aid = id_II_II_q76_a2 ∨ aid = id_II_II_q76_a3

/-! ### Main Model-Satisfaction Proof -/

/--
@provenance st_id="II-II.q77.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "PeccatumMortale", "SecundumQuid"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ satisfies the full adjudicated RespondeoBody for ST II-II qq. 73-77."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q73_Q77_DeIustitia.RespondeoBody witnessState := by
  refine ⟨⟨omega0IP_0731_holds, omega0IP_0732_holds, omega0IP_0733_holds,
           omega0IP_0734_holds, omega0IP_0735_holds⟩, ?_⟩
  simp [witnessState, witnessUniverse, Ω₀,
        petrusViator, paulusViator, paulusAfterJustAct, stepActus,
        petrusEntity, paulusEntity, panisEntity,
        omega0Ontologia, gradusOf, estLexVera,
        RespondeoBodyQ73, RespondeoBodyQ74, RespondeoBodyQ75,
        RespondeoBodyQ76, RespondeoBodyQ77,
        clause_q73_a1, clause_q73_a2, clause_q73_a3, clause_q73_a4,
        clause_q74_a1, clause_q74_a2,
        clause_q75_a1, clause_q75_a2,
        clause_q76_a1, clause_q76_a2, clause_q76_a3, clause_q76_a4,
        clause_q77_a1, clause_q77_a2, clause_q77_a3, clause_q77_a4,
        disputatio_q73_a1, disputatio_q73_a2, disputatio_q73_a3, disputatio_q73_a4,
        disputatio_q74_a1, disputatio_q74_a2,
        disputatio_q75_a1, disputatio_q75_a2,
        disputatio_q76_a1, disputatio_q76_a2, disputatio_q76_a3, disputatio_q76_a4,
        disputatio_q77_a1, disputatio_q77_a2, disputatio_q77_a3, disputatio_q77_a4,
        id_II_II_q73_a1, id_II_II_q73_a2, id_II_II_q73_a3, id_II_II_q73_a4,
        id_II_II_q74_a1, id_II_II_q74_a2,
        id_II_II_q75_a1, id_II_II_q75_a2,
        id_II_II_q76_a1, id_II_II_q76_a2, id_II_II_q76_a3, id_II_II_q76_a4,
        id_II_II_q77_a1, id_II_II_q77_a2, id_II_II_q77_a3, id_II_II_q77_a4,
        ratio_DetractioExIntentione, ratio_DetractioMateriaLevis,
        ratio_MaledictioSubRationeMali, ratio_MaledictioSubRationeBoni,
        ratio_MaledictioIrrationalis, ratio_VenditioPlusDamnoEmergente]

/-! ### Non-Triviality Witnesses (`|D| > 1`) -/

/--
@non_trivial_witness
Proves that the model domain over `Ω₀` is strictly non-trivial (`|D| > 1`):
`petrusViator` and `paulusViator` are distinct rational agents with distinct `personId`s,
`witnessUniverse.agents.length > 1`, `petrusEntity` and `paulusEntity` are distinct
`EntitasUniversi` inhabitants, and `stepActus` genuinely modifies Paul's `HabitLedger`.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusEntity ≠ paulusEntity ∧
    paulusAfterJustAct ≠ paulusViator ∧
    SpeciesPeccatiVerbi.detractio ≠ SpeciesPeccatiVerbi.susurratio ∧
    SpeciesCommutationis.commutatioNaturalisOeconomica ≠ SpeciesCommutationis.negotiatioLucrativa := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Distinctness of ontological grades separating `deusActusPurus`, rational agents, and corporeal goods. -/
theorem witness_non_trivial_grades :
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusEntity ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus panisEntity := by
  decide

end FormalSumma.Models.II_II_Q73_Q77_DeIustitiaModel
