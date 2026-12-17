import Game.Core

/-!
# Proof tools and security statements

Actual beginner exercises. Replace each `sorry` with proof tactics,
then inspect the Lean 4 InfoView for goal states and diagnostics.
-/


-- Level 1: Reflexivity
-- Hint: Try `rfl`.
example (x : Nat) : x = x := by
  rfl


-- Level 2: Use a hypothesis
-- Hint: Try `exact h`.
example (P : Prop) (h : P) : P := by
  exact h


-- Level 3: Implication means a function
-- Hint: Introduce both hypotheses, then use the first one.
example (P Q : Prop) : P → Q → P := by
  sorry


-- Level 4: Conjunction, both parts
-- Hint: Use `constructor`, then the two assumptions.
example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  sorry


-- Level 5: An OR case split
-- Hint: `cases h with` branches into `inl` and `inr`.
example (P Q R : Prop) (h : P ∨ Q) (hp : P → R) (hq : Q → R) : R := by
  sorry


-- Level 6: Universal claims
-- Hint: Supply `t` to `h`.
example (T : Type) (P : T → Prop) (h : ∀ x, P x) (t : T) : P t := by
  sorry


-- Level 7: Negation as contradiction
-- Hint: First `intro hp`; combine `hpq` with `hnq`.
example (P Q : Prop) (hpq : P → Q) (hnq : ¬ Q) : ¬ P := by
  sorry
