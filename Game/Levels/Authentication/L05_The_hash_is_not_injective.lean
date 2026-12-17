import Game.Levels.Authentication.L04_A_collision_in_a_lossy_hash

World "Authentication"
Level 5
Title "The hash is not injective"

Introduction "
**Reading:** lecture(s) 10, 11, in the accompanying merged PDF.

A collision disproves injectivity. Formalize that the hash cannot be injective.

**Hint:** Assume injectivity, obtain equality of distinct pairs, then project their second components.
"

/-- A collision disproves injectivity. Formalize that the hash cannot be injective. -/
Statement : ¬ Function.Injective Crypto.lossyHash := by
  intro hinj
  have heq : ((false, false) : Bool × Bool) = (false, true) := by
    apply hinj
    rfl
  have hbad : (false : Bool) = true := congrArg Prod.snd heq
  cases hbad

NewTactic «have» apply

Conclusion "The contradiction is between `false` and `true`."
