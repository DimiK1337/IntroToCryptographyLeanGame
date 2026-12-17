import Game.Levels.PublicKey.L01_Exponent_order_begins_with_commutativity

World "PublicKey"
Level 2
Title "The DH shared-secret equation"

Introduction "
**Reading:** lecture(s) 12, 13, 14, in the accompanying merged PDF.

Assume the defining exponentiation law `(g^a)^b = g^(a*b)` for an abstract `power`. Derive that Alice and Bob agree.

**Hint:** Rewrite both sides using `hpow`, then commute the exponents.
"

/-- Assume the defining exponentiation law `(g^a)^b = g^(a*b)` for an abstract `power`. Derive that Alice and Bob agree. -/
Statement (power : Nat → Nat → Nat) (g alice bob : Nat)
  (hpow : ∀ x y, power (power g x) y = power g (x * y)) :
  power (power g alice) bob = power (power g bob) alice := by
  rw [hpow alice bob, hpow bob alice, Nat.mul_comm alice bob]

Conclusion "This captures the algebra behind DH agreement, but assumes a power law and proves no DDH security."
