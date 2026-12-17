import Game.Levels.Games.L02_A_short_game_hop

World "Games"
Level 3
Title "What a bad event excludes"

Introduction "
**Reading:** lecture(s) 02, 04, in the accompanying merged PDF.

Suppose real and ideal games agree whenever `good ω` occurs. If their outputs differ, `good ω` cannot have occurred.

**Hint:** Assume `good ω` and derive the forbidden equality.
"

/-- Suppose real and ideal games agree whenever `good ω` occurs. If their outputs differ, `good ω` cannot have occurred. -/
Statement (Ω : Type) (real ideal : Ω → Bool)
  (good : Ω → Prop)
  (agree : ∀ ω, good ω → real ω = ideal ω)
  (ω : Ω) (different : real ω ≠ ideal ω) : ¬ good ω := by
  intro hgood
  exact different (agree ω hgood)

Conclusion "This is the logical core of the bad-event reasoning in the security proofs."
