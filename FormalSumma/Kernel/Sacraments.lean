import FormalSumma.Kernel.Metaphysics

/-!
@provenance st_id="III.q75.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CausaPrincipalis", "CausaInstrumentalis", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis", "Transsubstantiatio", "SpeciesSacramentalis", "SineSubiecto", "DimensioQuantitativa", "CorpusChristiVerum", "Concomitantia"]
@english_summary "Sacramental causality, tripartite signification, indelible character, transubstantiation, and dimensive-quantity support of Eucharistic accidents."
-/
namespace FormalSumma.Kernel

/-- Orders degree for the indelible sacramental character ledger. -/
inductive OrdoSacramentalis where
  | diaconus
  | presbyter
  | episcopus
  deriving DecidableEq, Repr

/-- Tripartite sacramental structure (`ST III, q. 66, a. 1`). -/
structure TriplexSacramentum (Signum ResMedia Gratia : Type) where
  sacramentumTantum : Signum
  resEtSacramentum  : ResMedia
  resTantum         : Gratia

/-- Causal role in sacramental efficacy (`ST III, q. 62, a. 1`). -/
inductive ModusCausalitatisSacramentalis where
  | causaPrincipalis
  | causaInstrumentalis
  deriving DecidableEq, Repr

/-- Substantive state transition modeling `Transsubstantiatio` (`ST III, q. 75, a. 4`). -/
structure StatusConsecrationis (Substantia : Type) where
  substantiaPanisAnte       : Prop
  substantiaPanisPost       : Prop
  corpusChristiVerumPost    : Prop
  annihilatioPanis          : Prop
  accidentiaPanisRemanent   : Prop
  dimensioQuantitativaSust  : Prop
  estConversioTotalis       : Prop

/-- Transubstantiation converts the whole substance without annihilation and leaves accidents sustained in dimensive quantity. -/
def estTranssubstantiatioVera {S : Type} (s : StatusConsecrationis S) : Prop :=
  s.substantiaPanisAnte ∧
  ¬ s.substantiaPanisPost ∧
  s.corpusChristiVerumPost ∧
  ¬ s.annihilatioPanis ∧
  s.accidentiaPanisRemanent ∧
  s.dimensioQuantitativaSust ∧
  s.estConversioTotalis

end FormalSumma.Kernel
