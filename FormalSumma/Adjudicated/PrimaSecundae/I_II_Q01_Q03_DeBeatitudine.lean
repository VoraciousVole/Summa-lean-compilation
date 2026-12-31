import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.I_II_Q01_Q03_DeBeatitudine

/-!
@provenance st_id="I-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Ratio", "CausaFinalis", "Determinatio", "Motus", "ActusHumanus", "Accidens", "PerSe", "PerAccidens", "Possibile", "UltimusFinis", "Intentio", "Consilium", "Simpliciter", "SecundumSe", "Beatitudo", "Essentia", "Participatio", "Conveniens", "Virtus", "Habitus", "Fruitio", "ActusSecundus"]
@english_summary "Deepened adjudicated formalization of ST I-II qq. 1-3 (I_II_Q01_Q03_DeBeatitudine, 24 articles on the ultimate end of human life and the essence of beatitude), replacing the flat Prop bag with 100% rich typed relational/functional fields over carrier U, restoring all 7 divergence commitments, invoking deductive bridge_ip_0011..0015 rules, and enforcing complete negatively-guarded Disputatio edges across all 24 articles."
-/

namespace FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q01_Q03_DeBeatitudine

/-! ### Reconciled Domain Taxonomies (`ST I-II, qq. 1-3`) -/

/-- Twofold sense of an end (`finis`): the thing itself desired (`finisCuius`) vs. its attainment or use (`finisQuo`). -/
inductive ModusFinis where
  | finisCuius
  | finisQuo
  deriving DecidableEq, Repr

/-- Mode in which creatures concur in the ultimate end (`I-II.q1.a8`). -/
inductive ModusAssimilatio where
  | cognoscendoEtAmando
  | participandoSimilitudinem
  deriving DecidableEq, Repr

/-- Twofold aspect under which one speaks of the ultimate end (`I-II.q1.a7`). -/
inductive AspectusUltimiFinis where
  | ratioUltimiFinis
  | idInQuoInvenitur
  deriving DecidableEq, Repr

/-- Candidate goods examined across `I-II.q2.a1`-`a8` (`SpeciesBonorumCreati` separating natural and artificial wealth plus the uncreated good contrast). -/
inductive SpeciesBonorumCreati where
  | divitiaeNaturales
  | divitiaeArtificiales
  | honor
  | famaGloria
  | potestas
  | bonumCorporis
  | voluptasDelectatio
  | bonumAnimae
  | aliudBonumCreatum
  | bonumIncreatumDeus
  deriving DecidableEq, Repr

/-- Respects under which a good or attainment pertains to beatitude *secundum quid* (distinct from carrier `U` and `SpeciesBonorumCreati`). -/
inductive RespectusBeatitudinis where
  | instrumentumSustentationis
  | testimoniumExcellentiae
  | accidensConsequens
  | adeptioFinisQuo
  | participatioImperfectaInVia
  deriving DecidableEq, Repr

/-- Representative act exemplars distinguishing deliberate human acts ordered to charity or earthly goods from non-deliberate `actusHominis` (`I-II.q1.a1`, `a3`). -/
inductive ExemplarActus where
  | actusDeliberatusCaritatis
  | actusDeliberatusEleemosynae
  | actusDeliberatusTerrenus
  | actusIndeliberatusMotus
  deriving DecidableEq, Repr

/-- Faculties of the soul distinguished across `I-II.q3.a3`-`a5` (retaining `vegetativa` exclusion). -/
inductive PotentiaAnimae where
  | vegetativa
  | sensitiva
  | intellectusSpeculativus
  | intellectusPracticus
  | voluntas
  deriving DecidableEq, Repr

/-- Mode in which a faculty's operation pertains to beatitude (`I-II.q3.a3`-`a5`). -/
inductive ModusPertinentiaeAdBeatitudinem where
  | essentialiter
  | antecedenter
  | consequenter
  deriving DecidableEq, Repr

/-- Immanent operation (`operatioImmanens`) vs. transitive action (`actioTransiens`) (`I-II.q3.a2`). -/
inductive GenusOperationis where
  | operatioImmanens
  | actioTransiens
  deriving DecidableEq, Repr

/-- Twofold degree of human happiness (`I-II.q3.a2 ad 4; aa. 6-8`). -/
inductive GradusBeatitudinis where
  | beatitudoPerfecta
  | beatitudoImperfecta
  deriving DecidableEq, Repr

/-- Candidate operations examined for perfect vs. imperfect beatitude across `I-II.q3.a3`-`a8`. -/
inductive SpeciesOperationisBeatitudinis where
  | operatioVegetativa
  | operatioSensitiva
  | actusVoluntatisFruitio
  | operatioIntellectusPractici
  | consideratioScientiarumSpeculativarum
  | cognitioSubstantiarumSeparatarum
  | visioEssentiaeDivinae
  deriving DecidableEq, Repr

/-- Canonical `Ratio` tokens for formal specification of ends and moral acts. -/
def ratioFinisSubordinati : Ratio := ⟨"finis_subordinatus_ad_aliud"⟩
def ratioUltimiFinisPerfecti : Ratio := ⟨"bonum_perfectum_quietans_appetitum"⟩
def ratioCaritatisDei : Ratio := ⟨"ordo_caritatis_in_deum"⟩
def ratioSustentationis : Ratio := ⟨"ordo_sustentationis_corporalis"⟩

/-! ### Complete Negatively-Guarded Disputatio Topologies Across All 24 Articles (`M-05`) -/

/-- Closed typed reply-mode taxonomy for `I-II.q1.a8` and `I-II.q3.a2`. -/
inductive GenusResponsionis where
  | refutatioPraemissae
  | distinguoSecundumQuid
  | responsioDirectaInCorpore
  deriving DecidableEq, Repr

/-- Closed typed objections of non-bijective article `I-II.q1.a8` (3 OBJ, 0 separate RES; DirectResp: OBJ_1..OBJ_3). -/
inductive ObiectioQ1A8 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Closed typed objections of non-bijective article `I-II.q3.a2` (6 OBJ, 4 separate RES; DirectResp: OBJ_5, OBJ_6). -/
inductive ObiectioQ3A2 where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | obj6
  deriving DecidableEq, Repr

/-- Closed typed replies (`ad 1`..`ad 4`) of non-bijective article `I-II.q3.a2`. -/
inductive ResponsioAdQ3A2 where
  | res1
  | res2
  | res3
  | res4
  deriving DecidableEq, Repr

/-- Canonical reply-mode map for `I-II.q1.a8`: all three objections are resolved directly in *respondeo*. -/
def genusResponsionis_q1_a8 (_ : ObiectioQ1A8) : GenusResponsionis :=
  GenusResponsionis.responsioDirectaInCorpore

/-- Canonical reply-to-objection map for `I-II.q3.a2` (`RES_1`..`RES_4` -> `OBJ_1`..`OBJ_4`). -/
def mappa_q3_a2 : ResponsioAdQ3A2 → ObiectioQ3A2 × GenusResponsionis
  | .res1 => (.obj1, .distinguoSecundumQuid)
  | .res2 => (.obj2, .refutatioPraemissae)
  | .res3 => (.obj3, .distinguoSecundumQuid)
  | .res4 => (.obj4, .refutatioPraemissae)

/-- Predicate identifying the objections of `I-II.q3.a2` resolved directly in *respondeo* (`OBJ_5`, `OBJ_6`). -/
def directaInCorpore_q3_a2 : ObiectioQ3A2 → Bool
  | .obj5 => true
  | .obj6 => true
  | _     => false

/-- Uniform dialectical mode across all 24 articles of `ST I-II, qq. 1-3`. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Indexed node (`OBJ_k` or `RES_k`) inside a Scholastic Disputatio. -/
structure NodusDisputationis where
  index : Nat
  deriving DecidableEq, Repr

/-- Directed edge from a numbered reply (`some res`) or *respondeo* (`none`) to an objection. -/
structure NexusDisputationis where
  res   : Option NodusDisputationis
  obj   : NodusDisputationis
  modus : ModusResponsionis
  deriving DecidableEq, Repr

/-- Complete Disputatio graph structure for an article. -/
structure StructuraDisputationis where
  numObj   : Nat
  numSc    : Nat
  numRes   : Nat
  nexus    : List NexusDisputationis
  directos : List NodusDisputationis
  deriving DecidableEq, Repr

private def mkBij3 (m1 m2 m3 : ModusResponsionis) : StructuraDisputationis :=
  { numObj := 3, numSc := 1, numRes := 3,
    nexus :=
      [ { res := some ⟨1⟩, obj := ⟨1⟩, modus := m1 }
      , { res := some ⟨2⟩, obj := ⟨2⟩, modus := m2 }
      , { res := some ⟨3⟩, obj := ⟨3⟩, modus := m3 } ],
    directos := [] }

def disputatio_I_II_q1_a8 : StructuraDisputationis :=
  { numObj := 3, numSc := 1, numRes := 0,
    nexus :=
      [ { res := none, obj := ⟨1⟩, modus := .directRespondeo }
      , { res := none, obj := ⟨2⟩, modus := .directRespondeo }
      , { res := none, obj := ⟨3⟩, modus := .directRespondeo } ],
    directos := [⟨1⟩, ⟨2⟩, ⟨3⟩] }

def disputatio_I_II_q3_a2 : StructuraDisputationis :=
  { numObj := 6, numSc := 1, numRes := 4,
    nexus :=
      [ { res := some ⟨1⟩, obj := ⟨1⟩, modus := .distinguishedSecundumQuid }
      , { res := some ⟨2⟩, obj := ⟨2⟩, modus := .refutedPremise }
      , { res := some ⟨3⟩, obj := ⟨3⟩, modus := .distinguishedSecundumQuid }
      , { res := some ⟨4⟩, obj := ⟨4⟩, modus := .refutedPremise }
      , { res := none,     obj := ⟨5⟩, modus := .directRespondeo }
      , { res := none,     obj := ⟨6⟩, modus := .directRespondeo } ],
    directos := [⟨5⟩, ⟨6⟩] }

def disputatio_I_II_q3_a4 : StructuraDisputationis :=
  { numObj := 5, numSc := 1, numRes := 5,
    nexus :=
      [ { res := some ⟨1⟩, obj := ⟨1⟩, modus := .refutedPremise }
      , { res := some ⟨2⟩, obj := ⟨2⟩, modus := .refutedPremise }
      , { res := some ⟨3⟩, obj := ⟨3⟩, modus := .refutedPremise }
      , { res := some ⟨4⟩, obj := ⟨4⟩, modus := .refutedPremise }
      , { res := some ⟨5⟩, obj := ⟨5⟩, modus := .refutedPremise } ],
    directos := [] }

def disputatio_I_II_q3_a8 : StructuraDisputationis :=
  { numObj := 2, numSc := 1, numRes := 2,
    nexus :=
      [ { res := some ⟨1⟩, obj := ⟨1⟩, modus := .refutedPremise }
      , { res := some ⟨2⟩, obj := ⟨2⟩, modus := .distinguishedSecundumQuid } ],
    directos := [] }

/-- Exact corpus-verified Disputatio lookup across all 24 articles (`I-II.q1.a1`..`I-II.q3.a8`). -/
def canonicalDisputatio : ArticulusId → StructuraDisputationis
  | ⟨"I-II.q1.a1"⟩ => mkBij3 .refutedPremise .distinguishedSecundumQuid .refutedPremise
  | ⟨"I-II.q1.a2"⟩ => mkBij3 .distinguishedSecundumQuid .refutedPremise .refutedPremise
  | ⟨"I-II.q1.a3"⟩ => mkBij3 .refutedPremise .refutedPremise .distinguishedSecundumQuid
  | ⟨"I-II.q1.a4"⟩ => mkBij3 .refutedPremise .distinguishedSecundumQuid .distinguishedSecundumQuid
  | ⟨"I-II.q1.a5"⟩ => mkBij3 .refutedPremise .refutedPremise .refutedPremise
  | ⟨"I-II.q1.a6"⟩ => mkBij3 .refutedPremise .refutedPremise .refutedPremise
  | ⟨"I-II.q1.a7"⟩ => mkBij3 .refutedPremise .refutedPremise .refutedPremise
  | ⟨"I-II.q1.a8"⟩ => disputatio_I_II_q1_a8
  | ⟨"I-II.q2.a1"⟩ => mkBij3 .refutedPremise .refutedPremise .refutedPremise
  | ⟨"I-II.q2.a2"⟩ => mkBij3 .refutedPremise .refutedPremise .refutedPremise
  | ⟨"I-II.q2.a3"⟩ => mkBij3 .refutedPremise .refutedPremise .distinguishedSecundumQuid
  | ⟨"I-II.q2.a4"⟩ => mkBij3 .refutedPremise .refutedPremise .refutedPremise
  | ⟨"I-II.q2.a5"⟩ => mkBij3 .refutedPremise .distinguishedSecundumQuid .refutedPremise
  | ⟨"I-II.q2.a6"⟩ => mkBij3 .refutedPremise .refutedPremise .distinguishedSecundumQuid
  | ⟨"I-II.q2.a7"⟩ => mkBij3 .refutedPremise .refutedPremise .refutedPremise
  | ⟨"I-II.q2.a8"⟩ => mkBij3 .refutedPremise .refutedPremise .refutedPremise
  | ⟨"I-II.q3.a1"⟩ => mkBij3 .refutedPremise .refutedPremise .refutedPremise
  | ⟨"I-II.q3.a2"⟩ => disputatio_I_II_q3_a2
  | ⟨"I-II.q3.a3"⟩ => mkBij3 .refutedPremise .refutedPremise .refutedPremise
  | ⟨"I-II.q3.a4"⟩ => disputatio_I_II_q3_a4
  | ⟨"I-II.q3.a5"⟩ => mkBij3 .refutedPremise .refutedPremise .refutedPremise
  | ⟨"I-II.q3.a6"⟩ => mkBij3 .refutedPremise .refutedPremise .distinguishedSecundumQuid
  | ⟨"I-II.q3.a7"⟩ => mkBij3 .refutedPremise .refutedPremise .distinguishedSecundumQuid
  | ⟨"I-II.q3.a8"⟩ => disputatio_I_II_q3_a8
  | _              => mkBij3 .refutedPremise .refutedPremise .refutedPremise

/-! ### Deepened Typed Relational State Record (`ST I-II, qq. 1-3`) -/

/--
Typed relational and functional state record for `I_II_Q01_Q03_DeBeatitudine` over carrier `U`
(`73/73 = 100%` rich typed non-`Prop` fields, zero unused fields, zero `QualifiedPred α α` conflations).
-/
structure I_II_Q01_Q03_DeBeatitudineState (U : Type) where
  ip                                   : ImplicitPremisesI_II_Q01_Q03_DeBeatitudine
  ontologia                            : OntologiaPrima U
  ordoModalis                          : OrdoModalis
  distinctioUltimiFinis                : DistinctioReEtRatione U
  finisQualificatus                    : QualifiedPred U Ratio
  convenientiaHominumInFine            : QualifiedPred (U × U) AspectusUltimiFinis
  beatitudoQualified                   : QualifiedPred U RespectusBeatitudinis

  -- Q. 1: Teleology, action specification, non-regress, and ultimate end
  genusActus                           : ExemplarActus → GenusActus
  exVoluntateDeliberata                : U → ExemplarActus → Prop
  habetDominiumActus                   : U → ExemplarActus → Prop
  agitPropterFinemActu                 : U → ExemplarActus → U → Prop
  estFinis                             : U → Prop
  estNaturaRationalis                  : U → Prop
  movetSeAdFinem                       : U → Prop
  agiturAdFinemAbAlio                  : U → Prop
  dirigitAdFinem                       : U → U → Prop
  tenditAdFinem                        : U → U → Prop
  habetEffectumDeterminatum            : U → Prop
  finisActus                           : ExemplarActus → U → CausalitasModus → Prop
  datSpeciemMoralem                    : U → ExemplarActus → Prop
  speciesMoralisActus                  : ExemplarActus → Ratio
  ratioFinis                           : U → Ratio
  estMedium                            : U → Prop
  ordinaturInIntentione                : U → U → CausalitasModus → Prop
  priusInExecutione                    : U → U → CausalitasModus → Prop
  estUltimusFinis                      : U → U → Prop
  existimatBonumPerfectum              : U → U → Prop
  vult                                 : U → U → Prop
  subRationeBoni                       : U → U → Prop
  movetAppetitumUtPrimumMovens         : U → U → U → Prop
  ratioUltimiFinis                     : U → Ratio
  recteDispositus                      : U → Prop
  creaturaConvenitInFine               : U → ModusFinis → Prop
  modusAssimilatio                     : U → Option ModusAssimilatio

  -- Q. 2: Candidate goods for human beatitude
  speciesBoni                          : U → SpeciesBonorumCreati
  ordinaturAdBonum                     : U → U → Prop
  estSignumExcellentiae                : U → Prop
  estIpsaExcellentia                   : U → Prop
  estNotitiaHumana                     : U → Prop
  estNotitiaDivina                     : U → Prop
  causatBonumRei                       : U → Prop
  habetRationemPrincipii               : U → Prop
  indifferensAdBonumEtMalum            : U → Prop
  estSummumBonum                       : U → Prop
  estPerSeAccidensBeatitudinis         : U → Prop
  estQuiesInBonoHabito                 : U → Prop
  estBonumParticipatum                 : U → Prop
  estBonumIncreatum                    : U → Prop
  quietatTotaliterVoluntatem           : U → Prop
  consistitBeatitudoModus              : U → ModusFinis → Prop

  -- Q. 3: Essence, operation, faculties, and vision of the divine essence
  estBeatitudoUtAdeptio                : U → Prop
  genusOperationis                     : U → Option GenusOperationis
  estActusSecundus                     : U → Prop
  estActusPrimusTantum                 : U → Prop
  statusViaeAgentis                    : U → Option StatusViae
  gradusBeatitudinisAgentis            : U → Option GradusBeatitudinis
  estOperatioContinuaPerpetua          : GradusBeatitudinis → Prop
  pertinetPotentia                     : PotentiaAnimae → ModusPertinentiaeAdBeatitudinem → Prop
  redditFinemPraesentem                : PotentiaAnimae → Prop
  quaeriturPropterSe                   : SpeciesOperationisBeatitudinis → Prop
  estOperabileAbHomine                 : U → Prop
  exSensibilibusPrincipiis             : SpeciesOperationisBeatitudinis → Prop
  attingitEssentiamDivinam             : SpeciesOperationisBeatitudinis → Prop
  habetVeritatemParticipatam           : U → Prop
  cognoscitTantumQuiaEst               : U → Prop
  quietatDesideriumNaturaleIntellectus : U → Prop
  videtEssentiamDivinam                : U → U → Prop
  consistitBeatitudoPerfectaIn         : SpeciesOperationisBeatitudinis → Prop
  consistitBeatitudoImperfectaIn       : SpeciesOperationisBeatitudinis → Prop

  -- Closed typed non-bijective Disputatio predicates + complete 24-article negatively-guarded Disputatio edges
  directaQ1A8                          : ObiectioQ1A8 → Prop
  solvitQ3A2                           : ResponsioAdQ3A2 → ObiectioQ3A2 → GenusResponsionis → Prop
  directaQ3A2                          : ObiectioQ3A2 → Prop
  disputatio                           : ArticulusId → StructuraDisputationis
  disputatioEdge                       : ArticulusId → NexusDisputationis → Prop

/-- Complete negatively-guarded Disputatio verification for article `stId` (`M-05`):
requires exact topology match AND exact edge biconditional excluding every non-canonical edge. -/
def disputatioVerified {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (stId : String) : Prop :=
  M.disputatio ⟨stId⟩ = canonicalDisputatio ⟨stId⟩ ∧
  (∀ e : NexusDisputationis,
    M.disputatioEdge ⟨stId⟩ e ↔ e ∈ (canonicalDisputatio ⟨stId⟩).nexus) ∧
  (∀ e : NexusDisputationis,
    e ∉ (canonicalDisputatio ⟨stId⟩).nexus → ¬ M.disputatioEdge ⟨stId⟩ e)

/-! ### Article Theses (`ST I-II, qq. 1-3`, 24 Articles) -/

def thesis_I_II_q1_a1 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ h : U, M.ontologia.gradus h = .substantiaCompositaRationalis ∧
    M.exVoluntateDeliberata h .actusDeliberatusCaritatis ∧
    ¬ M.exVoluntateDeliberata h .actusIndeliberatusMotus) ∧
  (∀ (h : U) (a : ExemplarActus),
    M.ontologia.gradus h = .substantiaCompositaRationalis →
    (M.exVoluntateDeliberata h a ↔ M.genusActus a = .actusHumanus) ∧
    (M.habetDominiumActus h a ↔ M.genusActus a = .actusHumanus) ∧
    (M.genusActus a = .actusHumanus → ∃ f : U, M.estFinis f ∧ M.agitPropterFinemActu h a f) ∧
    (M.genusActus a = .actusHominis → ¬ M.habetDominiumActus h a)) ∧
  disputatioVerified M "I-II.q1.a1"

def thesis_I_II_q1_a2 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ r b : U,
    M.ontologia.gradus r = .substantiaCompositaRationalis ∧
    M.ontologia.gradus b = .substantiaCorporeaBruta) ∧
  (∀ x : U,
    (M.ontologia.gradus x = .substantiaCompositaRationalis ∨
     M.ontologia.gradus x = .substantiaSeparataAngelus ∨
     M.ontologia.gradus x = .substantiaCorporeaBruta) →
      M.ordoModalis.necessariumExSuppositione
        ((∃ f : U, M.estFinis f ∧ M.tenditAdFinem x f) ∧ M.habetEffectumDeterminatum x) ∧
      (∃ f : U, M.estFinis f ∧ M.tenditAdFinem x f) ∧
      M.habetEffectumDeterminatum x ∧
      (M.movetSeAdFinem x ∨ M.agiturAdFinemAbAlio x)) ∧
  (∀ x : U, M.movetSeAdFinem x ↔ M.estNaturaRationalis x) ∧
  (∀ x : U,
    (M.ontologia.gradus x = .substantiaCompositaRationalis ∨
     M.ontologia.gradus x = .substantiaSeparataAngelus) →
      M.estNaturaRationalis x ∧ M.movetSeAdFinem x) ∧
  (∀ x : U,
    M.ontologia.gradus x = .substantiaCorporeaBruta →
      ¬ M.estNaturaRationalis x ∧
      ¬ M.movetSeAdFinem x ∧
      M.agiturAdFinemAbAlio x ∧
      (∃ d : U, M.estNaturaRationalis d ∧ M.dirigitAdFinem d x)) ∧
  disputatioVerified M "I-II.q1.a2"

def thesis_I_II_q1_a3 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ f₁ f₂ : U,
    M.finisActus .actusDeliberatusCaritatis f₁ .perSe ∧
    M.finisActus .actusDeliberatusEleemosynae f₁ .perSe ∧
    M.finisActus .actusDeliberatusCaritatis f₂ .perAccidens ∧
    M.ratioFinis f₁ ≠ M.ratioFinis f₂) ∧
  (∀ (a : ExemplarActus) (f : U),
    M.genusActus a = .actusHumanus →
    (M.finisActus a f .perSe → M.datSpeciemMoralem f a) ∧
    (M.finisActus a f .perAccidens → ¬ M.datSpeciemMoralem f a)) ∧
  (∀ (a₁ a₂ : ExemplarActus) (f₁ f₂ : U),
    M.genusActus a₁ = .actusHumanus →
    M.genusActus a₂ = .actusHumanus →
    M.finisActus a₁ f₁ .perSe →
    M.finisActus a₂ f₂ .perSe →
    (M.speciesMoralisActus a₁ = M.speciesMoralisActus a₂ ↔ M.ratioFinis f₁ = M.ratioFinis f₂)) ∧
  disputatioVerified M "I-II.q1.a3"

def thesis_I_II_q1_a4 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (¬ ∃ seq : Nat → U,
      (∀ m n, m ≠ n → seq m ≠ seq n) ∧
      ∀ n, M.estFinis (seq n) ∧ M.ordinaturInIntentione (seq n) (seq (n + 1)) .perSe) ∧
  (¬ ∃ seq : Nat → U,
      (∀ m n, m ≠ n → seq m ≠ seq n) ∧
      ∀ n, M.estMedium (seq n) ∧ M.priusInExecutione (seq (n + 1)) (seq n) .perSe) ∧
  (∃ m f : U,
      M.estMedium m ∧ M.estFinis f ∧
      ¬ M.finisQualificatus.simpliciter m ∧
      M.finisQualificatus.secundumQuid ratioFinisSubordinati m ∧
      M.ordinaturInIntentione m f .perSe ∧
      M.priusInExecutione m f .perSe) ∧
  (∀ h : U, M.ontologia.gradus h = .substantiaCompositaRationalis →
      ∃ f : U, M.estUltimusFinis h f ∧
        M.finisQualificatus.simpliciter f ∧
        ∀ x : U, M.vult h x →
          (M.distinctioUltimiFinis.idemRe x f ∨ M.ordinaturInIntentione x f .perSe)) ∧
  (∀ h e₁ e₂ : U,
      M.ordinaturInIntentione e₁ e₂ .perSe →
      M.estUltimusFinis h e₁ →
      M.distinctioUltimiFinis.idemRe e₁ e₂) ∧
  disputatioVerified M "I-II.q1.a4"

def thesis_I_II_q1_a5 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∀ h f₁ f₂ : U,
    M.ontologia.gradus h = .substantiaCompositaRationalis →
    M.estUltimusFinis h f₁ →
    M.estUltimusFinis h f₂ →
    M.distinctioUltimiFinis.idemRe f₁ f₂ ∧ M.existimatBonumPerfectum h f₁) ∧
  (¬ ∃ h f₁ f₂ : U,
    M.ontologia.gradus h = .substantiaCompositaRationalis ∧
    M.estUltimusFinis h f₁ ∧
    M.estUltimusFinis h f₂ ∧
    ¬ M.distinctioUltimiFinis.idemRe f₁ f₂) ∧
  disputatioVerified M "I-II.q1.a5"

def thesis_I_II_q1_a6 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ h x f : U,
    M.ontologia.gradus h = .substantiaCompositaRationalis ∧
    M.estUltimusFinis h f ∧
    M.vult h x ∧ ¬ M.distinctioUltimiFinis.idemRe x f) ∧
  (∀ h x : U,
    M.ontologia.gradus h = .substantiaCompositaRationalis →
    M.vult h x →
    M.subRationeBoni h x ∧
    ∃ f : U, M.estUltimusFinis h f ∧
      (M.distinctioUltimiFinis.idemRe x f ∨
       (M.ordinaturInIntentione x f .perSe ∧ M.movetAppetitumUtPrimumMovens h f x))) ∧
  disputatioVerified M "I-II.q1.a6"

def thesis_I_II_q1_a7 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∀ h₁ h₂ f₁ f₂ : U,
    M.ontologia.gradus h₁ = .substantiaCompositaRationalis →
    M.ontologia.gradus h₂ = .substantiaCompositaRationalis →
    M.estUltimusFinis h₁ f₁ →
    M.estUltimusFinis h₂ f₂ →
    M.ratioUltimiFinis f₁ = M.ratioUltimiFinis f₂ ∧
    M.convenientiaHominumInFine.secundumQuid .ratioUltimiFinis (h₁, h₂)) ∧
  (∃ h₁ h₂ f₁ f₂ : U,
    M.ontologia.gradus h₁ = .substantiaCompositaRationalis ∧
    M.ontologia.gradus h₂ = .substantiaCompositaRationalis ∧
    M.estUltimusFinis h₁ f₁ ∧
    M.estUltimusFinis h₂ f₂ ∧
    ¬ M.convenientiaHominumInFine.simpliciter (h₁, h₂) ∧
    ¬ M.convenientiaHominumInFine.secundumQuid .idInQuoInvenitur (h₁, h₂) ∧
    ¬ M.distinctioUltimiFinis.idemRe f₁ f₂ ∧
    M.distinctioUltimiFinis.differensRatione f₁ f₂) ∧
  (∃ h : U, M.ontologia.gradus h = .substantiaCompositaRationalis ∧ M.recteDispositus h) ∧
  (∀ h f : U,
    M.ontologia.gradus h = .substantiaCompositaRationalis →
    M.recteDispositus h →
    M.estUltimusFinis h f →
    M.estBonumIncreatum f ∧ M.ontologia.gradus f = .actusPurusDeus) ∧
  disputatioVerified M "I-II.q1.a7"

def thesis_I_II_q1_a8 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ g a h b : U,
    M.ontologia.gradus g = .actusPurusDeus ∧ M.estBonumIncreatum g ∧
    M.ontologia.gradus a = .substantiaSeparataAngelus ∧
    M.ontologia.gradus h = .substantiaCompositaRationalis ∧
    M.ontologia.gradus b = .substantiaCorporeaBruta) ∧
  (∀ c : U,
    (M.ontologia.gradus c = .substantiaSeparataAngelus ∨
     M.ontologia.gradus c = .substantiaCompositaRationalis ∨
     M.ontologia.gradus c = .substantiaCorporeaBruta) →
      M.creaturaConvenitInFine c .finisCuius) ∧
  (∀ r : U,
    (M.ontologia.gradus r = .substantiaSeparataAngelus ∨
     M.ontologia.gradus r = .substantiaCompositaRationalis) →
      M.creaturaConvenitInFine r .finisQuo ∧
      M.modusAssimilatio r = some .cognoscendoEtAmando) ∧
  (∀ b : U,
    M.ontologia.gradus b = .substantiaCorporeaBruta →
      ¬ M.creaturaConvenitInFine b .finisQuo ∧
      M.modusAssimilatio b = some .participandoSimilitudinem) ∧
  (∀ o : ObiectioQ1A8,
    genusResponsionis_q1_a8 o = .responsioDirectaInCorpore ∧ M.directaQ1A8 o) ∧
  disputatioVerified M "I-II.q1.a8"

def thesis_I_II_q2_a1 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ bNat bArt h : U,
    M.speciesBoni bNat = .divitiaeNaturales ∧
    M.speciesBoni bArt = .divitiaeArtificiales ∧
    M.ontologia.gradus h = .substantiaCompositaRationalis ∧
    M.ordinaturAdBonum bNat h ∧
    M.ordinaturAdBonum bArt bNat) ∧
  (∀ b : U,
    (M.speciesBoni b = .divitiaeNaturales ∨ M.speciesBoni b = .divitiaeArtificiales) →
      ¬ M.beatitudoQualified.simpliciter b ∧
      M.beatitudoQualified.secundumQuid .instrumentumSustentationis b ∧
      ¬ M.consistitBeatitudoModus b .finisCuius) ∧
  disputatioVerified M "I-II.q2.a1"

def thesis_I_II_q2_a2 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ b : U, M.speciesBoni b = .honor) ∧
  (∀ b : U, M.speciesBoni b = .honor →
    M.estSignumExcellentiae b ∧
    ¬ M.estIpsaExcellentia b ∧
    ¬ M.beatitudoQualified.simpliciter b ∧
    M.beatitudoQualified.secundumQuid .testimoniumExcellentiae b ∧
    ¬ M.consistitBeatitudoModus b .finisCuius) ∧
  disputatioVerified M "I-II.q2.a2"

def thesis_I_II_q2_a3 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ b g : U, M.speciesBoni b = .famaGloria ∧ M.estNotitiaDivina g) ∧
  (∀ b : U, M.speciesBoni b = .famaGloria →
    M.estNotitiaHumana b ∧
    ¬ M.estNotitiaDivina b ∧
    ¬ M.causatBonumRei b ∧
    ¬ M.beatitudoQualified.simpliciter b ∧
    ¬ M.consistitBeatitudoModus b .finisCuius) ∧
  (∀ g : U, M.estNotitiaDivina g → M.causatBonumRei g ∧ M.ontologia.gradus g = .actusPurusDeus) ∧
  disputatioVerified M "I-II.q2.a3"

def thesis_I_II_q2_a4 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ b : U, M.speciesBoni b = .potestas) ∧
  (∀ b : U, M.speciesBoni b = .potestas →
    M.habetRationemPrincipii b ∧
    M.indifferensAdBonumEtMalum b ∧
    ¬ M.beatitudoQualified.simpliciter b ∧
    ¬ M.consistitBeatitudoModus b .finisCuius) ∧
  disputatioVerified M "I-II.q2.a4"

def thesis_I_II_q2_a5 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ b a : U, M.speciesBoni b = .bonumCorporis ∧ M.speciesBoni a = .bonumAnimae) ∧
  (∀ h : U, M.ontologia.gradus h = .substantiaCompositaRationalis → ¬ M.estSummumBonum h) ∧
  (∀ b : U, M.speciesBoni b = .bonumCorporis →
    (∃ a : U, M.speciesBoni a = .bonumAnimae ∧ M.ordinaturAdBonum b a) ∧
    ¬ M.beatitudoQualified.simpliciter b ∧
    ¬ M.consistitBeatitudoModus b .finisCuius) ∧
  disputatioVerified M "I-II.q2.a5"

def thesis_I_II_q2_a6 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ b : U, M.speciesBoni b = .voluptasDelectatio) ∧
  (∀ b : U, M.speciesBoni b = .voluptasDelectatio →
    M.estPerSeAccidensBeatitudinis b ∧
    M.estQuiesInBonoHabito b ∧
    ¬ M.beatitudoQualified.simpliciter b ∧
    M.beatitudoQualified.secundumQuid .accidensConsequens b ∧
    ¬ M.consistitBeatitudoModus b .finisCuius ∧
    ¬ M.consistitBeatitudoModus b .finisQuo) ∧
  disputatioVerified M "I-II.q2.a6"

def thesis_I_II_q2_a7 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ b : U, M.speciesBoni b = .bonumAnimae ∧ M.consistitBeatitudoModus b .finisQuo) ∧
  (∀ b : U, M.speciesBoni b = .bonumAnimae →
    M.ontologia.habetPotentiamPass b ∧
    ¬ M.beatitudoQualified.simpliciter b ∧
    ¬ M.consistitBeatitudoModus b .finisCuius ∧
    (M.consistitBeatitudoModus b .finisQuo →
      M.beatitudoQualified.secundumQuid .adeptioFinisQuo b)) ∧
  disputatioVerified M "I-II.q2.a7"

def thesis_I_II_q2_a8 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ c g : U, M.speciesBoni c = .aliudBonumCreatum ∧ M.speciesBoni g = .bonumIncreatumDeus) ∧
  (∀ b : U, M.ontologia.gradus b ≠ .actusPurusDeus →
    M.ontologia.habetPotentiamPass b ∧
    M.estBonumParticipatum b ∧
    ¬ M.estBonumIncreatum b ∧
    ¬ M.quietatTotaliterVoluntatem b ∧
    ¬ M.beatitudoQualified.simpliciter b ∧
    ¬ M.consistitBeatitudoModus b .finisCuius) ∧
  (∀ x : U,
    (M.consistitBeatitudoModus x .finisCuius ↔
      (M.ontologia.gradus x = .actusPurusDeus ∧ M.estBonumIncreatum x)) ∧
    (M.beatitudoQualified.simpliciter x ↔ M.ontologia.gradus x = .actusPurusDeus) ∧
    (M.quietatTotaliterVoluntatem x ↔ M.ontologia.gradus x = .actusPurusDeus)) ∧
  disputatioVerified M "I-II.q2.a8"

def thesis_I_II_q3_a1 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ g c : U,
    M.ontologia.gradus g = .actusPurusDeus ∧
    M.estBonumIncreatum g ∧
    M.consistitBeatitudoModus g .finisCuius ∧
    ¬ M.consistitBeatitudoModus g .finisQuo ∧
    M.estBeatitudoUtAdeptio c ∧
    M.ontologia.habetPotentiamPass c ∧
    ¬ M.estBonumIncreatum c ∧
    M.consistitBeatitudoModus c .finisQuo ∧
    ¬ M.consistitBeatitudoModus c .finisCuius) ∧
  (∀ x : U, M.estBeatitudoUtAdeptio x →
    M.ontologia.habetPotentiamPass x ∧
    M.consistitBeatitudoModus x .finisQuo ∧
    ¬ M.estBonumIncreatum x) ∧
  disputatioVerified M "I-II.q3.a1"

def thesis_I_II_q3_a2 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∀ c : U, M.estBeatitudoUtAdeptio c →
    M.estActusSecundus c ∧
    ¬ M.estActusPrimusTantum c ∧
    M.genusOperationis c = some .operatioImmanens) ∧
  M.estOperatioContinuaPerpetua .beatitudoPerfecta ∧
  ¬ M.estOperatioContinuaPerpetua .beatitudoImperfecta ∧
  (∃ hPatria hVia : U,
    M.ontologia.gradus hPatria = .substantiaCompositaRationalis ∧
    M.statusViaeAgentis hPatria = some .comprehensorBeatus ∧
    M.gradusBeatitudinisAgentis hPatria = some .beatitudoPerfecta ∧
    M.ontologia.gradus hVia = .substantiaCompositaRationalis ∧
    M.statusViaeAgentis hVia = some .inVia ∧
    M.gradusBeatitudinisAgentis hVia = some .beatitudoImperfecta ∧
    M.beatitudoQualified.secundumQuid .participatioImperfectaInVia hVia) ∧
  (∀ r o g, M.solvitQ3A2 r o g ↔ mappa_q3_a2 r = (o, g)) ∧
  (∀ o : ObiectioQ3A2, M.directaQ3A2 o ↔ directaInCorpore_q3_a2 o = true) ∧
  disputatioVerified M "I-II.q3.a2"

def thesis_I_II_q3_a3 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  ¬ M.pertinetPotentia .vegetativa .essentialiter ∧
  ¬ M.pertinetPotentia .sensitiva .essentialiter ∧
  M.pertinetPotentia .sensitiva .antecedenter ∧
  M.pertinetPotentia .sensitiva .consequenter ∧
  ¬ M.consistitBeatitudoPerfectaIn .operatioVegetativa ∧
  ¬ M.consistitBeatitudoPerfectaIn .operatioSensitiva ∧
  disputatioVerified M "I-II.q3.a3"

def thesis_I_II_q3_a4 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  M.redditFinemPraesentem .intellectusSpeculativus ∧
  ¬ M.redditFinemPraesentem .voluntas ∧
  ¬ M.pertinetPotentia .voluntas .essentialiter ∧
  M.pertinetPotentia .voluntas .consequenter ∧
  ¬ M.consistitBeatitudoPerfectaIn .actusVoluntatisFruitio ∧
  disputatioVerified M "I-II.q3.a4"

def thesis_I_II_q3_a5 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∀ p : PotentiaAnimae,
    M.pertinetPotentia p .essentialiter ↔ p = .intellectusSpeculativus) ∧
  M.quaeriturPropterSe .visioEssentiaeDivinae ∧
  ¬ M.quaeriturPropterSe .operatioIntellectusPractici ∧
  ¬ M.consistitBeatitudoPerfectaIn .operatioIntellectusPractici ∧
  (∀ g : U, M.ontologia.gradus g = .actusPurusDeus → ¬ M.estOperabileAbHomine g) ∧
  (∃ m : U, M.ontologia.gradus m = .substantiaCorporeaBruta ∧ M.estOperabileAbHomine m) ∧
  disputatioVerified M "I-II.q3.a5"

def thesis_I_II_q3_a6 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  M.exSensibilibusPrincipiis .consideratioScientiarumSpeculativarum ∧
  ¬ M.attingitEssentiamDivinam .consideratioScientiarumSpeculativarum ∧
  ¬ M.consistitBeatitudoPerfectaIn .consideratioScientiarumSpeculativarum ∧
  M.consistitBeatitudoImperfectaIn .consideratioScientiarumSpeculativarum ∧
  disputatioVerified M "I-II.q3.a6"

def thesis_I_II_q3_a7 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  (∃ a : U, M.ontologia.gradus a = .substantiaSeparataAngelus) ∧
  (∀ a : U, M.ontologia.gradus a = .substantiaSeparataAngelus →
    M.habetVeritatemParticipatam a ∧ ¬ M.estBonumIncreatum a) ∧
  ¬ M.attingitEssentiamDivinam .cognitioSubstantiarumSeparatarum ∧
  ¬ M.consistitBeatitudoPerfectaIn .cognitioSubstantiarumSeparatarum ∧
  M.consistitBeatitudoImperfectaIn .cognitioSubstantiarumSeparatarum ∧
  disputatioVerified M "I-II.q3.a7"

def thesis_I_II_q3_a8 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  M.attingitEssentiamDivinam .visioEssentiaeDivinae ∧
  (∀ op : SpeciesOperationisBeatitudinis,
    M.consistitBeatitudoPerfectaIn op ↔ op = .visioEssentiaeDivinae) ∧
  (∀ x : U,
    M.cognoscitTantumQuiaEst x → ¬ M.quietatDesideriumNaturaleIntellectus x) ∧
  (∃ hVia hBeatus g : U,
    M.ontologia.gradus hVia = .substantiaCompositaRationalis ∧
    M.statusViaeAgentis hVia = some .inVia ∧
    M.cognoscitTantumQuiaEst hVia ∧
    M.ontologia.gradus hBeatus = .substantiaCompositaRationalis ∧
    M.statusViaeAgentis hBeatus = some .comprehensorBeatus ∧
    M.ontologia.gradus g = .actusPurusDeus ∧
    M.videtEssentiamDivinam hBeatus g ∧
    M.quietatDesideriumNaturaleIntellectus hBeatus ∧
    M.ordoModalis.conveniens (M.videtEssentiamDivinam hBeatus g) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.videtEssentiamDivinam hBeatus g)) ∧
  disputatioVerified M "I-II.q3.a8"

/-! ### Restrictive `RespondeoBody` Conjunction -/

def RespondeoQ1 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  thesis_I_II_q1_a1 M ∧ thesis_I_II_q1_a2 M ∧ thesis_I_II_q1_a3 M ∧ thesis_I_II_q1_a4 M ∧
  thesis_I_II_q1_a5 M ∧ thesis_I_II_q1_a6 M ∧ thesis_I_II_q1_a7 M ∧ thesis_I_II_q1_a8 M

def RespondeoQ2 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  thesis_I_II_q2_a1 M ∧ thesis_I_II_q2_a2 M ∧ thesis_I_II_q2_a3 M ∧ thesis_I_II_q2_a4 M ∧
  thesis_I_II_q2_a5 M ∧ thesis_I_II_q2_a6 M ∧ thesis_I_II_q2_a7 M ∧ thesis_I_II_q2_a8 M

def RespondeoQ3 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  thesis_I_II_q3_a1 M ∧ thesis_I_II_q3_a2 M ∧ thesis_I_II_q3_a3 M ∧ thesis_I_II_q3_a4 M ∧
  thesis_I_II_q3_a5 M ∧ thesis_I_II_q3_a6 M ∧ thesis_I_II_q3_a7 M ∧ thesis_I_II_q3_a8 M

/-- External Spine Contract: restrictive `RespondeoBody` conjoining `IP-0011`..`IP-0015` and all 24
typed article theses (each carrying its negatively-guarded Disputatio verification). -/
def RespondeoBody {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoQ1 M ∧
  RespondeoQ2 M ∧
  RespondeoQ3 M

/-! ### Adjudicated Theorems: Question 1 (`I-II.q1.a1` .. `I-II.q1.a8`) -/

/--
@provenance st_id="I-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "UltimusFinis", "Intentio", "Consilium", "Ratio"]
@english_summary "Only actions proceeding from deliberate will are properly human acts (actus humanus) possessing dominion and ordered to an end, distinct from non-deliberate actus hominis."
-/
theorem thm_I_II_q1_a1 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q1_a1 M ∧ GenusActus.actusHumanus ≠ GenusActus.actusHominis := by
  have hQ1 := hB.2.1
  have hR := M.ip.rule_ip_0011 hB.1.1
  exact ⟨hQ1.1, hR.2.2⟩

/--
@provenance st_id="I-II.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CausaFinalis", "Natura", "Determinatio", "Motus", "Possibile", "Simpliciter"]
@english_summary "Every agent acts for an end by suppositional necessity; rational creatures move themselves to the end (movetSeAdFinem <-> estNaturaRationalis), while irrational corporeal creatures are directed by a rational agent."
-/
theorem thm_I_II_q1_a2 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q1_a2 M ∧
    (∃ r : U, M.ordoModalis.possibile
      ((∃ f : U, M.estFinis f ∧ M.tenditAdFinem r f) ∧ M.habetEffectumDeterminatum r)) := by
  have hT := hB.2.1.2.1
  rcases hT.1 with ⟨r, _, hr, _⟩
  have hSupp := (hT.2.1 r (Or.inl hr)).1
  have hBr := bridge_ip_0011_teleologia_et_species M.ip M.ordoModalis _ hB.1.1 hSupp
  exact ⟨hT, ⟨r, hBr.1⟩⟩

/--
@provenance st_id="I-II.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "CausaFinalis", "PerSe", "PerAccidens", "Ratio"]
@english_summary "Human acts receive their moral species per se from their end and its formal ratio, never from a merely per accidens end."
-/
theorem thm_I_II_q1_a3 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q1_a3 M ∧ CausalitasModus.perSe ≠ CausalitasModus.perAccidens :=
  ⟨hB.2.1.2.2.1, (M.ip.rule_ip_0011 hB.1.1).2.1⟩

/--
@provenance st_id="I-II.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "PerSe", "Intentio", "Motus", "Simpliciter", "Possibile"]
@english_summary "An infinite regress in per se subordinated ends is impossible in both the order of intention and the order of execution; subordinate chains terminate in an ultimate end simpliciter."
-/
theorem thm_I_II_q1_a4 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q1_a4 M ∧
    (∃ m : U, ¬ M.finisQualificatus.simpliciter m ∧
      M.finisQualificatus.secundumQuid ratioFinisSubordinati m) := by
  have hT := hB.2.1.2.2.2.1
  rcases hT.2.2.1 with ⟨m, _, _, _, hNS, hSec, _, _⟩
  have hDist := bridge_ip_0012_unitas_finis_distinguo M.ip M.finisQualificatus ratioFinisSubordinati m
    hB.1.2.1 hNS hSec
  exact ⟨hT, ⟨m, hDist⟩⟩

/--
@provenance st_id="I-II.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Simpliciter", "SecundumSe", "Ratio", "Beatitudo"]
@english_summary "One man's will cannot be directed simultaneously to multiple really distinct ultimate ends, for the ultimate end is unique for each rational agent."
-/
theorem thm_I_II_q1_a5 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q1_a5 M :=
  hB.2.1.2.2.2.2.1

/--
@provenance st_id="I-II.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Intentio", "CausaFinalis", "Motus", "Ratio"]
@english_summary "Everything a man wills is willed under the ratio of the good and ordered to his ultimate end, which moves the appetite as first mover in secondary volitions."
-/
theorem thm_I_II_q1_a6 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q1_a6 M :=
  hB.2.1.2.2.2.2.2.1

/--
@provenance st_id="I-II.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Ratio", "Simpliciter", "SecundumSe", "Conveniens"]
@english_summary "All men concur secundum quid in the formal ratio of the ultimate end, yet disagree simpliciter in the concrete object; the rightly disposed place the ultimate end in the uncreated good."
-/
theorem thm_I_II_q1_a7 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q1_a7 M ∧
    (∃ h₁ h₂ f₁ f₂ : U,
      (¬ M.convenientiaHominumInFine.simpliciter (h₁, h₂) ∧
       M.convenientiaHominumInFine.secundumQuid .ratioUltimiFinis (h₁, h₂)) ∧
      (¬ M.distinctioUltimiFinis.idemRe f₁ f₂ ∧
       M.distinctioUltimiFinis.differensRatione f₁ f₂)) := by
  have hT := hB.2.1.2.2.2.2.2.2.1
  rcases hT.2.1 with ⟨h₁, h₂, f₁, f₂, hh₁, hh₂, hf₁, hf₂, hNS, _, hNId, hDR⟩
  have hSec := (hT.1 h₁ h₂ f₁ f₂ hh₁ hh₂ hf₁ hf₂).2
  have hQ := bridge_ip_0012_unitas_finis_distinguo M.ip M.convenientiaHominumInFine
    .ratioUltimiFinis (h₁, h₂) hB.1.2.1 hNS hSec
  have hD := bridge_ip_0012_distinctio_obiecti M.ip M.distinctioUltimiFinis f₁ f₂
    hB.1.2.1 hNId hDR
  exact ⟨hT, ⟨h₁, h₂, f₁, f₂, hQ, hD⟩⟩

/--
@provenance st_id="I-II.q1.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Participatio", "Ratio", "Natura", "Simpliciter"]
@english_summary "Non-bijective Disputatio (3 OBJ, 1 SC, 0 separate RES; DirectResp OBJ_1..OBJ_3): all created substances concur in God as finis cuius, while only rational creatures (angels and men) concur in finis quo by knowing and loving."
-/
theorem thm_I_II_q1_a8 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q1_a8 M ∧
    (M.disputatio ⟨"I-II.q1.a8"⟩).numObj = 3 ∧
    (M.disputatio ⟨"I-II.q1.a8"⟩).numRes = 0 := by
  have hT := hB.2.1.2.2.2.2.2.2.2
  have hEq := hT.2.2.2.2.2.1
  refine ⟨hT, ?_, ?_⟩
  · rw [hEq]; rfl
  · rw [hEq]; rfl

/-! ### Adjudicated Theorems: Question 2 (`I-II.q2.a1` .. `I-II.q2.a8`) -/

/--
@provenance st_id="I-II.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "CausaFinalis", "Natura"]
@english_summary "Man's happiness cannot consist simpliciter in natural wealth (ordered to sustaining human nature) or artificial wealth (ordered to natural wealth)."
-/
theorem thm_I_II_q2_a1 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q2_a1 M :=
  hB.2.2.1.1

/--
@provenance st_id="I-II.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Virtus", "Essentia", "Ratio"]
@english_summary "Man's happiness cannot consist in honors, since honor is an extrinsic sign and testimony of excellence rather than excellence itself."
-/
theorem thm_I_II_q2_a2 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q2_a2 M :=
  hB.2.2.1.2.1

/--
@provenance st_id="I-II.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Ratio", "Simpliciter", "SecundumSe"]
@english_summary "Man's happiness cannot consist in human fame or glory, which is mutable human knowledge unable to cause goodness in things, unlike divine knowledge."
-/
theorem thm_I_II_q2_a3 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q2_a3 M :=
  hB.2.2.1.2.2.1

/--
@provenance st_id="I-II.q2.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "Virtus", "Possibile"]
@english_summary "Man's happiness cannot consist in power, which has the ratio of a principle rather than an ultimate end and extends indifferently to good and evil."
-/
theorem thm_I_II_q2_a4 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q2_a4 M :=
  hB.2.2.1.2.2.2.1

/--
@provenance st_id="I-II.q2.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Natura", "UltimusFinis", "Essentia"]
@english_summary "Man's happiness cannot consist in any bodily good, because man is not the supreme good and bodily goods are subordinate to the soul."
-/
theorem thm_I_II_q2_a5 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q2_a5 M :=
  hB.2.2.1.2.2.2.2.1

/--
@provenance st_id="I-II.q2.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Fruitio", "Accidens", "PerSe", "Conveniens", "Essentia"]
@english_summary "Man's happiness does not consist essentially in pleasure (delectatio), which is repose in an attained good and a per se attendant accident following beatitude."
-/
theorem thm_I_II_q2_a6 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q2_a6 M :=
  hB.2.2.1.2.2.2.2.2.1

/--
@provenance st_id="I-II.q2.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "Essentia", "Fruitio", "Natura"]
@english_summary "Because the soul and its goods retain passive potency, no good of the soul constitutes beatitude as finis cuius; yet as finis quo, beatitude pertains to the soul secundum quid."
-/
theorem thm_I_II_q2_a7 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q2_a7 M :=
  hB.2.2.1.2.2.2.2.2.2.1

/--
@provenance st_id="I-II.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "Essentia", "UltimusFinis", "Esse"]
@english_summary "No created good can constitute objective beatitude because every created good is participated and retains passive potency; objective beatitude (finis cuius) consists exclusively in ActusPurus."
-/
theorem thm_I_II_q2_a8 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q2_a8 M ∧
    (∃ g c : U,
      (M.ontologia.esseIdemCumEssentia g ∧ ¬ M.ontologia.habetPotentiamPass g) ∧
      M.ontologia.gradus c ≠ .actusPurusDeus ∧ c ≠ g) := by
  have hT := hB.2.2.1.2.2.2.2.2.2.2
  rcases hB.2.1.2.2.2.2.2.2.2.1 with ⟨g, _, h, _, hg, _, _, hh, _⟩
  have hNeGod : M.ontologia.gradus h ≠ .actusPurusDeus := by
    rw [hh]; intro hEq; cases hEq
  have hc := (hT.2.1 h hNeGod).1
  have hBr := bridge_ip_0013_bonum_increatum_vs_participatum M.ip M.ontologia g h hB.1.2.2.1 hg hc
  exact ⟨hT, ⟨g, h, ⟨hBr.1.1, hBr.1.2.1⟩, hBr.2.1, hBr.2.2⟩⟩

/-! ### Adjudicated Theorems: Question 3 (`I-II.q3.a1` .. `I-II.q3.a8`) -/

/--
@provenance st_id="I-II.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "Fruitio", "Essentia", "Esse"]
@english_summary "As finis cuius, beatitude is uncreated (ActusPurus); as finis quo (adeptio existing in the soul), beatitude is something created and non-identical with God."
-/
theorem thm_I_II_q3_a1 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q3_a1 M :=
  hB.2.2.2.1

/--
@provenance st_id="I-II.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "ActusSecundus", "Habitus", "Virtus", "Esse", "Simpliciter"]
@english_summary "Non-bijective Disputatio (6 OBJ, 1 SC, 4 RES, DirectResp OBJ_5, OBJ_6): created beatitude is an immanent operation (actus secundus), continuous and perpetual in patria (comprehensorBeatus) unlike imperfect beatitude in via."
-/
theorem thm_I_II_q3_a2 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q3_a2 M ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    (M.disputatio ⟨"I-II.q3.a2"⟩).numObj = 6 ∧
    (M.disputatio ⟨"I-II.q3.a2"⟩).numRes = 4 := by
  have hT := hB.2.2.2.2.1
  rcases hT.2.2.2.1 with ⟨hPatria, _, hhP, _⟩
  have hBr := bridge_ip_0014_status_viae_et_actus_secundus M.ip M.ontologia hPatria hB.1.2.2.2.1 hhP
  have hEq := hT.2.2.2.2.2.2.1
  refine ⟨hT, hBr.1, ?_, ?_⟩
  · rw [hEq]; rfl
  · rw [hEq]; rfl

/--
@provenance st_id="I-II.q3.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Essentia", "Natura", "ActusSecundus"]
@english_summary "Beatitude never belongs essentially to the vegetative or sensitive powers; sensitive operations pertain antecedently in via and consequently in patria."
-/
theorem thm_I_II_q3_a3 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q3_a3 M :=
  hB.2.2.2.2.2.1

/--
@provenance st_id="I-II.q3.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Fruitio", "Essentia", "ActusSecundus", "Intentio"]
@english_summary "Essentially, beatitude consists in an act of the intellect rendering the intelligible end present, not in an act of the will; volitional enjoyment (fruitio) pertains consequently."
-/
theorem thm_I_II_q3_a4 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q3_a4 M :=
  hB.2.2.2.2.2.2.1

/--
@provenance st_id="I-II.q3.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Ratio", "Essentia", "ActusSecundus", "SecundumSe"]
@english_summary "Beatitude consists essentially in the speculative intellect alone—not practical intellect, will, sensitive, or vegetative power—since contemplation of God is sought for its own sake and God is not makeable by human action."
-/
theorem thm_I_II_q3_a5 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q3_a5 M :=
  hB.2.2.2.2.2.2.2.1

/--
@provenance st_id="I-II.q3.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "Ratio", "Essentia", "SecundumSe"]
@english_summary "Perfect beatitude cannot consist in the consideration of speculative sciences (drawn from sensible principles and unable to reach the divine essence), though imperfect happiness participates in them."
-/
theorem thm_I_II_q3_a6 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q3_a6 M :=
  hB.2.2.2.2.2.2.2.2.1

/--
@provenance st_id="I-II.q3.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "Essentia", "Ratio"]
@english_summary "Perfect beatitude cannot consist in the knowledge of separate substances (angels), which possess truth by participation and remain distinct from ActusPurus."
-/
theorem thm_I_II_q3_a7 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q3_a7 M ∧
    (∀ a : U, M.ontologia.gradus a = .substantiaSeparataAngelus →
      M.ontologia.gradus a ≠ .actusPurusDeus) := by
  have hT := hB.2.2.2.2.2.2.2.2.2.1
  have hAng := (M.ip.rule_ip_0015 hB.1.2.2.2.2).2.2 M.ontologia
  exact ⟨hT, hAng⟩

/--
@provenance st_id="I-II.q3.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Essentia", "UltimusFinis", "Esse", "Conveniens", "Possibile", "ActusSecundus"]
@english_summary "Final and perfect human beatitude consists exclusively in the vision of the divine essence (consistitBeatitudoPerfectaIn op <-> op = .visioEssentiaeDivinae), whereas knowing merely quia est fails to quiet natural intellectual desire."
-/
theorem thm_I_II_q3_a8 {U : Type} (M : I_II_Q01_Q03_DeBeatitudineState U) (hB : RespondeoBody M) :
    thesis_I_II_q3_a8 M ∧
    (∃ hBeatus g : U, M.ordoModalis.possibile (M.videtEssentiamDivinam hBeatus g)) := by
  have hT := hB.2.2.2.2.2.2.2.2.2.2
  rcases hB.2.1.2.2.2.2.2.2.2.1 with ⟨_, a, _, _, _, _, ha, _⟩
  rcases hT.2.2.2.1 with ⟨_, hBeatus, g, _, _, _, _, _, hg, _, _, hConv, _⟩
  have hBr := bridge_ip_0015_visio_essentiae_et_convenientia M.ip M.ontologia M.ordoModalis
    a g (M.videtEssentiamDivinam hBeatus g) hB.1.2.2.2.2 ha hg hConv
  exact ⟨hT, ⟨hBeatus, g, hBr.1⟩⟩

end FormalSumma.Adjudicated.I_II_Q01_Q03_DeBeatitudine
