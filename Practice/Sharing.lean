import Game.Core

/-!
# Threshold secret sharing

Actual beginner exercises. Replace each `sorry` with proof tactics,
then inspect the Lean 4 InfoView for goal states and diagnostics.
-/


-- Level 1: The first share is the pad
-- Hint: This follows directly from the definition.
example (secret pad : Bool) :
  (Crypto.splitSecret secret pad).1 = pad := by
  sorry


-- Level 2: Reconstruction from both shares
-- Hint: Enumerate the two inputs.
example (secret pad : Bool) :
  Crypto.reconstruct (Crypto.splitSecret secret pad) = secret := by
  sorry


-- Level 3: Share alone cannot determine a unique secret
-- Hint: Both first shares reduce to the pad.
example (pad : Bool) :
  (Crypto.splitSecret false pad).1 = (Crypto.splitSecret true pad).1 := by
  sorry


-- Level 4: The second share can be any bit
-- Hint: Case-split on `pad` and choose `true` or `false` accordingly.
example (pad : Bool) :
  ∃ secret : Bool, (Crypto.splitSecret secret pad).2 = true := by
  sorry
