import Game.Levels.Games.L04_A_union_is_an_OR

World "Games"
Level 5
Title "A bound survives a game hop"

Introduction "
**Reading:** lecture(s) 02, 04, in the accompanying merged PDF.

When bounding a quantity by an intermediate quantity, use transitivity of ≤.

**Hint:** Try `Nat.le_trans h1 h2`.
"

/-- When bounding a quantity by an intermediate quantity, use transitivity of ≤. -/
Statement (pReal pHybrid pIdeal : Nat)
  (h1 : pReal ≤ pHybrid)
  (h2 : pHybrid ≤ pIdeal) : pReal ≤ pIdeal := by
  exact Nat.le_trans h1 h2

NewTheorem Nat.le_trans

Conclusion "These are illustrative whole-number bounds, not definitions of probability or advantage."
