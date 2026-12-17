import Game.Core

/-!
# Games, distinguishers and bad events

Actual beginner exercises. Replace each `sorry` with proof tactics,
then inspect the Lean 4 InfoView for goal states and diagnostics.
-/


-- Level 1: Same experiment, same observation
-- Hint: Rewrite the goal using `h`.
example (T : Type) (real ideal : T) (D : T → Bool) (h : real = ideal) : D real = D ideal := by
  sorry


-- Level 2: A short game hop
-- Hint: Try `Eq.trans h01 h12`.
example (T : Type) (g0 g1 g2 : T) (h01 : g0 = g1) (h12 : g1 = g2) : g0 = g2 := by
  sorry


-- Level 3: What a bad event excludes
-- Hint: Assume `good ω` and derive the forbidden equality.
example (Ω : Type) (real ideal : Ω → Bool)
  (good : Ω → Prop)
  (agree : ∀ ω, good ω → real ω = ideal ω)
  (ω : Ω) (different : real ω ≠ ideal ω) : ¬ good ω := by
  sorry


-- Level 4: A union is an OR
-- Hint: Use the left constructor of OR.
example (Ω : Type) (A B : Ω → Prop) (ω : Ω) (ha : A ω) : A ω ∨ B ω := by
  sorry


-- Level 5: A bound survives a game hop
-- Hint: Try `Nat.le_trans h1 h2`.
example (pReal pHybrid pIdeal : Nat)
  (h1 : pReal ≤ pHybrid)
  (h2 : pHybrid ≤ pIdeal) : pReal ≤ pIdeal := by
  sorry
