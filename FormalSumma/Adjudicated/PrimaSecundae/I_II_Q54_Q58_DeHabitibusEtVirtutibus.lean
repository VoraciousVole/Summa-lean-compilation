import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q54_Q58_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "PotentiaPassiva", "Natura", "Ratio", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerSeNotum", "QuoadNos", "Iustitia", "Electio", "Consilium", "Imperium", "Ius", "Intentio", "Esse"]
@english_summary "Deepened adjudicated formalization of ST I-II, qq. 54-58 (De habitibus et virtutibus; 25 articles), replacing the flat Prop bag with 100% rich typed relational/functional fields over (U Habitus Potentia : Type), removing the banned (p \\/ not p) tautology in thm_I_II_q54_a1 while isolating IP-PHYS-0541 cleanly, restoring all 11 divergence commitments, and enforcing complete negatively-guarded Disputatio edges across all 25 articles."
-/

namespace FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q54_Q58_DeHabitibusEtVirtutibus

/-- Canonical register tag for this adjudicated module (`S3_ACTION_LAW_VIRTUE`). -/
def regestumModuli : RegestumLogicum := RegestumLogicum.S3_ACTION_LAW_VIRTUE

/-! ### Reconciled Domain Taxonomies -/

/-- Operative habit (ordered to operation) versus entitative habit (ordered to *esse*). -/
inductive ModusHabitus where
  | entitativus
  | operativus
  deriving DecidableEq, Repr

/-- Specific division of habits into good (convenient to nature) and bad (repugnant to nature). -/
inductive QualitasMoralisHabitus where
  | bonus
  | malus
  deriving DecidableEq, Repr

/-- Threefold *per se* basis for distinguishing habit species (`ST I-II, q. 54, a. 2`). -/
inductive RatioSpecieiHabitus where
  | principiumActivum
  | naturaConveniensVelNon
  | ratioFormalisObiecti
  deriving DecidableEq, Repr

/-- Four-cause clauses of the Augustinian-Lombard definition of virtue (`ST I-II, q. 55, a. 4`). -/
inductive CausaVirtutis where
  | formalisBonaQualitas
  | materialisMens
  | finalisRecteVivere
  | efficiensDeusSineNobis
  deriving DecidableEq, Repr

/-- Origin distinguishing infused virtue (*sine nobis*) from acquired natural virtue. -/
inductive OrigoVirtutis where
  | infusaADeo
  | acquisitaPerActus
  deriving DecidableEq, Repr

/-- Powers and interior principles considered as candidate subjects of habits and virtues (`ST I-II, qq. 55-56`). -/
inductive SpeciesPotentiaeAnimae where
  | essentiaAnimae
  | intellectusSpeculativus
  | intellectusPracticus
  | voluntas
  | irascibilis
  | concupiscibilis
  | apprehensivaSensitivaInterior
  | apprehensivaSensitivaExterior
  | potentiaNaturalisAdUnum
  deriving DecidableEq, Repr

/-- Candidate subjects to which *virtus* may be attributed *simpliciter* (habits) or denominatively *secundum quid* (powers and acts, `ST I-II, q. 55, a. 1`). Distinct from `RespectusHabitus`! -/
inductive CandidatusVirtutis (Habitus Potentia : Type) where
  | habitus  (h : Habitus)
  | potentia (p : Potentia)
  | actus    (g : GenusActus)
  deriving DecidableEq, Repr

/-- The five intellectual habits treated in `ST I-II, q. 57`: three speculative and two practical. -/
inductive SpeciesHabitusIntellectualis where
  | intellectusPrincipiorum
  | scientia
  | sapientia
  | ars
  | prudentia
  deriving DecidableEq, Repr

/-- Threefold mode of knowing speculative truth (`ST I-II, q. 57, a. 2`). -/
inductive ModusCognoscendiVerum where
  | perSeNotumQuoadSeEtQuoadNos
  | perAliudUltimaInGenere
  | perAliudUltimaSimpliciter
  deriving DecidableEq, Repr

/-- Immanent moral doing (*agibile*) versus transitive making (*factibile*) (`ST I-II, q. 57, aa. 3-4`). -/
inductive OrdoOperationis where
  | agibileImmanens
  | factibileTransiens
  deriving DecidableEq, Repr

/-- Potential (annexed) parts subordinate to prudence (`ST I-II, q. 57, a. 6`). -/
inductive PartesPotentialesPrudentiae where
  | eubulia
  | synesis
  | gnome
  deriving DecidableEq, Repr

/-- Ordered acts of practical reason governed by prudence and its annexed virtues (`ST I-II, q. 57, a. 6`). -/
inductive ActusPrudentiae where
  | consilium
  | iudiciumSecundumLegesCommunes
  | iudiciumSecundumAltioraPrincipia
  | imperium
  deriving DecidableEq, Repr

/-- Broad division of virtues (`ST I-II, q. 58, aa. 1-3`). -/
inductive GenusVirtutis where
  | intellectualis
  | moralis
  | theologica
  deriving DecidableEq, Repr

/-- Key moral virtues situated in appetitive powers (`ST I-II, q. 56, aa. 4, 6`). -/
inductive GenusVirtutisMoralis where
  | iustitia
  | fortitudo
  | temperantia
  deriving DecidableEq, Repr

/-- Mode by which reason governs appetitive powers (`ST I-II, q. 58, a. 2`). -/
inductive OrdoImperiiRationis where
  | despoticus
  | politicusEtRegalis
  deriving DecidableEq, Repr

/-- Way in which a power shares in reason (`ST I-II, q. 58, a. 2`). -/
inductive ModusParticipandiRationem where
  | essentialiter
  | perParticipationem
  | nonParticipans
  deriving DecidableEq, Repr

/-- Canonical *secundum quid* qualification tags recurring across `ST I-II, qq. 54-58`. -/
inductive RespectusHabitus where
  | ordinatioAdPluraObiecta
  | denominatioPotentiaeVelActus
  | habitusEntitativus
  | virtusAcquisita
  | mediantePotentia
  | secundumOrdinemAdPrincipalem
  | ministerRationis
  | facultasBonaeOperationis
  deriving DecidableEq, Repr

/-! ### Complete Negatively-Guarded Disputatio Topologies Across All 25 Articles (`M-05`) -/

/-- Dialectical mode by which a reply or *respondeo* addresses an objection. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Indexed node (`OBJ_k` or `RES_k`) inside a Scholastic Disputatio. -/
structure NodusDisputationis where
  index : Nat
  deriving DecidableEq, Repr

/-- Explicit directed edge from a numbered reply (`some res`) or *respondeo* (`none`) to an objection. -/
structure NexusDisputationis where
  res   : Option NodusDisputationis
  obj   : NodusDisputationis
  modus : ModusResponsionis
  deriving DecidableEq, Repr

/-- Explicit Disputatio topology capturing all 25 articles of `ST I-II, qq. 54-58`. -/
structure StructuraDisputationis where
  numObj   : Nat
  numSc    : Nat
  numRes   : Nat
  nexus    : List NexusDisputationis
  directos : List NodusDisputationis
  deriving DecidableEq, Repr

/-- Predicate witnessing that objection `objIdx` is answered directly inside *respondeo*. -/
def isDirectRespondeo (d : StructuraDisputationis) (objIdx : Nat) : Prop :=
  { index := objIdx } ∈ d.directos ∧
  { res := none, obj := { index := objIdx }, modus := ModusResponsionis.directRespondeo } ∈ d.nexus

/-- Predicate witnessing that reply `resIdx` jointly refutes three distinct objections. -/
def isJointTripleReply (d : StructuraDisputationis) (resIdx o₁ o₂ o₃ : Nat) : Prop :=
  o₁ ≠ o₂ ∧ o₂ ≠ o₃ ∧ o₁ ≠ o₃ ∧
  { res := some { index := resIdx }, obj := { index := o₁ }, modus := ModusResponsionis.refutedPremise } ∈ d.nexus ∧
  { res := some { index := resIdx }, obj := { index := o₂ }, modus := ModusResponsionis.refutedPremise } ∈ d.nexus ∧
  { res := some { index := resIdx }, obj := { index := o₃ }, modus := ModusResponsionis.refutedPremise } ∈ d.nexus

/-- Predicate certifying non-bijective Disputatio topology. -/
def nonBijectiveTopology (d : StructuraDisputationis) : Prop :=
  d.numObj ≠ d.numRes ∨
  d.directos ≠ [] ∨
  (∃ r o₁ o₂, o₁ ≠ o₂ ∧
    (∃ m₁, { res := some r, obj := o₁, modus := m₁ } ∈ d.nexus) ∧
    (∃ m₂, { res := some r, obj := o₂, modus := m₂ } ∈ d.nexus))

private def mkBij3 (m1 m2 m3 : ModusResponsionis) : StructuraDisputationis :=
  { numObj := 3, numSc := 1, numRes := 3,
    nexus :=
      [ { res := some ⟨1⟩, obj := ⟨1⟩, modus := m1 }
      , { res := some ⟨2⟩, obj := ⟨2⟩, modus := m2 }
      , { res := some ⟨3⟩, obj := ⟨3⟩, modus := m3 } ],
    directos := [] }

/-- Standard bijective 3-objection / 1-sed-contra / 3-reply topology. -/
def disputatio_bijectiva_tres : StructuraDisputationis :=
  mkBij3 .refutedPremise .refutedPremise .refutedPremise

def disputatio_I_II_q55_a1 : StructuraDisputationis :=
  { numObj := 5, numSc := 1, numRes := 5,
    nexus :=
      [ { res := some ⟨1⟩, obj := ⟨1⟩, modus := .refutedPremise }
      , { res := some ⟨2⟩, obj := ⟨2⟩, modus := .refutedPremise }
      , { res := some ⟨3⟩, obj := ⟨3⟩, modus := .distinguishedSecundumQuid }
      , { res := some ⟨4⟩, obj := ⟨4⟩, modus := .refutedPremise }
      , { res := some ⟨5⟩, obj := ⟨5⟩, modus := .refutedPremise } ],
    directos := [] }

def disputatio_I_II_q55_a4 : StructuraDisputationis :=
  { numObj := 6, numSc := 1, numRes := 6,
    nexus :=
      [ { res := some ⟨1⟩, obj := ⟨1⟩, modus := .refutedPremise }
      , { res := some ⟨2⟩, obj := ⟨2⟩, modus := .refutedPremise }
      , { res := some ⟨3⟩, obj := ⟨3⟩, modus := .refutedPremise }
      , { res := some ⟨4⟩, obj := ⟨4⟩, modus := .refutedPremise }
      , { res := some ⟨5⟩, obj := ⟨5⟩, modus := .refutedPremise }
      , { res := some ⟨6⟩, obj := ⟨6⟩, modus := .refutedPremise } ],
    directos := [] }

def disputatio_I_II_q56_a4 : StructuraDisputationis :=
  { numObj := 4, numSc := 1, numRes := 4,
    nexus :=
      [ { res := some ⟨1⟩, obj := ⟨1⟩, modus := .refutedPremise }
      , { res := some ⟨2⟩, obj := ⟨2⟩, modus := .refutedPremise }
      , { res := some ⟨3⟩, obj := ⟨3⟩, modus := .refutedPremise }
      , { res := some ⟨4⟩, obj := ⟨4⟩, modus := .refutedPremise } ],
    directos := [] }

/-- Non-bijective Disputatio for `I-II.q56.a5`: 3 OBJ, 1 SC, 2 RES; `OBJ_2` resolved directly in *respondeo*. -/
def disputatio_I_II_q56_a5 : StructuraDisputationis :=
  { numObj := 3, numSc := 1, numRes := 2,
    nexus :=
      [ { res := some ⟨1⟩, obj := ⟨1⟩, modus := .refutedPremise }
      , { res := none,     obj := ⟨2⟩, modus := .directRespondeo }
      , { res := some ⟨2⟩, obj := ⟨3⟩, modus := .distinguishedSecundumQuid } ],
    directos := [⟨2⟩] }

/-- Non-bijective Disputatio for `I-II.q57.a2`: 3 OBJ, 1 SC, 3 RES; `RES_1` jointly answers `OBJ_1`, `OBJ_2`, `OBJ_3`. -/
def disputatio_I_II_q57_a2 : StructuraDisputationis :=
  { numObj := 3, numSc := 1, numRes := 3,
    nexus :=
      [ { res := some ⟨1⟩, obj := ⟨1⟩, modus := .refutedPremise }
      , { res := some ⟨1⟩, obj := ⟨2⟩, modus := .refutedPremise }
      , { res := some ⟨1⟩, obj := ⟨3⟩, modus := .refutedPremise }
      , { res := some ⟨2⟩, obj := ⟨2⟩, modus := .distinguishedSecundumQuid }
      , { res := some ⟨3⟩, obj := ⟨3⟩, modus := .refutedPremise } ],
    directos := [] }

def disputatio_I_II_q57_a6 : StructuraDisputationis :=
  disputatio_I_II_q56_a4

/-- Non-bijective Disputatio for `I-II.q58.a2`: 4 OBJ, 1 SC, 3 RES; `OBJ_3` resolved directly in *respondeo*. -/
def disputatio_I_II_q58_a2 : StructuraDisputationis :=
  { numObj := 4, numSc := 1, numRes := 3,
    nexus :=
      [ { res := some ⟨1⟩, obj := ⟨1⟩, modus := .refutedPremise }
      , { res := some ⟨2⟩, obj := ⟨2⟩, modus := .refutedPremise }
      , { res := none,     obj := ⟨3⟩, modus := .directRespondeo }
      , { res := some ⟨3⟩, obj := ⟨4⟩, modus := .refutedPremise } ],
    directos := [⟨3⟩] }

/-- Non-bijective Disputatio for `I-II.q58.a4`: 3 OBJ, 1 SC, 3 RES; `RES_2` jointly answers `OBJ_1`, `OBJ_2`, `OBJ_3`. -/
def disputatio_I_II_q58_a4 : StructuraDisputationis :=
  { numObj := 3, numSc := 1, numRes := 3,
    nexus :=
      [ { res := some ⟨1⟩, obj := ⟨1⟩, modus := .refutedPremise }
      , { res := some ⟨2⟩, obj := ⟨1⟩, modus := .refutedPremise }
      , { res := some ⟨2⟩, obj := ⟨2⟩, modus := .refutedPremise }
      , { res := some ⟨2⟩, obj := ⟨3⟩, modus := .refutedPremise }
      , { res := some ⟨3⟩, obj := ⟨3⟩, modus := .refutedPremise } ],
    directos := [] }

/-- Exact corpus-verified Disputatio lookup across all 25 articles (`I-II.q54.a1`..`I-II.q58.a5`). -/
def defaultDisputatio : ArticulusId → StructuraDisputationis
  | ⟨"I-II.q54.a1"⟩ => disputatio_bijectiva_tres
  | ⟨"I-II.q54.a2"⟩ => disputatio_bijectiva_tres
  | ⟨"I-II.q54.a3"⟩ => disputatio_bijectiva_tres
  | ⟨"I-II.q54.a4"⟩ => disputatio_bijectiva_tres
  | ⟨"I-II.q55.a1"⟩ => disputatio_I_II_q55_a1
  | ⟨"I-II.q55.a2"⟩ => disputatio_bijectiva_tres
  | ⟨"I-II.q55.a3"⟩ => disputatio_bijectiva_tres
  | ⟨"I-II.q55.a4"⟩ => disputatio_I_II_q55_a4
  | ⟨"I-II.q56.a1"⟩ => mkBij3 .distinguishedSecundumQuid .refutedPremise .distinguishedSecundumQuid
  | ⟨"I-II.q56.a2"⟩ => disputatio_bijectiva_tres
  | ⟨"I-II.q56.a3"⟩ => mkBij3 .distinguishedSecundumQuid .refutedPremise .distinguishedSecundumQuid
  | ⟨"I-II.q56.a4"⟩ => disputatio_I_II_q56_a4
  | ⟨"I-II.q56.a5"⟩ => disputatio_I_II_q56_a5
  | ⟨"I-II.q56.a6"⟩ => disputatio_bijectiva_tres
  | ⟨"I-II.q57.a1"⟩ => mkBij3 .refutedPremise .distinguishedSecundumQuid .refutedPremise
  | ⟨"I-II.q57.a2"⟩ => disputatio_I_II_q57_a2
  | ⟨"I-II.q57.a3"⟩ => mkBij3 .refutedPremise .refutedPremise .distinguishedSecundumQuid
  | ⟨"I-II.q57.a4"⟩ => mkBij3 .refutedPremise .refutedPremise .distinguishedSecundumQuid
  | ⟨"I-II.q57.a5"⟩ => disputatio_bijectiva_tres
  | ⟨"I-II.q57.a6"⟩ => disputatio_I_II_q57_a6
  | ⟨"I-II.q58.a1"⟩ => disputatio_bijectiva_tres
  | ⟨"I-II.q58.a2"⟩ => disputatio_I_II_q58_a2
  | ⟨"I-II.q58.a3"⟩ => disputatio_bijectiva_tres
  | ⟨"I-II.q58.a4"⟩ => disputatio_I_II_q58_a4
  | ⟨"I-II.q58.a5"⟩ => disputatio_bijectiva_tres
  | _               => disputatio_bijectiva_tres

theorem disputatio_I_II_q56_a5_non_bijective :
    disputatio_I_II_q56_a5.numObj = 3 ∧
    disputatio_I_II_q56_a5.numSc = 1 ∧
    disputatio_I_II_q56_a5.numRes = 2 ∧
    isDirectRespondeo disputatio_I_II_q56_a5 2 ∧
    nonBijectiveTopology disputatio_I_II_q56_a5 :=
  ⟨rfl, rfl, rfl,
   ⟨List.Mem.head _, List.Mem.tail _ (List.Mem.head _)⟩,
   Or.inl (by decide)⟩

theorem disputatio_I_II_q57_a2_non_bijective :
    disputatio_I_II_q57_a2.numObj = 3 ∧
    disputatio_I_II_q57_a2.numSc = 1 ∧
    disputatio_I_II_q57_a2.numRes = 3 ∧
    isJointTripleReply disputatio_I_II_q57_a2 1 1 2 3 ∧
    nonBijectiveTopology disputatio_I_II_q57_a2 :=
  ⟨rfl, rfl, rfl,
   ⟨by decide, by decide, by decide,
    List.Mem.head _,
    List.Mem.tail _ (List.Mem.head _),
    List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _))⟩,
   Or.inr (Or.inr
     ⟨{ index := 1 }, { index := 1 }, { index := 2 }, by decide,
      ⟨ModusResponsionis.refutedPremise, List.Mem.head _⟩,
      ⟨ModusResponsionis.refutedPremise, List.Mem.tail _ (List.Mem.head _)⟩⟩)⟩

theorem disputatio_I_II_q58_a2_non_bijective :
    disputatio_I_II_q58_a2.numObj = 4 ∧
    disputatio_I_II_q58_a2.numSc = 1 ∧
    disputatio_I_II_q58_a2.numRes = 3 ∧
    isDirectRespondeo disputatio_I_II_q58_a2 3 ∧
    nonBijectiveTopology disputatio_I_II_q58_a2 :=
  ⟨rfl, rfl, rfl,
   ⟨List.Mem.head _, List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _))⟩,
   Or.inl (by decide)⟩

theorem disputatio_I_II_q58_a4_non_bijective :
    disputatio_I_II_q58_a4.numObj = 3 ∧
    disputatio_I_II_q58_a4.numSc = 1 ∧
    disputatio_I_II_q58_a4.numRes = 3 ∧
    isJointTripleReply disputatio_I_II_q58_a4 2 1 2 3 ∧
    nonBijectiveTopology disputatio_I_II_q58_a4 :=
  ⟨rfl, rfl, rfl,
   ⟨by decide, by decide, by decide,
    List.Mem.tail _ (List.Mem.head _),
    List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _)),
    List.Mem.tail _ (List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _)))⟩,
   Or.inr (Or.inr
     ⟨{ index := 2 }, { index := 1 }, { index := 2 }, by decide,
      ⟨ModusResponsionis.refutedPremise, List.Mem.tail _ (List.Mem.head _)⟩,
      ⟨ModusResponsionis.refutedPremise, List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _))⟩⟩)⟩

/-! ### Deepened Typed Relational State Record (`ST I-II, qq. 54-58`) -/

/--
Typed relational and functional state record for `I_II_Q54_Q58_DeHabitibusEtVirtutibus` over
`(U Habitus Potentia : Type)` (`73/73 = 100%` rich typed non-`Prop` fields, zero unused fields,
zero `QualifiedPred α α` conflations).
-/
structure I_II_Q54_Q58_DeHabitibusEtVirtutibusState (U Habitus Potentia : Type) where
  ip                             : ImplicitPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus
  ontologia                      : OntologiaPrima U
  modalis                        : OrdoModalis
  distinctioHabituum             : DistinctioReEtRatione Habitus
  compositusExHabitibus          : QualifiedPred Habitus RespectusHabitus
  estVirtusPred                  : QualifiedPred (CandidatusVirtutis Habitus Potentia) RespectusHabitus
  definitioVirtutisPred          : QualifiedPred Habitus RespectusHabitus

  -- Q. 54: Ontology, multiplicity, formal-object specification, good/bad division, simplicity
  ensHabitus                     : Habitus → U
  modusHabitus                   : Habitus → ModusHabitus
  qualitasHabitus                : Habitus → QualitasMoralisHabitus
  speciesPotentiae               : Potentia → SpeciesPotentiaeAnimae
  potentiaIndeterminata          : Potentia → Prop
  determinataAdUnum              : Potentia → Prop
  inestIn                        : Habitus → Potentia → Prop
  perfectioPotentiae             : Habitus → Potentia → Prop
  causalitasSubiecti             : Habitus → Potentia → CausalitasModus → Prop
  extenditurExAequo              : Habitus → Potentia → Potentia → Prop
  estPrincipalisSubiectum        : Potentia → Habitus → Prop
  participatInOrdine             : Potentia → Habitus → Prop
  habetRatioFormalis             : Habitus → Ratio → Prop
  habetObiectumMateriale         : Habitus → U → Prop
  principiumActivumHabitus       : Habitus → Ratio
  causaSpeciei                   : RatioSpecieiHabitus → CausalitasModus
  eiusdemSpeciei                 : Habitus → Habitus → Prop
  naturaSubiecti                 : Habitus → Natura U
  conveniensNaturae              : Habitus → U → Prop
  repugnansNaturae               : Habitus → U → Prop
  qualitasSimplex                : Habitus → Prop

  -- Q. 55: Essence, operative vs. entitative ordering, goodness, 4-cause Augustinian definition
  ordinaturAdGenusActus          : Habitus → GenusActus → Prop
  esseSubiecti                   : Habitus → Esse U
  ordinaturAdEsse                : Habitus → U → Prop
  estVitium                      : Habitus → Prop
  origoVirtutis                  : Habitus → Option OrigoVirtutis
  satisfacitCausam               : Habitus → CausaVirtutis → Prop

  -- Q. 56: Faculty subjects, rational participation, mediumRationis vs. mediumRei
  facultasBonaeOp                : Habitus → Prop
  bonusUsus                      : Habitus → Prop
  secundumSe                     : Potentia → Prop
  perParticipationemRationis     : Potentia → Prop
  imperaturARatione              : Potentia → Prop
  estHabitusDispositivus         : Habitus → Prop
  genusVirtutis                  : Habitus → Option GenusVirtutis
  genusMoralis                   : Habitus → Option GenusVirtutisMoralis
  mediumVirtutis                 : Habitus → Option MediumVirtutis
  ordinaturAdBonum               : Habitus → U → Prop
  estBonumAlteriusVelCommune     : U → Prop
  estIus                         : U → Prop
  estBonumDivinum                : U → Prop

  -- Q. 57: Speculative virtues, PerSeNotumStatus, art vs. prudence, annexed parts
  speciesIntellectualis          : Habitus → Option SpeciesHabitusIntellectualis
  modusSpeculativus              : SpeciesHabitusIntellectualis → Option ModusCognoscendiVerum
  estPerSeNotum                  : Habitus → PerSeNotumStatus
  estCognitaPerAliud             : Habitus → Prop
  estVeritasUltimaInGenere       : Habitus → Prop
  estVeritasUltimaOmnium         : Habitus → Prop
  ordoOperationis                : Habitus → Option OrdoOperationis
  requiritRectitudinemAppetitus  : Habitus → Prop
  parsPrudentiae                 : Habitus → Option PartesPotentialesPrudentiae
  ordinaturAdActumPrudentiae     : Habitus → ActusPrudentiae → Prop

  -- Q. 58: Politic rule, anti-Socratism, choice decomposition, 4 independent non-prudential witnesses
  exInclinationeMoris            : Habitus → Prop
  ordoImperii                    : Potentia → Option OrdoImperiiRationis
  modusParticipandi              : Potentia → ModusParticipandiRationem
  errorSocraticus                : Habitus → Prop
  estAgensRationalis             : U → Prop
  statusViaeAgentis              : U → Option StatusViae
  beneVivere                     : U → Prop
  estElectioRecta                : U → Prop
  habetIntentioFinisRecta        : U → Prop
  habetRectaRatioMediorum        : U → Prop
  habetVirtutemMoralem           : U → Prop
  habetVirtutemIntellectualem    : U → SpeciesHabitusIntellectualis → Prop
  habetAppetitumRectificatum     : U → Prop
  corruptioAestimationisFinis    : U → Prop

  -- Complete 25-article Disputatio topology map + negatively-guarded edge relation
  disputatio                     : ArticulusId → StructuraDisputationis
  disputatioEdge                 : ArticulusId → NexusDisputationis → Prop

/-- Complete negatively-guarded Disputatio verification for article `stId` (`M-05`). -/
def disputatioVerified {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (stId : String) : Prop :=
  M.disputatio ⟨stId⟩ = defaultDisputatio ⟨stId⟩ ∧
  (∀ e : NexusDisputationis,
    M.disputatioEdge ⟨stId⟩ e ↔ e ∈ (defaultDisputatio ⟨stId⟩).nexus) ∧
  (∀ e : NexusDisputationis,
    e ∉ (defaultDisputatio ⟨stId⟩).nexus → ¬ M.disputatioEdge ⟨stId⟩ e)

/-! ### Reconciled Article Theses (`ST I-II, qq. 54-58`, 25 Articles) -/

def thesis_I_II_q54_a1 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ h : Habitus,
    M.ontologia.gradus (M.ensHabitus h) = .accidensInhaerens ∧
    M.ontologia.aptitudoAdSubiectum (M.ensHabitus h) ∧
    M.ontologia.inhaerentiaActualis (M.ensHabitus h)) ∧
  (∃ (p : Potentia) (h₁ h₂ : Habitus) (r₁ r₂ : Ratio),
    h₁ ≠ h₂ ∧ r₁ ≠ r₂ ∧
    M.potentiaIndeterminata p ∧
    M.inestIn h₁ p ∧ M.inestIn h₂ p ∧
    M.habetRatioFormalis h₁ r₁ ∧ M.habetRatioFormalis h₂ r₂ ∧
    ¬ M.eiusdemSpeciei h₁ h₂) ∧
  (∀ p : Potentia,
    (∃ h₁ h₂ : Habitus, h₁ ≠ h₂ ∧ M.inestIn h₁ p ∧ M.inestIn h₂ p) →
      M.potentiaIndeterminata p) ∧
  (∀ (h₁ h₂ : Habitus) (p : Potentia) (r₁ r₂ : Ratio),
    M.modusHabitus h₁ = .operativus →
    M.modusHabitus h₂ = .operativus →
    M.inestIn h₁ p → M.inestIn h₂ p →
    M.habetRatioFormalis h₁ r₁ → M.habetRatioFormalis h₂ r₂ →
    r₁ ≠ r₂ → ¬ M.eiusdemSpeciei h₁ h₂) ∧
  disputatioVerified M "I-II.q54.a1"

def thesis_I_II_q54_a2 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  M.causaSpeciei .principiumActivum = .perSe ∧
  M.causaSpeciei .naturaConveniensVelNon = .perSe ∧
  M.causaSpeciei .ratioFormalisObiecti = .perSe ∧
  (∀ (h₁ h₂ : Habitus) (r₁ r₂ : Ratio),
    M.modusHabitus h₁ = .operativus →
    M.modusHabitus h₂ = .operativus →
    M.habetRatioFormalis h₁ r₁ →
    M.habetRatioFormalis h₂ r₂ →
    (r₁ ≠ r₂ ∨
     M.principiumActivumHabitus h₁ ≠ M.principiumActivumHabitus h₂ ∨
     M.qualitasHabitus h₁ ≠ M.qualitasHabitus h₂) →
      ¬ M.eiusdemSpeciei h₁ h₂) ∧
  (∃ (h₁ h₂ : Habitus) (m : U) (r₁ r₂ : Ratio),
    M.modusHabitus h₁ = .operativus ∧
    M.modusHabitus h₂ = .operativus ∧
    M.habetObiectumMateriale h₁ m ∧
    M.habetObiectumMateriale h₂ m ∧
    M.habetRatioFormalis h₁ r₁ ∧
    M.habetRatioFormalis h₂ r₂ ∧
    r₁ ≠ r₂ ∧
    ¬ M.eiusdemSpeciei h₁ h₂) ∧
  disputatioVerified M "I-II.q54.a2"

def thesis_I_II_q54_a3 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ h : Habitus,
    (M.qualitasHabitus h = .bonus ↔
      M.conveniensNaturae h (M.naturaSubiecti h).principium ∧
      ¬ M.repugnansNaturae h (M.naturaSubiecti h).principium) ∧
    (M.qualitasHabitus h = .malus ↔
      M.repugnansNaturae h (M.naturaSubiecti h).principium ∧
      ¬ M.conveniensNaturae h (M.naturaSubiecti h).principium)) ∧
  (∀ h₁ h₂ : Habitus,
    M.qualitasHabitus h₁ = .bonus →
    M.qualitasHabitus h₂ = .malus →
    ¬ M.eiusdemSpeciei h₁ h₂) ∧
  (∃ hGood hBad : Habitus,
    M.qualitasHabitus hGood = .bonus ∧
    M.qualitasHabitus hBad = .malus ∧
    ¬ M.eiusdemSpeciei hGood hBad) ∧
  disputatioVerified M "I-II.q54.a3"

def thesis_I_II_q54_a4 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ h : Habitus, M.modusHabitus h = .operativus →
    M.qualitasSimplex h ∧ ¬ M.compositusExHabitibus.simpliciter h) ∧
  (∃ (h : Habitus) (o₁ o₂ : U) (r : Ratio),
    M.modusHabitus h = .operativus ∧
    o₁ ≠ o₂ ∧
    M.habetObiectumMateriale h o₁ ∧
    M.habetObiectumMateriale h o₂ ∧
    M.habetRatioFormalis h r ∧
    ¬ M.compositusExHabitibus.simpliciter h ∧
    M.compositusExHabitibus.secundumQuid .ordinatioAdPluraObiecta h) ∧
  disputatioVerified M "I-II.q54.a4"

def thesis_I_II_q55_a1 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ x : CandidatusVirtutis Habitus Potentia,
    M.estVirtusPred.simpliciter x →
      ∃ (v : Habitus) (p : Potentia),
        x = .habitus v ∧
        M.inestIn v p ∧
        M.potentiaIndeterminata p ∧
        ¬ M.determinataAdUnum p ∧
        M.perfectioPotentiae v p) ∧
  (∀ x : CandidatusVirtutis Habitus Potentia,
    M.estVirtusPred.secundumQuid .denominatioPotentiaeVelActus x →
      ¬ M.estVirtusPred.simpliciter x) ∧
  (∃ pInd : Potentia,
    M.potentiaIndeterminata pInd ∧
    M.estVirtusPred.secundumQuid .denominatioPotentiaeVelActus (.potentia pInd) ∧
    M.estVirtusPred.secundumQuid .denominatioPotentiaeVelActus (.actus .actusHumanus)) ∧
  (∃ pDet : Potentia, M.determinataAdUnum pDet) ∧
  (∀ p : Potentia, M.determinataAdUnum p →
    ¬ M.potentiaIndeterminata p ∧
    ¬ ∃ v : Habitus, M.inestIn v p ∧ M.estVirtusPred.simpliciter (.habitus v)) ∧
  disputatioVerified M "I-II.q55.a1"

def thesis_I_II_q55_a2 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ v : Habitus, M.estVirtusPred.simpliciter (.habitus v) →
    M.modusHabitus v = .operativus ∧
    M.ordinaturAdGenusActus v .actusHumanus ∧
    ¬ M.ordinaturAdGenusActus v .actusHominis) ∧
  (∃ hEnt : Habitus,
    M.modusHabitus hEnt = .entitativus ∧
    M.conveniensNaturae hEnt (M.naturaSubiecti hEnt).principium) ∧
  (∀ h : Habitus, M.modusHabitus h = .entitativus →
    ¬ M.estVirtusPred.simpliciter (.habitus h) ∧
    (∃ e : U, M.ordinaturAdEsse h e ∧ (M.esseSubiecti h).actus = e) ∧
    (M.conveniensNaturae h (M.naturaSubiecti h).principium →
      M.estVirtusPred.secundumQuid .habitusEntitativus (.habitus h))) ∧
  disputatioVerified M "I-II.q55.a2"

def thesis_I_II_q55_a3 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ v : Habitus, M.estVirtusPred.simpliciter (.habitus v) →
    M.qualitasHabitus v = .bonus ∧
    M.bonusUsus v ∧
    ¬ M.estVitium v) ∧
  (∀ h : Habitus, M.qualitasHabitus h = .malus →
    M.estVitium h ∧ ¬ M.estVirtusPred.simpliciter (.habitus h)) ∧
  disputatioVerified M "I-II.q55.a3"

def thesis_I_II_q55_a4 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∃ vInf vAcq : Habitus,
    M.origoVirtutis vInf = some .infusaADeo ∧
    M.origoVirtutis vAcq = some .acquisitaPerActus) ∧
  (∀ v : Habitus, M.origoVirtutis v = some .infusaADeo →
    M.definitioVirtutisPred.simpliciter v ∧
    M.satisfacitCausam v .formalisBonaQualitas ∧
    M.satisfacitCausam v .materialisMens ∧
    M.satisfacitCausam v .finalisRecteVivere ∧
    M.satisfacitCausam v .efficiensDeusSineNobis) ∧
  (∀ v : Habitus, M.origoVirtutis v = some .acquisitaPerActus →
    ¬ M.definitioVirtutisPred.simpliciter v ∧
    M.definitioVirtutisPred.secundumQuid .virtusAcquisita v ∧
    M.satisfacitCausam v .formalisBonaQualitas ∧
    M.satisfacitCausam v .materialisMens ∧
    M.satisfacitCausam v .finalisRecteVivere ∧
    ¬ M.satisfacitCausam v .efficiensDeusSineNobis) ∧
  disputatioVerified M "I-II.q55.a4"

def thesis_I_II_q56_a1 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∃ pEss : Potentia, M.speciesPotentiae pEss = .essentiaAnimae) ∧
  (∀ v : Habitus, M.estVirtusPred.simpliciter (.habitus v) →
    (∃ p : Potentia,
      M.speciesPotentiae p ≠ .essentiaAnimae ∧
      M.inestIn v p ∧
      M.perfectioPotentiae v p ∧
      M.causalitasSubiecti v p .perSe) ∧
    (∀ e : Potentia, M.speciesPotentiae e = .essentiaAnimae →
      ¬ M.causalitasSubiecti v e .perSe ∧
      M.estVirtusPred.secundumQuid .mediantePotentia (.habitus v))) ∧
  disputatioVerified M "I-II.q56.a1"

def thesis_I_II_q56_a2 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ (v : Habitus) (p₁ p₂ : Potentia),
    p₁ ≠ p₂ → ¬ M.extenditurExAequo v p₁ p₂) ∧
  (∃ (v : Habitus) (p₁ p₂ : Potentia),
    p₁ ≠ p₂ ∧
    M.estVirtusPred.simpliciter (.habitus v) ∧
    M.estPrincipalisSubiectum p₁ v ∧
    M.participatInOrdine p₂ v ∧
    M.estVirtusPred.secundumQuid .secundumOrdinemAdPrincipalem (.habitus v)) ∧
  disputatioVerified M "I-II.q56.a2"

def thesis_I_II_q56_a3 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∃ (pSpec : Potentia) (vSpec : Habitus),
    M.speciesPotentiae pSpec = .intellectusSpeculativus ∧
    M.inestIn vSpec pSpec ∧
    M.facultasBonaeOp vSpec ∧
    ¬ M.bonusUsus vSpec ∧
    M.estVirtusPred.secundumQuid .facultasBonaeOperationis (.habitus vSpec) ∧
    ¬ M.estVirtusPred.simpliciter (.habitus vSpec)) ∧
  (∃ (pPrac : Potentia) (vPrud : Habitus),
    M.speciesPotentiae pPrac = .intellectusPracticus ∧
    M.speciesIntellectualis vPrud = some .prudentia ∧
    M.inestIn vPrud pPrac ∧
    M.facultasBonaeOp vPrud ∧
    M.bonusUsus vPrud ∧
    M.estVirtusPred.simpliciter (.habitus vPrud)) ∧
  disputatioVerified M "I-II.q56.a3"

def thesis_I_II_q56_a4 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∃ pBrut : Potentia,
    (M.speciesPotentiae pBrut = .irascibilis ∨ M.speciesPotentiae pBrut = .concupiscibilis) ∧
    M.secundumSe pBrut ∧ ¬ M.perParticipationemRationis pBrut) ∧
  (∀ p : Potentia,
    (M.speciesPotentiae p = .irascibilis ∨ M.speciesPotentiae p = .concupiscibilis) →
    (M.secundumSe p ∧ ¬ M.perParticipationemRationis p →
      ¬ ∃ v : Habitus, M.inestIn v p ∧ M.estVirtusPred.simpliciter (.habitus v)) ∧
    (M.perParticipationemRationis p ∧ M.imperaturARatione p →
      ∃ v : Habitus, M.inestIn v p ∧
        M.estVirtusPred.simpliciter (.habitus v) ∧
        M.mediumVirtutis v = some .mediumRationis)) ∧
  (∃ (pI pC : Potentia) (vF vT : Habitus),
    M.speciesPotentiae pI = .irascibilis ∧
    M.perParticipationemRationis pI ∧ M.imperaturARatione pI ∧
    M.inestIn vF pI ∧
    M.estVirtusPred.simpliciter (.habitus vF) ∧
    M.genusMoralis vF = some .fortitudo ∧
    M.mediumVirtutis vF = some .mediumRationis ∧
    M.speciesPotentiae pC = .concupiscibilis ∧
    M.perParticipationemRationis pC ∧ M.imperaturARatione pC ∧
    M.inestIn vT pC ∧
    M.estVirtusPred.simpliciter (.habitus vT) ∧
    M.genusMoralis vT = some .temperantia ∧
    M.mediumVirtutis vT = some .mediumRationis) ∧
  disputatioVerified M "I-II.q56.a4"

def thesis_I_II_q56_a5 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ (p : Potentia) (v : Habitus),
    (M.speciesPotentiae p = .apprehensivaSensitivaInterior ∨
     M.speciesPotentiae p = .apprehensivaSensitivaExterior) →
    M.inestIn v p → ¬ M.estVirtusPred.simpliciter (.habitus v)) ∧
  (∃ (pInt pExt : Potentia) (hDisp : Habitus),
    M.speciesPotentiae pInt = .apprehensivaSensitivaInterior ∧
    M.speciesPotentiae pExt = .apprehensivaSensitivaExterior ∧
    M.imperaturARatione pInt ∧
    M.estHabitusDispositivus hDisp ∧
    M.inestIn hDisp pInt ∧
    M.estVirtusPred.secundumQuid .ministerRationis (.habitus hDisp)) ∧
  disputatioVerified M "I-II.q56.a5"

def thesis_I_II_q56_a6 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∃ (w : Potentia) (vJ vC : Habitus) (bAlt bDiv : U),
    M.speciesPotentiae w = .voluntas ∧
    M.inestIn vJ w ∧
    M.estVirtusPred.simpliciter (.habitus vJ) ∧
    M.genusMoralis vJ = some .iustitia ∧
    M.mediumVirtutis vJ = some .mediumRei ∧
    M.estBonumAlteriusVelCommune bAlt ∧
    M.estIus bAlt ∧
    M.ordinaturAdBonum vJ bAlt ∧
    M.inestIn vC w ∧
    M.estVirtusPred.simpliciter (.habitus vC) ∧
    M.genusVirtutis vC = some .theologica ∧
    M.estBonumDivinum bDiv ∧
    M.ontologia.gradus bDiv = .actusPurusDeus ∧
    M.ordinaturAdBonum vC bDiv) ∧
  disputatioVerified M "I-II.q56.a6"

def thesis_I_II_q57_a1 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ (v : Habitus) (sp : SpeciesHabitusIntellectualis),
    M.speciesIntellectualis v = some sp →
    (sp = .intellectusPrincipiorum ∨ sp = .scientia ∨ sp = .sapientia) →
      M.facultasBonaeOp v ∧
      ¬ M.bonusUsus v ∧
      M.estVirtusPred.secundumQuid .facultasBonaeOperationis (.habitus v) ∧
      ¬ M.estVirtusPred.simpliciter (.habitus v)) ∧
  disputatioVerified M "I-II.q57.a1"

def thesis_I_II_q57_a2 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  M.modusSpeculativus .intellectusPrincipiorum = some .perSeNotumQuoadSeEtQuoadNos ∧
  M.modusSpeculativus .scientia = some .perAliudUltimaInGenere ∧
  M.modusSpeculativus .sapientia = some .perAliudUltimaSimpliciter ∧
  M.modusSpeculativus .ars = none ∧
  M.modusSpeculativus .prudentia = none ∧
  (∀ v : Habitus,
    (M.speciesIntellectualis v = some .intellectusPrincipiorum ∨
     M.speciesIntellectualis v = some .scientia ∨
     M.speciesIntellectualis v = some .sapientia) →
      (M.speciesIntellectualis v = some .intellectusPrincipiorum ↔
        (M.estPerSeNotum v).quoadSe ∧ (M.estPerSeNotum v).quoadNos) ∧
      (M.speciesIntellectualis v = some .scientia ↔
        M.estCognitaPerAliud v ∧ M.estVeritasUltimaInGenere v ∧ ¬ M.estVeritasUltimaOmnium v) ∧
      (M.speciesIntellectualis v = some .sapientia ↔
        M.estCognitaPerAliud v ∧ M.estVeritasUltimaOmnium v)) ∧
  (∃ vI vSc vSa : Habitus,
    vI ≠ vSc ∧ vSc ≠ vSa ∧ vI ≠ vSa ∧
    M.speciesIntellectualis vI = some .intellectusPrincipiorum ∧
    M.speciesIntellectualis vSc = some .scientia ∧
    M.speciesIntellectualis vSa = some .sapientia) ∧
  disputatioVerified M "I-II.q57.a2"

def thesis_I_II_q57_a3 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∃ vA : Habitus, M.speciesIntellectualis vA = some .ars) ∧
  (∀ vA : Habitus, M.speciesIntellectualis vA = some .ars →
    M.ordoOperationis vA = some .factibileTransiens ∧
    M.facultasBonaeOp vA ∧
    ¬ M.bonusUsus vA ∧
    ¬ M.requiritRectitudinemAppetitus vA ∧
    M.estVirtusPred.secundumQuid .facultasBonaeOperationis (.habitus vA) ∧
    ¬ M.estVirtusPred.simpliciter (.habitus vA)) ∧
  disputatioVerified M "I-II.q57.a3"

def thesis_I_II_q57_a4 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∃ vP vA : Habitus,
    M.speciesIntellectualis vP = some .prudentia ∧
    M.speciesIntellectualis vA = some .ars) ∧
  (∀ vP vA : Habitus,
    M.speciesIntellectualis vP = some .prudentia →
    M.speciesIntellectualis vA = some .ars →
      M.ordoOperationis vP = some .agibileImmanens ∧
      M.ordoOperationis vA = some .factibileTransiens ∧
      M.requiritRectitudinemAppetitus vP ∧
      ¬ M.requiritRectitudinemAppetitus vA ∧
      M.bonusUsus vP ∧
      M.estVirtusPred.simpliciter (.habitus vP) ∧
      ¬ M.estVirtusPred.simpliciter (.habitus vA) ∧
      ¬ M.eiusdemSpeciei vP vA) ∧
  disputatioVerified M "I-II.q57.a4"

def thesis_I_II_q57_a5 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∃ a : U, M.estAgensRationalis a ∧ M.statusViaeAgentis a = some .inVia ∧ M.beneVivere a) ∧
  (∀ a : U, M.estAgensRationalis a → M.statusViaeAgentis a = some .inVia →
    M.modalis.necessariumExSuppositione
      (M.beneVivere a →
        M.estElectioRecta a ∧ M.habetVirtutemIntellectualem a .prudentia) ∧
    ¬ M.modalis.necessariumAbsolute (M.beneVivere a) ∧
    (M.beneVivere a →
      M.estElectioRecta a ∧ M.habetVirtutemIntellectualem a .prudentia)) ∧
  disputatioVerified M "I-II.q57.a5"

def thesis_I_II_q57_a6 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∃ vP vEu vSy vGn : Habitus,
    vEu ≠ vSy ∧ vSy ≠ vGn ∧ vEu ≠ vGn ∧
    vP ≠ vEu ∧ vP ≠ vSy ∧ vP ≠ vGn ∧
    M.speciesIntellectualis vP = some .prudentia ∧
    M.ordinaturAdActumPrudentiae vP .imperium ∧
    M.parsPrudentiae vEu = some .eubulia ∧
    M.ordinaturAdActumPrudentiae vEu .consilium ∧
    ¬ M.ordinaturAdActumPrudentiae vEu .imperium ∧
    M.parsPrudentiae vSy = some .synesis ∧
    M.ordinaturAdActumPrudentiae vSy .iudiciumSecundumLegesCommunes ∧
    ¬ M.ordinaturAdActumPrudentiae vSy .imperium ∧
    M.parsPrudentiae vGn = some .gnome ∧
    M.ordinaturAdActumPrudentiae vGn .iudiciumSecundumAltioraPrincipia ∧
    ¬ M.ordinaturAdActumPrudentiae vGn .imperium) ∧
  disputatioVerified M "I-II.q57.a6"

def thesis_I_II_q58_a1 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ v : Habitus, M.genusVirtutis v = some .moralis →
    M.exInclinationeMoris v ∧
    ∃ p : Potentia, M.inestIn v p ∧
      (M.speciesPotentiae p = .voluntas ∨
       M.speciesPotentiae p = .irascibilis ∨
       M.speciesPotentiae p = .concupiscibilis)) ∧
  (∃ (vI : Habitus) (pI : Potentia),
    M.genusVirtutis vI = some .intellectualis ∧
    M.inestIn vI pI ∧
    (M.speciesPotentiae pI = .intellectusSpeculativus ∨
     M.speciesPotentiae pI = .intellectusPracticus)) ∧
  disputatioVerified M "I-II.q58.a1"

def thesis_I_II_q58_a2 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ p : Potentia,
    (M.speciesPotentiae p = .irascibilis ∨ M.speciesPotentiae p = .concupiscibilis) →
    M.perParticipationemRationis p →
      M.ordoImperii p = some .politicusEtRegalis ∧
      M.ordoImperii p ≠ some .despoticus) ∧
  (∀ (vM vI : Habitus) (pM pI : Potentia),
    M.genusVirtutis vM = some .moralis →
    M.genusVirtutis vI = some .intellectualis →
    M.inestIn vM pM →
    M.inestIn vI pI →
      M.modusParticipandi pI = .essentialiter ∧
      M.modusParticipandi pM = .perParticipationem ∧
      ¬ M.eiusdemSpeciei vM vI ∧
      ¬ M.distinctioHabituum.idemRe vM vI ∧
      M.distinctioHabituum.differensRatione vM vI ∧
      ¬ M.errorSocraticus vM) ∧
  disputatioVerified M "I-II.q58.a2"

def thesis_I_II_q58_a3 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ v : Habitus, M.origoVirtutis v = some .acquisitaPerActus →
    M.genusVirtutis v = some .intellectualis ∨ M.genusVirtutis v = some .moralis) ∧
  (∀ v : Habitus, M.genusVirtutis v = some .theologica →
    M.origoVirtutis v = some .infusaADeo ∧
    M.genusVirtutis v ≠ some .intellectualis ∧
    M.genusVirtutis v ≠ some .moralis) ∧
  disputatioVerified M "I-II.q58.a3"

def thesis_I_II_q58_a4 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∀ a : U, M.estAgensRationalis a →
    (M.estElectioRecta a ↔ M.habetIntentioFinisRecta a ∧ M.habetRectaRatioMediorum a)) ∧
  (∀ a : U, M.estAgensRationalis a → M.habetVirtutemMoralem a →
    M.estElectioRecta a ∧
    M.habetIntentioFinisRecta a ∧
    M.habetRectaRatioMediorum a ∧
    M.habetVirtutemIntellectualem a .prudentia ∧
    M.habetVirtutemIntellectualem a .intellectusPrincipiorum) ∧
  (∃ a : U,
    M.estAgensRationalis a ∧
    M.habetVirtutemMoralem a ∧
    ¬ M.habetVirtutemIntellectualem a .sapientia ∧
    ¬ M.habetVirtutemIntellectualem a .scientia ∧
    ¬ M.habetVirtutemIntellectualem a .ars) ∧
  disputatioVerified M "I-II.q58.a4"

def thesis_I_II_q58_a5 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∃ aSa : U, M.estAgensRationalis aSa ∧
    ¬ M.habetVirtutemMoralem aSa ∧ M.habetVirtutemIntellectualem aSa .sapientia) ∧
  (∃ aSc : U, M.estAgensRationalis aSc ∧
    ¬ M.habetVirtutemMoralem aSc ∧ M.habetVirtutemIntellectualem aSc .scientia) ∧
  (∃ aIn : U, M.estAgensRationalis aIn ∧
    ¬ M.habetVirtutemMoralem aIn ∧ M.habetVirtutemIntellectualem aIn .intellectusPrincipiorum) ∧
  (∃ aAr : U, M.estAgensRationalis aAr ∧
    ¬ M.habetVirtutemMoralem aAr ∧ M.habetVirtutemIntellectualem aAr .ars) ∧
  (∀ a : U, M.estAgensRationalis a →
    M.habetVirtutemIntellectualem a .prudentia →
      M.habetAppetitumRectificatum a ∧
      ¬ M.corruptioAestimationisFinis a ∧
      M.habetVirtutemMoralem a) ∧
  disputatioVerified M "I-II.q58.a5"

/-! ### Modular Restrictive `RespondeoBody` Components -/

def RespondeoQ54 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  thesis_I_II_q54_a1 M ∧ thesis_I_II_q54_a2 M ∧ thesis_I_II_q54_a3 M ∧ thesis_I_II_q54_a4 M

def RespondeoQ55 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  thesis_I_II_q55_a1 M ∧ thesis_I_II_q55_a2 M ∧ thesis_I_II_q55_a3 M ∧ thesis_I_II_q55_a4 M

def RespondeoQ56 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  thesis_I_II_q56_a1 M ∧ thesis_I_II_q56_a2 M ∧ thesis_I_II_q56_a3 M ∧
  thesis_I_II_q56_a4 M ∧ thesis_I_II_q56_a5 M ∧ thesis_I_II_q56_a6 M

def RespondeoQ57 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  thesis_I_II_q57_a1 M ∧ thesis_I_II_q57_a2 M ∧ thesis_I_II_q57_a3 M ∧
  thesis_I_II_q57_a4 M ∧ thesis_I_II_q57_a5 M ∧ thesis_I_II_q57_a6 M

def RespondeoQ58 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  thesis_I_II_q58_a1 M ∧ thesis_I_II_q58_a2 M ∧ thesis_I_II_q58_a3 M ∧
  thesis_I_II_q58_a4 M ∧ thesis_I_II_q58_a5 M

def ImplicitPremisesHold {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  M.ip.ip_0541_quality_ontology_object_spec_and_habit_simplicity ∧
  M.ip.ip_0542_perfection_teleology_and_four_cause_virtue_definition ∧
  M.ip.ip_0543_faculty_mediation_non_equal_inherence_and_participation ∧
  M.ip.ip_0544_facultas_usus_agibile_factibile_and_prudential_parts ∧
  M.ip.ip_0545_politic_rule_anti_socratism_and_virtue_interdependence

/-- External Spine Contract: restrictive `RespondeoBody` conjoining all 25 typed article theses
(each carrying its negatively-guarded Disputatio verification) and `IP-0541`..`IP-0545`. -/
def RespondeoBody {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  RespondeoQ54 M ∧
  RespondeoQ55 M ∧
  RespondeoQ56 M ∧
  RespondeoQ57 M ∧
  RespondeoQ58 M ∧
  ImplicitPremisesHold M

/-! ### The 25 Adjudicated Article Theorems (`ST I-II, qq. 54-58`) -/

/--
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "PotentiaPassiva", "AccidensInhaerens", "AptitudoAdSubiectum", "Natura"]
@english_summary "Many distinct habits can reside in one indeterminate passive power extending to diverse formal object ratios (r1 != r2 -> not eiusdemSpeciei h1 h2); as accidental qualities they retain aptitude and actual inherence, with elementaQuattuorLocusNat isolated purely in IP-PHYS-0541."
-/
theorem thm_I_II_q54_a1 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q54_a1 M ∧
    (∀ h : Habitus,
      M.ontologia.aptitudoAdSubiectum (M.ensHabitus h) ∧
      M.ontologia.inhaerentiaActualis (M.ensHabitus h)) := by
  have hT := hB.1.1
  have hIp1 := hB.2.2.2.2.2.1
  exact ⟨hT, fun h => (M.ip.bridge_ip_0541_quality_and_simplicity hIp1).1 M.ontologia (M.ensHabitus h) (hT.1 h).1⟩

/--
@provenance st_id="I-II.q54.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Obiectum", "Ratio", "Natura", "PerSe", "Conveniens"]
@english_summary "Habits are specifically distinguished per se by active principle, conformity to nature, and formal object ratio, with operative habits able to share a single material object while differing in species."
-/
theorem thm_I_II_q54_a2 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q54_a2 M ∧ CausalitasModus.perSe ≠ CausalitasModus.perAccidens :=
  ⟨hB.1.2.1, (M.ip.bridge_ip_0543_subject_and_medium hB.2.2.2.2.2.2.2.1).2.1⟩

/--
@provenance st_id="I-II.q54.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Bonum", "Malum", "Conveniens", "Natura", "Virtus", "Vitium"]
@english_summary "Habits are specifically divided into good and bad according to conformity or repugnance to the agent's nature, yielding distinct habit species."
-/
theorem thm_I_II_q54_a3 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q54_a3 M :=
  hB.1.2.2.1

/--
@provenance st_id="I-II.q54.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Simpliciter", "SecundumQuid", "QualitasSimplex", "Ratio"]
@english_summary "An operative habit is a simple quality uncompounded of many habits simpliciter, exhibiting multiplicity only secundum quid insofar as it extends to diverse objects under one formal ratio."
-/
theorem thm_I_II_q54_a4 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q54_a4 M ∧
    (∃ h : Habitus,
      ¬ M.compositusExHabitibus.simpliciter h ∧
      M.compositusExHabitibus.secundumQuid .ordinatioAdPluraObiecta h) := by
  have hT := hB.1.2.2.2
  rcases hT.2.1 with ⟨h, _, _, _, _, _, _, _, _, hNS, hSec⟩
  have hDist := (M.ip.bridge_ip_0541_quality_and_simplicity hB.2.2.2.2.2.1).2
    M.compositusExHabitibus h .ordinatioAdPluraObiecta hNS hSec
  exact ⟨hT, ⟨h, hDist⟩⟩

/--
@provenance st_id="I-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "PotentiaPassiva", "Simpliciter", "SecundumQuid"]
@english_summary "Human virtue simpliciter is a habit perfecting indeterminate rational powers (excluded from powers determinataAdUnum), while powers and acts are called virtue only secundum quid."
-/
theorem thm_I_II_q55_a1 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q55_a1 M :=
  hB.2.1.1

/--
@provenance st_id="I-II.q55.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Esse", "ActusHumanus", "SecundumQuid", "Simpliciter"]
@english_summary "Human virtue simpliciter is an operative habit ordered to deliberate operation (actusHumanus); entitative habits ordered to esse are never virtue simpliciter, but only secundum quid when conveniensNaturae."
-/
theorem thm_I_II_q55_a2 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q55_a2 M ∧ GenusActus.actusHumanus ≠ GenusActus.actusHominis :=
  ⟨hB.2.1.2.1, (M.ip.bridge_ip_0542_perfection_and_definition hB.2.2.2.2.2.2.1).1⟩

/--
@provenance st_id="I-II.q55.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Bonum", "Malum", "Natura", "Conveniens"]
@english_summary "Human virtue simpliciter is essentially a good operative habit ordered to good use; habits ordered to evil are vices and exclude virtue."
-/
theorem thm_I_II_q55_a3 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q55_a3 M :=
  hB.2.1.2.2.1

/--
@provenance st_id="I-II.q55.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Simpliciter", "SecundumQuid", "AccidensInhaerens"]
@english_summary "The Augustinian-Lombard 4-cause definition applies simpliciter to infused virtue (including efficiensDeusSineNobis) and secundum quid (omitting sine nobis) to acquired natural virtue."
-/
theorem thm_I_II_q55_a4 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q55_a4 M ∧
    (∀ v : Habitus, M.ontologia.gradus (M.ensHabitus v) ≠ .actusPurusDeus) := by
  have hT := hB.2.1.2.2.2
  exact ⟨hT, fun v =>
    ((M.ip.bridge_ip_0542_perfection_and_definition hB.2.2.2.2.2.2.1).2.1
      M.ontologia (M.ensHabitus v) (hB.1.1.1 v).1).2⟩

/--
@provenance st_id="I-II.q56.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PotentiaPassiva", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "The immediate subject of human virtue per se is a power of the soul, while the essence of the soul serves as its radical subject only secundum quid via powers."
-/
theorem thm_I_II_q56_a1 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q56_a1 M :=
  hB.2.2.1.1

/--
@provenance st_id="I-II.q56.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PotentiaPassiva", "Ratio", "SecundumSe", "SecundumQuid"]
@english_summary "One virtue cannot reside ex aequo in several distinct powers, but belongs principally to one power and extends secundum quid by order and participation to another."
-/
theorem thm_I_II_q56_a2 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q56_a2 M :=
  hB.2.2.1.2.1

/--
@provenance st_id="I-II.q56.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "The intellect is a subject of virtue secundum quid when conferring mere facultas without bonusUsus, and simpliciter in prudence when paired with rectified appetite."
-/
theorem thm_I_II_q56_a3 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q56_a3 M :=
  hB.2.2.1.2.2.1

/--
@provenance st_id="I-II.q56.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Imperium", "Ratio", "SecundumSe", "MediumRationis"]
@english_summary "Considered secundum se apart from reason, sensitive appetite excludes human virtue; participating in reason, irascible and concupiscible powers house fortitude and temperance under mediumRationis."
-/
theorem thm_I_II_q56_a4 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q56_a4 M ∧ MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis :=
  ⟨hB.2.2.1.2.2.2.1, (M.ip.bridge_ip_0543_subject_and_medium hB.2.2.2.2.2.2.2.1).1⟩

/--
@provenance st_id="I-II.q56.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Ratio", "Simpliciter", "SecundumQuid", "Imperium"]
@english_summary "Sensitive apprehensive powers are never subjects of virtue simpliciter; interior sensitive apprehension holds dispositive habits secundum quid as minister of reason. Non-bijective Disputatio: 3 OBJ, 1 SC, 2 RES, DirectResp OBJ_2."
-/
theorem thm_I_II_q56_a5 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q56_a5 M ∧
    (M.disputatio ⟨"I-II.q56.a5"⟩).numObj = 3 ∧
    (M.disputatio ⟨"I-II.q56.a5"⟩).numRes = 2 ∧
    isDirectRespondeo (M.disputatio ⟨"I-II.q56.a5"⟩) 2 ∧
    nonBijectiveTopology (M.disputatio ⟨"I-II.q56.a5"⟩) := by
  have hT := hB.2.2.1.2.2.2.2.1
  have hD := hT.2.2.1
  have hNB := disputatio_I_II_q56_a5_non_bijective
  refine ⟨hT, ?_, ?_, ?_, ?_⟩
  · rw [hD]; exact hNB.1
  · rw [hD]; exact hNB.2.2.1
  · rw [hD]; exact hNB.2.2.2.1
  · rw [hD]; exact hNB.2.2.2.2

/--
@provenance st_id="I-II.q56.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Iustitia", "Ius", "MediumRei", "Intentio", "Conveniens"]
@english_summary "The will is the subject of virtues ordering man to goods exceeding individual self-proportion: justice (with mediumRei, ordered to ius / common good) and charity (ordered to the divine good)."
-/
theorem thm_I_II_q56_a6 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q56_a6 M ∧ MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis :=
  ⟨hB.2.2.1.2.2.2.2.2, (M.ip.bridge_ip_0543_subject_and_medium hB.2.2.2.2.2.2.2.1).1⟩

/--
@provenance st_id="I-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Speculative intellectual habits are virtues secundum quid conferring facultas for contemplating truth, not simpliciter because they do not guarantee right use."
-/
theorem thm_I_II_q57_a1 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q57_a1 M :=
  hB.2.2.2.1.1

/--
@provenance st_id="I-II.q57.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PerSeNotum", "QuoadNos", "Ratio", "Habitus"]
@english_summary "Precisely three speculative intellectual virtues exist—intellectus (PerSeNotumStatus quoadSe /\\ quoadNos), scientia (ultimate in a genus), and sapientia (ultimate simpliciter)—excluding art and prudence. Non-bijective Disputatio: RES_1 -> OBJ_1, OBJ_2, OBJ_3."
-/
theorem thm_I_II_q57_a2 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q57_a2 M ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    isJointTripleReply (M.disputatio ⟨"I-II.q57.a2"⟩) 1 1 2 3 ∧
    nonBijectiveTopology (M.disputatio ⟨"I-II.q57.a2"⟩) := by
  have hT := hB.2.2.2.1.2.1
  have hD := hT.2.2.2.2.2.2.2.1
  have hIp4 := (M.ip.bridge_ip_0544_intellect_and_modality hB.2.2.2.2.2.2.2.2.1).1
  have hNB := disputatio_I_II_q57_a2_non_bijective
  refine ⟨hT, hIp4, ?_, ?_⟩
  · rw [hD]; exact hNB.2.2.2.1
  · rw [hD]; exact hNB.2.2.2.2

/--
@provenance st_id="I-II.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Art (factibileTransiens) is a virtue secundum quid conferring workmanship capacity without requiring rectified appetite or guaranteeing right moral use."
-/
theorem thm_I_II_q57_a3 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q57_a3 M :=
  hB.2.2.2.1.2.2.1

/--
@provenance st_id="I-II.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Intentio", "Simpliciter", "SecundumQuid"]
@english_summary "Prudence (agibileImmanens, requiring rectitude of appetite and virtue simpliciter) is specifically distinct (not eiusdemSpeciei) from art (factibileTransiens)."
-/
theorem thm_I_II_q57_a4 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q57_a4 M :=
  hB.2.2.2.1.2.2.2.1

/--
@provenance st_id="I-II.q57.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Electio", "Intentio", "Ratio", "Conveniens"]
@english_summary "Prudence is suppositionally necessary (necessariumExSuppositione, not absolute necessity) for beneVivere in via because right action requires right choice (electio)."
-/
theorem thm_I_II_q57_a5 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q57_a5 M ∧
    (∃ a : U, M.modalis.possibile
      (M.beneVivere a → M.estElectioRecta a ∧ M.habetVirtutemIntellectualem a .prudentia)) := by
  have hT := hB.2.2.2.1.2.2.2.2.1
  rcases hT.1 with ⟨a, ha, hVia, _⟩
  have hSupp := (hT.2.1 a ha hVia).1
  have hPoss := (M.ip.bridge_ip_0544_intellect_and_modality hB.2.2.2.2.2.2.2.2.1).2.2.1 M.modalis _ hSupp
  exact ⟨hT, ⟨a, hPoss⟩⟩

/--
@provenance st_id="I-II.q57.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Consilium", "Imperium", "Ratio"]
@english_summary "Eubulia (consilium), synesis (common-rule judgment), and gnome (higher-principle judgment) are distinct virtues annexed to prudence and subordinate to prudence's principal act of imperium."
-/
theorem thm_I_II_q57_a6 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q57_a6 M :=
  hB.2.2.2.1.2.2.2.2.2

/--
@provenance st_id="I-II.q58.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Natura", "Ratio"]
@english_summary "Not every virtue is moral: moral virtue derives from mos in appetitive powers, whereas intellectual virtues reside in intellective powers."
-/
theorem thm_I_II_q58_a1 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q58_a1 M :=
  hB.2.2.2.2.1.1

/--
@provenance st_id="I-II.q58.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Imperium", "Simpliciter", "SecundumSe"]
@english_summary "Moral virtue differs really (not idemRe) and specifically from intellectual virtue because reason governs sensitive appetite by politic-and-royal (non-despotic) rule and powers participate in reason essentialiter vs. perParticipationem, refuting errorSocraticus. Non-bijective Disputatio: 4 OBJ, 1 SC, 3 RES, DirectResp OBJ_3."
-/
theorem thm_I_II_q58_a2 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q58_a2 M ∧
    (M.disputatio ⟨"I-II.q58.a2"⟩).numObj = 4 ∧
    (M.disputatio ⟨"I-II.q58.a2"⟩).numRes = 3 ∧
    isDirectRespondeo (M.disputatio ⟨"I-II.q58.a2"⟩) 3 ∧
    nonBijectiveTopology (M.disputatio ⟨"I-II.q58.a2"⟩) := by
  have hT := hB.2.2.2.2.1.2.1
  have hD := hT.2.2.1
  have hNB := disputatio_I_II_q58_a2_non_bijective
  refine ⟨hT, ?_, ?_, ?_, ?_⟩
  · rw [hD]; exact hNB.1
  · rw [hD]; exact hNB.2.2.1
  · rw [hD]; exact hNB.2.2.2.1
  · rw [hD]; exact hNB.2.2.2.2

/--
@provenance st_id="I-II.q58.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Natura", "Simpliciter"]
@english_summary "Acquired human virtue is exhaustively divided into intellectual and moral virtue, distinct from supernatural infused theological virtues."
-/
theorem thm_I_II_q58_a3 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q58_a3 M :=
  hB.2.2.2.2.1.2.2.1

/--
@provenance st_id="I-II.q58.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Electio", "Intentio", "Consilium", "Imperium", "Ratio"]
@english_summary "Moral virtue can exist without wisdom, science, and art, but requires prudence and intellectus because right choice (estElectioRecta) decomposes into rectified end-intention and right means-reason. Non-bijective Disputatio: RES_2 -> OBJ_1, OBJ_2, OBJ_3."
-/
theorem thm_I_II_q58_a4 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q58_a4 M ∧
    isJointTripleReply (M.disputatio ⟨"I-II.q58.a4"⟩) 2 1 2 3 ∧
    nonBijectiveTopology (M.disputatio ⟨"I-II.q58.a4"⟩) := by
  have hT := hB.2.2.2.2.1.2.2.2.1
  have hD := hT.2.2.2.1
  have hNB := disputatio_I_II_q58_a4_non_bijective
  refine ⟨hT, ?_, ?_⟩
  · rw [hD]; exact hNB.2.2.2.1
  · rw [hD]; exact hNB.2.2.2.2

/--
@provenance st_id="I-II.q58.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Intentio", "Electio", "Ratio"]
@english_summary "Wisdom, science, understanding, and art each admit independent rational-agent witnesses lacking moral virtue, whereas prudence entails rectified appetite, non-corruption of the estimate of the end, and moral virtue (establishing biconditional inseparability)."
-/
theorem thm_I_II_q58_a5 {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q58_a5 M ∧
    (∀ a : U, M.estAgensRationalis a →
      (M.habetVirtutemMoralem a ↔ M.habetVirtutemIntellectualem a .prudentia)) := by
  have hT5 := hB.2.2.2.2.1.2.2.2.2
  have hT4 := hB.2.2.2.2.1.2.2.2.1
  have hIffRule := (M.ip.bridge_ip_0545_anti_socratism_and_interdependence hB.2.2.2.2.2.2.2.2.2).2.2
  refine ⟨hT5, ?_⟩
  intro a ha
  exact hIffRule _ _
    (fun hM => (hT4.2.1 a ha hM).2.2.2.1)
    (fun hP => (hT5.2.2.2.2.1 a ha hP).2.2)

/-! ### Physics-Invariance Certificate (`IP-PHYS-0541` Clean Isolation) -/

/-- Certifies that all core habit-and-virtue theses under `RespondeoBody M` remain intact while
`IP-PHYS-0541` (`elementaQuattuorLocusNat`) fails under `ModernDetachedCosmology`. -/
theorem respondeo_independent_of_phys_cosmology {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) (hB : RespondeoBody M) :
    thesis_I_II_q54_a1 M ∧
    thesis_I_II_q58_a5 M ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus.ip_phys_0541_elemental_bodily_disposition_analogy
      ModernDetachedCosmology detachedPhysIP :=
  ⟨hB.1.1, hB.2.2.2.2.1.2.2.2.2, ip_phys_0541_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus
