/-!
@provenance st_id="I-II.q90.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "ActusHumanus", "ActusHominis", "Habitus", "Virtus", "Synderesis", "Lex", "LexAeterna", "LexNaturalis", "LexHumana", "LexDivina", "BonumCommune", "OrdinatioRationis", "Promulgatio", "Ius", "IpsaResIusta", "Iustitia", "MediumRei"]
@english_summary "Action, Law, Right (Ius), and Justice kernel structures formalizing ST I-II qq. 90-91, 94 and ST II-II qq. 57-58."
-/
namespace FormalSumma.Kernel

/-- Moral act distinction: deliberate (`actusHumanus`) vs. non-deliberate (`actusHominis`). -/
inductive GenusActus where
  | actusHumanus
  | actusHominis
  deriving DecidableEq, Repr

/-- Derivation mode of `LexHumana` from `LexNaturalis` (`ST I-II, q. 95, a. 2`). -/
inductive DerivatioLegis where
  | conclusioExPrincipiis
  | determinatio
  deriving DecidableEq, Repr

/-- Condition of a rational creature (`StatusViae`). -/
inductive StatusViae where
  | inVia
  | comprehensorBeatus
  | damnatus
  | animaSeparataBeata
  deriving DecidableEq, Repr

/-- Essence of law (`ST I-II, q. 90, a. 4`): ordinance of reason, for the common good, by rightful authority, promulgated. -/
structure Lex (Actus : Type) where
  estOrdinatioRationis : Prop
  adBonumCommune       : Prop
  aCuraCommunitatis    : Prop
  promulgatio          : Prop
  praecipit            : Actus → Prop

/-- A genuine law satisfies all four essential conditions of `ST I-II, q. 90, a. 4`. -/
def estLexVera {Actus : Type} (l : Lex Actus) : Prop :=
  l.estOrdinatioRationis ∧ l.adBonumCommune ∧ l.aCuraCommunitatis ∧ l.promulgatio

/-- Taxonomy of right (`Ius`) vs. law (`Lex`): `Ius` is `ipsa res iusta` (`ST II-II, q. 57, a. 1-4`). -/
inductive SpeciesIuris where
  | iusNaturale
  | iusPositivum
  | iusGentium
  | iusPaternum
  | iusDominativum
  deriving DecidableEq, Repr

/-- Mean of virtue: objective real mean (`mediumRei`) for justice vs. rational mean (`mediumRationis`). -/
inductive MediumVirtutis where
  | mediumRei
  | mediumRationis
  deriving DecidableEq, Repr

/-- Distinction between `Ius` (*ipsa res iusta*) and `Lex` (*ratio iuris*). -/
structure RelatioIurisEtLegis (Res LexT : Type) where
  ipsaResIusta : Res → Prop
  ratioIuris   : LexT → Res → Prop
  species      : Res → SpeciesIuris
  estAlteritas : Res → Prop

end FormalSumma.Kernel
