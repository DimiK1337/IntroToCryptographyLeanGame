import Game.Levels.Pseudorandom.L03_But_a_mixed_pair_is_rejected

World "Pseudorandom"
Level 4
Title "Different functions need a distinguishing input"

Introduction "
**Reading:** lecture(s) 04, 05, 06, in the accompanying merged PDF.

Two Boolean functions are equal if they agree at every input; `funext` proves this extensionality.

**Hint:** Use `funext x`, then apply `h`.
"

/-- Two Boolean functions are equal if they agree at every input; `funext` proves this extensionality. -/
Statement (f g : Bool → Bool) (h : ∀ x, f x = g x) : f = g := by
  funext x
  exact h x

NewTactic funext

Conclusion "A keyed PRF is a family of functions; functions are compared pointwise."
