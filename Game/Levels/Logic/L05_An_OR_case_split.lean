import Game.Levels.Logic.L04_Conjunction_both_parts

World "Logic"
Level 5
Title "An OR case split"

Introduction "
**Reading:** lecture(s) 00, 02, in the accompanying merged PDF.

To prove something from `P ∨ Q`, inspect both possibilities. This is how case analyses work in attacks.

**Hint:** `cases h with` branches into `inl` and `inr`.
"

/-- To prove something from `P ∨ Q`, inspect both possibilities. This is how case analyses work in attacks. -/
Statement (P Q R : Prop) (h : P ∨ Q) (hp : P → R) (hq : Q → R) : R := by
  cases h with
    | inl p => exact hp p
    | inr q => exact hq q

NewTactic cases

Conclusion "Both branches must establish the same conclusion."
