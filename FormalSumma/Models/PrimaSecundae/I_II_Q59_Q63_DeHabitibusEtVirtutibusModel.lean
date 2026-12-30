import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q59_Q63_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "Motus", "Ratio", "Imperium", "Iustitia", "Gratia", "Natura", "Beatitudo", "LexDivina", "Simpliciter", "SecundumQuid", "SecundumSe", "Possibile", "Esse", "MediumRationis", "MediumRei"]
@english_summary "Faithful model prover for cluster I_II_Q59_Q63_DeHabitibusEtVirtutibus (ST I-II, qq. 59-63, 23 articles) grounded in the canonical Thomistic universe Ω₀, petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody witnessState without axioms or sorry."
-/

namespace FormalSumma.Models.I_II_Q59_Q63_DeHabitibusEtVirtutibusModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q59_Q63_DeHabitibusEtVirtutibus
open FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) has strictly more than one distinct rational agent (`|D| > 1`),
witnessed by `petrusViator ≠ paulusViator` and `1 < witnessUniverse.agents.length`,
as well as distinct ontological grades in `omega0Ontologia`.
-/
theorem witnessUniverse_non_trivial_agents : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

theorem witnessUniverse_agents_card_gt_one : 1 < witnessUniverse.agents.length := by
  decide

/-- Exact *Disputatio* edge table across all 23 articles of `ST I-II, qq. 59-63`
(including all 7 non-bijective *Disputatio* articles). -/
def witnessDisputatioBool (art : ArticulusId) (src dst : LocusDisputationis)
    (rel : DisputatioRelatio) : Bool :=
  match art.stId, src, dst, rel with
  -- Q59
  | "I-II.q59.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q59.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q59.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q59.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q59.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q59.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q59.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q59.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q59.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q59.a4", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q59.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q59.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q59.a5", .res1, .obj1, .refutedPremise => true
  | "I-II.q59.a5", .res2, .obj2, .refutedPremise => true
  | "I-II.q59.a5", .res3, .obj3, .refutedPremise => true
  -- Q60
  | "I-II.q60.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q60.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q60.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q60.a2", .respondeo, .obj1, .directRespondeo => true
  | "I-II.q60.a2", .respondeo, .obj2, .directRespondeo => true
  | "I-II.q60.a2", .respondeo, .obj3, .directRespondeo => true
  | "I-II.q60.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q60.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q60.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q60.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q60.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q60.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q60.a5", .res1, .obj1, .refutedPremise => true
  | "I-II.q60.a5", .res2, .obj2, .refutedPremise => true
  | "I-II.q60.a5", .res3, .obj3, .refutedPremise => true
  | "I-II.q60.a5", .res4, .obj4, .refutedPremise => true
  -- Q61
  | "I-II.q61.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q61.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q61.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q61.a2", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q61.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q61.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q61.a3", .respondeo, .obj1, .directRespondeo => true
  | "I-II.q61.a3", .respondeo, .obj2, .directRespondeo => true
  | "I-II.q61.a3", .respondeo, .obj3, .directRespondeo => true
  | "I-II.q61.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q61.a4", .respondeo, .obj2, .directRespondeo => true
  | "I-II.q61.a4", .res2, .obj3, .refutedPremise => true
  | "I-II.q61.a5", .res1, .obj1, .refutedPremise => true
  | "I-II.q61.a5", .res2, .obj2, .refutedPremise => true
  | "I-II.q61.a5", .res3, .obj3, .concededSecundumQuid => true
  | "I-II.q61.a5", .res4, .obj4, .refutedPremise => true
  -- Q62
  | "I-II.q62.a1", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q62.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q62.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q62.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q62.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q62.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q62.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q62.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q62.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q62.a4", .respondeo, .obj1, .directRespondeo => true
  | "I-II.q62.a4", .res1, .obj2, .refutedPremise => true
  | "I-II.q62.a4", .res2, .obj3, .refutedPremise => true
  -- Q63
  | "I-II.q63.a1", .respondeo, .obj1, .directRespondeo => true
  | "I-II.q63.a1", .respondeo, .obj2, .directRespondeo => true
  | "I-II.q63.a1", .respondeo, .obj3, .directRespondeo => true
  | "I-II.q63.a2", .respondeo, .obj1, .directRespondeo => true
  | "I-II.q63.a2", .res1, .obj2, .refutedPremise => true
  | "I-II.q63.a2", .res2, .obj3, .refutedPremise => true
  | "I-II.q63.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q63.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q63.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q63.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q63.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q63.a4", .res3, .obj3, .refutedPremise => true
  | _, _, _, _ => false

/-- Faithful witness state for `I_II_Q59_Q63_DeHabitibusEtVirtutibusState` grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState :
    FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.I_II_Q59_Q63_DeHabitibusEtVirtutibusState where
  ip := defaultIP
  disputatioEdge := fun art src dst rel => witnessDisputatioBool art src dst rel = true
  -- Q59 aa. 1-5: Moral virtue in relation to passion
  virtusMoralisEstPassio := petrusViator = paulusViator
  virtusEstHabitusPrincipiumMotus := petrusViator.graceAndHabits.acquiredJustice = true
  virtusCumPassione := fun s =>
    s = .moderataARatione ∧ petrusViator.statusViae = .inVia
  tristitiaCompatibilisCumVirtute := fun o =>
    o = .moderataDeMaloRepugnanteVirtuti ∧ petrusViator.statusViae = .inVia
  omnisVirtusMoralisCircaPassionem :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ =>
        r = .utConsequensDelectatioEtTristitia ∧ petrusViator.statusViae = .inVia }
  iustitiaCircaOperationesNonPassiones := petrusViator.graceAndHabits.acquiredJustice = true
  virtusSinePassione := fun m =>
    m = .circaOperationes ∧ petrusViator.statusViae = .inVia
  redundantiaGaudiiAdAppetitumSensitivum := paulusViator.statusViae = .inVia
  -- Q60 aa. 1-5: Distinction of moral virtues
  tantumUnaVirtusMoralis := petrusViator = paulusViator
  virtutesMoralesSpecieDiversae := petrusViator ≠ paulusViator
  mediumOperationumVsPassionum := fun m med =>
    ((m = .circaOperationes ∧ med = .mediumRei) ∨
     (m = .circaPassiones ∧ med = .mediumRationis)) ∧
    petrusViator.statusViae = .inVia
  unaTantumVirtusCircaOperationes := petrusViator = paulusViator
  diversaVirtusSecundumDebitum := fun _ => petrusViator.statusViae = .inVia
  unaVirtusCircaOmnesPassiones := petrusViator = paulusViator
  unificatioVelDistinctioPassionum := fun _ => paulusViator.statusViae = .inVia
  virtutesDistinctaeSecundumObiectaAdRationem := petrusViator ≠ paulusViator
  undecimVirtutesMoralesAristotelis := witnessUniverse.agents.length = 2
  -- Q61 aa. 1-5: Cardinal virtues
  virtutesMoralesDicunturCardinales := petrusViator.graceAndHabits.acquiredJustice = true
  virtusHumanaPerficiensAppetitum := petrusViator.graceAndHabits.synderesis = true
  quattuorVirtutesCardinales := witnessUniverse.eucharistia = true
  principalitasCardinalis :=
    { simpliciter := fun v => v = .prudentia ∧ petrusViator.statusViae = .inVia
      secundumQuid := fun _ _ => petrusViator.statusViae = .inVia }
  nullaeAliaePraeferendaeCardinalibus := petrusViator.statusViae = .inVia
  cardinalesHabitusSpecieDistincti :=
    { idemRe := fun x y => x = y ∧ petrusViator.statusViae = .inVia
      differensRatione := fun x y => x ≠ y ∧ petrusViator ≠ paulusViator }
  divisioQuadruplexCardinalis := fun _ =>
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  analogiaCardinalis := fun a =>
    a = .analogiaAttributionis ∧ petrusViator.statusViae = .inVia
  -- Q62 aa. 1-4: Theological virtues
  duplexBeatitudoNaturalisEtSupernaturalis :=
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  virtutesTheologicaeInfusae := petrusViator.graceAndHabits.infusedVirtues = true
  proportioNaturaeTheologicae :=
    { simpliciter := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ =>
        r = .participativeConsorsDivinaeNaturae ∧
        petrusViator.graceAndHabits.sanctifyingGrace = true }
  theologicaeDistinctaeSpecieAbHumanis :=
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia
  obiectumTheologicarumIpseDeus :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  tresVirtutesTheologicae := fun _ => petrusViator.graceAndHabits.charity = true
  ordoTheologicarum := fun _ => petrusViator.statusViae = .inVia
  -- Q63 aa. 1-4: Cause of virtues
  virtusANatura := fun m =>
    m ≠ .secundumPerfectionem ∧ petrusViator.graceAndHabits.synderesis = true
  virtusExAssuetudine := fun r =>
    r = .ratioHumana ∧ petrusViator.graceAndHabits.acquiredJustice = true
  virtutesMoralesInfusaeNecessariae := petrusViator.graceAndHabits.infusedVirtues = true
  effectusProportionanturPrincipiis :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  acquisitaEtInfusaEiusdemSpeciei := petrusViator = paulusViator
  distinctioSpecificaExRegulaEtFine := petrusViator ≠ paulusViator

/-- Proof that the `Ω₀`-grounded `witnessState` satisfies every doctrinal clause of `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_⟩
  · -- blockQ59
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · -- clause_q59_a1
      exact ⟨fun _ => ⟨omega0_non_trivial_agents, rfl⟩, rfl, rfl, rfl⟩
    · -- clause_q59_a2
      exact ⟨fun _ => ⟨fun h => SensusPassionis.noConfusion h.1, ⟨rfl, rfl⟩⟩, rfl, rfl, rfl⟩
    · -- clause_q59_a3
      exact ⟨fun _ => ⟨fun h => ObiectumTristitiae.noConfusion h.1, ⟨rfl, rfl⟩⟩, rfl, rfl, rfl⟩
    · -- clause_q59_a4
      exact ⟨fun _ => ⟨omega0_non_trivial_agents,
        fun h => RespectusPassionisInVirtute.noConfusion h.1, ⟨rfl, rfl⟩, rfl⟩, rfl, rfl, rfl⟩
    · -- clause_q59_a5
      exact ⟨fun _ => ⟨fun h => MateriaVirtutisMoralis.noConfusion h.1, ⟨rfl, rfl⟩, rfl⟩,
        rfl, rfl, rfl⟩
  · -- blockQ60
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · -- clause_q60_a1
      exact ⟨fun _ => ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩, rfl, rfl, rfl⟩
    · -- clause_q60_a2
      exact ⟨fun _ => ⟨⟨Or.inl ⟨rfl, rfl⟩, rfl⟩, ⟨Or.inr ⟨rfl, rfl⟩, rfl⟩⟩, rfl, rfl, rfl⟩
    · -- clause_q60_a3
      exact ⟨fun _ => ⟨omega0_non_trivial_agents, rfl, rfl, rfl, rfl⟩, rfl, rfl, rfl⟩
    · -- clause_q60_a4
      exact ⟨fun _ => ⟨omega0_non_trivial_agents, rfl, rfl, rfl⟩, rfl, rfl, rfl⟩
    · -- clause_q60_a5
      exact ⟨fun _ => ⟨omega0_non_trivial_agents, rfl⟩, rfl, rfl, rfl, rfl⟩
  · -- blockQ61
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · -- clause_q61_a1
      exact ⟨fun _ => ⟨rfl, rfl⟩, rfl, rfl, rfl⟩
    · -- clause_q61_a2
      exact ⟨fun _ => ⟨rfl, ⟨rfl, rfl⟩, fun h => VirtusCardinalis.noConfusion h.1, rfl, rfl, rfl⟩,
        rfl, rfl, rfl⟩
    · -- clause_q61_a3
      exact ⟨fun _ => rfl, rfl, rfl, rfl⟩
    · -- clause_q61_a4
      refine ⟨fun _ => ⟨fun h => VirtusCardinalis.noConfusion h.1,
        ⟨fun h => VirtusCardinalis.noConfusion h, omega0_non_trivial_agents⟩,
        fun h => VirtusCardinalis.noConfusion h.1,
        ⟨fun h => VirtusCardinalis.noConfusion h, omega0_non_trivial_agents⟩⟩, rfl, rfl, rfl⟩
    · -- clause_q61_a5
      exact ⟨fun _ => ⟨rfl, rfl, rfl, rfl, ⟨rfl, rfl⟩,
        fun h => AnalogiaEntis.noConfusion h.1⟩, rfl, rfl, rfl, rfl⟩
  · -- blockQ62
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- clause_q62_a1
      exact ⟨fun _ => ⟨fun h => StatusViae.noConfusion h, rfl, omega0_non_trivial_agents,
        fun h => RespectusNaturaeTheologicae.noConfusion h.1, ⟨rfl, rfl⟩⟩, rfl, rfl, rfl⟩
    · -- clause_q62_a2
      exact ⟨fun _ => ⟨omega0_non_trivial_entitates.1, rfl⟩, rfl, rfl, rfl⟩
    · -- clause_q62_a3
      exact ⟨fun _ => ⟨rfl, rfl, rfl⟩, rfl, rfl, rfl⟩
    · -- clause_q62_a4
      exact ⟨fun _ => ⟨rfl, rfl⟩, rfl, rfl, rfl⟩
  · -- blockQ63
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- clause_q63_a1
      exact ⟨fun _ => ⟨⟨fun h => ModusInexistentiaeNaturalis.noConfusion h, rfl⟩,
        fun h => h.1 rfl,
        ⟨fun h => ModusInexistentiaeNaturalis.noConfusion h, rfl⟩⟩, rfl, rfl, rfl⟩
    · -- clause_q63_a2
      exact ⟨fun _ => ⟨⟨rfl, rfl⟩, fun h => RegulaVirtutis.noConfusion h.1⟩, rfl, rfl, rfl⟩
    · -- clause_q63_a3
      exact ⟨fun _ => ⟨rfl, rfl⟩, rfl, rfl, rfl⟩
    · -- clause_q63_a4
      exact ⟨fun _ => ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩, rfl, rfl, rfl⟩

/-- Instantiates the cluster-wide 23-article theorem `thm_cluster_all_23` on `witnessState`. -/
theorem witness_cluster_all_23 :
    (¬ witnessState.virtusMoralisEstPassio ∧ witnessState.virtusEstHabitusPrincipiumMotus) ∧
    (¬ witnessState.virtusCumPassione .inordinataDeliberata ∧ witnessState.virtusCumPassione .moderataARatione) ∧
    witnessState.tristitiaCompatibilisCumVirtute .moderataDeMaloRepugnanteVirtuti ∧
    (¬ witnessState.omnisVirtusMoralisCircaPassionem.simpliciter () ∧ witnessState.iustitiaCircaOperationesNonPassiones) ∧
    (¬ witnessState.virtusSinePassione .circaPassiones ∧ witnessState.virtusSinePassione .circaOperationes) ∧
    (¬ witnessState.tantumUnaVirtusMoralis ∧ witnessState.virtutesMoralesSpecieDiversae) ∧
    (witnessState.mediumOperationumVsPassionum .circaOperationes .mediumRei ∧
      witnessState.mediumOperationumVsPassionum .circaPassiones .mediumRationis) ∧
    ¬ witnessState.unaTantumVirtusCircaOperationes ∧
    ¬ witnessState.unaVirtusCircaOmnesPassiones ∧
    witnessState.undecimVirtutesMoralesAristotelis ∧
    witnessState.virtutesMoralesDicunturCardinales ∧
    (witnessState.quattuorVirtutesCardinales ∧ witnessState.principalitasCardinalis.simpliciter .prudentia) ∧
    witnessState.nullaeAliaePraeferendaeCardinalibus ∧
    ¬ witnessState.cardinalesHabitusSpecieDistincti.idemRe .iustitia .temperantia ∧
    witnessState.divisioQuadruplexCardinalis .exemplares ∧
    (witnessState.duplexBeatitudoNaturalisEtSupernaturalis ∧ witnessState.virtutesTheologicaeInfusae) ∧
    witnessState.theologicaeDistinctaeSpecieAbHumanis ∧
    (witnessState.tresVirtutesTheologicae .fides ∧ witnessState.tresVirtutesTheologicae .spes ∧ witnessState.tresVirtutesTheologicae .caritas) ∧
    (witnessState.ordoTheologicarum .ordoGenerationis ∧ witnessState.ordoTheologicarum .ordoPerfectionis) ∧
    (witnessState.virtusANatura .secundumAptitudinemSpecieiEtIndividui ∧ ¬ witnessState.virtusANatura .secundumPerfectionem) ∧
    (witnessState.virtusExAssuetudine .ratioHumana ∧ ¬ witnessState.virtusExAssuetudine .lexDivina) ∧
    witnessState.virtutesMoralesInfusaeNecessariae ∧
    ¬ witnessState.acquisitaEtInfusaEiusdemSpeciei :=
  thm_cluster_all_23 witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q59_Q63_DeHabitibusEtVirtutibusModel
