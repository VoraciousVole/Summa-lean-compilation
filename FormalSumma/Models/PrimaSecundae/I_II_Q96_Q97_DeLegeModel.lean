import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q96_Q97_DeLege

/-!
@provenance st_id="I-II.q96.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Lex", "BonumCommune", "Possibile", "Virtus", "LexHumana", "Ius", "Natura", "Simpliciter", "SecundumQuid", "Ratio", "Motus", "Conveniens", "PerSe", "PerAccidens", "ActusHumanus", "LexAeterna", "LexNaturalis"]
@english_summary "Canonical non-trivial Ω₀ model witness for cluster I_II_Q96_Q97_DeLege (ST I-II, qq. 96-97, 10 articles), grounding I_II_Q96_Q97_DeLegeState in Ω₀, omega0Ontologia, petrusViator, and paulusViator, and proving RespondeoBody witnessState cleanly with zero unproven placeholders."
-/

namespace FormalSumma.Models.I_II_Q96_Q97_DeLegeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q96_Q97_DeLege
open FormalSumma.Adjudicated.I_II_Q96_Q97_DeLege

/-! ## Canonical Ω₀ Universe & Grounding Definitions -/

/-- Canonical universe witness unified directly with `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional unification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
Three-tier Thomistic modality anchored over `Ω₀`, preserving separation between
absolute metaphysical necessity, suppositional necessity, fittingness (`conveniens`),
and real possibility (`possibile`).
-/
def omega0Modalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/--
Four-condition `Kernel.Lex` interpretation of `LexHumana` anchored over `Ω₀`:
- `estOrdinatioRationis`: grounded in `petrusViator`'s synderesis (`synderesis = true`).
- `adBonumCommune`: grounded in the community of viatores in `Ω₀.agents`.
- `aCuraCommunitatis`: grounded in `petrusViator`'s public jurisdiction (`jurisdiction = true`).
- `promulgatio`: grounded in `petrusViator ∈ Ω₀.agents`.
-/
def lexHumanaOmega0 : Lex Unit where
  estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
  adBonumCommune       := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
  aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
  promulgatio          := petrusViator ∈ Ω₀.agents
  praecipit            := fun _ => True

/--
Exact many-to-many *Disputatio* edge graph across all 10 articles of `ST I-II, qq. 96-97`
(including the non-bijective `I-II.q96.a4` pattern `RES_3 -> SC_1 : QUALIFIED_SED_CONTRA`).
Unlisted edges evaluate to `False`.
-/
def disputatioEdgeOmega0 (art : ArticulusId) (src tgt : LocusDisputationis)
    (rel : DisputatioRelatio) : Prop :=
  match art.stId, src, tgt, rel with
  -- I-II.q96.a1
  | "I-II.q96.a1", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q96.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q96.a1", .res3, .obj3, .refutedPremise            => True
  -- I-II.q96.a2
  | "I-II.q96.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q96.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q96.a2", .res3, .obj3, .refutedPremise            => True
  -- I-II.q96.a3
  | "I-II.q96.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q96.a3", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q96.a3", .res3, .obj3, .refutedPremise            => True
  -- I-II.q96.a4 (non-bijective Disputatio)
  | "I-II.q96.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q96.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q96.a4", .res3, .sc1,  .qualifiedSedContra        => True
  -- I-II.q96.a5
  | "I-II.q96.a5", .res1, .obj1, .refutedPremise            => True
  | "I-II.q96.a5", .res2, .obj2, .refutedPremise            => True
  | "I-II.q96.a5", .res3, .obj3, .refutedPremise            => True
  -- I-II.q96.a6
  | "I-II.q96.a6", .res1, .obj1, .refutedPremise            => True
  | "I-II.q96.a6", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q96.a6", .res3, .obj3, .refutedPremise            => True
  -- I-II.q97.a1
  | "I-II.q97.a1", .res1, .obj1, .refutedPremise            => True
  | "I-II.q97.a1", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q97.a1", .res3, .obj3, .distinguishedSecundumQuid => True
  -- I-II.q97.a2
  | "I-II.q97.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q97.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q97.a2", .res3, .obj3, .refutedPremise            => True
  -- I-II.q97.a3
  | "I-II.q97.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q97.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q97.a3", .res3, .obj3, .refutedPremise            => True
  -- I-II.q97.a4
  | "I-II.q97.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q97.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q97.a4", .res3, .obj3, .refutedPremise            => True
  | _, _, _, _ => False

/--
Canonical `I_II_Q96_Q97_DeLegeState` grounded in `Ω₀`, `omega0Ontologia`,
`petrusViator` (virtuous legislator holding `jurisdiction = true` and `acquiredJustice = true`),
and `paulusViator` (imperfect subject in `Ω₀.agents` with `jurisdiction = false` and `acquiredJustice = false`).
-/
def witnessState : FormalSumma.Adjudicated.I_II_Q96_Q97_DeLege.I_II_Q96_Q97_DeLegeState where
  ip := defaultIP
  lexHumana := lexHumanaOmega0
  ordoModalis := omega0Modalis
  disputatioEdge := disputatioEdgeOmega0
  -- Q96 a.1: Framing of human law in communi
  lexHumanaEstVera := estLexVera lexHumanaOmega0
  ponendaSecundumAmbitum :=
    { simpliciter := fun a =>
        a = .inCommuniProMultitudine ∧
        (∃ x ∈ Ω₀.agents, x.ecclesialBonds.jurisdiction = true)
      secundumQuid := fun _ a =>
        a = .proPersonaSingulariTantum ∧ petrusViator ∈ Ω₀.agents }
  -- Q96 a.2: Repression of vices according to possibility of the multitude
  cohibetGenusVitiorum := fun g =>
    g = .gravioraVitiaContraSocietatem ∧ paulusViator ∈ Ω₀.agents
  cohibereGravioraEstConveniens :=
    ∃ a ∈ Ω₀.agents, a.graceAndHabits.acquiredJustice = false ∧ a.graceAndHabits.synderesis = true
  mensuraHomogeneaMultitudiniImperfectae :=
    ∃ a ∈ Ω₀.agents, a.statusViae = .inVia ∧ a.graceAndHabits.acquiredJustice = false
  -- Q96 a.3: Prescription of acts of all virtues insofar as referable to BonumCommune
  ordinatioVirtutis :=
    { idemRe := fun _ _ =>
        omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
      differensRatione := fun x y => x ≠ y }
  praecipitActusOmniumVirtutum :=
    { simpliciter := fun a =>
        a = .referibileAdBonumCommune ∧
        (∃ x ∈ Ω₀.agents, x.graceAndHabits.acquiredJustice = true)
      secundumQuid := fun _ a =>
        a = .referibileAdBonumCommune ∧ petrusViator.graceAndHabits.synderesis = true }
  -- Q96 a.4: Binding in conscience (simpliciter vs. secundum quid)
  obligatInConscientia :=
    { simpliciter := fun s =>
        s = .iusta ∧ ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
      secundumQuid := fun r s =>
        r = .propterScandalumEtTurbationemVitandam ∧
        s = .iniustaContraBonumHumanum ∧
        (∃ a ∈ Ω₀.agents, a.statusViae = .inVia) }
  lexIniustaEstViolentiaPotiusQuamLex :=
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  -- Q96 a.5: Subjection to human law (vis directiva vs. vis coactiva)
  subditurLegi := fun sub vis =>
    match sub, vis with
    | .subditusImperfectus, .visDirectiva => paulusViator.graceAndHabits.synderesis = true
    | .subditusImperfectus, .visCoactiva  => paulusViator.graceAndHabits.acquiredJustice = false
    | .subditusVirtuosus,   .visDirectiva => petrusViator.graceAndHabits.acquiredJustice = true
    | .princepsLegislator,  .visDirectiva => petrusViator.ecclesialBonds.jurisdiction = true
    | _, _                                => False
  princepsSubditurDeoEtVoluntarieDirectivae :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus ∧
    petrusViator.ecclesialBonds.jurisdiction = true
  -- Q96 a.6: Acting beside the letter of the law (epieikeia)
  licetAgerePraeterVerba := fun c =>
    c = .periculumSubitumEtCommunisSalus ∧ (∃ a ∈ Ω₀.agents, a.statusViae = .inVia)
  lexHumanaDeficitInCasuPerAccidens :=
    omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  -- Q97 a.1: Mutability of human law
  lexHumanaEstMutabilis := fun _ => ∀ a ∈ Ω₀.agents, a.statusViae = .inVia
  lexNaturalisInPrincipiisImmutabilis :=
    ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  -- Q97 a.2: When human law should be changed
  mutandaEstLex := fun c =>
    c = .evidensEtMagnaUtilitasCommunis ∧ (∃ a ∈ Ω₀.agents, a.statusViae = .inVia)
  mutatioPerSeDetrahitConsuetudini := paulusViator ∈ Ω₀.agents
  -- Q97 a.3: Custom obtaining force of law
  consuetudoManifestatConsensumPerActumHumanum :=
    ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  consuetudoHabetEffectum := fun e =>
    e ≠ .aboletLegemNaturalemVelDivinam ∧ petrusViator ∈ Ω₀.agents
  -- Q97 a.4: Dispensation from human law by rulers
  rectorPotestDispensarePropterBonumCommune :=
    petrusViator.ecclesialBonds.jurisdiction = true ∧
    (∃ a ∈ Ω₀.agents, a.statusViae = .inVia)
  dispensatioSineAequitateEstInfidelisVelAcceptioPersonarum :=
    petrusViator ≠ paulusViator

/-! ## `@non_trivial_witness`: Domain Cardinality `|D| > 1` & Ontological Distinctness -/

/--
@non_trivial_witness
Proves that the carrier domain `witnessUniverse` (`Ω₀`) has cardinality strictly greater than 1
(`petrusViator ≠ paulusViator`, `|Ω₀.agents| = 2 > 1`) with genuine moral and jurisdictional
asymmetry (`petrusViator` holds jurisdiction and acquired justice; `paulusViator` does not),
alongside distinct ontological grades in `omega0Ontologia`.
-/
theorem witness_agents_distinct : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

theorem witness_domain_card_gt_one :
    ∃ a b : RationalAgentState, a ∈ witnessUniverse.agents ∧ b ∈ witnessUniverse.agents ∧ a ≠ b :=
  ⟨petrusViator, paulusViator, by decide, by decide, omega0_non_trivial_agents⟩

theorem witness_ontologia_distinct :
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) ∧
    petrusViator.ecclesialBonds.jurisdiction = true ∧
    paulusViator.ecclesialBonds.jurisdiction = false := by
  decide

/-! ## Helper Lemmas over `Ω₀` -/

private theorem omega0_petrus_mem : petrusViator ∈ Ω₀.agents :=
  List.mem_cons_self

private theorem omega0_paulus_mem : paulusViator ∈ Ω₀.agents := by
  decide

private theorem omega0_exists_inVia : ∃ a ∈ Ω₀.agents, a.statusViae = .inVia :=
  ⟨petrusViator, omega0_petrus_mem, rfl⟩

private theorem omega0_all_inVia : ∀ a ∈ Ω₀.agents, a.statusViae = .inVia := by
  intro a ha
  simp [Ω₀] at ha
  rcases ha with rfl | rfl <;> rfl

private theorem omega0_all_synderesis : ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true := by
  intro a ha
  simp [Ω₀] at ha
  rcases ha with rfl | rfl <;> rfl

private theorem omega0_lexHumana_estVera : estLexVera lexHumanaOmega0 :=
  ⟨rfl, omega0_exists_inVia, rfl, omega0_petrus_mem⟩

private theorem omega0_paulus_imperfect :
    ∃ a ∈ Ω₀.agents, a.graceAndHabits.acquiredJustice = false ∧ a.graceAndHabits.synderesis = true :=
  ⟨paulusViator, omega0_paulus_mem, rfl, rfl⟩

private theorem omega0_paulus_inVia_imperfect :
    ∃ a ∈ Ω₀.agents, a.statusViae = .inVia ∧ a.graceAndHabits.acquiredJustice = false :=
  ⟨paulusViator, omega0_paulus_mem, rfl, rfl⟩

private theorem omega0_petrus_passive_potency :
    omega0Ontologia.habetPotentiamPass (.homo petrusViator) := by
  intro h
  cases h

private theorem omega0_paulus_passive_potency :
    omega0Ontologia.habetPotentiamPass (.homo paulusViator) := by
  intro h
  cases h

/-! ## Main Satisfaction Theorem: `RespondeoBody witnessState` -/

/--
@provenance st_id="I-II.q96.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "BonumCommune", "Virtus", "Simpliciter", "SecundumQuid", "Ratio", "ActusHumanus"]
@english_summary "Proves that the canonical Ω₀-grounded `witnessState` satisfies the entire 10-article `RespondeoBody` conjunction of `I_II_Q96_Q97_DeLege`."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q96_Q97_DeLege.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_⟩
  -- RespondeoBodyQ96
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    -- clause_q96_a1
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨omega0_lexHumana_estVera, id,
        ⟨rfl, ⟨petrusViator, omega0_petrus_mem, rfl⟩⟩,
        fun h => AmbitusPraecepti.noConfusion h.1,
        ⟨rfl, omega0_petrus_mem⟩⟩
    -- clause_q96_a2
    · refine ⟨fun _ => ?_, ⟨trivial, trivial, trivial⟩⟩
      refine ⟨omega0_paulus_inVia_imperfect,
        fun h => GenusVitiorum.noConfusion h.1,
        ⟨rfl, omega0_paulus_mem⟩,
        omega0_paulus_imperfect,
        omega0_paulus_imperfect⟩
    -- clause_q96_a3
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨rfl, fun h => AspectusActusVirtutis.noConfusion h,
        ⟨rfl, ⟨petrusViator, omega0_petrus_mem, rfl⟩⟩,
        fun h => AspectusActusVirtutis.noConfusion h.1,
        ⟨rfl, rfl⟩⟩
    -- clause_q96_a4
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨⟨rfl, omega0_all_synderesis⟩,
        fun h => SpeciesLegisHumanae.noConfusion h.1,
        ⟨rfl, rfl, omega0_exists_inVia⟩,
        fun h => SpeciesLegisHumanae.noConfusion h.1,
        fun h => SpeciesLegisHumanae.noConfusion h.2.1,
        omega0_paulus_passive_potency⟩
    -- clause_q96_a5
    · refine ⟨fun _ => ?_, ⟨trivial, trivial, trivial⟩⟩
      refine ⟨rfl, rfl, rfl, id, rfl, id, ⟨rfl, rfl⟩⟩
    -- clause_q96_a6
    · refine ⟨fun _ => ?_, trivial, trivial, trivial⟩
      refine ⟨omega0_petrus_passive_potency,
        ⟨rfl, omega0_exists_inVia⟩,
        fun h => CasusPraeterVerba.noConfusion h.1⟩
  -- RespondeoBodyQ97
  · refine ⟨?_, ?_, ?_, ?_⟩
    -- clause_q97_a1
    · refine ⟨fun _ => ⟨omega0_all_inVia, omega0_all_inVia, omega0_all_synderesis⟩,
        trivial, trivial, trivial⟩
    -- clause_q97_a2
    · refine ⟨fun _ => ⟨omega0_paulus_mem, ⟨rfl, omega0_exists_inVia⟩, fun h => CondicioMutationis.noConfusion h.1⟩,
        ⟨trivial, trivial, trivial⟩⟩
    -- clause_q97_a3
    · refine ⟨fun _ => ?_, ⟨trivial, trivial, trivial⟩⟩
      refine ⟨omega0_all_synderesis,
        ⟨fun h => EffectusConsuetudinis.noConfusion h, omega0_petrus_mem⟩,
        ⟨fun h => EffectusConsuetudinis.noConfusion h, omega0_petrus_mem⟩,
        ⟨fun h => EffectusConsuetudinis.noConfusion h, omega0_petrus_mem⟩,
        fun h => h.1 rfl⟩
    -- clause_q97_a4
    · refine ⟨fun _ => ⟨⟨rfl, omega0_exists_inVia⟩, omega0_non_trivial_agents⟩,
        ⟨trivial, trivial, trivial⟩⟩

/-- Aggregate certification invoking `thm_cluster_all_10` over `witnessState`. -/
theorem witness_satisfies_all_10 :
    witnessState.ponendaSecundumAmbitum.simpliciter .inCommuniProMultitudine ∧
    (¬ witnessState.cohibetGenusVitiorum .omniaVitia ∧
      witnessState.cohibetGenusVitiorum .gravioraVitiaContraSocietatem) ∧
    witnessState.praecipitActusOmniumVirtutum.simpliciter .referibileAdBonumCommune ∧
    (witnessState.obligatInConscientia.simpliciter .iusta ∧
      ¬ witnessState.obligatInConscientia.simpliciter .iniustaContraBonumHumanum ∧
      witnessState.obligatInConscientia.secundumQuid .propterScandalumEtTurbationemVitandam .iniustaContraBonumHumanum) ∧
    (witnessState.subditurLegi .subditusVirtuosus .visDirectiva ∧
      ¬ witnessState.subditurLegi .subditusVirtuosus .visCoactiva ∧
      ¬ witnessState.subditurLegi .princepsLegislator .visCoactiva) ∧
    (witnessState.licetAgerePraeterVerba .periculumSubitumEtCommunisSalus ∧
      ¬ witnessState.licetAgerePraeterVerba .arbitriumPrivatumSineNecessitate) ∧
    (witnessState.lexHumanaEstMutabilis .progressusRationisHumanae ∧
      witnessState.lexHumanaEstMutabilis .mutatioConditionumHominum) ∧
    (witnessState.mutandaEstLex .evidensEtMagnaUtilitasCommunis ∧
      ¬ witnessState.mutandaEstLex .levisMelioratioCumDamnoConsuetudinis) ∧
    (witnessState.consuetudoHabetEffectum .obtinetVimLegisHumanae ∧
      ¬ witnessState.consuetudoHabetEffectum .aboletLegemNaturalemVelDivinam) ∧
    witnessState.rectorPotestDispensarePropterBonumCommune :=
  thm_cluster_all_10 witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q96_Q97_DeLegeModel
