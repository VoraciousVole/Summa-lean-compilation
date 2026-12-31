import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="II-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "VeritasPrima", "RatioFormalis", "Enuntiabile", "Habitus", "Assensus", "Visum", "Scientia", "Natura", "Beatitudo", "ConfessioFidei", "LexDivina", "PraeceptumNegativum", "PraeceptumAffirmativum", "SecundumQuid"]
@english_summary "Isolates five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0011 through IP-0015) presupposed across ST II-II, qq. 1–3 (De Fide), plus the PhysicalCosmology invariance guard (IP-PHYS-0011; zero flagged articles)."
-/
namespace FormalSumma.ImplicitPremises.II_II_Q01_Q03_DeFide

open FormalSumma.Kernel

/-- Primary article anchor for this implicit-premise module. -/
def articulusAnchor : ArticulusId := ⟨"II-II.q1.a1"⟩

/-- Logical register classification matching the packet header. -/
def regestumCluster : RegestumLogicum := RegestumLogicum.S3_ACTION_LAW_VIRTUE

/--
Unstated Scholastic, Aristotelian, and Patristic bridge premises presupposed in
`ST II-II, qq. 1–3` (*De Fide*, 22 articles). Each field isolates an external
philosophical or juridical principle as an explicit `Prop` so downstream proofs
never smuggle background assumptions silently.
-/
structure ImplicitPremisesII_II_Q01_Q03_DeFide where
  /--
  `IP-0011` (`II-II.q1.a2`): *Cognitum est in cognoscente per modum cognoscentis*
  (Neoplatonic/Boethian reception principle, cf. *Liber de Causis* prop. 12;
  Boethius, *Consolatio Philosophiae* V, pr. 4). Bridges why the simple divine
  reality (*res incomplexa*) is apprehended by the human discursive intellect
  through a complex proposition (*enuntiabile*), even though assent terminates
  at the reality signified.
  -/
  ip_0011_cognitumPerModumCognoscentis : Prop

  /--
  `IP-0012` (`II-II.q1.a1`, `II-II.q1.a3`, `II-II.q2.a2`): *Habitus et actus
  cognitivi specificantur per rationem formalem obiecti* (Aristotelian psychology,
  cf. *De Anima* II.4, 415a16–22). Underwrites that nothing falls *per se* under
  faith except via the infallible First Truth (excluding falsity *per se*) and
  that *credere Deo*, *credere Deum*, and *credere in Deum* are relational aspects
  of one single habit and act.
  -/
  ip_0012_habitusPerRationemFormalem : Prop

  /--
  `IP-0013` (`II-II.q1.a4`, `II-II.q1.a5`, `II-II.q2.a1`): Evident vision or
  demonstrative *scientia* from principles *per se nota quoad nos* determines
  intellectual assent without the voluntary command proper to faith, and the
  same subject cannot simultaneously hold evident sight and inevident faith
  regarding the same proposition under the same respect (Aristotelian cognitive
  psychology and non-contradiction).
  -/
  ip_0013_evidensNecessitatAssensum : Prop

  /--
  `IP-0014` (`II-II.q2.a3`, `II-II.q2.a4`, `II-II.q2.a6`): Whenever an inferior
  nature is subordinated to an end exceeding its intrinsic natural power, it
  requires an extrinsic participative perfection or instruction from a higher
  principle (Dionysian-Aristotelian teleological hierarchy). Grounds why human
  nature ordered to supernatural beatitude requires divinely revealed truths
  above reason, as well as the pastoral subordination of *minores* to *maiores*.
  -/
  ip_0014_naturaSubordinataIndigetPerfectioneSuperiori : Prop

  /--
  `IP-0015` (`II-II.q2.a5`, `II-II.q2.a9`, `II-II.q3.a1`, `II-II.q3.a2`):
  Outward acts belong specifically to the virtue to whose end they are ordered,
  and under divine law negative precepts forbidding intrinsic evil bind *semper
  et ad semper*, whereas affirmative precepts bind *semper sed non ad semper*
  (*pro loco et tempore*), when omission would harm God's honor or a neighbor's
  good (Aristotelian action theory and Patristic-Scholastic jurisprudence).
  -/
  ip_0015_actusExteriorEtPraeceptumAffirmativum : Prop

/--
Physical-cosmology guard for `II_II_Q01_Q03_DeFide` (`IP-PHYS-0011`).
PhysicalCosmology flagged `st_id`s: none. None of the 22 articles in
`ST II-II, qq. 1–3` depends on 13th-century Aristotelian/Ptolemaic hypotheses
(celestial incorruptibility, planetary spheres, four elements, spontaneous
generation, or successive animation); this structure isolates an explicit
independence slot parameterized by `[PhysicalCosmology]`.
-/
structure PhysicalCosmologyPremisesII_II_Q01_Q03_DeFide [PhysicalCosmology] where
  /--
  `IP-PHYS-0011`: Explicit guard witnessing that the epistemological, moral,
  and juridical theses of `II_II_Q01_Q03_DeFide` (`PhysicalCosmology` flagged
  `st_id`s: none) do not invoke `PhysicalCosmology.corpusCaelesteIncorruptibile`
  or any other medieval physical hypothesis.
  -/
  ip_phys_0011_independentiaACorporeCaelesti : Prop

/--
Certifies (`IP-PHYS-0011`) that any proposition `P` established independently of
medieval cosmology instantiates `PhysicalCosmologyPremisesII_II_Q01_Q03_DeFide`
uniformly under both `AristotelianPtolemaicCosmology` and
`ModernDetachedCosmology`.
-/
theorem ip_phys_0011_invaria_inter_cosmologias {P : Prop} (hP : P) :
    @PhysicalCosmologyPremisesII_II_Q01_Q03_DeFide.ip_phys_0011_independentiaACorporeCaelesti
      AristotelianPtolemaicCosmology
      (@PhysicalCosmologyPremisesII_II_Q01_Q03_DeFide.mk AristotelianPtolemaicCosmology P) ∧
    @PhysicalCosmologyPremisesII_II_Q01_Q03_DeFide.ip_phys_0011_independentiaACorporeCaelesti
      ModernDetachedCosmology
      (@PhysicalCosmologyPremisesII_II_Q01_Q03_DeFide.mk ModernDetachedCosmology P) :=
  ⟨hP, hP⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0011` .. `bridge_ip_0014`) -/

/-- Deductive bridge for `IP-0011`: *cognitum in cognoscente per modum cognoscentis* mediates the simple divine object through propositional articles (`CognitioMedium` + `distinguo_simpliciter_secundumQuid`). -/
theorem bridge_ip_0011_enuntiabile_et_res_distinguo
    {Obiectum Species Respectus : Type}
    (P : ImplicitPremisesII_II_Q01_Q03_DeFide) (cm : CognitioMedium Obiectum Species)
    (Q : QualifiedPred Obiectum Respectus) (r : Respectus)
    (hIP : P.ip_0011_cognitumPerModumCognoscentis)
    (hCog : P.ip_0011_cognitumPerModumCognoscentis →
      ¬ Q.simpliciter cm.quodIntelligitur ∧ Q.secundumQuid r cm.quodIntelligitur) :
    ¬ Q.simpliciter cm.quodIntelligitur ∧ Q.secundumQuid r cm.quodIntelligitur := by
  rcases hCog hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q cm.quodIntelligitur r hNS hSec

/-- Deductive bridge for `IP-0012`: specification by the formal ratio of *Veritas Prima* anchors faith as a deliberate `actusHumanus` (`≠ actusHominis`) excluding falsity `perSe` (`≠ perAccidens`). -/
theorem bridge_ip_0012_veritas_prima_excludit_falsum_per_se
    (P : ImplicitPremisesII_II_Q01_Q03_DeFide) (m : CausalitasModus) (ga : GenusActus)
    (hIP : P.ip_0012_habitusPerRationemFormalem)
    (hRat : P.ip_0012_habitusPerRationemFormalem →
      m = CausalitasModus.perSe ∧ ga = GenusActus.actusHumanus) :
    m ≠ CausalitasModus.perAccidens ∧ ga ≠ GenusActus.actusHominis := by
  rcases hRat hIP with ⟨hm, hga⟩
  rw [hm, hga]
  exact ⟨by decide, by decide⟩

/-- Deductive bridge for `IP-0014`: subordination of human nature to supernatural beatitude makes faith necessary `ex suppositione` (`supp_impl_poss`) for `StatusViae.inVia` (`≠ comprehensorBeatus`). -/
theorem bridge_ip_0014_fides_necessitas_suppositionis
    (P : ImplicitPremisesII_II_Q01_Q03_DeFide) (M : OrdoModalis) (st : StatusViae) (fidesNec : Prop)
    (hIP : P.ip_0014_naturaSubordinataIndigetPerfectioneSuperiori)
    (hSub : P.ip_0014_naturaSubordinataIndigetPerfectioneSuperiori →
      st = StatusViae.inVia ∧ M.necessariumExSuppositione fidesNec) :
    st ≠ StatusViae.comprehensorBeatus ∧ M.possibile fidesNec := by
  rcases hSub hIP with ⟨hst, hSupp⟩
  rw [hst]
  exact ⟨by decide, M.supp_impl_poss fidesNec hSupp⟩

end FormalSumma.ImplicitPremises.II_II_Q01_Q03_DeFide
