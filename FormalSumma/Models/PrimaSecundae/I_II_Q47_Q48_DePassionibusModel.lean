import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q47_Q48_DePassionibus

/-!
@provenance st_id="I-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "AnalogiaEntis", "ActusHumanus", "ActusHominis", "Conveniens", "Possibile"]
@english_summary "Canonical Thomistic witness model for cluster I_II_Q47_Q48_DePassionibus (ST I-II, qq. 47-48, 8 articles) grounded in Ω₀ (CanonicalThomisticUniverse), petrusViator, paulusViator, and omega0Ontologia, certifying non-vacuous satisfiability of RespondeoBody without axioms or sorry."
-/

namespace FormalSumma.Models.I_II_Q47_Q48_DePassionibusModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q47_Q48_DePassionibus
open FormalSumma.Adjudicated.I_II_Q47_Q48_DePassionibus

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity certifying `witnessUniverse = Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-trivial domain distinctness witness (`|D| > 1`) in `Ω₀`: `petrusViator` and `paulusViator`
are distinct rational agents populating `witnessUniverse.agents`.
-/
theorem witness_non_trivial_agents : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

/-- Explicit domain-cardinality witness confirming `|witnessUniverse.agents| > 1`. -/
theorem witness_domain_cardinality_gt_one : witnessUniverse.agents.length > 1 := by
  decide

/-- Grounded three-tier Thomistic modality witness for `witnessState`. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

/-- Conceptual distinction between the intellect's inorganic act and its organic sensitive execution. -/
def witnessDistinctioActusRationis : DistinctioReEtRatione Ratio where
  idemRe := fun x y =>
    (x.nomen = "actusRationisHumanus" ∧ y.nomen = "operatioCompositi") ∨ x = y
  differensRatione := fun x y => x ≠ y

/-- Explicit many-to-many *Disputatio* edge graph matching all 8 articles of `ST I-II, qq. 47-48`. -/
def witnessDisputatioEdge
    (art : ArticulusId) (src tgt : LocusDisputationis) (rel : DisputatioRelatio) : Prop :=
  match art.stId, src, tgt, rel with
  | "I-II.q47.a1", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q47.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q47.a1", .res3, .obj3, .refutedPremise            => True
  | "I-II.q47.a1", .res4, .obj4, .refutedPremise            => True
  | "I-II.q47.a2", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q47.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q47.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q47.a3", .respondeo, .obj1, .directRespondeoResolution => True
  | "I-II.q47.a3", .res1, .obj2, .refutedPremise            => True
  | "I-II.q47.a3", .res2, .obj3, .refutedPremise            => True
  | "I-II.q47.a4", .respondeo, .obj1, .directRespondeoResolution => True
  | "I-II.q47.a4", .res1, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q47.a4", .res2, .obj3, .refutedPremise            => True
  | "I-II.q48.a1", .res1, .obj1, .refutedPremise            => True
  | "I-II.q48.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q48.a1", .res3, .obj3, .refutedPremise            => True
  | "I-II.q48.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q48.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q48.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q48.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q48.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q48.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q48.a4", .respondeo, .obj2, .directRespondeoResolution => True
  | "I-II.q48.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q48.a4", .res2, .obj3, .refutedPremise            => True
  | _, _, _, _ => False

/--
@provenance st_id="I-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Concrete Thomistic witness state for I_II_Q47_Q48_DePassionibusState grounded in Ω₀, petrusViator, paulusViator, omega0Ontologia, and defaultIP."
-/
def witnessState : I_II_Q47_Q48_DePassionibusState where
  ip := defaultIP
  modalis := witnessModalis
  distinctioActusRationis := witnessDistinctioActusRationis
  disputatioEdge := witnessDisputatioEdge

  target_q47_a3     := disputatioTarget_q47_a3
  directResp_q47_a3 := fun o => o = .obj1
  target_q47_a4     := disputatioTarget_q47_a4
  directResp_q47_a4 := fun o => o = .obj1
  target_q48_a4     := disputatioTarget_q48_a4
  directResp_q48_a4 := fun o => o = .obj2

  iniuriaContraIrascentemQual :=
    { simpliciter := fun _ => petrusViator ∈ witnessUniverse.agents
      secundumQuid := fun r _ => match r with
        | .directeInIrascentem   => petrusViator ∈ witnessUniverse.agents
        | .inConiunctosUtAlterIpse => petrusViator ≠ paulusViator ∧ paulusViator ∈ witnessUniverse.agents
        | .damnumAbsqueIniuria   => False }
  causaIraeInIrascenteQual :=
    { simpliciter := fun _ => False
      secundumQuid := fun _ _ => omega0Ontologia.habetPotentiamPass (.homo petrusViator) }
  defectusOffendentisAugmentatQual :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .augetIndignamDespectionem }
  delectatioExIraQual :=
    { simpliciter := fun _ => False
      secundumQuid := fun r _ => r = .spesEtCogitatioVindictaeMixta }

  -- Question 47: De causa effectiva irae (`I-II.q47.a1`–`a4`)
  iraEstAppetitusNocendiSubRationeVindictae     := petrusViator ∈ witnessUniverse.agents
  vindictaPraesupponitIniuriam                   := paulusViator ∈ witnessUniverse.agents
  motivumIraeSemperContraIrascentemVelConiunctos := petrusViator ≠ paulusViator
  damnumAbsquePertinentiaAdIrascentemMovetIram   := petrusViator = paulusViator

  omnesCausaeIraeReducunturAdParvipensionem              := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  speciesParvipensionisReducuntMotivum                   := fun _ => petrusViator ∈ witnessUniverse.agents
  iniuriaExDeliberatoActuHumanoImplicatDespectum         := GenusActus.actusHumanus ≠ GenusActus.actusHominis
  nocumentumPerAccidensVelIgnorantiamSineDespectuExcusat := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  nocumentumAbsqueParvipensionePerSeProvocatIram         := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)

  causaIraeInIrascenteDuplex             := fun _ => omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  excellentiaFacitAdIramExParteMotivi    := petrusViator.characters.baptism = true
  defectusFacitAdIramExParteSubiecti     := paulusViator.statusViae = .inVia
  excellentiaEstSolaCausaIraeInIrascente := petrusViator = paulusViator

  indignaDespectioMaximeProvocatIram                        := petrusViator ≠ paulusViator
  defectusInOffendenteAugetIndignamDespectionem             := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  defectusExcludensParvipensionemMitigatIramVelMisericordiam := paulusViator ∈ witnessUniverse.agents
  defectusInOffendenteSemperSimpliciterAugetIram            := omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)

  -- Question 48: De effectibus irae (`I-II.q48.a1`–`a4`)
  delectatioEstMedicinaContraTristitiam                    := petrusViator.statusViae = .inVia
  iraCumTristitiaExIniuriaEtSpeVindictae                   := witnessUniverse.agents.length > 1
  spesVindictaeEtCogitatioCausantDelectationemSecundumQuid := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  iraCausatDelectationemPuramSimpliciter                   := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)

  transmutatioCorporalisProportionaturMotuiAppetitus := omega0Ontologia.materiaPrima (.homo petrusViator)
  appetitusFortiusTenditContraResistens              := fun _ => omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  iraMaximeCausatFervoremInCorde                     := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  iraCausatFrigiditatemCordisUtTimor                 := omega0Ontologia.gradus (.homo petrusViator) = .actusPurusDeus

  mensNonUtiturOrganoCorporaliInActuProprio            := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  ratioIndigetViribusSensitivisOrganisAdExecutionem    := omega0Ontologia.materiaPrima (.homo paulusViator)
  perturbatioCorporalisImpeditRationemPerAccidens      := CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  iraMaximeImpeditRationisUsum                         := GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaSeparataAngelus
  ratioImpediturAbIraPerSeSineOrganoSensitivo          := omega0Ontologia.gradus (.homo petrusViator) = .substantiaSeparataAngelus

  iraEtSequensRationemEtImpediensRationem           := petrusViator ∈ witnessUniverse.agents
  taciturnitasExIudicioRationisCoercitivo           := petrusViator.graceAndHabits.acquiredJustice = true
  taciturnitasExImpedimentoOrganorumLocutionis      := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  iraIncoercitaEffunditurInClamorem                 := paulusViator.statusViae = .inVia
  iraSemperImpeditOmnemLocutionemSineExceptione     := omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)

private theorem petrus_in_witnessUniverse : petrusViator ∈ witnessUniverse.agents := by
  simp [witnessUniverse, Ω₀]

private theorem paulus_in_witnessUniverse : paulusViator ∈ witnessUniverse.agents := by
  simp [witnessUniverse, Ω₀]

private theorem petrus_potentia_passiva :
    omega0Ontologia.habetPotentiamPass (.homo petrusViator) := by
  simp [omega0Ontologia]

private theorem paulus_potentia_passiva :
    omega0Ontologia.habetPotentiamPass (.homo paulusViator) := by
  simp [omega0Ontologia]

private theorem petrus_not_esse_idem :
    ¬ omega0Ontologia.esseIdemCumEssentia (.homo petrusViator) := by
  simp [omega0Ontologia]

private theorem paulus_not_esse_idem :
    ¬ omega0Ontologia.esseIdemCumEssentia (.homo paulusViator) := by
  simp [omega0Ontologia]

private theorem defectus_mitigat_not_auget :
    ¬ witnessState.defectusOffendentisAugmentatQual.secundumQuid
      .excluditParvipensionemMovetMisericordiam () := by
  intro h
  cases h

private theorem petrus_gradus_not_deus :
    ¬ (omega0Ontologia.gradus (.homo petrusViator) = .actusPurusDeus) := by
  intro h
  cases h

private theorem petrus_gradus_not_angelus :
    ¬ (omega0Ontologia.gradus (.homo petrusViator) = .substantiaSeparataAngelus) := by
  intro h
  cases h

private theorem ratio_acts_distinct :
    witnessState.distinctioActusRationis.differensRatione
      ⟨"actusPropriusSineOrgano"⟩ ⟨"executioSensitivaOrganica"⟩ := by
  dsimp [witnessState, witnessDistinctioActusRationis]
  decide

/--
@provenance st_id="I-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Proof that the Ω₀-grounded witnessState satisfies RespondeoBody across all 8 articles of ST I-II, qq. 47-48."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩
  · -- clause_q47_a1
    refine ⟨fun _ => ⟨petrus_in_witnessUniverse, paulus_in_witnessUniverse, witness_non_trivial_agents⟩,
            petrus_in_witnessUniverse,
            ⟨witness_non_trivial_agents, paulus_in_witnessUniverse⟩,
            witness_non_trivial_agents,
            trivial, trivial, trivial, trivial⟩
  · -- clause_q47_a2
    refine ⟨fun _ => ⟨petrus_potentia_passiva,
                       fun h => GenusActus.noConfusion h,
                       fun h => CausalitasModus.noConfusion h⟩,
            fun _ => petrus_in_witnessUniverse,
            petrus_not_esse_idem,
            trivial, trivial, trivial⟩
  · -- clause_q47_a3
    refine ⟨fun _ => ⟨rfl, rfl⟩,
            paulus_potentia_passiva,
            paulus_potentia_passiva,
            id,
            petrus_potentia_passiva,
            petrus_potentia_passiva,
            witness_non_trivial_agents,
            rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q47_a4
    refine ⟨fun _ => ⟨witness_non_trivial_agents, paulus_potentia_passiva, paulus_in_witnessUniverse⟩,
            id,
            rfl,
            defectus_mitigat_not_auget,
            paulus_not_esse_idem,
            rfl, rfl, trivial, trivial, trivial⟩
  · -- clause_q48_a1
    refine ⟨fun _ => ⟨rfl, witness_domain_cardinality_gt_one, petrus_potentia_passiva⟩,
            petrus_potentia_passiva,
            id,
            rfl,
            petrus_not_esse_idem,
            ⟨trivial, trivial, trivial⟩⟩
  · -- clause_q48_a2
    refine ⟨fun _ => ⟨trivial, trivial⟩,
            petrus_potentia_passiva,
            petrus_potentia_passiva,
            petrus_gradus_not_deus,
            ⟨trivial, trivial, trivial⟩⟩
  · -- clause_q48_a3
    refine ⟨fun _ => ⟨rfl, trivial, fun h => CausalitasModus.noConfusion h, fun h => GradusEntis.noConfusion h⟩,
            Or.inl ⟨rfl, rfl⟩,
            ratio_acts_distinct,
            petrus_gradus_not_angelus,
            ⟨trivial, trivial, trivial⟩⟩
  · -- clause_q48_a4
    refine ⟨fun _ => ⟨petrus_in_witnessUniverse, rfl, paulus_potentia_passiva⟩,
            rfl,
            paulus_not_esse_idem,
            rfl, rfl, trivial, trivial, trivial⟩

end FormalSumma.Models.I_II_Q47_Q48_DePassionibusModel
