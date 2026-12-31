import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q19_Q21_DeActibusHumanis

/-!
@provenance st_id="I-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Ratio", "Conscientia", "Intentio", "Lex", "LexAeterna", "BonumCommune", "Iustitia", "Motus", "Virtus", "Persona", "Esse", "Accidens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "SecundumSe", "IdemRe", "DifferensRatione"]
@english_summary "Canonical non-trivial Ω₀ model witness for cluster I_II_Q19_Q21_DeActibusHumanis (ST I-II, qq. 19-21), instantiating I_II_Q19_Q21_DeActibusHumanisState over Ω₀, omega0Ontologia, petrusViator, and paulusViator, and proving RespondeoBody witnessState cleanly with zero unproven placeholders."
-/

namespace FormalSumma.Models.I_II_Q19_Q21_DeActibusHumanisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q19_Q21_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q19_Q21_DeActibusHumanis

/-! ## Canonical Ω₀ Universe Anchor -/

/-- Canonical Thomistic universe witness anchored to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional unification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-! ## Canonical Ω₀ Disputatio Graph & Grounding Definitions -/

/--
Exact many-to-many *Disputatio* edge graph across all 20 articles of
`ST I-II, qq. 19-21` (non-vacuous: unlisted edges evaluate to `False`).
-/
def disputatioEdgeOmega0 (art : ArticulusId) (src tgt : LocusDisputationis)
    (rel : DisputatioRelatio) : Prop :=
  match art.stId, src, tgt, rel with
  -- I-II.q19.a1
  | "I-II.q19.a1", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q19.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q19.a1", .res3, .obj3, .distinguishedSecundumQuid => True
  -- I-II.q19.a2
  | "I-II.q19.a2", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q19.a2", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q19.a2", .res3, .obj3, .refutedPremise            => True
  -- I-II.q19.a3
  | "I-II.q19.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q19.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q19.a3", .res3, .obj3, .distinguishedSecundumQuid => True
  -- I-II.q19.a4..a8
  | "I-II.q19.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q19.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q19.a4", .res3, .obj3, .refutedPremise            => True
  | "I-II.q19.a5", .res1, .obj1, .refutedPremise            => True
  | "I-II.q19.a5", .res2, .obj2, .refutedPremise            => True
  | "I-II.q19.a5", .res3, .obj3, .refutedPremise            => True
  | "I-II.q19.a6", .res1, .obj1, .refutedPremise            => True
  | "I-II.q19.a6", .res2, .obj2, .refutedPremise            => True
  | "I-II.q19.a6", .res3, .obj3, .refutedPremise            => True
  | "I-II.q19.a7", .res1, .obj1, .refutedPremise            => True
  | "I-II.q19.a7", .res2, .obj2, .refutedPremise            => True
  | "I-II.q19.a7", .res3, .obj3, .refutedPremise            => True
  | "I-II.q19.a8", .res1, .obj1, .refutedPremise            => True
  | "I-II.q19.a8", .res2, .obj2, .refutedPremise            => True
  | "I-II.q19.a8", .res3, .obj3, .refutedPremise            => True
  -- I-II.q19.a9 (non-bijective Disputatio)
  | "I-II.q19.a9", .res1,      .obj1, .refutedPremise       => True
  | "I-II.q19.a9", .respondeo, .obj2, .directRespondeo      => True
  | "I-II.q19.a9", .respondeo, .obj3, .directRespondeo      => True
  -- I-II.q19.a10 (non-bijective Disputatio)
  | "I-II.q19.a10", .res1,      .obj1, .refutedPremise     => True
  | "I-II.q19.a10", .res2,      .obj2, .refutedPremise     => True
  | "I-II.q19.a10", .respondeo, .obj3, .directRespondeo    => True
  | "I-II.q19.a10", .res3,      .sc1,  .qualifiedSedContra => True
  | "I-II.q19.a10", .res4,      .sc2,  .qualifiedSedContra => True
  | "I-II.q19.a10", .res5,      .sc3,  .qualifiedSedContra => True
  -- I-II.q20.a1..a3
  | "I-II.q20.a1", .res1, .obj1, .refutedPremise            => True
  | "I-II.q20.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q20.a1", .res3, .obj3, .refutedPremise            => True
  | "I-II.q20.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q20.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q20.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q20.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q20.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q20.a3", .res3, .obj3, .refutedPremise            => True
  -- I-II.q20.a4 (non-bijective Disputatio)
  | "I-II.q20.a4", .res1,      .obj1, .refutedPremise       => True
  | "I-II.q20.a4", .res2,      .obj2, .refutedPremise       => True
  | "I-II.q20.a4", .respondeo, .obj3, .directRespondeo      => True
  -- I-II.q20.a5
  | "I-II.q20.a5", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q20.a5", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q20.a5", .res3, .obj3, .distinguishedSecundumQuid => True
  | "I-II.q20.a5", .res4, .obj4, .refutedPremise            => True
  -- I-II.q20.a6
  | "I-II.q20.a6", .res1, .obj1, .refutedPremise            => True
  | "I-II.q20.a6", .res2, .obj2, .refutedPremise            => True
  | "I-II.q20.a6", .res3, .obj3, .refutedPremise            => True
  -- I-II.q21.a1
  | "I-II.q21.a1", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q21.a1", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q21.a1", .res3, .obj3, .distinguishedSecundumQuid => True
  -- I-II.q21.a2
  | "I-II.q21.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q21.a2", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q21.a2", .res3, .obj3, .refutedPremise            => True
  -- I-II.q21.a3
  | "I-II.q21.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q21.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q21.a3", .res3, .obj3, .refutedPremise            => True
  -- I-II.q21.a4 (non-bijective Disputatio)
  | "I-II.q21.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q21.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q21.a4", .res3, .obj1, .refutedPremise            => True
  | "I-II.q21.a4", .res3, .obj2, .refutedPremise            => True
  | "I-II.q21.a4", .res3, .obj3, .refutedPremise            => True
  | _, _, _, _ => False

/--
Adjudicated `I_II_Q19_Q21_DeActibusHumanisState` instantiated directly over `Ω₀`,
`omega0Ontologia`, `petrusViator` (with sanctifying grace, charity, and acquired justice),
and `paulusViator` (distinct viator grounding alterity and habitual asymmetry).
-/
def witnessState :
    FormalSumma.Adjudicated.I_II_Q19_Q21_DeActibusHumanis.I_II_Q19_Q21_DeActibusHumanisState where
  ip := defaultIP
  disputatioEdge := disputatioEdgeOmega0
  subiacetOrdiniMorali := fun g =>
    g = .actusHumanus ∧
    ∀ a ∈ witnessUniverse.agents,
      omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis
  -- Q19 aa. 1-4: Object, circumstances, reason, and eternal law
  bonitasMalitiaDifferentiaEssentialisVoluntatis :=
    ∀ a ∈ witnessUniverse.agents,
      omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis
  bonitasVoluntatisExObiecto :=
    petrusViator ∈ witnessUniverse.agents ∧ petrusViator.graceAndHabits.synderesis = true
  bonitasExSoloObiecto :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ => r = .exObiectoEssentialiter }
  bonitasExCircumstantiisAccidentaliter :=
    paulusViator ∈ witnessUniverse.agents ∧
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  obiectumVoluntatisProponiturARatione :=
    ∀ a ∈ witnessUniverse.agents, a.graceAndHabits.synderesis = true
  bonitasVoluntatisDependetExRatione :=
    ∀ a ∈ witnessUniverse.agents, a.graceAndHabits.synderesis = true
  ratioHumanaRegulaturALegeAeterna :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    ∀ a ∈ witnessUniverse.agents, a.graceAndHabits.synderesis = true
  bonitasVoluntatisDependetPlusExLegeAeterna :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  -- Q19 aa. 5-6: Erring reason / conscience
  conscientiaEstDictamenRationis :=
    petrusViator.graceAndHabits.synderesis = true ∧
    paulusViator.graceAndHabits.synderesis = true
  voluntasContraRationemErrantemEstMala :=
    ∀ a ∈ witnessUniverse.agents, a.graceAndHabits.synderesis = true
  bonumExIntegraCausaMalumExQuocumqueDefectu :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus ∧
    petrusViator ≠ paulusViator
  concordiaCumRationeErranteExcusat := fun g =>
    g = .ignorantiaInvincibilisCircumstantiae
  -- Q19 aa. 7-10: Intention, degree, and conformity to Divine will
  bonitasMediorumDependetExIntentioneFinis :=
    ∃ a ∈ witnessUniverse.agents, a.statusViae = .inVia
  intentioBonaExcusatMediumIntrinseceMalum :=
    petrusViator = paulusViator
  quantitasBonitatisSequensIntentionem :=
    petrusViator.graceAndHabits.charity = true
  intensioActusPotestSuperaddere :=
    petrusViator.graceAndHabits.acquiredJustice = true
  bonitasVoluntatisConformitasAdDivinam :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  conformitasVoluntatiDivinae := fun m =>
    m = .formaliterInRationeVolendi
  -- Q20 aa. 1-6: Goodness and malice of external human acts
  bonitasActusExterioris := fun _ =>
    ∀ a ∈ witnessUniverse.agents,
      omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis
  bonitasExFinePerPriusInVoluntate :=
    petrusViator.graceAndHabits.infusedVirtues = true
  totaBonitasExteriorisExVoluntateSimpliciter :=
    petrusViator = paulusViator
  bonitasExteriorisExFineTotaliterExVoluntate :=
    ∀ a ∈ witnessUniverse.agents, a.statusViae = .inVia
  distinctioActusInteriorisEtExterioris :=
    { idemRe          := fun p1 p2 => (p1 = .actusInterior ∧ p2 = .actusExterior) ∨ p1 = p2
      differensRatione := fun p1 p2 => p1 ≠ p2 }
  eademBonitasInteriorisEtExterioris := fun m =>
    m = .bonitasExFineTantum
  bonitasExteriorisOrdinataAdIntentionem :=
    ∀ a ∈ witnessUniverse.agents,
      omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis
  actusExteriorAdditExFinePerSe :=
    petrusViator = paulusViator
  actusExteriorAdditPerfectionemExMateria :=
    omega0Ontologia.materiaPrima (.homo petrusViator)
  eventusSequensAdditBonitatemVelMalitiam := fun m =>
    m = .praecogitatusVelPerSe
  idemActusMoralisSimulBonusEtMalus :=
    petrusViator = paulusViator
  unusMotusNaturalisPluresActusMorales :=
    petrusViator ≠ paulusViator
  -- Q21 aa. 1-4: Rectitude/sin, praise/blame, merit/demerit
  malumLatiusQuamPeccatum :=
    omega0Ontologia.habetPotentiamPass .panisSubstantia
  actusHumanusBonusRectusMalusPeccatum :=
    ∀ a ∈ witnessUniverse.agents,
      omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis
  peccatumLatiusQuamCulpa :=
    ∃ a ∈ witnessUniverse.agents, a.statusViae = .inVia
  actusHumanusLaudabilisVelCulpabilis :=
    ∀ a ∈ witnessUniverse.agents, a.statusViae = .inVia
  relatioMeritiEtIustitiae :=
    { ipsaResIusta := fun _ => petrusViator.graceAndHabits.acquiredJustice = true
      ratioIuris   := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      species      := fun _ => .iusNaturale
      estAlteritas := fun _ => petrusViator ≠ paulusViator }
  actusHumanusHabetMeritumVelDemeritum :=
    petrusViator ≠ paulusViator ∧ petrusViator.graceAndHabits.acquiredJustice = true
  actusHumanusMeritoriusApudDeum :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    petrusViator.graceAndHabits.sanctifyingGrace = true

/-! ## `@non_trivial_witness`: Domain Cardinality `|D| > 1` and Asymmetry -/

/--
@non_trivial_witness
Proves that the carrier domain `witnessUniverse` (`Ω₀`) contains strictly more than
one rational agent (`petrusViator ≠ paulusViator`, `|witnessUniverse.agents| = 2 > 1`),
distinct ontological grades (`deusActusPurus ≠ homo petrusViator`), and distinct moral
habit ledgers grounding alterity (`ST I-II, q. 21, a. 3`).
-/
theorem witness_agents_distinct : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

theorem witness_domain_card_gt_one :
    ∃ a b : RationalAgentState,
      a ∈ witnessUniverse.agents ∧ b ∈ witnessUniverse.agents ∧ a ≠ b :=
  ⟨petrusViator, paulusViator, by decide, by decide, omega0_non_trivial_agents⟩

theorem witness_entities_distinct :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator := by
  decide

theorem witness_habit_asymmetry :
    petrusViator.graceAndHabits.charity = true ∧
    paulusViator.graceAndHabits.charity = false := by
  decide

/-! ## Helper Lemmas over `Ω₀` -/

private theorem omega0_all_rational_gradus :
    ∀ a ∈ witnessUniverse.agents,
      omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis := by
  intro _ _
  rfl

private theorem omega0_all_synderesis :
    ∀ a ∈ witnessUniverse.agents, a.graceAndHabits.synderesis = true := by
  intro a ha
  simp [witnessUniverse, Ω₀] at ha
  rcases ha with rfl | rfl <;> rfl

private theorem omega0_exists_inVia :
    ∃ a ∈ witnessUniverse.agents, a.statusViae = .inVia :=
  ⟨petrusViator, by decide, rfl⟩

private theorem omega0_all_inVia :
    ∀ a ∈ witnessUniverse.agents, a.statusViae = .inVia := by
  intro a ha
  simp [witnessUniverse, Ω₀] at ha
  rcases ha with rfl | rfl <;> rfl

private theorem omega0_petrus_mem : petrusViator ∈ witnessUniverse.agents := by
  decide

private theorem omega0_paulus_mem : paulusViator ∈ witnessUniverse.agents := by
  decide

private theorem omega0_paulus_passive_potency :
    omega0Ontologia.habetPotentiamPass (.homo paulusViator) := by
  intro h
  cases h

private theorem omega0_panis_passive_potency :
    omega0Ontologia.habetPotentiamPass .panisSubstantia := by
  intro h
  cases h

/-! ## Main Satisfaction Theorem: `RespondeoBody witnessState` -/

/--
@provenance st_id="I-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "Conscientia", "Intentio", "LexAeterna", "Iustitia", "BonumCommune"]
@english_summary "Proves that the canonical Ω₀-grounded state `witnessState` satisfies the entire 20-article `RespondeoBody` conjunction of cluster `I_II_Q19_Q21_DeActibusHumanis`."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q19_Q21_DeActibusHumanis.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- clause_q19_a1
  · exact ⟨fun _ => ⟨omega0_all_rational_gradus, ⟨omega0_petrus_mem, rfl⟩⟩,
      trivial, trivial, trivial⟩
  -- clause_q19_a2
  · exact ⟨fun _ => ⟨id, rfl, (fun h => by cases h),
      ⟨omega0_paulus_mem, omega0_paulus_passive_potency⟩⟩,
      trivial, trivial, trivial⟩
  -- clause_q19_a3
  · exact ⟨fun _ => ⟨omega0_all_synderesis, omega0_all_synderesis⟩,
      trivial, trivial, trivial⟩
  -- clause_q19_a4
  · exact ⟨fun _ => ⟨⟨rfl, omega0_all_synderesis⟩, rfl⟩,
      ⟨trivial, trivial, trivial⟩⟩
  -- clause_q19_a5
  · exact ⟨fun _ => ⟨⟨rfl, rfl⟩, omega0_all_synderesis⟩,
      ⟨trivial, trivial, trivial⟩⟩
  -- clause_q19_a6
  · exact ⟨fun _ => ⟨⟨rfl, omega0_non_trivial_agents⟩, rfl, (fun h => by cases h)⟩,
      ⟨trivial, trivial, trivial⟩⟩
  -- clause_q19_a7
  · exact ⟨fun _ => ⟨omega0_exists_inVia, omega0_non_trivial_agents⟩,
      ⟨trivial, trivial, trivial⟩⟩
  -- clause_q19_a8
  · exact ⟨fun _ => ⟨rfl, rfl⟩,
      ⟨trivial, trivial, trivial⟩⟩
  -- clause_q19_a9
  · exact ⟨fun _ => rfl, trivial, trivial, trivial,
      (fun r _ h => by cases r <;> cases h),
      (fun r _ h => by cases r <;> cases h)⟩
  -- clause_q19_a10
  · exact ⟨fun _ => ⟨rfl, (fun h => by cases h)⟩,
      trivial, trivial, trivial, trivial, trivial, trivial,
      (fun r _ h => by cases r <;> cases h)⟩
  -- clause_q20_a1
  · exact ⟨fun _ => ⟨omega0_all_rational_gradus, omega0_all_rational_gradus, rfl⟩,
      ⟨trivial, trivial, trivial⟩⟩
  -- clause_q20_a2
  · exact ⟨fun _ => ⟨omega0_non_trivial_agents, omega0_all_inVia⟩,
      ⟨trivial, trivial, trivial⟩⟩
  -- clause_q20_a3
  · exact ⟨fun _ => ⟨Or.inl ⟨rfl, rfl⟩, (fun h => by cases h),
      rfl, (fun h => by cases h), omega0_all_rational_gradus⟩,
      ⟨trivial, trivial, trivial⟩⟩
  -- clause_q20_a4
  · exact ⟨fun _ => ⟨omega0_non_trivial_agents, trivial⟩,
      trivial, trivial, trivial,
      (fun r _ h => by cases r <;> cases h)⟩
  -- clause_q20_a5
  · exact ⟨fun _ => ⟨rfl, (fun h => by cases h)⟩,
      trivial, trivial, trivial, trivial⟩
  -- clause_q20_a6
  · exact ⟨fun _ => ⟨omega0_non_trivial_agents, omega0_non_trivial_agents⟩,
      ⟨trivial, trivial, trivial⟩⟩
  -- clause_q21_a1
  · exact ⟨fun _ => ⟨⟨rfl, omega0_all_rational_gradus⟩, (fun h => by cases h.1),
      omega0_panis_passive_potency, omega0_all_rational_gradus⟩,
      trivial, trivial, trivial⟩
  -- clause_q21_a2
  · exact ⟨fun _ => ⟨omega0_exists_inVia, omega0_all_inVia⟩,
      trivial, trivial, trivial⟩
  -- clause_q21_a3
  · exact ⟨fun _ => ⟨rfl, omega0_non_trivial_agents, ⟨omega0_non_trivial_agents, rfl⟩⟩,
      ⟨trivial, trivial, trivial⟩⟩
  -- clause_q21_a4
  · exact ⟨fun _ => ⟨rfl, rfl⟩,
      trivial, trivial, trivial, trivial, trivial⟩

/-- Aggregate certificate invoking `thm_cluster_all_20` over `witnessState`. -/
theorem witness_satisfies_all_20 :
    witnessState.bonitasVoluntatisExObiecto ∧
    (¬ witnessState.bonitasExSoloObiecto.simpliciter () ∧
      witnessState.bonitasExSoloObiecto.secundumQuid .exObiectoEssentialiter ()) ∧
    witnessState.bonitasVoluntatisDependetExRatione ∧
    witnessState.bonitasVoluntatisDependetPlusExLegeAeterna ∧
    witnessState.voluntasContraRationemErrantemEstMala ∧
    (witnessState.concordiaCumRationeErranteExcusat .ignorantiaInvincibilisCircumstantiae ∧
      ¬ witnessState.concordiaCumRationeErranteExcusat .ignorantiaVoluntariaVelIuris) ∧
    (witnessState.bonitasMediorumDependetExIntentioneFinis ∧
      ¬ witnessState.intentioBonaExcusatMediumIntrinseceMalum) ∧
    witnessState.quantitasBonitatisSequensIntentionem ∧
    witnessState.bonitasVoluntatisConformitasAdDivinam ∧
    (witnessState.conformitasVoluntatiDivinae .formaliterInRationeVolendi ∧
      ¬ witnessState.conformitasVoluntatiDivinae .materialiterInOmniVolito) ∧
    witnessState.bonitasExFinePerPriusInVoluntate ∧
    (¬ witnessState.totaBonitasExteriorisExVoluntateSimpliciter ∧
      witnessState.bonitasExteriorisExFineTotaliterExVoluntate) ∧
    (witnessState.distinctioActusInteriorisEtExterioris.idemRe .actusInterior .actusExterior ∧
      witnessState.distinctioActusInteriorisEtExterioris.differensRatione .actusInterior .actusExterior ∧
      witnessState.eademBonitasInteriorisEtExterioris .bonitasExFineTantum ∧
      ¬ witnessState.eademBonitasInteriorisEtExterioris .bonitasExMateriaEtCircumstantiis ∧
      witnessState.bonitasExteriorisOrdinataAdIntentionem) ∧
    (¬ witnessState.actusExteriorAdditExFinePerSe ∧
      witnessState.actusExteriorAdditPerfectionemExMateria) ∧
    (witnessState.eventusSequensAdditBonitatemVelMalitiam .praecogitatusVelPerSe ∧
      ¬ witnessState.eventusSequensAdditBonitatemVelMalitiam .nonPraecogitatusEtPerAccidens) ∧
    (¬ witnessState.idemActusMoralisSimulBonusEtMalus ∧
      witnessState.unusMotusNaturalisPluresActusMorales) ∧
    (witnessState.subiacetOrdiniMorali .actusHumanus ∧
      ¬ witnessState.subiacetOrdiniMorali .actusHominis ∧
      witnessState.actusHumanusBonusRectusMalusPeccatum) ∧
    witnessState.actusHumanusLaudabilisVelCulpabilis ∧
    witnessState.actusHumanusHabetMeritumVelDemeritum ∧
    witnessState.actusHumanusMeritoriusApudDeum :=
  thm_cluster_all_20 witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q19_Q21_DeActibusHumanisModel
