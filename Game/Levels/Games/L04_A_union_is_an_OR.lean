import Game.Levels.Games.L03_What_a_bad_event_excludes

World "Games"
Level 4
Title "A union is an OR"

Introduction "
**Reading:** lecture(s) 02, 04, in the accompanying merged PDF.

An event is often a set of outcomes. Membership in `A ∪ B` is represented by `A ω ∨ B ω`.

**Hint:** Use the left constructor of OR.
"

/-- An event is often a set of outcomes. Membership in `A ∪ B` is represented by `A ω ∨ B ω`. -/
Statement (Ω : Type) (A B : Ω → Prop) (ω : Ω) (ha : A ω) : A ω ∨ B ω := by
  exact Or.inl ha

Conclusion "Union-bound reasoning starts with the logical union. A numerical probability bound is a separate theorem."
