import Game.Levels.Beyond.L04_LWE_like_expression_regroup_the_noise

World "Beyond"
Level 5
Title "The proof capstone"

Introduction "
**Reading:** lecture(s) 15, 16, 17, in the accompanying merged PDF.

Combine correct reconstruction with a claim about a verified property, using function application.

**Hint:** Apply `sound` to `w` and `proof`.
"

/-- Combine correct reconstruction with a claim about a verified property, using function application. -/
Statement (W : Type) (accepted : W → Prop) (sound : ∀ w, accepted w → True)
  (w : W) (proof : accepted w) : True := by
  exact sound w proof

Conclusion "In a full cryptographic security proof the hard work is establishing soundness, not merely invoking it."
