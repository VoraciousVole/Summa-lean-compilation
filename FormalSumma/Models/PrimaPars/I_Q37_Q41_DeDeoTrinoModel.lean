import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q37_Q41_DeDeoTrino

/-!
@provenance st_id="I.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "RelatioRealis", "RelatioSubsistens", "Spiratio", "Paternitas", "Filiatio", "Simpliciter", "SecundumQuid", "Conveniens", "IdemRe", "DifferensRatione", "ActusPurus"]
@english_summary "Constructive model witness for FormalSumma.Adjudicated.I_Q37_Q41_DeDeoTrino grounded in the canonical product-state universe Ω₀ (petrusViator, paulusViator, omega0Ontologia), proving RespondeoBody satisfiability and domain non-triviality (|D| > 1)."
-/

namespace FormalSumma.Models.I_Q37_Q41_DeDeoTrinoModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q37_Q41_DeDeoTrino
open FormalSumma.Adjudicated.I_Q37_Q41_DeDeoTrino

/-- Canonical universe witness bound to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity certifying `witnessUniverse = Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Constructive Trinitarian system over `Unit` (single indivisible divine essence with three opposed relations). -/
def witnessSysTrin : SystemaTrinitarium Unit where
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

/-- Three-tier modal order separating `conveniens` from `necessariumAbsolute`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/--
Constructive canonical state `witnessState` grounded in `Ω₀`, `petrusViator`, `paulusViator`,
and `omega0Ontologia`.
-/
def witnessState : I_Q37_Q41_DeDeoTrinoState where
  ip := defaultIP
  EssentiaDivina := Unit
  sysTrin := witnessSysTrin
  ordoModalis := witnessOrdoModalis
  Entitas := EntitasUniversi
  ontologia := omega0Ontologia
  deusEntitas := .deusActusPurus
  distinctioRatio := ⟨fun _ _ => True, fun a b => a ≠ b⟩
  praedicatioDiligere := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .notionaliterUtEffectuFormaliVelArbore
  }
  hasObjection := fun a o => objTagIndex o ≤ (disputatioOf a).objectionCount
  hasSedContra := fun a _ => 0 < (disputatioOf a).sedContraCount
  hasReply := fun a r => replyTagIndex r ≤ (disputatioOf a).replyCount
  replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  amorInDivinisEssentialiterEtPersonaliter := True
  amorPersonaliterPropriumSpiritusSancti := True
  processioVoluntatisInnominataPropterInopiamVocabulorum := True
  amareEssentialiterNonImportatHabitudinemPrincipii := True
  amareNotionaliterEstSpirareAmorem := True
  spiritusSanctusNexusPatrisEtFilii := True
  spiritusSanctusDiligitEssentialiterNonNotionaliter := True
  ablativusSignificatEffectumFormalemInNotionali := True
  paterEtFiliusDiliguntSeEssentialiterNonSpirituSancto := True
  paterEtFiliusDiliguntSeNotionaliterSpirituSancto := True
  paterNonEstSapiensFilio := True
  paterNonSpiratSpirituSanctoNecGeneratFilio := True
  donumImportatAptitudinemUtPossitDari := True
  donumInDivinisEstNomenPersonale := True
  donumDistinguiturADantePerOriginen := True
  modusPossessionisDistinguitur := fun _ => True
  solaCreaturaRationalisPotestFruiPersonaDivina :=
    petrusViator.statusViae = .inVia ∧
    paulusViator.statusViae = .inVia ∧
    petrusViator ≠ paulusViator
  donumNonImportatSubiectionemInDivinis := True
  donumEstDatioIrreddibilisGratuita := True
  amorHabetRationemPrimiDoni := True
  donumEstNomenPropriumSpiritusSancti := True
  filiusDaturExAmorePatrisNonUtPrimumDonum := True
  donumAnteDationemEstDantisPosteaAccipientis := True
  essentiaEtPersonaIdemReInDivinis := True
  essentiaEtPersonaDifferuntRatione := True
  relationesInDivinisSuntSubsistentesNonAssistentes := True
  personaeDistinguunturRePerOppositionemEssentiaUna := True
  tresPersonaeSuntUniusEssentiae := True
  essentiaSignificaturUtFormaPersonarum := True
  uniusEssentiaeMeliusQuamUniusNaturae := True
  tresPersonaeNonExEademEssentia := True
  essentialiaSubstantivaInSingulari := True
  essentialiaAdiectivaInPlurali := True
  tresPersonaeNonTresDii := True
  hocNomenResTranscendensDistinguendum := True
  nomenDeusExModoSignificandiSupponitProPersona := True
  nomenDeusPerSeSupponitProNaturaCommuni := True
  paterNonGenuitSeDeumNecAliumDeum := True
  nominaEssentialiaAbstractaNonSupponuntProPersona := True
  nonDicendumEssentiaGenuitEssentiam := True
  substantivaPersonaliaDeEssentiaPraedicantur := True
  naturaDivinaInFilioNonGeneratur := True
  personaePraedicanturDeEssentiaEtDeo := True
  praedicatioPersonaeDeDeoPerIdentitatemNonAccidens := True
  deusEstTrinitasVeraProEssentia := True
  appropriatioAdManifestationemFideiConveniens := True
  appropriatioPerSimilitudinemEtDissimilitudinem := True
  appropriataNonSuntPropriaPersonis := True
  schemaAppropriationisConveniens := fun _ => True
  appropriatioHilariiAeternitasSpeciesUsus := True
  appropriatioAugustiniUnitasAequalitasConcordia := True
  appropriatioPotentiaSapientiaBonitas := True
  appropriatioExPerInSineCausaFinaliPatri := True
  veritasLiberVitaeQuiEstAppropriataNonPropria := True
  relatioEtPersonaIdemReDifferuntRatione := True
  proprietatesInPersonisUtFormaInSupposito := True
  duplexIdentitasPropterSimplicitatem := True
  participiaNotionaliaNonDeProprietatibus := True
  personaeDistinguunturEtConstituunturRelationibus := True
  origoNonConstituitHypostasim := True
  relatioMinimaDistinctionum := True
  relatioSubsistensFertDistinctionemNonPraesupponit := True
  abstractioIntellectusDistinguenda := fun _ => True
  abstractisProprietatibusPersonalibusNonRemanentHypostases := True
  abstractisProprietatibusNonPersonalibusRemanentHypostases := True
  omnisHypostasisNaturaeRationalisEstPersona := True
  origoPassivaPraeceditProprietatemPersonalem := True
  origoActivaPraeceditRelationemNonPersonalem := True
  actusNotionalisPraesupponitProprietatemConstitutivam := True
  relatioUtRelatioPraesupponitActumNotionalem := True
  actusNotionalesAttribuunturPersonis := True
  actusNotionalesSineMotuEtPassione := True
  actusNotionalesIdemReCumRelationibus := True
  actusNotionalesPerModumNaturaeNonVoluntatisPrincipii := True
  actusNotionalesCumConcomitantiaVoluntatis := True
  spiritusSanctusProceditNaturaliterPerModumVoluntatis := True
  generatioDivinaNecessariaPerSeNonPerAliud := True
  filiusNonDeNihiloSedDeSubstantiaPatris :=
    omega0Ontologia.gradus EntitasUniversi.deusActusPurus = .actusPurusDeus
  praepositioDeDenotatConsubstantialitatemSineDivisione := True
  sapientiaCreataNonAequivaleatFilioGenito := True
  estInDivinisPotentiaRespectuActuumNotionalium := True
  potentiaNotionalisNonAdFactumSedAdProcedentem := True
  possibileInDivinisSubNecessarioSinePotentiaPassiva := True
  intelligereEtVelleSinePrincipioNonPropriePotentia := True
  potentiaGenerandiSignificatEssentiamInRecto := True
  potentiaGenerandiSignificatRelationemInObliquo := True
  paternitasConstituitPatremNonEstQuoGenerat := True
  naturaQuoGeneransGeneratIdemNumero := True
  unusTantumPaterUnusFiliusUnusSpiritusSanctus := True
  absqueMateriaNonMultiplicanturFormaeUniusSpeciei :=
    ¬ omega0Ontologia.materiaPrima EntitasUniversi.deusActusPurus
  deusIntelligitEtVultUnoActuSimplici := True
  naturaDeterminaturAdUnum := True
  totaFiliatioInUnoFilioPerfecta := True
  filiusHabetPotentiamGenerandiSecundumSensus := fun
    | .verbumActivum => False
    | .verbumPassivum => True
    | .verbumImpersonale => True

private theorem witness_hasObjection_eq :
    witnessState.hasObjection = fun a o => objTagIndex o ≤ (disputatioOf a).objectionCount := rfl

private theorem witness_hasSedContra_eq :
    witnessState.hasSedContra = fun a _ => 0 < (disputatioOf a).sedContraCount := rfl

private theorem witness_hasReply_eq :
    witnessState.hasReply = fun a r => replyTagIndex r ≤ (disputatioOf a).replyCount := rfl

private theorem witness_replyResolvesTarget_eq :
    witnessState.replyResolvesTarget = fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings := rfl

private theorem witness_directRespondeoResolves_eq :
    witnessState.directRespondeoResolves = fun a o => o ∈ (disputatioOf a).directRespObjs := rfl

/--
@provenance st_id="I.q37.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "EssentiaDivina", "ActusPurus"]
@english_summary "Proof that the Ω₀-grounded witnessState satisfies RespondeoBody for all 22 articles of I_Q37_Q41_DeDeoTrino."
-/
theorem witness_satisfies_body :
    RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact defaultIP_all_hold
  · simp only [DisputatioWellFormed, DisputatioNonBijective, DisputatioQ37, DisputatioQ38,
      DisputatioQ39Bij, DisputatioQ40, DisputatioQ41Bij,
      witness_hasObjection_eq, witness_hasSedContra_eq, witness_hasReply_eq,
      witness_replyResolvesTarget_eq, witness_directRespondeoResolves_eq]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [disputatioOf, objTagIndex, replyTagIndex] at hO ⊢
    · intro _ _ _ _ h; exact h
    · refine ⟨?_, ?_⟩
      · refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, ?_,
          by decide, ?_, by decide, by decide, by decide, by decide, by decide, by decide⟩
        · intro s hS; cases s; simp [disputatioOf] at hS
        · intro r hr hR; cases r <;> simp [disputatioOf, replyTagIndex] at hr hR
      · refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide,
          by decide, by decide, by decide, ?_⟩
        intro o hD; cases o <;> simp [disputatioOf] at hD
    · exact ⟨⟨by decide, by decide, by decide, by decide⟩, ⟨by decide, by decide, by decide⟩⟩
    · exact ⟨⟨by decide, by decide, by decide, by decide⟩, ⟨by decide, by decide, by decide⟩⟩
    · refine ⟨⟨by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide⟩,
        ⟨by decide, by decide, by decide⟩⟩
    · exact ⟨⟨by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide⟩⟩
    · exact ⟨⟨by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide⟩,
        ⟨by decide, by decide, by decide⟩⟩
  · refine ⟨⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, rfl⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, id, rfl⟩⟩
  · refine ⟨⟨trivial, trivial, trivial, fun _ => trivial,
      ⟨rfl, rfl, omega0_non_trivial_agents⟩, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, trivial⟩⟩
  · refine ⟨⟨trivial, trivial, trivial, trivial, trivial, by dsimp [witnessState]; decide⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, id⟩,
      ⟨fun _ => trivial, trivial, trivial, trivial, trivial, trivial⟩⟩
  · refine ⟨⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨fun _ => trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩⟩
  · refine ⟨⟨trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨rfl, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨rfl, trivial, id, trivial, trivial, trivial, id, trivial, trivial⟩⟩

/--
@non_trivial_witness
Certifies that the carrier universe `witnessUniverse` (`Ω₀`) and `witnessState.Entitas`
have cardinality > 1 (`|D| > 1`), separating distinct rational agents (`petrusViator ≠ paulusViator`)
and distinct ontological grades in `EntitasUniversi`.
-/
theorem witness_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    (EntitasUniversi.deusActusPurus : witnessState.Entitas) ≠ EntitasUniversi.homo petrusViator := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · decide
  · decide

end FormalSumma.Models.I_Q37_Q41_DeDeoTrinoModel
