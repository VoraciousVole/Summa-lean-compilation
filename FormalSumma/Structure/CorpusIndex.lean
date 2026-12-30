import FormalSumma.Structure.Types
import FormalSumma.Structure.PrimaPars
import FormalSumma.Structure.PrimaSecundae
import FormalSumma.Structure.SecundaSecundae
import FormalSumma.Structure.TertiaPars
import FormalSumma.Structure.Supplementum

/-!
@provenance st_id="I.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Ens"]
@english_summary "Corpus-wide structural counts and authorship-layer separation theorems across all 3,125 Summa articles (2,669 Authentic ST + 456 Supplementum)."
-/
namespace FormalSumma.Structure.CorpusIndex

open FormalSumma.Structure

def authenticCount : Nat :=
  PrimaPars.articleCount + PrimaSecundae.articleCount + SecundaSecundae.articleCount + TertiaPars.articleCount

def totalCount : Nat :=
  authenticCount + Supplementum.articleCount

def questionBlockCount : Nat := 155

theorem authenticCount_eq_2669 : authenticCount = 2669 := by
  unfold authenticCount
  rw [PrimaPars.articleCount_eq, PrimaSecundae.articleCount_eq, SecundaSecundae.articleCount_eq, TertiaPars.articleCount_eq]

theorem supplementumCount_eq_456 : Supplementum.articleCount = 456 :=
  Supplementum.articleCount_eq

theorem totalCount_eq_3125 : totalCount = 3125 := by
  unfold totalCount
  rw [authenticCount_eq_2669, supplementumCount_eq_456]

theorem authentic_parts_sum :
    PrimaPars.articleCount = 584 ∧
    PrimaSecundae.articleCount = 619 ∧
    SecundaSecundae.articleCount = 917 ∧
    TertiaPars.articleCount = 549 :=
  ⟨PrimaPars.articleCount_eq, PrimaSecundae.articleCount_eq, SecundaSecundae.articleCount_eq, TertiaPars.articleCount_eq⟩

end FormalSumma.Structure.CorpusIndex
