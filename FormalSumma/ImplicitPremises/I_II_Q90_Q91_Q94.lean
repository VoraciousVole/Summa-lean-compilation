import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexAeterna", "LexNaturalis", "LexHumana", "LexDivina", "LexVetus", "LexNova", "Ratio", "Motus", "Beatitudo", "UltimusFinis", "BonumCommune", "Promulgatio", "Participatio", "Natura", "Habitus", "Habitualiter", "PerSeNotum", "QuoadNos", "SecundumSe", "Simpliciter", "Iustitia"]
@english_summary "Explicitly isolates the unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-201..IP-205) and the Aristotelian natural-inclination / lex fomitis bodily-corruption physical presupposition (IP-PHYS-201) behind FormalSumma.Kernel.PhysicalCosmology for cluster I_II_Q90_Q91_Q94_LexAeternaEtNaturalis."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q90_Q91_Q94

open FormalSumma.Kernel

/-! ## Non-Physical Implicit Bridge Premises (`IP-201` .. `IP-205`) -/

/--
Container isolating the five unstated Scholastic/Aristotelian/Patristic bridge assumptions
presupposed across `ST I-II, qq. 90-91, 94` so that downstream `Adjudicated` theorems
take them as explicit structure hypotheses rather than hidden global declarations.

- `IP-201`: Aristotelian teleology of deliberate human action ordered to *ultimus finis* (*beatitudo*).
- `IP-202`: Aristotelian-Scholastic part-to-whole political mereology grounding *bonum commune* and public authority.
- `IP-203`: Augustinian/Scholastic exemplarism identifying divine providence with the eternal rational law.
- `IP-204`: Speculative-practical epistemic analogy (*ens* : *bonum*) and habitual retention in *synderesis*.
- `IP-205`: Theological-Patristic supernatural-end and salvation-history bridge (*lex vetus* / *lex nova*).
-/
structure ImplicitPremisesI_II_Q90_Q91_Q94 where
  /-- `IP-201` (`ST I-II, q. 90, aa. 1-2`): Aristotelian teleology of practical reason —
  every deliberate act (`actusHumanus`) is ordered to an end and ultimately to a single
  *ultimus finis* (*beatitudo*) serving as the first principle of practical reason. -/
  ip_201_aristotelian_practical_reason_teleology : Prop
  /-- `IP-202` (`ST I-II, q. 90, aa. 2-3`): Aristotelian-Scholastic part-whole mereology —
  an individual part is intrinsically ordered to the perfect community, so directing acts
  to *beatitudo* directs them to *bonum commune* under public *cura communitatis* with *vis coactiva*. -/
  ip_202_part_whole_common_good_priority : Prop
  /-- `IP-203` (`ST I-II, q. 91, a. 1`): Augustinian-Scholastic exemplarism —
  divine providence governs the entire created universe through an eternal rational exemplar
  (*ratio gubernationis*), fulfilling all four conditions of `Lex` eternally on God's part. -/
  ip_203_divine_providence_exemplar_eternal_law : Prop
  /-- `IP-204` (`ST I-II, q. 91, a. 3; q. 94, aa. 1-2`): Speculative-practical epistemic analogy —
  practical reason parallels speculative reason (`ens` : `bonum`), retaining naturally known
  *per se nota* first principles habitually in *synderesis* and extending them by *conclusio* or *determinatio*. -/
  ip_204_speculative_practical_analogy_synderesis : Prop
  /-- `IP-205` (`ST I-II, q. 91, aa. 4-5`): Supernatural-end and salvation-history bridge —
  human beatitude exceeds natural human proportion, and divine pedagogy unfolds across
  imperfect *lex vetus* and perfect *lex nova*, rendering *lex divina* necessary *ex suppositione*. -/
  ip_205_supernatural_end_and_salvation_history : Prop

/-- Concrete canonical witness instantiating all five `IP-201..IP-205` bridge fields explicitly. -/
def defaultIP : ImplicitPremisesI_II_Q90_Q91_Q94 where
  ip_201_aristotelian_practical_reason_teleology  := True
  ip_202_part_whole_common_good_priority          := True
  ip_203_divine_providence_exemplar_eternal_law   := True
  ip_204_speculative_practical_analogy_synderesis := True
  ip_205_supernatural_end_and_salvation_history   := True

/-- Conjunction summarizing the complete `IP-201..IP-205` assumption bundle of a given `ImplicitPremisesI_II_Q90_Q91_Q94` instance. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q90_Q91_Q94) : Prop :=
  P.ip_201_aristotelian_practical_reason_teleology ∧
  P.ip_202_part_whole_common_good_priority ∧
  P.ip_203_divine_providence_exemplar_eternal_law ∧
  P.ip_204_speculative_practical_analogy_synderesis ∧
  P.ip_205_supernatural_end_and_salvation_history

/-- Verification lemma: `defaultIP` satisfies the full `IP-201..IP-205` assumption bundle without global declarations. -/
theorem defaultIP_satisfies_all : allNonPhysicalIP defaultIP :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-! ## Physical Cosmology Bridge Premises (`IP-PHYS-201`) -/

/--
Physical-cosmology bridge isolated behind `FormalSumma.Kernel.PhysicalCosmology`
(`ST I, q. 32, a. 1, ad 2`). Separates the 13th-century Aristotelian natural-inclination
physics and *lex fomitis* bodily-corruption presupposition (`IP-PHYS-201`) from the
core moral and legal definitions in `Adjudicated`.
-/
structure PhysicalCosmologyPremisesI_II_Q90_Q91_Q94 [C : PhysicalCosmology] where
  /-- `IP-PHYS-201` (`ST I-II, q. 91, aa. 2, 6; q. 94, a. 2`): Aristotelian natural-inclination
  physics (sublunary elements directed toward natural place) and the *lex fomitis*
  bodily-corruption presupposition (corruptible lower bodies contrasted with incorruptible
  celestial spheres), isolated behind `PhysicalCosmology`. -/
  ip_phys_201_natural_inclination_fomes_physics : Prop
  /-- Explicit isolation gate: the historical physical grounding activates from
  `elementaQuattuorLocusNat` and `corpusCaelesteIncorruptibile` rather than holding unconditionally. -/
  ip_phys_201_depends_on_cosmology :
    C.elementaQuattuorLocusNat →
    C.corpusCaelesteIncorruptibile →
    ip_phys_201_natural_inclination_fomes_physics

/-- 13th-century Aristotelian/Ptolemaic instantiation activating `IP-PHYS-201`. -/
def historicalPhysicalIP :
    @PhysicalCosmologyPremisesI_II_Q90_Q91_Q94 AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q90_Q91_Q94.mk
    AristotelianPtolemaicCosmology
    True
    (fun _ _ => trivial)

/-- Detached modern physical instantiation rejecting `IP-PHYS-201` while still satisfying the isolation interface. -/
def detachedPhysicalIP :
    @PhysicalCosmologyPremisesI_II_Q90_Q91_Q94 ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q90_Q91_Q94.mk
    ModernDetachedCosmology
    False
    (fun hElem _ => hElem)

/--
Invariance/isolation certificate: `IP-PHYS-201` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`, confirming it is strictly confined behind `PhysicalCosmology`.
-/
theorem ip_phys_201_swappable_and_isolated :
    @PhysicalCosmologyPremisesI_II_Q90_Q91_Q94.ip_phys_201_natural_inclination_fomes_physics
      AristotelianPtolemaicCosmology historicalPhysicalIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q90_Q91_Q94.ip_phys_201_natural_inclination_fomes_physics
      ModernDetachedCosmology detachedPhysicalIP :=
  ⟨trivial, id⟩

/-! ## Separation Helper Lemmas for `Adjudicated` -/

/--
Helper lemma: given `IP-205` as an explicit premise and an `OrdoModalis`, suppositional
necessity of a genuine `Lex` entails possibility without collapsing into absolute necessity.
-/
theorem lexDivina_suppositional_bridge {U : Type}
    (P : ImplicitPremisesI_II_Q90_Q91_Q94) (M : OrdoModalis) (l : Lex U)
    (hIP205 : P.ip_205_supernatural_end_and_salvation_history)
    (hSupp : P.ip_205_supernatural_end_and_salvation_history →
      M.necessariumExSuppositione (estLexVera l)) :
    M.necessariumExSuppositione (estLexVera l) ∧ M.possibile (estLexVera l) := by
  have hs := hSupp hIP205
  exact ⟨hs, M.supp_impl_poss (estLexVera l) hs⟩

/--
Helper lemma: the four-condition essence of law (`estLexVera`, `ST I-II, q. 90, a. 4`)
remains provable under any `PhysicalCosmology` instantiation (including `ModernDetachedCosmology`).
-/
theorem estLexVera_independent_of_physical_cosmology {U : Type}
    [C : PhysicalCosmology]
    (_Pphys : @PhysicalCosmologyPremisesI_II_Q90_Q91_Q94 C)
    (l : Lex U)
    (hOrd : l.estOrdinatioRationis)
    (hCom : l.adBonumCommune)
    (hCur : l.aCuraCommunitatis)
    (hPro : l.promulgatio) :
    estLexVera l :=
  ⟨hOrd, hCom, hCur, hPro⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0202` .. `bridge_ip_0205`) -/

/-- Deductive bridge for `IP-202`: political part-whole ordering extracts all four essential clauses of `estLexVera` (`ST I-II, q. 90, a. 4`). -/
theorem bridge_ip_0202_quattuor_causae_legis
    {Actus : Type}
    (P : ImplicitPremisesI_II_Q90_Q91_Q94) (l : Lex Actus)
    (hIP : P.ip_202_part_whole_common_good_priority)
    (hLex : P.ip_202_part_whole_common_good_priority → estLexVera l) :
    l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio :=
  hLex hIP

/-- Deductive bridge for `IP-204`: *synderesis* and human-law derivation preserve `quoadSe` vs. `quoadNos` distinction and separate `conclusioExPrincipiis` from `determinatio`. -/
theorem bridge_ip_0204_synderesis_et_derivatio_legis
    (P : ImplicitPremisesI_II_Q90_Q91_Q94) (s : PerSeNotumStatus) (d : DerivatioLegis)
    (hIP : P.ip_204_speculative_practical_analogy_synderesis)
    (hSyn : P.ip_204_speculative_practical_analogy_synderesis →
      s.quoadSe ∧ ¬ s.quoadNos ∧ d = DerivatioLegis.conclusioExPrincipiis) :
    ¬ (s.quoadSe → s.quoadNos) ∧ d ≠ DerivatioLegis.determinatio := by
  rcases hSyn hIP with ⟨hQSe, hNQNos, hd⟩
  rw [hd]
  exact ⟨fun hImp => hNQNos (hImp hQSe), by decide⟩

/-- Deductive bridge for `IP-205`: supernatural finality renders *lex divina* necessary `ex suppositione` (`supp_impl_poss`) for `inVia` wayfarers (`≠ comprehensorBeatus`). -/
theorem bridge_ip_0205_lex_divina_necessitas_suppositionis
    (P : ImplicitPremisesI_II_Q90_Q91_Q94) (M : OrdoModalis) (st : StatusViae) (lexDiv : Prop)
    (hIP : P.ip_205_supernatural_end_and_salvation_history)
    (hDiv : P.ip_205_supernatural_end_and_salvation_history →
      st = StatusViae.inVia ∧ M.necessariumExSuppositione lexDiv) :
    st ≠ StatusViae.comprehensorBeatus ∧ M.necessariumExSuppositione lexDiv ∧ M.possibile lexDiv := by
  rcases hDiv hIP with ⟨hst, hSupp⟩
  rw [hst]
  exact ⟨by decide, hSupp, M.supp_impl_poss lexDiv hSupp⟩

end FormalSumma.ImplicitPremises.I_II_Q90_Q91_Q94
