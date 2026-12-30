/-!
@provenance st_id="I.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Essentia", "Quidditas", "Natura", "Suppositum", "Ratio", "SacraDoctrina", "Subalternatio"]
@english_summary "Concept-locked pure-Latin kernel aliases and provenance tag types mirroring data/lexicon/thomistic_lexicon.json."
-/
namespace FormalSumma.Kernel

/-- Structural identifier for a Summa Theologiae article (`Part.qQ.aA`). -/
structure ArticulusId where
  stId : String
  deriving DecidableEq, Repr

/-- Register classification tag matching `schemas/summa_corpus.schema.json`. -/
inductive RegestumLogicum where
  | S1_METAPHYSICS
  | S2_TRINITARIAN
  | S3_ACTION_LAW_VIRTUE
  | S4_SACRAMENTAL
  | S5_EXEGETICAL_HISTORICAL
  deriving DecidableEq, Repr

/-- Canonical notion (`ratio`) token distinguishing conceptual senses that English often collapses. -/
structure Ratio where
  nomen : String
  deriving DecidableEq, Repr

/-- Concept-locked wrapper for essence (`essentia`) vs. act of being (`esse`) vs. quiddity (`quidditas`). -/
structure Essentia (α : Type) where
  forma : α
  deriving DecidableEq, Repr

/-- Act of being (`esse`) distinct from essence in creatures and identical with essence in `ActusPurus`. -/
structure Esse (α : Type) where
  actus : α
  deriving DecidableEq, Repr

/-- Quiddity (`quidditas`) — essence as signified by definition. -/
structure Quidditas (α : Type) where
  definitio : α
  deriving DecidableEq, Repr

/-- Nature (`natura`) — essence as intrinsic principle of operation. -/
structure Natura (α : Type) where
  principium : α
  deriving DecidableEq, Repr

/-- Subsisting individual subject (`suppositum`) of a complete nature. -/
structure Suppositum (α : Type) where
  subiectum : α
  deriving DecidableEq, Repr

/-- Sacred doctrine (`sacra doctrina`) receiving first principles by divine revelation (`subalternatio`). -/
structure SacraDoctrina (Scientia : Type) where
  scientiaSuperna    : Scientia
  scientiaSubalterna : Scientia
  revelatioDivina    : Scientia → Prop
  subalternatio      : Prop

end FormalSumma.Kernel
