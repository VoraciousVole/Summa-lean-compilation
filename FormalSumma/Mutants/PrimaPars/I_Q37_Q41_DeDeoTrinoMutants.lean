import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q37_Q41_DeDeoTrino

/-!
@provenance st_id="I.q37.a2" locus="objectio" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "RelatioSubsistens", "Simpliciter", "SecundumQuid", "Spiratio", "Natura", "ActusPurus"]
@english_summary "Adversarial mutant verification suite for FormalSumma.Adjudicated.I_Q37_Q41_DeDeoTrino (5 dual-proven objection and historical counter-position mutants across ST I, qq. 37-41), independent of the positive model module."
-/

namespace FormalSumma.Mutants.I_Q37_Q41_DeDeoTrinoMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q37_Q41_DeDeoTrino
open FormalSumma.Adjudicated.I_Q37_Q41_DeDeoTrino

/-- Local baseline carrier state grounded in `Ω₀` / `omega0Ontologia` for counterfactual mutant construction. -/
private def counterfeitBaseState : I_Q37_Q41_DeDeoTrinoState where
  ip := defaultIP
  EssentiaDivina := Unit
  sysTrin := {
    essentiaUnica := ()
    essentiaPersonae := fun _ => ()
    idemReCumEssentia := fun _ => rfl
    relatioConstitutiva := fun
      | .pater => .paternitas
      | .filius => .filiatio
      | .spiritusSanctus => .spiratioPassiva
    distinctioOppositione := by
      intro p q hpq
      cases p <;> cases q <;> first | exact False.elim (hpq rfl) | decide
  }
  ordoModalis := omega0OrdoModalis
  Entitas := EntitasUniversi
  ontologia := omega0Ontologia
  deusEntitas := .deusActusPurus
  distinctioRatio := ⟨fun _ _ => petrusViator ≠ paulusViator, fun a b => a ≠ b⟩
  praedicatioDiligere := {
    simpliciter := fun s => s = .dilectioEssentialisCommunis ∧ False
    secundumQuid := fun r s =>
      s = .paterEtFiliusDiliguntSeSpirituSancto ∧ r = .notionaliterUtEffectuFormaliVelArbore
  }
  hasObjection := fun a o => objTagIndex o ≤ (disputatioOf a).objectionCount
  hasSedContra := fun a _ => 0 < (disputatioOf a).sedContraCount
  hasReply := fun a r => replyTagIndex r ≤ (disputatioOf a).replyCount
  replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  amorInDivinisEssentialiterEtPersonaliter := petrusViator ≠ paulusViator
  amorPersonaliterPropriumSpiritusSancti := petrusViator ≠ paulusViator
  processioVoluntatisInnominataPropterInopiamVocabulorum := petrusViator ≠ paulusViator
  amareEssentialiterNonImportatHabitudinemPrincipii := petrusViator ≠ paulusViator
  amareNotionaliterEstSpirareAmorem := petrusViator ≠ paulusViator
  spiritusSanctusNexusPatrisEtFilii := petrusViator ≠ paulusViator
  spiritusSanctusDiligitEssentialiterNonNotionaliter := petrusViator ≠ paulusViator
  ablativusSignificatEffectumFormalemInNotionali := petrusViator ≠ paulusViator
  paterEtFiliusDiliguntSeEssentialiterNonSpirituSancto := petrusViator ≠ paulusViator
  paterEtFiliusDiliguntSeNotionaliterSpirituSancto := petrusViator ≠ paulusViator
  paterNonEstSapiensFilio := petrusViator ≠ paulusViator
  paterNonSpiratSpirituSanctoNecGeneratFilio := petrusViator ≠ paulusViator
  donumImportatAptitudinemUtPossitDari := petrusViator ≠ paulusViator
  donumInDivinisEstNomenPersonale := petrusViator ≠ paulusViator
  donumDistinguiturADantePerOriginen := petrusViator ≠ paulusViator
  modusPossessionisDistinguitur := fun _ => petrusViator ≠ paulusViator
  solaCreaturaRationalisPotestFruiPersonaDivina :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis ∧
    omega0Ontologia.gradus .corpusNaturaleLapideum = .substantiaCorporeaBruta ∧
    petrusViator ≠ paulusViator
  donumNonImportatSubiectionemInDivinis := petrusViator ≠ paulusViator
  donumEstDatioIrreddibilisGratuita := petrusViator ≠ paulusViator
  amorHabetRationemPrimiDoni := petrusViator ≠ paulusViator
  donumEstNomenPropriumSpiritusSancti := petrusViator ≠ paulusViator
  filiusDaturExAmorePatrisNonUtPrimumDonum := petrusViator ≠ paulusViator
  donumAnteDationemEstDantisPosteaAccipientis := petrusViator ≠ paulusViator
  essentiaEtPersonaIdemReInDivinis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  essentiaEtPersonaDifferuntRatione := petrusViator ≠ paulusViator
  relationesInDivinisSuntSubsistentesNonAssistentes := petrusViator ≠ paulusViator
  personaeDistinguunturRePerOppositionemEssentiaUna := petrusViator ≠ paulusViator
  tresPersonaeSuntUniusEssentiae := petrusViator ≠ paulusViator
  essentiaSignificaturUtFormaPersonarum := petrusViator ≠ paulusViator
  uniusEssentiaeMeliusQuamUniusNaturae := petrusViator ≠ paulusViator
  tresPersonaeNonExEademEssentia := petrusViator ≠ paulusViator
  essentialiaSubstantivaInSingulari := petrusViator ≠ paulusViator
  essentialiaAdiectivaInPlurali := petrusViator ≠ paulusViator
  tresPersonaeNonTresDii := petrusViator ≠ paulusViator
  hocNomenResTranscendensDistinguendum := petrusViator ≠ paulusViator
  nomenDeusExModoSignificandiSupponitProPersona := petrusViator ≠ paulusViator
  nomenDeusPerSeSupponitProNaturaCommuni := petrusViator ≠ paulusViator
  paterNonGenuitSeDeumNecAliumDeum := petrusViator ≠ paulusViator
  nominaEssentialiaAbstractaNonSupponuntProPersona := petrusViator ≠ paulusViator
  nonDicendumEssentiaGenuitEssentiam := petrusViator ≠ paulusViator
  substantivaPersonaliaDeEssentiaPraedicantur := petrusViator ≠ paulusViator
  naturaDivinaInFilioNonGeneratur := petrusViator ≠ paulusViator
  personaePraedicanturDeEssentiaEtDeo := petrusViator ≠ paulusViator
  praedicatioPersonaeDeDeoPerIdentitatemNonAccidens := petrusViator ≠ paulusViator
  deusEstTrinitasVeraProEssentia := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  appropriatioAdManifestationemFideiConveniens := Ω₀.eucharistia = true
  appropriatioPerSimilitudinemEtDissimilitudinem := petrusViator ≠ paulusViator
  appropriataNonSuntPropriaPersonis := petrusViator ≠ paulusViator
  schemaAppropriationisConveniens := fun _ => Ω₀.eucharistia = true
  appropriatioHilariiAeternitasSpeciesUsus := petrusViator ≠ paulusViator
  appropriatioAugustiniUnitasAequalitasConcordia := petrusViator ≠ paulusViator
  appropriatioPotentiaSapientiaBonitas := petrusViator ≠ paulusViator
  appropriatioExPerInSineCausaFinaliPatri := petrusViator ≠ paulusViator
  veritasLiberVitaeQuiEstAppropriataNonPropria := petrusViator ≠ paulusViator
  relatioEtPersonaIdemReDifferuntRatione := petrusViator ≠ paulusViator
  proprietatesInPersonisUtFormaInSupposito := petrusViator ≠ paulusViator
  duplexIdentitasPropterSimplicitatem := petrusViator ≠ paulusViator
  participiaNotionaliaNonDeProprietatibus := petrusViator ≠ paulusViator
  personaeDistinguunturEtConstituunturRelationibus := petrusViator ≠ paulusViator
  origoNonConstituitHypostasim := petrusViator ≠ paulusViator
  relatioMinimaDistinctionum := petrusViator ≠ paulusViator
  relatioSubsistensFertDistinctionemNonPraesupponit := petrusViator ≠ paulusViator
  abstractioIntellectusDistinguenda := fun _ => petrusViator ≠ paulusViator
  abstractisProprietatibusPersonalibusNonRemanentHypostases := petrusViator ≠ paulusViator
  abstractisProprietatibusNonPersonalibusRemanentHypostases := petrusViator ≠ paulusViator
  omnisHypostasisNaturaeRationalisEstPersona := petrusViator ≠ paulusViator
  origoPassivaPraeceditProprietatemPersonalem := petrusViator ≠ paulusViator
  origoActivaPraeceditRelationemNonPersonalem := petrusViator ≠ paulusViator
  actusNotionalisPraesupponitProprietatemConstitutivam := petrusViator ≠ paulusViator
  relatioUtRelatioPraesupponitActumNotionalem := petrusViator ≠ paulusViator
  actusNotionalesAttribuunturPersonis := petrusViator ≠ paulusViator
  actusNotionalesSineMotuEtPassione := petrusViator ≠ paulusViator
  actusNotionalesIdemReCumRelationibus := petrusViator ≠ paulusViator
  actusNotionalesPerModumNaturaeNonVoluntatisPrincipii := petrusViator ≠ paulusViator
  actusNotionalesCumConcomitantiaVoluntatis := petrusViator ≠ paulusViator
  spiritusSanctusProceditNaturaliterPerModumVoluntatis := petrusViator ≠ paulusViator
  generatioDivinaNecessariaPerSeNonPerAliud := petrusViator ≠ paulusViator
  filiusNonDeNihiloSedDeSubstantiaPatris :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  praepositioDeDenotatConsubstantialitatemSineDivisione := petrusViator ≠ paulusViator
  sapientiaCreataNonAequivaleatFilioGenito :=
    omega0Ontologia.gradus .angelusMichael ≠ omega0Ontologia.gradus .deusActusPurus
  estInDivinisPotentiaRespectuActuumNotionalium := petrusViator ≠ paulusViator
  potentiaNotionalisNonAdFactumSedAdProcedentem := petrusViator ≠ paulusViator
  possibileInDivinisSubNecessarioSinePotentiaPassiva :=
    ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus
  intelligereEtVelleSinePrincipioNonPropriePotentia := petrusViator ≠ paulusViator
  potentiaGenerandiSignificatEssentiamInRecto := petrusViator ≠ paulusViator
  potentiaGenerandiSignificatRelationemInObliquo := petrusViator ≠ paulusViator
  paternitasConstituitPatremNonEstQuoGenerat := petrusViator ≠ paulusViator
  naturaQuoGeneransGeneratIdemNumero := petrusViator ≠ paulusViator
  unusTantumPaterUnusFiliusUnusSpiritusSanctus := petrusViator ≠ paulusViator
  absqueMateriaNonMultiplicanturFormaeUniusSpeciei :=
    ¬ omega0Ontologia.materiaPrima .deusActusPurus
  deusIntelligitEtVultUnoActuSimplici := petrusViator ≠ paulusViator
  naturaDeterminaturAdUnum := petrusViator ≠ paulusViator
  totaFiliatioInUnoFilioPerfecta := petrusViator ≠ paulusViator
  filiusHabetPotentiamGenerandiSecundumSensus := fun
    | .verbumActivum => petrusViator = paulusViator
    | .verbumPassivum => petrusViator ≠ paulusViator
    | .verbumImpersonale => petrusViator ≠ paulusViator

/-! ## Mutant 1: `OBJ_I_q37_a2_DiligereAblativusCausalis` -/

/--
@provenance st_id="I.q37.a2" locus="objectio" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Simpliciter", "Spiratio", "EssentiaDivina"]
@english_summary "Objection mutant claiming Father and Son love each other essentially (simpliciter) by the Holy Spirit as formal/causal principle."
-/
def OBJ_I_q37_a2_DiligereAblativusCausalis (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  ¬ M.paterEtFiliusDiliguntSeEssentialiterNonSpirituSancto ∧
  M.praedicatioDiligere.simpliciter .paterEtFiliusDiliguntSeSpirituSancto

theorem OBJ_I_q37_a2_DiligereAblativusCausalis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q37_a2_DiligereAblativusCausalis M := by
  intro M hB hMut
  obtain ⟨_, _, hQ37, _, _, _, _⟩ := hB
  exact hMut.1 hQ37.2.2.1

theorem OBJ_I_q37_a2_DiligereAblativusCausalis_counterfeit_sat :
    ∃ M_counter, OBJ_I_q37_a2_DiligereAblativusCausalis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q37_Q41_DeDeoTrinoState := {
    counterfeitBaseState with
    paterEtFiliusDiliguntSeEssentialiterNonSpirituSancto := False
    praedicatioDiligere := {
      simpliciter := fun _ => True
      secundumQuid := fun r _ => r = .notionaliterUtEffectuFormaliVelArbore
    }
  }
  refine ⟨M_counter, ⟨id, trivial⟩, ?_⟩
  intro hB
  obtain ⟨_, _, hQ37, _, _, _, _⟩ := hB
  exact hQ37.2.2.1

/-! ## Mutant 2: `MUT_I_q39_a1_GilbertusRelationesAssistentes` -/

/--
@provenance st_id="I.q39.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["RelatioSubsistens", "EssentiaDivina", "PersonaDivina", "IdemRe"]
@english_summary "Historical counter-position (Gilbert of Poitiers) asserting divine relations are merely externally assisted rather than subsistent and really distinct from the divine essence."
-/
def MUT_I_q39_a1_GilbertusRelationesAssistentes (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  ¬ M.relationesInDivinisSuntSubsistentesNonAssistentes ∧
  ¬ M.essentiaEtPersonaIdemReInDivinis

theorem MUT_I_q39_a1_GilbertusRelationesAssistentes_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q39_a1_GilbertusRelationesAssistentes M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, hQ39, _, _⟩ := hB
  exact hMut.1 hQ39.1.2.2.1

theorem MUT_I_q39_a1_GilbertusRelationesAssistentes_counterfeit_sat :
    ∃ M_counter, MUT_I_q39_a1_GilbertusRelationesAssistentes M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q37_Q41_DeDeoTrinoState := {
    counterfeitBaseState with
    relationesInDivinisSuntSubsistentesNonAssistentes := False
    essentiaEtPersonaIdemReInDivinis := False
  }
  refine ⟨M_counter, ⟨id, id⟩, ?_⟩
  intro hB
  obtain ⟨_, _, _, _, hQ39, _, _⟩ := hB
  exact hQ39.1.1

/-! ## Mutant 3: `MUT_I_q39_a5_JoachimQuaternitas` -/

/--
@provenance st_id="I.q39.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["EssentiaDivina", "PersonaDivina", "Suppositum"]
@english_summary "Historical counter-position (Abbot Joachim) asserting abstract essential names stand for Persons so that one may say 'Essence begot essence'."
-/
def MUT_I_q39_a5_JoachimQuaternitas (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  ¬ M.nominaEssentialiaAbstractaNonSupponuntProPersona ∧
  ¬ M.nonDicendumEssentiaGenuitEssentiam

theorem MUT_I_q39_a5_JoachimQuaternitas_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q39_a5_JoachimQuaternitas M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, hQ39, _, _⟩ := hB
  exact hMut.1 hQ39.2.2.2.2.1.1

theorem MUT_I_q39_a5_JoachimQuaternitas_counterfeit_sat :
    ∃ M_counter, MUT_I_q39_a5_JoachimQuaternitas M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q37_Q41_DeDeoTrinoState := {
    counterfeitBaseState with
    nominaEssentialiaAbstractaNonSupponuntProPersona := False
    nonDicendumEssentiaGenuitEssentiam := False
  }
  refine ⟨M_counter, ⟨id, id⟩, ?_⟩
  intro hB
  obtain ⟨_, _, _, _, hQ39, _, _⟩ := hB
  exact hQ39.2.2.2.2.1.1

/-! ## Mutant 4: `MUT_I_q41_a2_ArianusVoluntasPrincipium` -/

/--
@provenance st_id="I.q41.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["Natura", "PersonaDivina", "PerSe"]
@english_summary "Historical counter-position (Arians) claiming the Father generates the Son contingently by will as principle rather than naturally and necessarily per se."
-/
def MUT_I_q41_a2_ArianusVoluntasPrincipium (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  ¬ M.actusNotionalesPerModumNaturaeNonVoluntatisPrincipii ∧
  ¬ M.generatioDivinaNecessariaPerSeNonPerAliud

theorem MUT_I_q41_a2_ArianusVoluntasPrincipium_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q41_a2_ArianusVoluntasPrincipium M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, _, hQ41⟩ := hB
  exact hMut.1 hQ41.2.1.1

theorem MUT_I_q41_a2_ArianusVoluntasPrincipium_counterfeit_sat :
    ∃ M_counter, MUT_I_q41_a2_ArianusVoluntasPrincipium M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q37_Q41_DeDeoTrinoState := {
    counterfeitBaseState with
    actusNotionalesPerModumNaturaeNonVoluntatisPrincipii := False
    generatioDivinaNecessariaPerSeNonPerAliud := False
  }
  refine ⟨M_counter, ⟨id, id⟩, ?_⟩
  intro hB
  obtain ⟨_, _, _, _, _, _, hQ41⟩ := hB
  exact hQ41.2.1.1

/-! ## Mutant 5: `OBJ_I_q41_a6_PluralitasFiliorum` -/

/--
@provenance st_id="I.q41.a6" locus="objectio" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Filiatio", "ActusPurus", "PersonaDivina"]
@english_summary "Objection mutant denying that each notional act terminates in strictly one Person and attributing active power of begetting to the Son."
-/
def OBJ_I_q41_a6_PluralitasFiliorum (M : I_Q37_Q41_DeDeoTrinoState) : Prop :=
  ¬ M.unusTantumPaterUnusFiliusUnusSpiritusSanctus ∧
  M.filiusHabetPotentiamGenerandiSecundumSensus .verbumActivum

theorem OBJ_I_q41_a6_PluralitasFiliorum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q41_a6_PluralitasFiliorum M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, _, hQ41⟩ := hB
  exact hMut.1 hQ41.2.2.2.2.2.2.1

theorem OBJ_I_q41_a6_PluralitasFiliorum_counterfeit_sat :
    ∃ M_counter, OBJ_I_q41_a6_PluralitasFiliorum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q37_Q41_DeDeoTrinoState := {
    counterfeitBaseState with
    unusTantumPaterUnusFiliusUnusSpiritusSanctus := False
    filiusHabetPotentiamGenerandiSecundumSensus := fun _ => True
  }
  refine ⟨M_counter, ⟨id, trivial⟩, ?_⟩
  intro hB
  obtain ⟨_, _, _, _, _, _, hQ41⟩ := hB
  exact hQ41.2.2.2.2.2.2.1

end FormalSumma.Mutants.I_Q37_Q41_DeDeoTrinoMutants
