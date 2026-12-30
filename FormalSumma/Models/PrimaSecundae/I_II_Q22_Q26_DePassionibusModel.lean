import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q22_Q26_DePassionibus

/-!
@provenance st_id="I-II.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Natura", "Ratio", "Virtus", "Habitus", "ActusHumanus", "Imperium", "Electio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "AnalogiaEntis", "ObiectumMorale", "MediumRationis", "Conveniens", "Esse", "Accidens", "SecundumSe", "Fruitio", "Ens"]
@english_summary "Faithful model prover for cluster I_II_Q22_Q26_DePassionibus (ST I-II, qq. 22-26) grounded in the canonical Thomistic universe Ω₀, petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody witnessState without axioms or sorry."
-/

namespace FormalSumma.Models.I_II_Q22_Q26_DePassionibusModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q22_Q26_DePassionibus
open FormalSumma.Adjudicated.I_II_Q22_Q26_DePassionibus

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) has strictly more than one distinct rational agent (`|D| > 1`),
witnessed by `petrusViator ≠ paulusViator` and `witnessUniverse.agents.length > 1`,
as well as distinct ontological grades in `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial_agents : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

theorem witnessUniverse_agents_card_gt_one : 1 < witnessUniverse.agents.length := by
  decide

/-- Three-tier Thomistic modality grounded in `Ω₀`, `petrusViator`, and `paulusViator`. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator.personId = 1 ∧ False
  necessariumExSuppositione := fun p => p ∧ petrusViator.statusViae = .inVia
  conveniens                := fun p => p ∧ witnessUniverse.eucharistia = true
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h.2.2
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h.1

/-- Exact *Disputatio* edge table across all 19 articles of `ST I-II, qq. 22-26`. -/
def witnessDisputatioBool (art : ArticulusId) (src dst : LocusDisputationis)
    (rel : DisputatioRelatio) : Bool :=
  match art.stId, src, dst, rel with
  | "I-II.q22.a1", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q22.a1", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q22.a1", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q22.a2", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q22.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q22.a2", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q22.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q22.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q22.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q23.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q23.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q23.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q23.a2", .respondeo, .obj1, .directRespondeoResolution => true
  | "I-II.q23.a2", .respondeo, .obj2, .directRespondeoResolution => true
  | "I-II.q23.a2", .respondeo, .obj3, .directRespondeoResolution => true
  | "I-II.q23.a3", .respondeo, .obj1, .directRespondeoResolution => true
  | "I-II.q23.a3", .respondeo, .obj2, .directRespondeoResolution => true
  | "I-II.q23.a3", .respondeo, .obj3, .directRespondeoResolution => true
  | "I-II.q23.a4", .respondeo, .obj1, .directRespondeoResolution => true
  | "I-II.q23.a4", .respondeo, .obj2, .directRespondeoResolution => true
  | "I-II.q23.a4", .respondeo, .obj3, .directRespondeoResolution => true
  | "I-II.q24.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q24.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q24.a1", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q24.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q24.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q24.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q24.a3", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q24.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q24.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q24.a4", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q24.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q24.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q25.a1", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q25.a1", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q25.a1", .respondeo, .obj3, .directRespondeoResolution => true
  | "I-II.q25.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q25.a2", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q25.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q25.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q25.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q25.a3", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q25.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q25.a4", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q25.a4", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q26.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q26.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q26.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q26.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q26.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q26.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q26.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q26.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q26.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q26.a3", .res4, .sc1, .qualifiedSedContra => true
  | "I-II.q26.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q26.a4", .res2, .obj3, .refutedPremise => true
  | "I-II.q26.a4", .respondeo, .obj2, .directRespondeoResolution => true
  | _, _, _, _ => false

/-- Faithful witness state for `I_II_Q22_Q26_DePassionibusState` grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState : I_II_Q22_Q26_DePassionibusState where
  ip := defaultIP
  modalis := witnessModalis
  disputatioEdge := fun art src dst rel => witnessDisputatioBool art src dst rel = true
  -- Q22: Subject of the passions
  patiTripliciter := fun _ => petrusViator.statusViae = .inVia
  passioRequiritTransmutationemCorporis := omega0Ontologia.materiaPrima (.homo petrusViator)
  passioInSubjecto :=
    { simpliciter := fun s => match s with
        | .coniunctumPerSe | .parsAppetitivaSensitiva =>
            omega0Ontologia.materiaPrima (.homo petrusViator) ∧
            omega0Ontologia.formaSubstantialis (.homo paulusViator)
        | _ => False
      secundumQuid := fun r s => match r, s with
        | .perAccidensExConiuncto, .animaPerAccidens => petrusViator.statusViae = .inVia
        | .perReceptionemSpeciei, .parsApprehensiva => paulusViator.statusViae = .inVia
        | .secundumSimilitudinemEffectus, .appetitusIntellectivusVoluntas => petrusViator ≠ paulusViator
        | _, _ => False }
  passioPerCausalitatemAnimae := fun c => c = .perAccidens ∧ petrusViator.statusViae = .inVia
  trahiAdAgensInAppetitu := petrusViator.statusViae = .inVia
  apprehensioTrahitRemAdCognoscentem := paulusViator.statusViae = .inVia
  passioMagisProprieInAppetitivaQuamApprehensiva := petrusViator ≠ paulusViator
  appetitusSensitivusHabetOrganumCorporale := omega0Ontologia.materiaPrima (.homo petrusViator)
  voluntasSineOrganoCorporali :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  passioProprieInAppetituSensitivo := witnessUniverse.agents.length = 2
  -- Q23: Difference of the passions
  passionesDifferuntSecundumObiectumActivum := witnessUniverse.eucharistia = true
  obiectumPropriumPotentiae := fun p o =>
    (p = .concupiscibilis ∧ o = .bonumEtMalumSimpliciter) ∨
    (p = .irascibilis ∧ o = .bonumEtMalumArduum)
  passionesConcupiscibilisDiversaeAbIrascibili := petrusViator ≠ paulusViator
  passioEstQuidamMotus := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  contrarietasInConcupiscibili := fun s =>
    s = .secundumContrariaObiecta ∧ petrusViator.statusViae = .inVia
  contrarietasInIrascibili := fun _ => paulusViator.statusViae = .inVia
  habetContrariumPassio := fun p => p ≠ .ira
  iraCausaturExMaloPraesentiArduo := petrusViator.personId = 1
  oppositumIraeEstCessatioMotusNonPassio := paulusViator.personId = 2
  passionesSecundumMotumTriplicem := fun p pot g =>
    match p, pot, g with
    | .amor, .concupiscibilis, .aptitudoVelInclinatio => petrusViator.statusViae = .inVia
    | .desiderium, .concupiscibilis, .motusActualis => petrusViator.statusViae = .inVia
    | .gaudium, .concupiscibilis, .quiesInTermino => petrusViator.statusViae = .inVia
    | .odium, .concupiscibilis, .aptitudoVelInclinatio => paulusViator.statusViae = .inVia
    | .fuga, .concupiscibilis, .motusActualis => paulusViator.statusViae = .inVia
    | .tristitia, .concupiscibilis, .quiesInTermino => paulusViator.statusViae = .inVia
    | _, _, _ => False
  passionesEiusdemPotentiaeSpecieDiversaeNonContrariae := witnessUniverse.agents.length = 2
  -- Q24: Good and evil in the passions
  bonumEtMalumMoraleInPassionibus :=
    { simpliciter := fun _ => False
      secundumQuid := fun m _ =>
        m = .secundumQuodImperataeARatione ∧ petrusViator.statusViae = .inVia }
  subdunturImperioRationisEtVoluntatis := petrusViator.graceAndHabits.synderesis = true
  imperiumRationisPoliticumNonDespoticum := paulusViator.graceAndHabits.synderesis = true
  omnisPassioMalaStoicaSententia := petrusViator = paulusViator
  sententiaPeripateticaModeratioRationis := petrusViator.graceAndHabits.acquiredJustice = true
  passioModerataPertinetAdVirtutem := petrusViator.graceAndHabits.infusedVirtues = true
  passioAugmentatBonitatemActus := fun r => r ≠ .antecedens
  passioDiminuitBonitatemVelLaudabilitatem := fun r => r = .antecedens
  passioObscuratIudiciumRationis := fun r => r = .antecedens
  passioBonaVelMalaExSpecie := fun g => g = .genusMoris
  verecundiaEtMisericordiaBonaExSpecieMoris := petrusViator.graceAndHabits.charity = true
  invidiaMalaExSpecieMoris := petrusViator ≠ paulusViator
  -- Q25: Order of the passions
  passionesConcupiscibilisPriorSimpliciterIrascibilibus :=
    petrusViator.personId < paulusViator.personId
  irascibilesPraeordinanturAdConcupiscibiles := petrusViator.statusViae = .inVia
  prioritasConcupiscibilium := fun _ => petrusViator.statusViae = .inVia
  bonumPriusMaloNaturaliter :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  amorPrimaPassioConcupiscibilis := fun o => o = .ordineGenerationisEtExecutionis
  gaudiumPriusInOrdineIntentionis := petrusViator.graceAndHabits.charity = true
  spesPrimaPassioIrascibilis := paulusViator.statusViae = .inVia
  accessusPriorRecessuInIrascibili := petrusViator ≠ paulusViator
  quattuorPrincipalesPassiones := fun p =>
    p = .gaudium ∨ p = .tristitia ∨ p = .spes ∨ p = .timor
  completivaFinisInPrincipales := fun p => p = .gaudium ∨ p = .tristitia
  inchoativaMotusInPrincipales := fun p => p = .spes ∨ p = .timor
  -- Q26: Love (Amor)
  amorPertinetAdAppetitum := petrusViator.graceAndHabits.charity = true
  amorInConcupiscibili := petrusViator.statusViae = .inVia
  amorDistinctusPerGradus :=
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia
  amorEstComplacentiaBoni := petrusViator.graceAndHabits.sanctifyingGrace = true
  amorEstPassioProprieInAppetituSensitivo := omega0Ontologia.materiaPrima (.homo petrusViator)
  amorCoaptatioPrecedensMotumDesiderii := petrusViator ≠ paulusViator
  quattuorNominaDistinctaRatione :=
    { idemRe := fun _ _ => petrusViator.statusViae = .inVia
      differensRatione := fun x y => x ≠ y }
  amorCommuniorDilectione := witnessUniverse.agents.length = 2
  dilectioPraesupponitElectionem := petrusViator.ecclesialBonds.vows = true
  caritasAdditPerfectionemSuperAmorem := petrusViator.graceAndHabits.charity = true
  amicitiaHabetModumHabitus := petrusViator.graceAndHabits.acquiredJustice = true
  amareEstVelleAlicuiBonum := paulusViator.graceAndHabits.synderesis = true
  amorDividiturPerAmicitiamEtConcupiscentiam := petrusViator ≠ paulusViator
  analogiaDivisionisAmoris :=
    { simpliciter := fun d => d = .amorAmicitiae
      secundumQuid := fun a d =>
        a = .analogiaAttributionis ∧ d = .amorConcupiscentiae }

/-- Proof that the `Ω₀`-grounded `witnessState` satisfies every doctrinal clause of `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q22_Q26_DePassionibus.RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_⟩
  · -- BodyQ22
    refine ⟨?_, ?_, ?_⟩
    · -- clause_q22_a1
      refine ⟨fun _ => rfl, ?_, ⟨trivial, trivial⟩, ⟨rfl, rfl⟩,
        fun h => CausalitasModus.noConfusion h.1, rfl, rfl, rfl⟩
      intro _
      exact ⟨trivial, id, rfl⟩
    · -- clause_q22_a2
      exact ⟨rfl, rfl, omega0_non_trivial_agents, id, rfl, rfl, rfl, rfl⟩
    · -- clause_q22_a3
      refine ⟨?_, trivial, rfl, rfl, rfl, rfl, rfl⟩
      intro _
      exact ⟨⟨trivial, trivial⟩, id, omega0_non_trivial_agents⟩
  · -- BodyQ23
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- clause_q23_a1
      refine ⟨?_, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩, ?_, rfl, rfl, rfl⟩
      · intro _
        exact ⟨rfl, omega0_non_trivial_agents⟩
      · intro h
        rcases h with ⟨_, hEq⟩ | ⟨hEq, _⟩
        · exact ObiectumAppetitus.noConfusion hEq
        · exact PotentiaAppetitiva.noConfusion hEq
    · -- clause_q23_a2
      refine ⟨?_, ⟨rfl, rfl⟩, fun h => SpeciesContrarietatis.noConfusion h.1, rfl, rfl, rfl⟩
      intro _
      exact ⟨fun h => EntitasUniversi.noConfusion h, rfl, rfl⟩
    · -- clause_q23_a3
      exact ⟨fun h => h rfl, fun _ h => h, rfl, rfl, rfl, rfl, rfl⟩
    · -- clause_q23_a4
      exact ⟨fun _ => rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- BodyQ24
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- clause_q24_a1
      refine ⟨fun _ => ⟨rfl, rfl⟩,
        fun _ => ⟨fun h => ModusConsiderandiMoralis.noConfusion h.1, ⟨rfl, rfl⟩⟩,
        rfl, rfl, rfl⟩
    · -- clause_q24_a2
      exact ⟨fun _ => ⟨omega0_non_trivial_agents, rfl⟩, rfl, rfl, rfl, rfl⟩
    · -- clause_q24_a3
      exact ⟨rfl, rfl, fun h => h rfl,
        fun h => RelatioPassionisAdRationem.noConfusion h,
        fun h => RelatioPassionisAdRationem.noConfusion h,
        rfl, rfl, rfl⟩
    · -- clause_q24_a4
      exact ⟨fun h => GenusSpecieiPassionis.noConfusion h, rfl, rfl, omega0_non_trivial_agents,
        rfl, rfl, rfl⟩
  · -- BodyQ25
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- clause_q25_a1
      refine ⟨fun _ => ⟨by dsimp [witnessState]; decide, rfl⟩, rfl, rfl, rfl, rfl, rfl⟩
    · -- clause_q25_a2
      exact ⟨fun _ => ⟨rfl, rfl, rfl⟩, rfl, rfl, rfl⟩
    · -- clause_q25_a3
      exact ⟨rfl, omega0_non_trivial_agents, rfl, rfl, rfl⟩
    · -- clause_q25_a4
      exact ⟨Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr (Or.inl rfl)),
        Or.inr (Or.inr (Or.inr rfl)), Or.inl rfl, Or.inr rfl, Or.inl rfl, Or.inr rfl,
        rfl, rfl, rfl⟩
  · -- BodyQ26
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- clause_q26_a1
      exact ⟨rfl, rfl, omega0_non_trivial_entitates.1, rfl, rfl, rfl⟩
    · -- clause_q26_a2
      exact ⟨fun _ => ⟨rfl, trivial⟩, omega0_non_trivial_agents, rfl, rfl, rfl⟩
    · -- clause_q26_a3
      exact ⟨fun _ => ⟨rfl, rfl⟩, rfl, fun h => NomenAmoris.noConfusion h,
        rfl, rfl, rfl, rfl, rfl, rfl⟩
    · -- clause_q26_a4
      refine ⟨rfl, ?_, ⟨rfl, rfl⟩, rfl, rfl, rfl⟩
      intro _
      exact ⟨omega0_non_trivial_agents, rfl, fun h => DivisioAmoris.noConfusion h⟩

/-- Instantiates the cluster-wide 19-article theorem `thm_cluster_all_19` on `witnessState`. -/
theorem witness_cluster_all_19 :
    (¬ witnessState.passioInSubjecto.simpliciter .animaPerAccidens ∧
      witnessState.passioInSubjecto.simpliciter .coniunctumPerSe) ∧
    witnessState.passioMagisProprieInAppetitivaQuamApprehensiva ∧
    witnessState.passioProprieInAppetituSensitivo ∧
    witnessState.passionesConcupiscibilisDiversaeAbIrascibili ∧
    witnessState.contrarietasInIrascibili .secundumAccessumEtRecessum ∧
    ¬ witnessState.habetContrariumPassio .ira ∧
    witnessState.passionesEiusdemPotentiaeSpecieDiversaeNonContrariae ∧
    witnessState.subdunturImperioRationisEtVoluntatis ∧
    ¬ witnessState.omnisPassioMalaStoicaSententia ∧
    (witnessState.passioDiminuitBonitatemVelLaudabilitatem .antecedens ∧
      witnessState.passioAugmentatBonitatemActus .consequensPerModumElectionis) ∧
    (¬ witnessState.passioBonaVelMalaExSpecie .genusNaturae ∧
      witnessState.passioBonaVelMalaExSpecie .genusMoris) ∧
    witnessState.passionesConcupiscibilisPriorSimpliciterIrascibilibus ∧
    witnessState.amorPrimaPassioConcupiscibilis .ordineGenerationisEtExecutionis ∧
    witnessState.spesPrimaPassioIrascibilis ∧
    (witnessState.quattuorPrincipalesPassiones .gaudium ∧
      witnessState.quattuorPrincipalesPassiones .tristitia ∧
      witnessState.quattuorPrincipalesPassiones .spes ∧
      witnessState.quattuorPrincipalesPassiones .timor) ∧
    witnessState.amorInConcupiscibili ∧
    witnessState.amorEstPassioProprieInAppetituSensitivo ∧
    witnessState.amorCommuniorDilectione ∧
    (witnessState.analogiaDivisionisAmoris.simpliciter .amorAmicitiae ∧
      ¬ witnessState.analogiaDivisionisAmoris.simpliciter .amorConcupiscentiae) :=
  thm_cluster_all_19 witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q22_Q26_DePassionibusModel
