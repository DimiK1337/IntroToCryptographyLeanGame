import Game.Levels.Logic.L06_Universal_claims

World "Logic"
Level 7
Title "Negation as contradiction"

Introduction "
**Reading:** lecture(s) 00, 02, in the accompanying merged PDF.

To prove `¬ P`, assume `P` and obtain `False`. This pattern recurs in reductions.

**Hint:** First `intro hp`; combine `hpq` with `hnq`.
"

/-- To prove `¬ P`, assume `P` and obtain `False`. This pattern recurs in reductions. -/
Statement (P Q : Prop) (hpq : P → Q) (hnq : ¬ Q) : ¬ P := by
  intro hp
  exact hnq (hpq hp)

Conclusion "A proof of `¬P` is a function sending any alleged proof of `P` to a contradiction."
