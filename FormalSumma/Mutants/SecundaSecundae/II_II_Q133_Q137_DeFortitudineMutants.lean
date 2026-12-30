import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q133_Q137_DeFortitudine

/-!
@provenance st_id="II-II.q133.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Pusillanimitas", "Magnificentia", "Parvificentia", "Consumptio", "Patientia", "Longanimitas", "Perseverantia", "Constantia", "Virtus", "Vitium", "Gratia", "Caritas", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 133-137 comprising 3 OBJ-* objection mutants and 3 MUT-* historical counter-position mutants. Each mutant is proved both refuted by RespondeoBody and counterfeit-satisfiable via a surgical mutation of a valid Ω₀-grounded base state."
-/
namespace FormalSumma.Mutants.II_II_Q133_Q137_DeFortitudineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q133_Q137_DeFortitudine
open FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine

/-! ### Surgical Base State (Valid `RespondeoBody` Witness for Adversarial Mutations) -/

private def baseState : II_II_Q133_Q137_DeFortitudineState where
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
  genusActusHumani := .actusHumanus
  mediumMagnificentiae := .mediumRationis
  statusInVia := .inVia
  statusInPatria := .comprehensorBeatus
  qualNocumentumProximo := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_NocumentumPusillanimitatis
  }
  qualPatientiaMaxima := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_PatientiaMaxima
  }
  distMagnificentiaElectio := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distParvificentiaIllib := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distPatientiaLonganimitas := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distPerseverantiaConstantia := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distPerseverantiaActus := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  -- Quaestio 133: De pusillanimitate
  q133_a1_pusillanimitasEstPeccatum := True
  q133_a1_contrariaturNaturaliInclinationiCommensuratae := True
  q133_a1_omissioActusCommensuratiPotentiaeEstPeccatum := True
  q133_a1_habitusVirtutisNonExcluditPeccatumInUsu := True
  q133_a1_nocumentumProximoPerAccidensPerOmissionem := True
  q133_a1_pusillanimitasEstVirtusVelIndifferens := False
  q133_a2_pusillanimitasOpponiturMagnanimitati := True
  q133_a2_classificatioSecundumSpeciemNonCausamVelEffectum := True
  q133_a2_parvitasAnimiCircaMagnaOpponiturMagnitudini := True
  q133_a2_graviorPraesumptioneSecundumPropriamSpeciem := True
  q133_a2_oppositioPusillanimitatis := .perDefectum
  q133_a2_pusillanimitasOpponiturDirectePrudentiae := False
  -- Quaestio 134: De magnificentia
  q134_a1_magnificentiaEstVirtus := True
  q134_a1_virtusSecundumUltimumPotentiaeInBono := True
  q134_a1_facereMagnumSecundumRegulamRationisEstVirtus := True
  q134_a1_facereStrictumCircaFactibileExteriusPerArtem := True
  q134_a1_magnificentiaEstSolaArsVelSuperfluitas := False
  q134_a2_magnificentiaEstVirtusSpecialis := True
  q134_a2_distinctaAMagnanimitateCircaFactibileMagnum := True
  q134_a2_ordinaturChieflyAdHonoremDeiEtReligionem := True
  q134_a2_distinctaALiberalitateCircaMagnitudinemOperis := True
  q134_a2_magnificentiaIdemCumMagnanimitate := False
  q134_a3_materiaMagnificentiaeSuntMagniSumptus := True
  q134_a3_moderaturAmoremPecuniaeCircaMagnasExpensas := True
  q134_a3_principalisActusEstElectioInteriorNonDivitiae := True
  q134_a3_pauperPotestHabereHabitualiterMagnificentiam := True
  q134_a3_pauperesExcludunturAbHabituMagnificentiae := False
  q134_a4_magnificentiaEstParsPotentialisFortitudinis := True
  q134_a4_tenditAdArduumPerSpemCircaDamnumPecuniae := True
  q134_a4_parsMagnificentiae := .parsPotentialis
  q134_a4_subiectumMagnificentiae := .irascibilisCircaSpemMagniOperis
  q134_a4_magnificentiaEstParsSubiectivaFortitudinis := False
  -- Quaestio 135: De parvificentia
  q135_a1_parvificentiaEstVitium := True
  q135_a1_speciesActusMoralisSumiturAFinisIntentione := True
  q135_a1_parvificusPrincipaliterIntenditMinimumImpendere := True
  q135_a1_corrumpitProportionemOperisEtSumptusExTimore := True
  q135_a1_differtAbIlliberalitateCircaMagnosSumptus := True
  q135_a1_parvificentiaIdemCumIlliberalitate := False
  q135_a2_vitiumExcessusOpponiturParvificentiae := True
  q135_a2_consumptioSiveBanausiaExceditProportionemOperis := True
  q135_a2_consumptioSquandersInParvisEtDeficitInMagnis := True
  q135_a2_oppositioConsumptionis := .perExcessum
  q135_a2_consumptioNonOpponiturMagnificentiaePerExcessum := False
  -- Quaestio 136: De patientia
  q136_a1_patientiaEstVirtus := True
  q136_a1_conservatBonumRationisContraTristitiamPraesentem := True
  q136_a1_manetInPatriaSecundumHabitualemDispositionem := True
  q136_a1_fundatFructumInDelectationeOperationis := True
  q136_a1_patientiaEstSolaPassioVelNonManetInPatria := False
  q136_a2_patientiaNonEstMaximaVirtutumSimpliciter := True
  q136_a2_virtutesConstitutivaeBoniPraecelluntRemoventes := True
  q136_a2_theologicaePrudentiaIustitiaFortitudoPraecellunt := True
  q136_a2_patientiaEstSimpliciterMaximaVirtutum := False
  q136_a3_veraPatientiaNonHabeturSineGratia := True
  q136_a3_tristitiaNumquamEligiturPerSeSedPropterBonum := True
  q136_a3_praeferreBonumGratiaeOmnibusExigitCaritatem := True
  q136_a3_distinguiturADuritiaEtPatientiaPoliticaNaturali := True
  q136_a3_veraPatientiaHabeturSineGratiaEtCaritate := False
  q136_a4_patientiaEstParsPotentialisFortitudinis := True
  q136_a4_sustinetTristitiasMinoresMortalibusInConcupisc := True
  q136_a4_parsPatientiae := .parsPotentialis
  q136_a4_subiectumPatientiae := .concupiscibilisCircaTristitiamPresentem
  q136_a4_patientiaEstParsSubiectivaFortitudinis := False
  q136_a5_patientiaDiffertALonganimitatePropriaRatione := True
  q136_a5_patientiaSustinetTristitiamPraesentem := True
  q136_a5_longanimitasSustinetDilationemBoniDistantis := True
  q136_a5_conveniuntSecundumQuidInSustinentiaFortitudinis := True
  q136_a5_patientiaEtLonganimitasNonDifferuntRatione := False
  -- Quaestio 137: De perseverantia
  q137_a1_perseverantiaEstVirtusSpecialis := True
  q137_a1_diuturnitasTemporisInducitSpecialemDifficultatem := True
  q137_a1_distinguiturHabitusAbActuUsqueInFinem := True
  q137_a1_diuturnitasNonFacitSpecialemDifficultatem := False
  q137_a2_perseverantiaEstParsPotentialisFortitudinis := True
  q137_a2_annectiturSecundumModumFirmitatisNonMateriam := True
  q137_a2_parsPerseverantiae := .parsPotentialis
  q137_a2_subiectumPerseverantiae := .irascibilisCircaDiuturnitatemTemporis
  q137_a2_perseverantiaEstParsSubiectivaFortitudinis := False
  q137_a3_constantiaPertinetAdPerseverantiamQuoadFinem := True
  q137_a3_perseverantiaSustinetDifficultatemExDiuturnitate := True
  q137_a3_constantiaSustinetDifficultatemExExternisImped := True
  q137_a3_perseverantiaEtConstantiaNonDifferuntCircaImped := False
  q137_a4_habitusPerseverantiaeExigitGratiamHabitualem := True
  q137_a4_actusFinalisUsqueAdMortemExigitAuxiliumSpeciale := True
  q137_a4_liberumArbitriumRemanetVertibileSubGratia := True
  q137_a4_modusHabitus := .habitusInfusus
  q137_a4_modusActusFinalis := .actusFinalisUsqueAdMortem
  q137_a4_liberumArbitriumCumGratiaSufficitSineAuxilio := False
  -- Disputatio topology
  numObiectiones := fun aid =>
    if aid = id_II_II_q133_a1 ∨ aid = id_II_II_q133_a2 ∨
       aid = id_II_II_q134_a1 ∨ aid = id_II_II_q134_a3 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q136_a5 then 1
    else if aid = id_II_II_q133_a1 ∨ aid = id_II_II_q133_a2 ∨
            aid = id_II_II_q134_a1 ∨ aid = id_II_II_q134_a3 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q133_a1 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
       (res = obj ∧ (res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q133_a2 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q134_a1 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q134_a2 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q134_a3 ∧
      (((res = 1 ∨ res = 3) ∧ obj = res ∧ mode = .refutedPremise) ∨
       ((res = 2 ∨ res = 4) ∧ obj = res ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q134_a4 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
       ((res = 2 ∨ res = 3) ∧ obj = res ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q135_a1 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q135_a2 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q136_a1 ∧
      (((res = 1 ∨ res = 2) ∧ obj = res ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q136_a2 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
       ((res = 2 ∨ res = 3) ∧ obj = res ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q136_a3 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q136_a4 ∧
      (((res = 1 ∨ res = 2) ∧ obj = res ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q136_a5 ∧
      res = 1 ∧ obj = 3 ∧ mode = .concededSecundumQuid) ∨
    (aid = id_II_II_q137_a1 ∧
      ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
       ((res = 2 ∨ res = 3) ∧ obj = res ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q137_a2 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q137_a3 ∧
      res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3) ∧ mode = .refutedPremise) ∨
    (aid = id_II_II_q137_a4 ∧
      (((res = 1 ∨ res = 2) ∧ obj = res ∧ mode = .refutedPremise) ∨
       (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid)))
  directeResponsus := fun aid obj =>
    aid = id_II_II_q136_a5 ∧ (obj = 1 ∨ obj = 2)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q136_a5

/-! ### Objection Mutants (`OBJ-*`, 3 Mutants) -/

/-- `ST II-II, q. 133, a. 1, obj. 1-4`: Treats pusillanimity as a virtue or morally indifferent rather than a sin, claiming neighbor-injury holds *simpliciter*. -/
def OBJ_PusillanimitasEstVirtusVelIndifferens (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q133_a1_pusillanimitasEstVirtusVelIndifferens ∧
  ¬ M.q133_a1_pusillanimitasEstPeccatum ∧
  M.qualNocumentumProximo.simpliciter ratio_NocumentumPusillanimitatis

theorem OBJ_PusillanimitasEstVirtusVelIndifferens_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody M →
      ¬ OBJ_PusillanimitasEstVirtusVelIndifferens M := by
  intro M hB hM
  rcases thm_II_II_q133_a1 M hB with ⟨_, _, _, _, _, hNot, _⟩
  exact hNot hM.1

theorem OBJ_PusillanimitasEstVirtusVelIndifferens_counterfeit_sat :
    ∃ M_counter, OBJ_PusillanimitasEstVirtusVelIndifferens M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody M_counter := by
  let M_counter : II_II_Q133_Q137_DeFortitudineState := {
    baseState with
    q133_a1_pusillanimitasEstVirtusVelIndifferens := True
    q133_a1_pusillanimitasEstPeccatum := False
    qualNocumentumProximo := { baseState.qualNocumentumProximo with
      simpliciter := fun r => r = ratio_NocumentumPusillanimitatis }
  }
  have hMut : OBJ_PusillanimitasEstVirtusVelIndifferens M_counter := ⟨trivial, id, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_PusillanimitasEstVirtusVelIndifferens_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 134, a. 3, obj. 4 & a. 4, obj. 1-3`: Excludes the poor from even habitual magnificence and collapses magnificence into a subjective part of fortitude. -/
def OBJ_PauperesExcludunturAMagnificentia (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q134_a3_pauperesExcludunturAbHabituMagnificentiae ∧
  ¬ M.q134_a3_pauperPotestHabereHabitualiterMagnificentiam ∧
  M.q134_a4_parsMagnificentiae = .parsSubiectiva

theorem OBJ_PauperesExcludunturAMagnificentia_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody M →
      ¬ OBJ_PauperesExcludunturAMagnificentia M := by
  intro M hB hM
  rcases thm_II_II_q134_a3 M hB with ⟨_, _, _, _, _, _, hNot, _⟩
  exact hNot hM.1

theorem OBJ_PauperesExcludunturAMagnificentia_counterfeit_sat :
    ∃ M_counter, OBJ_PauperesExcludunturAMagnificentia M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody M_counter := by
  let M_counter : II_II_Q133_Q137_DeFortitudineState := {
    baseState with
    q134_a3_pauperesExcludunturAbHabituMagnificentiae := True
    q134_a3_pauperPotestHabereHabitualiterMagnificentiam := False
    q134_a4_parsMagnificentiae := .parsSubiectiva
  }
  have hMut : OBJ_PauperesExcludunturAMagnificentia M_counter := ⟨trivial, id, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_PauperesExcludunturAMagnificentia_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 136, a. 2, obj. 1-3`: Asserts patience is *simpliciter* the greatest of all virtues, preceding theological virtues, prudence, justice, and fortitude. -/
def OBJ_PatientiaSimpliciterMaximaVirtutum (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q136_a2_patientiaEstSimpliciterMaximaVirtutum ∧
  ¬ M.q136_a2_patientiaNonEstMaximaVirtutumSimpliciter ∧
  M.qualPatientiaMaxima.simpliciter ratio_PatientiaMaxima

theorem OBJ_PatientiaSimpliciterMaximaVirtutum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody M →
      ¬ OBJ_PatientiaSimpliciterMaximaVirtutum M := by
  intro M hB hM
  rcases thm_II_II_q136_a2 M hB with ⟨_, _, _, hNot, _⟩
  exact hNot hM.1

theorem OBJ_PatientiaSimpliciterMaximaVirtutum_counterfeit_sat :
    ∃ M_counter, OBJ_PatientiaSimpliciterMaximaVirtutum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody M_counter := by
  let M_counter : II_II_Q133_Q137_DeFortitudineState := {
    baseState with
    q136_a2_patientiaEstSimpliciterMaximaVirtutum := True
    q136_a2_patientiaNonEstMaximaVirtutumSimpliciter := False
    qualPatientiaMaxima := { baseState.qualPatientiaMaxima with
      simpliciter := fun r => r = ratio_PatientiaMaxima }
  }
  have hMut : OBJ_PatientiaSimpliciterMaximaVirtutum M_counter := ⟨trivial, id, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_PatientiaSimpliciterMaximaVirtutum_refuted M_counter hB hMut⟩

/-! ### Historical Counter-Position Mutants (`MUT-*`, 3 Mutants) -/

/-- Pelagian naturalism claiming true patience is attainable without infused grace and charity (`II-II.q136.a3`). -/
def MUT_PelagianPatientiaSineGratia (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q136_a3_veraPatientiaHabeturSineGratiaEtCaritate ∧
  ¬ M.q136_a3_veraPatientiaNonHabeturSineGratia

theorem MUT_PelagianPatientiaSineGratia_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody M →
      ¬ MUT_PelagianPatientiaSineGratia M := by
  intro M hB hM
  rcases thm_II_II_q136_a3 M hB with ⟨_, _, _, _, hNot, _⟩
  exact hNot hM.1

theorem MUT_PelagianPatientiaSineGratia_counterfeit_sat :
    ∃ M_counter, MUT_PelagianPatientiaSineGratia M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody M_counter := by
  let M_counter : II_II_Q133_Q137_DeFortitudineState := {
    baseState with
    q136_a3_veraPatientiaHabeturSineGratiaEtCaritate := True
    q136_a3_veraPatientiaNonHabeturSineGratia := False
  }
  have hMut : MUT_PelagianPatientiaSineGratia M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_PelagianPatientiaSineGratia_refuted M_counter hB hMut⟩

/-- Semi-Pelagian sufficiency claiming free choice under habitual grace needs no special divine *auxilium* for final perseverance (`II-II.q137.a4`). -/
def MUT_SemiPelagianPerseverantiaSineAuxilio (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q137_a4_liberumArbitriumCumGratiaSufficitSineAuxilio ∧
  ¬ M.q137_a4_actusFinalisUsqueAdMortemExigitAuxiliumSpeciale

theorem MUT_SemiPelagianPerseverantiaSineAuxilio_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody M →
      ¬ MUT_SemiPelagianPerseverantiaSineAuxilio M := by
  intro M hB hM
  rcases thm_II_II_q137_a4 M hB with ⟨_, _, _, _, _, hNot, _⟩
  exact hNot hM.1

theorem MUT_SemiPelagianPerseverantiaSineAuxilio_counterfeit_sat :
    ∃ M_counter, MUT_SemiPelagianPerseverantiaSineAuxilio M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody M_counter := by
  let M_counter : II_II_Q133_Q137_DeFortitudineState := {
    baseState with
    q137_a4_liberumArbitriumCumGratiaSufficitSineAuxilio := True
    q137_a4_actusFinalisUsqueAdMortemExigitAuxiliumSpeciale := False
  }
  have hMut : MUT_SemiPelagianPerseverantiaSineAuxilio M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_SemiPelagianPerseverantiaSineAuxilio_refuted M_counter hB hMut⟩

/-- Conceptual and structural collapse conflating patience with longanimity and erasing the non-bijective Disputatio topology of `II-II.q136.a5`. -/
def MUT_CollapsePatientiaLonganimitasEtDisputatio (M : II_II_Q133_Q137_DeFortitudineState) : Prop :=
  M.q136_a5_patientiaEtLonganimitasNonDifferuntRatione ∧
  ¬ M.estArticulusNonBijectivus id_II_II_q136_a5

theorem MUT_CollapsePatientiaLonganimitasEtDisputatio_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody M →
      ¬ MUT_CollapsePatientiaLonganimitasEtDisputatio M := by
  intro M hB hM
  rcases thm_II_II_q136_a5 M hB with ⟨_, _, _, _, _, _, hNot, _⟩
  exact hNot hM.1

theorem MUT_CollapsePatientiaLonganimitasEtDisputatio_counterfeit_sat :
    ∃ M_counter, MUT_CollapsePatientiaLonganimitasEtDisputatio M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q133_Q137_DeFortitudine.RespondeoBody M_counter := by
  let M_counter : II_II_Q133_Q137_DeFortitudineState := {
    baseState with
    q136_a5_patientiaEtLonganimitasNonDifferuntRatione := True
    estArticulusNonBijectivus := fun _ => False
  }
  have hMut : MUT_CollapsePatientiaLonganimitasEtDisputatio M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_CollapsePatientiaLonganimitasEtDisputatio_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.II_II_Q133_Q137_DeFortitudineMutants
