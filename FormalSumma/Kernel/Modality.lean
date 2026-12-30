/-!
@provenance st_id="I.q19.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["NecessariumAbsolute", "NecessariumExSuppositione", "Conveniens", "Possibile"]
@english_summary "Modal separation preventing collapse between absolute metaphysical necessity, suppositional necessity, and ex convenientia fittingness."
-/
namespace FormalSumma.Kernel

/-- Three-tier Thomistic modality over propositions. -/
structure OrdoModalis where
  necessariumAbsolute        : Prop → Prop
  necessariumExSuppositione  : Prop → Prop
  conveniens                 : Prop → Prop
  possibile                  : Prop → Prop
  abs_impl_supp              : ∀ p, necessariumAbsolute p → necessariumExSuppositione p
  supp_impl_poss             : ∀ p, necessariumExSuppositione p → possibile p
  conv_impl_poss             : ∀ p, conveniens p → possibile p

/-- Fittingness (`conveniens`) does not collapse into absolute necessity (`ST III, q. 1, a. 2`). -/
theorem conveniens_non_est_necessariumAbsolute :
    ∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p := by
  let M : OrdoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => False.elim h
    conv_impl_poss := fun _ h => h
  }
  exact ⟨M, True, trivial, id⟩

end FormalSumma.Kernel
