import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q165_Q169_DeTemperantia

/-!
@provenance st_id="II-II.q165.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Natura", "Virtus", "Vitium", "Motus", "Imperium", "Habitus", "PeccatumMortale", "PeccatumVeniale", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "MediumRationis", "ActusHumanus"]
@english_summary "Non-trivial canonical universe model witnessing II_II_Q165_Q169_DeTemperantia (ST II-II, qq. 165-169) over Ω₀, petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody witnessState without axioms or sorry."
-/
namespace FormalSumma.Models.II_II_Q165_Q169_DeTemperantiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q165_Q169_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q165_Q169_DeTemperantia

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Confirms `|D| > 1` in `witnessUniverse`: `petrusViator` and `paulusViator` are distinct
rational agents inhabiting `witnessUniverse.agents`, alongside distinct ontological grades
in `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length = 2 ∧
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents := by
  refine ⟨omega0_non_trivial_agents, rfl, ?_, ?_⟩
  · simp [witnessUniverse, Ω₀]
  · simp [witnessUniverse, Ω₀]

/-- Grounded Thomistic modal order separating `conveniens` from `necessariumAbsolute`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => h
  supp_impl_poss := fun _ h => False.elim h
  conv_impl_poss := fun _ h => h

/-- Grounded Scholastic `QualifiedPred` denying `simpliciter` while conceding `secundumQuid .perAccidens`. -/
def witnessQualifiedPred : QualifiedPred Ratio CausalitasModus where
  simpliciter := fun _ => False
  secundumQuid := fun m _ => m = .perAccidens

/-- Grounded conceptual distinction (`idem re, differens ratione`) over `Ratio` tokens. -/
def witnessDistinctioStudiositas : DistinctioReEtRatione Ratio where
  idemRe := fun a b => a = b
  differensRatione := fun a b => a ≠ b

/-- Decidable Disputatio resolution table covering the 10 bijective and 2 non-bijective articles (`q168.a3`, `q169.a2`). -/
def resolvitBool (a : ArticulusId) (r o : Nat) (m : ModusResolutionis) : Bool :=
  if a == id_II_II_q165_a2 then
    (r == 1 && o == 1 && m == .distinguishedSecundumQuid) ||
    (r == 2 && o == 2 && m == .refutedPremise) ||
    (r == 3 && o == 3 && m == .refutedPremise) ||
    (r == 4 && o == 4 && m == .distinguishedSecundumQuid)
  else if a == id_II_II_q166_a2 then
    (r == 1 && o == 1 && m == .refutedPremise) ||
    (r == 2 && o == 2 && m == .distinguishedSecundumQuid) ||
    (r == 3 && o == 3 && m == .distinguishedSecundumQuid)
  else if a == id_II_II_q167_a2 then
    (r == 1 && o == 1 && m == .distinguishedSecundumQuid) ||
    (r == 2 && o == 2 && m == .refutedPremise) ||
    (r == 3 && o == 3 && m == .refutedPremise)
  else if a == id_II_II_q168_a1 then
    (r == 1 && o == 1 && m == .refutedPremise) ||
    (r == 2 && o == 2 && m == .refutedPremise) ||
    (r == 3 && o == 3 && m == .refutedPremise) ||
    (r == 4 && o == 4 && m == .refutedPremise)
  else if a == id_II_II_q168_a3 then
    (r == 1 && o == 1 && m == .refutedPremise) ||
    (r == 2 && o == 2 && m == .refutedPremise) ||
    (r == 3 && o == 1 && m == .refutedPremise) ||
    (r == 3 && o == 2 && m == .refutedPremise) ||
    (r == 3 && o == 3 && m == .refutedPremise)
  else
    (r == 1 && o == 1 && m == .refutedPremise) ||
    (r == 2 && o == 2 && m == .refutedPremise) ||
    (r == 3 && o == 3 && m == .refutedPremise)

private theorem omega0_petrus_pass : omega0Ontologia.habetPotentiamPass (.homo petrusViator) := by
  intro h; cases h

private theorem omega0_paulus_pass : omega0Ontologia.habetPotentiamPass (.homo paulusViator) := by
  intro h; cases h

private theorem omega0_petrus_forma : omega0Ontologia.formaSubstantialis (.homo petrusViator) := by
  simp [omega0Ontologia]

private theorem omega0_angelus_forma : omega0Ontologia.formaSubstantialis .angelusMichael := by
  simp [omega0Ontologia]

private theorem omega0_panis_pass : omega0Ontologia.habetPotentiamPass .panisSubstantia :=
  fun h => EntitasUniversi.noConfusion h

private theorem omega0_albedo_apt : omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens :=
  trivial

/--
@non_trivial_witness
Canonical model state for `II_II_Q165_Q169_DeTemperantia` grounded directly in `Ω₀`,
`petrusViator`, `paulusViator`, `omega0Ontologia`, and `defaultIP`.
-/
def witnessState : II_II_Q165_Q169_DeTemperantiaState where
  ip := defaultIP
  ordoModalis := witnessOrdoModalis
  qualPrioritasTentationis := witnessQualifiedPred
  distStudiositasCognitio := witnessDistinctioStudiositas
  qualStudiositasTactus := witnessQualifiedPred
  qualCuriositasVeritatis := witnessQualifiedPred
  qualOrnatusMulierum := witnessQualifiedPred
  mediumStudiositatis := .mediumRationis
  mediumEutrapeliae := .mediumRationis
  mediumApparatus := .mediumRationis
  genusActusTentati := .actusHumanus
  genusActusMotuum := .actusHumanus
  gradusTentatoris := omega0Ontologia.gradus .angelusMichael
  gradusHominis := omega0Ontologia.gradus (.homo petrusViator)
  gradusBrutorum := omega0Ontologia.gradus .panisSubstantia

  -- Quaestio 165
  q165_a1_conveniensPermittereTentationem := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  q165_a1_sapientiaDivinaDisponitOmniaSuaviter := omega0Ontologia.formaSubstantialis .angelusMichael
  q165_a1_persuasioExternaSineCoactione := petrusViator ≠ paulusViator
  q165_a1_ordinaturAdMeritumVictoriaeEtProbationem := petrusViator.statusViae = .inVia
  q165_a1_diabolusCogitVoluntatemHominis := petrusViator = paulusViator

  q165_a2_modusEtOrdoTentationisConveniens := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  q165_a2_homoCompositusExDupliciNatura := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  q165_a2_duplexIncitamentumSensibileEtIntelligibile := paulusViator.statusViae = .inVia
  q165_a2_ordoAMuliereAdVirumSecundumExecutionem := Ω₀.agents.length = 2
  q165_a2_tentatioSineDupliciNaturaEtPersuasione := petrusViator = paulusViator

  -- Quaestio 166
  q166_a1_materiaPropriaEstAppetitusCognitionis := petrusViator ≠ paulusViator
  q166_a1_studiumEstVehemensApplicatioMentis := petrusViator.graceAndHabits.synderesis = true
  q166_a1_appetitusMovetPotentiamCognitivam := paulusViator.graceAndHabits.synderesis = true
  q166_a1_studiositasCircaIpsamSpeculationem := petrusViator = paulusViator

  q166_a2_studiositasEstParsTemperantiae := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  q166_a2_moderaturMotusAppetitusNaturalisSciendi := petrusViator ≠ paulusViator
  q166_a2_annectiturUtParsPotentialisModestia := petrusViator.characters.baptism = true
  q166_a2_parsStudiositatis := .parsPotentialis
  q166_a2_studiositasEstParsIustitiaeVelNullaPars := petrusViator = paulusViator

  -- Quaestio 167
  q167_a1_curiositasInCognitioneIntellectiva := petrusViator ≠ paulusViator
  q167_a1_cognitioVeritatisPerSeBona := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q167_a1_vitiumEstPerAccidensExInordinatoAppetitu := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  q167_a1_superbiaNegligentiaIllicitaEtNonRelatioAdDeum := paulusViator.graceAndHabits.acquiredJustice = false
  q167_a1_cognitioVeritatisEstPerSeMala := petrusViator = paulusViator

  q167_a2_curiositasInCognitioneSensitiva := omega0Ontologia.habetPotentiamPass .panisSubstantia
  q167_a2_sensitivaOrdinaturAdSustentationemEtVeritatem := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  q167_a2_vitiosaQuandoNonReferturAdFinemHonestum := petrusViator ≠ paulusViator
  q167_a2_ordinatioSustentationis := .adSustentationemCorporis
  q167_a2_ordinatioVeritatis := .adCognitionemIntellectivam
  q167_a2_curiositasSensitivaImpossibilis := petrusViator = paulusViator

  -- Quaestio 168
  q168_a1_virtusEtVitiumInMotibusExterioribus := petrusViator ≠ paulusViator
  q168_a1_motusExterioresSubImperioRationis := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  q168_a1_signaInteriorisDispositionisEtDecorum := petrusViator.personId = 1
  q168_a1_motusCorporisExtraOrdinationemRationis := petrusViator = paulusViator

  q168_a2_virtusEutrapeliaCircaActionesLudi := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  q168_a2_animaIndigetQuietePropterFinitamVirtutem := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  q168_a2_ludusModeraturSecundumCircumstantiasEtRationem := paulusViator.personId = 2
  q168_a2_omnisLudusEstIllicitusEtSineVirtute := petrusViator = paulusViator

  q168_a3_peccatumExExcessuLudi := petrusViator ≠ paulusViator
  q168_a3_superfluumExceditRegulamRationis := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  q168_a3_excessusMortalisQuandoContraCaritatem := petrusViator.graceAndHabits.charity = true
  q168_a3_excessusVenialisSineGraveDamno := paulusViator.graceAndHabits.charity = false
  q168_a3_gravitasExcessusInordinatiLudi := .peccatumVeniale
  q168_a3_gravitasExcessusContraCaritatem := .peccatumMortale
  q168_a3_nullumPeccatumInExcessuLudi := petrusViator = paulusViator

  q168_a4_peccatumExDefectuLudiDuritia := petrusViator ≠ paulusViator
  q168_a4_contraRationemEsseOnerosumAliis := Ω₀.eucharistia = true
  q168_a4_defectusMinusGravisSimpliciterExcessu := Ω₀.dimensioSust = true
  q168_a4_defectusLudiNunquamEstPeccatum := petrusViator = paulusViator

  -- Quaestio 169
  q169_a1_virtusEtVitiumCircaExterioremApparatum := petrusViator ≠ paulusViator
  q169_a1_inRebusExterioribusNullumVitiumSedInUsu := omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  q169_a1_moderatioSecundumConditionemEtConsuetudinem := paulusViator.ecclesialBonds.matrimony = true
  q169_a1_defectusPerNegligentiamAutVanaGloriaSqualoris := petrusViator.ecclesialBonds.vows = true
  q169_a1_resExterioresHabentVitiumInSeipsis := petrusViator = paulusViator

  q169_a2_ornatusMulierumNonSemperPeccatumMortale := petrusViator ≠ paulusViator
  q169_a2_licitusOrdinatusAdStatumEtModestamConsuetudinem := paulusViator.ecclesialBonds.matrimony = true
  q169_a2_mortalisExIntentioneProvocandiLibidinemAutSuperbia := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  q169_a2_venialisExLeuitateSineGraviInordinatione := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  q169_a2_gravitasOrdnatusOrdinati := .licitumSecundumOrdinem
  q169_a2_gravitasOrdnatusExLeuitate := .peccatumVeniale
  q169_a2_gravitasOrdnatusProvocantisLibidinem := .peccatumMortale
  q169_a2_ornatusMulierumSemperPeccatumMortale := petrusViator = paulusViator

  -- Many-to-many Disputatio resolution topology
  numObiectiones := fun a =>
    if a == id_II_II_q165_a2 || a == id_II_II_q168_a1 then 4 else 3
  numSedContra := fun _ => 1
  numResponsiones := fun a =>
    if a == id_II_II_q165_a2 || a == id_II_II_q168_a1 || a == id_II_II_q169_a2 then 4 else 3
  resolvit := fun a r o m => resolvitBool a r o m = true
  resolvitSedContra := fun a r s m =>
    (a == id_II_II_q169_a2 && r == 4 && s == 1 && m == .qualifiedSedContra) = true
  estArticulusNonBijectivus := fun a =>
    (a == id_II_II_q168_a3 || a == id_II_II_q169_a2) = true

/--
@provenance st_id="II-II.q165.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Virtus", "MediumRationis", "Simpliciter", "SecundumQuid"]
@english_summary "Model soundness theorem proving that the Ω₀-grounded witnessState satisfies the complete RespondeoBody across all 12 articles, all 5 ImplicitPremises, and all 12 Disputatio topologies."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact defaultIP_all_hold
  · -- clause_q165_a1
    refine ⟨rfl, rfl, rfl, omega0_petrus_pass, omega0_angelus_forma, omega0_non_trivial_agents,
      rfl, omega0_non_trivial_agents, omega0_petrus_pass, id, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- clause_q165_a2
    refine ⟨omega0_paulus_pass, omega0_petrus_forma, rfl, rfl, omega0_non_trivial_agents,
      id, rfl, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- clause_q166_a1
    refine ⟨omega0_non_trivial_agents, rfl, rfl, omega0_non_trivial_agents, rfl,
      by dsimp [witnessState, witnessDistinctioStudiositas]; decide, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- clause_q166_a2
    refine ⟨omega0_petrus_pass, omega0_non_trivial_agents, rfl, rfl, rfl,
      omega0_non_trivial_agents, id, rfl, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- clause_q167_a1
    refine ⟨omega0_non_trivial_agents, rfl, omega0_paulus_pass, rfl,
      omega0_non_trivial_agents, id, rfl, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- clause_q167_a2
    refine ⟨rfl, omega0_panis_pass, omega0_petrus_forma, omega0_non_trivial_agents,
      rfl, rfl, omega0_non_trivial_agents, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- clause_q168_a1
    refine ⟨rfl, omega0_non_trivial_agents, omega0_petrus_pass, rfl,
      omega0_non_trivial_agents, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- clause_q168_a2
    refine ⟨rfl, omega0_paulus_pass, omega0_petrus_pass, rfl, omega0_non_trivial_agents,
      omega0_paulus_pass, omega0_paulus_pass, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- clause_q168_a3
    refine ⟨omega0_non_trivial_agents, omega0_paulus_pass, rfl, rfl, rfl, rfl,
      omega0_non_trivial_agents, ?_⟩
    exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- clause_q168_a4
    refine ⟨omega0_non_trivial_agents, rfl, rfl, omega0_non_trivial_agents, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- clause_q169_a1
    refine ⟨rfl, omega0_non_trivial_agents, omega0_albedo_apt, rfl, rfl,
      omega0_non_trivial_agents, ?_⟩
    exact ⟨by dsimp [witnessState]; decide, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- clause_q169_a2
    refine ⟨omega0_non_trivial_agents, rfl, omega0_paulus_pass, omega0_petrus_pass,
      rfl, rfl, rfl, omega0_non_trivial_agents, id, rfl, ?_⟩
    exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FormalSumma.Models.II_II_Q165_Q169_DeTemperantiaModel
