import Game.Core

/-!
# PRGs, PRFs and distinguishers

Actual beginner exercises. Replace each `sorry` with proof tactics,
then inspect the Lean 4 InfoView for goal states and diagnostics.
-/


-- Level 1: A generator is a function
-- Hint: Unfolding the definition suffices.
example (seed : Bool) : Crypto.repeatedPRG seed = (seed, seed) := by
  sorry


-- Level 2: The simple distinguisher always accepts
-- Hint: Check both seeds.
example (seed : Bool) :
  Crypto.repeatDistinguisher (Crypto.repeatedPRG seed) = true := by
  sorry


-- Level 3: But a mixed pair is rejected
-- Hint: The expression computes to `false`.
example : Crypto.repeatDistinguisher (false, true) = false := by
  sorry


-- Level 4: Different functions need a distinguishing input
-- Hint: Use `funext x`, then apply `h`.
example (f g : Bool → Bool) (h : ∀ x, f x = g x) : f = g := by
  sorry


-- Level 5: Fixing the key gives a function
-- Hint: Both sides reduce to the same expression.
example (F : Bool → Bool → Bool) (key input : Bool) :
  F key input = (fun x => F key x) input := by
  sorry
