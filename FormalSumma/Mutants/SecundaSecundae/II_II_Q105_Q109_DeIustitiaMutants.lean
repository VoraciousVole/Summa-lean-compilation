import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q105_Q109_DeIustitia

/-!
@provenance st_id="II-II.q105.a2" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Inobedientia", "Gratitudo", "Ingratitudo", "Vindicatio", "Veritas", "PeccatumMortale", "PeccatumVeniale", "Poena", "Medicina", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 105-109 comprising 3 OBJ-* objection mutants and 3 MUT-* historical counter-position mutants. Each mutant is proved both refuted by RespondeoBody and counterfeit-satisfiable via a surgical mutation of a valid Ω₀-grounded base state."
-/
namespace FormalSumma.Mutants.II_II_Q105_Q109_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q105_Q109_DeIustitia
open FormalSumma.Adjudicated.II_II_Q105_Q109_DeIustitia

/-! ### Surgical Base State (Valid `RespondeoBody` Witness for Adversarial Mutations) -/

private def baseState : II_II_Q105_Q109_DeIustitiaState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  lexPraecepti := {
    estOrdinatioRationis := True
    adBonumCommune := petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := Ω₀.agents.length = 2
    praecipit := fun x => x = .inobedientiaFormalis
  }
  gradusDeiPraecipientis := .actusPurusDeus
  gradusHominisPraecipientis := .substantiaCompositaRationalis
  causalitasInobedientiaeFormalis := .perSe
  causalitasTransgressionisMaterialis := .perAccidens
  qualInobedientiaVenialis := {
    simpliciter := fun _ => False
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
    simpliciter := fun _ => False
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
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_SubRationeMedicinae ∧ x = .poenaEtMedicina
  }
  distVerumEtBonum := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  statusVeritatisSignorum := {
    quoadSe := True
    quoadNos := False
  }
  qualVeritasDebitum := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_DebitumMoraleHonestatis ∧ x = .veritasSignorum
  }
  qualDeclinatioAdMinus := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_ModestaOccultatio ∧ x = .declinatioAdMinus
  }
  inobedientiaFormalisEstPeccatumMortale := True
  nemoTeneturAdImpossibileInPraeceptis := True
  omnisTransgressioMaterialisEstFormalisInobedientia := False
  gravitasInobedientiaeExPraecipientiEtRe := True
  contemptusDeiDirectusEstGraviorInobedientia := True
  inobedientiaEstSimpliciterGravissimumPeccatorum := False
  gratitudoEstVirtusSpecialisDistincta := True
  debitumGratitudinisSecundumPrincipia := fun _ => True
  gratitudoEstIdemCumIustitiaCommutativa := False
  innocensTeneturSimpliciterAdMaioresGratias := True
  poenitensTeneturSecundumQuidAdMaioresGratias := True
  poenitensSimpliciterExParteDoniMaiores := False
  omnisEffectusConvertiturAdCausamInGratitudine := True
  homoTeneturCuilibetBenefactoriProportionaliter := True
  beneficiaPeccatorumExcluduntOmnemGratitudinem := False
  retributioExternaExpectatTempusOpportunum := True
  recognitioAffectusStatimDebetur := True
  retributioGratitudinisDebeturStatimUtLegale := False
  mensuraGratitudinisRespicitAffectumDantis := True
  mensuraGratitudinisNonSolaQuantitasRei := True
  mensuraGratitudinisEstSolaAequalitasRei := False
  retributioGratitudinisInclinatAdMaiusGratis := True
  solaAequalitasNonServatRationemGratis := True
  retributioGratitudinisProhibetQuidquidMaius := False
  ingratitudoSemperEstPeccatum := True
  impotentiaAbsolutaExcusatAbExternaRetributione := True
  ingratitudoNumquamEstPeccatum := False
  ingratitudoEstPeccatumSpecialeExDeficientia := True
  gradusIngratitudinisDistincti := fun _ => True
  ingratitudoEstVitiumGeneraleSineSpecie := False
  ingratitudoExContemptuVelInNecessitateMortalis := True
  omissioLiberalisPraeterCaritatemEstVenialis := True
  omnisIngratitudoSemperEstPeccatumMortale := False
  benefactorMedicusNonStatimSubtrahitBeneficia := True
  subtrahunturBeneficiaSiIngratusFiatDeterior := True
  beneficiaSemperStatimIngratoSubtrahenda := False
  vindicatioLicitaPropterBonumIntentionem := True
  vindicatioOrdinaturSubMinisterioDei := True
  vindicatioExOdioVelDelectationeMaliEstLicita := False
  vindicatioEstVirtusSpecialisMediumIrascibilis := True
  vindicatioOpponiturCrudelitatiEtRemissioni := True
  vindicatioEstSemperVitiumContraNaturam := False
  vindicatioPerPoenasConsuetasBonorumTemporalium := True
  timorAmittendiBonaTemporaliaCohibetMalos := True
  poenaeConsuetaeHumanaeSuntSemperIllicitae := False
  poenaRetributivaRequiritCulpamVoluntariam := True
  poenaMedicinalisPotestInfligiSineCulpaPersonali := True
  iudexHumanusLicitePunitInnocentesInflictive := False
  veritasSignorumOrdinansDictaEtFactaEstVirtus := True
  veritasObservatMediumAequalitatisEtCircumstantiae := True
  veritasSignorumEstTantumPassioNonVirtus := False
  veritasEstVirtusSpecialisDistincta := True
  speciesVeritatisDistinctae := fun _ => True
  verumEtBonumIdenticaSecundumRationem := False
  veritasAnnexaIustitiaePerDebitumMorale := True
  societasHumanaIndigetMutuaVeracitate := True
  veritasEstParsIustitiaeExDebitoLegaliStricto := False
  veritasPrudenterInclinatAdMinusSineMendacio := True
  falsaNegatioPerIroniamEstVitiosa := True
  iactantiaMaiorEstVirtuteVeritatis := False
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

/-! ### Objection Mutants (`OBJ-*`, 3 Mutants) -/

/-- `ST II-II, q. 105, a. 2, obj. 1-3`: Asserts disobedience is *simpliciter* the most grievous of all sins, surpassing direct contempt of God. -/
def OBJ_InobedientiaSimpliciterGravissimum (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.inobedientiaEstSimpliciterGravissimumPeccatorum ∧
  ¬ M.contemptusDeiDirectusEstGraviorInobedientia

theorem OBJ_InobedientiaSimpliciterGravissimum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_InobedientiaSimpliciterGravissimum M := by
  intro M hB hM
  rcases thm_II_II_q105_a2 M hB with ⟨_, _, _, hNonMax, _⟩
  exact hNonMax hM.1

theorem OBJ_InobedientiaSimpliciterGravissimum_counterfeit_sat :
    ∃ M_counter, OBJ_InobedientiaSimpliciterGravissimum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q105_Q109_DeIustitiaState := {
    baseState with
    inobedientiaEstSimpliciterGravissimumPeccatorum := True
    contemptusDeiDirectusEstGraviorInobedientia := False
  }
  have hMut : OBJ_InobedientiaSimpliciterGravissimum M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_InobedientiaSimpliciterGravissimum_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 106, aa. 5-6, obj. 1-3`: Reduces gratitude to strict commutative equality of the outward thing (`aequalitas rei`), forbidding repayment surpassing the favor received. -/
def OBJ_MensuraGratitudinisSolaAequalitasRei (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.mensuraGratitudinisEstSolaAequalitasRei ∧
  M.retributioGratitudinisProhibetQuidquidMaius ∧
  M.mediumGratitudinis = .mediumRei

theorem OBJ_MensuraGratitudinisSolaAequalitasRei_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_MensuraGratitudinisSolaAequalitasRei M := by
  intro M hB hM
  rcases thm_II_II_q106_a5 M hB with ⟨_, _, _, hNonEq, _⟩
  exact hNonEq hM.1

theorem OBJ_MensuraGratitudinisSolaAequalitasRei_counterfeit_sat :
    ∃ M_counter, OBJ_MensuraGratitudinisSolaAequalitasRei M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q105_Q109_DeIustitiaState := {
    baseState with
    mensuraGratitudinisEstSolaAequalitasRei := True
    retributioGratitudinisProhibetQuidquidMaius := True
    mediumGratitudinis := .mediumRei
  }
  have hMut : OBJ_MensuraGratitudinisSolaAequalitasRei M_counter := ⟨trivial, trivial, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_MensuraGratitudinisSolaAequalitasRei_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 107, a. 3, obj. 1-3`: Asserts every act of ingratitude is *simpliciter* a mortal sin, denying venial omission *praeter caritatem*. -/
def OBJ_OmnisIngratitudoMortalis (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.omnisIngratitudoSemperEstPeccatumMortale ∧
  M.qualIngratitudoMortalis.simpliciter .omissioRetributionis

theorem OBJ_OmnisIngratitudoMortalis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_OmnisIngratitudoMortalis M := by
  intro M hB hM
  rcases thm_II_II_q107_a3 M hB with ⟨_, _, _, hNonMort, _⟩
  exact hNonMort hM.1

theorem OBJ_OmnisIngratitudoMortalis_counterfeit_sat :
    ∃ M_counter, OBJ_OmnisIngratitudoMortalis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q105_Q109_DeIustitiaState := {
    baseState with
    omnisIngratitudoSemperEstPeccatumMortale := True
    qualIngratitudoMortalis := { baseState.qualIngratitudoMortalis with
      simpliciter := fun x => x = .omissioRetributionis }
  }
  have hMut : OBJ_OmnisIngratitudoMortalis M_counter := ⟨trivial, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_OmnisIngratitudoMortalis_refuted M_counter hB hMut⟩

/-! ### Historical Counter-Position Mutants (`MUT-*`, 3 Mutants) -/

/-- Vindictive license / juridical abuse permitting vengeance out of hatred and inflictive human punishment of the innocent (`II-II.q108.a1, a4`). -/
def MUT_VindicatioOdioEtPunireInnocentes (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.vindicatioExOdioVelDelectationeMaliEstLicita ∧
  M.iudexHumanusLicitePunitInnocentesInflictive

theorem MUT_VindicatioOdioEtPunireInnocentes_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_VindicatioOdioEtPunireInnocentes M := by
  intro M hB hM
  rcases thm_II_II_q108_a1 M hB with ⟨_, _, _, hNonOdio, _⟩
  exact hNonOdio hM.1

theorem MUT_VindicatioOdioEtPunireInnocentes_counterfeit_sat :
    ∃ M_counter, MUT_VindicatioOdioEtPunireInnocentes M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q105_Q109_DeIustitiaState := {
    baseState with
    vindicatioExOdioVelDelectationeMaliEstLicita := True
    iudexHumanusLicitePunitInnocentesInflictive := True
  }
  have hMut : MUT_VindicatioOdioEtPunireInnocentes M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_VindicatioOdioEtPunireInnocentes_refuted M_counter hB hMut⟩

/-- Transcendental collapse & boastful inversion conflating *verum* and *bonum* *secundum rationem* while elevating boasting above truthfulness (`II-II.q109.aa.2, 4`). -/
def MUT_VerumBonumIdenticaRationeEtIactantia (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.verumEtBonumIdenticaSecundumRationem ∧
  M.iactantiaMaiorEstVirtuteVeritatis

theorem MUT_VerumBonumIdenticaRationeEtIactantia_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_VerumBonumIdenticaRationeEtIactantia M := by
  intro M hB hM
  rcases thm_II_II_q109_a2 M hB with ⟨_, _, _, _, _, _, hNonId, _⟩
  exact hNonId hM.1

theorem MUT_VerumBonumIdenticaRationeEtIactantia_counterfeit_sat :
    ∃ M_counter, MUT_VerumBonumIdenticaRationeEtIactantia M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q105_Q109_DeIustitiaState := {
    baseState with
    verumEtBonumIdenticaSecundumRationem := True
    iactantiaMaiorEstVirtuteVeritatis := True
  }
  have hMut : MUT_VerumBonumIdenticaRationeEtIactantia M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_VerumBonumIdenticaRationeEtIactantia_refuted M_counter hB hMut⟩

/-- Structural Disputatio flattening collapsing the three non-bijective resolution topologies (`II-II.q106.a2`, `II-II.q107.a3`, `II-II.q109.a4`). -/
def MUT_DisputatioBijectiveCollapse (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q106_a2 ∨
  ¬ M.estArticulusNonBijectivus id_II_II_q107_a3 ∨
  ¬ M.estArticulusNonBijectivus id_II_II_q109_a4

theorem MUT_DisputatioBijectiveCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_DisputatioBijectiveCollapse M := by
  intro M hB hM
  rcases hM with h106 | h107 | h109
  · exact h106 (disputatio_II_II_q106_a2_non_bijective M hB).1
  · exact h107 (disputatio_II_II_q107_a3_non_bijective M hB).1
  · exact h109 (disputatio_II_II_q109_a4_non_bijective M hB).1

theorem MUT_DisputatioBijectiveCollapse_counterfeit_sat :
    ∃ M_counter, MUT_DisputatioBijectiveCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q105_Q109_DeIustitiaState := {
    baseState with
    estArticulusNonBijectivus := fun _ => False
  }
  have hMut : MUT_DisputatioBijectiveCollapse M_counter := Or.inl id
  exact ⟨M_counter, hMut, fun hB => MUT_DisputatioBijectiveCollapse_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.II_II_Q105_Q109_DeIustitiaMutants
