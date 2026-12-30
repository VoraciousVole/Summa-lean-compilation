import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q160_Q164_DeTemperantia

/-!
@provenance st_id="II-II.q160.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Modestia", "Temperantia", "Humilitas", "Magnanimitas", "Superbia", "PeccatumMortale", "PeccatumVeniale", "Virtus", "Habitus", "Ratio", "Natura", "Iustitia", "Gratia", "Esse", "Accidens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Canonical Omega_0 witness model for ST II-II qq. 160-164 (De modestia, humilitate, superbia, peccato primi hominis, et poena peccati primi hominis), proving RespondeoBody over a non-trivial multi-agent universe grounded in petrusViator, paulusViator, and omega0Ontologia."
-/
namespace FormalSumma.Models.II_II_Q160_Q164_DeTemperantiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q160_Q164_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q160_Q164_DeTemperantia

/-- Canonical Thomistic universe `Ω₀` instantiating the model's domain. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional confirmation that `witnessUniverse` is `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- `@non_trivial_witness`: The witness domain contains multiple distinct rational agents (`|D| > 1`). -/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 := by
  refine ⟨omega0_non_trivial_agents, ?_⟩
  decide

/-! ### `Ω₀`-Grounded Propositional Predicates & Disputatio Topology -/

private def omega0ModerationFact : Prop :=
  petrusViator ≠ paulusViator ∧ petrusViator.graceAndHabits.acquiredJustice = true

private def omega0InwardOutwardFact : Prop :=
  petrusViator.graceAndHabits.infusedVirtues = true ∧
  paulusViator.graceAndHabits.synderesis = true

private def omega0AppetiteFact : Prop :=
  petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia

private def omega0DefectAndGraceFact : Prop :=
  paulusViator.graceAndHabits.sanctifyingGrace = false ∧
  (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true

private def omega0PrideAversionFact : Prop :=
  (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false ∧
  (stepActus petrusViator false true).characters = petrusViator.characters

private def omega0CompositeNatureFact : Prop :=
  omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis ∧
  omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
  ¬ omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)

private def omega0FalseThesis : Prop := petrusViator = paulusViator

private def witnessNumObiectiones (aid : ArticulusId) : Nat :=
  match aid.stId with
  | "II-II.q160.a1" => 3
  | "II-II.q160.a2" => 3
  | "II-II.q161.a1" => 5
  | "II-II.q161.a2" => 4
  | "II-II.q161.a3" => 3
  | "II-II.q161.a4" => 3
  | "II-II.q161.a5" => 4
  | "II-II.q161.a6" => 5
  | "II-II.q162.a1" => 3
  | "II-II.q162.a2" => 4
  | "II-II.q162.a3" => 4
  | "II-II.q162.a4" => 4
  | "II-II.q162.a5" => 3
  | "II-II.q162.a6" => 3
  | "II-II.q162.a7" => 5
  | "II-II.q162.a8" => 3
  | "II-II.q163.a1" => 4
  | "II-II.q163.a2" => 3
  | "II-II.q163.a3" => 3
  | "II-II.q163.a4" => 3
  | "II-II.q164.a1" => 8
  | "II-II.q164.a2" => 9
  | _ => 0

private def witnessNumSedContra (aid : ArticulusId) : Nat :=
  if aid.stId = "II-II.q161.a6" then 0 else 1

private def witnessNumResponsiones (aid : ArticulusId) : Nat :=
  if aid.stId = "II-II.q160.a2" ∨ aid.stId = "II-II.q162.a8" then 2
  else witnessNumObiectiones aid

private def witnessResolvitBool (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Bool :=
  match aid.stId, res, obj, mode with
  | "II-II.q160.a1", 1, 1, .refutedPremise => true
  | "II-II.q160.a1", 2, 2, .refutedPremise => true
  | "II-II.q160.a1", 3, 3, .refutedPremise => true
  | "II-II.q160.a2", 1, 1, .refutedPremise => true
  | "II-II.q160.a2", 2, 2, .refutedPremise => true
  | "II-II.q161.a1", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q161.a1", 2, 2, .refutedPremise => true
  | "II-II.q161.a1", 3, 3, .refutedPremise => true
  | "II-II.q161.a1", 4, 4, .distinguishedSecundumQuid => true
  | "II-II.q161.a1", 5, 5, .refutedPremise => true
  | "II-II.q161.a2", 1, 1, .refutedPremise => true
  | "II-II.q161.a2", 2, 2, .refutedPremise => true
  | "II-II.q161.a2", 3, 3, .refutedPremise => true
  | "II-II.q161.a2", 4, 4, .refutedPremise => true
  | "II-II.q161.a3", 1, 1, .refutedPremise => true
  | "II-II.q161.a3", 2, 2, .refutedPremise => true
  | "II-II.q161.a3", 3, 3, .refutedPremise => true
  | "II-II.q161.a4", 1, 1, .refutedPremise => true
  | "II-II.q161.a4", 2, 2, .refutedPremise => true
  | "II-II.q161.a4", 3, 3, .refutedPremise => true
  | "II-II.q161.a5", 1, 1, .refutedPremise => true
  | "II-II.q161.a5", 2, 2, .distinguishedSecundumQuid => true
  | "II-II.q161.a5", 3, 3, .refutedPremise => true
  | "II-II.q161.a5", 4, 4, .refutedPremise => true
  | "II-II.q161.a6", 1, 1, .refutedPremise => true
  | "II-II.q161.a6", 2, 2, .refutedPremise => true
  | "II-II.q161.a6", 3, 3, .distinguishedSecundumQuid => true
  | "II-II.q161.a6", 4, 4, .refutedPremise => true
  | "II-II.q161.a6", 5, 5, .refutedPremise => true
  | "II-II.q162.a1", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q162.a1", 2, 2, .refutedPremise => true
  | "II-II.q162.a1", 3, 3, .refutedPremise => true
  | "II-II.q162.a2", 1, 1, .refutedPremise => true
  | "II-II.q162.a2", 2, 2, .distinguishedSecundumQuid => true
  | "II-II.q162.a2", 3, 3, .distinguishedSecundumQuid => true
  | "II-II.q162.a2", 4, 4, .refutedPremise => true
  | "II-II.q162.a3", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q162.a3", 2, 2, .refutedPremise => true
  | "II-II.q162.a3", 3, 3, .refutedPremise => true
  | "II-II.q162.a3", 4, 4, .refutedPremise => true
  | "II-II.q162.a4", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q162.a4", 2, 2, .refutedPremise => true
  | "II-II.q162.a4", 3, 3, .refutedPremise => true
  | "II-II.q162.a4", 4, 4, .refutedPremise => true
  | "II-II.q162.a5", 1, 1, .refutedPremise => true
  | "II-II.q162.a5", 2, 2, .refutedPremise => true
  | "II-II.q162.a5", 3, 3, .distinguishedSecundumQuid => true
  | "II-II.q162.a6", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q162.a6", 2, 2, .refutedPremise => true
  | "II-II.q162.a6", 3, 3, .distinguishedSecundumQuid => true
  | "II-II.q162.a7", 1, 1, .refutedPremise => true
  | "II-II.q162.a7", 2, 2, .refutedPremise => true
  | "II-II.q162.a7", 3, 3, .refutedPremise => true
  | "II-II.q162.a7", 4, 4, .distinguishedSecundumQuid => true
  | "II-II.q162.a7", 5, 5, .refutedPremise => true
  | "II-II.q162.a8", 1, 2, .refutedPremise => true
  | "II-II.q162.a8", 2, 3, .refutedPremise => true
  | "II-II.q163.a1", 1, 1, .refutedPremise => true
  | "II-II.q163.a1", 2, 2, .refutedPremise => true
  | "II-II.q163.a1", 3, 3, .refutedPremise => true
  | "II-II.q163.a1", 4, 4, .refutedPremise => true
  | "II-II.q163.a2", 1, 1, .refutedPremise => true
  | "II-II.q163.a2", 2, 2, .distinguishedSecundumQuid => true
  | "II-II.q163.a2", 3, 3, .refutedPremise => true
  | "II-II.q163.a3", 1, 1, .refutedPremise => true
  | "II-II.q163.a3", 2, 2, .refutedPremise => true
  | "II-II.q163.a3", 3, 3, .distinguishedSecundumQuid => true
  | "II-II.q163.a4", 1, 1, .refutedPremise => true
  | "II-II.q163.a4", 2, 2, .distinguishedSecundumQuid => true
  | "II-II.q163.a4", 3, 3, .refutedPremise => true
  | "II-II.q164.a1", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q164.a1", 2, 2, .refutedPremise => true
  | "II-II.q164.a1", 3, 3, .refutedPremise => true
  | "II-II.q164.a1", 4, 4, .distinguishedSecundumQuid => true
  | "II-II.q164.a1", 5, 5, .distinguishedSecundumQuid => true
  | "II-II.q164.a1", 6, 6, .refutedPremise => true
  | "II-II.q164.a1", 7, 7, .distinguishedSecundumQuid => true
  | "II-II.q164.a1", 8, 8, .refutedPremise => true
  | "II-II.q164.a2", 1, 1, .refutedPremise => true
  | "II-II.q164.a2", 2, 2, .refutedPremise => true
  | "II-II.q164.a2", 3, 3, .distinguishedSecundumQuid => true
  | "II-II.q164.a2", 4, 4, .refutedPremise => true
  | "II-II.q164.a2", 5, 5, .refutedPremise => true
  | "II-II.q164.a2", 6, 6, .refutedPremise => true
  | "II-II.q164.a2", 7, 7, .refutedPremise => true
  | "II-II.q164.a2", 8, 8, .refutedPremise => true
  | "II-II.q164.a2", 9, 9, .refutedPremise => true
  | _, _, _, _ => false

/-- Canonical witness state grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState : II_II_Q160_Q164_DeTemperantiaState where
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
  qualModestiaMateria := {
    simpliciter := fun _ => False
    secundumQuid := fun c r => c = .perSe ∧ r = ratio_ModestiaMateriaMediocris
  }
  distTemperantiaModestia := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualHumilitasPotissima := {
    simpliciter := fun _ => False
    secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_HumilitasFundamentum
  }
  distHumilitasMagnanimitas := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distSuperbiaDuplex := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualPeccatumPrimiHominis := {
    simpliciter := fun _ => False
    secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_PeccatumPrimiHominis
  }
  distMorsDuplex := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  mediumModestiae := .mediumRationis
  genusActusSuperbiae := .actusHumanus
  analogiaSimilitudinisDivinae := .analogiaAttributionis
  causaAversionisSuperbiae := .perSe
  causaGenericaSuperbiae := .perAccidens
  gradusHominis := omega0Ontologia.gradus (.homo petrusViator)

  -- Q160
  q160_a1_temperantiaCircaDifficillimaTactus := omega0ModerationFact
  q160_a1_vitaHumanaRequiritVirtutesCircaMinora := omega0ModerationFact
  q160_a1_modestiaModeratMinoraMinusDifficilia := omega0ModerationFact
  q160_a1_annectiturTemperantiaeUtPrincipali := omega0ModerationFact
  q160_a1_modestiaEstVirtusPrincipalisSeorsum := omega0FalseThesis

  q160_a2_tulliusSeparatTemperantiamEtClementiam := omega0InwardOutwardFact
  q160_a2_quattuorGeneraMateriaeModestiae := omega0InwardOutwardFact
  q160_a2_respicitTamInterioresQuamExteriores := omega0InwardOutwardFact
  q160_a2_materiaHumilitas := .motusAdExcellentiamHumilitas
  q160_a2_materiaStudiositas := .desideriumCognitionisStudiositas
  q160_a2_materiaEutrapelia := .motusCorporalesEtEutrapelia
  q160_a2_materiaOrnatus := .ornatusExterior
  q160_a2_modestiaEstTantumCircaExterioresActus := omega0FalseThesis

  -- Q161
  q161_a1_bonumArduumAllicitEtRetrahit := omega0AppetiteFact
  q161_a1_spesEtDesperatioCircaArduum := omega0AppetiteFact
  q161_a1_humilitasRefrenatNeTendatImmoderate := omega0AppetiteFact
  q161_a1_magnanimitasRoboratContraDesperationem := omega0AppetiteFact
  q161_a1_humilitasEstVirtus := omega0ModerationFact
  q161_a1_virtusHumilitas := .humilitasRefrenans
  q161_a1_virtusMagnanimitas := .magnanimitasRoborans
  q161_a1_humilitasOpponiturMagnanimitati := omega0FalseThesis

  q161_a2_cognitioPropriiDefectusEstRegula := omega0DefectAndGraceFact
  q161_a2_essentialiterConsistitInAppetitu := omega0AppetiteFact
  q161_a2_moderatMotumAppetitusAdArdua := omega0AppetiteFact
  q161_a2_humilitasConsistitTantumInIudicio := omega0FalseThesis

  q161_a3_inHomineEstQuodDeiEtQuodHominis := omega0DefectAndGraceFact
  q161_a3_defectusEstHominisSalusEstDei := omega0DefectAndGraceFact
  q161_a3_reverentiaDeiFundamentumSubiectionis := omega0InwardOutwardFact
  q161_a3_subiicereQuodSuumEstEiQuodDeiInAlio := omega0DefectAndGraceFact
  q161_a3_subiicereDonaDeiApparentiInAlio := omega0FalseThesis

  q161_a4_partesAssignanturSecundumModumVirtutis := omega0ModerationFact
  q161_a4_modusTemperantiaeInRefrenatione := omega0ModerationFact
  q161_a4_humilitasSupprimitMotumSpei := omega0AppetiteFact
  q161_a4_estParsTemperantiaeSubModestiaTulliana := omega0ModerationFact
  q161_a4_humilitasNonEstParsModestiaeVelTemp := omega0FalseThesis

  q161_a5_ordoRationisAttenditurAdFinemEtMedia := omega0InwardOutwardFact
  q161_a5_theologicaeIntellectualesIustitiaPrior := omega0InwardOutwardFact
  q161_a5_humilitasSubiicitHominemOmniOrdini := omega0InwardOutwardFact
  q161_a5_primaInterAliisMoralibusEtFundamentum := omega0ModerationFact
  q161_a5_humilitasEstMaximaVirtutumSimpliciter := omega0FalseThesis

  q161_a6_duodecimGradusBenedictiConvenientes := omega0InwardOutwardFact
  q161_a6_radixDuodecimusTimorDei := omega0InwardOutwardFact
  q161_a6_gradusAppetitusEtAestimationis := omega0AppetiteFact
  q161_a6_signaExterioraInFactisVerbisGestibus := omega0InwardOutwardFact
  q161_a6_gradusBenedictiInconvenientes := omega0FalseThesis

  -- Q162
  q162_a1_superbiaTenditSupraQuodEst := omega0PrideAversionFact
  q162_a1_ratioRectaExigitTenditAdProportionatum := omega0InwardOutwardFact
  q162_a1_contraRationemRectamHabetRationemCulpae := omega0PrideAversionFact
  q162_a1_superbiaEstPeccatum := omega0PrideAversionFact
  q162_a1_superbiaNonEstPeccatum := omega0FalseThesis

  q162_a2_specialePeccatumExObiectoProprio := omega0PrideAversionFact
  q162_a2_influxusGeneralisPerSeEtPerAccidens := omega0PrideAversionFact
  q162_a2_nonOmniaPeccataSemperExSuperbia := omega0DefectAndGraceFact
  q162_a2_aliquaPeccataExIgnorantiaVelInfirmitate := omega0DefectAndGraceFact
  q162_a2_superbiaEstTantumGeneralePeccatum := omega0FalseThesis

  q162_a3_subiectumAscisciturExObiectoProprio := omega0AppetiteFact
  q162_a3_obiectumArduumCommuneSensibilibusEtSpir := omega0CompositeNatureFact
  q162_a3_irascibilisCommuniterSumptaInIntellectu := omega0CompositeNatureFact
  q162_a3_etiamInDaemonibusInvenitur := omega0CompositeNatureFact
  q162_a3_sedesStricta := .strictaAppetitusSensitivus
  q162_a3_sedesCommunis := .communisEtIntellectiva
  q162_a3_superbiaInSoloAppetituSensitivo := omega0FalseThesis

  q162_a4_quattuorSpeciesGregoriiConvenientes := omega0PrideAversionFact
  q162_a4_exBonoInSeCausisEtModoHabendi := omega0PrideAversionFact
  q162_a4_speciesASeipso := .aSeipsoExistimareBonumDei
  q162_a4_speciesExMeritis := .suisMeritisExistimareDatum
  q162_a4_speciesIactantia := .iactareQuodNonHabet
  q162_a4_speciesDespectus := .despectisAliisSingulariterVideri
  q162_a4_speciesGregoriiInconvenientes := omega0FalseThesis

  q162_a5_opponiturSubiectioniDeiEtRegulae := omega0PrideAversionFact
  q162_a5_nonSubiiciDeoEstAversioEtMortale := omega0PrideAversionFact
  q162_a5_superbiaEstPeccatumMortaleExGenere := omega0PrideAversionFact
  q162_a5_motusAnteConsensumRationisVeniales := omega0AppetiteFact
  q162_a5_superbiaEstSemperVenialeVelNunquamMort := omega0FalseThesis

  q162_a6_duplexParsPeccatiConversioEtAversio := omega0PrideAversionFact
  q162_a6_exParteAversionisPerSeEstGravissimum := omega0PrideAversionFact
  q162_a6_exParteConversionisNonEstMaximum := omega0PrideAversionFact
  q162_a6_superbiaNonEstGravissimumExAversione := omega0FalseThesis

  q162_a7_primumInGenereEstQuodEstPerSe := omega0PrideAversionFact
  q162_a7_aversioPerSePertinetAdSuperbiam := omega0PrideAversionFact
  q162_a7_initiumOmnisPeccatiExParteAversionis := omega0PrideAversionFact
  q162_a7_superbiaNonEstPrimumPeccatum := omega0FalseThesis

  q162_a8_reginaEtMaterOmniumVitiorumSecundumGreg := omega0PrideAversionFact
  q162_a8_influxusUniversalisExcluditANumeroSept := omega0PrideAversionFact
  q162_a8_utSpecialePotestNumerariInterCapitalia := omega0PrideAversionFact
  q162_a8_superbiaEstUnumTantumExSeptemCapitalibus := omega0FalseThesis

  -- Q163
  q163_a1_inordinatioPrimoInMotuInterioriAdFinem := omega0PrideAversionFact
  q163_a1_inInnocentiaNullaRebellioCarnis := omega0CompositeNatureFact
  q163_a1_primumPeccatumInAppetendoBonumSpirituale := omega0PrideAversionFact
  q163_a1_superbiaFuitPrimumPeccatumHominis := omega0PrideAversionFact
  q163_a1_gulaVelInobedientiaFuitPrimumSimpliciter := omega0FalseThesis

  q163_a2_duplexSimilitudoAequiparantiaeEtImitat := omega0CompositeNatureFact
  q163_a2_nonAppetiitAequiparantiamAbsolutam := omega0CompositeNatureFact
  q163_a2_appetiitSimilitudinemScientiaeEtPotest := omega0CompositeNatureFact
  q163_a2_diabolusAppetiitPotestatemPropriam := omega0PrideAversionFact
  q163_a2_modAequiparantia := .aequiparantiaAbsoluta
  q163_a2_modScientia := .imitatioParticipataScientiae
  q163_a2_modPotestas := .imitatioParticipataPotestatis
  q163_a2_primusHomoAppetiitAequalitatemAbsolutam := omega0FalseThesis

  q163_a3_duplexGravitasExSpecieEtCircumstantia := omega0PrideAversionFact
  q163_a3_exSpecieNonGraviusBlasphemiaEtNegatione := omega0PrideAversionFact
  q163_a3_exConditionePersonaeGravissimumSecQuid := omega0PrideAversionFact
  q163_a3_primumPeccatumGravissimumSimpliciter := omega0FalseThesis

  q163_a4_exConditionePersonaeVirGraviusPeccavit := omega0PrideAversionFact
  q163_a4_exGenereSuperbiaePares := omega0PrideAversionFact
  q163_a4_exSpecieSuperbiaeMulierGraviusPeccavit := omega0PrideAversionFact
  q163_a4_mulierGraviusSimpliciterPropterSpeciem := omega0PrideAversionFact
  q163_a4_dimSpecie := .exSpecieSuperbiae
  q163_a4_dimPersona := .exConditionePersonae
  q163_a4_adamGraviusPeccavitSimpliciter := omega0FalseThesis

  -- Q164
  q164_a1_privatioFavorisProCulpaEstPoena := omega0DefectAndGraceFact
  q164_a1_corpusSubjectumAnimaeInStatuInnocentiae := omega0CompositeNatureFact
  q164_a1_subtractioFavorisCausavitMortemEtDefect := omega0DefectAndGraceFact
  q164_a1_morsNaturalisExMateriaEtPoenalisExGratia := omega0CompositeNatureFact
  q164_a1_morsNonEstPoenaPeccatiPrimiHominis := omega0FalseThesis

  q164_a2_duplexPoenaPrivatioParadisiEtDefectus := omega0CompositeNatureFact
  q164_a2_mulieriDolorPartusEtSubiectioViro := omega0CompositeNatureFact
  q164_a2_viroSterilitasTerraeEtLaborAnxius := omega0CompositeNatureFact
  q164_a2_animaeConfusioImproperiumEtRecordatio := omega0CompositeNatureFact
  q164_a2_modPrivatio := .privatioParadisiEtObstacula
  q164_a2_modPoenae := .poenaeCorporisEtAnimae
  q164_a2_poenaeScripturaeInconvenientes := omega0FalseThesis

  -- Disputatio topology
  numObiectiones := witnessNumObiectiones
  numSedContra := witnessNumSedContra
  numResponsiones := witnessNumResponsiones
  resolvit := fun aid res obj mode => witnessResolvitBool aid res obj mode = true
  directeResponsus := fun aid obj =>
    ((aid == id_II_II_q160_a2 && obj == 3) || (aid == id_II_II_q162_a8 && obj == 1)) = true
  estArticulusNonBijectivus := fun aid =>
    (aid == id_II_II_q160_a2 || aid == id_II_II_q162_a8) = true

private theorem hModeration : omega0ModerationFact := by
  dsimp [omega0ModerationFact]; decide
private theorem hInwardOutward : omega0InwardOutwardFact := by
  dsimp [omega0InwardOutwardFact]; decide
private theorem hAppetite : omega0AppetiteFact := by
  dsimp [omega0AppetiteFact]; decide
private theorem hDefectGrace : omega0DefectAndGraceFact := by
  dsimp [omega0DefectAndGraceFact]; decide
private theorem hPrideAversion : omega0PrideAversionFact := by
  dsimp [omega0PrideAversionFact]; decide
private theorem hCompositeNature : omega0CompositeNatureFact := by
  refine ⟨rfl, rfl, ?_⟩
  intro h
  cases h
private theorem hNotFalse : ¬ omega0FalseThesis := omega0_non_trivial_agents

/-- Complete constructive proof that `witnessState` satisfies the full 22-article `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold,
    ?_, ?_,
    ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_,
    ?_, ?_⟩
  · -- q160_a1
    refine ⟨hModeration, hModeration, hModeration, hModeration, hNotFalse, id, ⟨rfl, rfl⟩, rfl, ?_, ?_⟩
    · dsimp [witnessState]; decide
    · refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
      dsimp [witnessState]; decide
  · -- q160_a2 [NON-BIJ]
    refine ⟨hInwardOutward, hInwardOutward, hInwardOutward, rfl, rfl, rfl, rfl, hNotFalse, ?_⟩
    exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- q161_a1
    refine ⟨hAppetite, hAppetite, hAppetite, hAppetite, hModeration, rfl, rfl, hNotFalse, rfl, ?_, ?_⟩
    · dsimp [witnessState]; decide
    · refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
      dsimp [witnessState]; decide
  · -- q161_a2
    refine ⟨hDefectGrace, hAppetite, hAppetite, hNotFalse, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q161_a3
    refine ⟨hDefectGrace, hDefectGrace, hInwardOutward, hDefectGrace, hNotFalse, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q161_a4
    refine ⟨hModeration, hModeration, hAppetite, hModeration, hNotFalse, rfl, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q161_a5
    refine ⟨hInwardOutward, hInwardOutward, hInwardOutward, hModeration, hNotFalse, id, ⟨rfl, rfl⟩, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q161_a6
    refine ⟨hInwardOutward, hInwardOutward, hAppetite, hInwardOutward, hNotFalse, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q162_a1
    refine ⟨hPrideAversion, hInwardOutward, hPrideAversion, hPrideAversion, hNotFalse, rfl, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q162_a2
    refine ⟨hPrideAversion, hPrideAversion, hDefectGrace, hDefectGrace, hNotFalse, rfl, ?_, ?_⟩
    · dsimp [witnessState]; decide
    · refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
      dsimp [witnessState]; decide
  · -- q162_a3
    refine ⟨hAppetite, hCompositeNature, hCompositeNature, hCompositeNature, rfl, rfl, hNotFalse, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q162_a4
    refine ⟨hPrideAversion, hPrideAversion, rfl, rfl, rfl, rfl, hNotFalse, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q162_a5
    refine ⟨hPrideAversion, hPrideAversion, hPrideAversion, hAppetite, hNotFalse, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q162_a6
    refine ⟨hPrideAversion, hPrideAversion, hPrideAversion, hNotFalse, rfl, rfl, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q162_a7
    refine ⟨hPrideAversion, hPrideAversion, hPrideAversion, hNotFalse, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q162_a8 [NON-BIJ]
    refine ⟨hPrideAversion, hPrideAversion, hPrideAversion, hNotFalse, ?_⟩
    exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- q163_a1
    refine ⟨hPrideAversion, hCompositeNature, hPrideAversion, hPrideAversion, hNotFalse, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q163_a2
    refine ⟨hCompositeNature, hCompositeNature, hCompositeNature, hPrideAversion, rfl, rfl, rfl, hNotFalse, rfl, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q163_a3
    refine ⟨hPrideAversion, hPrideAversion, hPrideAversion, hNotFalse, id, ⟨rfl, rfl⟩, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q163_a4
    refine ⟨hPrideAversion, hPrideAversion, hPrideAversion, hPrideAversion, rfl, rfl, hNotFalse, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide
  · -- q164_a1
    refine ⟨hDefectGrace, hCompositeNature, hDefectGrace, hCompositeNature, hNotFalse, rfl, ?_, rfl, hDefectGrace, id, ?_⟩
    · dsimp [witnessState]; decide
    · refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
      dsimp [witnessState]; decide
  · -- q164_a2
    refine ⟨hCompositeNature, hCompositeNature, hCompositeNature, hCompositeNature, rfl, rfl, hNotFalse, hCompositeNature, id, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    dsimp [witnessState]; decide

end FormalSumma.Models.II_II_Q160_Q164_DeTemperantiaModel
