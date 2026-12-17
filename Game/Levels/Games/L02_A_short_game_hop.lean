import Game.Levels.Games.L01_Same_experiment_same_observation

World "Games"
Level 2
Title "A short game hop"

Introduction "
**Reading:** lecture(s) 02, 04, in the accompanying merged PDF.

Hybrid arguments relate game 0 to game 1, then game 1 to game 2. Equality is transitive.

**Hint:** Try `Eq.trans h01 h12`.
"

/-- Hybrid arguments relate game 0 to game 1, then game 1 to game 2. Equality is transitive. -/
Statement (T : Type) (g0 g1 g2 : T) (h01 : g0 = g1) (h12 : g1 = g2) : g0 = g2 := by
  exact Eq.trans h01 h12

NewTheorem Eq.trans

Conclusion "Two exact equivalences can be chained. Real hybrid arguments usually bound distinguishing advantages instead."
