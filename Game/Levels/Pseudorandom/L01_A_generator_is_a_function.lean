import Game.Core

World "Pseudorandom"
Level 1
Title "A generator is a function"

Introduction "
**Reading:** lecture(s) 04, 05, 06, in the accompanying merged PDF.

The example generator outputs two bits from one bit of seed; it just repeats the seed.

**Hint:** Unfolding the definition suffices.
"

/-- The example generator outputs two bits from one bit of seed; it just repeats the seed. -/
Statement (seed : Bool) : Crypto.repeatedPRG seed = (seed, seed) := by
  rfl

NewDefinition Crypto.repeatedPRG Crypto.repeatDistinguisher

Conclusion "The output space has four bit pairs, but this generator outputs only two of them."
