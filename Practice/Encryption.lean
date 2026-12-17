import Game.Core

/-!
# CPA, block modes and CCA

Actual beginner exercises. Replace each `sorry` with proof tactics,
then inspect the Lean 4 InfoView for goal states and diagnostics.
-/


-- Level 1: Deterministic schemes can leak the message
-- Hint: The proposition is decidable: try `decide`.
example : Crypto.deterministicEncrypt false ≠ Crypto.deterministicEncrypt true := by
  sorry


-- Level 2: CBC-like round-trip
-- Hint: Eight Boolean cases suffice.
example (message previous key : Bool) :
  Crypto.chainDecrypt (Crypto.chainEncrypt message previous key) previous key = message := by
  sorry


-- Level 3: The previous ciphertext matters
-- Hint: Apply case analysis to the three inputs.
example (message prev key : Bool) :
  Crypto.chainDecrypt (Crypto.chainEncrypt message prev key) prev key = message := by
  sorry


-- Level 4: Tampering is visible algebraically
-- Hint: Try the four Boolean cases.
example (message key : Bool) :
  Crypto.otpEncrypt (Crypto.flip message) key =
  Crypto.flip (Crypto.otpEncrypt message key) := by
  sorry


-- Level 5: An oracle exposes information
-- Hint: Instantiate `correct` with `m` and `k`.
example (M C K : Type) (encrypt : M → K → C) (decrypt : C → K → M)
  (correct : ∀ m k, decrypt (encrypt m k) k = m) (m : M) (k : K) :
  decrypt (encrypt m k) k = m := by
  sorry
