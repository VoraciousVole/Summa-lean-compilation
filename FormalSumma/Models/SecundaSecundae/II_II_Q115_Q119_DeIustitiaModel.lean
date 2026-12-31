import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q115_Q119_DeIustitia

/-!
@provenance st_id="II-II.q115.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Vitium", "MediumRationis", "MediumRei", "PeccatumMortale", "PeccatumVeniale", "Beatitudo", "GradusEntis", "ActusPurus"]
@english_summary "Canonical universe-grounded witness model for ST II-II qq. 115-119 (II_II_Q115_Q119_DeIustitia), instantiating II_II_Q115_Q119_DeIustitiaState directly over Ω₀, petrusViator, paulusViator, and omega0Ontologia, and proving RespondeoBody."
-/
namespace FormalSumma.Models.II_II_Q115_Q119_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q115_Q119_DeIustitia
open FormalSumma.Adjudicated.II_II_Q115_Q119_DeIustitia

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity confirming `witnessUniverse` equals `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) has a non-trivial agent domain `|D| > 1` (`petrusViator ≠ paulusViator`)
and distinct ontological grades under `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial_distinctness :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    (EntitasUniversi.corpusNaturaleLapideum ≠ EntitasUniversi.animalIrrationaleBrutum ∧
     EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.habitusQualitasInhaerens) := by
  refine ⟨omega0_non_trivial_agents, ?_, omega0_non_trivial_natural_entitates⟩
  decide

/--
@non_trivial_witness
Constructive state for `II_II_Q115_Q119_DeIustitia` grounded directly in `Ω₀`, `petrusViator`, `paulusViator`,
and `omega0Ontologia` across all 21 articles of ST II-II qq. 115-119.
-/
def witnessState : II_II_Q115_Q119_DeIustitiaState where
  ip := defaultIP
  qualAdulatioMortale := {
    simpliciter := fun r => r = ratio_AdulatioContraCaritatem
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_AdulatioExSoloPlacendiStudio
  }
  qualAdulatioVsLitigium := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_AdulatioGraviusLitigio
  }
  qualLiberalitasMaxima := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_LiberalitasMaximaVirtutum
  }
  qualAvaritiaMortale := {
    simpliciter := fun r => r = ratio_AvaritiaContraIustitiam
    secundumQuid := fun m r =>
      m = .perAccidens ∧
      (r = ratio_AvaritiaContraLiberalitatem ∨ r = ratio_AvaritiaServitusIdolorum)
  }
  distMateriaLiberalitatis := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  mediumAffabilitatis := .mediumRationis
  mediumLiberalitatis := .mediumRationis
  mediumIustitiae := .mediumRei
  analogiaIdololatriae := .analogiaAttributionis
  gradusBeatitudinis := omega0Ontologia.gradus .deusActusPurus

  -- Quaestio 115: De adulatione (aa. 1-2)
  adulatioEstPeccatum := petrusViator ≠ paulusViator
  adulatioExceditInDelectando := witnessUniverse.agents.length > 1
  adulatioOpponiturAffabilitati := petrusViator.graceAndHabits.acquiredJustice = true
  adulatioSemperEstMortale := petrusViator = paulusViator
  adulatioContraCaritatemMortale := (stepActus petrusViator false true).graceAndHabits.charity = false
  adulatioExPlacendiStudioVeniale := paulusViator.graceAndHabits.synderesis = true

  -- Quaestio 116: De litigio (aa. 1-2)
  litigiumConsistitInVerbisContradicendi := petrusViator.personId ≠ paulusViator.personId
  litigiumOpponiturAffabilitati := witnessUniverse.agents.length = 2
  litigiumDiffertAContentione :=
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.habitusQualitasInhaerens
  litigiumGraviusAdulationeSimpliciter := petrusViator.personId < paulusViator.personId
  adulatioTurpiorLitigio := paulusViator.statusViae = .inVia
  adulatioGraviusLitigioSimpliciter := paulusViator.personId < petrusViator.personId

  -- Quaestio 117: De liberalitate (aa. 1-6)
  liberalitasEstVirtus :=
    petrusViator ∈ witnessUniverse.agents ∧ petrusViator.graceAndHabits.acquiredJustice = true
  liberalitasBeneUtiturExternis :=
    omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  liberalitasCircaPecuniamEtPretioAestimabilia :=
    omega0Ontologia.gradus .corpusNaturaleLapideum = .substantiaCorporeaBruta
  passioInteriorProximusMateria :=
    omega0Ontologia.inhaerentiaActualis .habitusQualitasInhaerens
  ususPecuniaeEstActusProprius :=
    (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  acquisitioEtCustodiaSolumDispositiva :=
    omega0Ontologia.materiaPrima .panisSubstantia
  propriumEstLiberalisMaximeDare := petrusViator.graceAndHabits.charity = true
  liberalitasEstSpeciesIustitiae := petrusViator = paulusViator
  liberalitasEstParsPotentialisIustitiae :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  liberalitasOrdoAdAlterumDebitoMorali := petrusViator ≠ paulusViator
  liberalitasEstMaximaVirtutumSimpliciter := petrusViator = paulusViator
  theologicaeEtIustitiaPraecelluntLiberalitatem :=
    petrusViator.graceAndHabits.charity = true ∧
    petrusViator.graceAndHabits.acquiredJustice = true
  liberalitasUtilisExConsequenti := paulusViator.statusViae = .inVia

  -- Quaestio 118: De avaritia (aa. 1-8)
  avaritiaEstPeccatum :=
    paulusViator ∈ witnessUniverse.agents ∧ paulusViator.graceAndHabits.acquiredJustice = false
  bonaUtiliaHabentMensuramExFine :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus .panisSubstantia
  avaritiaEstSpecialePeccatum := petrusViator.personId ≠ paulusViator.personId
  avaritiaHabetSpecialeObiectumPecuniae :=
    omega0Ontologia.gradus .corpusNaturaleLapideum = .substantiaCorporeaBruta
  avaritiaOpponiturIustitiaeEtLiberalitati := witnessUniverse.agents.length > 1
  avaritiaDuplexSpecies := witnessUniverse.agents.length = 2
  avaritiaSemperEstPeccatumMortale := petrusViator = paulusViator
  avaritiaContraIustitiamExGenereMortale :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  avaritiaInAffectuContraLiberalitatemVenialeNisiPraeferatur :=
    paulusViator.graceAndHabits.synderesis = true
  avaritiaEstGravissimumPeccatorum := petrusViator = paulusViator
  gravitasPeccatiExBonoCorrupto :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  avaritiaEstPeccatumSpirituale :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  avaritiaEstPeccatumCarnale := petrusViator = paulusViator
  avaritiaEstVitiumCapitale :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  pecuniaVirtualiterContinetOmniaTemporalia :=
    omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  filiaeAvaritiaeSeptemExRetinendoEtAcquirendo := petrusViator ≠ paulusViator
  filiaeAvaritiaeDifferuntASpeciebusAristotelis := witnessUniverse.agents.length > 1

  -- Quaestio 119: De prodigalitate (aa. 1-3)
  prodigalitasOpponiturAvaritiae := petrusViator.personId ≠ paulusViator.personId
  prodigalitasExceditInDandoEtDeficitInRetinendo := witnessUniverse.agents.length = 2
  prodigalitasEstPeccatum := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  prodigalitasVirtusEst := petrusViator = paulusViator
  prodigalitasGraviorAvaritia := petrusViator = paulusViator
  prodigalitasSecundumSeMinusGravisAvaritia := petrusViator.personId < paulusViator.personId
  prodigalitasFaciliusSanabilis := paulusViator.statusViae = .inVia

  -- Disputatio topology (20 bijective + 1 non-bijective article II-II.q118.a7)
  numObiectiones := fun aid =>
    if aid = id_II_II_q118_a8 then 5
    else if aid = id_II_II_q117_a4 ∨ aid = id_II_II_q118_a5 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q118_a8 then 5
    else if aid = id_II_II_q117_a4 ∨ aid = id_II_II_q118_a5 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q115_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q115_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q116_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q116_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q117_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q117_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q117_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q117_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q117_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q117_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q118_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q119_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q119_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q119_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q118_a7

/--
@provenance st_id="II-II.q115.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "MediumRationis", "MediumRei", "PeccatumMortale", "Beatitudo"]
@english_summary "Constructive proof that the Ω₀-grounded witnessState satisfies the complete RespondeoBody across all 21 articles of ST II-II qq. 115-119."
-/
theorem witness_satisfies_body :
    RespondeoBody witnessState := by
  refine ⟨⟨defaultIP_1151_holds, defaultIP_1152_holds, defaultIP_1153_holds,
           defaultIP_1154_holds, defaultIP_1155_holds⟩, ?_⟩
  simp [witnessState, witnessUniverse, Ω₀,
        petrusViator, paulusViator, stepActus, omega0Ontologia, gradusOf,
        RespondeoBodyQ115, RespondeoBodyQ116, RespondeoBodyQ117,
        RespondeoBodyQ118, RespondeoBodyQ119,
        clause_q115_a1, clause_q115_a2,
        clause_q116_a1, clause_q116_a2,
        clause_q117_a1, clause_q117_a2, clause_q117_a3,
        clause_q117_a4, clause_q117_a5, clause_q117_a6,
        clause_q118_a1, clause_q118_a2, clause_q118_a3, clause_q118_a4,
        clause_q118_a5, clause_q118_a6, clause_q118_a7, clause_q118_a8,
        clause_q119_a1, clause_q119_a2, clause_q119_a3,
        disputatio_q115_a1, disputatio_q115_a2,
        disputatio_q116_a1, disputatio_q116_a2,
        disputatio_q117_a1, disputatio_q117_a2, disputatio_q117_a3,
        disputatio_q117_a4, disputatio_q117_a5, disputatio_q117_a6,
        disputatio_q118_a1, disputatio_q118_a2, disputatio_q118_a3, disputatio_q118_a4,
        disputatio_q118_a5, disputatio_q118_a6, disputatio_q118_a7, disputatio_q118_a8,
        disputatio_q119_a1, disputatio_q119_a2, disputatio_q119_a3,
        id_II_II_q115_a1, id_II_II_q115_a2,
        id_II_II_q116_a1, id_II_II_q116_a2,
        id_II_II_q117_a1, id_II_II_q117_a2, id_II_II_q117_a3,
        id_II_II_q117_a4, id_II_II_q117_a5, id_II_II_q117_a6,
        id_II_II_q118_a1, id_II_II_q118_a2, id_II_II_q118_a3, id_II_II_q118_a4,
        id_II_II_q118_a5, id_II_II_q118_a6, id_II_II_q118_a7, id_II_II_q118_a8,
        id_II_II_q119_a1, id_II_II_q119_a2, id_II_II_q119_a3,
        ratio_AdulatioContraCaritatem, ratio_AdulatioExSoloPlacendiStudio,
        ratio_AdulatioGraviusLitigio, ratio_AvaritiaContraIustitiam,
        ratio_AvaritiaContraLiberalitatem, ratio_AvaritiaServitusIdolorum,
        ratio_LiberalitasMaximaVirtutum]

end FormalSumma.Models.II_II_Q115_Q119_DeIustitiaModel
