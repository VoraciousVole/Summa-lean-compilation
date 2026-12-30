import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw

/-!
@provenance st_id="I-II.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Ratio", "CausaFinalis", "Determinatio", "Motus", "ActusHumanus", "Accidens", "PerSe", "PerAccidens", "Possibile", "UltimusFinis", "Intentio", "Consilium", "Simpliciter", "SecundumSe", "Beatitudo", "Essentia", "Participatio", "Conveniens", "Virtus", "Habitus", "Fruitio", "ActusSecundus"]
@english_summary "Specification-only formalization of ST I-II qq. 1-3 (De ultimo fine hominis et de beatitudine), covering all 24 articles including non-bijective Disputatio structures for I-II.q1.a8 and I-II.q3.a2."
-/
namespace FormalSumma.BlindA.I_II_Q01_Q03_DeBeatitudine

open FormalSumma.Kernel

/-- Twofold sense of end (`finis`): the thing itself desired (`finisCuius`) vs. its attainment or use (`finisQuo`). -/
inductive ModusFinis where
  | finisCuius
  | finisQuo
  deriving DecidableEq, Repr

/-- Mode in which creatures concur in the ultimate end (`I-II.q1.a8`). -/
inductive ModusAssimilatio where
  | cognoscendoEtAmando
  | participandoSimilitudinem
  deriving DecidableEq, Repr

/-- Candidate goods examined across `I-II.q2.a1`–`a8`. -/
inductive SpeciesBonorumCreati where
  | divitiaeNaturales
  | divitiaeArtificiales
  | honor
  | famaGloria
  | potestas
  | bonumCorporis
  | voluptasDelectatio
  | bonumAnimae
  | bonumIncreatum
  deriving DecidableEq, Repr

/-- Faculties of the soul distinguished in `I-II.q3.a3`–`a5`. -/
inductive PotentiaAnimae where
  | vegetativa
  | sensitiva
  | intellectusSpeculativus
  | intellectusPracticus
  | voluntas
  deriving DecidableEq, Repr

/-- Immanent operation (`operatioImmanens`) vs. transitive action (`actioTransiens`) in `I-II.q3.a2`. -/
inductive GenusOperationis where
  | operatioImmanens
  | actioTransiens
  deriving DecidableEq, Repr

/-- Twofold degree of happiness (`I-II.q3.a2 ad 4`, `a6`, `a7`). -/
inductive GradusBeatitudinis where
  | beatitudoPerfecta
  | beatitudoImperfecta
  deriving DecidableEq, Repr

/-- Way in which a faculty's operation pertains to happiness (`I-II.q3.a3`–`a5`). -/
inductive ModusPertinentiaeAdBeatitudinem where
  | essentialiter
  | antecedenter
  | consequenter
  deriving DecidableEq, Repr

/-- Cognitive mode examined for perfect happiness (`I-II.q3.a6`–`a8`). -/
inductive ModusCognoscendiDeum where
  | scientiaSpeculativa
  | cognitioSubstantiaeSeparatae
  | visioEssentiaeDivinae
  deriving DecidableEq, Repr

/-- Disputatio reply taxonomy matching the corpus mapping tags. -/
inductive GenusResponsionis where
  | refutatioPraemissae
  | distinguoSecundumQuid
  | responsioDirectaInCorpore
  deriving DecidableEq, Repr

/-- Objections of non-bijective article `I-II.q1.a8` (3 OBJ, 0 separate RES; all resolved directly in `respondeo`). -/
inductive ObiectioQ1A8 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Objections of non-bijective article `I-II.q3.a2` (6 OBJ, 4 separate RES, 2 resolved directly in `respondeo`). -/
inductive ObiectioQ3A2 where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | obj6
  deriving DecidableEq, Repr

/-- Separate replies (`ad 1`–`ad 4`) of non-bijective article `I-II.q3.a2`. -/
inductive ResponsioAdQ3A2 where
  | res1
  | res2
  | res3
  | res4
  deriving DecidableEq, Repr

/-- Canonical reply-mode map for `I-II.q1.a8`: every objection is resolved directly in `respondeo`. -/
def genusResponsionis_q1_a8 (_ : ObiectioQ1A8) : GenusResponsionis :=
  GenusResponsionis.responsioDirectaInCorpore

/-- Canonical reply-to-objection map for `I-II.q3.a2` (`RES_1`–`RES_4` mapped to `OBJ_1`–`OBJ_4`). -/
def mappa_q3_a2 : ResponsioAdQ3A2 → ObiectioQ3A2 × GenusResponsionis
  | .res1 => (.obj1, .distinguoSecundumQuid)
  | .res2 => (.obj2, .refutatioPraemissae)
  | .res3 => (.obj3, .distinguoSecundumQuid)
  | .res4 => (.obj4, .refutatioPraemissae)

/-- Predicate identifying the objections of `I-II.q3.a2` resolved directly in `respondeo` (`OBJ_5`, `OBJ_6`). -/
def directaInCorpore_q3_a2 : ObiectioQ3A2 → Bool
  | .obj5 => true
  | .obj6 => true
  | _     => false

/-- Explicit non-bijective Disputatio structure for `I-II.q1.a8` (3 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3). -/
structure DisputatioQ1A8 where
  obicitur                      : ObiectioQ1A8 → Prop
  sedContra                     : Prop
  respondeo                     : Prop
  directaInRespondeo            : ObiectioQ1A8 → Prop
  numerusObiectionum            : Nat
  numerusResponsionumSeparatum  : Nat

/-- Explicit non-bijective Disputatio structure for `I-II.q3.a2` (6 OBJ, 1 SC, 4 RES, DirectResp: OBJ_5, OBJ_6). -/
structure DisputatioQ3A2 where
  obicitur                      : ObiectioQ3A2 → Prop
  sedContra                     : Prop
  respondeo                     : Prop
  solvitPerResponsionem         : ResponsioAdQ3A2 → ObiectioQ3A2 → GenusResponsionis → Prop
  directaInRespondeo            : ObiectioQ3A2 → Prop
  numerusObiectionum            : Nat
  numerusResponsionumSeparatum  : Nat

/--
Specification signature for `ST I-II qq. 1–3` (*De ultimo fine hominis* and *De beatitudine*).
Organizes the ontology, action/teleology predicates, candidate goods, cognitive/appetitive
faculties, modality, distinctions, and non-bijective Disputatio records over a carrier type `U`.
-/
structure SpecI_II_Q01_Q03_DeBeatitudine (U : Type) where
  -- Kernel integrations
  ontologia                     : OntologiaPrima U
  modalis                       : OrdoModalis
  distinctioUltimiFinis         : DistinctioReEtRatione U
  finisQualificatus             : QualifiedPred U Ratio
  -- Sorts of agents and beings
  estHomo                       : U → Prop
  estAgens                      : U → Prop
  estAgensRationalis            : U → Prop
  estCreatura                   : U → Prop
  estCreaturaRationalis         : U → Prop
  estCreaturaIrrationalis       : U → Prop
  estCreatum                    : U → Prop
  recteDispositus               : U → Prop
  statusViae                    : U → StatusViae
  -- Acts, deliberation, and ends (Q1)
  estActus                      : U → Prop
  agit                          : U → U → Prop
  genusActus                    : U → GenusActus
  exVoluntateDeliberata         : U → U → Prop
  habetDominium                 : U → U → Prop
  estFinis                      : U → Prop
  estMedium                     : U → Prop
  agitPropterFinem              : U → U → U → Prop
  tenditAdFinem                 : U → U → Prop
  movetSeAdFinem                : U → Prop
  dirigitAdFinem                : U → U → Prop
  finisActus                    : U → U → CausalitasModus → Prop
  estFinisProximus              : U → U → Prop
  ratioFinis                    : U → Ratio
  ratioUltimiFinis              : U → Ratio
  specieMorali                  : U → Ratio
  datSpeciemMoralem             : U → U → Prop
  ordinaturAdFinem              : U → U → Prop
  priusInExecutione             : U → U → Prop
  estUltimusFinisHomini         : U → U → Prop
  desiderat                     : U → U → Prop
  quietatAppetitum              : U → U → Prop
  estBonumExtra                 : U → U → Prop
  desideratExtra                : U → U → U → Prop
  vult                          : U → U → Prop
  subRationeBoni                : U → U → Prop
  ordinaturPropter              : U → U → U → Prop
  movetAppetitumPropter         : U → U → U → Prop
  estFinisModi                  : U → U → ModusFinis → Prop
  modusAttingendi               : U → ModusAssimilatio
  convenitInModoFinisQuo        : U → U → Prop
  -- Goods and beatitude candidacy (Q2)
  speciesBoni                   : U → SpeciesBonorumCreati
  estBonumCreatum               : U → Prop
  estBonumIncreatum             : U → Prop
  estBonumAnimae                : U → Prop
  estBonumParticipatum          : U → Prop
  estBonumUniversalePerEssentiam : U → Prop
  ordinaturAdAliudBonum         : U → Prop
  ordinaturAdBonum              : U → U → Prop
  minusNobile                   : U → U → Prop
  estSignumExcellentiae         : U → Prop
  estIpsaExcellentia            : U → Prop
  estBeatitudoVera              : U → Prop
  sequiturBeatitudinem          : U → U → Prop
  estNotitiaHumana              : U → Prop
  estNotitiaDivina              : U → Prop
  estMutabilisEtFallibilis      : U → Prop
  causatBonumRei                : U → Prop
  habetRationemPrincipii        : U → Prop
  habetRationemUltimiFinis      : U → Prop
  indifferensAdBonumEtMalum     : U → Prop
  estSummumBonumHomo            : Prop
  estQuiesInBonoHabito          : U → Prop
  estPerSeAccidensBeatitudinis  : U → Prop
  estEssentiaBeatitudinis       : U → Prop
  estInPotentiaAdPerfectionem   : U → Prop
  estActusAnimae                : U → Prop
  totaliterQuietatVoluntatem    : U → Prop
  consistitBeatitudoIn          : U → Prop
  consistitBeatitudoInObiecto   : U → Prop
  consistitBeatitudoModus       : U → ModusFinis → Prop
  -- Essence and operation of beatitude (Q3)
  estBeatitudoUtObiectum        : U → Prop
  estBeatitudoUtAdeptio         : U → Prop
  estOperatio                   : U → Prop
  estActusSecundus              : U → Prop
  estActusPrimusTantum          : U → Prop
  genusOperatio                 : U → GenusOperationis
  gradusBeatitudinis            : U → GradusBeatitudinis
  estInPatria                   : U → Prop
  estInVia                      : U → Prop
  pertinetPerPotentiam          : U → PotentiaAnimae → ModusPertinentiaeAdBeatitudinem → Prop
  pertinetIntellectivaeEssentialiter : U → Prop
  consequiturFinemPerSe         : PotentiaAnimae → U → Prop
  fitPraesensAnimae             : U → Prop
  apprehenditurAbIntellectu     : U → Prop
  contemplatioPropterSe         : U → Prop
  obiectumDivinumOperabileAbHomine : Prop
  modusCognitionis              : U → ModusCognoscendiDeum
  estScientiaSpeculativa        : U → Prop
  exSensibilibusPrincipiis      : U → Prop
  attingitEssentiamPrimaeCausae : U → Prop
  estParticipatioBeatitudinis   : U → U → Prop
  habetVeritatemPerParticipationem : U → Prop
  estPrimaVeritasPerEssentiam   : U → Prop
  videtPerEssentiam             : U → U → Prop
  cognoscitEssentiamPrimaeCausae : U → Prop
  cognoscitTantumQuiaEst        : U → Prop
  quietatDesideriumNaturaleIntellectus : U → Prop
  -- Explicit non-bijective Disputatio records
  disputatio_q1_a8              : DisputatioQ1A8
  disputatio_q3_a2              : DisputatioQ3A2

/--
@provenance st_id="I-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "UltimusFinis", "Ratio", "Intentio", "Determinatio"]
@english_summary "Only actions proceeding from deliberate will are properly human acts (actus humanus), over which man exercises dominion; every such act is performed for an end."
-/
def thesis_I_II_q1_a1 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ h a, S.estHomo h → S.estActus a → S.agit h a →
    (S.genusActus a = GenusActus.actusHumanus ↔ S.exVoluntateDeliberata h a)
    ∧ (S.genusActus a = GenusActus.actusHumanus →
        S.habetDominium h a ∧ ∃ f, S.estFinis f ∧ S.agitPropterFinem h a f))
  ∧ (∀ h a, S.estHomo h → S.estActus a →
      S.genusActus a = GenusActus.actusHominis → ¬ S.exVoluntateDeliberata h a)

/--
@provenance st_id="I-II.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CausaFinalis", "Natura", "Determinatio", "Motus", "Ratio"]
@english_summary "Every agent necessarily acts for an end: rational creatures move themselves toward the end by knowing its ratio, whereas irrational creatures are directed to the end by a rational agent."
-/
def thesis_I_II_q1_a2 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ x, S.estAgens x →
    S.modalis.necessariumExSuppositione (∃ f, S.estFinis f ∧ S.tenditAdFinem x f)
    ∧ ∃ f, S.estFinis f ∧ S.tenditAdFinem x f)
  ∧ (∀ x, S.estCreaturaRationalis x → S.movetSeAdFinem x)
  ∧ (∀ x, S.estCreaturaIrrationalis x →
      ¬ S.movetSeAdFinem x ∧ ∃ d, S.estAgensRationalis d ∧ S.dirigitAdFinem d x)

/--
@provenance st_id="I-II.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "PerSe", "PerAccidens", "CausaFinalis", "Ratio"]
@english_summary "Human acts receive their moral species from their end per se (not per accidens); two human acts with the same proximate per se end ratio share the same moral species."
-/
def thesis_I_II_q1_a3 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ a f, S.estActus a → S.genusActus a = GenusActus.actusHumanus →
    S.finisActus a f CausalitasModus.perSe → S.datSpeciemMoralem f a)
  ∧ (∀ a f, S.estActus a → S.genusActus a = GenusActus.actusHumanus →
      S.finisActus a f CausalitasModus.perAccidens → ¬ S.datSpeciemMoralem f a)
  ∧ (∀ a₁ a₂ f₁ f₂, S.estActus a₁ → S.estActus a₂ →
      S.genusActus a₁ = GenusActus.actusHumanus →
      S.genusActus a₂ = GenusActus.actusHumanus →
      S.finisActus a₁ f₁ CausalitasModus.perSe →
      S.finisActus a₂ f₂ CausalitasModus.perSe →
      S.estFinisProximus a₁ f₁ →
      S.estFinisProximus a₂ f₂ →
      (S.specieMorali a₁ = S.specieMorali a₂ ↔ S.ratioFinis f₁ = S.ratioFinis f₂))

/--
@provenance st_id="I-II.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Simpliciter", "Intentio", "CausaFinalis", "Possibile"]
@english_summary "Absolutely speaking, an infinite regress in ends is impossible both in the order of intention and in the order of execution; therefore human life has an ultimate end."
-/
def thesis_I_II_q1_a4 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (¬ ∃ seq : Nat → U,
      (∀ m n, m ≠ n → seq m ≠ seq n)
      ∧ ∀ n, S.estFinis (seq n) ∧ S.ordinaturAdFinem (seq n) (seq (n + 1)))
  ∧ (¬ ∃ seq : Nat → U,
      (∀ m n, m ≠ n → seq m ≠ seq n)
      ∧ ∀ n, S.estMedium (seq n) ∧ S.priusInExecutione (seq (n + 1)) (seq n))
  ∧ (∀ h, S.estHomo h →
      ∃ f, S.estUltimusFinisHomini h f
        ∧ S.finisQualificatus.simpliciter f
        ∧ ∀ f', S.desiderat h f' → (f' = f ∨ S.ordinaturAdFinem f' f))

/--
@provenance st_id="I-II.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Simpliciter", "Intentio", "Ratio", "Beatitudo"]
@english_summary "It is impossible for a single man's will to be directed simultaneously to several distinct last ends, since the last end quietens the entire appetite as the perfect good."
-/
def thesis_I_II_q1_a5 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ h f₁ f₂, S.estHomo h →
    S.estUltimusFinisHomini h f₁ → S.estUltimusFinisHomini h f₂ → f₁ = f₂)
  ∧ (∀ h f, S.estHomo h → S.estUltimusFinisHomini h f →
      S.quietatAppetitum h f ∧ ¬ ∃ g, S.estBonumExtra g f ∧ S.desideratExtra h f g)

/--
@provenance st_id="I-II.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Intentio", "Motus", "CausaFinalis", "Ratio"]
@english_summary "Whatever a man wills, he wills under the aspect of good and therefore for his last end, which moves the appetite as first mover in all secondary volitions."
-/
def thesis_I_II_q1_a6 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ h x, S.estHomo h → S.vult h x →
    S.subRationeBoni h x
    ∧ ∃ f, S.estUltimusFinisHomini h f ∧ (x = f ∨ S.ordinaturPropter h x f))
  ∧ (∀ h x f, S.estHomo h → S.estUltimusFinisHomini h f →
      S.vult h x → x ≠ f → S.movetAppetitumPropter h f x)

/--
@provenance st_id="I-II.q1.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Ratio", "Beatitudo", "Conveniens", "SecundumSe"]
@english_summary "All men agree in the formal notion (ratio) of the last end, yet differ in the concrete thing in which they place it; the rightly disposed find it in the uncreated good."
-/
def thesis_I_II_q1_a7 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ h₁ h₂ f₁ f₂, S.estHomo h₁ → S.estHomo h₂ →
    S.estUltimusFinisHomini h₁ f₁ → S.estUltimusFinisHomini h₂ f₂ →
    S.ratioUltimiFinis f₁ = S.ratioUltimiFinis f₂)
  ∧ (∃ h₁ h₂ f₁ f₂, S.estHomo h₁ ∧ S.estHomo h₂
      ∧ S.estUltimusFinisHomini h₁ f₁ ∧ S.estUltimusFinisHomini h₂ f₂
      ∧ ¬ S.distinctioUltimiFinis.idemRe f₁ f₂)
  ∧ (∀ h f, S.estHomo h → S.recteDispositus h →
      S.estUltimusFinisHomini h f → S.estBonumIncreatum f)

/--
@provenance st_id="I-II.q1.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Participatio", "Ratio", "Natura", "Simpliciter"]
@english_summary "Non-bijective Disputatio (3 OBJ, 0 RES; DirectResp OBJ_1, OBJ_2, OBJ_3): as finis cuius (God), all creatures concur in the last end; as finis quo, rational creatures attain God by knowing and loving while irrational creatures share a participated likeness."
-/
def thesis_I_II_q1_a8 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ c, S.estCreatura c →
    ∃ g, S.estBonumIncreatum g ∧ S.estFinisModi c g ModusFinis.finisCuius)
  ∧ (∀ r n, S.estCreaturaRationalis r → S.estCreaturaIrrationalis n →
      S.modusAttingendi r = ModusAssimilatio.cognoscendoEtAmando
      ∧ S.modusAttingendi n = ModusAssimilatio.participandoSimilitudinem
      ∧ ¬ S.convenitInModoFinisQuo r n)
  ∧ (S.disputatio_q1_a8.numerusObiectionum = 3
      ∧ S.disputatio_q1_a8.numerusResponsionumSeparatum = 0
      ∧ ∀ o : ObiectioQ1A8,
          genusResponsionis_q1_a8 o = GenusResponsionis.responsioDirectaInCorpore
          ∧ S.disputatio_q1_a8.directaInRespondeo o)

/--
@provenance st_id="I-II.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "CausaFinalis", "Natura"]
@english_summary "Man's happiness cannot consist in natural wealth (ordered to sustaining nature) nor in artificial wealth (ordered to natural wealth)."
-/
def thesis_I_II_q2_a1 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ∀ b, (S.speciesBoni b = SpeciesBonorumCreati.divitiaeNaturales
        ∨ S.speciesBoni b = SpeciesBonorumCreati.divitiaeArtificiales) →
    (S.speciesBoni b = SpeciesBonorumCreati.divitiaeNaturales → S.ordinaturAdAliudBonum b)
    ∧ (S.speciesBoni b = SpeciesBonorumCreati.divitiaeArtificiales →
        ∃ n, S.speciesBoni n = SpeciesBonorumCreati.divitiaeNaturales ∧ S.ordinaturAdBonum b n)
    ∧ ¬ S.consistitBeatitudoIn b

/--
@provenance st_id="I-II.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Ratio", "Essentia", "Virtus"]
@english_summary "Man's happiness cannot consist in honors, for honor is a sign and testimony of excellence accompanying happiness rather than excellence or happiness itself."
-/
def thesis_I_II_q2_a2 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ∀ b, S.speciesBoni b = SpeciesBonorumCreati.honor →
    S.estSignumExcellentiae b
    ∧ ¬ S.estIpsaExcellentia b
    ∧ (∀ beat, S.estBeatitudoVera beat → S.sequiturBeatitudinem b beat)
    ∧ ¬ S.consistitBeatitudoIn b

/--
@provenance st_id="I-II.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Ratio", "Simpliciter", "SecundumSe"]
@english_summary "Man's happiness cannot consist in human fame or glory, which is mutable, fallible knowledge dependent on good rather than causing it, unlike divine knowledge."
-/
def thesis_I_II_q2_a3 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ b, S.speciesBoni b = SpeciesBonorumCreati.famaGloria →
    S.estNotitiaHumana b
    ∧ S.estMutabilisEtFallibilis b
    ∧ ¬ S.causatBonumRei b
    ∧ ¬ S.consistitBeatitudoIn b)
  ∧ (∀ g, S.estNotitiaDivina g → S.causatBonumRei g)

/--
@provenance st_id="I-II.q2.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "Ratio", "Virtus"]
@english_summary "Man's happiness cannot consist in power, because power has the ratio of a principle rather than an ultimate end and is indifferent to good and evil."
-/
def thesis_I_II_q2_a4 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ∀ b, S.speciesBoni b = SpeciesBonorumCreati.potestas →
    S.habetRationemPrincipii b
    ∧ ¬ S.habetRationemUltimiFinis b
    ∧ S.indifferensAdBonumEtMalum b
    ∧ ¬ S.consistitBeatitudoIn b

/--
@provenance st_id="I-II.q2.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Natura", "UltimusFinis", "Essentia"]
@english_summary "Man's happiness cannot consist in any bodily good, because man is not the supreme good and the body is less noble than and ordered to the soul."
-/
def thesis_I_II_q2_a5 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ∀ b, S.speciesBoni b = SpeciesBonorumCreati.bonumCorporis →
    ¬ S.estSummumBonumHomo
    ∧ (∀ a, S.estBonumAnimae a → S.ordinaturAdBonum b a ∧ S.minusNobile b a)
    ∧ ¬ S.consistitBeatitudoIn b

/--
@provenance st_id="I-II.q2.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Fruitio", "Accidens", "PerSe", "Essentia"]
@english_summary "Man's happiness does not essentially consist in pleasure (delectatio), which is repose in an attained good and a per se proper concomitant (accidens per se) following upon happiness."
-/
def thesis_I_II_q2_a6 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ∀ b, S.speciesBoni b = SpeciesBonorumCreati.voluptasDelectatio →
    S.estQuiesInBonoHabito b
    ∧ S.estPerSeAccidensBeatitudinis b
    ∧ ¬ S.estEssentiaBeatitudinis b
    ∧ ¬ S.consistitBeatitudoIn b

/--
@provenance st_id="I-II.q2.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "Essentia", "Fruitio", "Natura"]
@english_summary "As finis cuius (the object itself), happiness cannot be any good of the soul since the soul is in potency to perfection; yet as finis quo (attainment or enjoyment), happiness involves an act of the soul."
-/
def thesis_I_II_q2_a7 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ∀ b, S.speciesBoni b = SpeciesBonorumCreati.bonumAnimae →
    S.estInPotentiaAdPerfectionem b
    ∧ ¬ S.consistitBeatitudoInObiecto b
    ∧ ¬ S.consistitBeatitudoModus b ModusFinis.finisCuius
    ∧ ∃ actus, S.estActusAnimae actus ∧ S.consistitBeatitudoModus actus ModusFinis.finisQuo

/--
@provenance st_id="I-II.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "Essentia", "UltimusFinis", "Esse"]
@english_summary "No created good can constitute man's objective happiness, because every created good is participated and fails to quieten the will's desire for the universal good per essentiam, which is God alone."
-/
def thesis_I_II_q2_a8 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ b, S.estBonumCreatum b →
    S.estBonumParticipatum b
    ∧ ¬ S.estBonumUniversalePerEssentiam b
    ∧ ¬ S.totaliterQuietatVoluntatem b
    ∧ ¬ S.consistitBeatitudoInObiecto b)
  ∧ (∃ g, S.estBonumIncreatum g
      ∧ S.estBonumUniversalePerEssentiam g
      ∧ S.totaliterQuietatVoluntatem g
      ∧ S.consistitBeatitudoInObiecto g)

/--
@provenance st_id="I-II.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "Essentia", "Fruitio", "Esse"]
@english_summary "As finis cuius (the object itself), beatitude is something uncreated (God); as finis quo (the created attainment and enjoyment existing in the soul), beatitude is something created and distinct from its uncreated object."
-/
def thesis_I_II_q3_a1 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∃ g, S.estBonumIncreatum g
    ∧ S.estBeatitudoUtObiectum g
    ∧ S.consistitBeatitudoModus g ModusFinis.finisCuius)
  ∧ (∃ c, S.estCreatum c
      ∧ S.estBeatitudoUtAdeptio c
      ∧ S.consistitBeatitudoModus c ModusFinis.finisQuo
      ∧ ¬ S.estBonumIncreatum c)
  ∧ (∀ g c, S.estBeatitudoUtObiectum g → S.estBeatitudoUtAdeptio c → g ≠ c)

/--
@provenance st_id="I-II.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "ActusSecundus", "Habitus", "Essentia", "UltimusFinis"]
@english_summary "Non-bijective Disputatio (6 OBJ, 4 RES mapped to OBJ_1–OBJ_4, DirectResp OBJ_5, OBJ_6): created happiness is an immanent operation (actus secundus), not merely a habit or potency; it is twofold: perfect (in patria) and imperfect (in via)."
-/
def thesis_I_II_q3_a2 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ c, S.estBeatitudoUtAdeptio c →
    S.estOperatio c
    ∧ S.estActusSecundus c
    ∧ ¬ S.estActusPrimusTantum c
    ∧ S.genusOperatio c = GenusOperationis.operatioImmanens)
  ∧ (∃ bp bi,
      S.gradusBeatitudinis bp = GradusBeatitudinis.beatitudoPerfecta
      ∧ S.gradusBeatitudinis bi = GradusBeatitudinis.beatitudoImperfecta
      ∧ S.estInPatria bp
      ∧ S.estInVia bi)
  ∧ (S.disputatio_q3_a2.numerusObiectionum = 6
      ∧ S.disputatio_q3_a2.numerusResponsionumSeparatum = 4
      ∧ (∀ r : ResponsioAdQ3A2,
          S.disputatio_q3_a2.solvitPerResponsionem r (mappa_q3_a2 r).1 (mappa_q3_a2 r).2)
      ∧ (∀ o : ObiectioQ3A2,
          directaInCorpore_q3_a2 o = true → S.disputatio_q3_a2.directaInRespondeo o)
      ∧ (∀ o : ObiectioQ3A2,
          directaInCorpore_q3_a2 o = false → ¬ S.disputatio_q3_a2.directaInRespondeo o)
      ∧ (mappa_q3_a2 ResponsioAdQ3A2.res1
          = (ObiectioQ3A2.obj1, GenusResponsionis.distinguoSecundumQuid))
      ∧ (mappa_q3_a2 ResponsioAdQ3A2.res2
          = (ObiectioQ3A2.obj2, GenusResponsionis.refutatioPraemissae))
      ∧ (mappa_q3_a2 ResponsioAdQ3A2.res3
          = (ObiectioQ3A2.obj3, GenusResponsionis.distinguoSecundumQuid))
      ∧ (mappa_q3_a2 ResponsioAdQ3A2.res4
          = (ObiectioQ3A2.obj4, GenusResponsionis.refutatioPraemissae)))

/--
@provenance st_id="I-II.q3.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Essentia", "Natura", "ActusSecundus"]
@english_summary "Happiness belongs essentially to the intellective part alone, never essentially to the vegetative or sensitive parts; sensitive operations pertain antecedently to imperfect happiness in via and consequently to perfect happiness."
-/
def thesis_I_II_q3_a3 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ c, S.estBeatitudoUtAdeptio c →
    ¬ S.pertinetPerPotentiam c PotentiaAnimae.sensitiva ModusPertinentiaeAdBeatitudinem.essentialiter
    ∧ ¬ S.pertinetPerPotentiam c PotentiaAnimae.vegetativa ModusPertinentiaeAdBeatitudinem.essentialiter
    ∧ S.pertinetIntellectivaeEssentialiter c)
  ∧ (∀ bi, S.gradusBeatitudinis bi = GradusBeatitudinis.beatitudoImperfecta → S.estInVia bi →
      S.pertinetPerPotentiam bi PotentiaAnimae.sensitiva ModusPertinentiaeAdBeatitudinem.antecedenter)
  ∧ (∀ bp, S.gradusBeatitudinis bp = GradusBeatitudinis.beatitudoPerfecta →
      S.pertinetPerPotentiam bp PotentiaAnimae.sensitiva ModusPertinentiaeAdBeatitudinem.consequenter)

/--
@provenance st_id="I-II.q3.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Fruitio", "Essentia", "ActusSecundus", "Intentio"]
@english_summary "Essentially, happiness consists in an operation of the intellect (which makes the intelligible end present), not of the will; delight in the will pertains consequently as the repose of fruition."
-/
def thesis_I_II_q3_a4 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ c, S.estBeatitudoUtAdeptio c →
    (S.pertinetPerPotentiam c PotentiaAnimae.intellectusSpeculativus
        ModusPertinentiaeAdBeatitudinem.essentialiter
      ∨ S.pertinetPerPotentiam c PotentiaAnimae.intellectusPracticus
        ModusPertinentiaeAdBeatitudinem.essentialiter)
    ∧ ¬ S.pertinetPerPotentiam c PotentiaAnimae.voluntas
        ModusPertinentiaeAdBeatitudinem.essentialiter
    ∧ S.pertinetPerPotentiam c PotentiaAnimae.voluntas
        ModusPertinentiaeAdBeatitudinem.consequenter
    ∧ ¬ S.consequiturFinemPerSe PotentiaAnimae.voluntas c
    ∧ (S.consequiturFinemPerSe PotentiaAnimae.intellectusSpeculativus c
        ∨ S.consequiturFinemPerSe PotentiaAnimae.intellectusPracticus c))
  ∧ (∀ x, S.estFinis x → (S.fitPraesensAnimae x ↔ S.apprehenditurAbIntellectu x))

/--
@provenance st_id="I-II.q3.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Ratio", "Essentia", "ActusSecundus", "SecundumSe"]
@english_summary "Perfect happiness consists in an operation of the speculative rather than the practical intellect, because contemplation of God is sought for its own sake and God is not an object makeable by human action."
-/
def thesis_I_II_q3_a5 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  ∀ c, S.estBeatitudoUtAdeptio c →
    S.gradusBeatitudinis c = GradusBeatitudinis.beatitudoPerfecta →
    S.pertinetPerPotentiam c PotentiaAnimae.intellectusSpeculativus
      ModusPertinentiaeAdBeatitudinem.essentialiter
    ∧ ¬ S.pertinetPerPotentiam c PotentiaAnimae.intellectusPracticus
      ModusPertinentiaeAdBeatitudinem.essentialiter
    ∧ S.contemplatioPropterSe c
    ∧ ¬ S.obiectumDivinumOperabileAbHomine

/--
@provenance st_id="I-II.q3.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "Ratio", "Essentia", "SecundumSe"]
@english_summary "Perfect happiness cannot consist in the consideration of speculative sciences (drawn from sensible principles and unable to reach the essence of the First Cause), though imperfect happiness participates in them."
-/
def thesis_I_II_q3_a6 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ bp, S.estBeatitudoUtAdeptio bp →
    S.gradusBeatitudinis bp = GradusBeatitudinis.beatitudoPerfecta →
    S.modusCognitionis bp ≠ ModusCognoscendiDeum.scientiaSpeculativa)
  ∧ (∀ s, S.estScientiaSpeculativa s →
      S.exSensibilibusPrincipiis s ∧ ¬ S.attingitEssentiamPrimaeCausae s)
  ∧ (∃ bi s, S.estBeatitudoUtAdeptio bi
      ∧ S.gradusBeatitudinis bi = GradusBeatitudinis.beatitudoImperfecta
      ∧ S.estScientiaSpeculativa s
      ∧ S.estParticipatioBeatitudinis bi s)

/--
@provenance st_id="I-II.q3.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Participatio", "Essentia", "Ratio"]
@english_summary "Perfect happiness cannot consist in the knowledge of separate substances (angels), which possess truth by participation rather than per essentiam; only imperfect happiness can participate therein."
-/
def thesis_I_II_q3_a7 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ a, S.ontologia.gradus a = GradusEntis.substantiaSeparataAngelus →
    S.habetVeritatemPerParticipationem a ∧ ¬ S.estPrimaVeritasPerEssentiam a)
  ∧ (∀ bp, S.estBeatitudoUtAdeptio bp →
      S.gradusBeatitudinis bp = GradusBeatitudinis.beatitudoPerfecta →
      S.modusCognitionis bp ≠ ModusCognoscendiDeum.cognitioSubstantiaeSeparatae)
  ∧ (∃ bi a, S.estBeatitudoUtAdeptio bi
      ∧ S.gradusBeatitudinis bi = GradusBeatitudinis.beatitudoImperfecta
      ∧ S.ontologia.gradus a = GradusEntis.substantiaSeparataAngelus
      ∧ S.estParticipatioBeatitudinis bi a)

/--
@provenance st_id="I-II.q3.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Essentia", "UltimusFinis", "Esse", "ActusSecundus"]
@english_summary "Final and perfect happiness consists exclusively in the vision of the divine essence (actus purus), which alone satisfies the intellect's natural desire to know the essence (quid est) of the First Cause."
-/
def thesis_I_II_q3_a8 {U : Type} (S : SpecI_II_Q01_Q03_DeBeatitudine U) : Prop :=
  (∀ bp, S.estBeatitudoUtAdeptio bp →
    S.gradusBeatitudinis bp = GradusBeatitudinis.beatitudoPerfecta →
    S.modusCognitionis bp = ModusCognoscendiDeum.visioEssentiaeDivinae
    ∧ S.cognoscitEssentiamPrimaeCausae bp
    ∧ S.quietatDesideriumNaturaleIntellectus bp
    ∧ ∃ g, S.ontologia.gradus g = GradusEntis.actusPurusDeus ∧ S.videtPerEssentiam bp g)
  ∧ (∀ c, S.estBeatitudoUtAdeptio c →
      S.cognoscitTantumQuiaEst c →
      ¬ S.quietatDesideriumNaturaleIntellectus c
      ∧ S.gradusBeatitudinis c ≠ GradusBeatitudinis.beatitudoPerfecta)

end FormalSumma.BlindA.I_II_Q01_Q03_DeBeatitudine
