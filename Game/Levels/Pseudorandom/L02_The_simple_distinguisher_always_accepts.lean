import Game.Levels.Pseudorandom.L01_A_generator_is_a_function

World "Pseudorandom"
Level 2
Title "The simple distinguisher always accepts"

Introduction "
**Reading:** lecture(s) 04, 05, 06, in the accompanying merged PDF.

Our test checks whether the two bits are identical. It always accepts outputs of the repeated-bit generator.

**Hint:** Check both seeds.
"

/-- Our test checks whether the two bits are identical. It always accepts outputs of the repeated-bit generator. -/
Statement (seed : Bool) :
  Crypto.repeatDistinguisher (Crypto.repeatedPRG seed) = true := by
  cases seed <;> rfl

Conclusion "An explicit, reliable distinguishing rule is the basis of an insecurity argument."
