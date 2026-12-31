/-!
@provenance st_id="I.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "SacraDoctrina"]
@english_summary "Core algebraic types representing Summa Theologiae structural metadata and many-to-many Disputatio topology."
-/
namespace FormalSumma.Structure

inductive SummaPart where
  | I | I_II | II_II | III | Suppl
  deriving DecidableEq, Repr, BEq

inductive AuthorshipLayer where
  | AUTHENTIC_ST
  | SUPPLEMENTUM_SENT_IV
  deriving DecidableEq, Repr, BEq

inductive SummaRegister where
  | S1_METAPHYSICS
  | S2_TRINITARIAN
  | S3_ACTION_LAW_VIRTUE
  | S4_SACRAMENTAL
  | S5_EXEGETICAL_HISTORICAL
  deriving DecidableEq, Repr, BEq

inductive DisputatioDisposition where
  | REFUTED_PREMISE
  | DISTINGUISHED_SECUNDUM_QUID
  | CONCEDED_SECUNDUM_QUID
  | QUALIFIED_SED_CONTRA
  deriving DecidableEq, Repr, BEq

inductive DisputatioTarget where
  | obj (idx : Nat)
  | sc  (idx : Nat)
  deriving DecidableEq, Repr, BEq

structure ResolutionSpec where
  targets     : List DisputatioTarget
  disposition : DisputatioDisposition
  deriving DecidableEq, Repr

structure ArticleRecord where
  stId                    : String
  part                    : SummaPart
  question                : Nat
  article                 : Nat
  authorship              : AuthorshipLayer
  register                : SummaRegister
  numObjections           : Nat
  numSedContra            : Nat
  resolutions             : List ResolutionSpec
  directRespondeoTargets  : List DisputatioTarget
  isNonBijective          : Bool
  requiresPhysCosmology   : Bool
  deriving DecidableEq, Repr

def natRange1 (n : Nat) : List Nat :=
  (List.range n).map (· + 1)

/-- Number of standalone resolution nodes (`RES_1`..`RES_k`) recorded for an article. -/
def numResponses (a : ArticleRecord) : Nat :=
  a.resolutions.length

/-- Decidable check that every resolution target (`OBJ_i` or `SC_j`) falls within `1..numObjections` or `1..numSedContra`. -/
def allTargetsInBounds (a : ArticleRecord) : Bool :=
  let okTarget : DisputatioTarget → Bool
    | .obj idx => decide (1 ≤ idx ∧ idx ≤ a.numObjections)
    | .sc idx  => decide (1 ≤ idx ∧ idx ≤ a.numSedContra)
  a.resolutions.all (fun r => r.targets.all okTarget) &&
  a.directRespondeoTargets.all okTarget

/-- Decidable check that every OBJ_1..OBJ_k is covered by either a ResolutionSpec target or direct Respondeo resolution. -/
def allObjectionsCovered (a : ArticleRecord) : Bool :=
  let coveredFromRes := a.resolutions.foldl (fun acc r => acc ++ r.targets) []
  let covered := coveredFromRes ++ a.directRespondeoTargets
  (natRange1 a.numObjections).all (fun idx => covered.contains (DisputatioTarget.obj idx))

end FormalSumma.Structure
