import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q90_Q91_Q94

/-!
@provenance st_id="I-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexAeterna", "LexNaturalis", "LexHumana", "LexDivina", "LexVetus", "LexNova", "Ratio", "Motus", "Beatitudo", "UltimusFinis", "BonumCommune", "Promulgatio", "Esse", "Participatio", "Natura", "Iustitia", "Simpliciter", "SecundumQuid", "Habitus", "Habitualiter", "PerSeNotum", "QuoadNos", "SecundumSe"]
@english_summary "Canonical non-trivial Ω₀ model witness for cluster I_II_Q90_Q91_Q94_LexAeternaEtNaturalis (ST I-II, qq. 90, 91, 94), unifying I_II_Q90_Q91_Q94State over Ω₀, omega0Ontologia, petrusViator, and paulusViator, and proving RespondeoBody witnessState cleanly with zero unproven placeholders."
-/

namespace FormalSumma.Models.I_II_Q90_Q91_Q94Model

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q90_Q91_Q94
open FormalSumma.Adjudicated.I_II_Q90_Q91_Q94

/-! ## Canonical Ω₀ Grounding Definitions -/

/--
Three-tier Thomistic modality anchored over `Ω₀`:
preserves strict separation between absolute metaphysical necessity (`False` for contingent
divine decrees such as `LexDivina`) and suppositional necessity (`ex suppositione`).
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
Four-condition `Kernel.Lex` interpretation over `Ω₀`:
- `lexAeterna` is anchored in `omega0Ontologia.esseIdemCumEssentia .deusActusPurus`.
- `lexNaturalis` is anchored in `synderesis = true` across all agents in `Ω₀.agents`.
- `lexHumana` is anchored in `petrusViator`'s public jurisdiction (`ecclesialBonds.jurisdiction = true`).
- `lexDivina`, `lexVetus`, and `lexNova` are anchored in God's active essence (`deusActusPurus`)
  and the common good of viatores in `Ω₀.agents`.
- `lexFomitis` fails all four essential conditions of genuine law *simpliciter*.
-/
def lexOfOmega0 : SpeciesLegis → Lex Unit
  | .lexFomitis =>
      { estOrdinatioRationis := False
        adBonumCommune       := False
        aCuraCommunitatis    := False
        promulgatio          := False
        praecipit            := fun _ => False }
  | .lexAeterna =>
      { estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
        adBonumCommune       := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
        aCuraCommunitatis    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
        promulgatio          := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
        praecipit            := fun _ => True }
  | .lexNaturalis =>
      { estOrdinatioRationis := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
        adBonumCommune       := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
        aCuraCommunitatis    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
        promulgatio          := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
        praecipit            := fun _ => True }
  | .lexHumana =>
      { estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
        adBonumCommune       := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
        aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
        promulgatio          := petrusViator ∈ Ω₀.agents
        praecipit            := fun _ => True }
  | .lexDivina | .lexVetus | .lexNova =>
      { estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
        adBonumCommune       := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
        aCuraCommunitatis    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
        promulgatio          := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
        praecipit            := fun _ => True }

/--
Exact many-to-many *Disputatio* edge graph across all 16 articles of
`ST I-II, qq. 90, 91, 94` (non-vacuous: unlisted edges evaluate to `False`).
-/
def disputatioEdgeOmega0 (art : ArticulusId) (src tgt : LocusDisputationis)
    (rel : DisputatioRelatio) : Prop :=
  match art.stId, src, tgt, rel with
  -- I-II.q90.a1
  | "I-II.q90.a1", .res1, .obj1, .distinguishedSecundumQuid => True
  | "I-II.q90.a1", .res2, .obj2, .distinguishedSecundumQuid => True
  | "I-II.q90.a1", .res3, .obj3, .refutedPremise            => True
  -- I-II.q90.a2..a4
  | "I-II.q90.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q90.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q90.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q90.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q90.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q90.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q90.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q90.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q90.a4", .res3, .obj3, .refutedPremise            => True
  -- I-II.q91.a1
  | "I-II.q91.a1", .res1, .obj1, .refutedPremise            => True
  | "I-II.q91.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q91.a1", .res3, .obj3, .distinguishedSecundumQuid => True
  -- I-II.q91.a2..a4
  | "I-II.q91.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q91.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q91.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q91.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q91.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q91.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q91.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q91.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q91.a4", .res3, .obj3, .refutedPremise            => True
  -- I-II.q91.a5
  | "I-II.q91.a5", .res1, .obj1, .refutedPremise            => True
  | "I-II.q91.a5", .res2, .obj2, .refutedPremise            => True
  | "I-II.q91.a5", .res3, .obj3, .distinguishedSecundumQuid => True
  -- I-II.q91.a6
  | "I-II.q91.a6", .res1, .obj1, .refutedPremise            => True
  | "I-II.q91.a6", .res2, .obj2, .refutedPremise            => True
  | "I-II.q91.a6", .res3, .obj3, .refutedPremise            => True
  -- I-II.q94.a1 (non-bijective Disputatio)
  | "I-II.q94.a1", .res1, .obj1, .refutedPremise            => True
  | "I-II.q94.a1", .res2, .obj2, .refutedPremise            => True
  | "I-II.q94.a1", .res3, .obj3, .concededSecundumQuid      => True
  | "I-II.q94.a1", .res4, .sc1,  .qualifiedSedContra        => True
  -- I-II.q94.a2..a4
  | "I-II.q94.a2", .res1, .obj1, .refutedPremise            => True
  | "I-II.q94.a2", .res2, .obj2, .refutedPremise            => True
  | "I-II.q94.a2", .res3, .obj3, .refutedPremise            => True
  | "I-II.q94.a3", .res1, .obj1, .refutedPremise            => True
  | "I-II.q94.a3", .res2, .obj2, .refutedPremise            => True
  | "I-II.q94.a3", .res3, .obj3, .refutedPremise            => True
  | "I-II.q94.a4", .res1, .obj1, .refutedPremise            => True
  | "I-II.q94.a4", .res2, .obj2, .refutedPremise            => True
  | "I-II.q94.a4", .res3, .obj3, .refutedPremise            => True
  -- I-II.q94.a5
  | "I-II.q94.a5", .res1, .obj1, .refutedPremise            => True
  | "I-II.q94.a5", .res2, .obj2, .refutedPremise            => True
  | "I-II.q94.a5", .res3, .obj3, .distinguishedSecundumQuid => True
  -- I-II.q94.a6
  | "I-II.q94.a6", .res1, .obj1, .refutedPremise            => True
  | "I-II.q94.a6", .res2, .obj2, .refutedPremise            => True
  | "I-II.q94.a6", .res3, .obj3, .refutedPremise            => True
  | _, _, _, _ => False

/--
Adjudicated `I_II_Q90_Q91_Q94State` instantiated directly over `Ω₀`,
`omega0Ontologia`, `petrusViator` (officeholder with `jurisdiction = true`),
and `paulusViator` (private viator with `jurisdiction = false`, `synderesis = true`).
-/
def witnessState : I_II_Q90_Q91_Q94State where
  ip := defaultIP
  modalis := omega0Modalis
  lexOf := lexOfOmega0
  estLexSimpliciter := fun s => s ≠ .lexFomitis
  lexQualificata :=
    { simpliciter := fun s => s = .lexAeterna
      secundumQuid := fun m s =>
        match m, s with
        | .essentialiterRegulans, .lexAeterna   => True
        | .participativeRegulata, .lexNaturalis => True
        | .participativeRegulata, .lexHumana    => True
        | .participativeRegulata, .lexDivina    => True
        | .participativeRegulata, .lexVetus     => True
        | .participativeRegulata, .lexNova      => True
        | .poenaliterInFomite,    .lexFomitis   => True
        | _, _                                  => False }
  disputatioEdge := disputatioEdgeOmega0
  -- Q90: Essence of law
  estRegulaEtMensura := fun s => s ≠ .lexFomitis
  movetAdAgendum := fun s => s ≠ .lexFomitis
  estPertinensAdRationem := fun s => s ≠ .lexFomitis
  estImperiumFormaliterRationis := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  voluntasPraesupponiturInImperio := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
  ordinatAdUltimumFinemBeatitudo := fun s => s ≠ .lexFomitis
  adBonumPrivatumTantum := fun s => s = .lexFomitis
  beatitudoImplBonumCommune := ∀ a ∈ Ω₀.agents, a.statusViae = .inVia
  legislatorHabetCuramCommunitatis := fun s => s ≠ .lexFomitis
  legislatorHabetVimCoactivam := fun s => s ≠ .lexFomitis
  personaPrivataPotestMonere := paulusViator.graceAndHabits.synderesis = true
  personaPrivataPotestCondereLegem := paulusViator.ecclesialBonds.jurisdiction = true
  habetVimObligandi := fun s => s ≠ .lexFomitis
  estPromulgataNaturaliter := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  estPromulgataInScriptura := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  -- Q91: Diversity of laws
  estRatioGubernationisDivinae := fun s => s = .lexAeterna
  estAbAeterno := fun s => s = .lexAeterna
  gubernatUniversum := fun s => s = .lexAeterna
  lexNaturalisParticipatAeternam :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  creaturaRationalisHabetInclinationemNaturalem :=
    ∀ a ∈ Ω₀.agents, omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis
  lexHumanaDerivatExNaturali := fun d => d = .conclusioExPrincipiis ∨ d = .determinatio
  estLexHumanaLegitima := petrusViator.ecclesialBonds.jurisdiction = true
  causaNecessitatisDivinae := fun _ => True
  estLexVetusImperfecta := True
  estLexNovaPerfecta := True
  lexVetusImperfectaRespectuNovae := True
  unitasDivinaeLegis :=
    { simpliciter := fun _ => False
      secundumQuid := fun m s =>
        s = .lexDivina ∧
        (m = .unitasFinisUltimi ∨ m = .pluralitasStatusImperfectiEtPerfecti) }
  fomesEstPoenaIustitiaeDivinae := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  -- Q94: Natural law
  estHabitusLegisNaturalis :=
    { simpliciter := fun _ => False
      secundumQuid := fun m s => s = .lexNaturalis ∧ m = .habitualiter }
  primumPraeceptumInSynderesi := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  lexNaturalisDistinctaASynderesi := True
  perSeNotumPrimumPraeceptum :=
    { quoadSe  := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
      quoadNos := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true }
  bonumFaciendumMalumVitandum := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  praeceptumExInclinatione := fun _ =>
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  praecipiturOmnesVirtutes := fun r => r = .subRationeVirtuosi
  virtusSpecificeRequiritInquisitionem := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
  idemApudOmnes := fun g _ => g = .primumPraeceptum ∨ g = .principiumCommune
  utInPluribus := fun g _ => g = .conclusioPropria ∨ g = .praeceptumSecundarium
  mutabilis := fun g m =>
    match g, m with
    | .principiumCommune,     .perAdditionem   => True
    | .conclusioPropria,      .perAdditionem   => True
    | .praeceptumSecundarium, .perSubtractionem => True
    | _, _                                     => False
  utInPaucioribusMutabilis := fun g => g = .praeceptumSecundarium
  deleriPotest := fun g a =>
    match g, a with
    | .principiumCommune,     .inParticulariOperabili => True
    | .praeceptumSecundarium, .inUniversali           => True
    | _, _                                            => False
  hinderedByPassioVelHabitus := fun g a =>
    g = .principiumCommune ∧
    a = .inParticulariOperabili ∧
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)

/--
Bundled model witness tying the adjudicated state directly to `Ω₀`, `omega0Ontologia`,
the divine legislator `.deusActusPurus`, and the distinct rational agents `petrusViator`
and `paulusViator`.
-/
structure Omega0LawWitness where
  universus         : CanonicalThomisticUniverse
  primaryLegislator : EntitasUniversi
  principalAgent    : RationalAgentState
  secondaryAgent    : RationalAgentState
  state             : I_II_Q90_Q91_Q94State

/-- Concrete canonical witness bundling `Ω₀` with `witnessState`. -/
def omega0LawWitness : Omega0LawWitness where
  universus         := Ω₀
  primaryLegislator := .deusActusPurus
  principalAgent    := petrusViator
  secondaryAgent    := paulusViator
  state             := witnessState

/-! ## `rfl` Unification Theorems over `Ω₀` -/

theorem witness_unifies_omega0 : omega0LawWitness.universus = Ω₀ := rfl

theorem witness_petrus_personId : omega0LawWitness.principalAgent.personId = 1 := rfl

theorem witness_paulus_personId : omega0LawWitness.secondaryAgent.personId = 2 := rfl

theorem witness_deus_gradus :
    omega0Ontologia.gradus omega0LawWitness.primaryLegislator = GradusEntis.actusPurusDeus := rfl

theorem witness_petrus_gradus :
    omega0Ontologia.gradus (.homo omega0LawWitness.principalAgent) =
      GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_paulus_gradus :
    omega0Ontologia.gradus (.homo omega0LawWitness.secondaryAgent) =
      GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_deus_esse_idem_essentia :
    omega0Ontologia.esseIdemCumEssentia omega0LawWitness.primaryLegislator := rfl

/-! ## `@non_trivial_witness`: Domain Cardinality `|D| > 1` and Asymmetry -/

/--
@non_trivial_witness
Proves that the carrier domain over `Ω₀` contains strictly more than one rational agent
(`petrusViator ≠ paulusViator`, `|Ω₀.agents| = 2 > 1`), strictly distinct ontological
entities (`deusActusPurus ≠ homo petrusViator`), strictly distinct law species, and
nontrivial jurisdictional asymmetry (`petrusViator` holds jurisdiction; `paulusViator` does not).
-/
theorem witness_agents_distinct :
    omega0LawWitness.principalAgent ≠ omega0LawWitness.secondaryAgent :=
  omega0_non_trivial_agents

theorem witness_domain_card_gt_one :
    ∃ a b : RationalAgentState, a ∈ Ω₀.agents ∧ b ∈ Ω₀.agents ∧ a ≠ b :=
  ⟨petrusViator, paulusViator, by decide, by decide, omega0_non_trivial_agents⟩

theorem witness_entities_distinct :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator := by
  decide

theorem witness_laws_distinct :
    SpeciesLegis.lexAeterna ≠ SpeciesLegis.lexNaturalis ∧
    SpeciesLegis.lexNaturalis ≠ SpeciesLegis.lexFomitis := by
  decide

theorem witness_jurisdiction_asymmetry :
    petrusViator.ecclesialBonds.jurisdiction = true ∧
    paulusViator.ecclesialBonds.jurisdiction = false := by
  decide

theorem witness_modal_separation_lexDivina :
    witnessState.modalis.necessariumExSuppositione (estLexVera (witnessState.lexOf .lexDivina)) ∧
    ¬ witnessState.modalis.necessariumAbsolute (estLexVera (witnessState.lexOf .lexDivina)) := by
  refine ⟨⟨rfl, ⟨petrusViator, by decide, rfl⟩, rfl, rfl⟩, id⟩

/-! ## Helper Lemmas over `Ω₀` -/

private theorem omega0_all_synderesis : ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true := by
  intro a ha
  simp [Ω₀] at ha
  rcases ha with rfl | rfl <;> rfl

private theorem omega0_exists_inVia : ∃ a ∈ Ω₀.agents, a.statusViae = .inVia :=
  ⟨petrusViator, by decide, rfl⟩

private theorem omega0_all_inVia : ∀ a ∈ Ω₀.agents, a.statusViae = .inVia := by
  intro a ha
  simp [Ω₀] at ha
  rcases ha with rfl | rfl <;> rfl

private theorem omega0_all_rational_gradus :
    ∀ a ∈ Ω₀.agents, omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis := by
  intro _ _
  rfl

private theorem omega0_paulus_passive_potency :
    omega0Ontologia.habetPotentiamPass (.homo paulusViator) := by
  intro h
  cases h

private theorem omega0_petrus_mem : petrusViator ∈ Ω₀.agents :=
  List.mem_cons_self

private theorem omega0_lexOf_estLexVera_iff (s : SpeciesLegis) :
    s ≠ .lexFomitis ↔ estLexVera (lexOfOmega0 s) := by
  constructor
  · intro hs
    cases s with
    | lexAeterna   => exact ⟨rfl, rfl, rfl, rfl⟩
    | lexNaturalis => exact ⟨omega0_all_synderesis, omega0_exists_inVia, rfl, omega0_all_synderesis⟩
    | lexHumana    => exact ⟨rfl, omega0_exists_inVia, rfl, omega0_petrus_mem⟩
    | lexDivina    => exact ⟨rfl, omega0_exists_inVia, rfl, rfl⟩
    | lexVetus     => exact ⟨rfl, omega0_exists_inVia, rfl, rfl⟩
    | lexNova      => exact ⟨rfl, omega0_exists_inVia, rfl, rfl⟩
    | lexFomitis   => exact False.elim (hs rfl)
  · intro hV hF
    subst hF
    exact hV.1

/-! ## Main Satisfaction Theorem: `RespondeoBody witnessState` -/

/--
@provenance st_id="I-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexAeterna", "LexNaturalis", "LexHumana", "LexDivina", "LexVetus", "LexNova", "Ratio", "Promulgatio", "Habitus", "PerSeNotum"]
@english_summary "Proves that the canonical Ω₀-grounded state `witnessState` satisfies the entire 16-article `RespondeoBody` conjunction of cluster `I_II_Q90_Q91_Q94_LexAeternaEtNaturalis`."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q90_Q91_Q94.RespondeoBody witnessState := by
  refine ⟨defaultIP_satisfies_all, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- clause_q90_a1
  · refine ⟨?_, rfl, trivial, omega0_all_synderesis, omega0_exists_inVia,
      trivial, trivial, trivial⟩
    intro s hs
    exact ⟨hs, hs, hs, ((omega0_lexOf_estLexVera_iff s).mp hs).1⟩
  -- clause_q90_a2
  · refine ⟨fun _ _ => omega0_all_inVia, ?_, ⟨trivial, trivial, trivial⟩⟩
    intro s hs
    refine ⟨((omega0_lexOf_estLexVera_iff s).mp hs).2.1, hs, ?_⟩
    intro hF
    exact hs hF
  -- clause_q90_a3
  · refine ⟨?_, rfl, Bool.false_ne_true, ⟨trivial, trivial, trivial⟩⟩
    intro _ s hs
    exact ⟨((omega0_lexOf_estLexVera_iff s).mp hs).2.2.1, hs, hs⟩
  -- clause_q90_a4
  · refine ⟨fun s hs => hs, omega0_lexOf_estLexVera_iff, ?_,
      omega0_all_synderesis, rfl, ⟨trivial, trivial, trivial⟩⟩
    intro s hV
    exact ⟨hV.2.2.2, (omega0_lexOf_estLexVera_iff s).mpr hV⟩
  -- clause_q91_a1
  · exact ⟨fun _ => ⟨⟨rfl, rfl, rfl, rfl⟩, rfl, rfl, rfl⟩, trivial, trivial, trivial⟩
  -- clause_q91_a2
  · exact ⟨⟨omega0_all_synderesis, omega0_exists_inVia, rfl, omega0_all_synderesis⟩,
      rfl, omega0_all_rational_gradus, trivial, ⟨trivial, trivial, trivial⟩⟩
  -- clause_q91_a3
  · exact ⟨fun _ => ⟨⟨rfl, omega0_exists_inVia, rfl, omega0_petrus_mem⟩, rfl, Or.inl (Or.inl rfl)⟩,
      ⟨trivial, trivial, trivial⟩⟩
  -- clause_q91_a4
  · exact ⟨⟨rfl, omega0_exists_inVia, rfl, rfl⟩, fun _ => trivial,
      fun _ => ⟨rfl, omega0_exists_inVia, rfl, rfl⟩, ⟨trivial, trivial, trivial⟩⟩
  -- clause_q91_a5
  · refine ⟨⟨rfl, omega0_exists_inVia, rfl, rfl⟩,
      ⟨rfl, omega0_exists_inVia, rfl, rfl⟩,
      trivial, trivial, trivial, id, ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩,
      trivial, trivial, trivial⟩
  -- clause_q91_a6
  · refine ⟨fun h => h rfl, (fun h => by cases h), fun h => h, trivial,
      omega0_paulus_passive_potency, ⟨trivial, trivial, trivial⟩⟩
  -- clause_q94_a1
  · refine ⟨id, (fun h => by cases h.2), ⟨rfl, rfl⟩,
      fun _ => ⟨omega0_all_synderesis, trivial⟩,
      trivial, trivial, trivial, trivial⟩
  -- clause_q94_a2
  · exact ⟨fun _ => ⟨omega0_all_synderesis, omega0_all_synderesis, omega0_all_synderesis⟩,
      fun _ => rfl, ⟨trivial, trivial, trivial⟩⟩
  -- clause_q94_a3
  · refine ⟨rfl, (fun h => by cases h), omega0_exists_inVia, ⟨trivial, trivial, trivial⟩⟩
  -- clause_q94_a4
  · refine ⟨Or.inr rfl, Or.inr rfl, Or.inl rfl, Or.inl rfl,
      (fun h => by rcases h with h | h <;> cases h),
      (fun h => by rcases h with h | h <;> cases h),
      ⟨trivial, trivial, trivial⟩⟩
  -- clause_q94_a5
  · exact ⟨trivial, trivial, id, rfl, trivial, trivial, trivial, trivial⟩
  -- clause_q94_a6
  · exact ⟨id, trivial, ⟨rfl, rfl, omega0_paulus_passive_potency⟩, trivial,
      ⟨trivial, trivial, trivial⟩⟩

/-- Aggregate certificate invoking `thm_cluster_all_16` over `witnessState`. -/
theorem witness_satisfies_all_16 :
    witnessState.estImperiumFormaliterRationis ∧
    witnessState.beatitudoImplBonumCommune ∧
    ¬ witnessState.personaPrivataPotestCondereLegem ∧
    (∀ s, s ≠ .lexFomitis → estLexVera (witnessState.lexOf s)) ∧
    witnessState.estAbAeterno .lexAeterna ∧
    witnessState.lexNaturalisParticipatAeternam ∧
    witnessState.estLexHumanaLegitima ∧
    witnessState.modalis.necessariumExSuppositione (estLexVera (witnessState.lexOf .lexDivina)) ∧
    witnessState.lexVetusImperfectaRespectuNovae ∧
    ¬ estLexVera (witnessState.lexOf .lexFomitis) ∧
    (¬ witnessState.estHabitusLegisNaturalis.simpliciter .lexNaturalis ∧
      witnessState.estHabitusLegisNaturalis.secundumQuid .habitualiter .lexNaturalis) ∧
    witnessState.bonumFaciendumMalumVitandum ∧
    (witnessState.praecipiturOmnesVirtutes .subRationeVirtuosi ∧
      ¬ witnessState.praecipiturOmnesVirtutes .secundumPropriamSpeciem) ∧
    (witnessState.idemApudOmnes .principiumCommune .secundumRectitudinem ∧
      ¬ witnessState.idemApudOmnes .conclusioPropria .secundumNotitiam) ∧
    (witnessState.mutabilis .principiumCommune .perAdditionem ∧
      ¬ witnessState.mutabilis .principiumCommune .perSubtractionem) ∧
    (¬ witnessState.deleriPotest .principiumCommune .inUniversali ∧
      witnessState.deleriPotest .principiumCommune .inParticulariOperabili) :=
  thm_cluster_all_16 witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q90_Q91_Q94Model
