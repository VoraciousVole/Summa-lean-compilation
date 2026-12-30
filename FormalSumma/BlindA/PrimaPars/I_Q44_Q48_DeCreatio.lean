import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.Kernel.Trinity

/-!
@provenance st_id="I.q44.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "Substantia", "Accidens", "PerAccidens", "Essentia", "CausaExemplaris", "Determinatio", "Natura", "Motus", "Simpliciter", "SecundumQuid", "Ratio", "MateriaPrima"]
@english_summary "BlindA pure specification for Prima Pars qq. 44-48 (De creatione, de distinctione rerum, de malo): 24 articles including explicit non-bijective Disputatio encoding and PhysicalCosmology isolation for I.q46.a1."
-/
namespace FormalSumma.BlindA.I_Q44_Q48_DeCreatio

open FormalSumma.Kernel

/-- Disputatio relation classification mirroring the compressed packet mapping. -/
inductive DisputatioModus where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Explicit ten-objection index for non-bijective article `I.q46.a1`. -/
inductive Obj_I_q46_a1 where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6 | obj7 | obj8 | obj9 | obj10
  deriving DecidableEq, Repr

/-- Explicit ten-reply index for non-bijective article `I.q46.a1`. -/
inductive Res_I_q46_a1 where
  | res1 | res2 | res3 | res4 | res5 | res6 | res7 | res8 | res9 | res10
  deriving DecidableEq, Repr

/-- Target edge in the non-bijective Disputatio map of `I.q46.a1`. -/
structure DisputatioEdge_I_q46_a1 where
  res   : Res_I_q46_a1
  obj   : Obj_I_q46_a1
  modus : DisputatioModus
  deriving DecidableEq, Repr

/-- Canonical Disputatio graph for `I.q46.a1` where `res10` maps to `obj1` and `obj10` is answered directly in the respondeo. -/
def disputatioEdges_I_q46_a1 : List DisputatioEdge_I_q46_a1 :=
  [ ⟨.res1,  .obj1, .distinguishedSecundumQuid⟩
  , ⟨.res2,  .obj2, .distinguishedSecundumQuid⟩
  , ⟨.res3,  .obj3, .refutedPremise⟩
  , ⟨.res4,  .obj4, .refutedPremise⟩
  , ⟨.res5,  .obj5, .refutedPremise⟩
  , ⟨.res6,  .obj6, .refutedPremise⟩
  , ⟨.res7,  .obj7, .refutedPremise⟩
  , ⟨.res8,  .obj8, .refutedPremise⟩
  , ⟨.res9,  .obj9, .refutedPremise⟩
  , ⟨.res10, .obj1, .refutedPremise⟩
  ]

/-- Direct respondeo target for `I.q46.a1` (`DirectResp:OBJ_10`). -/
def directResp_I_q46_a1 : Obj_I_q46_a1 := .obj10

/-- Threefold respectus for the creaturely `vestigium Trinitatis` (`I.q45.a7`). -/
inductive VestigiumAspectus where
  | substantiaCreata
  | speciesVelForma
  | ordoAdFinem
  deriving DecidableEq, Repr

/-- Modes of good affected by evil (`I.q48.a4`). -/
inductive GenusBoni where
  | bonumOppositum
  | bonumNaturaeSubiectum
  | aptitudoAdBonum
  deriving DecidableEq, Repr

/-- Twofold division of evil in rational creatures (`I.q48.a5`). -/
inductive SpeciesMali where
  | culpa
  | poena
  deriving DecidableEq, Repr

/-- Pure specification bundle for ST I, qq. 44-48 (`I_Q44_Q48_DeCreatio`). -/
structure SpecI_Q44_Q48_DeCreatio (U : Type) where
  ontologia          : OntologiaPrima U
  modalis            : OrdoModalis
  trinitas           : SystemaTrinitarium U
  distinctioInDeo    : DistinctioReEtRatione U
  artTag             : ArticulusId
  regestum           : RegestumLogicum
  analogia           : AnalogiaEntis

  /-- Unique divine subject (`ActusPurus`). -/
  deus               : U
  deus_est_actusPurus : ontologia.gradus deus = GradusEntis.actusPurusDeus

  /-- Core being, participation, and causality predicates (`qq. 44-45`). -/
  estEns             : U → Prop
  esse               : U → Esse U
  essentia           : U → Essentia U
  natura             : U → Natura U
  essePerEssentiam   : U → Prop
  essePerParticip    : U → Prop
  causaEfficiens     : U → U → CausalitasModus → Prop
  causaExemplaris    : U → U → Prop
  causaFinalis       : U → U → Prop
  ideaDivina         : U → U
  agitPropterFinem   : U → Prop
  intenditAcquirendum : U → Prop
  intenditCommunicare : U → Prop
  praesupponitSubiectum : U → U → Prop
  estCreatio         : U → U → Prop
  estCreatum         : U → Prop
  creariProprie      : U → Prop
  concreari          : U → Prop
  estSubsistens      : U → Prop
  estMotus           : U → Prop
  relatioRealisInCreatura : U → U → Prop
  relatioRationisInDeo    : U → U → Prop
  creareExNihilo     : U → U → Prop
  potestCreare       : U → Prop
  creareInstrumentale : U → Prop
  creatioPerPersonam : PersonaDivina → U → Prop
  appropriatioPersonae : PersonaDivina → Ratio
  repraesentatVestigium : U → VestigiumAspectus → PersonaDivina → Prop
  opusNaturae        : U → Prop
  opusArtisVelVoluntatis : U → Prop
  admisceturCreatio  : U → Prop
  educitFormamExMateria : U → Prop
  determinatioRationis  : U → Ratio

  /-- Temporal duration, beginning of the world, and world unity (`qq. 46-47`). -/
  estAeternum        : U → Prop
  semperFuit         : U → Prop
  incoepit           : U → Prop
  articulusFidei     : Prop → Prop
  demonstrabileRatione : Prop → Prop
  inPrincipioTemporis : U → Prop
  tempusConcreatum   : U → Prop
  praeceditTempore   : U → U → Prop
  multitudoEtDistinctio : U → U → Prop
  inaequalitasFormalis  : U → U → Prop
  adPerfectionemUniversi : Prop → Prop
  estMundus          : U → Prop
  ordinaturAdUnumFinem : U → Prop
  unusMundusDeFacto  : Prop
  pluralitasMundorumImpossibilisAbs : Prop

  /-- Evil, privation, subject, corruption, fault, and penalty (`q. 48`). -/
  estMalum           : U → Prop
  estBonum           : U → Prop
  estNaturaPositiva  : U → Prop
  estPrivatioBoniDebiti : U → U → Prop
  inveniturInRebus   : U → Prop
  estInPotentiaAdBonum : U → Prop
  subiectumMali      : U → U → Prop
  corrumpitBonum     : U → U → GenusBoni → Prop
  estCreaturaRationalis : U → Prop
  speciesMali        : U → SpeciesMali → Prop
  qualificatioMali   : QualifiedPred U Ratio
  opponiturBonoIncreato : U → Prop
  opponiturBonoCreato   : U → Prop
  ratioMaliMaior     : U → U → Prop
  malumRatio         : Ratio
  culpaRatio         : Ratio
  poenaRatio         : Ratio

  /-- Structural Disputatio state for non-bijective `I.q46.a1`. -/
  objClaim_q46_a1    : Obj_I_q46_a1 → Prop
  resRebuttal_q46_a1 : Res_I_q46_a1 → Prop
  directResp_q46_a1_satisfies : Obj_I_q46_a1 → Prop
  disputatioTarget   : Res_I_q46_a1 → Obj_I_q46_a1
  disputatioModus    : Res_I_q46_a1 → DisputatioModus
  sc_q46_a1          : Prop
  res_q46_a1         : Prop

  /-- Fundamental ontological couplings used across `qq. 44-48`. -/
  deus_esse_per_essentiam : essePerEssentiam deus
  creatura_esse_participatum :
    ∀ x, estEns x → x ≠ deus → essePerParticip x ∧ ¬ essePerEssentiam x
  participatum_causatur_a_deo :
    ∀ x, essePerParticip x → causaEfficiens deus x CausalitasModus.perSe
  materiaPrima_estEns :
    ∀ m, ontologia.materiaPrima m → estEns m
  materiaPrima_non_subsistens :
    ∀ m, ontologia.materiaPrima m → ¬ estSubsistens m
  disputatio_q46_a1_non_bijective :
    disputatioTarget .res10 = .obj1 ∧
    disputatioModus .res10 = .refutedPremise ∧
    disputatioTarget .res1 = .obj1 ∧
    disputatioModus .res1 = .distinguishedSecundumQuid ∧
    (∀ r, ¬ (disputatioTarget r = directResp_I_q46_a1))

/--
@provenance st_id="I.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "CausaEfficiens", "ActusPurus"]
@english_summary "It is necessary that every being in any way existing be efficiently caused (created) by God, since God alone is being per essentiam while every other being exists by participation."
-/
def thesis_I_q44_a1 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.essePerEssentiam S.deus ∧
  ∀ x : U, S.estEns x → x ≠ S.deus →
    S.essePerParticip x ∧ S.causaEfficiens S.deus x CausalitasModus.perSe

/--
@provenance st_id="I.q44.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MateriaPrima", "Ens", "Esse", "PerSe", "CausaEfficiens"]
@english_summary "Primary matter is created by God as part of the emanation of all being from the universal cause, not an uncreated co-equal principle."
-/
def thesis_I_q44_a2 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ m : U, S.ontologia.materiaPrima m →
    S.estCreatum m ∧
    S.causaEfficiens S.deus m CausalitasModus.perSe ∧
    ¬ S.essePerEssentiam m

/--
@provenance st_id="I.q44.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CausaExemplaris", "Essentia", "IdemRe", "DifferensRatione", "Ratio"]
@english_summary "God is the first exemplar cause of all things; the divine ideas are really identical with the divine essence and distinct only conceptually (idem re, differens ratione)."
-/
def thesis_I_q44_a3 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∀ x : U, S.estEns x → x ≠ S.deus → S.causaExemplaris S.deus x) ∧
  (∀ x : U, S.estEns x →
    S.distinctioInDeo.idemRe (S.ideaDivina x) S.deus ∧
    S.distinctioInDeo.differensRatione (S.ideaDivina x) S.deus)

/--
@provenance st_id="I.q44.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CausaFinalis", "PerSe", "ActusPurus", "Natura"]
@english_summary "Every agent acts for an end, and God is the ultimate final cause of all things—acting not to acquire perfection but solely to communicate His goodness."
-/
def thesis_I_q44_a4 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∀ a : U, S.estEns a → S.agitPropterFinem a) ∧
  ¬ S.intenditAcquirendum S.deus ∧
  S.intenditCommunicare S.deus ∧
  (∀ x : U, S.estEns x → S.causaFinalis S.deus x)

/--
@provenance st_id="I.q45.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Creatio", "Esse", "MateriaPrima", "Ens"]
@english_summary "To create is to produce the whole being of a thing from nothing (ex nihilo), presupposing no pre-existing subject or primary matter."
-/
def thesis_I_q45_a1 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ x : U, S.estCreatio S.deus x →
    S.creareExNihilo S.deus x ∧
    ∀ s : U, ¬ S.praesupponitSubiectum x s

/--
@provenance st_id="I.q45.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Creatio", "Motus", "Esse", "Simpliciter", "SecundumQuid"]
@english_summary "Not only can God create, but every being besides God must be created by Him; creation is not a motion or change presupposing a passive subject."
-/
def thesis_I_q45_a2 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.potestCreare S.deus ∧
  (∀ x : U, S.estEns x → x ≠ S.deus → S.estCreatio S.deus x) ∧
  (∀ x : U, S.estCreatio S.deus x → ¬ S.estMotus x)

/--
@provenance st_id="I.q45.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Creatio", "RelatioRealis", "Ratio", "Esse"]
@english_summary "Creation passively taken posits in the creature only a real relation of dependence on the Creator, while actively in God it signifies the divine essence with a conceptual relation."
-/
def thesis_I_q45_a3 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ x : U, S.estCreatio S.deus x →
    S.relatioRealisInCreatura x S.deus ∧
    S.relatioRationisInDeo S.deus x ∧
    ¬ S.estMotus x

/--
@provenance st_id="I.q45.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Accidens", "MateriaPrima", "PerSe", "Esse"]
@english_summary "Properly speaking, to be created belongs to composite and subsisting things that have being per se; prime matter, forms, and accidents are concreated rather than properly created."
-/
def thesis_I_q45_a4 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∀ x : U, S.creariProprie x → S.estSubsistens x) ∧
  (∀ m : U, S.ontologia.materiaPrima m → ¬ S.creariProprie m ∧ S.concreari m) ∧
  (∀ a : U, S.ontologia.gradus a = GradusEntis.accidensInhaerens →
    ¬ S.creariProprie a ∧ S.concreari a)

/--
@provenance st_id="I.q45.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Creatio", "Esse", "Simpliciter", "SecundumQuid", "CausaEfficiens"]
@english_summary "It belongs to God alone to create; no creature can create either as principal agent or as instrumental cause, since producing esse simpliciter is the proper effect of the first universal cause."
-/
def thesis_I_q45_a5 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.potestCreare S.deus ∧
  ∀ x : U, x ≠ S.deus →
    ¬ S.potestCreare x ∧ ¬ S.creareInstrumentale x

/--
@provenance st_id="I.q45.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "PersonaDivina", "Creatio", "Esse", "Ratio"]
@english_summary "To create is common to the entire Trinity by reason of the single divine essence, and is not proper to any single Divine Person, though appropriated distinctly."
-/
def thesis_I_q45_a6 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ x : U, S.estCreatio S.deus x →
    (∀ p : PersonaDivina, S.creatioPerPersonam p x) ∧
    (∀ p q : PersonaDivina,
      S.trinitas.essentiaPersonae p = S.trinitas.essentiaPersonae q)

/--
@provenance st_id="I.q45.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Ratio", "Determinatio"]
@english_summary "In every creature there is necessarily found a trace (vestigium) of the Trinity: created substance representing the Father, form/species the Son, and order the Holy Spirit."
-/
def thesis_I_q45_a7 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ x : U, S.estCreatum x →
    S.repraesentatVestigium x VestigiumAspectus.substantiaCreata PersonaDivina.pater ∧
    S.repraesentatVestigium x VestigiumAspectus.speciesVelForma PersonaDivina.filius ∧
    S.repraesentatVestigium x VestigiumAspectus.ordoAdFinem PersonaDivina.spiritusSanctus

/--
@provenance st_id="I.q45.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "MateriaPrima", "Motus", "Creatio"]
@english_summary "Creation is not mingled with the works of nature or of art/will, since natural and voluntary agents presuppose matter and educe forms from its potency."
-/
def thesis_I_q45_a8 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ x : U, (S.opusNaturae x ∨ S.opusArtisVelVoluntatis x) →
    ¬ S.admisceturCreatio x ∧ S.educitFormamExMateria x

/--
@provenance st_id="I.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Motus", "Simpliciter", "SecundumQuid", "Natura", "Ratio"]
@english_summary "Nothing besides God can be strictly eternal, and the thesis that creatures always existed is neither metaphysically necessary nor strictly demonstrated; explicitly encodes the non-bijective 10-OBJ / 10-RES Disputatio graph (RES_10 -> OBJ_1, DirectResp:OBJ_10) and isolates PhysicalCosmology hypotheses."
-/
def thesis_I_q46_a1 {U : Type} [C : PhysicalCosmology] (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  -- Core physics-invariant metaphysical thesis
  S.estAeternum S.deus ∧
  (∀ x : U, S.estCreatum x → ¬ S.estAeternum x) ∧
  ¬ S.modalis.necessariumAbsolute (∀ x : U, S.estCreatum x → S.semperFuit x) ∧
  -- Swappable medieval cosmological hypothesis explicitly isolated from metaphysical truth
  ((C.motusOrbiumCaelestium ∧ C.corpusCaelesteIncorruptibile) ∨
    ¬ (C.motusOrbiumCaelestium ∧ C.corpusCaelesteIncorruptibile)) ∧
  -- Explicit non-bijective Disputatio structure: RES_10 -> OBJ_1 (REFUTED_PREMISE), DirectResp: OBJ_10
  S.disputatioTarget .res1 = .obj1 ∧
  S.disputatioModus .res1 = .distinguishedSecundumQuid ∧
  S.disputatioTarget .res2 = .obj2 ∧
  S.disputatioModus .res2 = .distinguishedSecundumQuid ∧
  S.disputatioTarget .res3 = .obj3 ∧
  S.disputatioModus .res3 = .refutedPremise ∧
  S.disputatioTarget .res4 = .obj4 ∧
  S.disputatioModus .res4 = .refutedPremise ∧
  S.disputatioTarget .res5 = .obj5 ∧
  S.disputatioModus .res5 = .refutedPremise ∧
  S.disputatioTarget .res6 = .obj6 ∧
  S.disputatioModus .res6 = .refutedPremise ∧
  S.disputatioTarget .res7 = .obj7 ∧
  S.disputatioModus .res7 = .refutedPremise ∧
  S.disputatioTarget .res8 = .obj8 ∧
  S.disputatioModus .res8 = .refutedPremise ∧
  S.disputatioTarget .res9 = .obj9 ∧
  S.disputatioModus .res9 = .refutedPremise ∧
  S.disputatioTarget .res10 = .obj1 ∧
  S.disputatioModus .res10 = .refutedPremise ∧
  S.directResp_q46_a1_satisfies directResp_I_q46_a1 ∧
  (S.sc_q46_a1 → S.res_q46_a1) ∧
  (∀ r : Res_I_q46_a1, S.resRebuttal_q46_a1 r → ¬ (S.disputatioTarget r = directResp_I_q46_a1))

/--
@provenance st_id="I.q46.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "That the world did not always exist (that it began to be) is an article of faith held by revelation alone and cannot be demonstrated by natural reason."
-/
def thesis_I_q46_a2 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.articulusFidei (∀ x : U, S.estMundus x → S.incoepit x) ∧
  ¬ S.demonstrabileRatione (∀ x : U, S.estMundus x → S.incoepit x)

/--
@provenance st_id="I.q46.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Creatio", "Motus", "Esse", "Ratio"]
@english_summary "The creation of things took place in the beginning of time, with time concreated alongside creatures rather than pre-existing them."
-/
def thesis_I_q46_a3 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ x : U, S.estCreatum x →
    S.inPrincipioTemporis x ∧
    S.tempusConcreatum x ∧
    ∀ t : U, S.tempusConcreatum t → ¬ S.praeceditTempore t x

/--
@provenance st_id="I.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "CausaEfficiens", "Determinatio"]
@english_summary "The multitude and distinction of things proceed directly (per se) from God's wisdom and intention to represent divine goodness, not from chance or matter alone."
-/
def thesis_I_q47_a1 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ x y : U, S.estCreatum x → S.estCreatum y →
    S.multitudoEtDistinctio x y →
      S.causaEfficiens S.deus x CausalitasModus.perSe ∧
      S.causaEfficiens S.deus y CausalitasModus.perSe ∧
      S.adPerfectionemUniversi (S.multitudoEtDistinctio x y)

/--
@provenance st_id="I.q47.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["GradusEntis", "Essentia", "PerSe", "Natura"]
@english_summary "The formal inequality of things comes directly from God so that every grade of goodness and perfection may be realized in the universe."
-/
def thesis_I_q47_a2 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ x y : U, S.estCreatum x → S.estCreatum y →
    S.inaequalitasFormalis x y →
      S.causaEfficiens S.deus x CausalitasModus.perSe ∧
      S.causaEfficiens S.deus y CausalitasModus.perSe ∧
      S.adPerfectionemUniversi (S.inaequalitasFormalis x y)

/--
@provenance st_id="I.q47.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "CausaFinalis", "Ratio", "Determinatio"]
@english_summary "There is only one world de facto, manifested by the unity of order directing all created things to one ultimate end, God."
-/
def thesis_I_q47_a3 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.unusMundusDeFacto ∧
  (∀ m : U, S.estMundus m → S.ordinaturAdUnumFinem m ∧ S.causaFinalis S.deus m)

/--
@provenance st_id="I.q48.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Essentia", "Ens", "Accidens"]
@english_summary "Evil is not a positive nature, form, or essence, but the privation of a due good in a subject."
-/
def thesis_I_q48_a1 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ e : U, S.estMalum e →
    ¬ S.estNaturaPositiva e ∧
    ∃ b : U, S.estBonum b ∧ S.estPrivatioBoniDebiti e b

/--
@provenance st_id="I.q48.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Evil is found in things—not as a positive essence, but as a privation—fitting the perfection of a universe containing grades of being including corruptible natures."
-/
def thesis_I_q48_a2 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∃ e : U, S.estMalum e ∧ S.inveniturInRebus e ∧ ¬ S.estNaturaPositiva e) ∧
  S.adPerfectionemUniversi (∃ e : U, S.estMalum e ∧ S.inveniturInRebus e)

/--
@provenance st_id="I.q48.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Accidens", "Ens", "PerSe"]
@english_summary "Good is the subject of evil: evil cannot subsist by itself or in pure non-being, but exists only in a good subject that is in potency to a due perfection."
-/
def thesis_I_q48_a3 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ e : U, S.estMalum e →
    ∃ s : U, S.subiectumMali e s ∧ S.estBonum s ∧ S.estInPotentiaAdBonum s

/--
@provenance st_id="I.q48.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Substantia", "Simpliciter", "SecundumQuid"]
@english_summary "Evil cannot wholly corrupt good: although it may remove an opposed good or diminish aptitude for good, the underlying good of nature that serves as its subject must endure while evil remains."
-/
def thesis_I_q48_a4 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ e s : U, S.estMalum e → S.subiectumMali e s →
    S.estBonum s ∧
    ¬ S.corrumpitBonum e s GenusBoni.bonumNaturaeSubiectum

/--
@provenance st_id="I.q48.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "In voluntary and rational creatures, evil is adequately divided into fault (culpa) and pain/penalty (poena)."
-/
def thesis_I_q48_a5 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ e s : U, S.estMalum e → S.subiectumMali e s → S.estCreaturaRationalis s →
    S.speciesMali e SpeciesMali.culpa ∨ S.speciesMali e SpeciesMali.poena

/--
@provenance st_id="I.q48.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Fault (culpa) has more of the ratio of evil than pain (poena), because fault opposes the uncreated good and makes the agent evil simpliciter, whereas pain opposes a created good and is evil secundum quid."
-/
def thesis_I_q48_a6 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ c p : U,
    S.speciesMali c SpeciesMali.culpa →
    S.speciesMali p SpeciesMali.poena →
      S.opponiturBonoIncreato c ∧
      S.opponiturBonoCreato p ∧
      S.qualificatioMali.simpliciter c ∧
      ¬ S.qualificatioMali.simpliciter p ∧
      S.qualificatioMali.secundumQuid S.poenaRatio p ∧
      S.ratioMaliMaior c p

end FormalSumma.BlindA.I_Q44_Q48_DeCreatio
