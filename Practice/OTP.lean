import Game.Core

/-!
# One-time pads and key reuse

Actual beginner exercises. Replace each `sorry` with proof tactics,
then inspect the Lean 4 InfoView for goal states and diagnostics.
-/


-- Level 1: Encrypt and decrypt
-- Hint: Split `message` and `key` into `true`/`false`.
example (message key : Bool) :
  Crypto.otpDecrypt (Crypto.otpEncrypt message key) key = message := by
  sorry


-- Level 2: Key and message swap
-- Hint: There are four possibilities.
example (message key : Bool) :
  Crypto.otpEncrypt message key = Crypto.otpEncrypt key message := by
  sorry


-- Level 3: A known plaintext reveals the pad
-- Hint: Prove by case analysis on both bits.
example (message key : Bool) :
  Bool.xor (Crypto.otpEncrypt message key) message = key := by
  sorry


-- Level 4: Two-time pad leakage
-- Hint: There are eight Boolean cases.
example (m1 m2 key : Bool) :
  Bool.xor (Crypto.otpEncrypt m1 key) (Crypto.otpEncrypt m2 key) =
  Bool.xor m1 m2 := by
  sorry


-- Level 5: Ciphertext flip changes plaintext
-- Hint: Split on two Boolean values.
example (message key : Bool) :
  Crypto.otpDecrypt (Crypto.flip (Crypto.otpEncrypt message key)) key =
  Crypto.flip message := by
  sorry
