import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q115_Q119_DeIustitia

/-!
@provenance st_id="II-II.q115.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Virtus", "Vitium", "MediumRationis", "MediumRei", "PeccatumMortale", "PeccatumVeniale", "Beatitudo", "GradusEntis", "ActusPurus"]
@english_summary "Canonical universe-grounded witness model for ST II-II qq. 115-119 (II_II_Q115_Q119_DeIustitia), instantiating II_II_Q115_Q119_DeIustitiaState over Ω₀, petrusViator, paulusViator, and omega0Ontologia, and proving RespondeoBody."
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
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 := by
  refine ⟨omega0_non_trivial_agents, ?_⟩
  decide

/--
@non_trivial_witness
Constructive state for `II_II_Q115_Q119_DeIustitia` grounded in `Ω₀`, `petrusViator`, `paulusViator`,
and `omega0Ontologia` across all 21 articles of ST II-II qq. 115-119.
-/
def witnessState : II_II_Q115_Q119_DeIustitiaState where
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
  qualAdulatioMortale := {
    simpliciter := fun r => r = ratio_AdulatioContraCaritatem
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_AdulatioExSoloPlacendiStudio
  }
  qualAdulatioVsLitigium := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_AdulatioGraviusLitigio
  }
  qualLiberalitasMaxima := {
    simpliciter := fun _ => False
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
  adulatioEstPeccatum := petrusViator ≠ paulusViator
  adulatioExceditInDelectando := True
  adulatioOpponiturAffabilitati := True
  adulatioSemperEstMortale := False
  adulatioContraCaritatemMortale := True
  adulatioExPlacendiStudioVeniale := True
  litigiumConsistitInVerbisContradicendi := True
  litigiumOpponiturAffabilitati := True
  litigiumDiffertAContentione := True
  litigiumGraviusAdulationeSimpliciter := True
  adulatioTurpiorLitigio := True
  adulatioGraviusLitigioSimpliciter := False
  liberalitasEstVirtus :=
    petrusViator ∈ witnessUniverse.agents ∧ petrusViator.graceAndHabits.acquiredJustice = true
  liberalitasBeneUtiturExternis := True
  liberalitasCircaPecuniamEtPretioAestimabilia := True
  passioInteriorProximusMateria := True
  ususPecuniaeEstActusProprius := True
  acquisitioEtCustodiaSolumDispositiva := True
  propriumEstLiberalisMaximeDare := True
  liberalitasEstSpeciesIustitiae := False
  liberalitasEstParsPotentialisIustitiae := True
  liberalitasOrdoAdAlterumDebitoMorali := True
  liberalitasEstMaximaVirtutumSimpliciter := False
  theologicaeEtIustitiaPraecelluntLiberalitatem := True
  liberalitasUtilisExConsequenti := True
  avaritiaEstPeccatum :=
    paulusViator ∈ witnessUniverse.agents ∧ paulusViator.graceAndHabits.acquiredJustice = false
  bonaUtiliaHabentMensuramExFine := True
  avaritiaEstSpecialePeccatum := True
  avaritiaHabetSpecialeObiectumPecuniae := True
  avaritiaOpponiturIustitiaeEtLiberalitati := True
  avaritiaDuplexSpecies := True
  avaritiaSemperEstPeccatumMortale := False
  avaritiaContraIustitiamExGenereMortale := True
  avaritiaInAffectuContraLiberalitatemVenialeNisiPraeferatur := True
  avaritiaEstGravissimumPeccatorum := False
  gravitasPeccatiExBonoCorrupto := True
  avaritiaEstPeccatumSpirituale := True
  avaritiaEstPeccatumCarnale := False
  avaritiaEstVitiumCapitale := True
  pecuniaVirtualiterContinetOmniaTemporalia := True
  filiaeAvaritiaeSeptemExRetinendoEtAcquirendo := True
  filiaeAvaritiaeDifferuntASpeciebusAristotelis := True
  prodigalitasOpponiturAvaritiae := True
  prodigalitasExceditInDandoEtDeficitInRetinendo := True
  prodigalitasEstPeccatum := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  prodigalitasVirtusEst := False
  prodigalitasGraviorAvaritia := False
  prodigalitasSecundumSeMinusGravisAvaritia := True
  prodigalitasFaciliusSanabilis := True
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
  have hDist : petrusViator ≠ paulusViator := omega0_non_trivial_agents
  have hPetrusMem : petrusViator ∈ witnessUniverse.agents := by
    simp [witnessUniverse, Ω₀]
  have hPaulusMem : paulusViator ∈ witnessUniverse.agents := by
    simp [witnessUniverse, Ω₀]
  have hPetrusJust : petrusViator.graceAndHabits.acquiredJustice = true := rfl
  have hPaulusJust : paulusViator.graceAndHabits.acquiredJustice = false := rfl
  have hPetrusPass : omega0Ontologia.habetPotentiamPass (.homo petrusViator) := by
    intro hEq
    exact EntitasUniversi.noConfusion hEq
  have hGrad : omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus := rfl
  simp [witnessState, RespondeoBodyQ115, RespondeoBodyQ116, RespondeoBodyQ117,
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
        ratio_LiberalitasMaximaVirtutum,
        hDist, hPetrusMem, hPaulusMem, hPetrusJust, hPaulusJust, hPetrusPass, hGrad]

end FormalSumma.Models.II_II_Q115_Q119_DeIustitiaModel
