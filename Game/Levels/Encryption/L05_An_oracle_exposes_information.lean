import Game.Levels.Encryption.L04_Tampering_is_visible_algebraically

World "Encryption"
Level 5
Title "An oracle exposes information"

Introduction "
**Reading:** lecture(s) 07, 08, 09, in the accompanying merged PDF.

If an oracle returns the plaintext of any permitted ciphertext, applying it to an encrypted message recovers that message.

**Hint:** Instantiate `correct` with `m` and `k`.
"

/-- If an oracle returns the plaintext of any permitted ciphertext, applying it to an encrypted message recovers that message. -/
Statement (M C K : Type) (encrypt : M → K → C) (decrypt : C → K → M)
  (correct : ∀ m k, decrypt (encrypt m k) k = m) (m : M) (k : K) :
  decrypt (encrypt m k) k = m := by
  exact correct m k

Conclusion "CCA security restricts decryption queries and compares games; this claim only illustrates a correctness oracle."
