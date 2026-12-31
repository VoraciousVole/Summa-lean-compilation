import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q25.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorConcupiscentiae", "Beatitudo", "Ratio", "Natura", "Habitus", "BonumCommune", "StatusViae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Participatio", "Virtus"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0251..IP-0255) and modular PhysicalCosmology presupposition (IP-PHYS-0251; flagged st_ids: none) for cluster II_II_Q25_Q26_DeCaritate (ST II-II, qq. 25-26, 25 articles)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q25_Q26_DeCaritate

open FormalSumma.Kernel

/-! ### Core Unstated Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0251` .. `IP-0255`) -/

/--
@provenance st_id="II-II.q25.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Habitus", "Ratio", "Natura", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Container isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0251..IP-0255) presupposed across ST II-II, qq. 25-26 without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesII_II_Q25_Q26_DeCaritate where
  /--
  `IP-0251` (`ST II-II, q. 25, aa. 1, 2, 6, 8`; Aristotle *Posterior Analytics* I, *De Anima* II.4):
  Formal-object unity and *ratio diligendi* principle — a single virtue or `habitus` extends
  simultaneously to its primary *per se* object (God) and to secondary objects insofar as they
  are attained under that same formal `Ratio` (`ratio diligendi proximum est Deus`), allowing
  charity to love itself as the love by which God is loved (`q. 25, a. 2`) and to love a sinner's
  created `natura` while hating moral *culpa* (`q. 25, a. 6`).
  -/
  ip_0251_unitas_habitus_et_ratio_diligendi : Prop

  /--
  `IP-0252` (`ST II-II, q. 25, aa. 3, 5, 10, 11`; Aristotle *Nic. Eth.* VIII.2-3):
  Friendship (*amicitia*) communication in *beatitudo* vs. *amor concupiscentiae* — genuine
  charity requires a shared fellowship (*societas*) in rational eternal beatitude (`StatusViae`),
  so *amor amicitiae* extends to rational creatures capable of beatitude (angels and *viatores*,
  including enemies), whereas irrational creatures and bodily instruments are loved only with
  *amor concupiscentiae* for God's glory and human use, and obstinate demons are excluded.
  -/
  ip_0252_amicitia_beatitudinis_vs_concupiscentia : Prop

  /--
  `IP-0253` (`ST II-II, q. 25, aa. 4, 7`; `q. 26, aa. 4, 9`; Aristotle *Nic. Eth.* IX.4, 8):
  Ontological priority of *unitas* over *unio* and interior vs. exterior selfhood — substantial
  unity with oneself (`unitas secundum se`) precedes and causes union with another (`unio`),
  grounding why one's own spiritual good takes precedence over a neighbor's (`q. 26, a. 4`),
  while Aristotle's distinction between the rational/interior self and sensitive/bodily self
  explains why sinners love themselves *secundum quid* while hating themselves *simpliciter* (`q. 25, a. 7`).
  -/
  ip_0253_prioritas_unitatis_et_duplicis_hominis : Prop

  /--
  `IP-0254` (`ST II-II, q. 26, aa. 1-3, 6, 13`; Aristotle *Metaphysics* V, text. 16; *Politics* I.2):
  Order relative to a first principle and part-to-whole natural inclination — every ordered
  multitude implies reference to a principle (*Metaph.* V); in natural appetite a part loves the
  whole and its `bonum commune` more than its private good (`q. 26, a. 3`), and since grace
  perfects rather than destroys `natura` (`gratia non tollit naturam`), charity preserves a
  graded order in *via* and in *patria*.
  -/
  ip_0254_ordo_ad_principium_et_pars_totum : Prop

  /--
  `IP-0255` (`ST II-II, q. 26, aa. 7-12`; Aristotle *Nic. Eth.* VIII.12, IX.7; Augustine *De Doctrina Christiana* I.23):
  Dual measure of love (*ex parte obiecti* vs. *ex parte diligentis*) and agent-work affection —
  degrees of charity separate the greater good willed for those nearer to God from the greater
  intensity of affection owed to those more closely united by nature, marriage, or grace, while
  the Aristotelian *Nic. Eth.* IX.7 rule (an agent loves its own actualized work more than the
  work loves its maker) explains why parents love children and benefactors love recipients intensely
  even while owing greater reverence to parents and benefactors as principles.
  -/
  ip_0255_duplex_mensura_affectus_et_benefactoris : Prop

/-! ### Modular 13th-Century Physical Cosmology Premise (`IP-PHYS-0251`) -/

/--
@provenance st_id="II-II.q26.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "PerSe", "PerAccidens", "StatusViae"]
@english_summary "Isolated incidental 13th-century Aristotelian biological and sublunary bodily framing (IP-PHYS-0251) tied to PhysicalCosmology; PhysicalCosmology flagged st_ids in II_II_Q25_Q26_DeCaritate: none."
-/
structure PhysicalCosmologyPremisesII_II_Q25_Q26_DeCaritate [PhysicalCosmology] where
  /--
  `IP-PHYS-0251` (`ST II-II, q. 25, a. 5`; `q. 26, a. 10`; Aristotle *De Gen. Animal.* I-II):
  Incidental 13th-century Aristotelian biological/cosmological presupposition (paternal active vs.
  maternal passive principle of generation in `II-II.q26.a10` and sublunary bodily corruptibility
  framing in `II-II.q25.a5`). Flagged `PhysicalCosmology` articles in `II_II_Q25_Q26_DeCaritate`:
  none (`phys_cosmology_st_ids = []`). Isolated behind `PhysicalCosmology` so core charity
  theorems remain provably physics-invariant.
  -/
  ip_phys_0251_incidental_biological_cosmological_framing : Prop

  /-- Explicit linkage binding `IP-PHYS-0251` strictly to swappable `PhysicalCosmology` hypotheses. -/
  ip_phys_0251_iff_cosmology :
    ip_phys_0251_incidental_biological_cosmological_framing ↔
      (PhysicalCosmology.elementaQuattuorLocusNat ∧
       PhysicalCosmology.animatioSuccessivaEmbryonis)

/-! ### Concrete Kernel-Grounded Witnesses & Physics-Invariance Lemmas -/

/-- Canonical non-vacuous instantiation of `IP-0251..IP-0255` grounded in `FormalSumma.Kernel`
types (zero dependence on `PhysicalCosmology` and zero axioms). -/
def defaultIP : ImplicitPremisesII_II_Q25_Q26_DeCaritate where
  ip_0251_unitas_habitus_et_ratio_diligendi :=
    ∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe (Ratio.mk "caritas") (Ratio.mk "caritas") ∧
      D.differensRatione (Ratio.mk "natura") (Ratio.mk "culpa")
  ip_0252_amicitia_beatitudinis_vs_concupiscentia :=
    StatusViae.inVia ≠ StatusViae.damnatus ∧
    StatusViae.comprehensorBeatus ≠ StatusViae.damnatus
  ip_0253_prioritas_unitatis_et_duplicis_hominis :=
    ∃ (P : QualifiedPred StatusViae CausalitasModus) (s : StatusViae),
      ¬ P.simpliciter s ∧ P.secundumQuid CausalitasModus.perAccidens s
  ip_0254_ordo_ad_principium_et_pars_totum :=
    ∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.adBonumCommune
  ip_0255_duplex_mensura_affectus_et_benefactoris :=
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens

/-- Suspended baseline in which all five bridge premises (`IP-0251..IP-0255`) are withheld. -/
def suspendedIP : ImplicitPremisesII_II_Q25_Q26_DeCaritate where
  ip_0251_unitas_habitus_et_ratio_diligendi       := False
  ip_0252_amicitia_beatitudinis_vs_concupiscentia := False
  ip_0253_prioritas_unitatis_et_duplicis_hominis  := False
  ip_0254_ordo_ad_principium_et_pars_totum        := False
  ip_0255_duplex_mensura_affectus_et_benefactoris := False

/-- Witness proving `IP-0251` separates *natura* from *culpa* under `DistinctioReEtRatione`. -/
theorem defaultIP_0251_holds : defaultIP.ip_0251_unitas_habitus_et_ratio_diligendi := by
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/-- Witness proving `IP-0252` separates beatitude-capable states from obstinate damnation. -/
theorem defaultIP_0252_holds : defaultIP.ip_0252_amicitia_beatitudinis_vs_concupiscentia := by
  refine ⟨?_, ?_⟩ <;> decide

/-- Witness proving `IP-0253` inhabits the `simpliciter`/`secundumQuid` self-love distinction. -/
theorem defaultIP_0253_holds : defaultIP.ip_0253_prioritas_unitatis_et_duplicis_hominis := by
  refine ⟨⟨fun _ => False, fun r _ => r = CausalitasModus.perAccidens⟩, StatusViae.inVia, id, rfl⟩

/-- Witness proving `IP-0254` extracts ordination to `bonumCommune` from every genuine law. -/
theorem defaultIP_0254_holds : defaultIP.ip_0254_ordo_ad_principium_et_pars_totum := by
  intro _ _ hl
  exact hl.2.1

/-- Witness proving `IP-0255` preserves the `perSe` vs. `perAccidens` distinction in love's order. -/
theorem defaultIP_0255_holds : defaultIP.ip_0255_duplex_mensura_affectus_et_benefactoris := by
  dsimp [defaultIP]
  decide

/-- Complete bundle proof showing `defaultIP` satisfies `IP-0251..IP-0255` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0251_unitas_habitus_et_ratio_diligendi ∧
    defaultIP.ip_0252_amicitia_beatitudinis_vs_concupiscentia ∧
    defaultIP.ip_0253_prioritas_unitatis_et_duplicis_hominis ∧
    defaultIP.ip_0254_ordo_ad_principium_et_pars_totum ∧
    defaultIP.ip_0255_duplex_mensura_affectus_et_benefactoris :=
  ⟨defaultIP_0251_holds, defaultIP_0252_holds, defaultIP_0253_holds,
   defaultIP_0254_holds, defaultIP_0255_holds⟩

/-- Non-triviality check: `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0251_unitas_habitus_et_ratio_diligendi ∧
    ¬ suspendedIP.ip_0251_unitas_habitus_et_ratio_diligendi :=
  ⟨defaultIP_0251_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0251` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesII_II_Q25_Q26_DeCaritate AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesII_II_Q25_Q26_DeCaritate.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0251` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesII_II_Q25_Q26_DeCaritate ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesII_II_Q25_Q26_DeCaritate.mk ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.animatioSuccessivaEmbryonis ModernDetachedCosmology)
    Iff.rfl

/-- Physics-invariance witness: `IP-PHYS-0251` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`, while `defaultIP` (`IP-0251..IP-0255`) remains unaffected. -/
theorem ip_phys_0251_cosmology_sensitive :
    @PhysicalCosmologyPremisesII_II_Q25_Q26_DeCaritate.ip_phys_0251_incidental_biological_cosmological_framing
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q25_Q26_DeCaritate.ip_phys_0251_incidental_biological_cosmological_framing
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0251` .. `bridge_ip_0254`) -/

/-- Deductive bridge for `IP-0251`: loving God and neighbor under one formal ratio preserves unity of habit (`idemRe`) with conceptual distinction of acts (`differensRatione`) in `actusHumanus`. -/
theorem bridge_ip_0251_ratio_diligendi_idem_habitus
    {α : Type}
    (P : ImplicitPremisesII_II_Q25_Q26_DeCaritate) (D : DistinctioReEtRatione α)
    (dDei dProx : α) (ga : GenusActus)
    (hIP : P.ip_0251_unitas_habitus_et_ratio_diligendi)
    (hUni : P.ip_0251_unitas_habitus_et_ratio_diligendi →
      D.idemRe dDei dProx ∧ D.differensRatione dDei dProx ∧ ga = GenusActus.actusHumanus) :
    D.idemRe dDei dProx ∧ D.differensRatione dDei dProx ∧ ga ≠ GenusActus.actusHominis := by
  rcases hUni hIP with ⟨hRe, hRat, hga⟩
  rw [hga]
  exact ⟨hRe, hRat, by decide⟩

/-- Deductive bridge for `IP-0252`: charity as friendship of beatitude excludes irrational creatures `simpliciter` while admitting love for them `secundumQuid` (`distinguo_simpliciter_secundumQuid`). -/
theorem bridge_ip_0252_amicitia_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesII_II_Q25_Q26_DeCaritate) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0252_amicitia_beatitudinis_vs_concupiscentia)
    (hAm : P.ip_0252_amicitia_beatitudinis_vs_concupiscentia →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hAm hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

/-- Deductive bridge for `IP-0254`: the order of charity toward Principle and whole endures into patria while separating `inVia` from `comprehensorBeatus` under `supp_impl_poss`. -/
theorem bridge_ip_0254_ordo_caritatis_et_patria
    (P : ImplicitPremisesII_II_Q25_Q26_DeCaritate) (M : OrdoModalis) (st : StatusViae) (ordo : Prop)
    (hIP : P.ip_0254_ordo_ad_principium_et_pars_totum)
    (hOrd : P.ip_0254_ordo_ad_principium_et_pars_totum →
      st = StatusViae.comprehensorBeatus ∧ M.necessariumExSuppositione ordo) :
    st ≠ StatusViae.inVia ∧ M.possibile ordo := by
  rcases hOrd hIP with ⟨hst, hSupp⟩
  rw [hst]
  exact ⟨by decide, M.supp_impl_poss ordo hSupp⟩

end FormalSumma.ImplicitPremises.II_II_Q25_Q26_DeCaritate
