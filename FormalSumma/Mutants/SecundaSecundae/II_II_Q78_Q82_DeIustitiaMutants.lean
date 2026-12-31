import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q78_Q82_DeIustitia

/-!
@provenance st_id="II-II.q78.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "MediumRationis", "Usura", "Mutuum", "Transgressio", "Omissio", "Religio", "Sanctitas", "Devotio", "VirtusTheologica", "ActusHumanus", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 78-82 comprising 4 OBJ-* objection mutants and 3 MUT-* historical counter-position mutants. Each mutant is proved both refuted by RespondeoBody and counterfeit-satisfiable via a surgical mutation of a valid Ω₀-grounded base state."
-/
namespace FormalSumma.Mutants.II_II_Q78_Q82_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q78_Q82_DeIustitia
open FormalSumma.Adjudicated.II_II_Q78_Q82_DeIustitia

/-! ### Surgical Base State (Valid `RespondeoBody` Witness for Adversarial Mutations) -/

private def baseState : II_II_Q78_Q82_DeIustitiaState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => False.elim h
    conv_impl_poss := fun _ h => h
  }
  lexPraecepti := {
    estOrdinatioRationis := True
    adBonumCommune := petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := Ω₀.agents.length = 2
    praecipit := fun r => r = ratio_PraeceptumNegativum
  }
  qualMutuumSubUsura := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_MutuumSubUsura
  }
  qualGraviorTransgressio := {
    simpliciter := fun r => r = ratio_TransgressioVsOmissio
    secundumQuid := fun c r => c = ratio_CasusGraviorParticularis ∧ r = ratio_OmissioParticularis
  }
  distReligioEtSanctitas := {
    idemRe := fun a b => (a = ratio_Religio ∧ b = ratio_Sanctitas) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  usuraEstSecundumSeIniusta := True
  ususConsumptibiliumEstIpsorumConsumptio := True
  ususPecuniaePrincipalisEstInCommutatione := True
  ususEtDominiumConsumptibiliumSeparabilia := False
  mediumUsuraeViolatMediumRei := True
  mediumIustitiaeInUsura := .mediumRei
  genusReiPecuniae := .resConsumptibilisUsu
  genusReiDomus := .resNonConsumptibilisUsu
  teneturRestituereUsuram := True
  recompensatioMensurabilisExPactoIllicita := True
  donumGratuitumSineObligationeLicitum := True
  recompensatioBenevolentiaeLicita := True
  licetExigerePretiumPecuniaeExPacto := False
  recompensatioMutuiLicita := fun m =>
    match m with
    | .pretiumPecuniaMensurabileExPacto  => False
    | .donumGratuitumSineObligatione     => True
    | .benevolentiaNonMensurabilisPecunia => True
  compensatioDamniEmergentisLicita := True
  pactumDeLucroCessanteLicitum := False
  teneturRestituereSortemUsurariam := True
  lucrumExPecuniaEstFructusIndustriae := True
  teneturRestituereLucrumIndustriaeDePecunia := False
  teneturRestituereFructusReiNonConsumptibilis := True
  inducereAdUsuramLicitum := False
  utiMalitiaUsurariiAdBonumFinemLicitum := True
  mutuumSubUsuraLicitumSimpliciter := False
  mutuumSubUsuraLicitumPerAccidens := True
  causalitasCooperatioMutuumSubUsura := .perAccidens
  declinareEtFacereSuntPartesQuasiIntegrales := True
  facereBonumConstituitAequalitatem := True
  declinareAMaloConservatAequalitatem := True
  declinareEtFacereSuntPartesSubiectivae := False
  transgressioEstContraPraeceptumNegativum := True
  transgressioFormaliterEstSpecialePeccatum := True
  transgressioMaterialiterCommunisPeccatis := True
  transgressioOpponiturPraeceptoAffirmativo := False
  omissioEstPraetermissioBoniDebiti := True
  omissioEstSpecialePeccatumOppositumIustitiae := True
  omissioDistinctaATransgressione := True
  omissioRequiratActumEssentialem := False
  omissioSemperPeccatumSineVoluntate := False
  modusOppositionisTransgressionis := .contrarietasActuiVirtutis
  modusOppositionisOmissionis := .negatioActusVirtutis
  transgressioSimpliciterGraviorOmissione := True
  omissioSimpliciterGraviorTransgressione := False
  aliquaOmissioGraviorAliquaTransgressione := True
  virtutesAnnexaeConveniuntAdAlterum := True
  virtutesAnnexaeDeficiuntAPerfectaIustitia := True
  enumeratioTulliiConveniens := True
  causaDefectusAnnexae := fun v =>
    match v with
    | .religio     => .defectusAequalitatis
    | .pietas      => .defectusAequalitatis
    | .observantia => .defectusAequalitatis
    | .veritas     => .defectusDebitiLegalisNecessariumHonestati
    | .gratia      => .defectusDebitiLegalisNecessariumHonestati
    | .vindicatio  => .defectusDebitiLegalisNecessariumHonestati
    | .liberalitas => .defectusDebitiLegalisAdMaioremHonestatem
    | .affabilitas => .defectusDebitiLegalisAdMaioremHonestatem
  religioPietasObservantiaDeficiuntAequalitate := True
  veritasGratiaVindicatioDeficiuntDebitoLegali := True
  virtutesAnnexaeAequanturPerfectaeIustitiae := False
  religioProprieOrdinatAdSolumDeum := True
  actusAliarumVirtutumImperanturAReligione := True
  religioElicitActusAdCreaturamUtFinem := False
  religioEstVirtus := True
  reddereDeoDebitumHonoremHabetRationemBoni := True
  religioEstPassioSineHabituVirtutis := False
  religioEstUnaVirtus := True
  ratioObiectiReligionisEstUnica := True
  diversitasActuumMultiplicatReligionem := False
  religioEstSpecialisVirtusDistincta := True
  singularisExcellentiaDeiExigitSpecialemHonorem := True
  religioEstVirtusGeneralisPerPraedicationem := False
  religioEstVirtusMoralis := True
  religioEstVirtusTheologica := False
  deusEstFinisReligionisNonObiectumMateriale := True
  obiectumReligionisEstCultusDei := True
  religioObservatMediumSecundumFacultatem := True
  religioPraeeminetInterVirtutesMorales := True
  religioPropinquiusAcceditAdDeum := True
  religioEstInferiorAliisVirtutibusMoralibus := False
  religioHabetActusInterioresPrincipales := True
  religioHabetActusExterioresSecundarios := True
  mensHumanaIndigetSensibiliumManuductione := True
  actusExterioresSuntPrincipalesInReligione := False
  ordoActusReligionis := fun _ => True
  religioEtSanctitasSuntIdemRe := True
  religioEtSanctitasDifferuntRatione := True
  religioEtSanctitasDifferuntEssentialiter := False
  devotioEstSpecialisActusVoluntatis := True
  devotioEstPromptaVoluntasAdServitiumDei := True
  genusActusDevotionis := .actusHumanus
  devotioEstPassioSineVoluntate := False
  devotioEstActusReligionis := True
  eiusdemVirtutisEstVelleEtPrompteVelle := True
  devotioPertinetAdCaritatemNonReligionem := False
  deusEstCausaExtrinsecaPrincipalisDevotionis := True
  meditatioEstCausaIntrinsecaDevotionis := True
  duplexConsideratioExcitatDevotionem := True
  meditatioSolaSineDeoSufficitAdDevotionem := False
  gaudiumSpiritualeEstEffectusPrincipalisPerSe := True
  tristitiaSecundumDeumEstEffectusPerAccidens := True
  modusEffectusGaudiiDevotionis := .perSe
  modusEffectusTristitiaeDevotionis := .perAccidens
  tristitiaEstEffectusPrincipalisPerSe := False
  numObiectiones := fun aid =>
    if aid = id_II_II_q78_a1 ∨ aid = id_II_II_q78_a2 then 7
    else if aid = id_II_II_q80_a1 ∨ aid = id_II_II_q81_a1 then 5
    else if aid = id_II_II_q79_a3 ∨ aid = id_II_II_q79_a4 then 4
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q80_a1 then 0 else 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q78_a1 ∨ aid = id_II_II_q78_a2 then 7
    else if aid = id_II_II_q80_a1 ∨ aid = id_II_II_q81_a1 then 5
    else if aid = id_II_II_q79_a3 ∨ aid = id_II_II_q79_a4 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q78_a1 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
       (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨
       (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise) ∨
       (res = 7 ∧ obj = 7 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q78_a2 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
       (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨
       (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise) ∨
       (res = 7 ∧ obj = 7 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q78_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q78_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q79_a1 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q79_a2 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q79_a3 ∧
      ((res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q79_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q80_a1 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4 ∨ res = 5) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a1 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
       (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
       (res = 5 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3 ∨ obj = 4 ∨ obj = 5) ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q81_a2 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a5 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a6 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q81_a7 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .distinguishedSecundumQuid) ∨
    (aid = id_II_II_q81_a8 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q82_a1 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q82_a2 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q82_a3 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q82_a4 ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise)
  directeResponsus := fun aid obj => aid = id_II_II_q79_a3 ∧ obj = 1
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q79_a3 ∨ aid = id_II_II_q81_a1

/-! ### Objection Mutants (`OBJ-*`, 4 Mutants) -/

/-- `ST II-II, q. 78, a. 1, obj. 4-5`: Treats use and ownership of consumptible money as separable, denying usury violates `mediumRei`. -/
def OBJ_UsusPecuniaeSeparabilisADominio (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.ususEtDominiumConsumptibiliumSeparabilia ∧
  ¬ M.usuraEstSecundumSeIniusta ∧
  M.mediumIustitiaeInUsura = .mediumRationis

theorem OBJ_UsusPecuniaeSeparabilisADominio_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_UsusPecuniaeSeparabilisADominio M := by
  intro M hB hM
  rcases thm_II_II_q78_a1 M hB with ⟨_, _, _, _, hNonSep, _⟩
  exact hNonSep hM.1

theorem OBJ_UsusPecuniaeSeparabilisADominio_counterfeit_sat :
    ∃ M_counter, OBJ_UsusPecuniaeSeparabilisADominio M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q78_Q82_DeIustitiaState := {
    baseState with
    ususEtDominiumConsumptibiliumSeparabilia := True
    usuraEstSecundumSeIniusta := False
    mediumIustitiaeInUsura := .mediumRationis
  }
  have hMut : OBJ_UsusPecuniaeSeparabilisADominio M_counter := ⟨trivial, id, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_UsusPecuniaeSeparabilisADominio_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 78, a. 4, obj. 1-3`: Claims borrowing under usury is lawful *simpliciter* and *per se* cooperation. -/
def OBJ_MutuumSubUsuraLicitumSimpliciter (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.mutuumSubUsuraLicitumSimpliciter ∧
  M.qualMutuumSubUsura.simpliciter ratio_MutuumSubUsura ∧
  M.causalitasCooperatioMutuumSubUsura = .perSe

theorem OBJ_MutuumSubUsuraLicitumSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_MutuumSubUsuraLicitumSimpliciter M := by
  intro M hB hM
  rcases thm_II_II_q78_a4 M hB with ⟨_, _, _, hNonSimp, _⟩
  exact hNonSimp hM.1

theorem OBJ_MutuumSubUsuraLicitumSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_MutuumSubUsuraLicitumSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q78_Q82_DeIustitiaState := {
    baseState with
    mutuumSubUsuraLicitumSimpliciter := True
    qualMutuumSubUsura := { baseState.qualMutuumSubUsura with
      simpliciter := fun r => r = ratio_MutuumSubUsura }
    causalitasCooperatioMutuumSubUsura := .perSe
  }
  have hMut : OBJ_MutuumSubUsuraLicitumSimpliciter M_counter := ⟨trivial, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_MutuumSubUsuraLicitumSimpliciter_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 79, a. 4, obj. 1-4`: Asserts omission is *simpliciter* graver than transgression. -/
def OBJ_OmissioGraviorTransgressioneSimpliciter (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.omissioSimpliciterGraviorTransgressione ∧
  ¬ M.transgressioSimpliciterGraviorOmissione

theorem OBJ_OmissioGraviorTransgressioneSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_OmissioGraviorTransgressioneSimpliciter M := by
  intro M hB hM
  rcases thm_II_II_q79_a4 M hB with ⟨_, _, _, _, _, hNonOSimp, _⟩
  exact hNonOSimp hM.1

theorem OBJ_OmissioGraviorTransgressioneSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_OmissioGraviorTransgressioneSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q78_Q82_DeIustitiaState := {
    baseState with
    omissioSimpliciterGraviorTransgressione := True
    transgressioSimpliciterGraviorOmissione := False
  }
  have hMut : OBJ_OmissioGraviorTransgressioneSimpliciter M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_OmissioGraviorTransgressioneSimpliciter_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 81, a. 5, obj. 1-3`: Classifies religion as a theological virtue rather than a moral virtue. -/
def OBJ_ReligioEstVirtusTheologica (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.religioEstVirtusTheologica ∧
  ¬ M.religioEstVirtusMoralis

theorem OBJ_ReligioEstVirtusTheologica_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_ReligioEstVirtusTheologica M := by
  intro M hB hM
  rcases thm_II_II_q81_a5 M hB with ⟨_, _, hNonTh, _⟩
  exact hNonTh hM.1

theorem OBJ_ReligioEstVirtusTheologica_counterfeit_sat :
    ∃ M_counter, OBJ_ReligioEstVirtusTheologica M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q78_Q82_DeIustitiaState := {
    baseState with
    religioEstVirtusTheologica := True
    religioEstVirtusMoralis := False
  }
  have hMut : OBJ_ReligioEstVirtusTheologica M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_ReligioEstVirtusTheologica_refuted M_counter hB hMut⟩

/-! ### Historical Counter-Position Mutants (`MUT-*`, 3 Mutants) -/

/-- Ritual externalism elevating exterior corporeal signs above principal interior acts of religion (`II-II.q81.a7`). -/
def MUT_ExternalismOverInteriorWorship (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.actusExterioresSuntPrincipalesInReligione ∧
  ¬ M.religioHabetActusInterioresPrincipales

theorem MUT_ExternalismOverInteriorWorship_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_ExternalismOverInteriorWorship M := by
  intro M hB hM
  rcases thm_II_II_q81_a7 M hB with ⟨_, _, _, _, hNonExtP, _⟩
  exact hNonExtP hM.1

theorem MUT_ExternalismOverInteriorWorship_counterfeit_sat :
    ∃ M_counter, MUT_ExternalismOverInteriorWorship M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q78_Q82_DeIustitiaState := {
    baseState with
    actusExterioresSuntPrincipalesInReligione := True
    religioHabetActusInterioresPrincipales := False
  }
  have hMut : MUT_ExternalismOverInteriorWorship M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_ExternalismOverInteriorWorship_refuted M_counter hB hMut⟩

/-- Anti-voluntarist affective reduction treating devotion as a non-deliberate passion detached from religion (`II-II.q82.aa.1-2`). -/
def MUT_DevotioPassioNonReligio (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.devotioEstPassioSineVoluntate ∧
  M.genusActusDevotionis = .actusHominis ∧
  M.devotioPertinetAdCaritatemNonReligionem

theorem MUT_DevotioPassioNonReligio_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_DevotioPassioNonReligio M := by
  intro M hB hM
  rcases thm_II_II_q82_a1 M hB with ⟨_, _, _, _, _, hNonPas, _⟩
  exact hNonPas hM.1

theorem MUT_DevotioPassioNonReligio_counterfeit_sat :
    ∃ M_counter, MUT_DevotioPassioNonReligio M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q78_Q82_DeIustitiaState := {
    baseState with
    devotioEstPassioSineVoluntate := True
    genusActusDevotionis := .actusHominis
    devotioPertinetAdCaritatemNonReligionem := True
  }
  have hMut : MUT_DevotioPassioNonReligio M_counter := ⟨trivial, rfl, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_DevotioPassioNonReligio_refuted M_counter hB hMut⟩

/-- Structural Disputatio flattening collapsing the non-bijective resolution topologies of `II-II.q79.a3` and `II-II.q81.a1`. -/
def MUT_DisputatioBijectiveCollapse (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q79_a3 ∨
  ¬ M.estArticulusNonBijectivus id_II_II_q81_a1

theorem MUT_DisputatioBijectiveCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_DisputatioBijectiveCollapse M := by
  intro M hB hM
  rcases hM with h79 | h81
  · exact h79 (disputatio_II_II_q79_a3_non_bijective M hB).1
  · exact h81 (disputatio_II_II_q81_a1_non_bijective M hB).1

theorem MUT_DisputatioBijectiveCollapse_counterfeit_sat :
    ∃ M_counter, MUT_DisputatioBijectiveCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q78_Q82_DeIustitiaState := {
    baseState with
    estArticulusNonBijectivus := fun _ => False
  }
  have hMut : MUT_DisputatioBijectiveCollapse M_counter := Or.inl id
  exact ⟨M_counter, hMut, fun hB => MUT_DisputatioBijectiveCollapse_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 78, a. 2, ad 1`: Claims contracting to sell probable foregone gain (*lucrum cessans*) is lawful. -/
def OBJ_q78_a2_LucrumCessansLicitum (M : II_II_Q78_Q82_DeIustitiaState) : Prop :=
  M.pactumDeLucroCessanteLicitum

theorem OBJ_q78_a2_LucrumCessansLicitum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q78_a2_LucrumCessansLicitum M := by
  intro M hB hM
  exact (thm_II_II_q78_a2 M hB).2.2.2.2.2.2.2.2.2.1 hM

theorem OBJ_q78_a2_LucrumCessansLicitum_counterfeit_sat :
    ∃ M_counter, OBJ_q78_a2_LucrumCessansLicitum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q78_Q82_DeIustitiaState := {
    baseState with
    pactumDeLucroCessanteLicitum := True
  }
  have hMut : OBJ_q78_a2_LucrumCessansLicitum M_counter := trivial
  exact ⟨M_counter, hMut, fun hB => OBJ_q78_a2_LucrumCessansLicitum_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.II_II_Q78_Q82_DeIustitiaMutants
