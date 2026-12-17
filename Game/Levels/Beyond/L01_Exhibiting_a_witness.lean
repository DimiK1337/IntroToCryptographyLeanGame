import Game.Core

World "Beyond"
Level 1
Title "Exhibiting a witness"

Introduction "
**Reading:** lecture(s) 15, 16, 17, in the accompanying merged PDF.

A proof of existence is a pair: a witness and evidence that it satisfies a predicate.

**Hint:** Construct an existential pair.
"

/-- A proof of existence is a pair: a witness and evidence that it satisfies a predicate. -/
Statement (W : Type) (Valid : W → Prop) (w : W) (hw : Valid w) :
  ∃ candidate : W, Valid candidate := by
  exact ⟨w, hw⟩

Conclusion "This captures the witness/statement distinction used in proofs of knowledge."
