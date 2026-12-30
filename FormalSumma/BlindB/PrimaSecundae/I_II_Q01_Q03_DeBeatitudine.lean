import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Metaphysics

/-!
@provenance st_id="I-II.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Beatitudo", "ActusHumanus", "CausaFinalis", "Ratio", "Natura", "Intentio", "Consilium", "Determinatio", "Motus", "Essentia", "Esse", "Participatio", "Conveniens", "Virtus", "Habitus", "Fruitio", "ActusSecundus", "Simpliciter", "SecundumSe", "Accidens", "PerSe", "PerAccidens", "Possibile"]
@english_summary "BlindB pure specification module for ST I-II, qq. 1-3 (De Beatitudine: ultimate end of human life, candidates for happiness, and essence of beatitude as the vision of the divine essence), including explicit non-bijective Disputatio encodings for I-II.q1.a8 and I-II.q3.a2."
-/

namespace FormalSumma.BlindB.I_II_Q01_Q03_DeBeatitudine

open FormalSumma.Kernel

/-- Twofold sense of an end (`ST I-II, q. 1, a. 8`; `q. 2, a. 7`; `q. 3, a. 1`):
    *finis cuius* (the thing itself desired) vs. *finis quo* (the attainment, possession, or use of that thing). -/
inductive RatioFinis where
  | finisCuius
  | finisQuo
  deriving DecidableEq, Repr

/-- Twofold aspect under which one speaks of the ultimate end (`ST I-II, q. 1, a. 7`):
    its formal notion (*ratio ultimi finis*) vs. the concrete reality in which that notion is found (*id in quo ratio invenitur*). -/
inductive AspectusUltimiFinis where
  | ratioUltimiFinis
  | idInQuoInvenitur
  deriving DecidableEq, Repr

/-- Categories of goods examined as candidate loci of human beatitude (`ST I-II, q. 2, aa. 1-8`). -/
inductive GenusBoni where
  | bonumIncreatumDeus
  | divitiae
  | honores
  | famaSiveGloria
  | potestas
  | bonumCorporis
  | voluptas
  | bonumAnimae
  | aliudBonumCreatum
  deriving DecidableEq, Repr

/-- Mode in which a faculty or reality may pertain to beatitude (`ST I-II, q. 3, aa. 3-4`). -/
inductive ModusPertinentiaeAdBeatitudinem where
  | essentialiter
  | antecedenter
  | consequenter
  deriving DecidableEq, Repr

/-- Human powers examined with respect to beatitude (`ST I-II, q. 3, aa. 3-5`). -/
inductive PotentiaHominis where
  | sensitiva
  | intellectusSpeculativus
  | intellectusPracticus
  | voluntas
  deriving DecidableEq, Repr

/-- Operations and intellectual acts examined in `ST I-II, q. 3, aa. 3-8`. -/
inductive SpeciesOperationis where
  | operatioSensitiva
  | actusVoluntatisFruitio
  | operatioIntellectusPractici
  | consideratioScientiarumSpeculativarum
  | cognitioSubstantiarumSeparatarum
  | visioEssentiaeDivinae
  deriving DecidableEq, Repr

/-- Twofold grade of human happiness (`ST I-II, q. 3, a. 2 ad 4; aa. 6-8`):
    perfect happiness (*beatitudo perfecta*) vs. imperfect participation (*beatitudo imperfecta*). -/
inductive GradusBeatitudinis where
  | perfecta
  | imperfecta
  deriving DecidableEq, Repr

/-- Structural mode by which an objection is answered in a Scholastic article. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Disputatio link encoding a non-bijective mapping from objection (`objIdx`) to reply (`resIdx`),
    where `none` indicates direct resolution inside the *respondeo*. -/
structure NexusDisputationis where
  objIdx : Nat
  resIdx : Option Nat
  modus  : ModusResponsionis
  deriving DecidableEq, Repr

/-- Explicit non-bijective Disputatio map for `I-II.q1.a8`:
    3 objections, 1 *sed contra*, 0 separate replies, all 3 objections resolved directly in the *respondeo*. -/
def disputatioMap_I_II_q1_a8 : List NexusDisputationis :=
  [ ⟨1, none, ModusResponsionis.directRespondeo⟩
  , ⟨2, none, ModusResponsionis.directRespondeo⟩
  , ⟨3, none, ModusResponsionis.directRespondeo⟩
  ]

/-- Explicit non-bijective Disputatio map for `I-II.q3.a2`:
    6 objections, 1 *sed contra*, 4 explicit replies (`RES_1`..`RES_4`), and `OBJ_5`–`OBJ_6` resolved directly in the *respondeo*. -/
def disputatioMap_I_II_q3_a2 : List NexusDisputationis :=
  [ ⟨1, some 1, ModusResponsionis.distinguishedSecundumQuid⟩
  , ⟨2, some 2, ModusResponsionis.refutedPremise⟩
  , ⟨3, some 3, ModusResponsionis.distinguishedSecundumQuid⟩
  , ⟨4, some 4, ModusResponsionis.refutedPremise⟩
  , ⟨5, none, ModusResponsionis.directRespondeo⟩
  , ⟨6, none, ModusResponsionis.directRespondeo⟩
  ]

/-- Pure specification signature for `ST I-II, qq. 1-3` (*De Beatitudine*). -/
structure SpecI_II_Q01_Q03_DeBeatitudine (U : Type) where
  ontologia                              : OntologiaPrima U
  modalis                                : OrdoModalis
  /-- Actions performed by agents in `U`. -/
  Actus                                  : Type
  /-- Respects for Scholastic *simpliciter* / *secundum quid* distinctions. -/
  Respectus                              : Type
  /-- Moral or teleological species assigned to acts. -/
  SpeciesActus                           : Type
  /-- Classification of an act as `actusHumanus` (deliberate) vs. `actusHominis` (non-deliberate). -/
  genusActus                             : Actus → GenusActus
  /-- Agent performing an action. -/
  agensActus                             : Actus → U
  /-- Whether an agent has rational dominion over an act via reason and will (`intentio` and `consilium`). -/
  habetDominiumVoluntatis                : U → Actus → Prop
  /-- Whether an agent acts for an end (`causaFinalis`). -/
  agitPropterFinem                       : U → Actus → U → Prop
  /-- Whether an act is ordered to some end at all. -/
  estPropterFinem                        : Actus → Prop
  /-- Whether an agent is rational by nature. -/
  estNaturaRationalis                    : U → Prop
  /-- Whether an agent moves itself toward an end by apprehending the *ratio finis*. -/
  movetSeAdFinem                         : U → Prop
  /-- Whether an agent tends toward an end as directed by another (natural inclination / determination). -/
  agiturAdFinemAbAlio                    : U → Prop
  /-- Whether an agent's action attains a determinate effect (*determinatio*). -/
  habetEffectumDeterminatum              : U → Prop
  /-- Whether the end is the proper object of the will. -/
  estObiectumVoluntatisFinis             : U → Prop
  /-- Species received by a human act from its end under a causality mode (`perSe` / `perAccidens`). -/
  speciesExFine                          : Actus → U → SpeciesActus → CausalitasModus → Prop
  /-- Whether the end is an act (form/principle of specification) rather than mere potency in moral agency. -/
  finisEstActusInOrdineMorali            : Actus → U → Prop
  /-- Real vs. conceptual distinction over ends (`idem re, differens ratione`). -/
  distinctioFinis                        : DistinctioReEtRatione U
  /-- Ordering relation in the series of ends (`intentio` and execution / `motus`). -/
  subordinaturFini                       : U → U → CausalitasModus → Prop
  /-- Whether an infinite regress holds in a series of ends under a causality mode. -/
  proceditInInfinitum                    : CausalitasModus → Prop
  /-- Whether `e` is the ultimate end (`ultimus finis`) of human agent `h`. -/
  estUltimusFinis                        : U → U → Prop
  /-- Whether `h` wills/desires `x`. -/
  vult                                   : U → U → Prop
  /-- Whether `h` desires `x` under the *ratio* of the good. -/
  appetitSubRationeBoni                  : U → U → Prop
  /-- Whether `h` orders `x` toward the ultimate end `e` (explicitly or virtually). -/
  ordinatInUltimumFinem                  : U → U → U → Prop
  /-- Whether `x` fulfills the appetite completely (leaves nothing further to desire). -/
  quietatTotaliterAppetitum              : U → Prop
  /-- Whether two men agree in the ultimate end under a given `AspectusUltimiFinis`. -/
  conveniuntInUltimumFinem               : U → U → AspectusUltimiFinis → Prop
  /-- Qualified agreement in the ultimate end (`simpliciter` vs. `secundum quid`). -/
  convenientiaHominumInFine              : QualifiedPred (U × U) AspectusUltimiFinis
  /-- Whether `x` is the objective uncreated ultimate end (God). -/
  estBonumIncreatumDeus                  : U → Prop
  /-- Whether a creature concurs with man in the ultimate end under `RatioFinis` (`finisCuius` vs. `finisQuo`). -/
  creaturaConvenitInFine                 : U → RatioFinis → Prop
  /-- Whether a creature attains the ultimate end by knowing and loving God. -/
  attingitCognoscendoEtAmando            : U → Prop
  /-- Whether a creature attains the ultimate end by participating in a likeness of divine goodness. -/
  attingitPerParticipationemSimilitudinis : U → Prop
  /-- Unqualified vs. qualified constitution of beatitude in a candidate `GenusBoni`. -/
  consistitBeatitudoIn                   : GenusBoni → Prop
  /-- Whether beatitude consists in a `GenusBoni` specifically as `finisCuius` or `finisQuo`. -/
  consistitBeatitudoInRatio              : RatioFinis → GenusBoni → Prop
  /-- Qualified constitution of beatitude (separating *simpliciter* from *secundum quid*). -/
  beatitudoQualified                     : QualifiedPred GenusBoni Respectus
  /-- Whether a candidate good is sought purely for the sake of another (`propter aliud`). -/
  quaeriturPropterAliud                  : GenusBoni → Prop
  /-- Whether a candidate good is merely a witness/testimony to prior excellence (`honores`). -/
  estTestimoniumExcellentiae             : GenusBoni → Prop
  /-- Whether a candidate good depends on fallible human knowledge rather than causing goodness (`fama`). -/
  estClaraNotitiaHumana                  : GenusBoni → Prop
  /-- Whether a candidate good has the *ratio* of a principle indifferent to good and evil (`potestas`). -/
  estPrincipiumIndifferensAdBonumEtMalum : GenusBoni → Prop
  /-- Whether a candidate good belongs to the lower/bodily nature rather than the supreme good of man. -/
  estBonumInferiusAnima                  : GenusBoni → Prop
  /-- Whether a candidate good is a *per se* attendant accident (*delectatio*) following possession of the fitting good (`conveniens`). -/
  estAccidensConsequensConveniens        : GenusBoni → Prop
  /-- Whether a candidate good is merely a participated good rather than the universal good itself (`participatio`). -/
  estBonumParticipatum                   : GenusBoni → Prop
  /-- Whether beatitude under a given `RatioFinis` is something uncreated. -/
  estIncreatumRatio                      : RatioFinis → Prop
  /-- Whether beatitude under a given `RatioFinis` is something created existing in man. -/
  estCreatumInHomineRatio                : RatioFinis → Prop
  /-- Whether created beatitude in man is an operation (`actusSecundus`). -/
  beatitudoCreataEstOperatio             : Prop
  /-- Whether created beatitude is identical with mere potency, `habitus`, or `virtus` (first act). -/
  beatitudoCreataEstActusPrimusTantum    : Prop
  /-- Whether an operation of a given `GradusBeatitudinis` is a continuous everlasting act vs. interrupted participation. -/
  estOperatioContinuaPerpetua            : GradusBeatitudinis → Prop
  /-- Condition (`StatusViae`) associated with a grade of beatitude. -/
  statusViaeGradus                       : GradusBeatitudinis → StatusViae
  /-- Mode in which a human potency pertains to beatitude. -/
  pertinetPotentia                       : PotentiaHominis → ModusPertinentiaeAdBeatitudinem → Prop
  /-- Whether the sensitive part pertains antecedently (via phantasms) in imperfect beatitude. -/
  sensitivaPertinetInVia                 : ModusPertinentiaeAdBeatitudinem → Prop
  /-- Whether an act of will (`fruitio` / `delectatio`) attains the absent end or rests in the present end. -/
  voluntasRestatInFinePraesente          : Prop
  /-- Whether the intellect apprehends/renders present the ultimate end itself. -/
  intellectusRedditFinemPraesentem       : Prop
  /-- Whether a speculative operation is sought for its own sake rather than ordered to extrinsic action. -/
  speculatioQuaeriturPropterSe           : Prop
  /-- Whether a given `SpeciesOperationis` constitutes a given `GradusBeatitudinis`. -/
  consistitOperatioIn                    : GradusBeatitudinis → SpeciesOperationis → Prop
  /-- Whether an operation reaches the divine essence (*quid sit Deus*) rather than stopping at sensible effects or created substances. -/
  attingitEssentiamDivinam               : SpeciesOperationis → Prop
  /-- Whether an operation totally quiets the natural desire of the human intellect. -/
  quietatDesideriumIntellectus           : SpeciesOperationis → Prop
  /-- Direct resolution predicate for `I-II.q1.a8` objections (no separate `RES` replies). -/
  obj_q1_a8_directeSoluta                : Nat → Prop
  /-- Resolution predicate recording each objection/reply link of `I-II.q3.a2`. -/
  nexus_q3_a2_verus                      : NexusDisputationis → Prop

/-! ## Question 1: *De ultimo fine humanae vitae* (`I-II.q1.a1`–`I-II.q1.a8`) -/

/--
@provenance st_id="I-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "UltimusFinis", "CausaFinalis", "Intentio", "Consilium", "Ratio"]
@english_summary "Properly human actions are those proceeding from a deliberate will having dominion over its act, and because the end is the object of the will, every properly human action is for an end."
-/
def thesis_I_II_q1_a1 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ (a : S.Actus),
    S.genusActus a = GenusActus.actusHumanus ↔
      S.habetDominiumVoluntatis (S.agensActus a) a) ∧
  (∀ (h : U), S.estNaturaRationalis h → S.estObiectumVoluntatisFinis h) ∧
  (∀ (a : S.Actus),
    S.genusActus a = GenusActus.actusHumanus →
      S.estPropterFinem a ∧ ∃ e : U, S.agitPropterFinem (S.agensActus a) a e)

/--
@provenance st_id="I-II.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "CausaFinalis", "Determinatio", "Ratio", "Motus", "Simpliciter"]
@english_summary "Every agent of necessity acts for an end to yield a determinate effect; thus acting for an end simpliciter is not exclusive to rational nature, though moving oneself to an end through knowledge of the ratio finis is proper to rational creatures."
-/
def thesis_I_II_q1_a2 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ (x : U),
    (S.ontologia.gradus x = GradusEntis.substantiaCompositaRationalis ∨
     S.ontologia.gradus x = GradusEntis.substantiaSeparataAngelus ∨
     S.ontologia.gradus x = GradusEntis.substantiaCorporeaBruta) →
      S.modalis.necessariumExSuppositione (S.habetEffectumDeterminatum x) ∧
      (S.movetSeAdFinem x ∨ S.agiturAdFinemAbAlio x)) ∧
  (∀ (x : U), S.movetSeAdFinem x ↔ S.estNaturaRationalis x) ∧
  (∀ (x : U),
    S.ontologia.gradus x = GradusEntis.substantiaCorporeaBruta →
      ¬ S.estNaturaRationalis x ∧ S.agiturAdFinemAbAlio x ∧ ¬ S.movetSeAdFinem x)

/--
@provenance st_id="I-II.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "CausaFinalis", "PerSe", "PerAccidens", "Intentio"]
@english_summary "Because each thing receives its species from an act rather than potency, human acts receive their moral species per se from the end (the object of the will), not from a merely per accidens end."
-/
def thesis_I_II_q1_a3 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ (a : S.Actus) (e : U),
    S.genusActus a = GenusActus.actusHumanus →
    S.agitPropterFinem (S.agensActus a) a e →
      S.finisEstActusInOrdineMorali a e ∧
      ∃ sp : S.SpeciesActus, S.speciesExFine a e sp CausalitasModus.perSe) ∧
  (∀ (a : S.Actus) (e : U) (sp₁ sp₂ : S.SpeciesActus),
    S.speciesExFine a e sp₁ CausalitasModus.perSe →
    S.speciesExFine a e sp₂ CausalitasModus.perSe →
      sp₁ = sp₂) ∧
  (∀ (a : S.Actus) (e : U) (sp : S.SpeciesActus),
    S.speciesExFine a e sp CausalitasModus.perAccidens →
      ¬ S.speciesExFine a e sp CausalitasModus.perSe)

/--
@provenance st_id="I-II.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "PerSe", "PerAccidens", "Intentio", "Motus", "Simpliciter"]
@english_summary "Simpliciter, there cannot be an infinite regress per se in the order of ends (neither in intention nor in execution); therefore there is an ultimate end of human life."
-/
def thesis_I_II_q1_a4 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ¬ S.proceditInInfinitum CausalitasModus.perSe ∧
  (∀ (h : U), S.estNaturaRationalis h →
    ∃ e : U, S.estUltimusFinis h e) ∧
  (∀ (h e₁ e₂ : U),
    S.subordinaturFini e₁ e₂ CausalitasModus.perSe →
    S.estUltimusFinis h e₁ →
      S.distinctioFinis.idemRe e₁ e₂)

/--
@provenance st_id="I-II.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Simpliciter", "SecundumSe", "Ratio"]
@english_summary "It is impossible for one man's will to be directed simultaneously to diverse real objects as ultimate ends, since the ultimate end wholly satisfies appetite and moves as first principle."
-/
def thesis_I_II_q1_a5 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ∀ (h e₁ e₂ : U),
    S.estNaturaRationalis h →
    S.estUltimusFinis h e₁ →
    S.estUltimusFinis h e₂ →
      S.distinctioFinis.idemRe e₁ e₂ ∧ S.quietatTotaliterAppetitum e₁

/--
@provenance st_id="I-II.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Intentio", "CausaFinalis", "Motus"]
@english_summary "Man necessarily desires whatever he desires for his last end, since every object of will is sought under the ratio of the good and as ordered (explicitly or virtually) to the complete good."
-/
def thesis_I_II_q1_a6 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ∀ (h x : U),
    S.estNaturaRationalis h →
    S.vult h x →
      S.appetitSubRationeBoni h x ∧
      ∃ e : U, S.estUltimusFinis h e ∧ S.ordinatInUltimumFinem h x e

/--
@provenance st_id="I-II.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Ratio", "Simpliciter", "Natura"]
@english_summary "All men agree in the formal notion (ratio) of the ultimate end as the fulfillment of their perfection, yet they do not all agree in the concrete thing in which that notion is sought."
-/
def thesis_I_II_q1_a7 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ (h₁ h₂ : U),
    S.estNaturaRationalis h₁ →
    S.estNaturaRationalis h₂ →
      S.conveniuntInUltimumFinem h₁ h₂ AspectusUltimiFinis.ratioUltimiFinis ∧
      S.convenientiaHominumInFine.secundumQuid AspectusUltimiFinis.ratioUltimiFinis (h₁, h₂)) ∧
  (∃ (h₁ h₂ : U),
    S.estNaturaRationalis h₁ ∧
    S.estNaturaRationalis h₂ ∧
    ¬ S.conveniuntInUltimumFinem h₁ h₂ AspectusUltimiFinis.idInQuoInvenitur ∧
    ¬ S.convenientiaHominumInFine.simpliciter (h₁, h₂))

/--
@provenance st_id="I-II.q1.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Participatio", "Natura", "Ratio", "CausaFinalis"]
@english_summary "Distinguishing finis cuius from finis quo, all creatures concur with man in God as the ultimate end itself (finis cuius), whereas only rational creatures concur in the mode of attainment (finis quo) by knowledge and love. Non-bijective Disputatio: 3 OBJ, 1 SC, 0 separate RES; OBJ_1, OBJ_2, and OBJ_3 are all directly resolved in the respondeo."
-/
def thesis_I_II_q1_a8 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∃ g : U, S.ontologia.gradus g = GradusEntis.actusPurusDeus ∧ S.estBonumIncreatumDeus g) ∧
  (∀ (c : U),
    (S.ontologia.gradus c = GradusEntis.substantiaSeparataAngelus ∨
     S.ontologia.gradus c = GradusEntis.substantiaCompositaRationalis ∨
     S.ontologia.gradus c = GradusEntis.substantiaCorporeaBruta) →
      S.creaturaConvenitInFine c RatioFinis.finisCuius) ∧
  (∀ (c : U),
    (S.ontologia.gradus c = GradusEntis.substantiaSeparataAngelus ∨
     S.ontologia.gradus c = GradusEntis.substantiaCompositaRationalis) →
      S.creaturaConvenitInFine c RatioFinis.finisQuo ∧ S.attingitCognoscendoEtAmando c) ∧
  (∀ (c : U),
    S.ontologia.gradus c = GradusEntis.substantiaCorporeaBruta →
      ¬ S.creaturaConvenitInFine c RatioFinis.finisQuo ∧
      ¬ S.attingitCognoscendoEtAmando c ∧
      S.attingitPerParticipationemSimilitudinis c) ∧
  disputatioMap_I_II_q1_a8.length = 3 ∧
  (∀ n ∈ disputatioMap_I_II_q1_a8,
    n.resIdx = none ∧ n.modus = ModusResponsionis.directRespondeo ∧ S.obj_q1_a8_directeSoluta n.objIdx)

/-! ## Question 2: *In quibus beatitudo hominis consistat* (`I-II.q2.a1`–`I-II.q2.a8`) -/

/--
@provenance st_id="I-II.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "SecundumSe", "Simpliciter"]
@english_summary "Man's happiness cannot consist in wealth (neither natural nor artificial), because wealth is sought for the sake of something else rather than for itself."
-/
def thesis_I_II_q2_a1 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  S.quaeriturPropterAliud GenusBoni.divitiae ∧
  ¬ S.consistitBeatitudoIn GenusBoni.divitiae ∧
  ¬ S.beatitudoQualified.simpliciter GenusBoni.divitiae

/--
@provenance st_id="I-II.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Virtus", "Simpliciter"]
@english_summary "Man's happiness cannot consist in honors, because honor is rendered as a testimony to a prior excellence rather than being the excellence or beatitude itself."
-/
def thesis_I_II_q2_a2 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  S.estTestimoniumExcellentiae GenusBoni.honores ∧
  ¬ S.consistitBeatitudoIn GenusBoni.honores ∧
  ¬ S.beatitudoQualified.simpliciter GenusBoni.honores

/--
@provenance st_id="I-II.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Ratio", "Simpliciter"]
@english_summary "Man's happiness cannot consist in human fame or glory, because fame depends on fallible human knowledge caused by pre-existing goodness rather than constituting supreme goodness itself."
-/
def thesis_I_II_q2_a3 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  S.estClaraNotitiaHumana GenusBoni.famaSiveGloria ∧
  ¬ S.consistitBeatitudoIn GenusBoni.famaSiveGloria ∧
  ¬ S.beatitudoQualified.simpliciter GenusBoni.famaSiveGloria

/--
@provenance st_id="I-II.q2.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "Virtus", "Possibile"]
@english_summary "Man's happiness cannot consist in power, because power has the ratio of a principle rather than an ultimate end and extends indifferently to both good and evil."
-/
def thesis_I_II_q2_a4 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  S.estPrincipiumIndifferensAdBonumEtMalum GenusBoni.potestas ∧
  ¬ S.consistitBeatitudoIn GenusBoni.potestas ∧
  ¬ S.beatitudoQualified.simpliciter GenusBoni.potestas

/--
@provenance st_id="I-II.q2.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Natura", "UltimusFinis", "Simpliciter"]
@english_summary "Man's happiness cannot consist in any bodily good, because man's bodily conservation is not the ultimate end and bodily goods are subordinate to the goods of the soul."
-/
def thesis_I_II_q2_a5 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  S.estBonumInferiusAnima GenusBoni.bonumCorporis ∧
  ¬ S.consistitBeatitudoIn GenusBoni.bonumCorporis ∧
  ¬ S.beatitudoQualified.simpliciter GenusBoni.bonumCorporis

/--
@provenance st_id="I-II.q2.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Accidens", "PerSe", "Conveniens", "Fruitio"]
@english_summary "Man's happiness does not consist essentially in pleasure (voluptas), because delight is a per se attendant accident consequent upon attaining a fitting good rather than the essence of beatitude itself."
-/
def thesis_I_II_q2_a6 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  S.estAccidensConsequensConveniens GenusBoni.voluptas ∧
  ¬ S.consistitBeatitudoIn GenusBoni.voluptas ∧
  ¬ S.consistitBeatitudoInRatio RatioFinis.finisCuius GenusBoni.voluptas ∧
  ¬ S.beatitudoQualified.simpliciter GenusBoni.voluptas

/--
@provenance st_id="I-II.q2.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "Ratio", "Essentia", "Fruitio"]
@english_summary "As finis cuius (the thing itself desired), beatitude cannot consist in any good of the soul; as finis quo (its attainment, use, or enjoyment), something belonging to the soul does pertain to happiness."
-/
def thesis_I_II_q2_a7 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ¬ S.consistitBeatitudoIn GenusBoni.bonumAnimae ∧
  ¬ S.consistitBeatitudoInRatio RatioFinis.finisCuius GenusBoni.bonumAnimae ∧
  S.consistitBeatitudoInRatio RatioFinis.finisQuo GenusBoni.bonumAnimae

/--
@provenance st_id="I-II.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "UltimusFinis", "Esse", "Simpliciter"]
@english_summary "No created good can constitute man's happiness simpliciter as finis cuius, because every created good is participated and only the universal uncreated good (God) wholly quiets the human will."
-/
def thesis_I_II_q2_a8 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ¬ S.consistitBeatitudoIn GenusBoni.aliudBonumCreatum ∧
  (∀ (b : GenusBoni),
    b ≠ GenusBoni.bonumIncreatumDeus →
      S.estBonumParticipatum b ∧ ¬ S.consistitBeatitudoInRatio RatioFinis.finisCuius b) ∧
  S.consistitBeatitudoInRatio RatioFinis.finisCuius GenusBoni.bonumIncreatumDeus ∧
  (∀ (g : U), S.estBonumIncreatumDeus g → S.quietatTotaliterAppetitum g)

/-! ## Question 3: *Quid sit beatitudo* (`I-II.q3.a1`–`I-II.q3.a8`) -/

/--
@provenance st_id="I-II.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "Fruitio", "Esse", "Ratio"]
@english_summary "In respect of the object itself (finis cuius), beatitude is something uncreated (God); in respect of its attainment or enjoyment existing in man (finis quo), beatitude is something created."
-/
def thesis_I_II_q3_a1 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  S.estIncreatumRatio RatioFinis.finisCuius ∧
  ¬ S.estIncreatumRatio RatioFinis.finisQuo ∧
  S.estCreatumInHomineRatio RatioFinis.finisQuo

/--
@provenance st_id="I-II.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "ActusSecundus", "Habitus", "Virtus", "Esse", "Simpliciter"]
@english_summary "Insofar as man's happiness is something created existing in him, it must be an operation (actus secundus), not merely first act (habitus or virtus); perfect happiness is one continuous everlasting operation, unlike imperfect earthly happiness. Non-bijective Disputatio: 6 OBJ, 1 SC, 4 explicit RES (RES_1..RES_4 -> OBJ_1..OBJ_4), and OBJ_5, OBJ_6 resolved directly in the respondeo."
-/
def thesis_I_II_q3_a2 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  S.estCreatumInHomineRatio RatioFinis.finisQuo ∧
  S.beatitudoCreataEstOperatio ∧
  ¬ S.beatitudoCreataEstActusPrimusTantum ∧
  S.estOperatioContinuaPerpetua GradusBeatitudinis.perfecta ∧
  ¬ S.estOperatioContinuaPerpetua GradusBeatitudinis.imperfecta ∧
  S.statusViaeGradus GradusBeatitudinis.perfecta = StatusViae.comprehensorBeatus ∧
  S.statusViaeGradus GradusBeatitudinis.imperfecta = StatusViae.inVia ∧
  disputatioMap_I_II_q3_a2.length = 6 ∧
  (∀ n ∈ disputatioMap_I_II_q3_a2, S.nexus_q3_a2_verus n) ∧
  (∀ n ∈ disputatioMap_I_II_q3_a2,
    (n.objIdx = 5 ∨ n.objIdx = 6) →
      n.resIdx = none ∧ n.modus = ModusResponsionis.directRespondeo)

/--
@provenance st_id="I-II.q3.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Essentia", "Natura", "Simpliciter", "PerSe"]
@english_summary "Essentially, beatitude cannot consist in an operation of the sensitive part, because the uncreated good exceeds sense; the sensitive part pertains only antecedently (via phantasms in imperfect happiness) or consequently (by overflow in the resurrection)."
-/
def thesis_I_II_q3_a3 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ¬ S.pertinetPotentia PotentiaHominis.sensitiva ModusPertinentiaeAdBeatitudinem.essentialiter ∧
  S.sensitivaPertinetInVia ModusPertinentiaeAdBeatitudinem.antecedenter ∧
  S.pertinetPotentia PotentiaHominis.sensitiva ModusPertinentiaeAdBeatitudinem.consequenter ∧
  ¬ S.consistitOperatioIn GradusBeatitudinis.perfecta SpeciesOperationis.operatioSensitiva

/--
@provenance st_id="I-II.q3.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Essentia", "Fruitio", "Accidens", "PerSe", "Ratio"]
@english_summary "The essence of beatitude cannot consist in an act of the will (which desires the absent end or delights in the present end), because the end is first rendered present by an act of the intellect; enjoyment (fruitio) pertains consequently as an attendant perfection."
-/
def thesis_I_II_q3_a4 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ¬ S.pertinetPotentia PotentiaHominis.voluntas ModusPertinentiaeAdBeatitudinem.essentialiter ∧
  S.pertinetPotentia PotentiaHominis.voluntas ModusPertinentiaeAdBeatitudinem.consequenter ∧
  S.voluntasRestatInFinePraesente ∧
  S.intellectusRedditFinemPraesentem ∧
  ¬ S.consistitOperatioIn GradusBeatitudinis.perfecta SpeciesOperationis.actusVoluntatisFruitio

/--
@provenance st_id="I-II.q3.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Ratio", "SecundumSe", "ActusSecundus", "Virtus"]
@english_summary "Beatitude consists in an operation of the speculative intellect rather than the practical intellect, because contemplation of the divine good is the highest operation, sought for its own sake rather than ordered to extrinsic action."
-/
def thesis_I_II_q3_a5 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  S.pertinetPotentia PotentiaHominis.intellectusSpeculativus ModusPertinentiaeAdBeatitudinem.essentialiter ∧
  ¬ S.pertinetPotentia PotentiaHominis.intellectusPracticus ModusPertinentiaeAdBeatitudinem.essentialiter ∧
  S.speculatioQuaeriturPropterSe ∧
  ¬ S.consistitOperatioIn GradusBeatitudinis.perfecta SpeciesOperationis.operatioIntellectusPractici

/--
@provenance st_id="I-II.q3.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "Ratio", "Essentia", "Simpliciter"]
@english_summary "Perfect beatitude cannot consist in the consideration of speculative sciences (which cannot surpass sensible principles to reach the divine essence), though imperfect happiness in this life participates in such contemplation."
-/
def thesis_I_II_q3_a6 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ¬ S.attingitEssentiamDivinam SpeciesOperationis.consideratioScientiarumSpeculativarum ∧
  ¬ S.consistitOperatioIn GradusBeatitudinis.perfecta SpeciesOperationis.consideratioScientiarumSpeculativarum ∧
  S.consistitOperatioIn GradusBeatitudinis.imperfecta SpeciesOperationis.consideratioScientiarumSpeculativarum

/--
@provenance st_id="I-II.q3.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Essentia", "Participatio", "UltimusFinis", "Natura"]
@english_summary "Perfect beatitude cannot consist in the knowledge of separate substances (angels), because human perfection culminates in union with God rather than with any created substance."
-/
def thesis_I_II_q3_a7 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ¬ S.attingitEssentiamDivinam SpeciesOperationis.cognitioSubstantiarumSeparatarum ∧
  ¬ S.consistitOperatioIn GradusBeatitudinis.perfecta SpeciesOperationis.cognitioSubstantiarumSeparatarum

/--
@provenance st_id="I-II.q3.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Essentia", "UltimusFinis", "ActusSecundus", "Ratio", "Simpliciter"]
@english_summary "Final and perfect human beatitude can consist in nothing else than the vision of the divine essence, which alone totally quiets the natural desire of the intellect to know the essence (quid sit) of the First Cause."
-/
def thesis_I_II_q3_a8 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  S.attingitEssentiamDivinam SpeciesOperationis.visioEssentiaeDivinae ∧
  S.quietatDesideriumIntellectus SpeciesOperationis.visioEssentiaeDivinae ∧
  (∀ (op : SpeciesOperationis),
    S.consistitOperatioIn GradusBeatitudinis.perfecta op ↔
      op = SpeciesOperationis.visioEssentiaeDivinae) ∧
  (∀ (op : SpeciesOperationis),
    S.quietatDesideriumIntellectus op →
      op = SpeciesOperationis.visioEssentiaeDivinae)

end FormalSumma.BlindB.I_II_Q01_Q03_DeBeatitudine
