import Game.Levels.Beyond.L03_MPC_XOR_sharing_is_associative

World "Beyond"
Level 4
Title "LWE-like expression: regroup the noise"

Introduction "
**Reading:** lecture(s) 15, 16, 17, in the accompanying merged PDF.

This deliberately simplified natural-number expression illustrates keeping the linear term and the error term straight.

**Hint:** Use commutativity of addition.
"

/-- This deliberately simplified natural-number expression illustrates keeping the linear term and the error term straight. -/
Statement (a secret error : Nat) :
  (a * secret) + error = error + (a * secret) := by
  exact Nat.add_comm (a * secret) error

NewTheorem Nat.add_comm

Conclusion "Real Learning With Errors security involves arithmetic modulo a modulus and a distribution of error; this level is only algebra."
