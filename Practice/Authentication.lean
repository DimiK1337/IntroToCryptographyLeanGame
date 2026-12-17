import Game.Core

/-!
# MACs, collision resistance and hashing

Actual beginner exercises. Replace each `sorry` with proof tactics,
then inspect the Lean 4 InfoView for goal states and diagnostics.
-/


-- Level 1: A valid MAC verifies
-- Hint: Split on the two bits.
example (key message : Bool) :
  Crypto.toyVerify key message (Crypto.toyTag key message) = true := by
  sorry


-- Level 2: A flipped tag fails
-- Hint: Check every key/message pair.
example (key message : Bool) :
  Crypto.toyVerify key message (Crypto.flip (Crypto.toyTag key message)) = false := by
  sorry


-- Level 3: Simultaneously flipping both passes!
-- Hint: Check each Boolean assignment.
example (key message : Bool) :
  Crypto.toyVerify key (Crypto.flip message)
    (Crypto.flip (Crypto.toyTag key message)) = true := by
  sorry


-- Level 4: A collision in a lossy hash
-- Hint: The hash returns its input pair’s first component.
example : Crypto.lossyHash (false, false) = Crypto.lossyHash (false, true) := by
  sorry


-- Level 5: The hash is not injective
-- Hint: Assume injectivity, obtain equality of distinct pairs, then project their second components.
example : ¬ Function.Injective Crypto.lossyHash := by
  sorry
