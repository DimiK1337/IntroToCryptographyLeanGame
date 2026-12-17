import Game.Levels.PublicKey.L05_A_signature_verifies

World "PublicKey"
Level 6
Title "A signature exists for a legitimate message"

Introduction "
**Reading:** lecture(s) 12, 13, 14, in the accompanying merged PDF.

Construct an existential witness: the signature made with the secret key.

**Hint:** Supply the witness `sign sk m`.
"

/-- Construct an existential witness: the signature made with the secret key. -/
Statement (M SK S : Type) (sign : SK → M → S)
  (sk : SK) (m : M) : ∃ sig : S, sig = sign sk m := by
  exact ⟨sign sk m, rfl⟩

Conclusion "An existence proof produces a concrete witness; security would require a very different statement."
