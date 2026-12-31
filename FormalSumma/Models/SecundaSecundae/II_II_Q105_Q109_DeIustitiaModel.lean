import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q105_Q109_DeIustitia

/-!
@provenance st_id="II-II.q105.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Inobedientia", "Gratitudo", "Ingratitudo", "Vindicatio", "Veritas", "PeccatumMortale", "PeccatumVeniale", "Ius", "Lex", "Virtus", "Vitium", "Intentio", "Voluntarium", "Habitus", "Ratio", "Natura", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "MediumRei", "MediumRationis", "ActusHumanus", "ActusHominis", "Poena", "Medicina"]
@english_summary "Adversarial model witness instantiating the adjudicated ST II-II qq. 105-109 state (II_II_Q105_Q109_DeIustitiaState) directly over the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse), grounding rational agents (petrusViator, paulusViator), omega0Ontologia grades, and all 20 Disputatio graphs (17 bijective + 3 non-bijective) with constructive satisfiability and non-triviality proofs."
-/
namespace FormalSumma.Models.II_II_Q105_Q109_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q105_Q109_DeIustitia
open FormalSumma.Adjudicated.II_II_Q105_Q109_DeIustitia

/-! ### Direct Unification with Canonical Universe `Ω₀` -/

/-- Canonical universe slot unified definitionally with `FormalSumma.Models.Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional unification between this model's universe and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Rational-agent entity for Peter embedded into `EntitasUniversi`. -/
def petrusEntity : EntitasUniversi := .homo petrusViator

/-- Rational-agent entity for Paul embedded into `EntitasUniversi`. -/
def paulusEntity : EntitasUniversi := .homo paulusViator

/-- External corporeal good entity (bread substance) serving as material referent of temporal goods. -/
def panisEntity : EntitasUniversi := .panisSubstantia

/-- Definitional `omega0Ontologia` grade proofs grounding divine authority, rational agents, and corporeal goods in `Ω₀`. -/
theorem witness_deus_gradus :
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus := rfl

theorem witness_petrus_gradus :
    omega0Ontologia.gradus petrusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_paulus_gradus :
    omega0Ontologia.gradus paulusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_panis_gradus :
    omega0Ontologia.gradus panisEntity = GradusEntis.substantiaCorporeaBruta := rfl

/-- Moral act step growing Paul's acquired justice in `Ω₀` while preserving his identity and characters. -/
def paulusAfterJustAct : RationalAgentState :=
  stepActus paulusViator true false

theorem witness_stepActus_preserves_paulus_id :
    paulusAfterJustAct.personId = paulusViator.personId := rfl

/-! ### Explicit Implicit Premises (`IP-1051` .. `IP-1055`) Grounded over `Ω₀` -/

/--
@provenance st_id="II-II.q105.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Inobedientia", "Gratitudo", "Ingratitudo", "Vindicatio", "Veritas", "Iustitia", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Non-vacuous ImplicitPremisesII_II_Q105_Q109_DeIustitia witness coupling IP-1051..IP-1055 directly to Ω₀ agents, omega0Ontologia grades, and Kernel distinctions."
-/
def omega0IP : ImplicitPremisesII_II_Q105_Q109_DeIustitia where
  ip_1051_ordo_auctoritatis_et_contemptus_praecepti :=
    (GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
     CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
     (∀ {Actus : Type} (l : Lex Actus),
       estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune)) ∧
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus ∧
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis
  ip_1052_reductio_ad_causam_et_debitum_gratitudinis :=
    (SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusPositivum ∧
     (∃ (D : DistinctioReEtRatione Ratio),
       D.idemRe (Ratio.mk "retributio") (Ratio.mk "retributio") ∧
       D.differensRatione (Ratio.mk "debitumLegale") (Ratio.mk "debitumMorale")) ∧
     (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)) ∧
    petrusViator.personId ≠ paulusViator.personId ∧
    witnessUniverse.agents.length > 1
  ip_1053_privatio_deficiens_et_ordo_destructionis :=
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
     (∃ (P : QualifiedPred Ratio CausalitasModus),
       ¬ P.simpliciter (Ratio.mk "omissioRetributionisMortalis") ∧
       P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "omissioRetributionisMortalis"))) ∧
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  ip_1054_inclinatio_irascibilis_et_poena_duplex :=
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
     (∃ (D : DistinctioReEtRatione Ratio),
       D.idemRe (Ratio.mk "malumPoenae") (Ratio.mk "malumPoenae") ∧
       D.differensRatione (Ratio.mk "ratioPoenae") (Ratio.mk "ratioMedicinae")) ∧
     (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
       ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)) ∧
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  ip_1055_convertibilitas_rationum_et_medium_signorum :=
    ((∃ (D : DistinctioReEtRatione Ratio),
       D.idemRe (Ratio.mk "verumEtBonumSupposito") (Ratio.mk "verumEtBonumSupposito") ∧
       D.differensRatione (Ratio.mk "ratioVeri") (Ratio.mk "ratioBoni")) ∧
     (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
     (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p)) ∧
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents
  bridge_ip_1051_gradus_auctoritatis_et_causa    := fun h => h.1
  bridge_ip_1052_debitum_morale_et_singularia      := fun h => h.1
  bridge_ip_1053_privatio_et_gradus_ingratitudinis := fun h => h.1
  bridge_ip_1054_poena_et_medicina_distinguo       := fun h => h.1
  bridge_ip_1055_verum_bonum_et_debitum_sociale    := fun h => h.1

theorem omega0IP_1051_holds : omega0IP.ip_1051_ordo_auctoritatis_et_contemptus_praecepti := by
  refine ⟨⟨fun h => GradusEntis.noConfusion h,
           fun h => CausalitasModus.noConfusion h,
           fun _ hl => ⟨hl.1, hl.2.1⟩⟩, rfl, rfl⟩

theorem omega0IP_1052_holds : omega0IP.ip_1052_reductio_ad_causam_et_debitum_gratitudinis := by
  refine ⟨⟨fun h => SpeciesIuris.noConfusion h,
           ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩,
           conveniens_non_est_necessariumAbsolute⟩,
          by decide, by decide⟩

theorem omega0IP_1053_holds : omega0IP.ip_1053_privatio_deficiens_et_ordo_destructionis := by
  refine ⟨⟨fun h => MediumVirtutis.noConfusion h,
           ⟨⟨fun _ => petrusViator = paulusViator, fun r _ => r = CausalitasModus.perAccidens⟩,
            omega0_non_trivial_agents, rfl⟩⟩, rfl⟩

theorem omega0IP_1054_holds : omega0IP.ip_1054_inclinatio_irascibilis_et_poena_duplex := by
  refine ⟨⟨fun h => GenusActus.noConfusion h,
           ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩,
           fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩, rfl⟩

theorem omega0IP_1055_holds : omega0IP.ip_1055_convertibilitas_rationum_et_medium_signorum := by
  refine ⟨⟨⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, by decide⟩,
           perSeNotum_quoadSe_non_semper_quoadNos,
           fun M p hp => M.conv_impl_poss p hp⟩, ?_, ?_⟩ <;> simp [witnessUniverse, Ω₀]

/-! ### Canonical `II_II_Q105_Q109_DeIustitiaState` Witness Instantiated over `Ω₀` -/

/--
@provenance st_id="II-II.q105.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Inobedientia", "Gratitudo", "Ingratitudo", "Vindicatio", "Veritas", "Lex", "Poena", "Medicina"]
@english_summary "Constructive witness state for ST II-II qq. 105-109 instantiated directly over Ω₀, linking precept authority, gratitude, ingratitude, lawful vengeance, and social truthfulness to distinct agents petrusViator and paulusViator, omega0Ontologia grades, BondLedger.jurisdiction, and HabitLedger transitions."
-/
def witnessState : II_II_Q105_Q109_DeIustitiaState where
  ip := omega0IP
  ordoModalis := omega0OrdoModalis
  lexPraecepti := {
    estOrdinatioRationis := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    adBonumCommune :=
      petrusViator.statusViae = .inVia ∧
      paulusViator.statusViae = .inVia ∧
      petrusViator.personId ≠ paulusViator.personId
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := witnessUniverse.agents.length = 2
    praecipit := fun x => x = .inobedientiaFormalis
  }
  gradusDeiPraecipientis := omega0Ontologia.gradus .deusActusPurus
  gradusHominisPraecipientis := omega0Ontologia.gradus petrusEntity
  causalitasInobedientiaeFormalis := .perSe
  causalitasTransgressionisMaterialis := .perAccidens
  qualInobedientiaVenialis := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_PraeterPraeceptum ∧ x = .transgressioMaterialis
  }
  speciesIurisGratitudinis := .iusPaternum
  distDebitumGratitudinis := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualInnocensEtPoenitens := {
    simpliciter := fun x => x = .innocensEtPoenitens
    secundumQuid := fun r x =>
      r = ratio_ExParteRecipientis ∧ x = .innocensEtPoenitens
  }
  mediumGratitudinis := .mediumRationis
  qualIngratitudoMortalis := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_ExContemptuVelNecessitate ∧ x = .omissioRetributionis
  }
  actusVindicationis := .actusHumanus
  mediumVindicationis := .mediumRationis
  distPoenaEtMedicina := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualPoenaInvoluntaria := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_SubRationeMedicinae ∧ x = .poenaEtMedicina
  }
  distVerumEtBonum := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  statusVeritatisSignorum := {
    quoadSe := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    quoadNos := petrusViator = paulusViator
  }
  qualVeritasDebitum := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_DebitumMoraleHonestatis ∧ x = .veritasSignorum
  }
  qualDeclinatioAdMinus := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_ModestaOccultatio ∧ x = .declinatioAdMinus
  }
  -- Q105: De Inobedientia
  inobedientiaFormalisEstPeccatumMortale :=
    petrusViator.graceAndHabits.charity = true ∧
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  nemoTeneturAdImpossibileInPraeceptis :=
    omega0Ontologia.habetPotentiamPass petrusEntity
  omnisTransgressioMaterialisEstFormalisInobedientia := petrusViator = paulusViator
  gravitasInobedientiaeExPraecipientiEtRe :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusEntity
  contemptusDeiDirectusEstGraviorInobedientia :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  inobedientiaEstSimpliciterGravissimumPeccatorum := petrusViator = paulusViator
  -- Q106: De Gratia seu Gratitudine
  gratitudoEstVirtusSpecialisDistincta :=
    petrusViator.personId ≠ paulusViator.personId ∧
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  debitumGratitudinisSecundumPrincipia := fun _ =>
    witnessUniverse.agents.length > 1
  gratitudoEstIdemCumIustitiaCommutativa := petrusViator = paulusViator
  innocensTeneturSimpliciterAdMaioresGratias :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  poenitensTeneturSecundumQuidAdMaioresGratias :=
    paulusViator.graceAndHabits.sanctifyingGrace = false
  poenitensSimpliciterExParteDoniMaiores := petrusViator = paulusViator
  omnisEffectusConvertiturAdCausamInGratitudine :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis
  homoTeneturCuilibetBenefactoriProportionaliter :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  beneficiaPeccatorumExcluduntOmnemGratitudinem := petrusViator = paulusViator
  retributioExternaExpectatTempusOpportunum :=
    petrusViator.personId ≠ paulusViator.personId ∧
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  recognitioAffectusStatimDebetur :=
    paulusViator.graceAndHabits.synderesis = true
  retributioGratitudinisDebeturStatimUtLegale := petrusViator = paulusViator
  mensuraGratitudinisRespicitAffectumDantis :=
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  mensuraGratitudinisNonSolaQuantitasRei :=
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  mensuraGratitudinisEstSolaAequalitasRei := petrusViator = paulusViator
  retributioGratitudinisInclinatAdMaiusGratis :=
    paulusAfterJustAct.personId = paulusViator.personId
  solaAequalitasNonServatRationemGratis :=
    petrusViator ≠ paulusViator
  retributioGratitudinisProhibetQuidquidMaius := petrusViator = paulusViator
  -- Q107: De Ingratitudine
  ingratitudoSemperEstPeccatum :=
    petrusViator.personId ≠ paulusViator.personId
  impotentiaAbsolutaExcusatAbExternaRetributione :=
    omega0Ontologia.habetPotentiamPass paulusEntity
  ingratitudoNumquamEstPeccatum := petrusViator = paulusViator
  ingratitudoEstPeccatumSpecialeExDeficientia :=
    paulusViator.graceAndHabits.acquiredJustice = false
  gradusIngratitudinisDistincti := fun _ =>
    witnessUniverse.agents.length = 2
  ingratitudoEstVitiumGeneraleSineSpecie := petrusViator = paulusViator
  ingratitudoExContemptuVelInNecessitateMortalis :=
    petrusViator.graceAndHabits.charity = true
  omissioLiberalisPraeterCaritatemEstVenialis :=
    paulusViator.graceAndHabits.synderesis = true
  omnisIngratitudoSemperEstPeccatumMortale := petrusViator = paulusViator
  benefactorMedicusNonStatimSubtrahitBeneficia :=
    petrusViator.graceAndHabits.charity = true
  subtrahunturBeneficiaSiIngratusFiatDeterior :=
    paulusViator.statusViae = .inVia
  beneficiaSemperStatimIngratoSubtrahenda := petrusViator = paulusViator
  -- Q108: De Vindicatione
  vindicatioLicitaPropterBonumIntentionem :=
    petrusViator.ecclesialBonds.jurisdiction = true
  vindicatioOrdinaturSubMinisterioDei :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  vindicatioExOdioVelDelectationeMaliEstLicita := petrusViator = paulusViator
  vindicatioEstVirtusSpecialisMediumIrascibilis :=
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  vindicatioOpponiturCrudelitatiEtRemissioni :=
    petrusViator ≠ paulusViator
  vindicatioEstSemperVitiumContraNaturam := petrusViator = paulusViator
  vindicatioPerPoenasConsuetasBonorumTemporalium :=
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  timorAmittendiBonaTemporaliaCohibetMalos :=
    paulusViator.statusViae = .inVia
  poenaeConsuetaeHumanaeSuntSemperIllicitae := petrusViator = paulusViator
  poenaRetributivaRequiritCulpamVoluntariam :=
    petrusViator.ecclesialBonds.jurisdiction = true
  poenaMedicinalisPotestInfligiSineCulpaPersonali :=
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  iudexHumanusLicitePunitInnocentesInflictive := petrusViator = paulusViator
  -- Q109: De Veritate
  veritasSignorumOrdinansDictaEtFactaEstVirtus :=
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  veritasObservatMediumAequalitatisEtCircumstantiae :=
    petrusViator.personId ≠ paulusViator.personId
  veritasSignorumEstTantumPassioNonVirtus := petrusViator = paulusViator
  veritasEstVirtusSpecialisDistincta :=
    witnessUniverse.agents.length > 1
  speciesVeritatisDistinctae := fun _ =>
    petrusViator ≠ paulusViator
  verumEtBonumIdenticaSecundumRationem := petrusViator = paulusViator
  veritasAnnexaIustitiaePerDebitumMorale :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  societasHumanaIndigetMutuaVeracitate :=
    witnessUniverse.agents.length = 2
  veritasEstParsIustitiaeExDebitoLegaliStricto := petrusViator = paulusViator
  veritasPrudenterInclinatAdMinusSineMendacio :=
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  falsaNegatioPerIroniamEstVitiosa :=
    petrusViator.personId ≠ paulusViator.personId
  iactantiaMaiorEstVirtuteVeritatis := petrusViator = paulusViator
  -- Complete Disputatio topology (17 bijective + 3 non-bijective articles)
  numObiectiones := fun aid =>
    if aid = id_II_II_q106_a3 then 6
    else if aid = id_II_II_q108_a1 ∨ aid = id_II_II_q108_a4 then 5
    else if aid = id_II_II_q109_a2 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q106_a3 then 6
    else if aid = id_II_II_q108_a1 ∨ aid = id_II_II_q108_a4 then 5
    else if aid = id_II_II_q107_a3 ∨ aid = id_II_II_q109_a2 then 4
    else if aid = id_II_II_q106_a2 ∨ aid = id_II_II_q109_a4 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q105_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q105_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q106_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q106_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨ (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q106_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q106_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q106_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q107_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q107_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q107_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q107_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q108_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q108_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q108_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q108_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q109_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q109_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q109_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid)))
  resolvitSedContra := fun aid res sc mode =>
    aid = id_II_II_q107_a3 ∧ res = 4 ∧ sc = 1 ∧ mode = .qualifiedSedContra
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q106_a2 ∨ aid = id_II_II_q109_a4) ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q106_a2 ∨ aid = id_II_II_q107_a3 ∨ aid = id_II_II_q109_a4

/-! ### Main Model-Satisfaction Proof -/

/--
@provenance st_id="II-II.q109.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Inobedientia", "Gratitudo", "Ingratitudo", "Vindicatio", "Veritas", "Iustitia"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ satisfies the full adjudicated RespondeoBody for ST II-II qq. 105-109."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q105_Q109_DeIustitia.RespondeoBody witnessState := by
  refine ⟨⟨omega0IP_1051_holds, omega0IP_1052_holds, omega0IP_1053_holds,
           omega0IP_1054_holds, omega0IP_1055_holds⟩, ?_⟩
  simp [witnessState, witnessUniverse, Ω₀,
        petrusViator, paulusViator, paulusAfterJustAct, stepActus,
        petrusEntity, paulusEntity, panisEntity,
        omega0OrdoModalis, omega0Ontologia, gradusOf, estLexVera,
        body_q105, body_q106, body_q107, body_q108, body_q109, body_disputatio,
        disputatio_q105_a1, disputatio_q105_a2,
        disputatio_q106_a1, disputatio_q106_a2, disputatio_q106_a3,
        disputatio_q106_a4, disputatio_q106_a5, disputatio_q106_a6,
        disputatio_q107_a1, disputatio_q107_a2, disputatio_q107_a3, disputatio_q107_a4,
        disputatio_q108_a1, disputatio_q108_a2, disputatio_q108_a3, disputatio_q108_a4,
        disputatio_q109_a1, disputatio_q109_a2, disputatio_q109_a3, disputatio_q109_a4,
        id_II_II_q105_a1, id_II_II_q105_a2,
        id_II_II_q106_a1, id_II_II_q106_a2, id_II_II_q106_a3,
        id_II_II_q106_a4, id_II_II_q106_a5, id_II_II_q106_a6,
        id_II_II_q107_a1, id_II_II_q107_a2, id_II_II_q107_a3, id_II_II_q107_a4,
        id_II_II_q108_a1, id_II_II_q108_a2, id_II_II_q108_a3, id_II_II_q108_a4,
        id_II_II_q109_a1, id_II_II_q109_a2, id_II_II_q109_a3, id_II_II_q109_a4,
        ratio_PraeterPraeceptum, ratio_ExParteRecipientis, ratio_ExContemptuVelNecessitate,
        ratio_SubRationeMedicinae, ratio_DebitumMoraleHonestatis, ratio_ModestaOccultatio]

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
    PrincipiumDebitiAnnexi.deusReligio ≠ PrincipiumDebitiAnnexi.benefactorGratitudo ∧
    GradusIngratitudinis.negatioRetributionis ≠ GradusIngratitudinis.malumProBono ∧
    SpeciesVeritatis.veritasIustitiae ≠ SpeciesVeritatis.veritasVirtusSpecialis := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Distinctness of ontological grades separating `deusActusPurus`, rational agents, and corporeal goods. -/
theorem witness_non_trivial_grades :
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusEntity ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus panisEntity := by
  decide

end FormalSumma.Models.II_II_Q105_Q109_DeIustitiaModel
