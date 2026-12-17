import Game.Levels.Pseudorandom.L04_Different_functions_need_a_distinguishing_input

World "Pseudorandom"
Level 5
Title "Fixing the key gives a function"

Introduction "
**Reading:** lecture(s) 04, 05, 06, in the accompanying merged PDF.

Given a keyed function `F`, fixing the key `k` produces the ordinary function of inputs `x`.

**Hint:** Both sides reduce to the same expression.
"

/-- Given a keyed function `F`, fixing the key `k` produces the ordinary function of inputs `x`. -/
Statement (F : Bool → Bool → Bool) (key input : Bool) :
  F key input = (fun x => F key x) input := by
  rfl

Conclusion "The random function comparison in the slides concerns this input-output interface."
