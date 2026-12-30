import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q04_Q05_DeBeatitudine

/-!
@provenance st_id="I-II.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Delectatio", "Visio", "Comprehensio", "RectitudoVoluntatis", "Corpus", "StatusViae", "InVia", "ComprehensorBeatus", "AnimaSeparataBeata", "BonaExteriora", "SocietasAmicorum", "BonumUniversale", "Ratio", "Natura", "Gratia", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Adjudicated Lean 4 formalization of cluster I_II_Q04_Q05_DeBeatitudine (16 articles, ST I-II qq. 4-5) with explicit IP-0041..IP-0045 bridge premises, Kernel distinction/modal/metaphysical interfaces, non-bijective Disputatio resolution for I-II.q5.a8, and zero dependence on medieval PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.I_II_Q04_Q05_DeBeatitudine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q04_Q05_DeBeatitudine

/-! ## Adjudicated Cluster Vocabulary -/

/-- Degrees of human happiness distinguished across `ST I-II, qq. 4-5`. -/
inductive GradusBeatitudinis where
  | beatitudoImperfectaInVia
  | beatitudoPerfectaAnimaeSeparatae
  | beatitudoPerfectaComprehensoris
  deriving DecidableEq, Repr

/-- Four ways in which one thing may be required for another (`I-II.q4.a1`). -/
inductive ModusRequisiti where
  | utPraeambulum
  | utPerfectivum
  | utAdiuvansExtrinsecus
  | utConcomitans
  deriving DecidableEq, Repr

/-- Two senses of `comprehensio` distinguished in `I-II.q4.a3`. -/
inductive SensusComprehensionis where
  | inclusioInfiniti
  | apprehensioPraesentiaeFinis
  deriving DecidableEq, Repr

/-- Twofold temporal/causal order of rectitude of the will (`I-II.q4.a4`). -/
inductive OrdoRectitudinis where
  | antecedenter
  | concomitanter
  deriving DecidableEq, Repr

/-- Distinction between essential being (*esse*) and integral well-being (*bene esse*) (`I-II.q4.a5`, `a8`). -/
inductive ModusNecessitatisCorporis where
  | adEsse
  | adBeneEsse
  deriving DecidableEq, Repr

/-- Respects for inequality in happiness (`I-II.q5.a2`): object vs. subjective participation. -/
inductive RespectusDisparitatis where
  | exParteObiecti
  | exParteParticipationis
  deriving DecidableEq, Repr

/-- Dual consideration of the appetite for happiness (`I-II.q5.a8`): common notion vs. determinate object. -/
inductive RatioAppetitus where
  | communisRatio
  | specialisRatio
  deriving DecidableEq, Repr

/-- Respects for `QualifiedPred` separating participated imperfect from consummated perfect beatitude (`I-II.q5.a3`). -/
inductive RespectusBeatitudinis where
  | participatioImperfecta
  | consummatioPerfecta
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio* (up to 6 objections/replies in `I-II.q4.a5`, plus direct *Respondeo* reply in `I-II.q5.a8`). -/
inductive LocusDisputationis where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6
  | sc1
  | res1 | res2 | res3 | res4 | res5 | res6
  | respondeoDirecte
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each *Disputatio* resolution edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  | answeredDirectlyInRespondeo
  deriving DecidableEq, Repr

/-! ## Canonical `Ratio` Tokens & Kernel Ontology Instance -/

/-- Canonical `Ratio` token for the ultimate object of beatific vision. -/
def ratioEssentiaDivina : Ratio := ⟨"essentia divina ut obiectum visionis"⟩

/-- Canonical `Ratio` token for the created light of glory (*lumen gloriae*). -/
def ratioLumenGloria : Ratio := ⟨"lumen gloriae ut medium quo"⟩

/-- Canonical `Ratio` token for the general notion (*communis ratio*) of beatitude (`I-II.q5.a8`). -/
def ratioCommunisBeatitudinis : Ratio := ⟨"communis ratio beatitudinis"⟩

/-- Canonical `Ratio` token for the determinate object (*specialis ratio*) in which beatitude consists (`I-II.q5.a8`). -/
def ratioSpecialisBeatitudinis : Ratio := ⟨"specialis ratio beatitudinis"⟩

/-- Canonical `OntologiaPrima` over `GradusEntis` separating uncreated `actusPurusDeus` from created finite natures. -/
def ontologiaCanonGraduum : OntologiaPrima GradusEntis where
  gradus := id
  esseIdemCumEssentia g := g = .actusPurusDeus
  habetPotentiamPass g := g ≠ .actusPurusDeus
  materiaPrima g := g = .substantiaCompositaRationalis ∨ g = .substantiaCorporeaBruta
  formaSubstantialis g := g ≠ .accidensInhaerens ∧ g ≠ .speciesSacramentalisSineSubiecto
  aptitudoAdSubiectum g := g = .accidensInhaerens ∨ g = .speciesSacramentalisSineSubiecto
  inhaerentiaActualis g := g = .accidensInhaerens
  actusPurus_simplicitas x hx := by
    subst hx
    refine ⟨rfl, ?_, ?_⟩
    · intro h; exact h rfl
    · intro h
      rcases h with h | h <;> cases h
  accidens_aptitudo x hx := hx
  inhaerens_actualis x hx := hx
  species_sine_subiecto x hx := by
    subst hx
    intro h
    cases h

/-! ## Canonical Adjudicated State (`I_II_Q04_Q05_DeBeatitudineState`) -/

/--
Canonical, open carrier state for cluster `I_II_Q04_Q05_DeBeatitudine` (`ST I-II, qq. 4-5`).
Designed for direct instantiation over a faithful model `Ω₀` and minimal single-field
counterfeit mutations satisfying `Mutant M ∧ ¬ RespondeoBody M`.
-/
structure I_II_Q04_Q05_DeBeatitudineState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0041..IP-0045`). -/
  ip : ImplicitPremisesI_II_Q04_Q05_DeBeatitudine
  /-- Three-tier Thomistic modality separating absolute necessity, suppositional necessity, and fittingness. -/
  modalis : OrdoModalis
  /-- Kernel cognitive medium separation (*quod* vs. *quo intelligitur*) for beatific vision (`I-II.q4.a2`). -/
  visioMedium : CognitioMedium Ratio Ratio
  /-- Predicate marking the ultimate end attained in beatific vision. -/
  estUltimusFinis : Ratio → Prop
  /-- Qualified predication of beatitude across `StatusViae` (`I-II.q5.a3`). -/
  beatitudoQual : QualifiedPred StatusViae RespectusBeatitudinis
  /-- Real identity vs. conceptual distinction between `communis` and `specialis ratio` of beatitude (`I-II.q5.a8`). -/
  distRatioAppetitus : DistinctioReEtRatione Ratio
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  /-- Bijectivity status of an article's *Disputatio* (`False` for `I-II.q5.a8`). -/
  disputatioBiiectiva : ArticulusId → Prop

  -- Q4.a1: Delectatio
  delectatioRequiraturUtConcomitans : Prop
  delectatioEstEssentiaBeatitudinis : Prop
  delectatioSequiturVisionemPerSeAccidens : Prop
  -- Q4.a2: Visio vs. Delectatio
  visioPrincipaliorDelectatione : Prop
  visioAttingitSubstantiamObiecti : Prop
  delectatioEstQuietatioVoluntatisInViso : Prop
  -- Q4.a3: Comprehensio
  comprehensioRequiratur : SensusComprehensionis → Prop
  comprehensioOpponiturDistantiaeSpei : Prop
  -- Q4.a4: Rectitudo voluntatis
  rectitudoVoluntatisRequiratur : OrdoRectitudinis → Prop
  rectitudoNecessariaExSuppositione : Prop
  -- Q4.a5: Corpus
  corpusRequiraturInImperfecta : Prop
  corpusRequiraturInPerfecta : ModusNecessitatisCorporis → Prop
  animaSeparataHabetBeatitudinemEssentialem : Prop
  -- Q4.a6: Perfectio corporis
  perfectioCorporisInImperfecta : Prop
  perfectioCorporisAntecedensInPerfecta : Prop
  perfectioCorporisConsequensPerRedundantiam : Prop
  perfectioCorporisEstEssentiaBeatitudinis : Prop
  -- Q4.a7: Bona exteriora
  bonaExterioraInstrumentaliterInImperfecta : Prop
  bonaExterioraEstEssentiaInImperfecta : Prop
  bonaExterioraNecessariaInPerfecta : Prop
  -- Q4.a8: Societas amicorum
  societasAmicorumNecessariaInImperfecta : Prop
  societasAmicorumNecessariaInPerfecta : ModusNecessitatisCorporis → Prop
  -- Q5.a1: Consecutio beatitudinis
  homoCapaxBoniUniversalis : Prop
  homoPotestBeatitudinemConsequi : Prop
  -- Q5.a2: Inaequalitas beatitudinis
  beatiorAlio : RespectusDisparitatis → Prop
  -- Q5.a3: Beatitudo in hac vita
  beatitudoPerfectaInHacVita : Prop
  beatitudoImperfectaInHacVita : Prop
  vitaPraesensSubiectaMalisEtMutabilitati : Prop
  -- Q5.a4: Inamissibilitas
  beatitudoAmissibilis : GradusBeatitudinis → Prop
  visioEssentiaeDivinaeStabilitVoluntatem : Prop
  -- Q5.a5: Per sua naturalia
  consecutioPerNaturalia : GradusBeatitudinis → Prop
  visioDivinaSuperatProportionemNaturaeCreatae : Prop
  -- Q5.a6: Per actionem superioris creaturae
  consecutioPerCreaturamSuperiorem : GradusBeatitudinis → Prop
  beatitudoPerfectaImmediateASoloDeo : Prop
  -- Q5.a7: Bona opera
  bonaOperaRequirunturAdFinem : Prop
  bonaOperaNecessariaExSuppositione : Prop
  bonaOperaNecessariaAbsolute : Prop
  deusPotestConferreSineOperibusPraecedentibus : Prop
  -- Q5.a8: Appetitus beatitudinis
  omnesAppetuntBeatitudinem : RatioAppetitus → Prop

/-! ## Explicit IP Conjunction & Shared Disputatio Helpers -/

/-- Conjunction of all five core Scholastic/Aristotelian/Patristic bridge premises (`IP-0041`..`IP-0045`). -/
def allCoreIP (ip : ImplicitPremisesI_II_Q04_Q05_DeBeatitudine) : Prop :=
  ip.IP_0041_primatus_visionis_et_concomitantia_delectationis ∧
  ip.IP_0042_rectitudo_voluntatis_antecedens_et_concomitans ∧
  ip.IP_0043_duplex_beatitudo_imperfecta_et_perfecta ∧
  ip.IP_0044_capax_boni_universalis_et_ratio_appetitus ∧
  ip.IP_0045_disproportio_naturae_creatae_ad_visionem

/-- Standard bijective 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q04_Q05_DeBeatitudineState) (stId : String) : Prop :=
  M.disputatioBiiectiva ⟨stId⟩ ∧
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-! ## Article-Level Core Clauses Composing `RespondeoBody` -/

/-- `I-II.q4.a1` core doctrinal clause: delight is required as a concomitant perfection, not the essence. -/
def clause_q4_a1 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0041_primatus_visionis_et_concomitantia_delectationis →
    M.delectatioRequiraturUtConcomitans ∧
    ¬ M.delectatioEstEssentiaBeatitudinis ∧
    M.delectatioSequiturVisionemPerSeAccidens) ∧
  disputatio_3obj_refuted M "I-II.q4.a1"

/-- `I-II.q4.a2` core doctrinal clause: intellectual vision ranks before delight (`IP-0041`). -/
def clause_q4_a2 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0041_primatus_visionis_et_concomitantia_delectationis →
    M.visioPrincipaliorDelectatione ∧
    M.visioAttingitSubstantiamObiecti ∧
    M.delectatioEstQuietatioVoluntatisInViso ∧
    M.estUltimusFinis M.visioMedium.quodIntelligitur) ∧
  M.disputatioBiiectiva ⟨"I-II.q4.a2"⟩ ∧
  M.disputatioEdge ⟨"I-II.q4.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q4.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q4.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q4.a3` core doctrinal clause: comprehension as real attainment without infinite inclusion. -/
def clause_q4_a3 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0041_primatus_visionis_et_concomitantia_delectationis →
    ¬ M.comprehensioRequiratur .inclusioInfiniti ∧
    M.comprehensioRequiratur .apprehensioPraesentiaeFinis ∧
    M.comprehensioOpponiturDistantiaeSpei) ∧
  M.disputatioBiiectiva ⟨"I-II.q4.a3"⟩ ∧
  M.disputatioEdge ⟨"I-II.q4.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q4.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q4.a3"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q4.a4` core doctrinal clause: rectitude of will required antecedently and concomitantly (`IP-0042`). -/
def clause_q4_a4 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0042_rectitudo_voluntatis_antecedens_et_concomitans →
    M.rectitudoVoluntatisRequiratur .antecedenter ∧
    M.rectitudoVoluntatisRequiratur .concomitanter ∧
    M.rectitudoNecessariaExSuppositione ∧
    M.modalis.necessariumExSuppositione M.rectitudoNecessariaExSuppositione) ∧
  disputatio_3obj_refuted M "I-II.q4.a4"

/-- `I-II.q4.a5` core doctrinal clause: body required in imperfect happiness, and *ad bene esse* in perfect beatitude (`IP-0043`). -/
def clause_q4_a5 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0043_duplex_beatitudo_imperfecta_et_perfecta →
    M.corpusRequiraturInImperfecta ∧
    ¬ M.corpusRequiraturInPerfecta .adEsse ∧
    M.corpusRequiraturInPerfecta .adBeneEsse ∧
    M.animaSeparataHabetBeatitudinemEssentialem) ∧
  M.disputatioBiiectiva ⟨"I-II.q4.a5"⟩ ∧
  M.disputatioEdge ⟨"I-II.q4.a5"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q4.a5"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q4.a5"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q4.a5"⟩ .res4 .obj4 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q4.a5"⟩ .res5 .obj5 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q4.a5"⟩ .res6 .obj6 .refutedPremise

/-- `I-II.q4.a6` core doctrinal clause: bodily perfection required dispositively and by *redundantia*. -/
def clause_q4_a6 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0043_duplex_beatitudo_imperfecta_et_perfecta →
    M.perfectioCorporisInImperfecta ∧
    M.perfectioCorporisAntecedensInPerfecta ∧
    M.perfectioCorporisConsequensPerRedundantiam ∧
    ¬ M.perfectioCorporisEstEssentiaBeatitudinis) ∧
  disputatio_3obj_refuted M "I-II.q4.a6"

/-- `I-II.q4.a7` core doctrinal clause: external goods instrumental in this life, unnecessary in perfect beatitude. -/
def clause_q4_a7 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0043_duplex_beatitudo_imperfecta_et_perfecta →
    M.bonaExterioraInstrumentaliterInImperfecta ∧
    ¬ M.bonaExterioraEstEssentiaInImperfecta ∧
    ¬ M.bonaExterioraNecessariaInPerfecta) ∧
  disputatio_3obj_refuted M "I-II.q4.a7"

/-- `I-II.q4.a8` core doctrinal clause: fellowship of friends required in imperfect happiness, *ad bene esse* in perfect beatitude. -/
def clause_q4_a8 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0043_duplex_beatitudo_imperfecta_et_perfecta →
    M.societasAmicorumNecessariaInImperfecta ∧
    ¬ M.societasAmicorumNecessariaInPerfecta .adEsse ∧
    M.societasAmicorumNecessariaInPerfecta .adBeneEsse) ∧
  disputatio_3obj_refuted M "I-II.q4.a8"

/-- `I-II.q5.a1` core doctrinal clause: man is capable of attaining happiness (`IP-0044`). -/
def clause_q5_a1 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0044_capax_boni_universalis_et_ratio_appetitus →
    M.homoCapaxBoniUniversalis ∧
    M.homoPotestBeatitudinemConsequi) ∧
  disputatio_3obj_refuted M "I-II.q5.a1"

/-- `I-II.q5.a2` core doctrinal clause: inequality in happiness *ex parte participationis*, not *ex parte obiecti*. -/
def clause_q5_a2 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0044_capax_boni_universalis_et_ratio_appetitus →
    ¬ M.beatiorAlio .exParteObiecti ∧
    M.beatiorAlio .exParteParticipationis) ∧
  disputatio_3obj_refuted M "I-II.q5.a2"

/-- `I-II.q5.a3` core doctrinal clause: imperfect participated happiness in this life, never perfect beatitude. -/
def clause_q5_a3 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0043_duplex_beatitudo_imperfecta_et_perfecta →
    ¬ M.beatitudoPerfectaInHacVita ∧
    M.beatitudoImperfectaInHacVita ∧
    M.vitaPraesensSubiectaMalisEtMutabilitati ∧
    ¬ M.beatitudoQual.simpliciter .inVia ∧
    M.beatitudoQual.secundumQuid .participatioImperfecta .inVia) ∧
  disputatio_3obj_refuted M "I-II.q5.a3"

/-- `I-II.q5.a4` core doctrinal clause: imperfect happiness is amissible, perfect beatitude is inamissible. -/
def clause_q5_a4 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0043_duplex_beatitudo_imperfecta_et_perfecta →
    M.beatitudoAmissibilis .beatitudoImperfectaInVia ∧
    ¬ M.beatitudoAmissibilis .beatitudoPerfectaAnimaeSeparatae ∧
    ¬ M.beatitudoAmissibilis .beatitudoPerfectaComprehensoris ∧
    M.visioEssentiaeDivinaeStabilitVoluntatem) ∧
  disputatio_3obj_refuted M "I-II.q5.a4"

/-- `I-II.q5.a5` core doctrinal clause: natural powers suffice for imperfect happiness, never for perfect beatitude (`IP-0045`). -/
def clause_q5_a5 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0045_disproportio_naturae_creatae_ad_visionem →
    M.consecutioPerNaturalia .beatitudoImperfectaInVia ∧
    ¬ M.consecutioPerNaturalia .beatitudoPerfectaAnimaeSeparatae ∧
    ¬ M.consecutioPerNaturalia .beatitudoPerfectaComprehensoris ∧
    M.visioDivinaSuperatProportionemNaturaeCreatae) ∧
  disputatio_3obj_refuted M "I-II.q5.a5"

/-- `I-II.q5.a6` core doctrinal clause: perfect beatitude cannot be caused by any higher creature, only immediately by God (`IP-0045`). -/
def clause_q5_a6 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0045_disproportio_naturae_creatae_ad_visionem →
    M.consecutioPerCreaturamSuperiorem .beatitudoImperfectaInVia ∧
    ¬ M.consecutioPerCreaturamSuperiorem .beatitudoPerfectaAnimaeSeparatae ∧
    ¬ M.consecutioPerCreaturamSuperiorem .beatitudoPerfectaComprehensoris ∧
    M.beatitudoPerfectaImmediateASoloDeo) ∧
  disputatio_3obj_refuted M "I-II.q5.a6"

/-- `I-II.q5.a7` core doctrinal clause: good works required *ex suppositione* by divine ordination, not *absolute* (`IP-0042`). -/
def clause_q5_a7 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0042_rectitudo_voluntatis_antecedens_et_concomitans →
    M.bonaOperaRequirunturAdFinem ∧
    M.bonaOperaNecessariaExSuppositione ∧
    M.modalis.necessariumExSuppositione M.bonaOperaRequirunturAdFinem ∧
    ¬ M.bonaOperaNecessariaAbsolute ∧
    M.deusPotestConferreSineOperibusPraecedentibus) ∧
  disputatio_3obj_refuted M "I-II.q5.a7"

/-- `I-II.q5.a8` core doctrinal clause (non-bijective *Disputatio*): all desire happiness under `communisRatio`, not under `specialisRatio` (`IP-0044`). -/
def clause_q5_a8 (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  (M.ip.IP_0044_capax_boni_universalis_et_ratio_appetitus →
    M.omnesAppetuntBeatitudinem .communisRatio ∧
    ¬ M.omnesAppetuntBeatitudinem .specialisRatio ∧
    M.distRatioAppetitus.idemRe ratioCommunisBeatitudinis ratioSpecialisBeatitudinis ∧
    M.distRatioAppetitus.differensRatione ratioCommunisBeatitudinis ratioSpecialisBeatitudinis) ∧
  ¬ M.disputatioBiiectiva ⟨"I-II.q5.a8"⟩ ∧
  M.disputatioEdge ⟨"I-II.q5.a8"⟩ .respondeoDirecte .obj1 .answeredDirectlyInRespondeo ∧
  M.disputatioEdge ⟨"I-II.q5.a8"⟩ .res1 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q5.a8"⟩ .res2 .obj3 .refutedPremise

/-! ## Master Cluster Body (`RespondeoBody`) -/

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 16 articles of
`ST I-II, qq. 4-5` together with non-bijective *Disputatio* soundness (`I-II.q5.a8`)
and explicit `IP-0041..IP-0045` bridge premises.
-/
def RespondeoBody (M : I_II_Q04_Q05_DeBeatitudineState) : Prop :=
  allCoreIP M.ip ∧
  clause_q4_a1 M ∧
  clause_q4_a2 M ∧
  clause_q4_a3 M ∧
  clause_q4_a4 M ∧
  clause_q4_a5 M ∧
  clause_q4_a6 M ∧
  clause_q4_a7 M ∧
  clause_q4_a8 M ∧
  clause_q5_a1 M ∧
  clause_q5_a2 M ∧
  clause_q5_a3 M ∧
  clause_q5_a4 M ∧
  clause_q5_a5 M ∧
  clause_q5_a6 M ∧
  clause_q5_a7 M ∧
  clause_q5_a8 M

/-! ## Question 4: De his quae exiguntur ad beatitudinem (`I-II.q4.a1` – `I-II.q4.a8`) -/

/--
@provenance st_id="I-II.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Delectatio", "Visio", "PerSe", "PerAccidens"]
@english_summary "Delight (delectatio) is required for happiness not as its essence, but as a concomitant perfection (per se accidens) following the intellectual attainment of the ultimate good (IP-0041). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q4_a1 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.delectatioRequiraturUtConcomitans ∧
    ¬ M.delectatioEstEssentiaBeatitudinis ∧
    M.delectatioSequiturVisionemPerSeAccidens ∧
    disputatio_3obj_refuted M "I-II.q4.a1" := by
  have ⟨hIP41, _, _, _, _⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.1
  have ⟨hConc, hNotEss, hPerSe⟩ := hCore hIP41
  exact ⟨hConc, hNotEss, hPerSe, hDisp⟩

/--
@provenance st_id="I-II.q4.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Visio", "Delectatio", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Vision (visio) ranks before delight in happiness because vision attains the very substance of the ultimate object (CognitioMedium quodIntelligitur), whereas delight is the resting of the will in the object already attained (IP-0041). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q4_a2 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.visioPrincipaliorDelectatione ∧
    M.visioAttingitSubstantiamObiecti ∧
    M.delectatioEstQuietatioVoluntatisInViso ∧
    M.estUltimusFinis M.visioMedium.quodIntelligitur ∧
    M.disputatioBiiectiva ⟨"I-II.q4.a2"⟩ ∧
    M.disputatioEdge ⟨"I-II.q4.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q4.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q4.a2"⟩ .res3 .obj3 .refutedPremise := by
  have ⟨hIP41, _, _, _, _⟩ := hB.1
  have ⟨hCore, hBij, hR1, hR2, hR3⟩ := hB.2.2.1
  have ⟨hPrinc, hAtt, hQuiet, hFin⟩ := hCore hIP41
  have hFinMedium :=
    M.ip.bridge_IP_0041_visio_medium hIP41 M.visioMedium M.estUltimusFinis hFin
  exact ⟨hPrinc, hAtt, hQuiet, hFinMedium, hBij, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q4.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Comprehensio", "Visio", "Simpliciter", "SecundumQuid"]
@english_summary "Comprehension (comprehensio) is necessary for happiness not as infinite inclusion of the divine essence (denied to creatures), but as real presence and attainment of the end opposing the distance of hope (IP-0041). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q4_a3 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    ¬ M.comprehensioRequiratur .inclusioInfiniti ∧
    M.comprehensioRequiratur .apprehensioPraesentiaeFinis ∧
    M.comprehensioOpponiturDistantiaeSpei ∧
    M.disputatioBiiectiva ⟨"I-II.q4.a3"⟩ ∧
    M.disputatioEdge ⟨"I-II.q4.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q4.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q4.a3"⟩ .res3 .obj3 .refutedPremise := by
  have ⟨hIP41, _, _, _, _⟩ := hB.1
  have ⟨hCore, hBij, hR1, hR2, hR3⟩ := hB.2.2.2.1
  have ⟨hNoInf, hPraes, hSpes⟩ := hCore hIP41
  exact ⟨hNoInf, hPraes, hSpes, hBij, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q4.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "RectitudoVoluntatis", "Ratio", "NecessariumExSuppositione"]
@english_summary "Rectitude of the will (rectitudo voluntatis) is required for happiness both antecedently as ordered disposition toward the end and concomitantly in the beatific vision, holding with suppositional necessity and possibility via OrdoModalis (IP-0042). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q4_a4 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.rectitudoVoluntatisRequiratur .antecedenter ∧
    M.rectitudoVoluntatisRequiratur .concomitanter ∧
    M.modalis.necessariumExSuppositione M.rectitudoNecessariaExSuppositione ∧
    M.modalis.possibile M.rectitudoNecessariaExSuppositione ∧
    disputatio_3obj_refuted M "I-II.q4.a4" := by
  have ⟨_, hIP42, _, _, _⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1
  have ⟨hAnt, hConc, _, hSupp⟩ := hCore hIP42
  have hPoss :=
    M.ip.bridge_IP_0042_rectitudo_modalis hIP42 M.modalis M.rectitudoNecessariaExSuppositione hSupp
  exact ⟨hAnt, hConc, hSupp, hPoss, hDisp⟩

/--
@provenance st_id="I-II.q4.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Corpus", "AnimaSeparataBeata", "StatusViae", "Simpliciter", "SecundumQuid"]
@english_summary "The body is necessary for imperfect earthly happiness; for perfect beatitude it is not required for essential being (ad esse, possessed by the separated soul), yet is required ad bene esse for the complete perfection of the human composite (IP-0043). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:DISTINGUISHED_SECUNDUM_QUID; RES_5->OBJ_5:REFUTED_PREMISE; RES_6->OBJ_6:REFUTED_PREMISE]"
-/
theorem thm_I_II_q4_a5 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.corpusRequiraturInImperfecta ∧
    ¬ M.corpusRequiraturInPerfecta .adEsse ∧
    M.corpusRequiraturInPerfecta .adBeneEsse ∧
    M.animaSeparataHabetBeatitudinemEssentialem ∧
    M.disputatioBiiectiva ⟨"I-II.q4.a5"⟩ ∧
    M.disputatioEdge ⟨"I-II.q4.a5"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q4.a5"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q4.a5"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q4.a5"⟩ .res4 .obj4 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q4.a5"⟩ .res5 .obj5 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q4.a5"⟩ .res6 .obj6 .refutedPremise := by
  have ⟨_, _, hIP43, _, _⟩ := hB.1
  have ⟨hCore, hBij, hR1, hR2, hR3, hR4, hR5, hR6⟩ := hB.2.2.2.2.2.1
  have ⟨hImp, hNoEsse, hBene, hSep⟩ := hCore hIP43
  exact ⟨hImp, hNoEsse, hBene, hSep, hBij, hR1, hR2, hR3, hR4, hR5, hR6⟩

/--
@provenance st_id="I-II.q4.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Corpus", "Natura", "Esse"]
@english_summary "Perfection of the body is necessary for imperfect happiness (lest bodily defect impede operation), and in perfect beatitude both dispositively so the body does not weigh down the soul and consequently by overflow (redundantia), without forming the essence of beatitude (IP-0043). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q4_a6 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.perfectioCorporisInImperfecta ∧
    M.perfectioCorporisAntecedensInPerfecta ∧
    M.perfectioCorporisConsequensPerRedundantiam ∧
    ¬ M.perfectioCorporisEstEssentiaBeatitudinis ∧
    disputatio_3obj_refuted M "I-II.q4.a6" := by
  have ⟨_, _, hIP43, _, _⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.1
  have ⟨hImp, hAnt, hRed, hNotEss⟩ := hCore hIP43
  exact ⟨hImp, hAnt, hRed, hNotEss, hDisp⟩

/--
@provenance st_id="I-II.q4.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "BonaExteriora", "Corpus", "Natura"]
@english_summary "External goods are required instrumentally for imperfect earthly happiness (never as its essence), and are wholly unnecessary in perfect beatitude where God alone suffices (IP-0043). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q4_a7 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.bonaExterioraInstrumentaliterInImperfecta ∧
    ¬ M.bonaExterioraEstEssentiaInImperfecta ∧
    ¬ M.bonaExterioraNecessariaInPerfecta ∧
    disputatio_3obj_refuted M "I-II.q4.a7" := by
  have ⟨_, _, hIP43, _, _⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.1
  have ⟨hInst, hNotEss, hNotPerf⟩ := hCore hIP43
  exact ⟨hInst, hNotEss, hNotPerf, hDisp⟩

/--
@provenance st_id="I-II.q4.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "SocietasAmicorum", "BonaExteriora", "Simpliciter"]
@english_summary "The fellowship of friends is required for imperfect happiness in this life to exercise virtuous action; in perfect beatitude it is not necessary ad esse (God alone satisfying the soul) but accompanies it ad bene esse (IP-0043). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q4_a8 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.societasAmicorumNecessariaInImperfecta ∧
    ¬ M.societasAmicorumNecessariaInPerfecta .adEsse ∧
    M.societasAmicorumNecessariaInPerfecta .adBeneEsse ∧
    disputatio_3obj_refuted M "I-II.q4.a8" := by
  have ⟨_, _, hIP43, _, _⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.1
  have ⟨hImp, hNoEsse, hBene⟩ := hCore hIP43
  exact ⟨hImp, hNoEsse, hBene, hDisp⟩

/-! ## Question 5: De adeptione beatitudinis (`I-II.q5.a1` – `I-II.q5.a8`) -/

/--
@provenance st_id="I-II.q5.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "BonumUniversale", "Ratio", "Possibile"]
@english_summary "Because the rational creature is capax boni universalis (capable of apprehending and desiring the universal and perfect good), man can attain happiness (IP-0044). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q5_a1 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.homoCapaxBoniUniversalis ∧
    M.homoPotestBeatitudinemConsequi ∧
    disputatio_3obj_refuted M "I-II.q5.a1" := by
  have ⟨_, _, _, hIP44, _⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.1
  have ⟨hCap, hCons⟩ := hCore hIP44
  exact ⟨hCap, hCons, hDisp⟩

/--
@provenance st_id="I-II.q5.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "BonumUniversale", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "One man cannot be happier than another ex parte obiecti (since the Sovereign Good is identically one), yet one can be happier than another ex parte participationis according to diverse disposition and enjoyment (IP-0044). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q5_a2 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    ¬ M.beatiorAlio .exParteObiecti ∧
    M.beatiorAlio .exParteParticipationis ∧
    disputatio_3obj_refuted M "I-II.q5.a2" := by
  have ⟨_, _, _, hIP44, _⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hNoObj, hPart⟩ := hCore hIP44
  exact ⟨hNoObj, hPart, hDisp⟩

/--
@provenance st_id="I-II.q5.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "StatusViae", "InVia", "Simpliciter", "SecundumQuid"]
@english_summary "True and perfect beatitude cannot be had in this life (simpliciter denied for StatusViae.inVia), because mortal life remains subject to evils and mutability; only an imperfect participation is had secundum quid (IP-0043). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q5_a3 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    ¬ M.beatitudoPerfectaInHacVita ∧
    M.beatitudoImperfectaInHacVita ∧
    M.vitaPraesensSubiectaMalisEtMutabilitati ∧
    ¬ M.beatitudoQual.simpliciter .inVia ∧
    M.beatitudoQual.secundumQuid .participatioImperfecta .inVia ∧
    disputatio_3obj_refuted M "I-II.q5.a3" := by
  have ⟨_, _, hIP43, _, _⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hNoPerf, hImp, hMal, hNonSimp, hSec⟩ := hCore hIP43
  have ⟨hDistSimp, hDistSec⟩ :=
    M.ip.bridge_IP_0043_duplex_beatitudo hIP43 M.beatitudoQual .inVia .participatioImperfecta hNonSimp hSec
  exact ⟨hNoPerf, hImp, hMal, hDistSimp, hDistSec, hDisp⟩

/--
@provenance st_id="I-II.q5.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "ComprehensorBeatus", "AnimaSeparataBeata", "InVia", "Visio"]
@english_summary "Imperfect earthly happiness can be lost, whereas perfect beatitude once possessed (both in the separated soul and the risen comprehensor) is inamissible because clear vision of the Divine Essence stabilizes the will (IP-0043). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q5_a4 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.beatitudoAmissibilis .beatitudoImperfectaInVia ∧
    ¬ M.beatitudoAmissibilis .beatitudoPerfectaAnimaeSeparatae ∧
    ¬ M.beatitudoAmissibilis .beatitudoPerfectaComprehensoris ∧
    M.visioEssentiaeDivinaeStabilitVoluntatem ∧
    disputatio_3obj_refuted M "I-II.q5.a4" := by
  have ⟨_, _, hIP43, _, _⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hImp, hSep, hComp, hStab⟩ := hCore hIP43
  exact ⟨hImp, hSep, hComp, hStab, hDisp⟩

/--
@provenance st_id="I-II.q5.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Natura", "Gratia", "ActusPurus", "Esse", "Essentia"]
@english_summary "Man can acquire imperfect happiness by his natural powers, but cannot attain perfect beatitude per sua naturalia because the vision of God (ActusPurus where esse equals essentia) exceeds the natural proportion of every created intellect (IP-0045). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q5_a5 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.consecutioPerNaturalia .beatitudoImperfectaInVia ∧
    ¬ M.consecutioPerNaturalia .beatitudoPerfectaAnimaeSeparatae ∧
    ¬ M.consecutioPerNaturalia .beatitudoPerfectaComprehensoris ∧
    M.visioDivinaSuperatProportionemNaturaeCreatae ∧
    ontologiaCanonGraduum.esseIdemCumEssentia .actusPurusDeus ∧
    disputatio_3obj_refuted M "I-II.q5.a5" := by
  have ⟨_, _, _, _, hIP45⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hImp, hNoSep, hNoComp, hSup⟩ := hCore hIP45
  have ⟨hDeusEsse, _, _⟩ :=
    M.ip.bridge_IP_0045_natura_gratia hIP45 ontologiaCanonGraduum .actusPurusDeus rfl
  exact ⟨hImp, hNoSep, hNoComp, hSup, hDeusEsse, hDisp⟩

/--
@provenance st_id="I-II.q5.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Natura", "Gratia", "ActusPurus"]
@english_summary "While a higher creature may assist man toward imperfect earthly happiness, no created substance can bestow perfect beatitude, which exceeds all created natural laws and is conferred immediately by God alone (IP-0045). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q5_a6 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.consecutioPerCreaturamSuperiorem .beatitudoImperfectaInVia ∧
    ¬ M.consecutioPerCreaturamSuperiorem .beatitudoPerfectaAnimaeSeparatae ∧
    ¬ M.consecutioPerCreaturamSuperiorem .beatitudoPerfectaComprehensoris ∧
    M.beatitudoPerfectaImmediateASoloDeo ∧
    ¬ ontologiaCanonGraduum.habetPotentiamPass .actusPurusDeus ∧
    disputatio_3obj_refuted M "I-II.q5.a6" := by
  have ⟨_, _, _, _, hIP45⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hImp, hNoSep, hNoComp, hSoloDeo⟩ := hCore hIP45
  have ⟨_, hNoPass, _⟩ :=
    M.ip.bridge_IP_0045_natura_gratia hIP45 ontologiaCanonGraduum .actusPurusDeus rfl
  exact ⟨hImp, hNoSep, hNoComp, hSoloDeo, hNoPass, hDisp⟩

/--
@provenance st_id="I-II.q5.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "RectitudoVoluntatis", "NecessariumExSuppositione", "Possibile", "Gratia"]
@english_summary "Good works are necessary for attaining beatitude from God ex suppositione of the divine order for rational agents with free will (implying possibility via OrdoModalis), not with absolute necessity since God can confer beatitude without prior works (IP-0042). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q5_a7 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.bonaOperaRequirunturAdFinem ∧
    M.bonaOperaNecessariaExSuppositione ∧
    M.modalis.necessariumExSuppositione M.bonaOperaRequirunturAdFinem ∧
    M.modalis.possibile M.bonaOperaRequirunturAdFinem ∧
    ¬ M.bonaOperaNecessariaAbsolute ∧
    M.deusPotestConferreSineOperibusPraecedentibus ∧
    disputatio_3obj_refuted M "I-II.q5.a7" := by
  have ⟨_, hIP42, _, _, _⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hReq, hExSupp, hModSupp, hNoAbs, hSine⟩ := hCore hIP42
  have hModPoss :=
    M.ip.bridge_IP_0042_rectitudo_modalis hIP42 M.modalis M.bonaOperaRequirunturAdFinem hModSupp
  exact ⟨hReq, hExSupp, hModSupp, hModPoss, hNoAbs, hSine, hDisp⟩

/--
@provenance st_id="I-II.q5.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "BonumUniversale", "Ratio", "IdemRe", "DifferensRatione", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio article (3 OBJ, 1 SC, 2 RES): every man desires happiness under its communis ratio (complete fulfillment of the will), whereas not every man desires it under its specialis ratio (the determinate reality in which it consists); OBJ_1 is answered directly in the Respondeo, RES_1 distinguishes OBJ_2 secundum quid, and RES_2 refutes OBJ_3 (IP-0044). [RES_1->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_3:REFUTED_PREMISE | DirectResp:OBJ_1]"
-/
theorem thm_I_II_q5_a8 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    M.omnesAppetuntBeatitudinem .communisRatio ∧
    ¬ M.omnesAppetuntBeatitudinem .specialisRatio ∧
    M.distRatioAppetitus.idemRe ratioCommunisBeatitudinis ratioSpecialisBeatitudinis ∧
    M.distRatioAppetitus.differensRatione ratioCommunisBeatitudinis ratioSpecialisBeatitudinis ∧
    ¬ M.disputatioBiiectiva ⟨"I-II.q5.a8"⟩ ∧
    M.disputatioEdge ⟨"I-II.q5.a8"⟩ .respondeoDirecte .obj1 .answeredDirectlyInRespondeo ∧
    M.disputatioEdge ⟨"I-II.q5.a8"⟩ .res1 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q5.a8"⟩ .res2 .obj3 .refutedPremise := by
  have ⟨_, _, _, hIP44, _⟩ := hB.1
  have ⟨hCore, hNonBij, hDir, hR1, hR2⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  have ⟨hComm, hNoSpec, hIdem, hDiff⟩ := hCore hIP44
  have hDist :=
    M.ip.bridge_IP_0044_ratio_appetitus hIP44 M.distRatioAppetitus
      ratioCommunisBeatitudinis ratioSpecialisBeatitudinis hIdem hDiff
  exact ⟨hComm, hNoSpec, hDist.1, hDist.2, hNonBij, hDir, hR1, hR2⟩

/-! ## Landmark Many-to-Many & Physics-Invariance Theorems -/

/--
Landmark non-bijective *Disputatio* resolution for `I-II.q5.a8`:
Certifies both the non-bijective edge structure (`DirectResp:OBJ_1`, `RES_1->OBJ_2`, `RES_2->OBJ_3`)
and the `DistinctioReEtRatione` separation between `communisRatio` and `specialisRatio`.
-/
theorem disputatio_I_II_q5_a8_non_bijective (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    ¬ M.disputatioBiiectiva ⟨"I-II.q5.a8"⟩ ∧
    M.disputatioEdge ⟨"I-II.q5.a8"⟩ .respondeoDirecte .obj1 .answeredDirectlyInRespondeo ∧
    M.disputatioEdge ⟨"I-II.q5.a8"⟩ .res1 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q5.a8"⟩ .res2 .obj3 .refutedPremise ∧
    M.omnesAppetuntBeatitudinem .communisRatio ∧
    ¬ M.omnesAppetuntBeatitudinem .specialisRatio := by
  have h8 := thm_I_II_q5_a8 M hB
  exact ⟨h8.2.2.2.2.1, h8.2.2.2.2.2.1, h8.2.2.2.2.2.2.1, h8.2.2.2.2.2.2.2, h8.1, h8.2.1⟩

/--
Physics-invariance certificate for `I-II.q4.a5` and `I-II.q4.a6`:
Demonstrates that Aquinas's doctrines on the body and bodily perfection in imperfect and
perfect beatitude hold identically under any `PhysicalCosmology` instance (including
`ModernDetachedCosmology` where `IP_PHYS_0041` is false).
-/
theorem disputatio_I_II_q4_a5_a6_physics_invariant
    [C : PhysicalCosmology]
    (_Pphys : @PhysicalCosmologyPremisesI_II_Q04_Q05_DeBeatitudine C)
    (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    (M.corpusRequiraturInImperfecta ∧
      ¬ M.corpusRequiraturInPerfecta .adEsse ∧
      M.corpusRequiraturInPerfecta .adBeneEsse) ∧
    (M.perfectioCorporisAntecedensInPerfecta ∧
      M.perfectioCorporisConsequensPerRedundantiam ∧
      ¬ M.perfectioCorporisEstEssentiaBeatitudinis) := by
  have h5 := thm_I_II_q4_a5 M hB
  have h6 := thm_I_II_q4_a6 M hB
  exact ⟨⟨h5.1, h5.2.1, h5.2.2.1⟩, ⟨h6.2.1, h6.2.2.1, h6.2.2.2.1⟩⟩

/-- Aggregate certificate linking all 16 article theorems of `I_II_Q04_Q05_DeBeatitudine`. -/
theorem thm_cluster_all_16 (M : I_II_Q04_Q05_DeBeatitudineState) (hB : RespondeoBody M) :
    (M.delectatioRequiraturUtConcomitans ∧ ¬ M.delectatioEstEssentiaBeatitudinis) ∧
    M.visioPrincipaliorDelectatione ∧
    (¬ M.comprehensioRequiratur .inclusioInfiniti ∧ M.comprehensioRequiratur .apprehensioPraesentiaeFinis) ∧
    (M.rectitudoVoluntatisRequiratur .antecedenter ∧ M.rectitudoVoluntatisRequiratur .concomitanter) ∧
    (¬ M.corpusRequiraturInPerfecta .adEsse ∧ M.corpusRequiraturInPerfecta .adBeneEsse) ∧
    M.perfectioCorporisConsequensPerRedundantiam ∧
    ¬ M.bonaExterioraNecessariaInPerfecta ∧
    (¬ M.societasAmicorumNecessariaInPerfecta .adEsse ∧ M.societasAmicorumNecessariaInPerfecta .adBeneEsse) ∧
    M.homoPotestBeatitudinemConsequi ∧
    (¬ M.beatiorAlio .exParteObiecti ∧ M.beatiorAlio .exParteParticipationis) ∧
    (¬ M.beatitudoPerfectaInHacVita ∧ M.beatitudoImperfectaInHacVita) ∧
    (M.beatitudoAmissibilis .beatitudoImperfectaInVia ∧ ¬ M.beatitudoAmissibilis .beatitudoPerfectaComprehensoris) ∧
    (M.consecutioPerNaturalia .beatitudoImperfectaInVia ∧ ¬ M.consecutioPerNaturalia .beatitudoPerfectaComprehensoris) ∧
    M.beatitudoPerfectaImmediateASoloDeo ∧
    (M.bonaOperaNecessariaExSuppositione ∧ ¬ M.bonaOperaNecessariaAbsolute) ∧
    (M.omnesAppetuntBeatitudinem .communisRatio ∧ ¬ M.omnesAppetuntBeatitudinem .specialisRatio) := by
  refine ⟨⟨(thm_I_II_q4_a1 M hB).1, (thm_I_II_q4_a1 M hB).2.1⟩,
          (thm_I_II_q4_a2 M hB).1,
          ⟨(thm_I_II_q4_a3 M hB).1, (thm_I_II_q4_a3 M hB).2.1⟩,
          ⟨(thm_I_II_q4_a4 M hB).1, (thm_I_II_q4_a4 M hB).2.1⟩,
          ⟨(thm_I_II_q4_a5 M hB).2.1, (thm_I_II_q4_a5 M hB).2.2.1⟩,
          (thm_I_II_q4_a6 M hB).2.2.1,
          (thm_I_II_q4_a7 M hB).2.2.1,
          ⟨(thm_I_II_q4_a8 M hB).2.1, (thm_I_II_q4_a8 M hB).2.2.1⟩,
          (thm_I_II_q5_a1 M hB).2.1,
          ⟨(thm_I_II_q5_a2 M hB).1, (thm_I_II_q5_a2 M hB).2.1⟩,
          ⟨(thm_I_II_q5_a3 M hB).1, (thm_I_II_q5_a3 M hB).2.1⟩,
          ⟨(thm_I_II_q5_a4 M hB).1, (thm_I_II_q5_a4 M hB).2.2.1⟩,
          ⟨(thm_I_II_q5_a5 M hB).1, (thm_I_II_q5_a5 M hB).2.2.1⟩,
          (thm_I_II_q5_a6 M hB).2.2.2.1,
          ⟨(thm_I_II_q5_a7 M hB).2.1, (thm_I_II_q5_a7 M hB).2.2.2.2.1⟩,
          ⟨(thm_I_II_q5_a8 M hB).1, (thm_I_II_q5_a8 M hB).2.1⟩⟩

end FormalSumma.Adjudicated.I_II_Q04_Q05_DeBeatitudine
