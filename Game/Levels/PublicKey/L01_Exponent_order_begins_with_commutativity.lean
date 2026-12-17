import Game.Core

World "PublicKey"
Level 1
Title "Exponent order begins with commutativity"

Introduction "
**Reading:** lecture(s) 12, 13, 14, in the accompanying merged PDF.

Diffie-Hellman symmetry uses the fact that multiplying private exponents commutes.

**Hint:** Use `Nat.mul_comm`.
"

/-- Diffie-Hellman symmetry uses the fact that multiplying private exponents commutes. -/
Statement (alice bob : Nat) : alice * bob = bob * alice := by
  exact Nat.mul_comm alice bob

NewTheorem Nat.mul_comm

Conclusion "In real DH the underlying operation takes place in a group, not plain natural-number multiplication."
