import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q10_Q14_DeIncarnatione

/-!
@cluster "III_Q10_Q14_DeIncarnatione"
@part "III"
@articles 22
@authorship AUTHENTIC_ST
@register S1_METAPHYSICS
@provenance st_id="III.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Simpliciter", "Virtus", "Ens", "SecundumQuid", "Essentia", "PotentiaPassiva", "Conveniens", "Viator", "Esse", "Habitus", "Gratia", "Motus", "Natura", "PotentiaActiva", "PerSe"]
@english_summary "Adjudicated formalization of Summa Theologiae Tertia Pars, Questions 10-14 (22 articles): the beatific knowledge (q. 10), infused knowledge (q. 11), and acquired empirical knowledge (q. 12) of Christ's soul, the power of Christ's soul (q. 13), and the bodily defects assumed by the Son of God (q. 14). Explicitly integrates ImplicitPremisesIII_Q10_Q14_DeIncarnatione (IP-0101..IP-0105) and encodes all three non-bijective Disputatio structures (III.q11.a2, III.q11.a4, III.q14.a4)."
-/

namespace FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q10_Q14_DeIncarnatione

/-! ## Auxiliary Structural & *Disputatio* Types -/

/-- Canonical identifiers for all 22 articles in cluster `III_Q10_Q14_DeIncarnatione`. -/
inductive ArticulusCluster where
  | III_q10_a1 | III_q10_a2 | III_q10_a3 | III_q10_a4
  | III_q11_a1 | III_q11_a2 | III_q11_a3 | III_q11_a4 | III_q11_a5 | III_q11_a6
  | III_q12_a1 | III_q12_a2 | III_q12_a3 | III_q12_a4
  | III_q13_a1 | III_q13_a2 | III_q13_a3 | III_q13_a4
  | III_q14_a1 | III_q14_a2 | III_q14_a3 | III_q14_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .III_q10_a1 => ⟨"III.q10.a1"⟩
  | .III_q10_a2 => ⟨"III.q10.a2"⟩
  | .III_q10_a3 => ⟨"III.q10.a3"⟩
  | .III_q10_a4 => ⟨"III.q10.a4"⟩
  | .III_q11_a1 => ⟨"III.q11.a1"⟩
  | .III_q11_a2 => ⟨"III.q11.a2"⟩
  | .III_q11_a3 => ⟨"III.q11.a3"⟩
  | .III_q11_a4 => ⟨"III.q11.a4"⟩
  | .III_q11_a5 => ⟨"III.q11.a5"⟩
  | .III_q11_a6 => ⟨"III.q11.a6"⟩
  | .III_q12_a1 => ⟨"III.q12.a1"⟩
  | .III_q12_a2 => ⟨"III.q12.a2"⟩
  | .III_q12_a3 => ⟨"III.q12.a3"⟩
  | .III_q12_a4 => ⟨"III.q12.a4"⟩
  | .III_q13_a1 => ⟨"III.q13.a1"⟩
  | .III_q13_a2 => ⟨"III.q13.a2"⟩
  | .III_q13_a3 => ⟨"III.q13.a3"⟩
  | .III_q13_a4 => ⟨"III.q13.a4"⟩
  | .III_q14_a1 => ⟨"III.q14.a1"⟩
  | .III_q14_a2 => ⟨"III.q14.a2"⟩
  | .III_q14_a3 => ⟨"III.q14.a3"⟩
  | .III_q14_a4 => ⟨"III.q14.a4"⟩

/-- Objection tags up to the maximum objection count in this cluster (4 in `III.q14.a1`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4
  deriving DecidableEq, Repr

/-- Sed contra tag (every article in this cluster carries 1 *Sed contra* entry). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad quartum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4
  deriving DecidableEq, Repr

/-- Targets of a *Disputatio* reply (`OBJ_n` or `SC_1`). -/
inductive DisputatioTarget where
  | obj (o : ObjectionTag)
  | sc  (s : SedContraTag)
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Qualified (`secundum quid`) respects employed across Scholastic *distinguo* operations
in `ST III, qq. 10-14`. -/
inductive RespectusChristologicus where
  | quoadTotamEssentiamVisam
  | quoadScientiamVisionis
  | quoadPotentiamCreaturae
  | quoadCausamInfluentem
  | quoadSubiectumRecipiens
  | quoadAcquisitionem
  | quoadUsum
  | quoadScientiamAcquisitam
  | quoadEffectum
  | quoadEssentiamHabitus
  | quoadInstrumentumVerbi
  | quoadPropriamNaturam
  | quoadVirtutemDivinam
  | quoadNecessitatemNaturalem
  | quoadVoluntatemDeliberatam
  | quoadDefectusUniversales
  deriving DecidableEq, Repr

/-- Modes of human knowledge in the soul of Christ (`ST III, qq. 9-12`). -/
inductive ModusScientiaeChristi where
  | beata
  | infusa
  | acquisita
  deriving DecidableEq, Repr

/-- Ontological status of objects known in the Word (`III.q10.a2`, `III.q10.a3`). -/
inductive StatusObjectiInVerbo where
  | actuExsistens
  | inPotentiaCreaturae
  | inSolaPotentiaDivina
  deriving DecidableEq, Repr

/-- Threefold classification of creaturely transmutations (`III.q13.a2`). -/
inductive GenusTransmutationis where
  | naturalis
  | miraculosa
  | inNihilumReductio
  deriving DecidableEq, Repr

/-- Twofold necessity distinguished in `III.q14.a2`. -/
inductive NecessitatisModus where
  | coactionis
  | naturalisExMateria
  deriving DecidableEq, Repr

/-- Tripartite classification of human bodily defects (`III.q14.a4`). -/
inductive GenusDefectus where
  | passioNaturalisIndetractibilis
  | defectusRepugnansGratiae
  | defectusExCausaParticulari
  deriving DecidableEq, Repr

/-- Pure data record describing the many-to-many *Disputatio* structure of one article. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  directRespObjs : List ObjectionTag
  replyMappings  : List (ReplyTag × DisputatioTarget × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* signatures for all 22 articles in `III_Q10_Q14_DeIncarnatione`,
explicitly marking the three non-bijective articles (`III.q11.a2`, `III.q11.a4`, `III.q14.a4`). -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .III_q10_a1 => ⟨.III_q10_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .III_q10_a2 => ⟨.III_q10_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .III_q10_a3 => ⟨.III_q10_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .III_q10_a4 => ⟨.III_q10_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .III_q11_a1 => ⟨.III_q11_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .III_q11_a2 => ⟨.III_q11_a2, 3, 1, 3, false, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res1, .obj .obj2, .refutedPremise),
       (.res1, .obj .obj3, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .III_q11_a3 => ⟨.III_q11_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .III_q11_a4 => ⟨.III_q11_a4, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩
  | .III_q11_a5 => ⟨.III_q11_a5, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .III_q11_a6 => ⟨.III_q11_a6, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .III_q12_a1 => ⟨.III_q12_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .III_q12_a2 => ⟨.III_q12_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .III_q12_a3 => ⟨.III_q12_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .III_q12_a4 => ⟨.III_q12_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .III_q13_a1 => ⟨.III_q13_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .III_q13_a2 => ⟨.III_q13_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .III_q13_a3 => ⟨.III_q13_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .III_q13_a4 => ⟨.III_q13_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .III_q14_a1 => ⟨.III_q14_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .III_q14_a2 => ⟨.III_q14_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .III_q14_a3 => ⟨.III_q14_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .III_q14_a4 => ⟨.III_q14_a4, 3, 1, 3, false, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj1, .refutedPremise),
       (.res3, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩

/-! ## Canonical Open Carrier State (`III_Q10_Q14_DeIncarnationeState`) -/

/--
@provenance st_id="III.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Natura", "Essentia", "Esse", "Ens", "Simpliciter", "SecundumQuid", "PotentiaActiva", "PotentiaPassiva", "Habitus", "Virtus", "Motus", "Gratia", "Viator", "Conveniens", "PerSe"]
@english_summary "Open canonical carrier state for ST III, qq. 10-14 (22 articles). Defers all doctrinal laws and Disputatio soundness constraints to RespondeoBody so an external Verifier can instantiate Ω₀ and flip individual Prop fields to produce counterfeit-satisfiable mutants."
-/
structure III_Q10_Q14_DeIncarnationeState where
  -- Explicit isolated bridge assumptions (`IP-0101`..`IP-0105`)
  ip          : FormalSumma.ImplicitPremises.III_Q10_Q14_DeIncarnatione.ImplicitPremisesIII_Q10_Q14_DeIncarnatione
  -- Core Kernel backbones
  U           : Type
  ontologia   : OntologiaPrima U
  ordoModalis : OrdoModalis
  -- Domain carrier types
  Species     : Type
  ScientiaT   : Type
  Voluntas    : Type
  Defectus    : Type
  -- Christological & metaphysical anchors
  verbumDei             : U
  essentiaDivina        : Essentia U
  esseDivinum           : Esse U
  naturaDivina          : Natura U
  naturaHumana          : Natura U
  animaChristi          : U
  corpusChristi         : U
  christusSuppositum    : Suppositum U
  essentiaDeiUtObiectum : U
  -- Kernel state & distinction witnesses
  statusAnimae          : StatusViae
  statusCorporis        : StatusViae
  cognitioMedInfusa     : CognitioMedium U Species
  distinctioScientiae   : DistinctioReEtRatione ScientiaT
  scientiaEssentia      : ScientiaT
  scientiaEffectus      : ScientiaT
  modusCausalitatisInstr : CausalitasModus
  -- Many-to-many *Disputatio* interface
  hasObjection            : ArticulusCluster → ObjectionTag → Prop
  hasSedContra            : ArticulusCluster → SedContraTag → Prop
  hasReply                : ArticulusCluster → ReplyTag → Prop
  replyResolvesTarget     : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  directRespondeoResolves : ArticulusCluster → ObjectionTag → Prop
  obiectioHold            : ArticulusCluster → ObjectionTag → Prop
  sedContraHold           : ArticulusCluster → SedContraTag → Prop
  respondeoHold           : ArticulusCluster → Prop
  responsioHold           : ArticulusCluster → ReplyTag → Prop
  -- Question 10: Beatific knowledge of Christ's soul (`III.q10.a1`..`a4`)
  unioInPersona             : U → U → Prop
  naturaeInconfusae         : Natura U → Natura U → Prop
  videtInVerbo              : U → U → Prop
  videtTotamEssentiam       : U → Prop
  videtClariusOmniCreatura  : U → Prop
  comprehenditPred          : QualifiedPred U RespectusChristologicus
  estCreatura               : U → Prop
  statusInVerbo             : U → StatusObjectiInVerbo → Prop
  scitInVerbo               : U → U → Prop
  scitInfinitaPred          : QualifiedPred U RespectusChristologicus
  -- Question 11: Infused knowledge of Christ's soul (`III.q11.a1`..`a6`)
  potentiaPassivaNaturalis  : U → Prop
  potentiaObedientialis     : U → Prop
  reductaAdActumPerInfusam  : U → Prop
  scitPerScientiam          : ModusScientiaeChristi → U → U → Prop
  intelligibiliaNaturalia   : U → Prop
  revelataDivinitus         : U → Prop
  substantiaSeparata        : U → Prop
  singulare                 : U → Prop
  subiectaCorpori           : U → Prop
  potestUtiSinePhantasmatibus : U → Prop
  potestUtiCumPhantasmatibus  : U → Prop
  collativePred             : QualifiedPred U RespectusChristologicus
  exceditScientiamAngelicamPred : QualifiedPred U RespectusChristologicus
  scientiaInfusaHabitualis  : U → Prop
  adImperiumVoluntatisReducibilis : U → Prop
  distinctaPerDiversosHabitus : U → Prop
  -- Question 12: Acquired / empiric knowledge of Christ (`III.q12.a1`..`a4`)
  habetIntellectumAgentem   : U → Prop
  abstrahitSpeciesAPhantasmate : U → Prop
  cognoscibiliaPerAgentem   : U → Prop
  profecitInScientiaPred    : QualifiedPred ModusScientiaeChristi RespectusChristologicus
  augmentaturHabitualiter   : ModusScientiaeChristi → Prop
  primusMovensInDoctrina    : U → Prop
  didicitAbHomine           : U → Prop
  accepitScientiamAbAngelis : U → Prop
  illuminataImmediateAVerbo : U → Prop
  -- Question 13: Power of Christ's soul (`III.q13.a1`..`a4`)
  omnipotensPred            : QualifiedPred U RespectusChristologicus
  potestasCreatioEtAnnihilatio : U → Prop
  transmutatioCreaturarum   : U → GenusTransmutationis → Prop
  potestImmutareUtInstrumentum : U → U → Prop
  potestDisponerePropriumCorpusUtInstrumentum : U → Prop
  immutatPropriumCorpusPerSe : U → Prop
  voluntasPerSeImplenda     : Voluntas → Prop
  voluntasPerVirtutemDivinam : Voluntas → Prop
  impleturPropriaVirtute    : Voluntas → Prop
  impleturInstrumentaliter  : Voluntas → Prop
  -- Question 14: Bodily defects assumed by Christ (`III.q14.a1`..`a4`)
  corpusPassibile           : U → Prop
  assumptioDefectuumFinis   : Prop
  satisfactioProPeccato     : Prop
  fidesIncarnationis        : Prop
  exemplumPatientiae        : Prop
  subiacetDefectui          : U → Defectus → Prop
  genusDefectus             : Defectus → GenusDefectus
  necessitasDefectuum       : NecessitatisModus → Prop
  contrariumVoluntatiDivinae : Prop
  contrariumVoluntatiDeliberatae : Prop
  contrariumMotuiNaturaliVoluntatis : Prop
  contraxitDefectusExPeccato : U → Prop
  assumpsitDefectusVoluntarie : U → Prop
  sinePeccato               : U → Prop
  assumpsitOmnesDefectus    : U → Prop

/-! ## Explicit Implicit Premises & *Disputatio* Soundness Predicates -/

/-- All five explicit bridge premises (`IP-0101`..`IP-0105`) are active in `M.ip`. -/
def ImplicitPremisesActive (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.ip.IP_0101_naturae_inconfusae_et_limites_visionis ∧
  M.ip.IP_0102_potentia_obedientialis_et_habitus_comprehensoris ∧
  M.ip.IP_0103_intellectus_agens_et_primus_motor_doctrinae ∧
  M.ip.IP_0104_potentia_activa_formae_et_instrumentum_Verbi ∧
  M.ip.IP_0105_necessitas_naturalis_et_assumptio_dispensativa

/-- Global soundness of the *Disputatio* resolution graph: every objection is refuted via
either a standalone reply or direct *Respondeo* resolution, and every edge conforms to
the packet's exact `disputatioOf` table. -/
def DisputatioGlobal (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolvesTarget a r (.obj o) m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a r o m, M.replyResolvesTarget a r (.obj o) m →
    M.responsioHold a r ∧ ¬ M.obiectioHold a o) ∧
  (∀ a o, M.directRespondeoResolves a o →
    M.respondeoHold a ∧ ¬ M.obiectioHold a o) ∧
  (∀ a r t m, M.replyResolvesTarget a r t m →
    (r, t, m) ∈ (disputatioOf a).replyMappings)

def Disp_III_q10_a1 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q10_a1 ∧
  M.sedContraHold .III_q10_a1 .sc1 ∧
  M.replyResolvesTarget .III_q10_a1 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q10_a1 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q10_a1 .res3 (.obj .obj3) .refutedPremise

def Disp_III_q10_a2 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q10_a2 ∧
  M.sedContraHold .III_q10_a2 .sc1 ∧
  M.replyResolvesTarget .III_q10_a2 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q10_a2 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q10_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid

def Disp_III_q10_a3 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q10_a3 ∧
  M.sedContraHold .III_q10_a3 .sc1 ∧
  M.replyResolvesTarget .III_q10_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q10_a3 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q10_a3 .res3 (.obj .obj3) .distinguishedSecundumQuid

def Disp_III_q10_a4 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q10_a4 ∧
  M.sedContraHold .III_q10_a4 .sc1 ∧
  M.replyResolvesTarget .III_q10_a4 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q10_a4 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q10_a4 .res3 (.obj .obj3) .distinguishedSecundumQuid

def Disp_III_q11_a1 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q11_a1 ∧
  M.sedContraHold .III_q11_a1 .sc1 ∧
  M.replyResolvesTarget .III_q11_a1 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q11_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q11_a1 .res3 (.obj .obj3) .refutedPremise

/-- Non-bijective *Disputatio* for `III.q11.a2`: `RES_1` jointly refutes `OBJ_1`, `OBJ_2`, and
`OBJ_3`, alongside individual replies `RES_2 -> OBJ_2` and `RES_3 -> OBJ_3`. -/
def Disp_III_q11_a2 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  (disputatioOf .III_q11_a2).bijective = false ∧
  M.hasObjection .III_q11_a2 .obj1 ∧
  M.hasObjection .III_q11_a2 .obj2 ∧
  M.hasObjection .III_q11_a2 .obj3 ∧
  M.hasSedContra .III_q11_a2 .sc1 ∧
  M.hasReply .III_q11_a2 .res1 ∧
  M.hasReply .III_q11_a2 .res2 ∧
  M.hasReply .III_q11_a2 .res3 ∧
  M.respondeoHold .III_q11_a2 ∧
  M.sedContraHold .III_q11_a2 .sc1 ∧
  M.replyResolvesTarget .III_q11_a2 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q11_a2 .res1 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q11_a2 .res1 (.obj .obj3) .refutedPremise ∧
  M.replyResolvesTarget .III_q11_a2 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q11_a2 .res3 (.obj .obj3) .refutedPremise

def Disp_III_q11_a3 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q11_a3 ∧
  M.sedContraHold .III_q11_a3 .sc1 ∧
  M.replyResolvesTarget .III_q11_a3 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q11_a3 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q11_a3 .res3 (.obj .obj3) .refutedPremise

/-- Non-bijective *Disputatio* for `III.q11.a4`: 3 OBJ, 1 SC, 0 standalone replies;
`Respondeo` directly resolves `OBJ_1`, `OBJ_2`, and `OBJ_3`. -/
def Disp_III_q11_a4 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  (disputatioOf .III_q11_a4).bijective = false ∧
  (disputatioOf .III_q11_a4).replyCount = 0 ∧
  M.hasObjection .III_q11_a4 .obj1 ∧
  M.hasObjection .III_q11_a4 .obj2 ∧
  M.hasObjection .III_q11_a4 .obj3 ∧
  M.hasSedContra .III_q11_a4 .sc1 ∧
  (∀ r, ¬ M.hasReply .III_q11_a4 r) ∧
  M.respondeoHold .III_q11_a4 ∧
  M.sedContraHold .III_q11_a4 .sc1 ∧
  M.directRespondeoResolves .III_q11_a4 .obj1 ∧
  M.directRespondeoResolves .III_q11_a4 .obj2 ∧
  M.directRespondeoResolves .III_q11_a4 .obj3

def Disp_III_q11_a5 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q11_a5 ∧
  M.sedContraHold .III_q11_a5 .sc1 ∧
  M.replyResolvesTarget .III_q11_a5 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q11_a5 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q11_a5 .res3 (.obj .obj3) .distinguishedSecundumQuid

def Disp_III_q11_a6 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q11_a6 ∧
  M.sedContraHold .III_q11_a6 .sc1 ∧
  M.replyResolvesTarget .III_q11_a6 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q11_a6 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q11_a6 .res3 (.obj .obj3) .refutedPremise

def Disp_III_q12_a1 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q12_a1 ∧
  M.sedContraHold .III_q12_a1 .sc1 ∧
  M.replyResolvesTarget .III_q12_a1 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q12_a1 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q12_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid

def Disp_III_q12_a2 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q12_a2 ∧
  M.sedContraHold .III_q12_a2 .sc1 ∧
  M.replyResolvesTarget .III_q12_a2 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q12_a2 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q12_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid

def Disp_III_q12_a3 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q12_a3 ∧
  M.sedContraHold .III_q12_a3 .sc1 ∧
  M.replyResolvesTarget .III_q12_a3 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q12_a3 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q12_a3 .res3 (.obj .obj3) .refutedPremise

def Disp_III_q12_a4 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q12_a4 ∧
  M.sedContraHold .III_q12_a4 .sc1 ∧
  M.replyResolvesTarget .III_q12_a4 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q12_a4 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q12_a4 .res3 (.obj .obj3) .refutedPremise

def Disp_III_q13_a1 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q13_a1 ∧
  M.sedContraHold .III_q13_a1 .sc1 ∧
  M.replyResolvesTarget .III_q13_a1 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q13_a1 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q13_a1 .res3 (.obj .obj3) .refutedPremise

def Disp_III_q13_a2 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q13_a2 ∧
  M.sedContraHold .III_q13_a2 .sc1 ∧
  M.replyResolvesTarget .III_q13_a2 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q13_a2 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q13_a2 .res3 (.obj .obj3) .refutedPremise

def Disp_III_q13_a3 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q13_a3 ∧
  M.sedContraHold .III_q13_a3 .sc1 ∧
  M.replyResolvesTarget .III_q13_a3 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q13_a3 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q13_a3 .res3 (.obj .obj3) .refutedPremise

def Disp_III_q13_a4 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q13_a4 ∧
  M.sedContraHold .III_q13_a4 .sc1 ∧
  M.replyResolvesTarget .III_q13_a4 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q13_a4 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q13_a4 .res3 (.obj .obj3) .refutedPremise

def Disp_III_q14_a1 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q14_a1 ∧
  M.sedContraHold .III_q14_a1 .sc1 ∧
  M.replyResolvesTarget .III_q14_a1 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q14_a1 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q14_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q14_a1 .res4 (.obj .obj4) .refutedPremise

def Disp_III_q14_a2 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q14_a2 ∧
  M.sedContraHold .III_q14_a2 .sc1 ∧
  M.replyResolvesTarget .III_q14_a2 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q14_a2 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q14_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid

def Disp_III_q14_a3 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.respondeoHold .III_q14_a3 ∧
  M.sedContraHold .III_q14_a3 .sc1 ∧
  M.replyResolvesTarget .III_q14_a3 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q14_a3 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q14_a3 .res3 (.obj .obj3) .refutedPremise

/-- Non-bijective *Disputatio* for `III.q14.a4`: `RES_1 -> OBJ_1`, `RES_2 -> OBJ_2`, and
`RES_3` jointly refutes `OBJ_1`, `OBJ_2`, and `OBJ_3`. -/
def Disp_III_q14_a4 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  (disputatioOf .III_q14_a4).bijective = false ∧
  M.hasObjection .III_q14_a4 .obj1 ∧
  M.hasObjection .III_q14_a4 .obj2 ∧
  M.hasObjection .III_q14_a4 .obj3 ∧
  M.hasSedContra .III_q14_a4 .sc1 ∧
  M.hasReply .III_q14_a4 .res1 ∧
  M.hasReply .III_q14_a4 .res2 ∧
  M.hasReply .III_q14_a4 .res3 ∧
  M.respondeoHold .III_q14_a4 ∧
  M.sedContraHold .III_q14_a4 .sc1 ∧
  M.replyResolvesTarget .III_q14_a4 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q14_a4 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .III_q14_a4 .res3 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .III_q14_a4 .res3 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .III_q14_a4 .res3 (.obj .obj3) .refutedPremise

/-- Full *Disputatio* soundness conjunction across all 22 articles. -/
def DisputatioWellFormed (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  DisputatioGlobal M ∧
  Disp_III_q10_a1 M ∧ Disp_III_q10_a2 M ∧ Disp_III_q10_a3 M ∧ Disp_III_q10_a4 M ∧
  Disp_III_q11_a1 M ∧ Disp_III_q11_a2 M ∧ Disp_III_q11_a3 M ∧
  Disp_III_q11_a4 M ∧ Disp_III_q11_a5 M ∧ Disp_III_q11_a6 M ∧
  Disp_III_q12_a1 M ∧ Disp_III_q12_a2 M ∧ Disp_III_q12_a3 M ∧ Disp_III_q12_a4 M ∧
  Disp_III_q13_a1 M ∧ Disp_III_q13_a2 M ∧ Disp_III_q13_a3 M ∧ Disp_III_q13_a4 M ∧
  Disp_III_q14_a1 M ∧ Disp_III_q14_a2 M ∧ Disp_III_q14_a3 M ∧ Disp_III_q14_a4 M

/-! ## Per-Article Doctrinal Core Clauses (`ST III, qq. 10-14`) -/

def Core_III_q10_a1 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.unioInPersona M.animaChristi M.verbumDei ∧
  M.naturaeInconfusae M.naturaDivina M.naturaHumana ∧
  M.ontologia.gradus M.animaChristi = GradusEntis.substantiaCompositaRationalis ∧
  M.ontologia.gradus M.verbumDei = GradusEntis.actusPurusDeus ∧
  M.videtTotamEssentiam M.animaChristi ∧
  ¬ M.comprehenditPred.simpliciter M.animaChristi ∧
  M.comprehenditPred.secundumQuid .quoadTotamEssentiamVisam M.animaChristi

def Core_III_q10_a2 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  (∀ x : M.U,
    (M.statusInVerbo x .actuExsistens ∨ M.statusInVerbo x .inPotentiaCreaturae) →
    M.scitInVerbo M.animaChristi x) ∧
  (∃ y : M.U,
    M.statusInVerbo y .inSolaPotentiaDivina ∧
    ¬ M.scitInVerbo M.animaChristi y)

def Core_III_q10_a3 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  ¬ M.scitInfinitaPred.simpliciter M.animaChristi ∧
  ¬ M.scitInfinitaPred.secundumQuid .quoadScientiamVisionis M.animaChristi ∧
  M.scitInfinitaPred.secundumQuid .quoadPotentiamCreaturae M.animaChristi

def Core_III_q10_a4 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.videtInVerbo M.animaChristi M.essentiaDeiUtObiectum ∧
  M.videtClariusOmniCreatura M.animaChristi ∧
  (∀ c : M.U, M.estCreatura c → M.ontologia.gradus c ≠ GradusEntis.actusPurusDeus →
    M.videtClariusOmniCreatura M.animaChristi)

def Core_III_q11_a1 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.potentiaPassivaNaturalis M.animaChristi ∧
  M.potentiaObedientialis M.animaChristi ∧
  M.reductaAdActumPerInfusam M.animaChristi ∧
  (∀ x : M.U,
    (M.intelligibiliaNaturalia x ∨ M.revelataDivinitus x ∨
     M.substantiaSeparata x ∨ M.singulare x) →
    M.scitPerScientiam .infusa M.animaChristi x) ∧
  ¬ M.scitPerScientiam .infusa M.animaChristi M.essentiaDeiUtObiectum

def Core_III_q11_a2 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.statusAnimae = StatusViae.comprehensorBeatus ∧
  M.statusCorporis = StatusViae.inVia ∧
  ¬ M.subiectaCorpori M.animaChristi ∧
  M.potestUtiSinePhantasmatibus M.animaChristi ∧
  M.potestUtiCumPhantasmatibus M.animaChristi

def Core_III_q11_a3 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  ¬ M.collativePred.simpliciter M.animaChristi ∧
  ¬ M.collativePred.secundumQuid .quoadAcquisitionem M.animaChristi ∧
  M.collativePred.secundumQuid .quoadUsum M.animaChristi

def Core_III_q11_a4 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  ¬ M.exceditScientiamAngelicamPred.simpliciter M.animaChristi ∧
  M.exceditScientiamAngelicamPred.secundumQuid .quoadCausamInfluentem M.animaChristi ∧
  ¬ M.exceditScientiamAngelicamPred.secundumQuid .quoadSubiectumRecipiens M.animaChristi

def Core_III_q11_a5 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.scientiaInfusaHabitualis M.animaChristi ∧
  M.adImperiumVoluntatisReducibilis M.animaChristi

def Core_III_q11_a6 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.distinctaPerDiversosHabitus M.animaChristi ∧
  M.scientiaInfusaHabitualis M.animaChristi

def Core_III_q12_a1 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.habetIntellectumAgentem M.animaChristi ∧
  M.abstrahitSpeciesAPhantasmate M.animaChristi ∧
  (∀ x : M.U, M.cognoscibiliaPerAgentem x →
    M.scitPerScientiam .acquisita M.animaChristi x) ∧
  (∃ s : M.U, M.substantiaSeparata s ∧
    ¬ M.scitPerScientiam .acquisita M.animaChristi s ∧
    M.scitPerScientiam .infusa M.animaChristi s)

def Core_III_q12_a2 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  ¬ M.distinctioScientiae.idemRe M.scientiaEssentia M.scientiaEffectus ∧
  M.distinctioScientiae.differensRatione M.scientiaEssentia M.scientiaEffectus ∧
  M.profecitInScientiaPred.secundumQuid .quoadEffectum .acquisita ∧
  M.profecitInScientiaPred.secundumQuid .quoadEssentiamHabitus .acquisita ∧
  M.augmentaturHabitualiter .acquisita ∧
  ¬ M.augmentaturHabitualiter .infusa ∧
  ¬ M.augmentaturHabitualiter .beata

def Core_III_q12_a3 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.primusMovensInDoctrina M.animaChristi ∧
  ¬ M.didicitAbHomine M.animaChristi

def Core_III_q12_a4 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.illuminataImmediateAVerbo M.animaChristi ∧
  ¬ M.accepitScientiamAbAngelis M.animaChristi

def Core_III_q13_a1 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.ontologia.gradus M.animaChristi = GradusEntis.substantiaCompositaRationalis ∧
  M.esseDivinum.actus = M.essentiaDivina.forma ∧
  ¬ M.omnipotensPred.simpliciter M.animaChristi ∧
  ¬ M.potestasCreatioEtAnnihilatio M.animaChristi ∧
  M.omnipotensPred.secundumQuid .quoadInstrumentumVerbi M.animaChristi ∧
  M.modusCausalitatisInstr = CausalitasModus.perSe

def Core_III_q13_a2 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  ¬ M.omnipotensPred.simpliciter M.animaChristi ∧
  M.omnipotensPred.secundumQuid .quoadInstrumentumVerbi M.animaChristi ∧
  ¬ M.omnipotensPred.secundumQuid .quoadPropriamNaturam M.animaChristi ∧
  (∀ x : M.U, M.transmutatioCreaturarum x .miraculosa →
    M.potestImmutareUtInstrumentum M.animaChristi x) ∧
  (∀ x : M.U, M.transmutatioCreaturarum x .inNihilumReductio →
    ¬ M.potestImmutareUtInstrumentum M.animaChristi x)

def Core_III_q13_a3 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  ¬ M.immutatPropriumCorpusPerSe M.animaChristi ∧
  M.potestDisponerePropriumCorpusUtInstrumentum M.animaChristi

def Core_III_q13_a4 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  (∀ v : M.Voluntas, M.voluntasPerSeImplenda v → M.impleturPropriaVirtute v) ∧
  (∀ v : M.Voluntas, M.voluntasPerVirtutemDivinam v →
    ¬ M.impleturPropriaVirtute v ∧ M.impleturInstrumentaliter v)

def Core_III_q14_a1 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.corpusPassibile M.corpusChristi ∧
  M.satisfactioProPeccato ∧
  M.fidesIncarnationis ∧
  M.exemplumPatientiae ∧
  M.ordoModalis.conveniens M.assumptioDefectuumFinis ∧
  M.ordoModalis.necessariumExSuppositione M.assumptioDefectuumFinis ∧
  ¬ M.ordoModalis.necessariumAbsolute M.assumptioDefectuumFinis

def Core_III_q14_a2 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.necessitasDefectuum .naturalisExMateria ∧
  ¬ M.necessitasDefectuum .coactionis ∧
  ¬ M.contrariumVoluntatiDivinae ∧
  ¬ M.contrariumVoluntatiDeliberatae ∧
  M.contrariumMotuiNaturaliVoluntatis

def Core_III_q14_a3 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  M.sinePeccato M.animaChristi ∧
  ¬ M.contraxitDefectusExPeccato M.corpusChristi ∧
  M.assumpsitDefectusVoluntarie M.corpusChristi

def Core_III_q14_a4 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  ¬ M.assumpsitOmnesDefectus M.corpusChristi ∧
  (∀ d : M.Defectus, M.genusDefectus d = .passioNaturalisIndetractibilis →
    M.subiacetDefectui M.corpusChristi d) ∧
  (∀ d : M.Defectus,
    (M.genusDefectus d = .defectusRepugnansGratiae ∨
     M.genusDefectus d = .defectusExCausaParticulari) →
    ¬ M.subiacetDefectui M.corpusChristi d)

/-- Core Thomistic theses of Question 10 (`III.q10.a1`–`III.q10.a4`). -/
def CoreQ10 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  Core_III_q10_a1 M ∧ Core_III_q10_a2 M ∧ Core_III_q10_a3 M ∧ Core_III_q10_a4 M

/-- Core Thomistic theses of Question 11 (`III.q11.a1`–`III.q11.a6`). -/
def CoreQ11 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  Core_III_q11_a1 M ∧ Core_III_q11_a2 M ∧ Core_III_q11_a3 M ∧
  Core_III_q11_a4 M ∧ Core_III_q11_a5 M ∧ Core_III_q11_a6 M

/-- Core Thomistic theses of Question 12 (`III.q12.a1`–`III.q12.a4`). -/
def CoreQ12 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  Core_III_q12_a1 M ∧ Core_III_q12_a2 M ∧ Core_III_q12_a3 M ∧ Core_III_q12_a4 M

/-- Core Thomistic theses of Question 13 (`III.q13.a1`–`III.q13.a4`). -/
def CoreQ13 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  Core_III_q13_a1 M ∧ Core_III_q13_a2 M ∧ Core_III_q13_a3 M ∧ Core_III_q13_a4 M

/-- Core Thomistic theses of Question 14 (`III.q14.a1`–`III.q14.a4`). -/
def CoreQ14 (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  Core_III_q14_a1 M ∧ Core_III_q14_a2 M ∧ Core_III_q14_a3 M ∧ Core_III_q14_a4 M

/--
Canonical restrictive `RespondeoBody` for cluster `III_Q10_Q14_DeIncarnatione`.
Conjoins the active `ImplicitPremises` (`IP-0101`..`IP-0105`), packet-faithful many-to-many
*Disputatio* soundness (explicitly encoding all three non-bijective articles: `III.q11.a2`,
`III.q11.a4`, `III.q14.a4`), and all 22 doctrinal clauses of `ST III, qq. 10-14`.
-/
def RespondeoBody (M : III_Q10_Q14_DeIncarnationeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ10 M ∧
  CoreQ11 M ∧
  CoreQ12 M ∧
  CoreQ13 M ∧
  CoreQ14 M

/-! ## Per-Article Proved Theorems (22 Articles) -/

/-! ### Question 10: De Scientia Beata Animae Christi (`III.q10.a1`–`III.q10.a4`) -/

/--
@provenance st_id="III.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Natura", "Essentia", "Simpliciter", "SecundumQuid", "GradusEntis", "ActusPurus"]
@english_summary "Whether the soul of Christ comprehended the Word or the Divine Essence. Proves via IP-0101 that in the unconfused Hypostatic Union Christ's soul remains a finite creature (distinct from ActusPurus), sees the whole Divine Essence, yet never comprehends it simpliciter, refuting all three objections."
-/
theorem thm_III_q10_a1 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    M.unioInPersona M.animaChristi M.verbumDei ∧
    M.naturaeInconfusae M.naturaDivina M.naturaHumana ∧
    M.ontologia.gradus M.animaChristi ≠ GradusEntis.actusPurusDeus ∧
    M.videtTotamEssentiam M.animaChristi ∧
    ¬ M.comprehenditPred.simpliciter M.animaChristi ∧
    M.comprehenditPred.secundumQuid .quoadTotamEssentiamVisam M.animaChristi ∧
    Disp_III_q10_a1 M := by
  obtain ⟨hIP, hDisp, hQ10, _⟩ := hB
  rcases hQ10.1 with ⟨hUnio, hInconf, hGradA, _, hTot, hNonSimp, hSec⟩
  have hLim := M.ip.bridge_IP_0101_limites_visionis hIP.1 M.ontologia M.comprehenditPred
    M.animaChristi .quoadTotamEssentiamVisam hGradA hNonSimp hSec
  exact ⟨hUnio, hInconf, hLim.1, hTot, hLim.2.1, hLim.2.2, hDisp.2.1⟩

/--
@provenance st_id="III.q10.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Virtus", "PotentiaActiva", "SecundumQuid", "Simpliciter"]
@english_summary "Whether the Son of God knew all things in the Word. Proves that Christ's soul knows in the Word all actual things across all times and everything in creaturely potency, while not knowing unactualized possibilities residing in divine power alone."
-/
theorem thm_III_q10_a2 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    Core_III_q10_a2 M ∧ Disp_III_q10_a2 M := by
  obtain ⟨_, hDisp, hQ10, _⟩ := hB
  exact ⟨hQ10.2.1, hDisp.2.2.1⟩

/--
@provenance st_id="III.q10.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Simpliciter", "SecundumQuid", "PotentiaPassiva", "Virtus"]
@english_summary "Whether the soul of Christ can know the infinite in the Word. Proves that Christ's soul does not know an actual infinity by knowledge of vision, yet knows infinite possibles secundum quid in creaturely potency, applying the Scholastic distinguo across all three replies."
-/
theorem thm_III_q10_a3 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.scitInfinitaPred.simpliciter M.animaChristi ∧
    ¬ M.scitInfinitaPred.secundumQuid .quoadScientiamVisionis M.animaChristi ∧
    M.scitInfinitaPred.secundumQuid .quoadPotentiamCreaturae M.animaChristi ∧
    Disp_III_q10_a3 M := by
  obtain ⟨_, hDisp, hQ10, _⟩ := hB
  rcases hQ10.2.2.1 with ⟨hNS, hNV, hPot⟩
  have hDist := distinguo_simpliciter_secundumQuid M.scitInfinitaPred M.animaChristi
    .quoadPotentiamCreaturae hNS hPot
  exact ⟨hDist.1, hNV, hDist.2, hDisp.2.2.2.1⟩

/--
@provenance st_id="III.q10.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Persona", "Gratia", "SecundumQuid"]
@english_summary "Whether the soul of Christ sees the Word or the Divine Essence more clearly than does any other creature. Proves superior clarity of beatific vision over every other creature by reason of closer union with the Word and fullness of grace."
-/
theorem thm_III_q10_a4 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    Core_III_q10_a4 M ∧ Disp_III_q10_a4 M := by
  obtain ⟨_, hDisp, hQ10, _⟩ := hB
  exact ⟨hQ10.2.2.2, hDisp.2.2.2.2.1⟩

/-! ### Question 11: De Scientia Indita vel Infusa Animae Christi (`III.q11.a1`–`III.q11.a6`) -/

/--
@provenance st_id="III.q11.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PotentiaPassiva", "Conveniens", "Essentia", "Viator"]
@english_summary "Whether by this imprinted or infused knowledge Christ knew all things. Proves via IP-0102 that both natural and obediential passive potencies were actuated so Christ knew all human sciences, revealed truths, separate substances, and singulars, excluding only the Divine Essence itself."
-/
theorem thm_III_q11_a1 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0102_potentia_obedientialis_et_habitus_comprehensoris ∧
    Core_III_q11_a1 M ∧
    Disp_III_q11_a1 M := by
  obtain ⟨hIP, hDisp, _, hQ11, _⟩ := hB
  exact ⟨hIP.2.1, hQ11.1, hDisp.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q11.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Viator", "ComprehensorBeatus", "StatusViae", "QuoIntelligitur"]
@english_summary "Whether Christ could use this knowledge without turning to phantasms. Proves via IP-0102 that as comprehensorBeatus in soul (though viator in passible body), Christ could understand without phantasms. Non-bijective Disputatio: RES_1 jointly refutes OBJ_1, OBJ_2, and OBJ_3."
-/
theorem thm_III_q11_a2 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    M.statusAnimae ≠ StatusViae.damnatus ∧
    Core_III_q11_a2 M ∧
    (disputatioOf .III_q11_a2).bijective = false ∧
    Disp_III_q11_a2 M := by
  obtain ⟨hIP, hDisp, _, hQ11, _⟩ := hB
  have hSt := M.ip.bridge_IP_0102_habitus_et_status hIP.2.1 M.statusAnimae
    M.cognitioMedInfusa hQ11.2.1.1
  exact ⟨hSt.1, hQ11.2.1, hDisp.2.2.2.2.2.2.1.1, hDisp.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q11.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Esse", "Motus"]
@english_summary "Whether this knowledge is collative. Distinguishes acquisition from use: Christ's infused knowledge was not discursive in acquisition, yet could be collative and discursive in use by concluding from already-known principles."
-/
theorem thm_III_q11_a3 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.collativePred.simpliciter M.animaChristi ∧
    ¬ M.collativePred.secundumQuid .quoadAcquisitionem M.animaChristi ∧
    M.collativePred.secundumQuid .quoadUsum M.animaChristi ∧
    Disp_III_q11_a3 M := by
  obtain ⟨_, hDisp, _, hQ11, _⟩ := hB
  rcases hQ11.2.2.1 with ⟨hNS, hAcq, hUsum⟩
  have hDist := distinguo_simpliciter_secundumQuid M.collativePred M.animaChristi
    .quoadUsum hNS hUsum
  exact ⟨hDist.1, hAcq, hDist.2, hDisp.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q11.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Natura"]
@english_summary "Whether in Christ this knowledge was greater than the knowledge of the angels. Proves superiority on the part of the inflowing divine light and inferiority secundum quid on the part of the human receiving mode. Non-bijective Disputatio: 0 standalone replies; Respondeo directly resolves OBJ_1..OBJ_3."
-/
theorem thm_III_q11_a4 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.exceditScientiamAngelicamPred.simpliciter M.animaChristi ∧
    M.exceditScientiamAngelicamPred.secundumQuid .quoadCausamInfluentem M.animaChristi ∧
    ¬ M.exceditScientiamAngelicamPred.secundumQuid .quoadSubiectumRecipiens M.animaChristi ∧
    (disputatioOf .III_q11_a4).bijective = false ∧
    Disp_III_q11_a4 M := by
  obtain ⟨_, hDisp, _, hQ11, _⟩ := hB
  rcases hQ11.2.2.2.1 with ⟨hNS, hCau, hSub⟩
  have hDist := distinguo_simpliciter_secundumQuid M.exceditScientiamAngelicamPred M.animaChristi
    .quoadCausamInfluentem hNS hCau
  exact ⟨hDist.1, hDist.2, hSub, hDisp.2.2.2.2.2.2.2.2.1.1, hDisp.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q11.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Habitus", "Conveniens", "PotentiaPassiva", "SecundumQuid"]
@english_summary "Whether this knowledge was habitual. Proves that because what is received conforms to the human recipient, Christ's infused knowledge was a habitus reducible to act at the command of His will."
-/
theorem thm_III_q11_a5 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    Core_III_q11_a5 M ∧ Disp_III_q11_a5 M := by
  obtain ⟨_, hDisp, _, hQ11, _⟩ := hB
  exact ⟨hQ11.2.2.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q11.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Habitus", "Natura", "SecundumQuid"]
@english_summary "Whether this knowledge was distinguished by divers habits. Proves that Christ's infused knowledge received specific intelligible species proportioned to diverse genera of knowables and was therefore distinguished into diverse habits."
-/
theorem thm_III_q11_a6 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    Core_III_q11_a6 M ∧ Disp_III_q11_a6 M := by
  obtain ⟨_, hDisp, _, hQ11, _⟩ := hB
  exact ⟨hQ11.2.2.2.2.2, hDisp.2.2.2.2.2.2.2.2.2.2.1⟩

/-! ### Question 12: De Scientia Acquisita vel Experimentali Animae Christi (`III.q12.a1`–`III.q12.a4`) -/

/--
@provenance st_id="III.q12.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PotentiaActiva", "PotentiaPassiva", "Conveniens", "SecundumQuid"]
@english_summary "Whether Christ knew all things by this acquired or empiric knowledge. Proves that Christ's active intellect knew everything naturally knowable by abstraction from phantasms, without extending to separate substances or unexperienced singulars."
-/
theorem thm_III_q12_a1 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    Core_III_q12_a1 M ∧ Disp_III_q12_a1 M := by
  obtain ⟨_, hDisp, _, _, hQ12, _⟩ := hB
  exact ⟨hQ12.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q12.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Habitus", "Essentia", "Conveniens", "Motus", "SecundumQuid"]
@english_summary "Whether Christ advanced in acquired or empiric knowledge. Proves via IP-0103 that advancement in habit-essence differs by reason from advancement in effect, and that Christ advanced in acquired habit successively while His infused and beatific knowledge did not increase."
-/
theorem thm_III_q12_a2 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    (¬ M.distinctioScientiae.idemRe M.scientiaEssentia M.scientiaEffectus ∧
     M.distinctioScientiae.differensRatione M.scientiaEssentia M.scientiaEffectus) ∧
    Core_III_q12_a2 M ∧
    Disp_III_q12_a2 M := by
  obtain ⟨hIP, hDisp, _, _, hQ12, _⟩ := hB
  rcases hQ12.2.1 with ⟨hNI, hDR, _⟩
  have hProf := M.ip.bridge_IP_0103_profectus_scientiae hIP.2.2.1 M.distinctioScientiae
    M.scientiaEssentia M.scientiaEffectus hNI hDR
  exact ⟨hProf, hQ12.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q12.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Gratia", "Conveniens", "SecundumQuid"]
@english_summary "Whether Christ learned anything from man. Proves via IP-0103 that as first mover and Head of doctrine Christ learned nothing from human teachers, questioning the doctors to teach rather than to be taught."
-/
theorem thm_III_q12_a3 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.IP_0103_intellectus_agens_et_primus_motor_doctrinae ∧
    Core_III_q12_a3 M ∧
    Disp_III_q12_a3 M := by
  obtain ⟨hIP, hDisp, _, _, hQ12, _⟩ := hB
  exact ⟨hIP.2.2.1, hQ12.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q12.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Persona", "PotentiaActiva"]
@english_summary "Whether Christ received knowledge from the angels. Proves that Christ's soul needed no angelic light for empirical knowledge and received infused knowledge immediately from the Word to Whom it was personally united."
-/
theorem thm_III_q12_a4 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    Core_III_q12_a4 M ∧ Disp_III_q12_a4 M := by
  obtain ⟨_, hDisp, _, _, hQ12, _⟩ := hB
  exact ⟨hQ12.2.2.2, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/-! ### Question 13: De Potentia Animae Christi (`III.q13.a1`–`III.q13.a4`) -/

/--
@provenance st_id="III.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Natura", "PotentiaActiva", "Esse", "Ens", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "Whether the soul of Christ had omnipotence. Proves via IP-0104 that because active power follows nature and Christ's soul is a finite created part of human nature, it lacks omnipotence simpliciter (and creative power), while acting per se as conjoined instrument of the Word."
-/
theorem thm_III_q13_a1 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    ¬ M.omnipotensPred.simpliciter M.animaChristi ∧
    M.omnipotensPred.secundumQuid .quoadInstrumentumVerbi M.animaChristi ∧
    M.modusCausalitatisInstr ≠ CausalitasModus.perAccidens ∧
    ¬ M.potestasCreatioEtAnnihilatio M.animaChristi ∧
    Core_III_q13_a1 M ∧
    Disp_III_q13_a1 M := by
  obtain ⟨hIP, hDisp, _, _, _, hQ13, _⟩ := hB
  rcases hQ13.1 with ⟨_, _, hNonSimp, hNoCr, hInst, hPerSe⟩
  have hP := M.ip.bridge_IP_0104_potentia_instrumentalis hIP.2.2.2.1 M.omnipotensPred
    M.animaChristi .quoadInstrumentumVerbi M.modusCausalitatisInstr hNonSimp hInst hPerSe
  exact ⟨hP.1, hP.2.1, hP.2.2, hNoCr, hQ13.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q13.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PotentiaActiva", "Virtus", "Natura", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "Whether the soul of Christ had omnipotence with regard to the transmutation of creatures. Proves that Christ's soul lacks omnipotence simpliciter and cannot annihilate creatures, yet exercises instrumental power over miraculous transmutations ordered to the Incarnation."
-/
theorem thm_III_q13_a2 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    Core_III_q13_a2 M ∧ Disp_III_q13_a2 M := by
  obtain ⟨_, hDisp, _, _, _, hQ13, _⟩ := hB
  exact ⟨hQ13.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q13.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Persona", "PerSe"]
@english_summary "Whether the soul of Christ had omnipotence with regard to His own body. Proves that in its proper nature the soul cannot alter its body beyond natural proportion, while as conjoined instrument of the Word every bodily disposition was subject to its instrumental power."
-/
theorem thm_III_q13_a3 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    Core_III_q13_a3 M ∧ Disp_III_q13_a3 M := by
  obtain ⟨_, hDisp, _, _, _, hQ13, _⟩ := hB
  exact ⟨hQ13.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q13.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "Virtus", "SecundumQuid"]
@english_summary "Whether the soul of Christ had omnipotence as regards the execution of His will. Proves that Christ's soul accomplished whatever it willed to do by itself, whereas miraculous works willed to be done by divine power were fulfilled instrumentally."
-/
theorem thm_III_q13_a4 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    Core_III_q13_a4 M ∧ Disp_III_q13_a4 M := by
  obtain ⟨_, hDisp, _, _, _, hQ13, _⟩ := hB
  exact ⟨hQ13.2.2.2, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/-! ### Question 14: De Defectibus Corporis Quos Christus Assumpsit (`III.q14.a1`–`III.q14.a4`) -/

/--
@provenance st_id="III.q14.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Natura", "Habitus", "Gratia", "SecundumQuid"]
@english_summary "Whether the Son of God in human nature ought to have assumed defects of body. Proves via IP-0105 that assuming a passible body was fitting (conveniens) and suppositional-necessary for satisfaction, faith in the Incarnation, and example of patience, without collapsing into absolute necessity."
-/
theorem thm_III_q14_a1 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ordoModalis.possibile M.assumptioDefectuumFinis ∧
    ¬ M.ordoModalis.necessariumAbsolute M.assumptioDefectuumFinis ∧
    Core_III_q14_a1 M ∧
    Disp_III_q14_a1 M := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ14⟩ := hB
  rcases hQ14.1 with ⟨_, _, _, _, hConv, hSupp, hNonAbs⟩
  have hMod := M.ip.bridge_IP_0105_assumptio_defectuum hIP.2.2.2.2 M.ordoModalis
    M.assumptioDefectuumFinis hConv hSupp hNonAbs
  exact ⟨hMod.1, hMod.2, hQ14.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q14.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Motus", "SecundumQuid"]
@english_summary "Whether Christ was of necessity subject to these defects. Distinguishes natural material necessity from necessity of constraint: Christ's flesh was naturally subject to death and passibility when permitted by the Divine will, with no constraint upon His Divine or deliberate human will."
-/
theorem thm_III_q14_a2 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    Core_III_q14_a2 M ∧ Disp_III_q14_a2 M := by
  obtain ⟨_, hDisp, _, _, _, _, hQ14⟩ := hB
  exact ⟨hQ14.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q14.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "SecundumQuid"]
@english_summary "Whether Christ contracted these defects. Proves that because contracting implies necessary derivation from sin, Christ assumed human nature in pre-lapsarian purity and took bodily defects voluntarily rather than contracting them by debt of sin."
-/
theorem thm_III_q14_a3 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    Core_III_q14_a3 M ∧ Disp_III_q14_a3 M := by
  obtain ⟨_, hDisp, _, _, _, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.1, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="III.q14.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Gratia", "Virtus", "Natura"]
@english_summary "Whether Christ ought to have assumed all the bodily defects of men. Proves that Christ assumed all universal natural and indetractible passions while excluding defects incompatible with grace/knowledge or caused by particular faults. Non-bijective Disputatio: RES_3 jointly refutes OBJ_1, OBJ_2, and OBJ_3."
-/
theorem thm_III_q14_a4 (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    Core_III_q14_a4 M ∧
    (disputatioOf .III_q14_a4).bijective = false ∧
    Disp_III_q14_a4 M := by
  obtain ⟨_, hDisp, _, _, _, _, hQ14⟩ := hB
  exact ⟨hQ14.2.2.2, hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

/-! ## Cluster Synthesis & Non-Bijective *Disputatio* Witness -/

/-- Full-cluster Christological synthesis across `ST III, qq. 10-14` (`III_Q10_Q14_DeIncarnatione`),
combining beatific, infused, and acquired knowledge, instrumental soul power, voluntary
assumption of universal bodily defects, and all three non-bijective *Disputatio* witnesses. -/
theorem doctrina_III_Q10_Q14_completa
    (M : III_Q10_Q14_DeIncarnationeState) (hB : RespondeoBody M) :
    ImplicitPremisesActive M ∧
    M.ontologia.gradus M.animaChristi ≠ GradusEntis.actusPurusDeus ∧
    ¬ M.comprehenditPred.simpliciter M.animaChristi ∧
    M.potestUtiSinePhantasmatibus M.animaChristi ∧
    M.augmentaturHabitualiter .acquisita ∧
    ¬ M.omnipotensPred.simpliciter M.animaChristi ∧
    M.omnipotensPred.secundumQuid .quoadInstrumentumVerbi M.animaChristi ∧
    M.ordoModalis.possibile M.assumptioDefectuumFinis ∧
    ¬ M.contraxitDefectusExPeccato M.corpusChristi ∧
    (disputatioOf .III_q11_a2).bijective = false ∧
    (disputatioOf .III_q11_a4).bijective = false ∧
    (disputatioOf .III_q14_a4).bijective = false := by
  have h10a1 := thm_III_q10_a1 M hB
  have h11a2 := thm_III_q11_a2 M hB
  have h12a2 := thm_III_q12_a2 M hB
  have h13a1 := thm_III_q13_a1 M hB
  have h14a1 := thm_III_q14_a1 M hB
  have h14a3 := thm_III_q14_a3 M hB
  have h14a4 := thm_III_q14_a4 M hB
  exact ⟨hB.1, h10a1.2.2.1, h10a1.2.2.2.2.1, h11a2.2.1.2.2.2.1,
    h12a2.2.1.2.2.2.2.1, h13a1.1, h13a1.2.1, h14a1.1,
    h14a3.1.2.1, h11a2.2.2.1, (thm_III_q11_a4 M hB).2.2.2.1, h14a4.2.1⟩

end FormalSumma.Adjudicated.III_Q10_Q14_DeIncarnatione
