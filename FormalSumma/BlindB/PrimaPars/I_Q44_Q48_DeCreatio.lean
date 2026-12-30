import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q44.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "Substantia", "Accidens", "PerAccidens", "Essentia", "CausaExemplaris", "Determinatio", "Natura", "Motus", "Simpliciter", "SecundumQuid", "Ratio", "MateriaPrima"]
@english_summary "BlindB pure specification-only Lean 4 module for ST I qq. 44-48 (De creatione, de principio durationis, de distinctione rerum, de malo)."
-/
namespace FormalSumma.BlindB.I_Q44_Q48_DeCreatio

open FormalSumma.Kernel

/-! ### Auxiliary Specification Enumerations (Pure Data Types) -/

/-- Scholastic mode of answering an objection in a *disputatio*. -/
inductive ModalityDisputatio where
  | distinguishedSecundumQuid
  | refutedPremise
  deriving DecidableEq, Repr

/-- Distinct objections of `I.q46.a1` (10 objections). -/
inductive Obj_I_q46_a1 where
  | obj_1 | obj_2 | obj_3 | obj_4 | obj_5
  | obj_6 | obj_7 | obj_8 | obj_9 | obj_10
  deriving DecidableEq, Repr

/-- Distinct replies (`ad ...`) of `I.q46.a1` (10 replies). -/
inductive Res_I_q46_a1 where
  | res_1 | res_2 | res_3 | res_4 | res_5
  | res_6 | res_7 | res_8 | res_9 | res_10
  deriving DecidableEq, Repr

/-- Non-bijective many-to-many *disputatio* map for `I.q46.a1`:
    both `res_1` and `res_10` target `obj_1`, while `obj_10` is answered
    directly in the *respondeo* (`DirectResp:OBJ_10`). -/
def disputatioMap_I_q46_a1 : Res_I_q46_a1 → Obj_I_q46_a1 × ModalityDisputatio
  | .res_1  => (.obj_1, .distinguishedSecundumQuid)
  | .res_2  => (.obj_2, .distinguishedSecundumQuid)
  | .res_3  => (.obj_3, .refutedPremise)
  | .res_4  => (.obj_4, .refutedPremise)
  | .res_5  => (.obj_5, .refutedPremise)
  | .res_6  => (.obj_6, .refutedPremise)
  | .res_7  => (.obj_7, .refutedPremise)
  | .res_8  => (.obj_8, .refutedPremise)
  | .res_9  => (.obj_9, .refutedPremise)
  | .res_10 => (.obj_1, .refutedPremise)

/-- Predicate identifying objections of `I.q46.a1` answered directly in the *respondeo*. -/
def directRespondeo_I_q46_a1 : Obj_I_q46_a1 → Prop
  | .obj_10 => True
  | _       => False

/-- Structural modes of a creature's *vestigium Trinitatis* (`I.q45.a7`). -/
inductive VestigiumAspectus where
  | substantiaSubsistens
  | speciesEtForma
  | ordoAdAliud
  deriving DecidableEq, Repr

/-- Threefold sense of *in principio* in `Gen 1:1` (`I.q46.a3`). -/
inductive SensusPrincipii where
  | inFilio
  | inPrincipioTemporis
  | anteOmniaCreaturas
  deriving DecidableEq, Repr

/-- Division of good relevant to the partial corruption by evil (`I.q48.a4`). -/
inductive AspectusBoni where
  | bonumOppositumPrivatum
  | bonumSubiecti
  | aptitudoAdBonum
  deriving DecidableEq, Repr

/-- Division of evil in rational/voluntary creatures (`I.q48.a5`). -/
inductive SpeciesMaliRationalis where
  | culpa
  | poena
  deriving DecidableEq, Repr

/-- Modes of causal agency distinguished in `I.q45.a8`. -/
inductive ModusFactionis where
  | creatioExNihilo
  | opusNaturae
  | opusVoluntatisAutArtis
  deriving DecidableEq, Repr

/-- Threefold sense of respect for qualified predications in creation and evil. -/
inductive RespectusCreationis where
  | secundumFieri
  | secundumEsse
  | secundumRelationem
  | secundumPartem
  | secundumTotum
  | quoadNos
  | quoadSe
  deriving DecidableEq, Repr

/-! ### Primary Specification Structure (`SpecI_Q44_Q48_DeCreatio`) -/

/-- Pure specification bundle formalizing the conceptual primitives and relations
    underlying *Summa Theologiae* I, qq. 44-48 (`De creatione`, `de principio durationis`,
    `de distinctione rerum`, `de malo`). -/
structure SpecI_Q44_Q48_DeCreatio (U : Type) where
  -- Shared kernel foundations
  ontologia             : OntologiaPrima U
  ordoModalis           : OrdoModalis
  trinitas              : SystemaTrinitarium U
  distinctioEssentiae   : DistinctioReEtRatione U
  -- Distinguished divine principle (`ActusPurus`)
  deus                  : U
  deus_est_actusPurus   : ontologia.gradus deus = GradusEntis.actusPurusDeus
  -- Being, participation, and causality (q. 44)
  ens                   : U → Prop
  ensPerEssentiam       : U → Prop
  ensPerParticipationem : U → Prop
  causaEfficiens        : U → U → Prop
  causaUniversalisEntis : U → Prop
  causaExemplaris       : U → U → Prop
  causaFinalis          : U → U → Prop
  ideaDivina            : Ratio → U
  bonitas               : U → Prop
  communicatBonitatem   : U → U → Prop
  agitPropterFinem      : U → Prop
  agitAdAcquirendum     : U → Prop
  -- Creation, relation, subsistence, Trinity, and secondary causes (q. 45)
  creat                 : U → U → Prop
  creatus               : U → Prop
  concreatus            : U → Prop
  praesupponitSubiectum : U → Prop
  emanatioTotiusEntis   : U → U → Prop
  motus                 : U → Prop
  mutatio               : U → Prop
  relatioDependendiEsse : U → U → Prop
  substantiaSubsistens  : U → Prop
  habetEssePerSe        : U → Prop
  potentiaInfinita      : U → Prop
  modusCausalitatis     : U → CausalitasModus
  causaInstrumentalis   : U → Prop
  creatioTotiTrinitati  : Prop
  propriumPersonae      : PersonaDivina → Prop
  habetVestigium        : U → VestigiumAspectus → Prop
  habetImaginem         : U → Prop
  modusFactionis        : U → ModusFactionis
  educitFormamDePotentia: U → U → Prop
  -- Eternity, temporal beginning, and `in principio` (q. 46)
  aeternusSimpliciter   : U → Prop
  semperFuit            : U → Prop
  demonstratioImpossible: Prop → Prop
  demonstratioNecessaria: Prop → Prop
  mundusIncepit         : Prop
  creditumPerFidem      : Prop → Prop
  creatioInInstanti     : U → Prop
  inPrincipio           : SensusPrincipii → U → Prop
  instansTemporis       : U → Prop
  -- Multitude, distinction, inequality, unity of the world (q. 47)
  multitudoEtDistinctio : Prop
  exIntentioneDivina    : Prop → Prop
  exCasu                : Prop → Prop
  inaequalitasRerum     : Prop
  gradusPerfectionis    : U → Nat
  ordoAdUnum            : U → U → Prop
  mundus                : U → Prop
  estUnicusMundus       : Prop
  -- Evil as privation, subject, corruption, fault vs. penalty (q. 48)
  malum                 : U → Prop
  estNaturaPositiva     : U → Prop
  privatioBoniDebiti    : U → Prop
  negatioPura           : U → Prop
  inveniturInRebus      : U → Prop
  bonum                 : U → Prop
  subiectumMali         : U → U → Prop
  estInSePerSe          : U → Prop
  corrumpitAspectum     : U → AspectusBoni → Prop
  creaturaRationalis    : U → Prop
  speciesMali           : U → SpeciesMaliRationalis → Prop
  malumPred             : QualifiedPred U RespectusCreationis
  ratioMali             : U → Nat
  deusPermittitPropterBonum : U → Prop

/-! ### Per-Article Bilingual Docstrings and Pure Specification Theses -/

/--
@provenance st_id="I.q44.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "Essentia", "Simpliciter"]
@english_summary "Every being in any way existing is caused by God, because participated being derives from essential being (ActusPurus)."
-/
def thesis_I_q44_a1 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.ensPerEssentiam S.deus ∧
  (∀ x : U, S.ens x → x ≠ S.deus → S.ensPerParticipationem x) ∧
  (∀ x : U, S.ensPerParticipationem x → S.causaEfficiens S.deus x) ∧
  (∀ x : U, S.ens x → x ≠ S.deus → S.causaEfficiens S.deus x)

/--
@provenance st_id="I.q44.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MateriaPrima", "Ens", "Esse", "Substantia", "PerSe"]
@english_summary "Primary matter is created by God as universal cause of all being, rather than being an uncreated principle co-ordinate with Him."
-/
def thesis_I_q44_a2 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.causaUniversalisEntis S.deus ∧
  (∀ m : U, S.ontologia.materiaPrima m →
    S.causaEfficiens S.deus m ∧ S.concreatus m) ∧
  ¬ (∃ m : U, S.ontologia.materiaPrima m ∧ ¬ S.causaEfficiens S.deus m)

/--
@provenance st_id="I.q44.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CausaExemplaris", "Essentia", "Ratio", "Determinatio"]
@english_summary "God is the first exemplar cause of all things; the divine ideas are really identical with His essence and differ only in ratio."
-/
def thesis_I_q44_a3 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∀ x : U, S.creatus x → S.causaExemplaris S.deus x) ∧
  (∀ r : Ratio, S.distinctioEssentiae.idemRe (S.ideaDivina r) S.deus) ∧
  (∀ r₁ r₂ : Ratio, r₁ ≠ r₂ →
    S.distinctioEssentiae.differensRatione (S.ideaDivina r₁) (S.ideaDivina r₂)) ∧
  ¬ (∃ e : U, e ≠ S.deus ∧ ¬ S.creatus e ∧ (∀ x : U, S.creatus x → S.causaExemplaris e x))

/--
@provenance st_id="I.q44.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "Natura", "Determinatio", "Essentia"]
@english_summary "Every agent acts for an end; God acts solely to communicate His goodness rather than to acquire anything, so He is the final cause of all things."
-/
def thesis_I_q44_a4 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∀ a : U, S.agitPropterFinem a) ∧
  S.bonitas S.deus ∧
  ¬ S.agitAdAcquirendum S.deus ∧
  (∀ x : U, S.creatus x →
    S.communicatBonitatem S.deus x ∧ S.causaFinalis S.deus x)

/--
@provenance st_id="I.q45.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Motus", "MateriaPrima"]
@english_summary "Creation is the emanation of all being from the universal cause, presupposing no pre-existing subject (ex nihilo)."
-/
def thesis_I_q45_a1 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ x : U, S.creat S.deus x ↔
    (S.emanatioTotiusEntis S.deus x ∧ ¬ S.praesupponitSubiectum x)

/--
@provenance st_id="I.q45.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Simpliciter", "SecundumQuid", "MateriaPrima"]
@english_summary "God can create something from nothing because His universal action produces being simpliciter without presupposing passive potency."
-/
def thesis_I_q45_a2 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.ordoModalis.possibile (∃ x : U, S.creat S.deus x) ∧
  (∀ x : U, S.creatus x → S.causaUniversalisEntis S.deus ∧ ¬ S.praesupponitSubiectum x)

/--
@provenance st_id="I.q45.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Esse", "Accidens", "SecundumQuid", "Ratio"]
@english_summary "Passively taken, creation in the creature is only a real relation of dependence for its esse upon the Creator, not a motion or change."
-/
def thesis_I_q45_a3 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ x : U, S.creatus x →
    S.relatioDependendiEsse x S.deus ∧ ¬ S.motus x ∧ ¬ S.mutatio x

/--
@provenance st_id="I.q45.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Accidens", "MateriaPrima", "Esse", "PerSe"]
@english_summary "To be created properly belongs to composite subsisting beings having esse per se; forms, accidents, and prime matter are properly concreated."
-/
def thesis_I_q45_a4 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∀ x : U, S.creatus x → S.substantiaSubsistens x ∧ S.habetEssePerSe x) ∧
  (∀ x : U,
    (S.ontologia.materiaPrima x ∨
     S.ontologia.formaSubstantialis x ∨
     S.ontologia.gradus x = GradusEntis.accidensInhaerens) →
    S.concreatus x ∧ ¬ S.habetEssePerSe x)

/--
@provenance st_id="I.q45.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Simpliciter", "PerSe", "PerAccidens"]
@english_summary "Creating belongs to God alone; producing esse simpliciter requires infinite power and cannot be delegated to any creature even instrumentally."
-/
def thesis_I_q45_a5 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.potentiaInfinita S.deus ∧
  (∀ a x : U, S.creat a x → a = S.deus ∧ S.modusCausalitatis a = CausalitasModus.perSe) ∧
  (∀ a : U, a ≠ S.deus → ¬ S.potentiaInfinita a ∧ ¬ (∃ x : U, S.causaInstrumentalis a ∧ S.creat a x))

/--
@provenance st_id="I.q45.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Esse", "Natura", "Ratio"]
@english_summary "To create is common to the entire Trinity by virtue of the one divine essence, and is not proper to any single Divine Person."
-/
def thesis_I_q45_a6 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.creatioTotiTrinitati ∧
  (∀ p : PersonaDivina, ¬ S.propriumPersonae p) ∧
  (∀ p : PersonaDivina, S.trinitas.essentiaPersonae p = S.trinitas.essentiaUnica)

/--
@provenance st_id="I.q45.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Essentia", "Ratio", "Natura"]
@english_summary "Every creature necessarily bears a vestigium Trinitatis (subsistence, form, and order); only rational creatures additionally bear the imago."
-/
def thesis_I_q45_a7 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∀ x : U, S.creatus x →
    S.habetVestigium x VestigiumAspectus.substantiaSubsistens ∧
    S.habetVestigium x VestigiumAspectus.speciesEtForma ∧
    S.habetVestigium x VestigiumAspectus.ordoAdAliud) ∧
  (∀ x : U, S.habetImaginem x → S.creaturaRationalis x)

/--
@provenance st_id="I.q45.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Natura", "MateriaPrima", "PerSe", "PerAccidens"]
@english_summary "Creation is not mingled with works of nature or will/art, which presuppose matter and educe forms from its potency through motion."
-/
def thesis_I_q45_a8 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∀ x : U, S.modusFactionis x = ModusFactionis.creatioExNihilo →
    ¬ S.praesupponitSubiectum x ∧ ¬ S.motus x) ∧
  (∀ x : U,
    (S.modusFactionis x = ModusFactionis.opusNaturae ∨
     S.modusFactionis x = ModusFactionis.opusVoluntatisAutArtis) →
    S.praesupponitSubiectum x ∧ S.modusFactionis x ≠ ModusFactionis.creatioExNihilo) ∧
  (∀ f m : U, S.ontologia.formaSubstantialis f → S.ontologia.materiaPrima m →
    S.educitFormamDePotentia f m → ¬ S.creatus f)

/--
@provenance st_id="I.q46.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Simpliciter", "SecundumQuid", "Natura", "Esse"]
@english_summary "Nothing except God is eternal simpliciter. Under swappable PhysicalCosmology, neither eternal duration nor its negation follows demonstratively from natural motion; encodes the non-bijective Disputatio (RES_1, RES_10 -> OBJ_1; DirectResp:OBJ_10)."
-/
def thesis_I_q46_a1 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) (C : PhysicalCosmology) : Prop :=
  -- Core metaphysical thesis invariant across physical cosmologies
  S.aeternusSimpliciter S.deus ∧
  (∀ x : U, S.creatus x → ¬ S.aeternusSimpliciter x) ∧
  -- Separation from swappable Aristotelian/Ptolemaic cosmological assumptions
  ((C.corpusCaelesteIncorruptibile ∧ C.motusOrbiumCaelestium) →
    ¬ S.demonstratioNecessaria (∀ x : U, S.creatus x → S.semperFuit x)) ∧
  ¬ S.demonstratioImpossible (∃ x : U, S.creatus x ∧ S.semperFuit x) ∧
  -- Explicit non-bijective Disputatio witness: RES_1 & RES_10 collapse onto OBJ_1; OBJ_10 has DirectResp
  (disputatioMap_I_q46_a1 Res_I_q46_a1.res_1).1 = Obj_I_q46_a1.obj_1 ∧
  (disputatioMap_I_q46_a1 Res_I_q46_a1.res_10).1 = Obj_I_q46_a1.obj_1 ∧
  (disputatioMap_I_q46_a1 Res_I_q46_a1.res_1).2 = ModalityDisputatio.distinguishedSecundumQuid ∧
  (disputatioMap_I_q46_a1 Res_I_q46_a1.res_10).2 = ModalityDisputatio.refutedPremise ∧
  directRespondeo_I_q46_a1 Obj_I_q46_a1.obj_10 ∧
  (∀ r : Res_I_q46_a1, (disputatioMap_I_q46_a1 r).1 ≠ Obj_I_q46_a1.obj_10)

/--
@provenance st_id="I.q46.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Esse", "Ratio", "Simpliciter"]
@english_summary "That the world began is an article of faith alone, not provable by strict demonstration either from creatures or from the divine will."
-/
def thesis_I_q46_a2 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.creditumPerFidem S.mundusIncepit ∧
  ¬ S.demonstratioNecessaria S.mundusIncepit ∧
  ¬ S.demonstratioImpossible S.mundusIncepit ∧
  ¬ S.ordoModalis.necessariumAbsolute S.mundusIncepit

/--
@provenance st_id="I.q46.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Esse", "Ratio", "Determinatio"]
@english_summary "In the beginning bears a threefold concordant sense (in the Son, in the beginning of time, and before all creatures); creation occurs instantaneously rather than through successive motion."
-/
def thesis_I_q46_a3 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∀ x : U, S.creatus x →
    S.inPrincipio SensusPrincipii.inFilio x ∧
    S.inPrincipio SensusPrincipii.inPrincipioTemporis x ∧
    S.inPrincipio SensusPrincipii.anteOmniaCreaturas x) ∧
  (∀ x : U, S.creatus x → S.creatioInInstanti x ∧ ¬ S.motus x) ∧
  (∃ t : U, S.instansTemporis t ∧ S.concreatus t)

/--
@provenance st_id="I.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Determinatio", "Essentia", "PerSe", "PerAccidens"]
@english_summary "The multitude and distinction of things proceed directly from God's intention to communicate His goodness diversely, not from chance."
-/
def thesis_I_q47_a1 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.multitudoEtDistinctio ∧
  S.exIntentioneDivina S.multitudoEtDistinctio ∧
  ¬ S.exCasu S.multitudoEtDistinctio

/--
@provenance st_id="I.q47.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Natura", "Determinatio", "PerSe"]
@english_summary "The formal inequality and hierarchy of degrees of perfection among things come from divine wisdom for the perfection of the universe."
-/
def thesis_I_q47_a2 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.inaequalitasRerum ∧
  S.exIntentioneDivina S.inaequalitasRerum ∧
  (∃ x y : U, S.creatus x ∧ S.creatus y ∧ S.gradusPerfectionis x ≠ S.gradusPerfectionis y)

/--
@provenance st_id="I.q47.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Ratio", "Determinatio", "Natura"]
@english_summary "There is only one world because all creatures are unified by mutual order and ordered to God as one single whole."
-/
def thesis_I_q47_a3 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  S.estUnicusMundus ∧
  (∀ x y : U, S.creatus x → S.creatus y → S.ordoAdUnum x y) ∧
  (∀ m₁ m₂ : U, S.mundus m₁ → S.mundus m₂ → m₁ = m₂)

/--
@provenance st_id="I.q48.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Natura", "Essentia", "Accidens", "Ratio"]
@english_summary "Evil is not a positive nature, substance, or form, but the privation of a due good (distinct from pure negation)."
-/
def thesis_I_q48_a1 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ e : U, S.malum e ↔
    (S.privatioBoniDebiti e ∧ ¬ S.estNaturaPositiva e ∧ ¬ S.negatioPura e)

/--
@provenance st_id="I.q48.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Natura", "PerAccidens", "Ratio"]
@english_summary "Evil is really found in things because the perfection of the universe includes diverse grades of defectible goods, though God only permits evil for a greater good."
-/
def thesis_I_q48_a2 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∃ e : U, S.malum e ∧ S.inveniturInRebus e) ∧
  (∀ e : U, S.malum e → S.deusPermittitPropterBonum e)

/--
@provenance st_id="I.q48.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Substantia", "Accidens", "PerSe", "PerAccidens"]
@english_summary "Good is the subject of evil; as a privation rather than a pure negation or self-subsisting entity, evil can exist only in some good."
-/
def thesis_I_q48_a3 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∀ e : U, S.malum e → ¬ S.estInSePerSe e ∧ ∃ b : U, S.bonum b ∧ S.subiectumMali e b) ∧
  (∀ e b : U, S.malum e → S.subiectumMali e b → S.bonum b)

/--
@provenance st_id="I.q48.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Natura", "SecundumQuid", "Simpliciter"]
@english_summary "Evil cannot wholly consume good: although it destroys the opposed good, the good of its subject must endure so long as the privation remains."
-/
def thesis_I_q48_a4 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ e : U, S.malum e →
    S.corrumpitAspectum e AspectusBoni.bonumOppositumPrivatum ∧
    ¬ S.corrumpitAspectum e AspectusBoni.bonumSubiecti ∧
    ¬ (∀ a : AspectusBoni, S.corrumpitAspectum e a)

/--
@provenance st_id="I.q48.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Determinatio", "Natura", "Accidens"]
@english_summary "In rational and voluntary beings, evil is adequately divided into fault (culpa) and penalty/pain (poena)."
-/
def thesis_I_q48_a5 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  ∀ e x : U, S.malum e → S.subiectumMali e x → S.creaturaRationalis x →
    (S.speciesMali e SpeciesMaliRationalis.culpa ∨
     S.speciesMali e SpeciesMaliRationalis.poena) ∧
    ¬ (S.speciesMali e SpeciesMaliRationalis.culpa ∧
       S.speciesMali e SpeciesMaliRationalis.poena)

/--
@provenance st_id="I.q48.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Ratio", "Essentia"]
@english_summary "Fault (culpa) has more of the nature of evil than penalty (poena), because fault renders a person evil simpliciter whereas penalty removes only a particular created good secundum quid."
-/
def thesis_I_q48_a6 {U : Type} (S : SpecI_Q44_Q48_DeCreatio U) : Prop :=
  (∀ c p : U, S.malum c → S.malum p →
    S.speciesMali c SpeciesMaliRationalis.culpa →
    S.speciesMali p SpeciesMaliRationalis.poena →
    S.ratioMali c > S.ratioMali p ∧
    S.malumPred.simpliciter c ∧
    ¬ S.malumPred.simpliciter p ∧
    S.malumPred.secundumQuid RespectusCreationis.secundumPartem p)

end FormalSumma.BlindB.I_Q44_Q48_DeCreatio
