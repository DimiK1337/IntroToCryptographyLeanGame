import Game.Levels.OTP.L02_Key_and_message_swap

World "OTP"
Level 3
Title "A known plaintext reveals the pad"

Introduction "
**Reading:** lecture(s) 01, 02, in the accompanying merged PDF.

Given known plaintext and its ciphertext, XOR gives back the key used for that one-time pad.

**Hint:** Prove by case analysis on both bits.
"

/-- Given known plaintext and its ciphertext, XOR gives back the key used for that one-time pad. -/
Statement (message key : Bool) :
  Bool.xor (Crypto.otpEncrypt message key) message = key := by
  cases message <;> cases key <;> rfl

Conclusion "Reusing that key for other messages would compromise their confidentiality."
