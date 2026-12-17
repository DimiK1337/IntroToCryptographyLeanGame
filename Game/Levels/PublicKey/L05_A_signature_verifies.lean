import Game.Levels.PublicKey.L04_Public_key_encryption_correctness

World "PublicKey"
Level 5
Title "A signature verifies"

Introduction "
**Reading:** lecture(s) 12, 13, 14, in the accompanying merged PDF.

For a correctly generated signature, the public verifier should return `true`.

**Hint:** Apply the universal correctness hypothesis.
"

/-- For a correctly generated signature, the public verifier should return `true`. -/
Statement (M SK PK S : Type)
  (sign : SK → M → S) (verify : PK → M → S → Bool)
  (sk : SK) (pk : PK) (message : M)
  (hcorrect : ∀ m, verify pk m (sign sk m) = true) :
  verify pk message (sign sk message) = true := by
  exact hcorrect message

Conclusion "Existential unforgeability is stronger than valid-signature correctness."
